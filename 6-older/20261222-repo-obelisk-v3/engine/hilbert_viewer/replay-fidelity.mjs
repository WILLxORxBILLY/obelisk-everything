/**
 * Replay fidelity harness for Obelisk v3 3D & Canvas replays ([R-005], [R-028], [R-033], [R-034]).
 *
 * Extracts embedded `#model-data` JSON from shipped replay HTML files, computes exact
 * canonical cell geometry (P, Phi(P), P_r, P_v, arms, axle, Jacobian, d=0 coalescence),
 * verifies cross-renderer payload parity, and provides a WebGL-independent HTML data table
 * exposing event/site IDs, shared projection basis (pc_share), truth XYZ, and pre-correction
 * model forecasts.
 */

const MODEL_DATA_RE = /<script[^>]*id=["']model-data["'][^>]*>([\s\S]*?)<\/script>/i;

export function extractModelDataFromHtml(html) {
  const m = MODEL_DATA_RE.exec(html);
  if (!m) {
    throw new Error('Could not find <script id="model-data"> payload in replay HTML');
  }
  return JSON.parse(m[1]);
}

function vecSub(a, b) {
  return [a[0] - b[0], a[1] - b[1], a[2] - b[2]];
}

function vecDot(a, b) {
  return a[0] * b[0] + a[1] * b[1] + a[2] * b[2];
}

function vecNorm(a) {
  return Math.hypot(a[0], a[1], a[2]);
}

/**
 * Exact canonical geometry for a cell `{a, b, theta}` on a cone of slope `slope` (canon: 1).
 * Matches `engine/hilbert_viewer/three/replay3d.mjs::buildHost`:
 *   Da = 1 - a  (= 1 - h),  Db = 1 - b  (= r on canon slope 1),  d = a - b = Db - Da.
 */
export function cellGeometry(cell, slope = 1.0) {
  const Da = 1 - cell.a;
  const Db = 1 - cell.b;
  const th = cell.theta;
  const c = Math.cos(th);
  const s = Math.sin(th);

  const P = [slope * Db * c, slope * Db * s, 1 - Da];
  const PhiP = [slope * Da * c, slope * Da * s, 1 - Db];
  const Pr = [slope * Da * c, slope * Da * s, 1 - Da];
  const Pv = [slope * Db * c, slope * Db * s, 1 - Db];

  const armR = vecSub(P, Pr);
  const armV = vecSub(P, Pv);
  const axle = vecSub(PhiP, P);
  const departure = Db - Da; // r + h - 1 on slope = 1

  return {
    Da,
    Db,
    theta: th,
    departure,
    coalesced: Math.abs(departure) <= 1e-12,
    P,
    PhiP,
    Pr,
    Pv,
    armRLength: vecNorm(armR),
    armVLength: vecNorm(armV),
    armDot: vecDot(armR, armV),
    axleLength: vecNorm(axle),
    // Unsigned 3D cylindrical volume Jacobian of meridional swap (r, h) -> (1 - h, 1 - r)
    volumeJacobian: Db > 0 ? Da / Db : null,
  };
}

/**
 * Snapshot a single event index `k` against the shared projection basis (`pc_share`).
 * Switching `k` changes only the highlighted truth/forecast endpoints, never the basis.
 */
export function inspectReplayEvent(data, eventIndex) {
  if (!Array.isArray(data.truth) || eventIndex < 0 || eventIndex >= data.truth.length) {
    throw new RangeError(`eventIndex ${eventIndex} out of bounds (0..${(data.truth?.length ?? 1) - 1})`);
  }
  const truth = data.truth[eventIndex];
  const forecasts = {};
  for (const [model, traj] of Object.entries(data.paths || {})) {
    const pt = traj[eventIndex];
    forecasts[model] = {
      xyz: pt,
      l2Error: pt ? vecNorm(vecSub(pt, truth)) : null,
    };
  }
  return {
    eventIndex,
    totalEvents: data.truth.length,
    selectedCellIndex: data.selected,
    pcShare: Array.isArray(data.pc_share) ? [...data.pc_share] : null,
    truth: [...truth],
    forecasts,
  };
}

/**
 * Compare two replay payloads (e.g., Canvas `replay.html` vs Three.js `replay-3d.html`)
 * for exact structural and numeric parity within `tol`.
 */
export function compareReplayPayloads(a, b, tol = 1e-12) {
  const diffs = [];
  if (a.selected !== b.selected) diffs.push(`selected mismatch: ${a.selected} vs ${b.selected}`);
  if ((a.cells?.length ?? -1) !== (b.cells?.length ?? -1)) {
    diffs.push(`cells length mismatch: ${a.cells?.length} vs ${b.cells?.length}`);
  } else {
    for (let i = 0; i < a.cells.length; i++) {
      for (const k of ['a', 'b', 'theta']) {
        if (Math.abs(a.cells[i][k] - b.cells[i][k]) > tol) {
          diffs.push(`cell[${i}].${k} mismatch`);
        }
      }
      if (Boolean(a.cells[i].coalesced) !== Boolean(b.cells[i].coalesced)) {
        diffs.push(`cell[${i}].coalesced mismatch`);
      }
    }
  }
  if ((a.truth?.length ?? -1) !== (b.truth?.length ?? -1)) {
    diffs.push(`truth length mismatch: ${a.truth?.length} vs ${b.truth?.length}`);
  } else {
    for (let i = 0; i < a.truth.length; i++) {
      for (let j = 0; j < 3; j++) {
        if (Math.abs(a.truth[i][j] - b.truth[i][j]) > tol) {
          diffs.push(`truth[${i}][${j}] mismatch`);
          break;
        }
      }
    }
  }
  const modelsA = Object.keys(a.paths || {}).sort();
  const modelsB = Object.keys(b.paths || {}).sort();
  if (modelsA.join(',') !== modelsB.join(',')) {
    diffs.push(`models mismatch: [${modelsA}] vs [${modelsB}]`);
  } else {
    for (const m of modelsA) {
      if (a.paths[m].length !== b.paths[m].length) {
        diffs.push(`paths[${m}] length mismatch`);
        continue;
      }
      for (let i = 0; i < a.paths[m].length; i++) {
        for (let j = 0; j < 3; j++) {
          if (Math.abs(a.paths[m][i][j] - b.paths[m][i][j]) > tol) {
            diffs.push(`paths[${m}][${i}][${j}] mismatch`);
            break;
          }
        }
      }
    }
  }
  return diffs;
}

function escapeHtml(str) {
  return String(str)
    .replaceAll('&', '&amp;')
    .replaceAll('<', '&lt;')
    .replaceAll('>', '&gt;')
    .replaceAll('"', '&quot;');
}

function fmtVec(v) {
  return `(${v.map((x) => x.toFixed(4)).join(', ')})`;
}

/**
 * WebGL-independent HTML fidelity table for a chosen list of event indices.
 */
export function renderFidelityTableHtml(data, eventIndices) {
  const models = Object.keys(data.paths || {});
  const shareStr = Array.isArray(data.pc_share)
    ? data.pc_share.map((x) => `${(100 * x).toFixed(1)}%`).join(' / ')
    : 'n/a';
  const rows = eventIndices
    .map((k) => {
      const ev = inspectReplayEvent(data, k);
      const modelCells = models
        .map((m) => {
          const f = ev.forecasts[m];
          return `<td>${escapeHtml(fmtVec(f.xyz))} [err=${f.l2Error.toFixed(4)}]</td>`;
        })
        .join('');
      return (
        `<tr data-event="${k}">` +
        `<td>${k}</td>` +
        `<td>${escapeHtml(fmtVec(ev.truth))}</td>` +
        modelCells +
        `</tr>`
      );
    })
    .join('\n');
  const headModels = models.map((m) => `<th>${escapeHtml(m)}</th>`).join('');
  return (
    `<table class="obelisk-replay-fidelity" data-pc-share="${escapeHtml(shareStr)}" data-selected-cell="${data.selected}">\n` +
    `<thead><tr><th>Event k</th><th>Truth XYZ</th>${headModels}</tr></thead>\n` +
    `<tbody>\n${rows}\n</tbody>\n</table>`
  );
}
