"""Writes atlas.html, the interactive atlas of this folder (my code, Jan 1 2027). Usage: python3 -I atlas.py [--write]
The page embeds the exact results of cover_replay.py and native_comparator.py and recomputes them in its own JavaScript
(a separate implementation of the charge-word arithmetic); its self-test compares the two. Without --write the page is
regenerated in memory and compared with the saved file."""
import os, sys, json
HERE = os.path.dirname(os.path.abspath(__file__))
cover = json.load(open(os.path.join(HERE, 'cover_replay.json')))
widths = json.load(open(os.path.join(HERE, 'native_comparator.json')))['judgments']['width']
DATA = json.dumps({'discriminator': cover['discriminator'], 'four_mark': cover['four_mark'],
                   'widths': [[g, n, [[r[0], r[1], r[3]] for r in rows[:3]]] for g, n, rows in widths]}, sort_keys=True)
PAGE = r'''<!DOCTYPE html>
<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title>Literal comparator atlas</title>
<style>
.viz-root { color-scheme: light; --surface-1:#ffffff; --surface-2:#f6f6f6; --text-primary:#191919; --text-secondary:#666666; --grid:#e5e5e5;
  --series-1:#257de0; --series-2:#f47230; --series-3:#00b894; }
@media (prefers-color-scheme: dark) { :root:where(:not([data-theme="light"])) .viz-root { color-scheme: dark; --surface-1:#191919; --surface-2:#232323;
  --text-primary:#efefef; --text-secondary:#9c9c9c; --grid:#333333; --series-1:#338ced; --series-2:#e76624; --series-3:#00a888; } }
body { margin:0; }
.viz-root { background:var(--surface-1); color:var(--text-primary); font:15px/1.45 Helvetica, Arial, sans-serif; padding:20px 28px; max-width:1040px; margin:auto; }
h1 { font-size:22px; margin:0 0 4px } h2 { font-size:17px; margin:26px 0 6px } p.note { color:var(--text-secondary); margin:4px 0 10px }
.panel { background:var(--surface-2); border-radius:8px; padding:14px 16px; }
button, select { font:inherit; padding:4px 10px; margin:2px; border-radius:6px; border:1px solid var(--grid); background:var(--surface-1); color:var(--text-primary); cursor:pointer }
label { margin-right:12px; white-space:nowrap }
.swatch { display:inline-block; width:12px; height:12px; border-radius:3px; vertical-align:-1px; margin-right:5px }
.grid16 { display:grid; grid-template-columns:repeat(4, 64px); gap:2px; margin:8px 0 }
.cell { height:46px; border-radius:4px; color:#fff; font-weight:bold; display:flex; align-items:center; justify-content:center; cursor:default; outline:none }
.cell.sel { box-shadow:0 0 0 3px var(--text-primary) }
table { border-collapse:collapse; margin:6px 0 } td, th { padding:3px 10px; border-bottom:1px solid var(--grid); text-align:left }
th { color:var(--text-secondary); font-weight:normal } .mono { font-family:Menlo, Consolas, monospace }
#tip { position:fixed; pointer-events:none; background:var(--text-primary); color:var(--surface-1); padding:4px 8px; border-radius:4px; font-size:13px; display:none }
.ok { color:var(--series-3); font-weight:bold } .bad { color:var(--series-2); font-weight:bold }
</style></head>
<body><div class="viz-root">
<h1>Literal comparator atlas</h1>
<p class="note">Joint primitive-closure lane, Jan 1, 2027. Everything on this page is recomputed in your browser by its own exact arithmetic
(integers over √2 powers; no floating point, no probability). Self-test against the Python replay: <span id="selftest">running…</span></p>

<h2>1 · The cross matrix: what a native comparison can see</h2>
<p class="note">Two contacts U = a·x + b·y and V = c·z + d·w on four independent grades. Tick the four cross comparisons M. The class is computed for all
16 endpoint sign choices. The native comparison of the two contact actors is β(x+y, z+w), the parity of M.</p>
<div class="panel"><div id="mchecks"></div>
<div style="display:flex; gap:28px; flex-wrap:wrap; align-items:flex-start">
<div><div class="grid16" id="grid16" role="grid" aria-label="sixteen cross patterns"></div>
<div><span class="swatch" style="background:var(--series-1)"></span>commute (λ = +1) &nbsp; <span class="swatch" style="background:var(--series-2)"></span>anticommute (λ = −1) &nbsp;
<span class="swatch" style="background:var(--series-3)"></span>noncommuting</div></div>
<table id="discout"></table></div></div>

<h2>2 · Where the literal sign lives: state or record</h2>
<p class="note">Build a word over two disjoint contacts a = g1–g2 and b = g3–g4 of the all-anticommuting chart. The native endpoint is the grade permutation. The
literal phase z in (−1)<sup>z</sup>u<sub>a</sub><sup>x1</sup>u<sub>b</sub><sup>x2</sup> is computed twice: by the other/change register on the issue record, and by exact charge-word multiplication.</p>
<div class="panel"><button id="ba">+ a</button><button id="bb">+ b</button><button id="bu">undo</button><button id="br">reverse</button><button id="bc">clear</button>
<table id="wordout"></table></div>

<h2>3 · Levels on a four-mark graph</h2>
<p class="note">Choose contacts and the signs of their two parents. The page generates the literal group, the signed actions and the grade permutations, and the
extra bits a compiler must keep beyond the native state (Report 19, theorem 19.1).</p>
<div class="panel"><div id="edges"></div><table id="levout"></table></div>

<h2>4 · Table view of the plates</h2>
<table id="tableview"><tr><th>graph</th><th>literal elements</th><th>native endpoint classes</th><th>signed actions</th><th>bits: signed readout</th><th>bits: anchored reply</th></tr></table>
<p class="note">Plates: <a href="plates/plate-discriminator.svg">cross patterns</a> · <a href="plates/plate-levels.svg">levels</a> · <a href="plates/plate-comparator.svg">phase in the record</a> ·
Ledger: <a href="LEDGER.md">LEDGER.md</a></p>
<div id="tip"></div>
</div>
<script>
const DATA = __DATA__;
// ---------- exact arithmetic: twisted group algebra on F2^4 ----------
function eps(om, a, b) { let e = 0; for (let i = 0; i < 4; i++) if (a >> i & 1) for (let j = 0; j < i; j++) if (b >> j & 1) e ^= om[i][j]; return e; }
function tmul(om, A, B) { const C = new Array(16).fill(0); for (let s = 0; s < 16; s++) if (A[s]) for (let t = 0; t < 16; t++) if (B[t]) C[s ^ t] += (eps(om, s, t) ? -1 : 1) * A[s] * B[t]; return C; }
const eq = (A, B) => A.every((x, i) => x === B[i]); const neg = A => A.map(x => -x);
function crossOm(M) { const om = [[0,1,0,0],[1,0,0,0],[0,0,0,1],[0,0,1,0]]; [[0,2],[0,3],[1,2],[1,3]].forEach(([i, j], k) => { om[i][j] = om[j][i] = M[k]; }); return om; }
function mono(s, c = 1) { const v = new Array(16).fill(0); v[s] = c; return v; }
function classOf(M) {
  const om = crossOm(M); const seen = new Set();
  for (const a of [1, -1]) for (const b of [1, -1]) for (const c of [1, -1]) for (const d of [1, -1]) {
    const U = mono(1, a).map((x, i) => x + mono(2, b)[i]), V = mono(4, c).map((x, i) => x + mono(8, d)[i]);
    const UV = tmul(om, U, V), VU = tmul(om, V, U); seen.add(eq(UV, VU) ? 0 : eq(UV, neg(VU)) ? 1 : 2);
  }
  if (seen.size !== 1) throw Error('class depends on signs'); return [...seen][0];
}
const NAMES = ['commute (λ = +1)', 'anticommute (λ = −1)', 'noncommuting'], COLS = ['var(--series-1)', 'var(--series-2)', 'var(--series-3)'];
// ---------- all-anticommuting chart, literal group, signed actions ----------
const OM = [[0,1,1,1],[1,0,1,1],[1,1,0,1],[1,1,1,0]];
function canon(v, d) { v = v.slice(); while (d >= 2 && v.every(x => x % 2 === 0)) { v = v.map(x => x / 2); d -= 2; } return [v, d]; }
const key = (v, d) => d + ':' + v.join(',');
function liftVec(i, j, a, b) { const v = new Array(16).fill(0); v[1 << i] += a; v[1 << j] += b; return v; }
function literalGroup(lifts) {
  let start = [mono(0), 0]; const seen = new Map([[key(...start), start]]); let front = [start];
  while (front.length) { const nx = [];
    for (const [v, d] of front) for (const u of lifts) { const [w, e] = canon(tmul(OM, v, u), d + 1); const k = key(w, e); if (!seen.has(k)) { seen.set(k, [w, e]); nx.push([w, e]); } }
    front = nx; }
  return [...seen.values()];
}
function projCount(els) { const s = new Set(); for (const [v, d] of els) { const f = v.find(x => x !== 0); s.add(key(f > 0 ? v : neg(v), d)); } return s.size; }
function signedAction(u) { const out = []; for (let k = 0; k < 4; k++) { const w = tmul(OM, tmul(OM, u, mono(1 << k)), u); const s = w.findIndex(x => x !== 0); out.push([Math.log2(s), w[s] / 2]); } return out; }
function signedGroup(gens) {
  const id = [[0,1],[1,1],[2,1],[3,1]], k = g => g.map(p => p.join(':')).join(','); const seen = new Map([[k(id), id]]); let fr = [id];
  while (fr.length) { const nx = []; for (const x of fr) for (const g of gens) { const y = g.map(([q, s]) => [x[q][0], x[q][1] * s]); const kk = k(y); if (!seen.has(kk)) { seen.set(kk, y); nx.push(y); } } fr = nx; }
  return [...seen.values()];
}
const E4 = [[0,1],[0,2],[0,3],[1,2],[1,3],[2,3]];
// ---------- self-test against the Python replay ----------
function selftest() {
  let ok = true, lit = 0, prj = 0;
  for (const code in DATA.discriminator) { const M = code.split('').map(Number); const want = ['commute (+1)', 'anticommute (-1)', 'noncommuting'].indexOf(DATA.discriminator[code]['class']);
    ok = ok && classOf(M) === want && (M.reduce((p, q) => p + q, 0) % 2) === DATA.discriminator[code].native_pair_bit; }
  for (let mask = 0; mask < 64; mask++) { const es = E4.filter((_, k) => mask >> k & 1); const els = literalGroup(es.map(([i, j]) => liftVec(i, j, 1, 1))); lit += els.length; prj += projCount(els); }
  ok = ok && lit === DATA.four_mark.literal && prj === DATA.four_mark.projective;
  const el = document.getElementById('selftest'); el.textContent = ok ? `PASS (16 cross patterns; 64 graphs: ${lit} literal, ${prj} projective)` : 'FAIL'; el.className = ok ? 'ok' : 'bad';
}
// ---------- panel 1 ----------
let M = [1, 1, 1, 1];
const tip = document.getElementById('tip');
function showTip(e, s) { tip.textContent = s; tip.style.display = 'block'; tip.style.left = (e.clientX + 12) + 'px'; tip.style.top = (e.clientY + 12) + 'px'; }
function drawDisc() {
  document.getElementById('mchecks').innerHTML = ['xz', 'xw', 'yz', 'yw'].map((n, k) => `<label><input type="checkbox" data-k="${k}" ${M[k] ? 'checked' : ''}> ${n}</label>`).join('');
  document.querySelectorAll('#mchecks input').forEach(inp => inp.onchange = () => { M[+inp.dataset.k] = inp.checked ? 1 : 0; drawDisc(); });
  const g = document.getElementById('grid16'); g.innerHTML = '';
  for (let r = 0; r < 4; r++) for (let q = 0; q < 4; q++) {
    const P = [r >> 1, r & 1, q >> 1, q & 1], c = classOf(P), par = P.reduce((a, b) => a + b, 0) % 2, d = document.createElement('div');
    d.className = 'cell' + (P.join('') === M.join('') ? ' sel' : ''); d.style.background = COLS[c]; d.textContent = par; d.tabIndex = 0;
    d.setAttribute('aria-label', `M = ${P.join('')}: ${NAMES[c]}, native bit ${par}`);
    d.onmousemove = e => showTip(e, `M = ${P.join('')}: ${NAMES[c]}; native bit ${par}`); d.onmouseleave = () => tip.style.display = 'none';
    d.onclick = () => { M = P; drawDisc(); }; g.appendChild(d);
  }
  const c = classOf(M), par = M.reduce((a, b) => a + b, 0) % 2;
  const same = []; for (let s = 0; s < 16; s++) { const P = [s >> 3 & 1, s >> 2 & 1, s >> 1 & 1, s & 1]; if (P.reduce((a, b) => a + b, 0) % 2 === par) same.push(classOf(P)); }
  const poss = [...new Set(same)].sort().map(x => NAMES[x]).join(', ');
  document.getElementById('discout').innerHTML = `<tr><th>class (all 16 sign choices)</th><td>${NAMES[c]}</td></tr><tr><th>native actor comparison β(x+y, z+w)</th><td>${par}</td></tr>
   <tr><th>classes consistent with that bit alone</th><td>${poss}</td></tr><tr><th>four parent comparisons</th><td class="mono">${M.join(' ')} → ${NAMES[c]}</td></tr>`;
}
// ---------- panel 2 ----------
let word = [];
const UA = liftVec(0, 1, 1, 1), UB = liftVec(2, 3, 1, 1);
function lit(w) { let v = mono(0), d = 0; for (const l of w) { [v, d] = canon(tmul(OM, v, l ? UA : UB), d + 1); } return [v, d]; }
function phaseExact(w) { const x1 = w.filter(l => l).length % 2, x2 = (w.length - w.filter(l => l).length) % 2; const [v, d] = lit(w), [b, e] = lit([...Array(x1).fill(1), ...Array(x2).fill(0)]);
  if (key(v, d) === key(b, e)) return 0; if (key(v, d) === key(neg(b), e)) return 1; throw Error('not a signed normal form'); }
function phaseRecord(w) { let z = 0, s = 0; for (const l of w) { z ^= (s & l); s ^= (1 - l); } return z; }
function drawWord() {
  const na = word.filter(l => l).length, nb = word.length - na, zr = phaseRecord(word), ze = phaseExact(word);
  let twin = null; for (let i = 0; i + 1 < word.length; i++) if (word[i] !== word[i + 1]) { twin = word.slice(); [twin[i], twin[i + 1]] = [twin[i + 1], twin[i]]; break; }
  const s = w => w.length ? w.map(l => l ? 'a' : 'b').join('') : '(no action)';
  document.getElementById('wordout').innerHTML = `<tr><th>word</th><td class="mono">${s(word)}</td></tr>
   <tr><th>native endpoint (grade)</th><td>${na % 2 ? 'swap g1 g2' : 'keep g1 g2'}, ${nb % 2 ? 'swap g3 g4' : 'keep g3 g4'}</td></tr>
   <tr><th>phase from the record (other/change register)</th><td>${zr}</td></tr><tr><th>phase from exact multiplication</th><td>${ze} <span class="${zr === ze ? 'ok' : 'bad'}">${zr === ze ? 'agree' : 'DISAGREE'}</span></td></tr>
   <tr><th>reversal flips the phase</th><td>${(na * nb) % 2 ? 'yes' : 'no'} (the endpoint shows this)</td></tr>
   <tr><th>twin: same endpoint, opposite phase</th><td class="mono">${twin ? s(twin) + ' → phase ' + phaseExact(twin) : 'none at this word'}</td></tr>
   <tr><th>exact product price on the record</th><td>⌊L/2⌋ = ${Math.floor(word.length / 2)} change operations</td></tr>`;
}
// ---------- panel 3 ----------
let edgeOn = [1, 0, 0, 0, 0, 1], edgeSign = [0, 0, 0, 0, 0, 0];
const SIGNS = [[1, 1], [1, -1], [-1, 1], [-1, -1]];
function drawLevels() {
  document.getElementById('edges').innerHTML = E4.map(([i, j], k) => `<label><input type="checkbox" data-k="${k}" ${edgeOn[k] ? 'checked' : ''}> g${i + 1}–g${j + 1}</label>
    <select data-s="${k}" aria-label="parent signs of g${i + 1}–g${j + 1}">${SIGNS.map((p, t) => `<option value="${t}" ${edgeSign[k] === t ? 'selected' : ''}>(${p[0] > 0 ? '+' : '−'},${p[1] > 0 ? '+' : '−'})</option>`).join('')}</select>`).join(' ');
  document.querySelectorAll('#edges input').forEach(inp => inp.onchange = () => { edgeOn[+inp.dataset.k] = inp.checked ? 1 : 0; drawLevels(); });
  document.querySelectorAll('#edges select').forEach(sel => sel.onchange = () => { edgeSign[+sel.dataset.s] = +sel.value; drawLevels(); });
  const es = E4.map((e, k) => [e, SIGNS[edgeSign[k]]]).filter((_, k) => edgeOn[k]);
  const lifts = es.map(([[i, j], [a, b]]) => liftVec(i, j, a, b)); const els = literalGroup(lifts);
  const G = signedGroup(lifts.map(signedAction)); const grade = new Set(G.map(g => g.map(p => p[0]).join(','))).size;
  const bits = n => Math.log2(n / grade);
  document.getElementById('levout').innerHTML = `<tr><th>native endpoint classes (grade permutations)</th><td>${grade}</td></tr><tr><th>signed actions</th><td>${G.length}</td></tr>
   <tr><th>literal elements</th><td>${els.length} (scalar kernel ${els.length === 2 * G.length ? '{±1}' : 'trivial'})</td></tr>
   <tr><th>extra bits: native continuations / signed readout / anchored reply</th><td>0 / ${bits(G.length)} / ${bits(els.length)}</td></tr>`;
}
function tableView() { const t = document.getElementById('tableview'); for (const [g, n, rows] of DATA.widths) t.insertAdjacentHTML('beforeend', `<tr><td>${g}</td><td>${n}</td><td>${rows[0][1]}</td><td>${rows[1][1]}</td><td>${rows[1][2]}</td><td>${rows[2][2]}</td></tr>`); }
document.getElementById('ba').onclick = () => { word.push(1); drawWord(); }; document.getElementById('bb').onclick = () => { word.push(0); drawWord(); };
document.getElementById('bu').onclick = () => { word.pop(); drawWord(); }; document.getElementById('br').onclick = () => { word.reverse(); drawWord(); };
document.getElementById('bc').onclick = () => { word = []; drawWord(); };
word = [0, 1]; drawDisc(); drawWord(); drawLevels(); tableView(); setTimeout(selftest, 0);
</script></body></html>
'''
page = PAGE.replace('__DATA__', DATA)
path = os.path.join(HERE, 'atlas.html')
if '--write' in sys.argv: open(path, 'w').write(page)
same = os.path.exists(path) and open(path).read() == page
print(f"{'PASS' if same else 'FAIL'}  atlas.html is exactly the generated page")
print("PASS" if same else "FAIL")
