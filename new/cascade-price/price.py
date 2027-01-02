"""Integer verification of the complete 27-label spectrum and useful weaker menus."""
from machine import emit,Counter,product
from fractions import Fraction as F
from functools import lru_cache
import itertools
N=27
A=range(N)
trits=list(product(range(3),repeat=3))
sub=[[trits.index(tuple((x-y)%3 for x,y in zip(s,t)))for t in trits]for s in trits]
neg=sub[0]
P=[x for x in A if 0<x<neg[x]]
# GF(4) as bits. t^2=t+1.
def mul(a,b):
    u=(b if a&1 else 0)^((b<<1)if a&2 else 0)
    return u^(7 if u&4 else 0)
pts=[p for p in product(range(4),repeat=3)if next((i for i in p if i),0)==1][:len(P)]
def draw(seed):
    side=[0]*N
    for p,i in zip(pts,P):
        j,k,l=(mul(x,y)for x,y in zip(p,seed))
        u=j^k^l
        side[i]=(1 if u<2 else -1)*(1+u%2)
        side[neg[i]]=-side[i]
    return side
seeds=list(map(draw,product(range(4),repeat=3)))
def check():
    assert len(set(map(tuple,seeds)))==64
    for i,j in itertools.combinations(P,2):
        assert list(sorted(Counter((s[i],s[j])for s in seeds).values()))==[4]*16
    # Check the saturation support without making an assumption at b=0.
    for a,b in product(A,A):
        good=[]
        for c in A:
            t=(c,sub[c][neg[a]],b)
            if t.count(0)==max(t.count(u)for u in t):good.append(c)
        expect=([0]if a==0 else list(A)if b==0 else [neg[a]]if b==a else [0]if b==neg[a]else sorted([0,neg[a]]))
        assert good==expect
    print('64 seeds, 78 pair tables, 19683 spectral permissions. Zero sector left free.')
def spectrum():
    ans=Counter();bit=Counter();cost=Counter()
    for s in seeds:
        for a,b in product(A,A):
            i,j=(0,a)if s[a]>=0 else (neg[a],0)
            msg=abs(s[a]);cost[msg]+=1
            win=0 if a==0 else (3 if s[b]==msg else 1 if s[b]==-msg else 0)
            for count,c in ((win,b),(3-win,0)):
                if count:ans[sub[i][c],sub[j][c],sub[b][c]]+=count
            k=b if a and s[b]>0 else 0
            bit[sub[i][k],sub[j][k],sub[b][k]]+=1
    expected={}
    for a,d in product(A,A):
        v=[0,a,d];mode=[q for q in set(v)if v.count(q)==max(v.count(j)for j in v)]
        for q in mode:expected[tuple(sub[u][q]for u in v)]=192//len(mode)
    assert ans==expected and len(ans)==2029
    def audit(c):
        tot=c.total()
        vis=[]
        for i in range(3):
            hist=[sum(w for k,w in c.items()if k[i]==q)for q in A]
            assert len(set(hist[1:]))==1
            vis.append(F(hist[0]-hist[1],tot))
        assert sum(vis)==F(28,27)
        return list(map(str,vis))
    joint=audit(ans);one=audit(bit)
    assert joint==['28/81']*3 and one[-1]=='13/27'
    print('Full Gram',len(ans),'terms, counts',ans.total(),'visibility',joint,'one-bit face',one)
    return dict(joint=joint,bit=one,seeds=seeds,trits=trits,sub=sub,weights=[list(k)+[v] for k,v in sorted(ans.items())])
def zero():
    out=[]
    for mix in [0,1]:
        vals=Counter()
        for s in seeds:
            for a,b in product(A,A):
                i,j=(0,a)if s[a]>=0 else (neg[a],0)
                c=0 if mix or s[b]<=0 else b
                vals[sub[i][c],sub[j][c],sub[b][c]]+=1
        vv=[]
        for i in range(3):
            v=Counter()
            for k,w in vals.items():v[k[i]]+=w
            assert len(set(v[j]for j in range(1,N)))==1
            vv.append(F(v[0]-v[1],vals.total()))
        out.append(vv)
    t=F(2*N,3*N-1)
    assert [t*x+(1-t)*y for x,y in zip(*out)]==[F(27,80)]*3
    # Check the upper hull independently, using all 3^3 and 5^5 translations
    # (Z5 is an additional odd-order counting check).
    for n in [3,5]:
        for rs in product(range(n),repeat=n):
            h=Counter(z for i,r in enumerate(rs)for z in (r,(i+r)%n))
            top=max(h.values())
            assert sum(max(0,top-h[j]-(n-1)) for j in range(n))<=n-1
    print('No-message Fourier endpoints',*[list(map(str,v))for v in out],'mix',t,'balanced 27/80')
    return [list(map(str,v))for v in out]
if __name__=='__main__':
    check();data=spectrum();data['endpoints']=zero();emit('price',data)
