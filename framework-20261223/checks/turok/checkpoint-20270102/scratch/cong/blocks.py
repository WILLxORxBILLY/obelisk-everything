"""The weight-4 words of a doubly-even code split into blocks d_2k, e7, e8 (words in different blocks share no place).
The signed three-word count depends only on the counts of ordered word triples by overlap class (section 7v).
Here: exact class counts for every block; for a union of blocks, the class counts follow exactly from the blocks' own counts
(words from different blocks are disjoint).  Checked against direct counting on examples.  Then: do unions with the same
(A4, P2) always have the same signed count?  Equality is decided exactly: the class difference must lie in the kernel of
the linear map from class counts to the signed polynomial."""
import itertools, sympy as sp, numpy as np
from fractions import Fraction
P,Q,R=sp.symbols('P Q R'); J=P*Q*R+P/(Q*R)+Q/(P*R)+R/(P*Q); a,b,c=P+1/P,Q+1/Q,R+1/R
def d_block(k):                 # d_2k: places 0..2k-1 in pairs; words = two pairs
    return [frozenset({2*i,2*i+1,2*j,2*j+1}) for i,j in itertools.combinations(range(k),2)]
def e8_block():                 # affine planes of F_2^3 (positions 0..7)
    W=set()
    for t in range(8):
        for A in itertools.combinations(range(1,8),2):
            span={0,A[0],A[1],A[0]^A[1]}; W.add(frozenset(x^t for x in span))
    return sorted(W,key=sorted)
def e7_block():                 # the 7 weight-4 words of the [7,3,4] code: complements of the Fano lines
    lines=[{0,1,3},{1,2,4},{2,3,5},{3,4,6},{4,5,0},{5,6,1},{6,0,2}]; return [frozenset(set(range(7))-l) for l in lines]
def classes(ws):
    cl={}
    for x in ws:
        for y in ws:
            oxy=len(x&y)
            for z in ws: k=(oxy,len(x&z),len(y&z),len(x&y&z)); cl[k]=cl.get(k,0)+1
    return cl
def block_data(ws):
    cl=classes(ws); A=len(ws); Pp={o:sum(1 for x in ws for y in ws if len(x&y)==o) for o in (0,2,4)}; return A,Pp,cl
def union(blocks):              # class counts of a union of blocks, from the blocks' data alone
    A=sum(bd[0] for bd in blocks); out={}
    def add(k,n): out[k]=out.get(k,0)+n
    for bd in blocks:
        for k,n in bd[2].items(): add(k,n)                       # all three in one block
        rest=A-bd[0]
        for o,n in bd[1].items():                                # two in this block, one elsewhere (three slot choices)
            add((o,0,0,0),n*rest); add((0,o,0,0),n*rest); add((0,0,o,0),n*rest)
    tot_diff=A**3-sum(bd[0]**3 for bd in blocks)-3*sum(bd[0]**2*(A-bd[0]) for bd in blocks)   # all in different blocks
    add((0,0,0,0),tot_diff); return A,sum(bd[1][2] for bd in blocks),out
def term(k):
    o12,o13,o23,t=k; nz=12-o12-o13-o23+t; return 2**nz*a**(o12-t)*b**(o13-t)*c**(o23-t)*J**t
B={('d%d'%(2*k)):block_data(d_block(k)) for k in range(2,13)}; B['e7']=block_data(e7_block()); B['e8']=block_data(e8_block())
assert B['e8'][0]==14 and B['e7'][0]==7 and B['d16'][0]==28
# check the union formula against direct counting
for combo in (('e8','e8'),('d16',),('d16','e8'),('e8','e8','e8'),('d10','e7','e7'),('d6','d6','d6','d6')):
    ws=[]; off=0
    for nm in combo:
        base={'e8':e8_block,'e7':e7_block}.get(nm) or (lambda nm=nm:d_block(int(nm[1:])//2))
        blk=base(); m=max(max(w) for w in blk)+1; ws+= [frozenset(x+off for x in w) for w in blk]; off+=m
    assert union([B[nm] for nm in combo])[2]==classes(ws), combo
print('union formula agrees with direct counting on 6 examples')
# the kernel of class counts -> signed polynomial, exactly
allk=sorted(set(k for bd in B.values() for k in bd[2])|{(o,0,0,0) for o in (0,2,4)}|{(0,o,0,0) for o in (0,2,4)}|{(0,0,o,0) for o in (0,2,4)})
pts=[(sp.Rational(p),sp.Rational(q),sp.Rational(r)) for p,q,r in itertools.product((2,3,5,7),(3,4,11),(2,9,13))][:40]
M=sp.Matrix([[term(k).subs({P:p,Q:q,R:r}) for k in allk] for p,q,r in pts])
ker=M.nullspace(); print('classes: %d, rank of the map: %d, kernel dimension: %d'%(len(allk),M.rank(),len(ker)))
def same_S(c1,c2):
    d=sp.Matrix([c1.get(k,0)-c2.get(k,0) for k in allk]); return all(x==0 for x in (M*d))
# realizable unions: direct sums of codes of length 8, 16, 24 (their weight-4 blocks), total length up to 64
codes={'e8':(8,['e8']),'d16':(16,['d16']),'d24':(24,['d24']),'d16e8':(24,['d16','e8']),'e8^3':(24,['e8']*3),'d12^2':(24,['d12']*2),
       'd10e7^2':(24,['d10','e7','e7']),'d8^3':(24,['d8']*3),'d6^4':(24,['d6']*4),'d4^6':(24,['d4']*6),'golay':(24,[])}
sums={}
names=sorted(codes)
def rec(start,length,parts,blocks):
    if parts: 
        key=tuple(sorted(blocks)); sums.setdefault(length,{}).setdefault(key,parts)
    for i in range(start,len(names)):
        n=names[i]; L=codes[n][0]
        if length+L<=64: rec(i,length+L,parts+[n],blocks+codes[n][1])
rec(0,0,[],[])
tested=0; bad=[]
for length in sorted(sums):
    groups={}
    for key,parts in sums[length].items():
        A,P2,cl=union([B[nm] for nm in key]); groups.setdefault((A,P2),[]).append((key,parts,cl))
    for (A,P2),mem in groups.items():
        for (k1,p1,c1),(k2,p2,c2) in itertools.combinations(mem,2):
            if c1==c2: continue
            tested+=1
            if not same_S(c1,c2): bad.append((length,A,P2,'+'.join(p1),'+'.join(p2)))
print('sums of known codes, length up to 64: pairs with equal one- and two-word data but different three-word data: %d'%tested)
print('   of these, pairs whose signed three-word counts differ: %d'%len(bad))
for x in bad[:8]: print('      length %d, A4=%d, P2=%d: %s vs %s'%x)
# all unions of blocks with total length up to 48 (not every one need occur in a code)
blist=sorted(B,key=lambda s:(len(s),s)); blen={nm:(7 if nm=='e7' else 8 if nm=='e8' else int(nm[1:])) for nm in blist}
allu={}
def rec2(start,length,blocks):
    if blocks:
        A,P2,cl=union([B[nm] for nm in blocks]); allu.setdefault((A,P2),[]).append((tuple(blocks),cl))
    for i in range(start,len(blist)):
        if length+blen[blist[i]]<=48: rec2(i,length+blen[blist[i]],blocks+[blist[i]])
rec2(0,0,[])
t2=0; bad2=[]
for (A,P2),mem in allu.items():
    reps=[]
    for blocks,cl in mem:
        if all(cl!=r[1] for r in reps): reps.append((blocks,cl))
    for (b1,c1),(b2,c2) in itertools.combinations(reps,2):
        t2+=1
        if not same_S(c1,c2): bad2.append((A,P2,'+'.join(b1),'+'.join(b2)))
print('all unions of blocks, total length up to 48: pairs with equal (A4, P2) and different three-word data: %d'%t2)
print('   of these, pairs whose signed three-word counts differ: %d'%len(bad2))
for x in bad2[:8]: print('      A4=%d, P2=%d: %s vs %s'%x)
