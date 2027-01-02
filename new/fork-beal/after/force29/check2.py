"""Recheck the reported failures by constructing actual solution spaces."""
from pathlib import Path
import sys,json,subprocess,struct
from functools import reduce
from operator import xor
def peer(path):
    return subprocess.check_output(['git','-C',sys.argv[1],'show',
        '7d75c6f61cfb57a47a90dbd2bfa04551af0d3324:new/blueprint-demand33/generated/'+path])
r=peer('derived.bin')
assert r==Path('../dual27/peer/raw.bin').read_bytes()
Y=struct.unpack('<8192Q',r)
I=[j for j in range(1024)if any(y!=j<<48 for y in Y[8*j:8*j+8])]
assert I==json.load(open('core.json'))['keys']
A=json.load(open('inverse.json'))
assert A['keys']==I and A['masks']==json.loads(peer('sender.json'))
p=json.loads(peer('Recover.json'))
for x,y in zip(I,A['codes'],strict=True):
    v=[0,1]+[y>>i&1 for i in range(8)]
    for o,a,b in p['gates']:v.append(v[a]^v[b]if o=='other'else v[a]&v[b])
    assert x==sum(v[i]<<j for j,i in enumerate(p['outputs']))==A['full'][y]
print('peer gate replay',len(I),'keys',sum(o=='change'for o,*_ in p['gates']),'products',
    sum(o=='other'for o,*_ in p['gates']),'XORs')
sys.path.insert(0,str(Path.cwd()))
from sections import groups,quad
def independent(vectors):
    b={}
    for v in vectors:
        while v:
            i=v&-v
            if i not in b:b[i]=v;break
            v^=b[i]
    return b
for t in (1,2):
    q=2+t;Q=quad[8-t];w=max(Q).bit_length()
    assert w==[0,29,22][t]
    data=json.load(open(str(t)+'.data'))
    for _,*fields in data:
        K=fields[:q];y,c,dim,small=fields[q:]
        P,_,_=groups(K)
        def answer(g):
            if t==1:return 0
            if len(P[g])==4:return reduce(xor,P[g])
            full=[i for i,F in enumerate(P) if len(F)==4]
            # Two translates of a strict majority must intersect.
            a=full[0]
            b=next(b for b in full if len(P[g^a^b])==4)
            return answer(a)^answer(b)^answer(g^a^b)
        assert answer(y)==c
        null=[1<<i for i in range(q*w)]
        for j,F in enumerate(P):
            if len(F)<t+1:continue
            if len(F)==3:F.append(reduce(xor,F)^answer(j))
            for a in range(1,1<<q):
                if len({(a&k).bit_count()%2 for k in F})>1:continue
                h=sum(Q[j]<<(i*w)for i in range(q)if a>>i&1)
                odd=[v for v in null if (h&v).bit_count()%2]
                if not odd:continue
                pivot=odd[-1]
                null.remove(pivot)
                null=[v^pivot if (h&v).bit_count()%2 else v for v in null]
        assert dim==len(null)
        L=[sum(((Q[y]&(v>>(i*w))).bit_count()%2)<<i for i in range(q)) for v in null]
        assert len(independent([c]+L))-int(bool(c))==small<t
    print('independent nullspace',t,len(data),'verified')
