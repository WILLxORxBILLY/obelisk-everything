"""Next level of D = J x G for the length-48 patterns.  A term of D is a class of ordered word triples, read as its 7 region
sizes.  J = W3(e8+e8) - W3(d16+) in full (content.py).  At slot weights (4,4,8):
    D(n) = c J(n) + g1 J(n - 4 e_001)      (g1 = G's coefficient at region 001 size 4; c = G's constant)
At (4,4,4): D(n) = c J(n).  D = W3(code of d6^4 e7^2) - W3(code of d4^4 d8^2 d10).  c = 1/8 from the blocks (section 7ag).
Checks c on the real codes, then asks whether one g1 fits the (4,4,8) equations: for the new pair, and, linearly, for any
weighted averages of the 120 sampled codes."""
import json, math
from fractions import Fraction as F
from content import W3, e8e8, d16, V
A=W3(e8e8); B=W3(d16); J={k:A.get(k,0)-B.get(k,0) for k in set(A)|set(B)}
rows=[json.loads(l) for l in open('fps.jsonl')]; C=json.load(open('classes.json'))
P1,P2='d4^4 d8^2 d10','d6^4 e7^2'
def region(key):
    w1,w2,w3,o12,o13,o23,t=key
    r={(1,1,1):t,(1,1,0):o12-t,(1,0,1):o13-t,(0,1,1):o23-t,(1,0,0):w1-o12-o13+t,(0,1,0):w2-o12-o23+t,(0,0,1):w3-o13-o23+t}
    return tuple(r[v] for v in V)
def bywt(c,wts):
    out={}
    for k,v in c.items():
        key=tuple(map(int,k.split(',')))
        if key[:3]==wts: out[region(key)]=v
    return out
codes={q:[bywt(c,(4,4,4)) | {('448',)+region(tuple(map(int,k.split(',')))):v for k,v in c.items() if tuple(map(int,k.split(',')))[:3]==(4,4,8)} for c,r in zip(C,rows) if r['pattern']==q] for q in (P1,P2)}
# 4,4,4 level: c from the new pair (first code of each pattern)
a,b=codes[P2][0],codes[P1][0]
D444={k:a.get(k,0)-b.get(k,0) for k in set(a)|set(b) if k[0]!='448'}
ratios={F(v,J[k]) for k,v in D444.items() if v} | ({F(0)} if any(D444.get(k,0)==0 and J.get(k,0)!=0 for k in J if sum(k)==12 and False) else set())
print('level (4,4,4): D = c J with c in %s  (blocks give 1/8)'%sorted(ratios))
c=F(1,8); e001=V.index((0,0,1))
K448=sorted({k[1:] for q in codes for x in codes[q] for k in x if k[0]=='448'}|{k for k in J if (sum(n for v,n in zip(V,k) if v[0]),sum(n for v,n in zip(V,k) if v[1]),sum(n for v,n in zip(V,k) if v[2]))==(4,4,8)})
def shift(n):
    if n[e001]<4: return 0
    m=list(n); m[e001]-=4; return J.get(tuple(m),0)
Jc=[J.get(n,0) for n in K448]; Js=[shift(n) for n in K448]
print('level (4,4,8): classes %d; J has %d of them; shifted J has %d'%(len(K448),sum(1 for x in Jc if x),sum(1 for x in Js if x)))
vec=lambda x:[x.get(('448',)+n,0) for n in K448]
def fits(dv):
    r=[F(x)-c*y for x,y in zip(dv,Jc)]
    g=None
    for x,s in zip(r,Js):
        if s==0:
            if x!=0: return False,None
        else:
            q=x/s
            if g is None: g=q
            elif q!=g: return False,None
    return True,g
d0=[x-y for x,y in zip(vec(codes[P2][0]),vec(codes[P1][0]))]
ok,g=fits(d0); print('the new pair: one g1 fits all (4,4,8) equations: %s%s'%(ok,'' if not ok else ', g1 = %s'%g))
# which classes break it: residual on classes where shifted J is 0
r=[F(x)-c*y for x,y in zip(d0,Jc)]
bad=[(n,r[i]) for i,n in enumerate(K448) if Js[i]==0 and r[i]!=0]
print('   classes with no G term (shifted J = 0) but a nonzero residual: %d'%len(bad))
# linear version over the sample: is (d0 - c Jc) in span(within-pattern variations, shifted J)?
def rank(vs):
    red=[]
    for v in vs:
        w=[F(x) for x in v]
        for pc,bv in red:
            if w[pc]: q=w[pc]/bv[pc]; w=[x-q*y for x,y in zip(w,bv)]
        nz=next((j for j,x in enumerate(w) if x),None)
        if nz is not None: red.append((nz,w))
    return len(red)
var=[]
for q in (P1,P2):
    ref=vec(codes[q][0]); var+=[[x-y for x,y in zip(vec(z),ref)] for z in codes[q][1:]]
base=var+[Js]; rr=[F(x)-c*y for x,y in zip(d0,Jc)]
r0=rank(base); r1=rank(base+[rr])
print('linear test over 120 codes: rank of variations + shifted J: %d; with the residual: %d -> residual in the span: %s'%(r0,r1,r0==r1))
print('rank of the within-pattern variation alone at (4,4,8): first %d, second %d, both %d'%(rank(var[:59]),rank(var[59:]),rank(var)))
