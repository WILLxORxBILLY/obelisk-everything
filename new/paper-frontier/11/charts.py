"""Chart tests and finite optimizer for common frames, binary integer masks."""
from itertools import combinations,product
import json,sys
from pathlib import Path
sys.path.insert(0,str(Path('../10').resolve()))
import switch as S
C=[(7,8,16),(2,4,25),(21,22,28)]
def frames(n,D=()):
    if len(D)==n:yield D;return
    for i in range(1,1<<n):
        if S.dot(i,i) and all(i>j and not S.dot(i,j) for j in D):yield from frames(n,D+(i,))
def rank(L):
    P=set([0])
    for v in L:P|={x^v for x in P}
    return len(P).bit_length()-1
def optimum(C,n):
    # enumerate all dual functionals on span via ambient dot products
    V=sum(map(list,C),[])
    D=sorted({sum(S.dot(i,v)<<k for k,v in enumerate(V)) for i in range(1<<n) if all(sum(S.dot(i,v) for v in L)==1 for L in C)})
    assert len(D)<=20
    r=rank(V)
    G=[sum(S.dot(i,v)<<k for k,v in enumerate(V)) for i in V]
    high=None;w=None
    if rank(D)==r:
        for z in range(1<<len(D)):
            P=[x for j,x in enumerate(D) if z>>j&1]
            if all(S.add(x for x in P if x>>i&1)==g for i,g in enumerate(G)):
                out=P.copy()
                for x in D:
                    if rank(out+[x])>rank(out):out.extend([x,x])
                if high is None or len(out)<high:high=len(out);w=out
    return dict(minimum=high,tupleMasks=D,construction=w,dimension=r)
def test():
    F=list(frames(5))
    V=sum(map(list,C),[])
    assert rank(V)==5 and all(S.add(f)==31 and all(S.dot(x,y)==(x==y) for x in f for y in f) for f in C)
    T=[[S.mu(f,a,b) for a,b,c in C] for f in F]
    assert all(all(S.mu(f,b,c)==S.mu(f,a,c)==t for (a,b,c),t in zip(C,row)) for f,row in zip(F,T))
    masks=[sum((x==0)<<i for i,x in enumerate(row)) for row in T]
    assert sorted(masks)==list(range(1,7))
    W=[x for x in range(32) if all(sum(S.dot(x,y) for y in f)==1 for f in C)]
    assert S.dot(4,5) and not any(S.dot(x,4) and S.dot(x,5) for x in W)
    assert optimum(C,5)['minimum']==None
    assert all(optimum(D,5)['minimum']==5 for D in combinations(C,2))
    A=(7,8,16)
    # three nonzero vectors orthogonal to A, plus unit
    J=(31^3,31^5,31^6)
    assert optimum([A,J],5)['minimum']==9
    for i,m in enumerate(masks):
        assert all((m>>j&1)==1-json.load(open('chart/native.json'))['payload']['result']['values']['fail'+str(j)][i] for j in range(3))
    print(json.dumps(dict(F=F,charts=C,truth=masks,products=T,allowed=W,all=optimum(C,5),cost9=optimum([A,J],5),second=J),indent=1))
def emit():
    print(Path('../10/Switch.obl').read_text().split('sel0 =')[0].replace('model Switch','model Charts').strip())
    F=list(frames(5))
    for j,(a,b,_) in enumerate(C):
        out=[S.mu(f,a,b) for f in F]
        r,s=next((i,k) for i,k in combinations(range(1,64),2) if S.hit(i,k) and all(not x or S.hit(i,x) or S.hit(k,x) for x in out))
        A,B=S.inv[a],S.inv[b]
        for i,f in enumerate(F):
            f=f+(32,)
            assert S.echo(f,a,b)==out[i]
            terms=[f'other(turn(v{x},turn(v{A},turn(v{x},v{B}))),v{B})' for x in f]
            if S.hit(A,B):terms.append(f'v{a}')
            if S.hit(a,B):terms.append(f'v{A}')
            w='w'+str(j)+'f'+str(i)
            print(w+' = '+S.nest(terms))
            for k,u in [('x',r),('y',s)]:print(f'{k}{w} = other(turn(v{u},{w}),{w})')
            print(f'or{w} = other(x{w},turn(x{w},y{w}))')
        print(f'case ans{j} = ['+','.join(f'orw{j}f{i}' for i in range(6))+']')
        print(f'read fail{j} = compare(v{r^s},ans{j})')
        print(f'prove force([0,0,0,0,0,0],0,other(fail{j},{[int(x!=0) for x in out]}),0)')
    for j in range(3):
        print(f'refute covers([fail{(j+1)%3},fail{(j+2)%3}],fail{j})')
if __name__=='__main__':emit() if sys.argv[1:] else test()
