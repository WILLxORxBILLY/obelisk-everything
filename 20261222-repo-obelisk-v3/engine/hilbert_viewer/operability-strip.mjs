/**
 * Operability & dynamism event-strip formatter for Obelisk v3 replays ([R-042], [R-045], [R-046]).
 *
 * Consumes outputs produced by `engine/coherent_bridge/obelisk_system.py::ObeliskSystem.readout()`
 * or `lab/operable_dynamism_probe/results.json`. Never invents an independent JS definition of
 * L2 or L3, never infers readings from color or cell count, and never renders an undefined
 * reading ("no value") as numeric zero.
 */

const NUM_TOL = 1e-9;

function isFiniteNumber(v) {
  return typeof v === 'number' && Number.isFinite(v);
}

function fmtNum(v, digits = 3) {
  return isFiniteNumber(v) ? v.toFixed(digits) : null;
}

function fmtMissing(reason) {
  return `— (${reason})`;
}

/**
 * Normalize a single engine readout record into a display-ready strip row.
 *
 * Accepted input shapes:
 *  - Flat row (e.g. `lab/operable_dynamism_probe/results.json`):
 *      { label, L1?, capacity?, eta?, L2, L3, D, motion, purity, connectivity }
 *  - Direct `ObeliskSystem.readout()` dict:
 *      { label?, L1: { operative, reason? }, capacity?, eta?,
 *        L2: { value, status?, reason? }, L3: { value, status?, reason? },
 *        D: { value, status?, reason? }, L3_factors: { motion, purity, connectivity } }
 */
export function formatOperabilityRow(raw) {
  if (!raw || typeof raw !== 'object') {
    throw new TypeError('formatOperabilityRow expects an object');
  }

  const label = String(raw.label ?? 'unnamed');
  const l1Obj = raw.L1 && typeof raw.L1 === 'object' ? raw.L1 : null;
  const operative = l1Obj ? Boolean(l1Obj.operative) : raw.L1 !== false;
  const l1Reason = (l1Obj && l1Obj.reason) || raw.L1_reason || 'L1 off';

  const capacity = raw.capacity === undefined ? (raw.Q_capacity ?? null) : raw.capacity;
  const eta = raw.eta ?? null;

  const l2Val = raw.L2 && typeof raw.L2 === 'object' ? raw.L2.value : raw.L2;
  const l3Val = raw.L3 && typeof raw.L3 === 'object' ? raw.L3.value : raw.L3;
  const dVal = raw.D && typeof raw.D === 'object' ? raw.D.value : raw.D;

  const factors = raw.L3_factors && typeof raw.L3_factors === 'object' ? raw.L3_factors : raw;
  const motion = factors.motion ?? null;
  const purity = factors.purity ?? null;
  const connectivity = factors.connectivity ?? null;

  const warnings = [];

  // 1. Inoperative (L1 off): neither reading nor D has a value ([R-042]).
  if (!operative) {
    return {
      label,
      operative: false,
      state: 'inoperative',
      capacity: isFiniteNumber(capacity) ? capacity : null,
      eta: isFiniteNumber(eta) ? eta : null,
      L2: null,
      L3: null,
      D: null,
      factors: { motion: null, purity: null, connectivity: null },
      display: {
        L1: `off (${l1Reason})`,
        capacity: isFiniteNumber(capacity) ? fmtNum(capacity) : fmtMissing('missing Q*'),
        L2: fmtMissing(`inoperative: ${l1Reason}`),
        L3: fmtMissing(`inoperative: ${l1Reason}`),
        D: fmtMissing(`inoperative: ${l1Reason}`),
        primaryPair: `L2 = ${fmtMissing('inoperative')}, L3 = ${fmtMissing('inoperative')}`,
        motion: fmtMissing('inoperative'),
        purity: fmtMissing('inoperative'),
        connectivity: fmtMissing('inoperative'),
      },
      warnings,
    };
  }

  // 2. Missing declared positive capacity Q* ([R-045]): never fit a constant.
  const capacityExplicitlyMissing =
    ('capacity' in raw || 'Q_capacity' in raw) && (!isFiniteNumber(capacity) || capacity <= 0);
  if (capacityExplicitlyMissing || (!isFiniteNumber(l2Val) && l2Val === null)) {
    const reason = 'missing Q*';
    return {
      label,
      operative: true,
      state: 'missing_capacity',
      capacity: null,
      eta: isFiniteNumber(eta) ? eta : null,
      L2: null,
      L3: isFiniteNumber(l3Val) ? l3Val : null,
      D: null,
      factors: {
        motion: isFiniteNumber(motion) ? motion : null,
        purity: isFiniteNumber(purity) ? purity : null,
        connectivity: isFiniteNumber(connectivity) ? connectivity : null,
      },
      display: {
        L1: 'on',
        capacity: fmtMissing(reason),
        L2: fmtMissing(reason),
        L3: isFiniteNumber(l3Val) ? fmtNum(l3Val) : fmtMissing(reason),
        D: fmtMissing(reason),
        primaryPair: `L2 = ${fmtMissing(reason)}, L3 = ${isFiniteNumber(l3Val) ? fmtNum(l3Val) : fmtMissing(reason)}`,
        motion: isFiniteNumber(motion) ? fmtNum(motion) : fmtMissing(reason),
        purity: isFiniteNumber(purity) ? fmtNum(purity) : fmtMissing(reason),
        connectivity: isFiniteNumber(connectivity) ? fmtNum(connectivity) : fmtMissing(reason),
      },
      warnings,
    };
  }

  // 3. Rest (L2 = 0): L3 has no value, D = 0 ([R-042]).
  if (isFiniteNumber(l2Val) && l2Val <= NUM_TOL) {
    if (isFiniteNumber(l3Val)) {
      warnings.push('L3 should have no value at rest (L2 = 0)');
    }
    if (isFiniteNumber(dVal) && Math.abs(dVal) > NUM_TOL) {
      warnings.push(`D=${dVal} expected 0 at rest`);
    }
    return {
      label,
      operative: true,
      state: 'rest',
      capacity: isFiniteNumber(capacity) ? capacity : null,
      eta: isFiniteNumber(eta) ? eta : 0,
      L2: 0,
      L3: null,
      D: 0,
      factors: {
        motion: isFiniteNumber(motion) ? motion : null,
        purity: isFiniteNumber(purity) ? purity : null,
        connectivity: isFiniteNumber(connectivity) ? connectivity : null,
      },
      display: {
        L1: 'on',
        capacity: isFiniteNumber(capacity) ? fmtNum(capacity) : 'declared',
        L2: fmtNum(0),
        L3: fmtMissing('rest: L2 = 0'),
        D: fmtNum(0),
        primaryPair: `L2 = ${fmtNum(0)}, L3 = ${fmtMissing('rest: L2 = 0')}`,
        motion: isFiniteNumber(motion) ? fmtNum(motion) : fmtMissing('rest'),
        purity: isFiniteNumber(purity) ? fmtNum(purity) : fmtMissing('rest'),
        connectivity: isFiniteNumber(connectivity) ? fmtNum(connectivity) : fmtMissing('rest'),
      },
      warnings,
    };
  }

  // 4. Operative and excited (L2 > 0): check canon identities against engine outputs.
  const overCapacity =
    isFiniteNumber(eta) && isFiniteNumber(capacity) && capacity > 0 && eta > capacity + NUM_TOL;
  const atCapacity = isFiniteNumber(l2Val) && Math.abs(l2Val - 1.0) <= 1e-6;

  if (isFiniteNumber(motion) && isFiniteNumber(purity) && isFiniteNumber(connectivity) && isFiniteNumber(l3Val)) {
    const expectedL3 = 1.0 - motion * purity * connectivity;
    if (Math.abs(l3Val - expectedL3) > 1e-6) {
      warnings.push(`L3=${l3Val} mismatches 1 - motion*purity*connectivity=${expectedL3}`);
    }
  }
  if (isFiniteNumber(l2Val) && isFiniteNumber(l3Val) && isFiniteNumber(dVal)) {
    const expectedD = l2Val * (1.0 - l3Val);
    if (Math.abs(dVal - expectedD) > 1e-6) {
      warnings.push(`D=${dVal} mismatches L2*(1-L3)=${expectedD}`);
    }
  }

  const isExcitedStasis = isFiniteNumber(l3Val) && l3Val >= 1.0 - 1e-6 && isFiniteNumber(dVal) && dVal <= 1e-6;
  let state = 'active';
  if (isExcitedStasis) {
    state = 'excited_stasis';
  } else if (overCapacity) {
    state = 'over_capacity';
  } else if (atCapacity) {
    state = 'at_capacity';
  }

  const l2Tag = overCapacity ? `${fmtNum(l2Val)} (capped; eta > Q*)` : fmtNum(l2Val);
  const l3Str = isFiniteNumber(l3Val) ? fmtNum(l3Val) : fmtMissing('unavailable');
  const dStr = isFiniteNumber(dVal) ? fmtNum(dVal) : fmtMissing('unavailable');

  return {
    label,
    operative: true,
    state,
    capacity: isFiniteNumber(capacity) ? capacity : null,
    eta: isFiniteNumber(eta) ? eta : null,
    L2: l2Val,
    L3: isFiniteNumber(l3Val) ? l3Val : null,
    D: isFiniteNumber(dVal) ? dVal : null,
    factors: {
      motion: isFiniteNumber(motion) ? motion : null,
      purity: isFiniteNumber(purity) ? purity : null,
      connectivity: isFiniteNumber(connectivity) ? connectivity : null,
    },
    display: {
      L1: 'on',
      capacity: isFiniteNumber(capacity) ? fmtNum(capacity) : 'declared',
      L2: l2Tag,
      L3: l3Str,
      D: dStr,
      primaryPair: `L2 = ${l2Tag}, L3 = ${l3Str}`,
      motion: isFiniteNumber(motion) ? fmtNum(motion) : fmtMissing('n/a'),
      purity: isFiniteNumber(purity) ? fmtNum(purity) : fmtMissing('n/a'),
      connectivity: isFiniteNumber(connectivity) ? fmtNum(connectivity) : fmtMissing('n/a'),
    },
    warnings,
  };
}

function escapeHtml(str) {
  return String(str)
    .replaceAll('&', '&amp;')
    .replaceAll('<', '&lt;')
    .replaceAll('>', '&gt;')
    .replaceAll('"', '&quot;');
}

/**
 * Render a WebGL-independent HTML event strip table for an array of engine readouts.
 * Primary pair (L2, L3) precedes derived D per [R-042].
 */
export function renderOperabilityStripHtml(rawRows) {
  const rows = rawRows.map(formatOperabilityRow);
  const body = rows
    .map(
      (r) =>
        `<tr data-label="${escapeHtml(r.label)}" data-state="${escapeHtml(r.state)}">` +
        `<td>${escapeHtml(r.label)}</td>` +
        `<td>${escapeHtml(r.display.L1)}</td>` +
        `<td>${escapeHtml(r.display.capacity)}</td>` +
        `<td>${escapeHtml(r.display.L2)}</td>` +
        `<td>${escapeHtml(r.display.L3)}</td>` +
        `<td>${escapeHtml(r.display.D)}</td>` +
        `<td>${escapeHtml(r.display.motion)}</td>` +
        `<td>${escapeHtml(r.display.purity)}</td>` +
        `<td>${escapeHtml(r.display.connectivity)}</td>` +
        `</tr>`,
    )
    .join('\n');
  return (
    `<table class="obelisk-operability-strip" data-contract="R-042,R-045,R-046">\n` +
    `<thead><tr><th>Event</th><th>L1</th><th>Q*</th><th>L2</th><th>L3</th><th>D</th>` +
    `<th>Motion</th><th>Purity</th><th>Connectivity</th></tr></thead>\n` +
    `<tbody>\n${body}\n</tbody>\n</table>`
  );
}
