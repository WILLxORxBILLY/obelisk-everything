"""Exact static tests independent of the Lean statements. Python 3.12."""
from itertools import combinations
from collections import Counter
from pathlib import Path
import json,sys

def matrix(vertices,test):
    return [sum(1<<j for j,b in enumerate(vertices) if a!=b and test(a,b))
            for a in vertices]

def rank(rows):
    piv={}
    for v in rows:
        while v:
            i=v.bit_length()
            if i in piv:
                v^=piv[i]
            else:
                piv[i]=v
                break
    return len(piv)

def joint(M,i,j,k):
    # D4 over raw probe atoms, with no product in the test.
    x,y,z=M[i],M[j],M[k]
    def split(row):
        return bool(row & z) and bool(row & ~z)
    U=(1<<len(M))-1
    return ((split(x) or split(U^x)) and (split(y) or split(U^y)) and
            not any(split(v) for v in [x&y,x&~y,y&~x,U&~(x|y)]))

def summary(M):
    n=len(M)
    rank0=rank(M)
    triples=0
    edges=0
    represented=0
    total=0
    missing=0
    per=[]
    for i,x in enumerate(M):
        if not x:
            per.append(None)
            continue
        A={M[j] for j in range(n) if x>>j&1}
        B={y&~x for y in A}
        k=rank0-rank(y&~x for y in M)
        slack=(len(B)<<k)-len(A)
        absent=sum((x^y) not in A for y in A)
        assert slack>=absent and (k!=1 or slack==absent)
        total+=slack
        missing+=absent
        per.append(dict(neighbor_rows=len(A),restricted=len(B),loss=k,
                        deficit=slack,missing=absent))
        for j in range(i):
            if not x>>j&1:
                continue
            edges+=1
            W=[t for t in range(n) if joint(M,i,j,t)]
            triples+=len(W)
            represented+=bool(W)
    assert (total==0)==(missing==0)==(edges==represented)
    return dict(rank=rank0,edges=edges,triples=triples,joint_pairs=represented,
                deficit=total,missing=missing,anchors=per)

def switch(M,f):
    full=(1<<len(M))-1
    return [x^f^(full if f>>i&1 else 0) for i,x in enumerate(M)]

def compatible(M,f):
    # Information supplied by the original row set only.
    S={r for i,r in enumerate(M) if not f>>i&1}
    return all(x^f in S for x in S) and rank(M+[f])==rank(M)

def finite():
    for n in range(2,7):
        pairs=list(combinations(range(n),2))
        counts=Counter()
        for code in range(1,1<<len(pairs)):
            M=[0]*n
            for t,(i,j) in enumerate(pairs):
                if code>>t&1:
                    M[i]|=1<<j
                    M[j]|=1<<i
            S=summary(M)
            counts['tables']+=1
            if S['deficit']==0:
                counts['closed']+=1
                for f in range(1<<(n-1)):
                    V=switch(M,f)
                    full=all(V[i]^V[j] in V for i,j in pairs if V[i]>>j&1)
                    assert any(V)
                    assert (compatible(M,f) or compatible(M,((1<<n)-1)^f))==full
                    counts['switches']+=1
                    counts['closed_after']+=int(full)
            else:
                counts['positive_deficit']+=1
        print(n,dict(counts),flush=True)

def model(rows,names,probes,i,j,k,switched):
    # The three named items keep the same positive triangle on both sides.
    n=len(rows)
    a=['# An actual 28-item comparison table. The three names are fixed.',
       'model '+('Switched' if switched else 'Original')+' {',
       ' port ['+','.join(names)+']',
       ' compare = '+json.dumps([[x>>u&1 for u in range(n)] for x in rows],separators=(',',':')),
       '}','case probes = ['+','.join(probes)+']']
    for t,p in enumerate(names):
        a+=['read q'+str(t)+' = compare('+p+',probes)']
    x,y,z=['q'+str(t) for t in (i,j,k)]
    a+=['refute covers('+x+','+z+')','refute covers('+y+','+z+')']
    for t in range(n):
        if t in (i,j):
            continue
        assert joint(rows,i,j,t)==(not switched and t==k)
        a+=[('prove' if not switched and t==k else 'refute')+' covers(['+x+','+y+'],q'+str(t)+')']
    return '\n'.join(a)+'\n'

def examples():
    P=list(combinations(range(8),2))
    names=['e'+str(i)+str(j) for i,j in P]
    M=matrix(P,lambda x,y:bool(set(x)&set(y)))
    f=sum(1<<i for i,(x,y) in enumerate(P) if x%2==0 and y==x+1)
    V=switch(M,f)
    U=(1<<28)-1
    assert all(rank(M+[g])==7 for g in (f,f^U))
    output={'names':names,'cut':[names[i] for i in range(28) if f>>i&1]}
    for key,R in [('Original',M),('Switched',V)]:
        S=summary(R)
        assert all(r.bit_count()==12 for r in R)
        assert all((r&s).bit_count()==(6 if r>>j&1 else 4)
                   for i,r in enumerate(R) for j,s in enumerate(R) if i!=j)
        assert all(a==S['anchors'][0] for a in S['anchors'])
        assert all(a['loss']==1 for a in S['anchors'])
        assert S['joint_pairs']==(168 if R==M else 0)
        print(key,{k:v for k,v in S.items() if k!='anchors'},S['anchors'][0])
        output[key]={'row_masks':R,**S}
        i,j,k=[names.index(p) for p in ['e02','e04','e24']]
        code=model(R,names,names,i,j,k,R==V)
        if '--materialize' in sys.argv:
            Path(key+'.obl').write_text(code)
        assert Path(key+'.obl').read_text()==code
    pairs=list(combinations(range(28),2))
    def rect(R,i,j,a,b):
        w=R[i]^R[j]
        return (w>>a&1)!=(w>>b&1)
    assert all(rect(M,i,j,a,b)==rect(V,i,j,a,b) for i,j in pairs for a,b in pairs)
    output['rectangle_checks']=len(pairs)**2
    raw=json.dumps(output,indent=1)+'\n'
    if '--materialize' in sys.argv:
        Path('switch.json').write_text(raw)
    assert Path('switch.json').read_text()==raw
    print(len(pairs)**2,'equal rectangles. Probe bit zero is the first name.')
if __name__=='__main__':
    examples()
    finite()
