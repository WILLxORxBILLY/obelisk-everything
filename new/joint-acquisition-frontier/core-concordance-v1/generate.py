#!/usr/bin/env python3
"""Concordance fixture: derive rank-eight comparison and charge from ten ordered cases."""
from pathlib import Path
from itertools import combinations
import json, hashlib, sys
from fractions import Fraction

N=8
E=[1<<i for i in range(N)]
TARGET=[22,41,73,134,97,146,148,104]
def parity(x): return x.bit_count()%2
def bilinear(rows,a,b):
    return sum(parity(rows[i]&b) for i in range(len(rows)) if (a>>i)&1)%2
def target(a,b): return bilinear(TARGET,a,b)
def symp_basis(B,n):
    rem=[1<<i for i in range(n)]; out=[]
    while rem:
        a=rem.pop(0)
        j=next(j for j,b in enumerate(rem) if B(a,b))
        b=rem.pop(j); out.extend([a,b])
        rem=[v^(B(v,b)*a)^(B(v,a)*b) for v in rem]
    return out
def map_basis(x,B,U,V):
    result=0
    for i in range(0,len(U),2):
        if B(x,U[i+1]): result^=V[i]
        if B(x,U[i]): result^=V[i+1]
    return result
C=[255^x for x in E]
U=symp_basis(target,N); V=symp_basis(lambda a,b:bilinear(C,a,b),N)
P=[map_basis(x,target,U,V) for x in E]
assert all(bilinear(C,P[i],P[j])==target(E[i],E[j]) for i in range(N) for j in range(N))
columns=[sum(((P[i]>>j)&1)<<i for i in range(N)) for j in range(N)]
last=0
for x in columns: last^=x
S=[0,*columns,last]
assert len(set(S))==10
def evalmask(x,S): return sum(parity(x&row)<<j for j,row in enumerate(S))
def qS(x,S):
    w=evalmask(x,S).bit_count()
    assert w%2==0
    return w//2%2
# Ten is 2 mod 4; a translation adds its linear character to the induced square.
shift=sum((qS(x,S)^1)<<i for i,x in enumerate(E))
S=[x^shift for x in S]
assert len(set(S))==10 and all(qS(x,S)==1 for x in E)
def bm(x,y): return parity(evalmask(x,S)&evalmask(y,S))
def qtarget(x):
    return (parity(x)+sum(target(E[i],E[j]) for i in range(8) for j in range(i+1,8) if x&E[i] and x&E[j]))%2
allv=range(256)
assert all(qS(x,S)==qtarget(x) for x in allv)
assert all(bm(x,y)==target(x,y) for x in allv for y in allv)
# Clifford signed-word representation of even masks, using existing word normal form.
def mul(a,b):
    x,z,p=a; u,w,q=b
    return x^u,z^w,(p+q+2*parity(z&u))%4
def inv(a):
    x,z,p=a
    return x,z,(-p-2*parity(z&x))%4
def maj(j):
    k=j//2
    return (1<<k,(1<<k)-1 if j%2==0 else (1<<(k+1))-1,j%2)
def word_for(v):
    out=(0,0,0); mask=evalmask(v,S)
    for j in range(10):
        if mask>>j&1: out=mul(out,maj(j))
    return out
W=[word_for(x) for x in allv]
assert len({x[:2] for x in W})==256
for x in allv:
    assert mul(W[x],W[x])==(0,0,2*qS(x,S))
    for y in allv:
        comm=mul(mul(mul(W[x],W[y]),inv(W[x])),inv(W[y]))
        assert comm==(0,0,2*bm(x,y))
        # grade multiplication recovers fusion; difference of sign follows central word cocycle.
        assert mul(W[x],W[y])[:2]==W[x^y][:2]
# Generate .obl from the witness (comparison table is not an independent input).
D=[[bm(a,b) for b in E] for a in E]
arr=lambda a:json.dumps(a,separators=(',',':'))
lines=["# Cancellation witness -> comparison -> signed words -> continuation. Generated from exact case rows.",
       "# These are constructed cases for the historical comparison law, not newly observed physical data.",
       "model Witness { case 10 }"]
reads=[f"r{i}" for i in range(8)]
for i,x in enumerate(E): lines.append(f"read r{i} = "+arr([parity(x&y) for y in S]))
lines.append("prove cancel(["+",".join(reads)+"],"+arr(list(range(10)))+")")
local=[]
for i,j in combinations(range(8),2):
    name=f"p{i}_{j}"
    lines.append(f"read {name} = change(r{i},r{j})")
    lines.append(("refute" if D[i][j] else "prove")+f" cancel([{name}],"+arr(list(range(10)))+")")
    if D[i][j]:
        # Lexicographically first member of each answer class: derive the four-charge witness.
        at=[next(k for k,x in enumerate(S) if (parity(E[i]&x),parity(E[j]&x))==(a,b)) for a,b in [(0,0),(0,1),(1,0),(1,1)]]
        local.append({"pair":[i,j],"indices":at})
        lines.append(f"prove cancel([r{i},r{j}],"+arr(at)+")")
        lines.append(f"refute cancel([r{i},r{j},{name}],"+arr(at)+")")
        lines.append(f'prove force(r{i},0,r{j},"free")')
        lines.append(f'prove force(r{i},1,r{j},"free")')
# The same witness yields an exact finite quadrant and the F09 maximal-ambiguity fibre.
sel=local[0]["indices"]
lines += ["model Local_pair { case 4 }","read lp = [0,0,1,1]","read lq = [0,1,0,1]",
          "refute covers(lp,lq)",'prove force(lp,0,lq,"free")','prove force(lp,1,lq,"free")',
          "prove covers([lp,lq],[0,1,2,3])","prove force(lq,0,lq,0)","prove force(lq,1,lq,1)",
          "prove derive([lp,lq],lq)","refute derive(lp,lq)","refute perp(lp)","prove perp([lp,lq])",
          "read joint_product = change(lp,lq)","refute build([lp,lq],[joint_product],0)","prove build([lp,lq],[joint_product],1)"]
# Generate the same signed word chart from the case columns. No independent quadratic table.
lines += ["model Literal_words { case 256 }"]
for j in range(10):
    k=j//2; letter="X" if j%2==0 else "Y"; name="Z"*k+letter+"I"*(4-k)
    lines.append(f'word g{j} = word("{name}")')
for v in allv:
    ix=[j for j in range(10) if evalmask(v,S)>>j&1]
    expr=f'enact({",".join("g"+str(j) for j in ix)})' if ix else 'word("IIIII")'
    lines.append(f'word w{v} = {expr}')
    lines.append(f'read sq{v} = [enact(enact(w{v},w{v}),"sign")]')
    lines.append(f'prove force([0],0,sq{v},{qS(v,S)})')
for i,j in combinations(range(8),2):
    a,b=E[i],E[j]; name=f"com{i}{j}"
    lines.append(f'word {name} = enact(w{a},w{b},enact(w{a},"inv"),enact(w{b},"inv"))')
    lines.append(f'read sig{i}{j} = [enact({name},"sign")]')
    lines.append(f'prove force([0],0,sig{i}{j},{D[i][j]})')
# Comparison bank generated entirely by witness.
atoms=[f"a{i}" for i in range(8)]
lines += ["model Derived_bank { port ["+",".join(atoms)+"] compare = "+arr(D)+" }"]
for x in allv:
    terms=[atoms[i] for i in range(8) if x&E[i]]
    expr="other(a0,a0)" if not terms else terms[0]
    for t in terms[1:]: expr=f"other({expr},{t})"
    lines.append(f"p{x} = {expr}")
lines.append("case bank = ["+",".join(f"p{x}" for x in allv)+"]")
for j in range(8): lines.append(f"read v{j} = compare(a{j},bank)")
lines.append("read names = "+arr(list(allv)))
lines.append("read zero256 = "+arr([0]*256))
lines.append("prove covers(["+",".join(f"v{j}" for j in range(8))+"],names)")
lines.append("refute covers(v0,names)")
acts="["+",".join(f"turn(a{j})" for j in range(8))+"]"
fullread="["+",".join(f"v{j}" for j in range(8))+"]"
lines.append("prove compile(bank,v0,"+acts+",256)")
lines.append("refute reuse(bank,v0,"+acts+")")
lines.append("prove reuse(bank,"+fullread+","+acts+")")
lines.append("prove reversible(bank,"+fullread+",names,"+acts+")")
for j in range(8):
    lines.append(f"case move{j} = ["+",".join(f"turn(a{j},p{x})" for x in allv)+"]")
    for k in range(8):
        expect=f"other(v{k},v{j})" if bm(E[k],E[j]) else f"v{k}"
        lines.append(f"read b{j}_{k} = compare(a{k},move{j})")
        lines.append(f"prove force(zero256,0,other(b{j}_{k},{expect}),0)")
# Production closure using only the computed grade charge and incidence.
known=set(E); births=[]; count=[len(known)]
while True:
    new={}
    for a,b in combinations(sorted(known),2):
        c=a^b
        if bm(a,b) and c not in known and c not in new: new[c]=(a,b)
    if not new: break
    for c,(a,b) in sorted(new.items()):
        assert qS(c,S)==1
        births.append([a,b,c])
        # same observed grade as the generated target on the entire external basis
        lines.append(f"made{c} = produce(p{a},p{b})")
        lines.append("read produced"+str(c)+" = ["+",".join(f"compare(a{j},made{c})" for j in range(8))+"]")
        lines.append("prove force("+arr([0]*8)+",0,other(produced"+str(c)+","+arr([bm(e,c) for e in E])+"),0)")
    known.update(new); count.append(len(known))
assert count==[8,20,68,120] and known=={x for x in allv if qS(x,S)}
# Dual cancellation certificate of the minimal case bank. The two five-case
# blocks are derived from the annihilator, not an externally chosen decomposition.
dual=[mask for mask in range(1024) if all(not parity(mask&evalmask(a,S)) for a in E)]
assert len(dual)==4 and sorted(v.bit_count() for v in dual)==[0,5,5,10]
mask=dual[1]; other=mask^1023
block1=[x for x in allv if evalmask(x,S)&other==0];block2=[x for x in allv if evalmask(x,S)&mask==0]
assert len(block1)==len(block2)==16 and all(bm(x,y)==0 for x in block1 for y in block2)
assert [sum(qS(x,S)==0 for x in b) for b in [block1,block2]]==[6,6]
assert {x^y for x in block1 for y in block2}==set(allv)
counts=[sum(parity(x&r)==a and parity(y&r)==b for r in S) for a in [0,1] for b in [0,1] for x,y in [(1,2)]]
def geom(counts):
    n=sum(counts);m=Fraction(counts[0]+counts[2]-counts[1]-counts[3],n)
    u=sum((Fraction(counts[2*i]+counts[2*i+1],n)*(1-Fraction(counts[2*i]-counts[2*i+1],counts[2*i]+counts[2*i+1])**2) for i in [0,1] if counts[2*i]+counts[2*i+1]),Fraction(0))
    return dict(d=str(abs(m)),U=str(u),V=str(1-m*m-u),r2=str(m*m+u))
S2=S+[24]*4
assert all(qS(x,S2)==qS(x,S) for x in allv)
assert all(parity(evalmask(x,S2)&evalmask(y,S2))==bm(x,y) for x,y in combinations(allv,2))
# Two inequivalent count geometries under identical parity, charge, force and grade closure.
assert counts==[7,1,1,1]
g1=geom(counts);g2=geom([11,1,1,1])
assert g1!=g2
# On selected four rows, signed answer X is balanced in each record fibre.
# J and T are actual integer matrices in the two-dimensional relative carrier.
assert geom([1,1,1,1])==dict(d="0",U="1",V="0",r2="1")
# Countermodels: constant false record model doesn't force both etc; flips tested separately.
out=Path(__file__).resolve().parent
(out/"Concordance.obl").write_text("\n".join(lines)+"\n")
receipt={"case_witness":S,"pretranslation": [0,*columns,last],"translation":shift,"derived_comparison_rows":[sum(D[i][j]<<j for j in range(8)) for i in range(8)],"charge_count":len(known),"birth_waves":count,"births":births,"rank":8,"case_support":len(S),"word_pair_checks":65536,"square_checks":256,"local_pair_controls":local,"judgments":sum(l.startswith(("prove ","refute ")) for l in lines),"dual_case_masks":dual,"blocks":[block1,block2],"block_q0":[6,6],"full_count_geometry":g1,"four_duplicate_geometry":g2}
(out/"receipt.json").write_text(json.dumps(receipt,indent=2)+"\n")
print(json.dumps({k:v for k,v in receipt.items() if k not in ("births","local_pair_controls")},indent=2))

