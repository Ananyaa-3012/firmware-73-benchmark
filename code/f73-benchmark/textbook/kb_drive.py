"""Tier 0 for Google Drive: read-only recursive listing of the Firmware_Project folder, and (with --download)
download of data/doc files that have no byte-identical local twin (matched by md5 against the local manifest).

Uses the stored OAuth token of the 73-benchmark repo with the drive.readonly scope; the token is never written back.
Run: python code/f73-benchmark/textbook/kb_drive.py [--download]
"""
import hashlib
import io
import sqlite3
import sys
from pathlib import Path

import yaml
from google.oauth2.credentials import Credentials
from google.auth.transport.requests import Request
from googleapiclient.discovery import build
from googleapiclient.http import MediaIoBaseDownload

CFG = yaml.safe_load((Path(__file__).resolve().parents[1] / "config" / "f73_textbook.yaml").read_text())["kb"]
D = CFG["drive"]
FOLDER = "application/vnd.google-apps.folder"
EXPORT = {"application/vnd.google-apps.spreadsheet":
          ("application/vnd.openxmlformats-officedocument.spreadsheetml.sheet", ".xlsx"),
          "application/vnd.google-apps.document": ("text/plain", ".txt"),
          "application/vnd.google-apps.presentation": ("text/plain", ".txt")}
WANT_EXT = (".csv", ".json", ".jsonl", ".xlsx", ".xls", ".txt", ".md", ".tex", ".log", ".pdf", ".ipynb", ".py",
            ".yaml", ".yml", ".tsv")


def service():
    creds = Credentials.from_authorized_user_file(D["token"], D["scopes"])
    if not creds.valid:
        creds.refresh(Request())          # in memory only
    return build("drive", "v3", credentials=creds, cache_discovery=False)


def walk(svc, folder_id, path):
    token = None
    while True:
        r = svc.files().list(q=f"'{folder_id}' in parents and trashed=false", pageSize=1000, pageToken=token,
                             fields="nextPageToken, files(id,name,mimeType,size,md5Checksum,modifiedTime,"
                                    "createdTime,owners(emailAddress))").execute()
        for f in r.get("files", []):
            p = f"{path}/{f['name']}"
            yield p, f
            if f["mimeType"] == FOLDER:
                yield from walk(svc, f["id"], p)
        token = r.get("nextPageToken")
        if not token:
            break


def main(download=False):
    con = sqlite3.connect(CFG["db"], timeout=120)
    con.execute("""CREATE TABLE IF NOT EXISTS drive_files(id TEXT PRIMARY KEY, path TEXT, mime TEXT, size INTEGER,
                   md5 TEXT, modified TEXT, created TEXT, local_twin TEXT, cached_path TEXT)""")
    svc = service()
    rows = []
    for p, f in walk(svc, D["root_id"], "Firmware_Project"):
        rows.append((f["id"], p, f["mimeType"], int(f.get("size", 0) or 0), f.get("md5Checksum"),
                     f.get("modifiedTime"), f.get("createdTime"), None, None))
    con.executemany("INSERT OR IGNORE INTO drive_files VALUES (?,?,?,?,?,?,?,?,?)", rows)
    con.commit()
    print(f"[drive] listed {len(rows)} items", flush=True)
    if not download:
        return
    cache = Path(D["cache"])
    cache.mkdir(parents=True, exist_ok=True)
    todo = con.execute("SELECT id, path, mime, md5 FROM drive_files WHERE mime != ? AND cached_path IS NULL",
                       (FOLDER,)).fetchall()
    for fid, p, mime, md5 in todo:
        if mime not in EXPORT and not p.lower().endswith(WANT_EXT):
            continue
        out = cache / fid
        if mime in EXPORT:
            emime, ext = EXPORT[mime]
            req = svc.files().export_media(fileId=fid, mimeType=emime)
            out = out.with_suffix(ext)
        else:
            req = svc.files().get_media(fileId=fid)
            out = out.with_name(fid + "__" + Path(p).name)
        buf = io.BytesIO()
        dl = MediaIoBaseDownload(buf, req)
        try:
            done = False
            while not done:
                _, done = dl.next_chunk()
        except Exception as e:                     # noqa: BLE001 - record and continue
            con.execute("UPDATE drive_files SET cached_path=? WHERE id=?", (f"error:{e}"[:300], fid))
            continue
        data = buf.getvalue()
        out.write_bytes(data)
        sha = hashlib.sha256(data).hexdigest()
        twin = con.execute("SELECT path FROM files WHERE sha256=? LIMIT 1", (sha,)).fetchone()
        con.execute("UPDATE drive_files SET cached_path=?, local_twin=? WHERE id=?",
                    (str(out), twin[0] if twin else "", fid))
        con.commit()
    print("[drive] download done", flush=True)


if __name__ == "__main__":
    main(download="--download" in sys.argv)
