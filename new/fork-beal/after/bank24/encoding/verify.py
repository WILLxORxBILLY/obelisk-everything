"""Exact emitted instances, raw length and adversarial panel checks."""
from pathlib import Path
from itertools import product,combinations
import sys,subprocess,hashlib
sys.path.insert(0,str(Path(__file__).resolve().parent))
from chart import *

P='ce21ee528958022e965d54ea2a2ae08ef388832c'
R='c4f1af4340be98dc23e78de0009e1bb60e258caf'
src=[(P,'1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/lean/StandardComplexity.lean'),
     (P,'3-studies/otherness/substrate-29078/Complexity.md'),
     (P,'new/fork-beal/after/WIDTH.md'),(P,'new/fork-beal/after/PROMISE.md'),
     (P,'new/fork-beal/Algorithm.lean'),
     (R,'new/joint-acquisition-frontier/STANDARD-COMPLEXITY-RESTORATION-20270101.md')]
record={}
for rev,path in src:
    b=subprocess.check_output(['git','-C',sys.argv[1],'show',rev+':'+path])
    record[rev+':'+path]=hashlib.sha256(b).hexdigest()
    print(path,len(b),record[rev+':'+path])
    if path==src[0][1]:
        assert b'def InFP' in b.splitlines()[1277] and b'ClassP_eq_ClassNP_iff_panel_entropy_zero' in b.splitlines()[1455]
    if path==src[1][1]:assert b'no output machine' in b.splitlines()[110]

def row(D,k,x):return tuple(map(int,D[k*x:k*(x+1)]))
def actual(n,k):
    X=[]
    witnesses=0
    N=1<<n
    a=emit(n,k,0,'0'*(k*N));base=int(a,2)
    deltas=[base^int(emit(n,k,1<<i,'0'*(k*N)),2)for i in range(n)]
    deltas +=[base^int(emit(n,k,0,'0'*i+'1'+'0'*(k*N-i-1)),2)for i in range(k*N)]
    assert all(i and not i&j for i,j in combinations(deltas,2))
    for d in range(1<<(k*N)):
        D=format(d,'0%db'%(k*N))[::-1]
        for x in range(N):
            v,C,_=layout(n,k,x,D)
            s=serialize(v,C)
            assert answer(s)=='1'+D[k*x:k*(x+1)]
            delta=sum(t for i,t in enumerate(deltas)if (x+(d<<n))>>i&1)
            assert delta==base^int(s,2)
            assert answer(s[:-1])==answer(s+'1')==answer('0'+s)=='0'
            if n==1 or d in (0,1,149):
                cases=[a for a in range(1<<v['V']) if all(any((a>>(abs(z)-1)&1)==(z>0)for z in c)for c in C)]
                assert len(cases)==2 and (cases[0]^cases[1])==1<<(k+n)
                assert all(tuple(a>>i&1 for i in range(k))==row(D,k,x)for a in cases)
                witnesses+=1
            X.append((x,D))
    print('chart rows, brute force CNFs, binary deltas',len(X),witnesses,len(deltas))
    return X

def audit_net(n,k,X):
    N=1<<n
    for kind in ('omit','read','joint'):
        for w in ([k]if kind=='joint'else range((k if kind=='read'else 1),k*N+n+1)):
            p=compile_bank(n,k,w,kind)
            ok={}
            if kind!='joint':assert len(p['output'])<=w
            for x,D in X:
                r,y=evaluate(p,n,k,x,D)
                a=row(D,k,x)
                if kind=='joint':
                    assert y==[int(all(a[j]for j in range(k)if i>>j&1))for i in range(1,1<<k)]
                else:
                    assert tuple(y)==ok.setdefault(r,tuple(y))
                    assert (tuple(y)==a)==(kind=='read')
            if kind=='joint':assert len(p['gates'])==k*(N-1)+(1<<k)-1-k
            if kind=='read':assert len(p['gates'])+len(p['decoder'])-k==k*(N-1)
    print('widths, address bits, word bits',k*N+n,n,k)

def affine(n,k):
    # Homogeneous coordinate spaces suffice up to relabeling. Generate every subspace.
    M=n+(k<<n)
    H={frozenset([0]):[]}
    levels=[]
    for i in range(M+1):
        a=b=0;J={}
        for S,cols in H.items():
            flags={}
            for x in range(1<<M):
                r=sum(((x&z).bit_count()%2)<<j for j,z in enumerate(cols))
                y=x>>(n+k*(x% (1<<n)))&((1<<k)-1)
                flags.setdefault(r,set()).add(y)
            t=max(map(len,flags.values()))
            a+=int(t<1<<k);b+=int(t==1)
            for z in range(1,1<<M):
                if z not in S:J[S|{u^z for u in S}]=cols+[z]
        assert bool(a)==(split(k,1<<n,i)==1<<n)
        assert bool(b)==(split(k,k<<n,i)==k<<n)
        levels.append([i,len(H),a,b])
        H=J
    print('all affine ranks, subspaces, omit, recover',n,k,levels)
    return levels
def tariff(n,k):
    N=1<<n
    return dict(n=n,k=k,joint=k*(N-1)+(1<<k)-1-k,rows=[[w,N-split(k,N,w),(k*N-split(k,k*N,w) if w>=k else None)]for w in range(1,k*N+n+1)])
for n,k in [(1,2),(2,2)]:
    X=actual(n,k);audit_net(n,k,X)
for n,k in [(3,3),(4,5),(5,3),(7,2)]:
    D=''.join(str(int(i%7 in (2,3,5)))for i in range(k<<n))
    X=[(x,D)for x in range(1<<n)]
    audit_net(n,k,X)
    for x in range(1<<n):assert inspect(emit(n,k,x,D))==(n,k,x,D)
sizes=[]
for n in [1,2,3,4,5,6,7,8,10,12,16,20,24,32,64]:
    v=params(n,2);sizes.append(v)
    print('n, fixed k=2, exact clauses, bits, omit w=1, recover w=2, joint',n,v['C'],v['L'],(1<<n)-1,2*((1<<n)-1),2*(1<<n)-1)
n,k,x,D=2,2,2,'11000110'
v,C,f=layout(n,k,x,D)
evidence=dict(sources=record,sizes=sizes,tariff=[tariff(i,2)for i in range(1,6)],
              affine=[affine(*z)for z in [(1,2),(2,1)]],
              fixture=dict(n=n,k=k,x=x,D=D,clauses=C,bits=serialize(v,C),answer=answer(serialize(v,C)),
                           omit=compile_bank(n,k,3,'omit'),full=compile_bank(n,k,2,'joint')))
target=Path('controls.json');data=json.dumps(evidence,indent=1)+'\n'
if '--write' in sys.argv:target.write_text(data)
assert target.read_text()==data
print('PASS',hashlib.sha256(data.encode()).hexdigest())
