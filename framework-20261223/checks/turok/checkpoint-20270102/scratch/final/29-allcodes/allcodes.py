"""Is the hiding forced for every pair of codes?  Only the weight-4 words matter at stage 1.
For a code: its weight-4 words; their one- and two-word data (A4 = number, P2 = ordered pairs sharing 2 places);
the signed three-word count S(code) = sum over ordered triples of weight-4 words of the sign-sum factor of their overlap class
(section 7v), as an exact polynomial in P, Q, R.  Do codes with the same (A4, P2) always have the same S?"""
import numpy as np, itertools, json, sympy as sp, sys
P,Q,R=sp.symbols('P Q R'); J=P*Q*R+P/(Q*R)+Q/(P*R)+R/(P*Q); a,b,c=P+1/P,Q+1/Q,R+1/R
def words4(basis,n):
    W=np.zeros(1,dtype=np.int64)
    for v in basis: W=np.concatenate([W,W^v])
    wt=np.array([bin(int(x)).count('1') for x in W]); return [set(i for i in range(n) if int(w)>>i&1) for w in W[wt==4]],wt
def data(ws):
    A4=len(ws); P2=sum(1 for x in ws for y in ws if len(x&y)==2); cl={}
    for x in ws:
        for y in ws:
            oxy=len(x&y)
            for z in ws:
                k=(oxy,len(x&z),len(y&z),len(x&y&z)); cl[k]=cl.get(k,0)+1
    return A4,P2,cl
def S(cl):                       # exact signed three-word count, overlaps (o12,o13,o23,t) of three weight-4 words
    tot=0
    for (o12,o13,o23,t),n in cl.items():
        nz=12-o12-o13-o23+t; tot+=n*2**nz*a**(o12-t)*b**(o13-t)*c**(o23-t)*J**t
    return sp.expand(sp.together(tot))
# --- length 16 (the twins) and 24 (the codes of section 7h)
def span_basis(B): return B
h8=[0b11110000,0b11001100,0b10101010,0b11111111]
L16={'e8 e8':[b<<(8*i) for i in range(2) for b in h8],'d16':[0b1111<<(2*i) for i in range(7)]+[sum(1<<(2*i) for i in range(8))]}
import os; CJ='../final/14-size24/codes.json' if os.path.exists('../final/14-size24/codes.json') else '../14-size24/codes.json'
D24=json.load(open(CJ)); L24={k:v['B'] for k,v in D24.items()}
res={}
for n,L in ((16,L16),(24,L24)):
    for nm,B in L.items():
        ws,_=words4(B,n); A4,P2,cl=data(ws); res[(n,nm)]=(A4,P2,cl)
def compare(group,label):
    out=[]
    for (k1,v1),(k2,v2) in itertools.combinations(group,2):
        same_cl=v1[2]==v2[2]; same_S=sp.simplify(S(v1[2])-S(v2[2]))==0
        out.append((k1,k2,same_cl,same_S))
    return out
print('length 16 and 24, codes with the same number of weight-4 words and the same two-word data:')
groups={}
for k,v in res.items(): groups.setdefault((k[0],v[0],v[1]),[]).append((k,v))
for g,mem in sorted(groups.items()):
    if len(mem)>1:
        for k1,k2,sc,ss in compare(mem,''):
            print('   length %d, A4=%d, P2=%d: %s vs %s: same triple data %s, same signed count %s'%(g[0],g[1],g[2],k1[1],k2[1],sc,ss))
# --- length 32: random walk by turns x -> x + B(x,u)u with u of weight 2 mod 4 (each step is checked: all weights stay multiples of 4)
rng=np.random.default_rng(int(sys.argv[1]) if len(sys.argv)>1 else 1)
def turn(B,u): return [x^u if bin(x&u).count('1')%2 else x for x in B]
def basis_from(B,n):
    piv={}
    for v in B:
        v=int(v)
        while v and (h:=v.bit_length()) in piv: v^=piv[h]
        if v: piv[v.bit_length()]=v
    return list(piv.values())
B=[ (int(x)|(int(y)<<16)) for x,y in zip(L16['e8 e8'],[0]*8)]+[int(y)<<16 for y in L16['d16']]   # e8 e8 + d16, length 32
seen={}; cur=B
for step in range(4000):
    u=int(rng.integers(1,1<<32))
    while bin(u).count('1')%4!=2: u=int(rng.integers(1,1<<32))
    nxt=basis_from(turn(cur,u),32)
    if len(nxt)!=16: continue
    ws,wt=words4(nxt,32)
    assert (wt%4==0).all()
    cur=nxt
    if step%10: continue
    A4,P2,cl=data(ws); key=tuple(sorted(cl.items()))
    if key not in seen: seen[key]=(A4,P2,cl)
print('\nlength 32: distinct sets of three-word data found: %d'%len(seen))
g32={}
for key,(A4,P2,cl) in seen.items(): g32.setdefault((A4,P2),[]).append(cl)
pairs=0; fails=[]
for (A4,P2),cls in sorted(g32.items()):
    for c1,c2 in itertools.combinations(cls,2):
        pairs+=1
        if sp.simplify(S(c1)-S(c2))!=0: fails.append((A4,P2))
print('   groups with the same (A4, P2) and different three-word data: %d groups, %d pairs compared'%(sum(1 for v in g32.values() if len(v)>1),pairs))
print('   pairs whose signed three-word counts differ: %d %s'%(len(fails),sorted(set(fails))[:10]))
