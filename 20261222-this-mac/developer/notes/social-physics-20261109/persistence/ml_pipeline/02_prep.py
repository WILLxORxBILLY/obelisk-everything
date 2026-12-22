"""Steps 4-5: the five test movements' weekly series, exactly as declared in ../PREREGISTRATION.md section 2.
Agent-written 2026-11-09 after Gate A ("Approve Gate A", Billy, 2026-11-09).
Writes series/<movement>.csv (week, protest_log, counter_log, active_orgs_8w, attention) and prints only counts, unless
--step0 is given, which prints the step 0 construction check (the 5 largest weeks of each movement's and opposing series).
Run from persistence/: /Users/wrm/Developer/boyd-jeff/.venv/bin/python -I ml_pipeline/02_prep.py [--step0]
"""
import json
import re
import sys
from pathlib import Path

import numpy as np
import pandas as pd

HERE = Path(__file__).resolve().parent
P = HERE.parent
CM = Path('/Users/wrm/Developer/billy/notes/cone-model')   # the model folder (frozen; read only from here)
CCC = CM / 'dynamics-test' / 'ml_pipeline' / 'raw' / 'ccc'
OUT = HERE / 'series'
START, END = pd.Timestamp('2017-01-02'), pd.Timestamp('2025-12-22')
LOG = {}

_src = (CM / 'dynamics-test' / 'ml_pipeline' / '01_eda.py').read_text()
_g = {}
exec(_src[_src.index('MOVE = '):_src.index('COUNTER = ')], {'re': re}, _g)
BLM = _g['MOVE']

# section 2 of the pre-registration, verbatim
MOVES = {
    'climate': (r"climate|fossil fuel|green new deal|global warming|sunrise movement|fridays for future|extinction rebellion|\bcoal\b", None),
    'labour': (r"\bunions?\b|\bstrikes?\b|striking workers|collective bargaining|minimum wage|fight for (\$)?15|workers'? rights|labou?r rights",
               r"hunger strike|climate strike|student strike|rent strike|general strike for (palestine|gaza)"),
    'lgbtq': (r"\btrans\b|transgender|lgbt|queer|gay rights|same-sex|marriage equality|\bpride\b", r"white pride|proud boys"),
    'anti_asian': (r"asian hate|anti-asian|stop asian|aapi|asian americans?", None),
    'womens_rights': (r"women'?s march|me ?too|sexual (assault|harassment|violence)|violence against women|equal pay|equal rights amendment",
                      r"abortion|roe|reproductive|dobbs|planned parenthood"),
}
TRENDS = {'climate': 'climate', 'labour': 'labour', 'lgbtq': 'lgbtq', 'anti_asian': 'anti_asian', 'womens_rights': 'womens_rights'}
GENERIC = re.compile(r"^(general |local |area )?(protest[eo]rs?|demonstrators?|residents?|students?|community( members)?|"
                     r"activists?|citizens?|people|families|family( members)?|friends?( and family)?|supporters?|"
                     r"members of the public|locals?|youth|parents|teachers|workers|clergy|faith leaders|marchers|"
                     r"organizers|unknown|none|nan|na|others?|various|multiple groups|unspecified)$", re.I)
FILES = (('df_10808404.tab', '\t', 'actors', r',|;| and '), ('df_10822959.tab', '\t', 'organizations', r';'),
         ('ccc-phase3-public.csv', ',', 'organizations', r';'))


def monday(d):
    return (d - pd.to_timedelta(d.dt.weekday, unit='D')).dt.normalize()


def load_ccc():
    frames = []
    for f, sep, col, splitter in FILES:
        d = pd.read_csv(CCC / f, sep=sep, low_memory=False).drop_duplicates()
        cl = (d['claims'] if 'claims' in d.columns else d['claims_summary']).astype(str)
        frames.append(pd.DataFrame({'date': pd.to_datetime(d['date'], errors='coerce'), 'claims': cl,
                                    'valence': pd.to_numeric(d['valence'], errors='coerce'),
                                    'org': d[col].astype(str), 'split': splitter}))
    c = pd.concat(frames, ignore_index=True)
    c = c[c['date'].notna()].copy()
    c['week'] = monday(c['date'])
    return c


# Step 0 correction (2026-11-09, before any model ran; see PIPELINE.md step 0): omnibus protests whose claims list more
# than three demands are excluded from every movement, BLM included. Demands are split on ';' or on ', ' before
# for/against/in support/in solidarity/in honor/in memory/to (CCC phase 1 uses commas, phases 2-3 semicolons).
SPLIT = re.compile(r";|,\s*(?=(?:for|against|in support|in solidarity|in honor|in memory|to)\b)", re.I)
MAX_DEMANDS = 3


def n_demands(s):
    return sum(1 for x in SPLIT.split(str(s)) if x.strip())


def match(c):
    hits = {}
    for m, (pat, excl) in MOVES.items():
        h = c['claims'].str.contains(pat, case=False, regex=True)
        if excl:
            h &= ~c['claims'].str.contains(excl, case=False, regex=True)
        hits[m] = h
    n_match = sum(h.astype(int) for h in hits.values()) + c['claims'].str.contains(BLM).astype(int)
    multi = n_match >= 2
    LOG['multi-issue events excluded (two or more of the five patterns, or one plus BLM)'] = int(multi.sum())
    omni = c['claims'].map(n_demands) > MAX_DEMANDS
    hits['blm'] = c['claims'].str.contains(BLM)
    for m in hits:
        LOG[f'step 0 omnibus rule: {m} events with more than {MAX_DEMANDS} demands excluded'] = int((hits[m] & ~multi & omni).sum())
    return {m: h & ~multi & ~omni for m, h in hits.items()}


def org_names(org, splitter):
    names = [n.strip().strip('.').lower() for n in re.split(splitter, str(org))]
    return [n for n in names if n and not GENERIC.match(n)]


def trends(name, weeks):
    """Rules T1, T2, T4 of the BLM run: empty = 0; a Sunday-start week goes to the Monday after; the later window is
    rescaled to the earlier one by the median ratio over overlapping weeks where both are positive."""
    def load(f):
        d = pd.read_csv(P / 'raw' / 'trends' / f, comment='#').fillna(0)
        d['week'] = pd.to_datetime(d['week']) + pd.Timedelta(days=1)
        return d.set_index('week')['interest']
    a, b = load(f'{name}_2017_2021.csv'), load(f'{name}_2021_2025.csv')
    ov = a.index.intersection(b.index)
    ok = (a[ov] > 0) & (b[ov] > 0)
    r = float(np.median(a[ov][ok] / b[ov][ok])) if ok.any() else 1.0
    LOG[f'trends {name}: joined on {int(ok.sum())} overlapping weeks, later window x {r:.4f}'] = r
    return pd.concat([a[a.index < b.index.min()], b * r]).reindex(weeks).fillna(0.0)


def main():
    step0 = '--step0' in sys.argv
    c = load_ccc()
    hits = match(c)
    weeks = pd.date_range(START, END, freq='W-MON')
    OUT.mkdir(exist_ok=True)
    report = {}
    for m, h in hits.items():
        mv = c[h & c['valence'].isin([0, 1])]
        op = c[h & (c['valence'] == 2)]
        protest = mv.groupby('week').size().reindex(weeks, fill_value=0)
        counter = op.groupby('week').size().reindex(weeks, fill_value=0)
        per_week = {}
        for w, org, sp in zip(mv['week'], mv['org'], mv['split']):
            per_week.setdefault(w, set()).update(org_names(org, sp))
        active = [len(set().union(*[per_week.get(w2, set()) for w2 in weeks[max(0, i - 7):i + 1]])) for i in range(len(weeks))]
        S = pd.DataFrame({'week': weeks.date, 'protest_log': np.log1p(protest.to_numpy(float)),
                          'counter_log': np.log1p(counter.to_numpy(float)), 'active_orgs_8w': active,
                          'attention': trends(TRENDS[m], weeks).to_numpy(float) if m in TRENDS else np.nan})
        S.to_csv(OUT / f'{m}.csv', index=False)
        LOG[f'{m}: movement events, opposing events'] = [int(len(mv)), int(len(op))]
        if step0:
            report[m] = {'top_movement_weeks': [(str(w.date()), int(n)) for w, n in protest.nlargest(5).items()],
                         'top_opposing_weeks': [(str(w.date()), int(n)) for w, n in counter.nlargest(5).items()],
                         'claims_sample_top_week': mv[mv['week'] == protest.idxmax()]['claims'].head(5).str.slice(0, 140).tolist()}
    (HERE / 'prep_log.json').write_text(json.dumps(LOG, indent=2, default=str))
    print(json.dumps(LOG, indent=2, default=str))
    if step0:
        (HERE / 'step0.json').write_text(json.dumps(report, indent=2))
        print(json.dumps(report, indent=2))


if __name__ == '__main__':
    main()
