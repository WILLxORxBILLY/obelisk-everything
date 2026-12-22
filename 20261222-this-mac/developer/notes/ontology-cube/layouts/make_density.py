#!/usr/bin/env python3
"""Black Lives Matter as densities over the ontology cube.

Each fact's standing at each time slice is a mixture of components, one per sub-population
or stratum, with weight w (population share), mean m = (x, y, z) and spread s = (sx, sy, sz).
The page samples the mixture as a cloud. Rules used to turn the evidence (research/03) into
components are written in DENSITY-MODEL.md beside this file. Every value is a rule-based
estimate, not a measurement. Agent-written 2026-11-07.

Usage: python3 make_density.py <outdir>   -> <outdir>/blm-density.json
"""
import json, os, sys

TIMES = ['2013', '2014', '2016', '2018', '2020-06', '2020-09', '2021', '2023', '2025']

# publicity factor standing in for common p-belief (rule R1)
PUB = {'2013': 0.3, '2014': 0.6, '2016': 0.6, '2018': 0.6, '2020-06': 0.95, '2020-09': 0.9, '2021': 0.8, '2023': 0.7, '2025': 0.65}

# spreads (rule R4): public claims are diffuse, institutional facts sharp
S_PUBLIC = [0.08, 0.05, 0.12]
S_NORM = [0.08, 0.08, 0.12]
S_STATUTES = [0.10, 0.01, 0.06]
S_FEDERAL = [0.03, 0.005, 0.03]
S_BEARER = [0.05, 0.03, 0.10]

def comp(name, w, m, s):
    return {'name': name, 'w': w, 'm': m, 's': s}

def pub_claim(support_by_time, x_by_time, y):
    """Two components, Democratic-leaning and Republican-leaning halves of the adult public (rule R2).
    support_by_time: {t: (dem_share, rep_share)} as fractions of each half holding the claim.
    z = share x publicity (rule R1)."""
    dem_m, rep_m, s_d, s_r = {}, {}, {}, {}
    for t, (d, r) in support_by_time.items():
        xd, xr = x_by_time[t]
        dem_m[t] = [xd, y, round(d * PUB[t], 3)]
        rep_m[t] = [xr, y, round(r * PUB[t], 3)]
        s_d[t] = S_PUBLIC; s_r[t] = S_PUBLIC
    return [comp('Democratic-leaning half', 0.5, dem_m, s_d), comp('Republican-leaning half', 0.5, rep_m, s_r)]

facts = []

# F1  that police killings of Black Americans are a systemic injustice (descriptive claim, y low)
# support shares: pre-2020 from Civiqs shape and Pew 2017 (55 overall), 2020-25 from Pew by party (research/03 §2)
facts.append({'label': 'Systemic injustice (public claim)', 'colour': '#2b4c7e', 'components': pub_claim(
    {'2013': (0.12, 0.08), '2014': (0.40, 0.25), '2016': (0.70, 0.30), '2018': (0.75, 0.25),
     '2020-06': (0.91, 0.40), '2020-09': (0.88, 0.19), '2021': (0.85, 0.22), '2023': (0.84, 0.17), '2025': (0.84, 0.22)},
    {'2013': (0.10, 0.10), '2014': (0.15, 0.12), '2016': (0.22, 0.15), '2018': (0.25, 0.14),
     '2020-06': (0.40, 0.15), '2020-09': (0.42, 0.12), '2021': (0.50, 0.10), '2023': (0.48, 0.08), '2025': (0.45, 0.08)},
    0.15)})

# F2  that "Black lives matter" is an acceptable and expected thing to say (speech norm; y is the status share, rule R3)
f2 = pub_claim(
    {'2014': (0.25, 0.10), '2016': (0.55, 0.25), '2018': (0.55, 0.22),
     '2020-06': (0.97, 0.58), '2020-09': (0.90, 0.45), '2021': (0.88, 0.38), '2023': (0.85, 0.28), '2025': (0.78, 0.18)},
    {'2014': (0.05, 0.05), '2016': (0.12, 0.08), '2018': (0.14, 0.08),
     '2020-06': (0.50, 0.35), '2020-09': (0.52, 0.35), '2021': (0.55, 0.30), '2023': (0.50, 0.25), '2025': (0.45, 0.20)},
    0.5)
# y rises with the status share: institutions expected to utter it (2020-21), lapsing after
Y_NORM = {'2014': (0.45, 0.40), '2016': (0.50, 0.45), '2018': (0.52, 0.45), '2020-06': (0.88, 0.75), '2020-09': (0.86, 0.70),
          '2021': (0.82, 0.60), '2023': (0.78, 0.50), '2025': (0.72, 0.40)}
for i, c in enumerate(f2):
    for t in c['m']:
        c['m'][t][1] = Y_NORM[t][i]
        c['s'][t] = S_NORM
facts.append({'label': '“Black lives matter” speech norm', 'colour': '#8c2f39', 'components': f2})

# F4  state use-of-force statutes (constitutive; one component, the enacting states; spread across states in x)
facts.append({'label': 'State use-of-force statutes', 'colour': '#6b3f7a', 'components': [comp('enacting states', 1,
    {'2020-06': [0.45, 1.0, 0.70], '2020-09': [0.50, 1.0, 0.72], '2021': [0.58, 1.0, 0.78], '2023': [0.60, 1.0, 0.78], '2025': [0.58, 1.0, 0.75]},
    {t: S_STATUTES for t in ['2020-06', '2020-09', '2021', '2023', '2025']})]})

# F5  Juneteenth federal holiday (one bearer, one statute: the sharpest fact in the set)
facts.append({'label': 'Juneteenth federal holiday', 'colour': '#b08a3e', 'components': [comp('United States', 1,
    {'2021': [0.70, 1.0, 0.90], '2023': [0.78, 1.0, 0.92], '2025': [0.82, 1.0, 0.92]},
    {t: S_FEDERAL for t in ['2021', '2023', '2025']})]})

# F6  BLM as a plural subject (the bearer; z is irreducibility, not size; two components after 2016: Foundation vs network)
facts.append({'label': 'BLM as a plural subject', 'colour': '#2f6f6b', 'components': [
    comp('founders / Foundation', {'2013': 1, '2014': 0.6, '2016': 0.4, '2018': 0.35, '2020-06': 0.15, '2020-09': 0.2, '2021': 0.2, '2023': 0.2, '2025': 0.2},
         {'2013': [0.05, 0.85, 0.85], '2014': [0.10, 0.85, 0.80], '2016': [0.20, 0.90, 0.85], '2018': [0.22, 0.90, 0.85],
          '2020-06': [0.25, 0.90, 0.85], '2020-09': [0.28, 0.90, 0.85], '2021': [0.25, 0.90, 0.80], '2023': [0.20, 0.90, 0.80], '2025': [0.18, 0.90, 0.78]},
         {t: S_BEARER for t in TIMES}),
    comp('chapters / networked crowd', {'2014': 0.4, '2016': 0.6, '2018': 0.65, '2020-06': 0.85, '2020-09': 0.8, '2021': 0.8, '2023': 0.8, '2025': 0.8},
         {'2014': [0.08, 0.80, 0.45], '2016': [0.15, 0.85, 0.40], '2018': [0.18, 0.85, 0.35],
          '2020-06': [0.22, 0.80, 0.18], '2020-09': [0.25, 0.85, 0.28], '2021': [0.22, 0.85, 0.22], '2023': [0.18, 0.85, 0.20], '2025': [0.16, 0.85, 0.18]},
         {t: [0.06, 0.05, 0.14] for t in TIMES if t != '2013'})]})

# F7  that police are to be defended, "Blue Lives Matter" (countermovement; mirror partisan structure)
f7 = pub_claim(
    {'2014': (0.12, 0.40), '2016': (0.18, 0.70), '2018': (0.18, 0.85), '2020-06': (0.15, 0.80), '2020-09': (0.15, 0.88),
     '2021': (0.15, 0.90), '2023': (0.15, 0.90), '2025': (0.15, 0.92)},
    {'2014': (0.10, 0.15), '2016': (0.15, 0.30), '2018': (0.20, 0.40), '2020-06': (0.20, 0.35), '2020-09': (0.20, 0.40),
     '2021': (0.20, 0.45), '2023': (0.20, 0.50), '2025': (0.20, 0.60)},
    0.5)
Y_F7 = {'2014': (0.35, 0.40), '2016': (0.45, 0.70), '2018': (0.45, 0.75), '2020-06': (0.45, 0.70), '2020-09': (0.45, 0.70), '2021': (0.45, 0.75), '2023': (0.45, 0.75), '2025': (0.45, 0.80)}
for i, c in enumerate(f7):
    for t in c['m']:
        c['m'][t][1] = Y_F7[t][i]
facts.append({'label': 'Police to be defended (countermovement)', 'colour': '#556070', 'components': f7})

# F8  "defund the police" (demand; Democratic-leaning only, fading)
facts.append({'label': '“Defund the police”', 'colour': '#a65a2e', 'components': [
    comp('Democratic-leaning half', 0.5,
         {'2020-06': [0.10, 0.55, 0.45], '2020-09': [0.08, 0.55, 0.32], '2021': [0.05, 0.55, 0.20], '2023': [0.04, 0.55, 0.12], '2025': [0.03, 0.55, 0.08]},
         {t: S_PUBLIC for t in ['2020-06', '2020-09', '2021', '2023', '2025']}),
    comp('Republican-leaning half', 0.5,
         {'2020-06': [0.03, 0.50, 0.06], '2020-09': [0.03, 0.50, 0.04], '2021': [0.02, 0.50, 0.03]},
         {t: [0.03, 0.05, 0.05] for t in ['2020-06', '2020-09', '2021']})]})

def centre(v):
    """The rules above are written on [0, 1]; the cube's origin is its centre, so output is on [-1, 1]."""
    return round(2 * v - 1, 4)

def centred_facts(fs):
    out = []
    for f in fs:
        comps = []
        for c in f['components']:
            comps.append({'name': c['name'], 'w': c['w'],
                          'm': {t: [centre(v) for v in m] for t, m in c['m'].items()},
                          's': {t: [round(2 * v, 4) for v in sv] for t, sv in c['s'].items()}})
        out.append({'label': f['label'], 'colour': f['colour'], 'components': comps})
    return out

def main(outdir):
    os.makedirs(outdir, exist_ok=True)
    out = {'v': 3, 'range': [-1, 1], 'settings': {'caption': 'Black Lives Matter: the standing of key facts as densities over the cube, 2013 to 2025.'},
           'series': {'times': TIMES, 'facts': centred_facts(facts)}}
    path = os.path.join(outdir, 'blm-density.json')
    json.dump(out, open(path, 'w'), indent=1, ensure_ascii=False)
    nc = sum(len(f['components']) for f in facts)
    print('wrote', path, ':', len(facts), 'facts,', nc, 'components,', len(TIMES), 'slices')

if __name__ == '__main__':
    main(sys.argv[1] if len(sys.argv) > 1 else '.')
