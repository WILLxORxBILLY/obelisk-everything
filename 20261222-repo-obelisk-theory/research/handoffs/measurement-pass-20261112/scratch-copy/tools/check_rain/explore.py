import csv, sys
from collections import Counter, defaultdict
F=sys.argv[1]
rows=list(csv.reader(open(F,encoding='utf-8-sig')))
h=rows[0]; d=[r for r in rows[1:] if any(c.strip() for c in r)]
print(len(d))
raw_sites=Counter(r[0] for r in d); print("raw site names",len(raw_sites), sorted(raw_sites))
print("stripped", len({r[0].strip() for r in d}), "upper-stripped", len({r[0].strip().upper() for r in d}))
print("cond raw", Counter(r[1] for r in d))
print("plot raw", Counter(r[2] for r in d).most_common(30))
# blank label row
for r in d:
    if r[6].strip()=='' : print("blank label row", r)
# experiments
E=defaultdict(lambda: defaultdict(list))
for r in d:
    E[(r[0].strip(),r[2].strip(),r[3].strip(),r[4].strip(),r[5].strip())][r[6].strip()].append(r)
print("exps",len(E))
# conditions mixed within exp
mix=[k for k,v in E.items() if len({r[1].strip() for rr in v.values() for r in rr})>1]; print("mixed cond", mix)
# condition per site
sc=defaultdict(set)
for r in d: sc[r[0].strip()].add(r[1].strip())
print("sites with both N and B", [s for s,c in sc.items() if len(c)>1])
# duplicated times within runs
for k,v in E.items():
    for lab,rr in v.items():
        ts=[r[7] for r in rr]
        dup=[t for t,c in Counter(ts).items() if c>1]
        if dup: print("dup times",k,lab,len(rr),dup[:5])
        # non-monotone order
        tn=[float(t) for t in ts if t not in ('NA','')]
        if any(b<a for a,b in zip(tn,tn[1:])): print("time goes back",k,lab,[ (a,b) for a,b in zip(tn,tn[1:]) if b<a][:3])
# runon values per run
for k,v in E.items():
    for lab,rr in v.items():
        ro=Counter(r[9].strip() for r in rr)
        nz=[x for x in ro if x not in ('0','NA','')]
        if nz and ro.get('0',0)>0 and lab!='DRY': pass
        if lab=='DRY' and nz: print("dry with runon", k, ro)
        if 'NA' in ro or '' in ro: print("runon NA",k,lab,ro)
# runon runs: are there rain=0 rows w/ runon? mixed?
mixed=0
for k,v in E.items():
    for lab,rr in v.items():
        ro=[r[9].strip() for r in rr]
        isro=[ (x.lower().startswith('rate') or (x not in('NA','') and float(x)>0)) for x in ro]
        if any(isro) and not all(isro): mixed+=1
print("runs with partial runon", mixed)
# NA rows
for r in d:
    if 'NA' in (r[7].strip(),r[8].strip(),r[10].strip()) or '' in (r[7].strip(),r[8].strip(),r[10].strip()): print("NA row", r[:11])
