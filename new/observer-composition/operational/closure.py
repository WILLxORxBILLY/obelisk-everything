"""Exact incidence defects and exhaustive small synthesis. Only the standard library."""
from itertools import product,combinations,permutations
from fractions import Fraction as F
from collections import defaultdict
from pathlib import Path
from math import lcm
import json

def rank(A,mod=False):
    bank={}
    for row in A:
        v=[i%2 for i in row] if mod else list(map(F,row))
        for i in range(len(v)):
            x=v[i]
            if x:
                if i not in bank:
                    bank[i]=v if mod else [z/x for z in v]
                    break
                v=[a^b for a,b in zip(v,bank[i])] if mod else [a-x*b for a,b in zip(v,bank[i])]
    return len(bank)

def parts(n):
    if not n:
        yield ()
    else:
        for v in parts(n-1):
            for x in range(max(v,default=-1)+2):yield v+(x,)
def merge(E,edges):
    p=list(E)
    for x,y in edges:
        a,b=p[x],p[y]
        if a!=b:p=[a if z==b else z for z in p]
    names={}
    return tuple(names.setdefault(z,len(names)) for z in p)

def sweep(E,rows):
    K={}
    edges=[]
    for op,x,y,z in rows:
        k=op,E[x],E[y]
        w=K.setdefault(k,z)
        if E[z]!=E[w]:edges.append((w,z))
    nextE=merge(E,edges)
    mat=[[int(c==E[x])-int(c==E[y]) for c in sorted(set(E))] for x,y in edges]
    assert rank(mat)==rank(mat,True)==len(set(E))-len(set(nextE))
    return nextE
def close(E,rows):
    a=[E]
    while True:
        e=sweep(a[-1],rows)
        if e==a[-1]:return a
        a.append(e)
def moves(bank):
    return [(k,i,i,v) for k,f in enumerate(bank) for i,v in enumerate(f) if v!=None]
def joint_paths(E,bank):
    tested={(i,j) for i in range(len(E)) for j in range(len(E)) if E[i]==E[j]}
    while True:
        z=tested|{(f[i],f[j]) for i,j in tested for f in bank if None not in (f[i],f[j])}
        if z==tested:return merge(E,tested)
        tested=z
def contrast():
    seed=(0,0,1,2)
    banks=[[(1,2,None,None),(0,None,3,None)],[(0,2,1,3),(0,1,2,3)],[(0,2,1,3),(0,1,3,2)]]
    out=[]
    for bank in banks:
        chain=close(seed,moves(bank));end=joint_paths(seed,bank)
        out.append(dict(seed=seed,rows=bank,steps=chain,words=end))
    assert out[0]['words']==out[1]['words']==(0,0,0,1) and out[0]['steps'][-1]==out[2]['words']==(0,)*4
    # Exhaust all partial maps through three points and all pairs of total binary operations on two.
    checked=0
    for n in [1,2,3]:
        for E in parts(n):
            for f in product([None,*range(n)],repeat=n):
                bank=[f];rows=moves(bank)
                assert close(E,rows)[-1]==joint_paths(E,bank)
                checked+=1
    for E in parts(2):
        for pair in product(product(range(2),repeat=4),repeat=2):
            rows=[(k,i//2,i%2,z) for k,b in enumerate(pair) for i,z in enumerate(b)]
            s=close(E,rows)[-1]
            for e in parts(2):
                if merge(e,[(x,y) for x,y in product(range(2),repeat=2) if E[x]==E[y]])==e and sweep(e,rows)==e:
                    assert all(s[i]!=s[j] or e[i]==e[j] for i,j in product(range(2),repeat=2))
    return out,checked

def affine():
    # Four nodes. Only 0,1 can receive the command. Encoded outputs on the current four cases.
    X=range(4)
    bases={frozenset([0,15])}
    for v in range(16):
        bases |= {S|frozenset(a^v for a in S) for S in list(bases)}
    assert len(bases)==16
    # A bit table as 4-bit mask, restricted to two command rows.
    fs=[S for S in bases if 8 in S and all(any((b&3)==((a&1)|((a>>2)&2)) for b in S) for a in S)]
    mins=[sorted(S) for S in fs if not any(t<S for t in fs)]
    assert len(mins)==2 and sorted(set(mins[0])&set(mins[1]))==[0,7,8,15]
    return sorted(mins)

def involutions(nodes):
    if not nodes:yield {};return
    a=nodes[0]
    for b in nodes:
        for f in involutions(tuple(x for x in nodes if x not in (a,b))):
            yield {**f,a:b,b:a}
def sizes(n,m=1):
    if not n:yield ()
    for a in range(m,n+1):
        for t in sizes(n-a,a):yield (a,)+t

def collision():
    # Cell order irrelevant to existence. C has row denominator n_i. Compare C² exactly.
    count=0
    for n in range(1,9):
        for pop in sizes(n):
            k=len(pop)
            E=[i for i,r in enumerate(pop) for _ in range(r)]
            seen={};used=set();d=lcm(*pop);K=range(k)
            for f in involutions(tuple(range(n))):
                c=[0]*(k*k)
                for i in range(n):c[E[i]*k+E[f[i]]]+=d//pop[E[i]]
                if tuple(c) in used:continue
                count+=1
                used.add(tuple(c))
                c2=tuple(sum(c[i*k+h]*c[h*k+j] for h in K) for i in K for j in K)
                N=sum(v>0 for v in c)
                a=seen.setdefault(c2,(N,[f[i] for i in range(n)],c))
                if N!=a[0]:
                    return dict(n=n,pop=pop,E=E,images=[a[1],[f[i] for i in range(n)]],
                       C=[a[2],c],scale=d,C2=c2,counts=[a[0],N],tables=count)
    assert False

def finite():
    # Every total one-letter involution, every partition through six points.
    trials=0
    for n in range(1,7):
        for pop in sizes(n):
            k=len(pop);E=tuple(i for i,r in enumerate(pop) for _ in range(r))
            for f in involutions(tuple(range(n))):
                V={(E[i],E[f[i]]) for i in range(n)}
                h=rank([[int(a==j) for j in range(k)]+[int(b==j) for j in range(k)] for a,b in V])
                forced=close(E,moves([[f[i] for i in range(n)]]))[-1]
                assert h==2*k-len(set(forced))
                assert len(V)-h>=0
                trials+=1
    return trials
def allrows():
    # Legal binary applications on three points with just one public key,
    # each of nine ordered pairs may have any target or no requirement.
    # Check every seed for each complete operation and every subset on a binary alphabet.
    ntests=0
    for n in [2,3]:
        opts=range(n+1) if n==2 else range(n)
        ps=list(parts(n))
        for table in product(opts,repeat=n*n):
            rows=[(0,i//n,i%n,z) for i,z in enumerate(table) if z<n]
            def stable(E):
                return all(E[a]!=E[b] or E[c]!=E[d] or E[e]==E[f] for _,a,c,e in rows for _,b,d,f in rows)
            candidates=[E for E in ps if stable(E)]
            for E in ps:
                end=close(E,rows)[-1]
                valid=[e for e in candidates if all(E[i]!=E[j] or e[i]==e[j] for i,j in combinations(range(n),2))]
                assert end in valid and all(end[i]!=end[j] or all(e[i]==e[j] for e in valid) for i,j in combinations(range(n),2))
                ntests+=1
    return ntests
if __name__=='__main__':
    ex,m=contrast()
    res=dict(examples=ex,partial=m,affine=affine(),collision=collision(),operators=finite(),joint=allrows())
    print('Defect collision',res['collision'])
    print('Affine minimum spaces',res['affine'],'operators',res['operators'],'joint',res['joint'])
    Path('closure.json').write_text(json.dumps(res,indent=2)+'\n')
