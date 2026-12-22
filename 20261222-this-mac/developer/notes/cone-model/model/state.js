/* state.js: the one state object, its defaults and its persistence. Agent-written 2026-11-07; schema version 2
   (H in place of kappa, the direction labelling) agent-written 2026-11-08 to SPEC "Version 3" item 9; schema version 3
   (facts may carry a compatibility c) agent-written 2026-11-08 to SPEC "Version 4" item 8. (Version 5's
   layers.room was removed in version 7; a stored state that has it is merged without it.) Version 9 adds level and
   trueProportions, version 10 depthReading, levelFamily and orderOnly; an older stored state gets their defaults
   through the merge. */
(function (root) {
  'use strict';
  var KEY = 'coneModel.state.v3', KEY_V2 = 'coneModel.state.v2', KEY_V1 = 'coneModel.state.v1', H_MIN = 0.1, H_MAX = 40;

  function defaults() {
    return {
      v: 3,
      H: 8,                   // depth of the floor in curvature units (S8); H = 8 is version 1's kappa = 4
      labels: 'cube',         // direction labels: 'cube' (contingent/necessary, one/many) or 'obelisk'
      level: 'flat',          // version 9: the level's shape, 'flat' (equal y), 'sphere' (equal distance from A), 'light'
      trueProportions: false, // version 9: draw the scene's vertical at 0.45 so the cone is at its true 45 degrees
      depthReading: 'distance', // version 10: depth reads 'distance' (curved level the cap) or 'time' (the bowl)
      levelFamily: true,      // version 10: draw six levels of the chosen kind
      orderOnly: false,       // version 10: the order-only (Penrose) picture, under the time reading only
      apex: [0, 0],
      depth: 0.6,
      dSplit: 1.0,
      layers: { cone: true, arcs: true, facts: true, record: true, cells: true },
      facts: [],              // { name, color, x, y, z, c? } with c, if given, the compatibility in (0, 1]
      record: null,           // { name, series: { times: [], facts: [] } }
      t: 0,                   // moment index into record.series.times
      sel: 0,                 // the record fact the Record, Cells and Wave facet sections read
      drift: { on: false, fact: 0 },
      wave: { params: [1, 0, 1, 0, 1, 0], s: 0, cell: 0 }
    };
  }

  /** Converts an older state once. Version 1: H = 2 kappa (limited to the slider's 0.1 to 40), labelling default,
      then as version 2. Version 2: only the version number changes. Returns { state, from, note }: from is the
      version converted (0 if none), note says whether H had to be limited. Anything else is returned as is. */
  function upgrade(s) {
    if (!s || !((s.v === 1 && s.kappa !== undefined) || (s.v === 2 && s.H !== undefined))) return { state: s, from: 0, note: '' };
    var o = JSON.parse(JSON.stringify(s)), from = o.v, note = '';
    if (o.v === 1) {
      var H = 2 * Number(o.kappa);
      if (!(H >= H_MIN)) { H = H_MIN; note = ' (H limited to ' + H_MIN + ')'; }
      if (H > H_MAX) { H = H_MAX; note = ' (H limited to ' + H_MAX + ')'; }
      delete o.kappa;
      o.H = H; o.labels = 'cube'; o.v = 2;
    }
    o.v = 3;
    return { state: o, from: from, note: note };
  }

  /** Returns { state, message }. A stored version 3 state is used as is; a stored version 2 or 1 state (under its
      own key) is converted once and saved as version 3; anything else is discarded. */
  function load() {
    var raw = null;
    try { raw = root.localStorage.getItem(KEY) || root.localStorage.getItem(KEY_V2) || root.localStorage.getItem(KEY_V1); }
    catch (e) { return { state: defaults(), message: 'browser storage unavailable; defaults loaded' }; }
    if (!raw) return { state: defaults(), message: 'defaults loaded' };
    try {
      var u = upgrade(JSON.parse(raw)), s = u.state;
      if (!s || s.v !== 3) {
        clear();
        return { state: defaults(), message: 'a saved state with a different schema version was discarded; defaults loaded' };
      }
      var st = merge(defaults(), s);
      if (u.from) { save(st); try { root.localStorage.removeItem(KEY_V2); root.localStorage.removeItem(KEY_V1); } catch (e) { /* ignore */ } }
      return { state: st, message: u.from ? 'converted from version ' + u.from + u.note : 'saved state restored' };
    } catch (e) {
      clear();
      return { state: defaults(), message: 'the saved state could not be read and was discarded; defaults loaded' };
    }
  }
  function merge(base, s) {
    Object.keys(base).forEach(function (k) {
      if (s[k] === undefined) return;
      if (base[k] && typeof base[k] === 'object' && !Array.isArray(base[k]) && s[k] && typeof s[k] === 'object') base[k] = merge(base[k], s[k]);
      else base[k] = s[k];
    });
    return base;
  }
  function save(state) {
    try { root.localStorage.setItem(KEY, JSON.stringify(state)); return true; } catch (e) { return false; }
  }
  function clear() {
    try { root.localStorage.removeItem(KEY); root.localStorage.removeItem(KEY_V2); root.localStorage.removeItem(KEY_V1); } catch (e) { /* ignore */ }
  }

  root.ConeState = { KEY: KEY, KEY_V2: KEY_V2, KEY_V1: KEY_V1, H_MIN: H_MIN, H_MAX: H_MAX, defaults: defaults, upgrade: upgrade,
                     load: load, save: save, clear: clear, merge: merge };
})(window);
