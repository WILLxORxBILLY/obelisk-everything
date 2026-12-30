"""Exact Fourier support, refinements, phase construction and packet paths."""
from pathlib import Path
import json,runpy,os
os.chdir(Path(__file__).resolve().parent)
globals().update({k:v for k,v in runpy.run_path('equilibrium.py').items()if not k.startswith('_')})
lit,free=[json.load(open('../prepare/'+f+'.json'))['phase'] for f in ['install','design']]
s=list(map(int,Path('../cycle/winner.txt').read_text().strip()))
n=512
def parity(x):return x.bit_count()%2
def cols(T):return [sum((q>>i&1)<<j for j,q in enumerate(T))for i in range(9)]
assert sorted(lit)==sorted(free)==list(range(n))
assert [(q&1) for q in free]==s
assert [sum(s[(i+j)%n]<<j for j in range(9)) for i in range(n)]==lit
def missed(seq):
    return [p for p in [1<<j for j in range(1,10)]
        if all(Counter(seq[i::p])==Counter(seq[i+p//2::p]) for i in range(p//2))]
def profile(qs,p):
    cells=[qs[i::p] for i in range(p)]
    periods=[a for a in range(n) if all(qs.index(q^a)%p==i%p for i,q in enumerate(qs))]
    flat=[a for a in range(n) if all(len({parity(q&a) for q in cell})==1 for cell in cells)]
    return dict(dim=[dim(cell)for cell in cells],periods=periods,flat=flat)
def common(p):
    l=list(range(2*p))
    for i,q in enumerate(lit):
        a,b=l[i%p],l[p+free.index(q)%p];l=[b if x==a else x for x in l]
    return len(set(l))
def bank():
    B=[]
    for k in range(1,10):
        seq=[v%(1<<k)for v in lit]
        absent=missed(seq)
        p=max(absent+[1])
        assert absent==[1<<j for j in range(1,p.bit_length())]
        assert p==[32,8,2,1,1,1,1,1,1][k-1] and common(p)==1
        assert all(set(Counter(seq[i::p]).values())=={512//p//(1<<k)} for i in range(p))
        print('Length',k,'absent',absent,'rank with one',n-p+1,'labels',p,'joint components',common(p))
        B.append(dict(k=k,p=p,missing=absent))
    P=[]
    for p in [1,2,4,8,16,32,64,128,256,512]:
        cells=[sum(1-2*x for x in s[i::p]) for i in range(p)]
        v=Q(1)-sum(Q(x*p,n)**2 for x in cells)/p
        u=Q(4,147)*v;t=Q(36,49)+u
        assert (64*u==3*t*t)==(p<=32)
        P.append(dict(p=p,delta=cells,U=str(u),t=str(t),res=str(64*u-3*t*t)))
    return B,P
def construct():
    gen=runpy.run_path('../cycle/build.py')
    text,_=gen['check'](9)
    os.chdir(Path(__file__).resolve().parent)
    bits=list(map(int,text))
    assert bits==s
    assert all((bits[u]^bits[u+256])==(u>>3&1) for u in range(256))
    def find(q):
        b=q&1;a=q>>1&1;z=q>>2;split=z>>2&1
        h=b^(a&split)
        j=2*(z&7)+(h^(z>>3&1))
        index=z>>(3 if split else 4)
        count=0
        for u in range(j,256,16):
            if not split and bits[u]!=h:continue
            if count==index:
                return u+256*((bits[u]^b) if split else a)
            count+=1
        raise AssertionError
    idx=list(map(find,range(512)))
    assert [free[i] for i in idx]==list(range(512))
    assert all(sum(bits[j::16][:16])==8 for j in range(8))
    assert rank(cols(lit)+cols(free)+[(1<<512)-1])==18
    print('Both raw codes include 1 | intersection rank 2 | selection matches every word')
    results=[]
    for j in range(9):
        F=[s[(i+j)%n] for i in idx]
        cells=[[q for q in range(n)if F[q]==a]for a in [0,1]]
        w=sum((-1)**(F[q]^(q>>j&1)) for q in range(512))
        e=sum((q^lit[idx[q]])%(2<<j)==0 for q in range(512))
        assert list(map(dim,cells))==[8+(j!=0)]*2
        results.append([j,w,e])
    print('Lag, signed diagonal sum, matching prefixes',results)
    assert results[1]==[1,4,258] and results[-1][2]==1
    return results
def controls():
    def word(q,a):
        x=(q>>1&63)|((q>>7)<<10)
        x|=((a^x^(x>>3))&7)<<6
        return x|(((q&1)^parity(x))<<9)
    V=[word(q,0) for q in range(512)]
    assert len(set(V))==512
    for q in range(n):
        for a in range(8):
            x=word(q,a)
            assert parity(x)==q%2 and (x^x>>3^x>>6)&7==a
            assert x==word(0,a)^V[q]
    assert [q for q,v in enumerate(V) if parity(v)]==list(range(1,512,2))
    assert V[1]==512 and V[129]==1024
    for q in range(512):
        for j in range(1,512,2):assert V[q]^V[j]==V[q^j]
    W=list(range(1,512,2))
    assert Counter(a^b for a in W for b in W)==Counter({q:256 for q in range(0,512,2)})
    print('256 common address-preserving translations | exactly 256 two-call words per attained endpoint')
B,P=bank()
G=[]
for p in [2,8,16,32]:
    a,b=profile(lit,p),profile(free,p)
    print('Residues',p,'raw affine dimensions',dict(Counter(a['dim'])),dict(Counter(b['dim'])),
          'panel ranks',[9-rank(i['periods']) for i in [a,b]],'available linear bits',[rank(i['flat'])for i in [a,b]])
    G.append(dict(p=p,a=a,b=b))
assert G[-1]['a']['periods']==G[-1]['b']['periods']==[0]
R=construct()
controls()
save('dynamics',dict(windows=B,powers=P,panels=G,lag=R,lit=lit,free=free))
print('PASS')
