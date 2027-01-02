# writes begins.obl. One record of ten things, taken from two worlds. In world 0 its first two things were given. In world 1 nothing is given: a(t) was made of a(t-1) and a(t-2), for all t back, and the record starts at a(0), a(-1).
import itertools
def world(w):
    first=('a',0),('a',-1)
    kind=lambda c: (c[1]%3)+1 if c[0]=='a' else kind(c[0])^kind(c[1])      # 1,2,3; two different ones make the third
    makers=lambda c: (None if w==0 else (('a',c[1]-1),('a',c[1]-2))) if c[0]=='a' else c
    rec=list(first)
    for _ in range(2):
        rec+= [ (u,v) for u in rec for v in rec if kind(u)!=kind(v) and (u,v) not in rec]
        rec=rec[:10]
    return rec,kind,makers
rows=[]
for w in (0,1):
    rec,kind,makers=world(w)
    for i,c in enumerate(rec):
        for j,d in enumerate(rec):
            m=makers(c)
            seen = m is not None and m[0] in rec and m[1] in rec       # is the making of c in the record?
            rows.append(dict(c=i,d=j,is_other=int(kind(c)!=kind(d)),left=int(seen and m[0]==d),right=int(seen and m[1]==d),explained=int(seen),was_made=int(m is not None),w=w))
bit=lambda xs:'['+', '.join('bit(%d)'%x for x in xs)+']'
out=['# Written by begins.py. One record of ten things, from two worlds: in one its first two things were given, in the other nothing is ever given. A case: a world and two things c, d of the record. %d cases.'%len(rows),'model Pair {','  port [x, y]','  compare = [[0, 1], [1, 0]]','}']
for k in range(4): out.append('read c%d = %s'%(k,bit([r['c']>>k&1 for r in rows])))
for k in range(4): out.append('read d%d = %s'%(k,bit([r['d']>>k&1 for r in rows])))
for n in ('is_other','left','right','explained','was_made'): out.append('read %s = %s'%(n,bit([r[n] for r in rows])))
ids=', '.join(['c%d'%k for k in range(4)]+['d%d'%k for k in range(4)])
out+=['# who is other to whom, and what was made of what in the record, are the same in both worlds']+['prove covers([%s], %s)'%(ids,q) for q in ('is_other','left','right','explained')]
out+=['# everything the record holds does not tell whether a thing was made at all','refute covers([%s, is_other, left, right, explained], was_made)'%ids,
'# what is explained was made; what is not explained is free: given, or made before','prove force([explained], LAB1, was_made, 1)','prove force([explained], LAB0, was_made, "free")']
lab=rows[0]['explained']; out=[o.replace('LAB1',str(0 if lab==1 else 1)).replace('LAB0',str(0 if lab==0 else 1)) for o in out]
open('begins.obl','w').write('\n'.join(out)+'\n'); print(len(rows))
