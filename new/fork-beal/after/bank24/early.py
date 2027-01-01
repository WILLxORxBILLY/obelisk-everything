"""Compile early answers for every late vector. One common suffix or independent suffixes."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from bank import *
from itertools import chain
def description(path,mode):
    C,R=scan(path);m=len(C)
    if mode=='one':supports=chain([()],subsets(C,len(R)))
    elif mode=='any':supports=(tuple(indices(x)) for x in range(1<<m))
    else:raise ValueError('mode')
    for S in supports:
        h=sum(1<<i for i in S)
        if mode=='any':
            b=Span()
            K=[t for t in R if b.add(t&~h)]
        else:
            piv={};K=[]
            for t in R:
                for i in S:
                    if t>>i&1:
                        if i in piv:t^=piv[i]
                        else:
                            piv[i]=t
                            break
                else:K.append(t)
            assert len(S)+len(K)==len(R)
        yield S,K
def price0(path,mode):
    C,R=scan(path)
    return sum(1<<(len(S)+len(K))for S,K in description(path,mode))-1-len(C)-len(R)
def build(path,mode,op):
    C,R=scan(path);T={};out=[]
    for S,K in description(path,mode):
        # On each active site b is required and a optional.
        for a in range(1<<len(S)):
            t={0:[]}
            if S:
                i=S[-1]
                if a>>(len(S)-1):
                    v=op([T[S,a^(1<<(len(S)-1))]],['x%d'%(2*i)])
                else:
                    v='x%d'%(2*i+1)
                    if len(S)>1:v=op([T[S[:-1],a]],[v])
                T[S,a]=v;t[0]=[v];out.append([v])
            for k in range(1,1<<len(K)):
                y=k&(k-1); j=(k^y).bit_length()-1
                h=['x%d'%(2*i)for i in indices(K[j])]
                t[k]=[op(t[y],h)] if t[y] else h
                out.append(t[k])
    return out
def evaluate(path,mode,x):
    A=pack(x>>(2*i)&1 for i in range(len(scan(path)[0])))
    for S,K in description(path,mode):
        p=all(x>>(2*i+1)&1 for i in S)
        y=pack(dot(v,A)for v in K)
        for a in range(1<<len(S)):
            z=p and all(A>>S[j]&1 for j in indices(a))
            for k in range(not S,1<<len(K)):yield int(z and k&y==k)
def net(path,mode):
    G=[]
    def op(a,b):
        v='g'+str(len(G));G.append((v,a,b))
        return v
    out=build(path,mode,op)
    assert len(G)==price0(path,mode)
    return G,out
def check(path,mode,t,exe,name):
    C,R=scan(path);m=len(C);n=4**m;unit=(1<<n)-1
    G,out=net(path,mode)
    vals={'x'+str(i):pack(x>>i&1 for x in range(n)) for i in range(2*m)}
    def add(h):return reduce(xor,(vals[x]for x in h),0)
    for v,a,b in G:vals[v]=add(a)&add(b)
    actual=list(map(add,out))
    assert actual==list(map(pack,zip(*(evaluate(path,mode,x) for x in range(n)))))
    assert rank([unit]+actual)==len(out)+1
    if t:
        Y=[[pack(row[j]>>i&1 for row in t)for i in range(max(C).bit_length())] for j in range(n)]
        # Exhaust the common-response span or close under each generator by elimination.
        b=Span([unit])
        for W in Y:
            if mode=='one':
                for mask in range(1,1<<len(W)):
                    b.add(reduce(int.__and__,(W[i]for i in indices(mask))))
            else:
                for w in W:
                    for a in b.cols[:]:b.add(a&w)
        assert len(b)==len(out)+1 and all(not b.reduce(w)[0] for w in actual)
        if name:
            bitrow=lambda w:array((w>>j)&1 for j in range(n))
            L=['model '+name+' { case '+str(n)+' }']+['read x%d = '%j+bitrow(vals['x'+str(j)])for j in range(2*m)]
            L+=['read '+v+' = change('+plus(a)+','+plus(b)+')' for v,a,b in G]
            L+=['read y%d = '%j+plus(v) for j,v in enumerate(out)]
            L+=['read zero = other(x0,x0)','read ref = '+bitrow(actual[-1]),'prove force(zero,0,other(ref,y%d),0)'%(len(out)-1),
                'prove force(zero,0,ref,"free")','refute covers(zero,ref)','prove derive('+array('x%d'%j for j in range(2*m))+',ref)']
            Y0,log=run(exe,name,'\n'.join(L)+'\n')
            assert [pack(Y0['y'+str(i)]) for i in range(len(out))]==actual
            assert log['cost']['checker']==len(G)
            return log
def test():
    cases=json.loads(Path('data.json').read_text())['cases']
    T=json.loads(Path('suffix.json').read_text())
    S=[pack(effective(a+4*i)for a in range(4))for i in range(4)]
    V=Span([15]+[s^S[0] for s in S])
    assert len(V)==3 and all(not V.reduce(v)[0] for v in [12,8])and V.reduce(10)[0]
    print('four native suffix masks',S,'rank with unit after differencing',len(V))
    out={}
    for k,v in cases.items():
        path=v['path'];m=v['m'];r=v['r']
        d={}
        # All legal early assignments, all late vectors, even for the large controls.
        def signcol(i,y):return [effective((x>>(2*i)&3)+4*(y>>(2*i)&3))for x in range(4**m)]
        t=list(zip(*[exchange(path,[pack(signcol(i,y))for i in range(m)],xor)for y in range(4**m)]))
        A=[[pack(h>>x&1 for h in col) for col in zip(*t)] for x in range(4**m)]
        if k in T:assert A==T[k]['table']
        N=len(set(map(tuple,A)));B=(1+sum(w[1]for w in v['profile']))<<r
        for mode,base in [('one',B),('any',N)]:
            name='Suffix'+mode.title() if k=='double'else None
            log=check(path,mode,A,Path(sys.argv[2]).resolve(),name)
            if log:d[mode]=log
            assert price0(path,mode)==base-1-r-m
        print(k,'early classes, common dimension, common and mixed costs',N,B,B-1-m-r,N-1-m-r)
        out[k]=dict(classes=N,span=B,one=B-1-m-r,any=N-1-m-r,native=d)
    save('early.json',out)
if __name__=='__main__':
    method=sys.argv[1]
    if method=='test':test()
    else:
        mode=sys.argv[2]
        try:
            path=input();m=parse(path)[0]
            if method=='price':print('1'+format(price0(path,mode),'b'))
            elif method=='compile':
                G,O=net(path,mode)
                for v,a,b in G:print(v,'= ('+'+'.join(a)+') * ('+'+'.join(b)+')')
                for i,w in enumerate(O):print('out%d = '%i+'+'.join(w))
            elif method=='run':
                s=input()
                if len(s)!=2*m or set(s)-{'0','1'}:raise ValueError('early')
                print('1'+''.join(map(str,evaluate(path,mode,int(s[::-1],2)))))
            else:raise ValueError('mode')
        except (ValueError,EOFError):print(0)
