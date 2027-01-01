"""Report 40. Exact repair menus, temporal pulse minima and action ledgers."""
from collections import Counter
from fractions import Fraction as F
from itertools import product, permutations
import csv, json, sys
from pathlib import Path
assert __debug__

H = [36,96,67,99,100]
ROWS = [22,41,73,134,97,146,148,104]
def form(x,y):
    return sum(((x>>i)&1)*(y&r).bit_count() for i,r in enumerate(ROWS))%2
def phase(x,y):
    return sum(((x>>i)&1)*(y&((r&((1<<i)-1))|(1<<i))).bit_count()
               for i,r in enumerate(ROWS))%2
def mul(x,y):
    return x^y^(phase(x,y)<<8)
def inverse(x): return x^mul(x,x)
def step(x,y):
    assert form(x,y)
    return mul(x,y)
def power(v):return mul(v,v)>>8
assert all((mul(i,j)^mul(j,i)) == form(i,j)<<8 for i,j in product(range(256),repeat=2))
assert all(not power(x) for x in H)
def pulse(G,w):
    s=list(G); hist=''
    for j in map(int,w):
        x,y=s[j:j+2]
        hit=form(x,y)
        hist+=str(hit)
        s[j:j+2]=[mul(x,y) if hit else y,x]
    return s,hist

def target(t,d):
    return [t[1],t[0],t[2]] if d else t

def words(n):
    for w in product('01',repeat=n):yield ''.join(w)

def balance():
    # One opening triple has independent grades, so this specialization suffices
    # as a necessary test for any code in both banks and all orientations.
    g=[14,16,11]
    rows=[]
    for n in range(12):
        states=[Counter(),Counter()]
        for w in words(n):
            s,h=pulse(g,w)
            for b in (0,1):
                if s==target(g,b):states[b][h.count('1')]+=1
        I,T=states
        rows.append([dict(sorted(d.items()))for d in states])
        if n<3:assert not I or not T
        if n<11:assert not set(I)&set(T)
        else:assert set(I)&set(T)=={11}
    return rows

def setup(t):
    p=3; assert (t[0]^t[1])==p and form(*t[:2]) and not form(p,64)
    # This is the stipulated silent shear at the live junction, not a hit.
    v=t+[p^64]
    E=t[0]==1
    seq=[(8,5),(0,1),(5,1),(1,2),(2,6)] if E else [(8,5),(5,3),(3,6),(0,1),(5,1)]
    for i,j in seq:
        assert form(v[i],v[j])
        v[j]^=v[i]
    assert v==([1,96,100,8,16,99,36,128,67] if E else [14,96,11,100,16,99,36,128,67])
    return v

def poses(v):
    # Breadth first from the actual installed grades. Only outsiders other
    # than the target can be written. Any occupied actor can act.
    loc=[j for j,u in enumerate(v) if u not in H and j!=7]
    layers=[{tuple(v)}]
    for n in range(3):
        answers=[]
        for t in layers[n]:
            if all(power(t[i]) for i in loc):
                for j,k,g in permutations(loc):
                    if not form(t[j],t[k]) and form(t[j],t[g]) and form(t[k],t[g]):
                        answers.append((t,j,k,g))
        if answers:return n
        N=set()
        for t,i,k in product(layers[n],range(9),loc):
            if form(t[i],t[k]):
                x=list(t);x[k]^=t[i];N.add(tuple(x))
        layers.append(N-set.union(*layers))
    assert False

def test_word(w):
    x=128
    for j,a in enumerate(w):
        if j==4: assert not form(H[4],x)
        x=step(H[ord(a)-65],x)
    assert x&255==128
    return x>>8

def stock():
    d={}
    def walk(x,w):
        if len(w)==8:
            assert x&255==128
            d[w]=x>>8
            return
        for j,h in enumerate(H[:4]):
            a=chr(65+j)
            if form(h,x) and w.count(a)<2:walk(mul(h,x),w+a)
    walk(128,'')
    assert len(d)==44 and sum(d.values())==16
    raw=json.loads(Path('../../gate/routes.json').read_text())
    assert d=={r['w']:r['z'] for r in raw['words']}
    assert all(test_word(w)==b for w,b in d.items())
    return d

def corrections():
    # H-only moves can use all five. Central action, if admitted, is a separate choice.
    def candidates(central):
        q={128:1};out=[]
        for n in range(7):
            out.append([q.get(128,0),q.get(384,0)])
            r=Counter()
            for x,b in q.items():
                for h in H:
                    if form(h,x):r[mul(h,x)]+=b
                if central:r[x^256]+=b
            q=r
        assert not any(a and b for a,b in out[:6])
        assert all(out[6])
        return out
    assert Counter('ABCABC')==Counter('ABBACC')
    assert [test_word(x) for x in ['ABBACC','ABCABC']]==[0,1]
    return dict(hit=candidates(False),mixed=candidates(True))

def audit_bank(E,stock):
    v=setup(([1,2,4,8] if E else [14,13,11,7])+[16,32,64,128])
    extra=[(2,0),(1,0)] if E else []
    idx=[3,4,0] if E else [0,4,2]
    M=v.index(100)
    assert poses(v)==len(extra)
    V=v.copy()
    for i,j in extra:V[j]=step(V[i],V[j])
    guard=[V[j] for j in idx]
    assert [q&255 for q in guard]==([8,16,5] if E else [14,16,11])
    assert form(guard[0]^guard[1],100)
    for words_,uniform in ((QUICK,False),(EVEN,True)):
        for init in product(range(2),repeat=3):
            for h,b in product(range(2),repeat=2):
                t=target([g^(a<<8) for g,a in zip(guard,init)],h)
                s,hs=pulse(t,words_[b])
                assert s==target(t,b)
                assert hs==('1'*11 if uniform else str(1-b)*3)
        if uniform:assert Counter(words_[0])==Counter(words_[1])
    for i,j in extra[::-1]:V[j]=step(inverse(V[i]),V[j])
    assert V==v
    n=0
    baseline=form(guard[0],v[M])
    for w,a,f in product(stock,range(2),range(2)):
        x=128^(a<<8); y=x
        W=mul(x,36)
        for j,r in enumerate(w):
            if j==4:assert not form(100,y)
            y=step(H[ord(r)-65],y)
        y^=f<<8
        z=stock[w]^f
        assert y==x^(z<<8)
        # Right ordered child in either service convention.
        assert mul(inverse(W),mul(y,36))==z<<8
        for p in (QUICK,EVEN):
            g=guard
            for b in (a,y>>8,z):
                g,hs=pulse(g,p[b])
            assert g==guard
            gt=pulse(pulse(guard,p[a])[0],p[y>>8])[0]
            assert form(gt[0],v[M])^baseline==z
            assert form(gt[1],v[M])^baseline==1-z
        for h in ('ABBACC','ABCABC')[z]:
            y=step(H[ord(h)-65],y)
        assert y==x and mul(y,36)==W
        n+=1
    return dict(bank=v,setup=extra,indices=idx,guard=[x&255 for x in guard],marker=M,
                modes=n,fast=22+2*len(extra)+9,equal=22+2*len(extra)+33)
QUICK=['111','000']
EVEN=['11010101011','10011001111']

def value(p,n):
    return F(4*p*n,p+n) if p+n else F(0)
def expo(p,n):
    return F((p+n)**(p+n),p**p*n**n)
def exact(p,n,K,minimum):
    b=6-minimum
    candidates=[]
    for x in range(1,p+1):
        if 6*x>K:break
        y=n if b==0 else min(n,(K-6*x)//b)
        if y>0:candidates.append((x,y))
    if not candidates:return {}
    def maximum(f):
        m=max(f(x,y)for x,y in candidates)
        A=[(x,y)for x,y in candidates if f(x,y)==m]
        return A
    return {'U':maximum(value),'C':maximum(expo)}
def measure(cells,A,c):
    N=sum(p+n for p,n in cells)
    L=sum((p+n)*A+c*n for p,n in cells)
    t=F(c,2*A+c)
    U=F(0);d=F(0);U0=F(0)
    for p,n in cells:
        s=F(p-n,p+n)
        old=value(p,n)
        v=value(A*p,(A+c)*n)
        assert F(A*p-(A+c)*n,A*p+(A+c)*n)==(s-t)/(1-s*t)
        assert v==old*F(2*A+c,2)*(1-t*t)/(1-s*t)
        U+=v/L
        d+=F(A*p-(A+c)*n,L)
        U0+=old/N
    return dict(eventN=N,events=cells,length=L,bias=str(d),oldU=str(U0),U=str(U),radiusSq=str(U+d*d))
def packet(stock):
    x=list(csv.DictReader(open('../../marked/packet.csv')))
    assert len(x)==4382 and len({r['name'] for r in x})==294
    paths=['ABCD','CBAD','ADCB','CDAB']
    M=Counter()
    for k in range(286,294):
        z=[r for r in x if int(r['name'])==k]
        assert len(z)==512
        for i,r in enumerate(z):
            assert int(r['phase'])==i
            u=int(r['X6']);a=u&3;b=(u>>4)&3
            w=paths[a]+paths[b][::-1]
            assert (-1)**stock[w]==int(r['four_slide'])
            if k==286:M[a,stock[w]]+=1
    base=[(M[i,0],M[i,1])for i in range(4)]
    assert base==[(68,60)]*2+[(60,68)]*2
    return base
def main():
    s=stock()
    B={k:audit_bank(k=='E',s)for k in 'EU'}
    base=packet(s)
    out=dict(banks=B,quick=QUICK,equal=EVEN,byLength=balance(),repair=corrections())
    assert out['byLength'][11][0][11]==1
    out['clocks']={}
    for k,v in [('active',[(256,256)]),('firstLeg',base),('distinct',[(8,8)]),('broad',[(28,16)])]:
        out['clocks'][k]={}
        for j in [24,31,35,55,59]:
            for c in (0,1,6):
                out['clocks'][k][f'{j}+{c}']=measure(v,j,c)
    for k in ('active','firstLeg','broad'):
        print(k,[(i,z['length'],z['bias'],z['U'])for i,z in out['clocks'][k].items()if i.startswith('24+')])
    assert out['clocks']['active']['24+6']['U']=='80/81'
    assert out['clocks']['active']['24+1']['U']=='2400/2401'
    out['at1536']=exact(256,256,1536,1)
    assert out['at1536']==dict(U=[(136,144)],C=[(131,150)])
    out['fringe']={f'{p}+{n}':{str(k):exact(p,n,k,1)for k in range(0,6*p+5*n+1,max(1,(p+n)//32))} for p,n in [(256,256),(8,8),(28,16)]}
    print('pulse classes at 11',out['byLength'][11])
    print('correction signs at 6',out['repair']['hit'][6])
    print('temporal',[(k,b['guard'],b['fast'],b['equal'],b['modes'])for k,b in B.items()])
    print('K = 1536 optima',out['at1536'])
    Path(sys.argv[1]).write_text(json.dumps(out,separators=(',',':'))+'\n')
if __name__=='__main__':main()
