"""Original roots, all 256 signs at once, no stored phase in the policy."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'overlap'))
from bank import *
from owner import choose,read
from collections import Counter
P=range(7)
def row(L,x):return sum(dot(a,x)<<i for i,a in enumerate(L))
def hit(h,i):return (h>>i)&1
def closure(seeds,pair):
    S=set(seeds)
    while True:
        U=S|{a^b for a in S for b in S if pair(a,b)}
        if U==S:return S
        S=U
def inputs():
    for line in Path('prep.txt').read_text().splitlines():
        if 'word' in line:
            t,_,depth,_,x,_,y,_,*seq=line.split()
            assert len(seq)==int(depth)
            yield t,int(x),int(y),seq
def ring(H):
    order=[6]
    while len(order)<7:order.append(next(k for k in bits(H[order[-1]])if k not in order))
    assert all(H[k]==(1<<order[(i+1)%7])|(1<<order[i-1])for i,k in enumerate(order))
    return order
def walks(L,H,x):
    R=ring(H)
    for a,step in itertools.product(P,(3,4)):
        w=[R[(a+step*i)%7]for i in P]
        h=row(L,x)
        for i in w:
            if not hit(h,i):break
            h^=H[i]
        else:yield w,walk(L,x,w)
def classify():
    # The second order must induce the translates of column zero.
    for g,H in [('cycle',[1<<((i-1)%7)|1<<((i+1)%7)for i in P]),
                ('clique',[127^1<<i for i in P]),('fork',[66,5,90,68,36,80,45])]:
        good=Counter()
        from functools import lru_cache
        @lru_cache(None)
        def forced(z):
            h=sum((1^(sum(hit(H[j],i) for j in z[:t])%2))<<i for t,i in enumerate(z))
            m=next(m for m in range(64) if all((m&H[i]).bit_count()%2==hit(h,i)for i in P))
            return q(H,m)
        for w in itertools.permutations(P):
            cols={tuple(hit(H[i],j)for i in w):j for j in P}
            for c in cols:
                v=tuple(cols.get(c[j:]+c[:j])for j in P)
                if None in v:continue
                assert len(set(v))==7 and any(all(v[j]==w[(a-j)%7] for j in P)for a in P)
                if g=='cycle':
                    d=(w[1]-w[0])%7
                    assert all(w[i]==(w[0]+d*i)%7 for i in P)
                assert forced(w)==forced(v)
                good[(min(d,7-d)if g=='cycle' else 0,forced(w))]+=1
        print(g,'of 25401600 paired orders, mixed differences pass (stride, projected Q):',sorted(good.items()))
        assert sum(good.values())=={'cycle':294,'clique':35280,'fork':0}[g]
    for d in (1,3):
        A=[(1<<i)|(1<<((i+1)%7)) for i in P]
        def pair(a,b):return ((a&b&127).bit_count()+((a>>7)&(b>>8)&1)+((b>>7)&(a>>8)&1))%2
        x=reduce(xor,(A[i] for i in bits(42 if d==1 else 14)))
        assert x.bit_count()==(6 if d==1 else 2)
        for i in P:
            y=((x<<i)|(x>>(7-i)))&127
            S=closure(A[:6]+[128|x,256|y],pair)
            assert len(S)==(36 if d==1 else 120)
        print('stride',d,'all relative offsets, closure',len(S))
def build(t,x,y,seq):
    L,T,H,h,order,Y=setup(t,y,x,seq)
    assert all(C[a][a]for a,s in L+[T,Y])
    for v in [ROSTER[t],[a for a,s in L[:6]+[T,Y]]]:
        assert len(closure(v,lambda a,b:B[a][b]))==120
        assert len({reduce(xor,(a for i,a in enumerate(v)if m>>i&1),0)for m in range(256)})==256
    W,S=next((w,z)for w,z in walks(L,H,T)if z[-1]==T)
    V,U=next((w,z)for w,z in walks(L,H,Y)if z[-1]==inv(Y))
    rows=[row(L,a)for a in S[:-1]]
    assert len(set(rows))==7 and all(r.bit_count()==4 for r in rows)
    index=lambda a:rows.index(row(L,a))
    u=index(Y)
    assert [index(a) for a in U]==[(u-j)%7 for j in range(8)]
    assert [V[(u-i)%7]for i in P]==[W[i-1]for i in P]
    for i,j in itertools.product(P,repeat=2):
        assert dot(S[i],U[j])==int((i+j-u)%7 not in (1,6))
    # All choices of hot in-set edges. Reversibility forces permutations.
    edges=[[i for i in bits(r)if r^H[i] in rows]for r in rows]
    assert all(len(e)==2 for e in edges)
    candidates=[]
    for m in range(128):
        w=[edges[i][hit(m,i)] for i in P]
        f=[rows.index(r^H[w[i]])for i,r in enumerate(rows)]
        if len(set(f))==7 and len(set(w))==7:candidates.append(w)
    assert len(candidates)==2
    a=0
    for one,p,z in itertools.product((0,1),candidates,candidates):
        A1,B1=T,Y;vis=set()
        for _ in range(49):
            vis.add((A1[0],B1[0]))
            if dot(A1,B1)==one:A1=mul(A1,L[p[index(A1)]])
            else:B1=mul(B1,L[z[index(B1)]])
        if len(vis)==49 and (A1,B1)==(T,Y):a+=1
    assert a==2
    cuts=[];i0=T;j0=Y;seen=set();acts=[]
    def apply(a,c,e,k,rev=False):
        if not dot((a,c)[e],L[k]):return a,c
        return (a,mul(c,L[k],rev)) if e else (mul(a,L[k],rev),c)
    for n in range(49):
        r,s=index(i0),index(j0);e=1-dot(i0,j0);k=W[s-1] if e else W[r]
        assert dot((i0,j0)[e],L[k])
        d=(r-s)%7
        assert (r,s) not in seen and d==(n-u)%7
        seen.add((r,s));acts.append((e,k))
        cuts.append(dict(r=r,s=s,d=d,owner=e,k=k,h=rows[r],g=rows[s],x=literal(i0),y=literal(j0)))
        v=apply(i0,j0,e,k)
        assert apply(*v,e,k)==((i0,inv(j0))if e else (inv(i0),j0))
        assert apply(*v,e,k,True)==(i0,j0)
        i0,j0=v
    assert (i0,j0)==(T,Y)
    assert all(acts.count((e,k))==(2 if e else 5) for e in (0,1)for k in P)
    for skip in range(49):
        p=T,Y
        for l,cmd in enumerate(acts):
            if l!=skip:p=apply(*p,*cmd)
        assert p!=(T,Y)
    for e,k in reversed(acts):i0,j0=apply(i0,j0,e,k,True)
    assert (i0,j0)==(T,Y)
    p=T,Y
    for _ in range(49):
        e=dot(*p)
        p=apply(*p,e,W[index(p[e])-e])
    assert p==(T,inv(Y))
    total,depth,tree=choose(rows)
    raw=min((m for m in range(128)if len({h&m for h in rows})==7),key=int.bit_count)
    def mask(r,k):
        return min((m for m in range(128)if not hit(m,k) and
            all((a^r)&m for a in rows if a!=r and hit(a,k))),key=int.bit_count)
    guards=[[mask(r,W[i-e])for i,r in enumerate(rows)]for e in (0,1)]
    assert all(m.bit_count()==2 for g in guards for m in g)
    print(t,'basis',order,'X,Y',x,y,'rows',rows,'offset',u,'signed local words',W,V)
    print('  policies',a,'own static',raw.bit_count(),'adaptive',depth,total,'arm extra 2; 49 distinct, 35+14, all deletions, stale and inverse checked')
    return dict(bank=t,seq=seq,x=x,y=y,order=order,ring=ring(H),actors=list(map(literal,L)),H=H,rows=rows,
                u=u,W=W,V=V,tree=tree,raw=raw,guards=guards,cuts=cuts)
if __name__=='__main__':
    classify()
    data={k:build(k,*v)for k,*v in inputs()}
    save('pair.json',json.dumps(data,separators=(',',':'))+'\n')
