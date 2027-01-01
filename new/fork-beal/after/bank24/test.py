"""Compare true columns, actual derivatives and gate prices."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from bank import *
from math import gcd
catalog=json.loads((base/'routed.json').read_text())['cases']
O=json.loads((base/'orbit.json').read_text())
def stats(path):
    C,R=scan(path);m=len(C);r=len(R)
    count=Counter(map(len,subsets(C,r)))
    assert all(count[k]==sum(rank(S)==k for S in combinations(C,k)) for k in range(1,r+1))
    hist=Counter()
    for i,v in enumerate(control(path)):hist[v]+=3**i.bit_count()*5**(m-i.bit_count())
    assert len(hist)==1<<r and sum(hist.values())==8**m
    assert all((8**m//gcd(8**m,a))==(1<<(2*m+r))for a in hist.values())
    many=[[k,count[k],count[k]*14**k]for k in range(1,r+1)]
    br=[price(mode,path,m) for mode in ['now','future','mixed']]
    assert br[1]==sum(z for _,_,z in many)-4*m
    return dict(m=m,r=r,path=path,C=C,rows=R,profile=many,price=br,counts=sorted(hist.items()))
def calibration():
    for f,w in zip(O['truth'],O['paths']):
        s=list(range(16))
        for a in w:s=[O['actions'][a][v]for v in s]
        assert f==pack(effective(t)for t in s)
    for j in range(1,15):
        Q=[O['truth'][i]^O['truth'][0]for i in O['selected']]
        assert mix(Q,O['transforms'][j-1])==pack((x&j)==j for x in range(16))
    U=[5,13,12,14,10]
    assert all(sorted(N[x] for x in U)==sorted(U) for N in O['actions'][:4])
    assert [sum(effective(N[x])for x in U)%2 for N in O['actions']]==[1,1,1,1,0]
    print('180 replays and 14 full monomial contrast witnesses, four-action parity obstruction')
def direct(path):
    C,R=scan(path);assert len(C)==2
    F=O['truth']
    x=[pack(v>>(i%16)&1 for i in range(256))for v in F]
    y=[pack(v>>(i//16)&1 for i in range(256))for v in F]
    raw=[pack(i>>k&1 for i in range(256))for k in range(8)]
    D=Span();S=Span()
    for u in x:
        for v in y:
            f=[mix([u,v],r)for r in R]
            for j in range(1,1<<len(f)):
                t=reduce(int.__and__,(f[i]for i in indices(j)))
                D.add(t)
                if x.index(u)==y.index(v):S.add(t)
    assert len(D)==price('future',path,2)+8 and all(not D.reduce(t)[0]for t in raw)
    assert len(S)<len(D)
    print('direct simultaneous ordered pairs',C,'contexts',len(x)*len(y),'joint rank',len(D),'synchronized only',len(S))
    return dict(columns=C,all=len(D),sync=len(S))
def reduce_test():
    for b in range(2,5):
        E=list(combinations(range(b),2))
        for mask in range(1,1<<len(E)):
            G=[E[i]for i in indices(mask)]
            K=[(v,b+j) for j,e in enumerate(G)for v in e]
            path=route(K)
            cols=[(1<<i)^(1<<j)for i,j in G];n=len(G)
            ans=29**n+sum(196**len(S)*29**(n-len(S))for S in subsets(cols,n))
            assert 1+8*n+price('future',path,len(K))==ans
        print('all nonempty simple subdivision inputs',b,(1<<len(E))-1)
def native(mode,path,name):
    C,R=scan(path);m=len(C);n=1<<(4*m)
    T=list(keys(mode,C,R,m))
    wires={}
    L=['model '+name+' { case '+str(n)+' }']
    def read(k,v):
        L.append('read '+k+' = '+v);return k
    for i in range(4*m):read('x'+str(i),array(j>>i&1 for j in range(n)))
    zero=read('zero','other(x0,x0)')
    if mode=='now':
        unit=read('unit',array([1]*n))
        for i in range(m):
            a,b,c,d=['x'+str(4*i+j)for j in range(4)]
            g=read('g%d'%i,'change('+plus([unit,b])+','+plus([a,d])+')')
            h=read('h%d'%i,'change('+plus([a,d,g])+','+plus([unit,a,c,d])+')')
            read('q%d'%i,plus([a,b,c,d,h]))
        for i,r in enumerate(R):read('r%d'%i,plus('q%d'%j for j in indices(r)))
    for k,parents in terms(mode,path,m):
        wires[k]=read('b'+str(k),parents[0]if len(parents)==1 else 'change('+','.join(parents)+')')
    L+=['# Reference columns begin here']
    Z=[[(i>>(4*j))&15 for j in range(m)]for i in range(n)]
    expected=list(zip(*(joint(mode,path,z,m)for z in Z)))
    for i in sorted({0,len(T)//2,len(T)-1}):
        b=read('ref'+str(i),array(expected[i]))
        L+=['prove force(zero,0,other('+b+','+wires[T[i]]+'),0)']
    L+=['prove force(zero,0,'+wires[T[-1]]+',"free")','prove force(zero,1,'+wires[T[-1]]+',"infeasible")']
    if mode=='future':
        L+=['refute covers('+array('x'+str(i)for i in range(1,4*m))+',b1)']
    vals,r=run(Path(sys.argv[1]).resolve(),name,'\n'.join(L)+'\n')
    assert r['cost']['checker']==price(mode,path,m)
    assert all(tuple(vals[wires[k]])==v for k,v in zip(T,expected,strict=True))
    print('entire output verified',name,n,len(T),n*len(T))
    return r
def test():
    calibration()
    paths={k:t['path']for k,t in catalog.items()}
    paths['chain']=route([(0,1),(1,2)])
    paths['double']=route([(0,1)]*2)
    paths['pairs']=route([(0,1),(0,1),(1,2),(1,2)])
    paths['tree']=route([(0,1),(1,2),(2,3),(3,4)])
    stats0={k:stats(path)for k,path in paths.items()}
    for name,p in paths.items():
        m=parse(p)[0];Z=[(i*7+3)%16 for i in range(m)]
        print(name,stats0[name]['profile'],stats0[name]['price'])
        for mode in ['now','future']+(['mixed']if m<=2 else []):
            for d in sorted({1,m}):
                y=list(answer(mode,p+tape(Z),d));assert y==list(execute(mode,p,Z,d))
                assert sum(s.count('*')for s in rows(mode,p,d))==price(mode,p,d)
        assert answer('query',p+tape(Z))==exchange(p,list(map(effective,Z)),xor)
        for j in range(m):
            for a in range(5):
                s=Z.copy();s[j]=O['actions'][a][s[j]]
                tail=format(j,'0%db'%max(1,(m-1).bit_length()))+format(a,'03b')
                assert answer('query',p+tape(Z)+tail)==exchange(p,list(map(effective,s)),xor)
        for s in ['',p,p+'0'*45*m,p+tape(Z)+'1',p+tape(Z)+'1111',p+tape(Z)[:-1]]:
            try:answer('query',s)
            except ValueError:continue
            raise AssertionError(s)
    diff=[direct(paths[k]) for k in ['chain','double']]
    reduce_test()
    save('data.json',dict(cases=stats0,direct=diff))
    receipt={}
    for mode,k in [('now','chain'),('future','chain'),('future','double')]:
        name=mode.title()+k.title()
        receipt[name]=native(mode,paths[k],name)
    save('checks.json',receipt)
if __name__=='__main__':test()
