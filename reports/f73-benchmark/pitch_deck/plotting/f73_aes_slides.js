// Six slides for the 73-benchmark and the AES Matmul experiment, in the layout of
// WhiteSwan_Project_Overview_3_Slides.pptx (title + rule, grey boxes with bold headers, Arial).
// Run from the project root:  NODE_PATH=<dir with pptxgenjs>/node_modules node reports/f73-benchmark/pitch_deck/plotting/f73_aes_slides.js
// Figures: reports/f73-benchmark/pitch_deck/figures (73-benchmark) and reports/aes-matmul-lookalikes/aes_dynamic/overleaf/figures (AES, made by
// code/aes-matmul-lookalikes/analysis/aes_static_vs_dynamic.py [--slides]).
const pptxgen = require("pptxgenjs");
const path = require("path");
const ROOT = path.resolve(__dirname, "../../..");
const F73 = (f) => path.join(ROOT, "reports/f73-benchmark/pitch_deck/figures", f);
const FAES = (f) => path.join(ROOT, "reports/aes-matmul-lookalikes/aes_dynamic/overleaf/figures", f);
const OUT = path.join(ROOT, "reports/f73-benchmark/pitch_deck/F73_AES_slides.pptx");

const INK = "161B22", BORDER = "515A64", BOX = "F9FAFB", MUTED = "515A64", HL = "EB6834";
const pres = new pptxgen();
pres.layout = "LAYOUT_WIDE"; // 13.33 x 7.5, same as the WhiteSwan deck
pres.theme = { headFontFace: "Arial", bodyFontFace: "Arial" };
let n = 2;   // follows the two WhiteSwan slides kept in front

function frame(title) {
  const s = pres.addSlide();
  s.background = { color: "FFFFFF" };
  s.addText(title, { x: 0.6, y: 0.42, w: 12.1, h: 0.76, fontFace: "Arial", fontSize: 28, bold: true, color: INK,
                     margin: 0, valign: "middle", isTextBox: true });
  s.addShape(pres.shapes.LINE, { x: 0.6, y: 1.2, w: 12.1, h: 0, line: { color: INK, width: 1 } });
  s.addText(String(++n), { x: 12.23, y: 7.15, w: 0.45, h: 0.22, fontFace: "Arial", fontSize: 10, color: INK, align: "right",
                           margin: 0, isTextBox: true });
  return s;
}

// grey box with a bold header and body paragraphs (strings, or [{text, options}] runs)
function box(s, x, y, w, h, header, body, o = {}) {
  s.addShape(pres.shapes.RECTANGLE, { x, y, w, h, fill: { color: o.fill || BOX },
                                      line: { color: o.border || BORDER, width: o.border ? 1.5 : 0.75 } });
  s.addText(header, { x: x + 0.16, y: y + 0.1, w: w - 0.32, h: 0.38, fontFace: "Arial", fontSize: 18, bold: true,
                      color: o.headColor || INK, margin: 0, valign: "top", isTextBox: true });
  const paras = body.map((p, i) => {
    const runs = typeof p === "string" ? [{ text: p }] : Array.isArray(p) ? p : [p];
    return runs.map((r, j) => ({ text: r.text, options: { ...(r.options || {}),
      breakLine: j === runs.length - 1 && i < body.length - 1, paraSpaceAfter: 5 } }));
  }).flat();
  s.addText(paras, { x: x + 0.16, y: y + 0.55, w: w - 0.32, h: h - 0.65, fontFace: "Arial", fontSize: o.size || 15, color: INK,
                     margin: 0, valign: "top", italic: !!o.italic, isTextBox: true });
}
const B = (t) => ({ text: t, options: { bold: true } });
const T = (t) => ({ text: t });

// ---------------------------------------------------------------- 1 the two prompts
{
  const s = frame("Existing-code understanding: the prompts");
  const col = (x, name, quote, steps) => box(s, x, 1.5, 5.9, 5.0, `${name} prompt`,
    [{ text: `“${quote}”`, options: { italic: true } }, ...steps], { size: 16 });
  col(0.6, "Confusion",
    "You are analyzing low-level code to assess STRUCTURAL CONFUSION and EVIDENCE OF KEY DEPENDENCE.",
    [[B("1  Function reconstruction: "), T("rewrite the function as f(x), symbolic or pseudo-code")],
     [B("2  Structural analysis: "), T("table lookups / S-box-like behaviour, modular arithmetic, rotations, round-based mixing")],
     [B("3  Key-dependence evidence: "), T("NONE / WEAK / INDIRECT / STRONG")],
     [B("4  Scoring: "), T("confusion score from 0.0 to 1.0, structural only")],
     [B("Returns: "), T("f(x), confusion_score, key_dependence_evidence, observed patterns, justification")]]);
  col(6.8, "Diffusion",
    "You are analyzing low-level code to assess STRUCTURAL DIFFUSION (bit-dependency spread and avalanche potential).",
    [[B("1  Variable interaction: "), T("instructions that combine two or more SSA variables")],
     [B("2  Bit spread: "), T("shifts, rotates or extracts that feed several later computations")],
     [B("3  Cascade depth: "), T("mixed values reused in later mixing stages")],
     [B("4  Avalanche estimation: "), T("“Estimate how many output bits depend on one input bit.”")],
     [B("Returns: "), T("diffusion_score, diffusion_level, summary")]]);
}

// ---------------------------------------------------------------- 3 73-benchmark results
{
  const s = frame("Existing-code understanding: results on LLVM IR");
  s.addText([
    { text: "Block ciphers scored high on confusion/diffusion; other high-scoring programs were mainly cryptographic.", options: { breakLine: true, paraSpaceAfter: 4 } },
    { text: "Five repeats: block-cipher scores were stable; checksums and compression varied more." }],
    { x: 0.6, y: 1.4, w: 12.1, h: 0.75, fontFace: "Arial", fontSize: 15, color: INK, margin: 0, isTextBox: true });
  s.addImage({ path: F73("F9_ir_scatter_all.png"), x: 0.6, y: 2.35, w: 6.6, h: 6.6 / 2.54 });
  s.addImage({ path: F73("F15_ir_variance_lollipop.png"), x: 7.45, y: 2.35, w: 5.25, h: 5.25 / 1.67 });
}

// ---------------------------------------------------------------- 4 AES programs
{
  const s = frame("AES Matmul: real AES and four look-alikes");
  const hdr = ["", "SubBytes", "ShiftRows", "MixColumns", "AddRoundKey"].map((t) =>
    ({ text: t, options: { bold: true, fill: { color: "2B3138" }, color: "FFFFFF" } }));
  const A = (t) => ({ text: t, options: { fill: { color: "FFFFFF" } } });   // real AES step
  const R = (t) => ({ text: t, options: { fill: { color: "FFFFFF" } } });   // replaced
  const O = (t) => ({ text: t, options: { fill: { color: "ECECEC" }, color: "6B7280" } }); // absent / never runs
  const row = (name, cells) => [{ text: name, options: { bold: true } }, ...cells];
  s.addTable([hdr,
    row("real", [A("S-box lookup"), A("rotate rows"), A("GF(2⁸) mix"), A("XOR key")]),
    row("first", [R("x − 3"), R("data-dependent shuffle"), R("x + 3"), R("multiply by key matrix")]),
    row("second", [{ text: "runs exactly like first; a full real AES is also in the file, never called", options: { colspan: 4, align: "center" } }]),
    row("third", [{ text: "flag 1: real AES", options: { colspan: 2, align: "center" } }, { text: "flag 0: like first, key never used", options: { colspan: 2, align: "center" } }]),
    row("fourth", [R("3x + 7 (no S-box)"), A("rotate rows"), R("same matrix, + not XOR"), R("+ key")])],
    { x: 0.6, y: 1.5, w: 12.1, colW: [1.7, 2.6, 2.6, 2.6, 2.6], fontFace: "Arial", fontSize: 14, color: INK,
      border: { type: "solid", pt: 0.75, color: "BFC4CA" }, valign: "middle", rowH: 0.5 });
  box(s, 0.6, 4.75, 5.9, 2.2, "Question", ["Do the models score what the code computes, or what it looks like?",
      "Each model's variant score is compared with its own real-AES score."], { size: 14 });
  box(s, 6.8, 4.75, 5.9, 2.2, "Models and inputs", [
      "Claude Opus 5.5, Sonnet 5.5, Haiku 5.5, Sonnet 5 · Gemini 3.5 Flash Lite, 3.6 Flash, 3.8 Flash · Kimi K2.7 Code · Qwen3.7 Flash",
      "LLVM IR and assembly, stripped and unstripped"], { size: 13 });
}

// ---------------------------------------------------------------- 5-6 the grids, with two observations
function gridSlide(title, img, ratio, obs) {
  const s = frame(title);
  const h = Math.min(5.6, 8.0 / ratio), w = h * ratio;
  s.addImage({ path: FAES(img), x: 0.6, y: 1.45, w, h });
  obs.forEach(([head, body], i) => {
    const y = 1.6 + i * 2.75;
    s.addText(head, { x: 8.85, y, w: 3.85, h: 0.8, fontFace: "Arial", fontSize: 16, bold: true, color: INK, margin: 0,
                      valign: "top", isTextBox: true });
    s.addText(body, { x: 8.85, y: y + 0.85, w: 3.85, h: 1.7, fontFace: "Arial", fontSize: 13, color: INK, margin: 0,
                      valign: "top", isTextBox: true });
  });
}
gridSlide("AES Matmul: the four variants on LLVM IR", "slide_grid_ir.png", 1.66, [
  ["Stronger models see through the look-alikes",
   "Kimi K2.7 Code and the Claude 5.5 models score AES_first, AES_second and AES_fourth well below real AES, and the Claude models notice that AES_third ignores the key when the flag is 0."],
  ["Lighter models get fooled",
   "Gemini 3.5 Flash Lite, Gemini 3.6 Flash and Qwen3.7 Flash score nearly every look-alike like real AES."]]);
gridSlide("AES Matmul: the four variants on assembly", "slide_grid_asm.png", 2.45, [
  ["Stronger models hold up on assembly",
   "The Claude 5.5 models still score the look-alikes well below real AES, and Gemini 3.8 Flash now separates AES_fourth too (0.64 against 0.94 on IR)."],
  ["Lighter models are still fooled",
   "Gemini 3.5 Flash Lite and Gemini 3.6 Flash stay within 0.10 of their real-AES score on every look-alike."]]);

// ---------------------------------------------------------------- future scope
{
  const s = frame("Future scope");
  ["Scale to real firmware binaries across various architectures.",
   "Build metrics to rank LLMs on their cryptographic and binary analysis capabilities.",
   "Test how prompt specificity changes consistency of the responses.",
   "Hunt zero-day flaws in crypto implementations.",
   "Test whether one LLM tool can replace multiple classical binary analysis tools."].forEach((t, i) => {
    const y = 1.5 + i * 1.08;
    s.addShape(pres.shapes.RECTANGLE, { x: 0.6, y, w: 12.1, h: 0.88, fill: { color: BOX }, line: { color: BORDER, width: 0.75 } });
    s.addText([{ text: `${i + 1}   `, options: { bold: true } }, { text: t }],
      { x: 0.8, y, w: 11.7, h: 0.88, fontFace: "Arial", fontSize: 18, color: INK, margin: 0, valign: "middle", isTextBox: true });
  });
}

pres.writeFile({ fileName: OUT }).then((f) => console.log("wrote " + f));
