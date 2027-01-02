"""For cross-pattern code pairs with the same number of weight-8 words: which parts of the fingerprint differ?
Parts: pairs of weight-4 words (fixed by the blocks), weight-4 with weight-8 (by overlap), weight-8 with weight-8 (by overlap)."""
import json, collections
rows=[json.loads(l) for l in open('glue.jsonl') if json.loads(l)['basis']]
def parts(fp):
    g=collections.defaultdict(dict)
    for k,v in fp.items():
        a,b,o=map(int,k.split(','))
        if a==4 and b==4: g['4-4'][o]=v
        elif a==8 and b==8: g['8-8'][o]=v
        elif a==4: g['4-8'][o]=v
    return g
P1=[r for r in rows if r['pattern']=='d4^4 d8^2 d10']; P2=[r for r in rows if r['pattern']=='d6^4 e7^2']
print('codes: %d and %d'%(len(P1),len(P2)))
seen=set(); n=0; same=collections.Counter()
for a in P1:
    for b in P2:
        A8a=a['fp'].get('8,8,8',0); A8b=b['fp'].get('8,8,8',0)
        if A8a!=A8b: continue
        ga,gb=parts(a['fp']),parts(b['fp']); n+=1
        flags=tuple(ga[k]==gb[k] for k in ('4-4','4-8','8-8')); same[flags]+=1
        if (A8a,flags) not in seen:
            seen.add((A8a,flags)); print('A8=%d: same 4-4 %s, same 4-8 %s, same 8-8 %s;  4-8 by overlap 0,2,4: %s vs %s;  8-8 by overlap 0..8: %s vs %s'%(
                A8a,*flags,[ga['4-8'].get(o,0) for o in (0,2,4)],[gb['4-8'].get(o,0) for o in (0,2,4)],[ga['8-8'].get(o,0) for o in (0,2,4,6,8)],[gb['8-8'].get(o,0) for o in (0,2,4,6,8)]))
print('cross pairs with equal A8: %d; by which parts agree (4-4, 4-8, 8-8): %s'%(n,dict(same)))
# inside each pattern: is the 8-8 part fixed by the 4-8 part and A8?
for nm,P in (('d4^4 d8^2 d10',P1),('d6^4 e7^2',P2)):
    m={}
    for r in P:
        g=parts(r['fp']); key=(r['fp'].get('8,8,8',0),tuple(sorted(g['4-8'].items()))); m.setdefault(key,set()).add(tuple(sorted(g['8-8'].items())))
    print('%-15s codes %d; distinct (A8, 4-8 part): %d; of these, with more than one 8-8 part: %d'%(nm,len(P),len(m),sum(1 for v in m.values() if len(v)>1)))
