"""Exhaustive classification for any pattern of d_2k, e7, e8 blocks and free places (length 48).  Class = integer: 2 bits per
d block (kind E0/E1/X0/X1, XOR law), 1 bit per e7 block (0 = e7 words, weights 0, 4; 1 = the other coset of its dual, weights
3, 7), 1 bit per free place; e8 has one class.  g1 = class of the all-ones word.  As classify2.py otherwise."""
import itertools, collections, sys, time, json
from functools import lru_cache
from bucket8 import djoint, dsingle
from classify import E8S, E8J
L7=[{0,1,3},{1,2,4},{2,3,5},{3,4,6},{4,5,0},{5,6,1},{6,0,2}]
E7C=[0]+[sum(1<<i for i in set(range(7))-l) for l in L7]
E7D=[x^127 for x in E7C]                         # the other coset (complements: weights 7 and 3)
assert sorted(bin(x).count('1') for x in E7D)==[3]*7+[7]
E7M={0:E7C,1:E7D}
def e7single(kd): return dict(collections.Counter(bin(x).count('1') for x in E7M[kd]))
@lru_cache(None)
def e7joint(a,b): return dict(collections.Counter((bin(x).count('1'),bin(y).count('1'),bin(x&y).count('1')) for x in E7M[a] for y in E7M[b]))
def m1(p,q):
    o=collections.Counter()
    for a,u in p.items():
        for b,v in q.items(): o[a+b]+=u*v
    return o
def mul3(p,q):
    o=collections.Counter()
    for (a,b,c),u in p.items():
        for (x,y,z),v in q.items():
            if a+x<=8 and b+y<=8 and c+z<=4: o[(a+x,b+y,c+z)]+=u*v
    return o
class Pattern:
    def __init__(self,blocks,nf):
        self.blocks=blocks; self.nf=nf; self.fields=[]; off=0
        for b in blocks:
            if b=='e8': continue
            w=1 if b=='e7' else 2; self.fields.append((b,off,w)); off+=w
        self.foff=off; self.dim=off+nf
        assert sum(7 if b=='e7' else 8 if b=='e8' else int(b[1:]) for b in blocks)+nf==48
    def parts(self,v): return [(b,(v>>o)&((1<<w)-1)) for b,o,w in self.fields],v>>self.foff
    def single(self,v):
        ps,s=self.parts(v); poly=collections.Counter({0:1})
        for b,kd in ps: poly=m1(poly,e7single(kd) if b=='e7' else dsingle(int(b[1:])//2,kd))
        for b in self.blocks:
            if b=='e8': poly=m1(poly,E8S)
        return {w+bin(s).count('1'):n for w,n in poly.items()}
    def joint(self,g,h):
        pg,sg=self.parts(g); ph,sh=self.parts(h); p=collections.Counter({(0,0,0):1})
        for (b,a),(_,c) in zip(pg,ph): p=mul3(p,e7joint(a,c) if b=='e7' else djoint(int(b[1:])//2,a,c))
        for b in self.blocks:
            if b=='e8': p=mul3(p,E8J)
        key=(bin(sg).count('1'),bin(sh).count('1'),bin(sg&sh).count('1'))
        return sum(v for (x,y,z),v in p.items() if (x+key[0],y+key[1],z+key[2])==(8,8,4))
    def g1(self):
        v=0
        for b,o,w in self.fields:
            kd=1 if b=='e7' else ((int(b[1:])//2)%2)          # all-ones: d_2k -> E1 if k odd, else E0; e7 -> the other coset
            v|=kd<<o
        return v|(((1<<self.nf)-1)<<self.foff)
def classify(P,log=print):
    half=P.dim//2; sing={v:P.single(v) for v in range(1<<P.dim)}
    adm={v for v in range(1,1<<P.dim) if all(w%4==0 for w in sing[v]) and min(sing[v])>=8}
    g1=P.g1(); assert g1 in adm
    codes=[]; seen=set(); t0=time.time()
    def dfs(S,cand,depth):
        if depth==half: codes.append(S); return
        for v in sorted(cand):
            if v!=min(v^x for x in S): continue
            T=S|frozenset(x^v for x in S)
            if T in seen: continue
            seen.add(T)
            nc={w for w in cand if w not in T and all((w^x) in adm for x in T)}
            dfs(T,nc,depth+1)
    S0=frozenset({0,g1}); dfs(S0,{v for v in adm if v not in S0 and (v^g1) in adm},1)
    jc={}; res=[]
    for C in codes:
        A8=sum(sing[v].get(8,0) for v in C)
        t=0
        for g in C:
            for h in C:
                if (g,h) not in jc: jc[(g,h)]=P.joint(g,h)
                t+=jc[(g,h)]
        res.append((A8,t))
    return len(adm),len(codes),len(seen),res,time.time()-t0
if __name__=='__main__':
    blocks=sys.argv[1].split('+'); nf=48-sum(7 if b=='e7' else 8 if b=='e8' else int(b[1:]) for b in blocks)
    P=Pattern(blocks,nf); na,nc,ns,res,dt=classify(P)
    c=collections.Counter(res)
    print(json.dumps({'pattern':sys.argv[1],'free':nf,'glue_dim':P.dim,'passing':na,'codes':nc,'visited':ns,'seconds':round(dt),'A8_t':[[a,t,n] for (a,t),n in sorted(c.items())]}))
