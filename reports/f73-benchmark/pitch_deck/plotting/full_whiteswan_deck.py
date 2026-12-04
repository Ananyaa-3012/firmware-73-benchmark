"""Full WhiteSwan deck with the 73-benchmark part replaced.

WhiteSwan slides 1-11 stay exactly as they are. Its 73-benchmark part (slides 12-14) is replaced by every slide of the
researcher's F73_AES_overview.pptx (project root), copied exactly; each is attached to WhiteSwan's blank layout
(the slides have no placeholders and set their own background and fonts).
Writes reports/f73-benchmark/pitch_deck/WhiteSwan_Project_Overview_F73.pptx.

Run from the project root (PPTX_SKILL = the pptx skill directory, for add_slide.py and clean.py):
    python3 reports/f73-benchmark/pitch_deck/plotting/full_whiteswan_deck.py <PPTX_SKILL> <scratch dir>
"""
import re
import shutil
import subprocess
import sys
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[4]
WHITESWAN = ROOT / "WhiteSwan_Project_Overview_3_Slides.pptx"
OVERVIEW = ROOT / "F73_AES_overview.pptx"
OUT = ROOT / "reports/f73-benchmark/pitch_deck/WhiteSwan_Project_Overview_F73.pptx"
DROP = {"slide12.xml", "slide13.xml", "slide14.xml"}   # WhiteSwan's 73-benchmark part
BLANK_LAYOUT = "slideLayout7.xml"                      # WhiteSwan's blank layout
skill, scratch = Path(sys.argv[1]), Path(sys.argv[2])

W, O = scratch / "W", scratch / "O"
for d in (W, O):
    shutil.rmtree(d, ignore_errors=True)
zipfile.ZipFile(WHITESWAN).extractall(W)
zipfile.ZipFile(OVERVIEW).extractall(O)


def slide_order(pkg):
    pres = (pkg / "ppt/presentation.xml").read_text()
    rels = (pkg / "ppt/_rels/presentation.xml.rels").read_text()
    target = {m.group(1): m.group(2) for m in re.finditer(r'Id="(rId\d+)"[^>]*Target="slides/(slide\d+\.xml)"', rels)}
    target.update({m.group(2): m.group(1) for m in re.finditer(r'Target="slides/(slide\d+\.xml)"[^>]*Id="(rId\d+)"', rels)})
    return [target[r] for r in re.findall(r'<p:sldId [^>]*r:id="(rId\d+)"', pres)], pres, target


order, pres, target = slide_order(W)
drop_rids = {r for r, t in target.items() if t in DROP}
pres = re.sub(r'<p:sldId [^>]*r:id="(rId\d+)"/>', lambda m: "" if m.group(1) in drop_rids else m.group(0), pres)
(W / "ppt/presentation.xml").write_text(pres)
subprocess.run([sys.executable, skill / "scripts/clean.py", W], check=True, capture_output=True)

ov_order, _, _ = slide_order(O)
last = "slide11.xml"
for name in ov_order:
    out = subprocess.run([sys.executable, skill / "scripts/add_slide.py", W, last, "--after", last],
                         check=True, capture_output=True, text=True).stdout
    new = re.search(r"(slide\d+\.xml)", out.split("Created")[-1]).group(1)
    # copy the slide; only its page number (a digits-only text box near the bottom edge) is changed to its position
    x = (O / "ppt/slides" / name).read_text()

    def renumber(m, pos=len(ov_order[:ov_order.index(name)]) + 12):
        sp = m.group(0)
        y = re.search(r'<a:off x="\d+" y="(\d+)"', sp)
        if y and int(y.group(1)) > 6_200_000 and re.fullmatch(r"\d+", "".join(re.findall(r"<a:t>([^<]*)", sp))):
            return re.sub(r"<a:t>\d+</a:t>", f"<a:t>{pos}</a:t>", sp)
        return sp
    (W / "ppt/slides" / new).write_text(re.sub(r"<p:sp>.*?</p:sp>", renumber, x, flags=re.S))
    rels = (O / "ppt/slides/_rels" / f"{name}.rels").read_text()
    rels = re.sub(r"\.\./slideLayouts/slideLayout\d+\.xml", f"../slideLayouts/{BLANK_LAYOUT}", rels)
    for media in set(re.findall(r'Target="\.\./media/([^"]+)"', rels)):
        shutil.copy(O / "ppt/media" / media, W / "ppt/media" / f"f73_{media}")
        rels = rels.replace(f"../media/{media}", f"../media/f73_{media}")
    rels = re.sub(r'<Relationship [^>]*notesSlide[^>]*/>', "", rels)
    (W / "ppt/slides/_rels" / f"{new}.rels").write_text(rels)
    last = new
subprocess.run([sys.executable, skill / "scripts/clean.py", W], check=True, capture_output=True)

OUT.unlink(missing_ok=True)
with zipfile.ZipFile(OUT, "w", zipfile.ZIP_DEFLATED) as z:
    ct = W / "[Content_Types].xml"
    z.write(ct, ct.name)
    for f in sorted(W.rglob("*")):
        if f.is_file() and f != ct:
            z.write(f, f.relative_to(W).as_posix())
print("wrote", OUT)
