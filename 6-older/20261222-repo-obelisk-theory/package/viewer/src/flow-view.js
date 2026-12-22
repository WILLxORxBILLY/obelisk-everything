// The flow page (flow.html): lone-cell trajectories in the side view, a two-cell top view and the
// landing map, under the tent (default selection for testing), sector and sweep. The law of motion
// is a declared synthetic law for test worlds only (W-030; src/flow.js); nothing here selects a drawing rule.
import * as F from './flow.js';

const $ = id => document.getElementById(id);
const css = name => getComputedStyle(document.documentElement).getPropertyValue(name).trim();
const state = { drawing: 'tent', speed: 'gradient', starts: [[0.25, 0.875], [0.8, 0.8], [2.0, 0.6], [0.9, 0.3], [3.0, 0.5]], two: null };
const drawingsShown = () => state.drawing === 'all' ? F.DRAWINGS : [state.drawing];

$('status').textContent = 'The law of motion here, each cell moving the way that shrinks the drawn region fastest, is ' + F.LAW_STATUS +
  '. It drives these pictures so its consequences can be judged; gradient is the speed law shown first, for testing, and activation does not move cells here. The drawing rule is not selected (D6 / #8 open): the tent is the default selection for testing (Will, 2026-10-23), and all three drawings are computed.';

// ---- side view: r in [0, 3.2], h in [0, 1] ----
const side = $('side'), sx = side.getContext('2d');
const SR = 3.2, pad = 26;
const toSide = (r, h) => [pad + (side.width - 2 * pad) * r / SR, side.height - pad - (side.height - 2 * pad) * h];
const fromSide = (px, py) => [(px - pad) / (side.width - 2 * pad) * SR, (side.height - pad - py) / (side.height - 2 * pad)];
function opts(d) { return { drawing: d, speedLaw: state.speed, maxStep: 0.01, maxTime: state.speed === 'gradient' ? Infinity : 30 }; }
const cache = new Map();
function landing(r, h, d) { const k = [r, h, d, state.speed].join(); if (!cache.has(k)) cache.set(k, F.oneCellLanding(r, h, opts(d))); return cache.get(k); }
function drawSide() {
  const W = side.width, H = side.height; sx.clearRect(0, 0, W, H);
  sx.strokeStyle = css('--line'); sx.lineWidth = 1; sx.beginPath(); const [x0, y0] = toSide(0, 0), [x1] = toSide(SR, 0); sx.moveTo(x0, y0); sx.lineTo(x1, y0); sx.stroke();
  sx.fillStyle = css('--cone'); sx.globalAlpha = 0.15; sx.beginPath(); sx.moveTo(...toSide(0, 1)); sx.lineTo(...toSide(1, 0)); sx.lineTo(...toSide(0, 0)); sx.fill(); sx.globalAlpha = 1;
  sx.strokeStyle = css('--cone'); sx.lineWidth = 2; sx.beginPath(); sx.moveTo(...toSide(0, 1)); sx.lineTo(...toSide(1, 0)); sx.stroke();
  sx.fillStyle = css('--muted'); sx.font = '11px system-ui'; sx.fillText('A', ...toSide(0.02, 0.96)); sx.fillText('cone surface', ...toSide(0.55, 0.5)); sx.fillText('floor', ...toSide(2.9, 0.03));
  for (const d of drawingsShown()) {
    sx.strokeStyle = css('--' + d); sx.fillStyle = css('--' + d); sx.lineWidth = 2;
    for (const [r, h] of state.starts) {
      if (r <= 1 - h) continue; const o = landing(r, h, d); sx.beginPath(); o.path.forEach(([, x, y, hh], i) => { const p = toSide(Math.hypot(x, y), hh); i ? sx.lineTo(...p) : sx.moveTo(...p); }); sx.stroke();
      sx.beginPath(); sx.arc(...toSide(r, h), 3, 0, 2 * Math.PI); sx.fill();
      if (o.status === 'landed') { sx.beginPath(); sx.arc(...toSide(o.r, o.height), 4, 0, 2 * Math.PI); sx.stroke(); }
    }
  }
  $('sidekey').innerHTML = drawingsShown().map(d => `<span class="key"><i style="background:var(--${d})"></i>${d}</span>`).join('') +
    ' dot = start, ring = landing on the surface' + (state.speed === 'gradient' ? '' : ' (the asymptotic law never lands; paths shown for 30 time units)');
}
side.addEventListener('click', e => { const b = side.getBoundingClientRect(), [r, h] = fromSide((e.clientX - b.left) * side.width / b.width, (e.clientY - b.top) * side.height / b.height); if (h >= 0 && h < 0.999 && r > 1 - h && r < SR) { state.starts.push([+r.toFixed(3), +h.toFixed(3)]); render(); } });

// ---- top view: two cells ----
const top = $('top'), tx = top.getContext('2d');
const TS = 2.3, toTop = (x, y) => [top.width / 2 + (top.height / 2 - 14) * x / TS, top.height / 2 - (top.height / 2 - 14) * y / TS];
function drawTop() {
  tx.clearRect(0, 0, top.width, top.height);
  tx.strokeStyle = css('--cone'); tx.lineWidth = 1.5; tx.beginPath(); tx.arc(...toTop(0, 0), (top.height / 2 - 14) / TS, 0, 2 * Math.PI); tx.stroke();
  tx.fillStyle = css('--muted'); tx.font = '11px system-ui'; tx.fillText('floor rim of the cone', ...toTop(-0.55, -1.15));
  if (!state.two) { $('twoNote').textContent = 'Runs the declared law for both cells until they land; N-cell volumes in every step, so a run takes several seconds per drawing (about 40 s for all three).'; return; }
  const notes = [];
  for (const [d, out] of Object.entries(state.two)) {
    tx.strokeStyle = css('--' + d); tx.fillStyle = css('--' + d); tx.lineWidth = 2;
    for (const path of Object.values(out.paths)) { tx.beginPath(); path.forEach(([, x, y], i) => i ? tx.lineTo(...toTop(x, y)) : tx.moveTo(...toTop(x, y))); tx.stroke(); tx.beginPath(); tx.arc(...toTop(path[0][1], path[0][2]), 3, 0, 2 * Math.PI); tx.fill(); }
    const [a, b] = Object.values(out.paths).map(p => p[p.length - 1]);
    notes.push(`${d}: 60° → ${((Math.atan2(b[2], b[1]) - Math.atan2(a[2], a[1])) * 180 / Math.PI).toFixed(1)}°, ${out.status}`);
  }
  $('twoNote').textContent = notes.join('; ');
}
$('runTwo').addEventListener('click', () => {
  $('twoNote').textContent = 'running…';
  setTimeout(() => {
    const a = Math.PI / 3, cells = [{ label: 'a', x: 2, y: 0, h: 0.6 }, { label: 'b', x: 2 * Math.cos(a), y: 2 * Math.sin(a), h: 0.6 }];
    state.two = Object.fromEntries(drawingsShown().map(d => [d, F.run(cells, { ...opts(d), maxStep: 0.02 })])); drawTop(); render();
  }, 20);
});

// ---- landing map ----
const MAP_H = [0.9, 0.7, 0.5, 0.3, 0.1], MAP_R = [0.3, 0.6, 1.0, 1.5, 2.0, 3.0];
function drawMap() {
  const shown = F.DRAWINGS; // the table always shows all three, tent first
  let html = '<table><thead><tr><th>h \\ r</th>' + MAP_R.map(r => `<th>${r}</th>`).join('') + '</tr></thead><tbody>';
  for (const h of MAP_H) {
    html += `<tr><td>${h}</td>` + MAP_R.map(r => {
      if (r <= 1 - h) return '<td>in</td>';
      return '<td>' + shown.map(d => { const o = landing(r, h, d); const v = o.status === 'landed' ? (o.height < 1e-9 ? 'rim' : o.height.toFixed(3)) : `(${o.height.toFixed(3)})`; return `<span style="color:var(--${d})${d === 'tent' ? ';font-weight:600' : ''}">${v}</span>`; }).join(' / ') + '</td>';
    }).join('') + '</tr>';
  }
  $('map').innerHTML = html + '</tbody></table><p class="muted">Each cell: tent / sector / sweep (tent bold, the default selection). In brackets: not landed (the asymptotic speed law).</p>';
}

function drawRead() {
  const pts = state.starts.filter(([r, h]) => r > 1 - h).slice(-3).map(([r, h]) => ({ x: r, y: 0, h }));
  const lines = ['law of motion: ' + F.LAW_STATUS, 'speed law: ' + state.speed + ' (a declared parameter; Will has not chosen)', 'activation: carried, not used by the law (off unless Will says otherwise, W-030; how it would enter motion is unspecified)', 'last three starts, as one configuration on one azimuth:'];
  for (const d of F.DRAWINGS) lines.push(`  ${d.padEnd(6)} gap = ${F.drawingGap(pts, d).toFixed(4)}${d === 'tent' ? '   (default selection for testing)' : ''}`);
  $('read').textContent = lines.join('\n');
}

function render() { drawSide(); drawTop(); drawMap(); drawRead(); }
$('drawing').addEventListener('change', e => { state.drawing = e.target.value; state.two = null; render(); });
$('speed').addEventListener('change', e => { state.speed = e.target.value; state.two = null; render(); });
matchMedia('(prefers-color-scheme: dark)').addEventListener?.('change', render);
render();
