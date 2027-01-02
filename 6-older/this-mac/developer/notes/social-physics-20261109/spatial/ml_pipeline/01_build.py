"""Steps 1 and 4-5: county-by-week tables for the ten movements, exactly as declared in ../PREREGISTRATION.md sections 2-3.
Agent-written 2026-11-09 after Gate A ("yes", Billy, 2026-11-09). Nothing is fitted here.
Writes tables/<movement>.npz (Y movement events, O opposing events, K standing organisations, M_any all pattern
matches), tables/shared.npz (ALL events, Z omnibus events, county centroids, weeks, counties), tables/triggers.json,
and build_log.json. Prints counts only.
Run from spatial/: /Users/wrm/Developer/boyd-jeff/.venv/bin/python -I -B ml_pipeline/01_build.py
"""
import json
import re
from pathlib import Path

import numpy as np
import pandas as pd

HERE = Path(__file__).resolve().parent
OUT = HERE / 'tables'
CM = Path('/Users/wrm/Developer/billy/notes/cone-model')          # frozen model folder, read only
SP = Path('/Users/wrm/Developer/billy/notes/social-physics-20261109')
CCC = CM / 'dynamics-test' / 'ml_pipeline' / 'raw' / 'ccc'
WEEKS = pd.date_range('2017-01-02', '2025-12-22', freq='W-MON')
LOG = {}

_src = (CM / 'dynamics-test' / 'ml_pipeline' / '01_eda.py').read_text()
_g = {}
exec(_src[_src.index('MOVE = '):_src.index('COUNTER = ')], {'re': re}, _g)
BLM = _g['MOVE']

# section 2: patterns (development: BLM and generalization Amendment 1; sealed: persistence/ml_pipeline/02_prep.py)
PATTERNS = {
    'blm': (BLM, None),
    'gun': (r'gun|firearm|mass shooting|school shooting|shooting victims|gun violence|second amendment|2a|nra|assault weapon', r'police'),
    'abortion': (r'abortion|roe|reproductive|pro-choice|pro-life|planned parenthood|dobbs', None),
    'immigration': (r'immigra|\bice\b|deport|daca|refugee|asylum|border|migrant|travel ban|muslim ban', None),
    'israel_palestine': (r'palestin|gaza|israel|zionis|ceasefire|hamas|west bank', None),
    # step 0 correction 1 (2026-11-09): '\bcoal\b' removed; it caught the Warrior Met Coal miners' strike (labour)
    'climate': (r"climate|fossil fuel|green new deal|global warming|sunrise movement|fridays for future|extinction rebellion", None),
    'labour': (r"\bunions?\b|\bstrikes?\b|striking workers|collective bargaining|minimum wage|fight for (\$)?15|workers'? rights|labou?r rights",
               # step 0 correction 2 (2026-11-09): 'general strike for' widened to 'for|in' (a Palestine general strike)
               r"hunger strike|climate strike|student strike|rent strike|general strike (for|in) (palestine|gaza)"),
    'lgbtq': (r"\btrans\b|transgender|lgbt|queer|gay rights|same-sex|marriage equality|\bpride\b", r"white pride|proud boys"),
    'anti_asian': (r"asian hate|anti-asian|stop asian|aapi|asian americans?", None),
    'womens_rights': (r"women'?s march|me ?too|sexual (assault|harassment|violence)|violence against women|equal pay|equal rights amendment",
                      r"abortion|roe|reproductive|dobbs|planned parenthood"),
}
DEV = ['blm', 'gun', 'abortion', 'immigration', 'israel_palestine']
SEALED = ['climate', 'labour', 'lgbtq', 'anti_asian', 'womens_rights']
CHRON = {'blm': (CM / 'dynamics-test' / 'chronology' / 'triggers.csv', ['trigger_killing', 'trigger_video_release', 'verdict_or_charging_decision'])}
GEN_T = ['trigger_attack_or_killing', 'trigger_ruling_or_law', 'trigger_enforcement_action', 'trigger_escalation', 'trigger_video_or_leak']
for m in ['gun', 'abortion', 'immigration', 'israel_palestine']:
    CHRON[m] = (CM / 'generalization' / 'chronology' / f'{m}.csv', GEN_T)
for m in SEALED:
    CHRON[m] = (SP / 'persistence' / 'chronology' / f'{m}.csv', GEN_T)

SPLIT = re.compile(r";|,\s*(?=(?:for|against|in support|in solidarity|in honor|in memory|to)\b)", re.I)
GENERIC = re.compile(r"^(general |local |area )?(protest[eo]rs?|demonstrators?|residents?|students?|community( members)?|"
                     r"activists?|citizens?|people|families|family( members)?|friends?( and family)?|supporters?|"
                     r"members of the public|locals?|youth|parents|teachers|workers|clergy|faith leaders|marchers|"
                     r"organizers|unknown|none|nan|na|others?|various|multiple groups|unspecified)$", re.I)
FILES = (('df_10808404.tab', '\t', 'actors', r',|;| and '), ('df_10822959.tab', '\t', 'organizations', r';'),
         ('ccc-phase3-public.csv', ',', 'organizations', r';'))


def nchron(s):
    return sum(1 for p in re.split(r';\s*', str(s)) if re.search(r'(=|:)\s*yes\b', p, re.I) and 'extra' not in p.lower())


def load():
    frames = []
    for f, sep, col, sp in FILES:
        d = pd.read_csv(CCC / f, sep=sep, low_memory=False).drop_duplicates()
        cl = (d['claims'] if 'claims' in d.columns else d['claims_summary']).astype(str)
        online = pd.to_numeric(d['online'], errors='coerce').fillna(0) if 'online' in d.columns else 0
        frames.append(pd.DataFrame({'date': pd.to_datetime(d['date'], errors='coerce'), 'claims': cl.values,
                                    'valence': pd.to_numeric(d['valence'], errors='coerce').values,
                                    'fips': pd.to_numeric(d['fips_code'], errors='coerce').values,
                                    'lat': pd.to_numeric(d['lat'], errors='coerce').values,
                                    'lon': pd.to_numeric(d['lon'], errors='coerce').values,
                                    'online': np.asarray(online).astype(float) if not np.isscalar(online) else 0.0,
                                    'org': d[col].astype(str).values, 'split': sp}))
    c = pd.concat(frames, ignore_index=True)
    n0 = len(c)
    c = c[c['date'].notna()]
    LOG['events loaded, with a date'] = [n0, len(c)]
    drop = (c['online'] == 1) | c['fips'].isna()
    LOG['online or no county code, dropped'] = int(drop.sum())
    c = c[~drop].copy()
    c['fips'] = c['fips'].astype(int)
    c['week'] = (c['date'] - pd.to_timedelta(c['date'].dt.weekday, unit='D')).dt.normalize()
    c = c[(c['week'] >= WEEKS[0]) & (c['week'] <= WEEKS[-1])]
    c['ndem'] = c['claims'].map(lambda s: sum(1 for x in SPLIT.split(str(s)) if x.strip()))
    c['omni'] = c['ndem'] > 3
    LOG['events in window with a county'] = int(len(c))
    LOG['omnibus events (more than 3 demands)'] = int(c['omni'].sum())
    return c


def grid(sub, wi, ci, nW, nC):
    a = np.zeros((nW, nC), dtype=np.int32)
    np.add.at(a, (wi[sub], ci[sub]), 1)
    return a


def standing(mv, wi, ci, nW, nC):
    """K_it: distinct named organisations with events of this movement in county i in at least 4 distinct weeks
    among weeks t-26..t-1."""
    seen = {}
    for w, c, org, sp in zip(wi, ci, mv['org'].values, mv['split'].values):
        for n in re.split(sp, str(org)):
            n = n.strip().strip('.').lower()
            if n and not GENERIC.match(n):
                seen.setdefault((c, n), set()).add(w)
    K = np.zeros((nW, nC), dtype=np.int32)
    for (c, n), ws in seen.items():
        if len(ws) < 4:
            continue
        ind = np.zeros(nW + 1, dtype=np.int32)
        ind[1:][sorted(ws)] = 1                     # ind[w+1] = active in week w
        cs = np.cumsum(ind)                          # cs[k] = active weeks among 0..k-1
        t = np.arange(nW)
        cnt = cs[t] - cs[np.maximum(t - 26, 0)]      # weeks t-26..t-1
        K[:, c] += (cnt >= 4).astype(np.int32)
    return K, len(seen)


def main():
    OUT.mkdir(exist_ok=True)
    c = load()
    counties = np.array(sorted(c['fips'].unique()))
    cidx = {f: i for i, f in enumerate(counties)}
    nW, nC = len(WEEKS), len(counties)
    wi = ((c['week'] - WEEKS[0]).dt.days // 7).to_numpy()
    ci = c['fips'].map(cidx).to_numpy()
    base = c[(c['date'] < '2022-01-01')]
    cen = base.groupby('fips')[['lat', 'lon']].mean().reindex(counties)
    cen = cen.fillna(c.groupby('fips')[['lat', 'lon']].mean().reindex(counties))
    ALL = grid(np.ones(len(c), bool), wi, ci, nW, nC)
    Z = grid(c['omni'].to_numpy(), wi, ci, nW, nC)
    np.savez_compressed(OUT / 'shared.npz', ALL=ALL, Z=Z, counties=counties, lat=cen['lat'].to_numpy(), lon=cen['lon'].to_numpy(),
                        weeks=np.array([str(w.date()) for w in WEEKS]))
    LOG['counties'] = int(nC)
    LOG['weeks'] = int(nW)
    trig = {}
    for m, (pat, excl) in PATTERNS.items():
        hit = c['claims'].str.contains(pat) if isinstance(pat, re.Pattern) else c['claims'].str.contains(pat, case=False, regex=True)
        if excl:
            hit &= ~c['claims'].str.contains(excl, case=False, regex=True)
        hit = hit.to_numpy()
        val = c['valence'].to_numpy()
        keep = hit & ~c['omni'].to_numpy()
        mov = keep & np.isin(val, [0, 1])
        opp = keep & (val == 2)
        Y = grid(mov, wi, ci, nW, nC)
        O = grid(opp, wi, ci, nW, nC)
        M_any = grid(hit, wi, ci, nW, nC)
        K, pairs = standing(c[mov], wi[mov], ci[mov], nW, nC)
        np.savez_compressed(OUT / f'{m}.npz', Y=Y, O=O, K=K, M_any=M_any)
        path, types = CHRON[m]
        A = pd.read_csv(path)
        A['n'] = A['in_independent_chronologies'].map(nchron)
        A['d'] = pd.to_datetime(A['date'].astype(str).str.slice(0, 10), errors='coerce')
        q = A[A['type'].isin(types) & (A['status'] == 'established') & (A['n'] >= 1) & A['d'].notna()]
        trig[m] = sorted(str(d.date()) for d in q['d'])
        LOG[m] = {'movement events': int(Y.sum()), 'opposing events': int(O.sum()), 'counties ever active': int((Y.sum(0) > 0).sum()),
                  'org-county pairs': pairs, 'county-weeks with K>0': int((K > 0).sum()), 'qualifying triggers': len(trig[m]),
                  'group': 'development' if m in DEV else 'sealed'}
    (OUT / 'triggers.json').write_text(json.dumps(trig, indent=1))
    (HERE / 'build_log.json').write_text(json.dumps(LOG, indent=2))
    print(json.dumps(LOG, indent=2))


if __name__ == '__main__':
    main()
