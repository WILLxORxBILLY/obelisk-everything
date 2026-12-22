# tracker #91 review probe: recount distinct steps under readings A, stand-in B, Option E (trim), C from runs85.json
import json, sys, datetime as dt
R = sys.argv[1]
d = json.load(open(R))
def gaps(looks):
    ds=[dt.date.fromisoformat(l[0]) for l in looks]
    return [(b-a).days for a,b in zip(ds,ds[1:])]
def key(w, l1, l2): return (w.lower(), tuple(sorted(l1[1])), tuple(sorted(l2[1])))
A=set();B=set();E=set();C=set(); diffs=[]; ties=[]
for r in d['clause']:
    lk=r['looks']; g=gaps(lk); w=r['writer']
    wins=list(zip(lk,lk[1:]))
    for a,b in wins: A.add(key(w,a,b))
    standin = len(lk)>=3 and g[0]>14 and g[0]>=3*max(g[1:])
    optE = len(lk)>=3 and g[0]>=3*max(g[1:])
    if len(lk)>=3 and g[0]==3*max(g[1:]): ties.append((w,r['subject'],g))
    lb = lk[1:] if standin else lk
    le = lk[1:] if optE else lk
    for a,b in zip(lb,lb[1:]): B.add(key(w,a,b))
    for a,b in zip(le,le[1:]): E.add(key(w,a,b))
    for (a,b),gg in zip(wins,g):
        if gg<=14: C.add(key(w,a,b))
    if standin!=optE: diffs.append((w,r['subject'],g,len(lk)))
print('distinct steps A',len(A),'B stand-in',len(B),'Option E',len(E),'C',len(C))
print('stands where Option E and stand-in differ:',diffs)
print('Option E exact ties (first gap == 3 x longest other):',ties)
print('steps in stand-in B but not Option E:',sorted(B-E))
