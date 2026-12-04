"""Final deck = WhiteSwan slides 12-13 (existing-code understanding: problem, setup), kept as they are, followed by the
slides built by f73_aes_slides.js. Writes reports/f73-benchmark/pitch_deck/F73_AES_overview.pptx.

Run from the project root (PPTX_SKILL = the pptx skill directory, for add_slide.py and clean.py):
    python3 reports/f73-benchmark/pitch_deck/plotting/merge_whiteswan.py <PPTX_SKILL> <scratch dir>
"""
import re
import shutil
import subprocess
import sys
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[4]
WHITESWAN = ROOT / "WhiteSwan_Project_Overview_3_Slides.pptx"
OURS = ROOT / "reports/f73-benchmark/pitch_deck/F73_AES_slides.pptx"
OUT = ROOT / "reports/f73-benchmark/pitch_deck/F73_AES_overview.pptx"
KEEP = {"slide12.xml": "1", "slide13.xml": "2"}          # kept slide -> its new page number
skill, scratch = Path(sys.argv[1]), Path(sys.argv[2])

W, M = scratch / "W", scratch / "M"
for d in (W, M):
    shutil.rmtree(d, ignore_errors=True)
zipfile.ZipFile(WHITESWAN).extractall(W)
zipfile.ZipFile(OURS).extractall(M)

# keep only slides 12-13 in the WhiteSwan package
pres = (W / "ppt/presentation.xml").read_text()
rels = (W / "ppt/_rels/presentation.xml.rels").read_text()
rid_of = {m.group(2).split("/")[-1]: m.group(1) for m in
          re.finditer(r'Id="(rId\d+)"[^>]*Target="(slides/slide\d+\.xml)"', rels)}
keep_ids = {rid_of[k] for k in KEEP}
pres = re.sub(r'<p:sldId [^>]*r:id="(rId\d+)"/>', lambda m: m.group(0) if m.group(1) in keep_ids else "", pres)
(W / "ppt/presentation.xml").write_text(pres)
subprocess.run([sys.executable, skill / "scripts/clean.py", W], check=True)

# renumber the kept slides' page-number text
for name, num in KEEP.items():
    p = W / "ppt/slides" / name
    x = p.read_text()
    old = name[5:-4]
    p.write_text(x.replace(f"<a:t>{old}</a:t>", f"<a:t>{num}</a:t>"))

# append our slides: duplicate slide13 for the bookkeeping, then replace its content and rels
last = "slide13.xml"
ours = sorted((M / "ppt/slides").glob("slide*.xml"), key=lambda p: int(p.stem[5:]))
layout_rel = re.search(r'<Relationship [^>]*slideLayout[^>]*/>', (W / "ppt/slides/_rels/slide13.xml.rels").read_text()).group(0)
for src in ours:
    out = subprocess.run([sys.executable, skill / "scripts/add_slide.py", W, last, "--after", last],
                         check=True, capture_output=True, text=True).stdout
    new = re.search(r"(slide\d+\.xml)", out.split("Created")[-1]).group(1)
    (W / "ppt/slides" / new).write_text(src.read_text())
    src_rels = (M / "ppt/slides/_rels" / f"{src.name}.rels").read_text()
    keep_rels = [None]
    for r in re.findall(r"<Relationship [^>]*/>", src_rels):
        if "/image" in r:
            media = re.search(r'Target="\.\./media/([^"]+)"', r).group(1)
            shutil.copy(M / "ppt/media" / media, W / "ppt/media" / f"f73_{media}")
            keep_rels.append(r.replace(f"../media/{media}", f"../media/f73_{media}"))
    # reuse the id our slide gave its own layout, now pointing at the WhiteSwan layout
    own = re.search(r'Id="(rId\d+)"[^>]*slideLayout', src_rels).group(1)
    keep_rels[0] = re.sub(r'Id="rId\d+"', f'Id="{own}"', layout_rel)
    (W / "ppt/slides/_rels" / f"{new}.rels").write_text(
        '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>\n<Relationships xmlns="http://schemas.openxmlformats.org/'
        'package/2006/relationships">' + "".join(keep_rels) + "</Relationships>")
    last = new
subprocess.run([sys.executable, skill / "scripts/clean.py", W], check=True)

OUT.unlink(missing_ok=True)
with zipfile.ZipFile(OUT, "w", zipfile.ZIP_DEFLATED) as z:
    ct = W / "[Content_Types].xml"
    z.write(ct, ct.name)
    for f in sorted(W.rglob("*")):
        if f.is_file() and f != ct:
            z.write(f, f.relative_to(W).as_posix())
print("wrote", OUT)
