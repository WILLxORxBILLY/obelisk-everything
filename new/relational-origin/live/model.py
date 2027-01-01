"""Relative live contract. Numbers label audit traces only. Pinned choices are input demands."""
import sys,json,hashlib
from pathlib import Path
from collections import deque
from itertools import pairwise
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'enable'))
from closure import B,save,bank,span,add,Counter,combinations,permutations,times
J,E,U=bank(8)
R={'E':list(E),'U':list(U)}
H=[36,96,67,99,100]
I=Path('inputs')
pins={p.split('/')[-1]:s for s,p in (r.split()for r in (I/'pins.sha256').read_text().splitlines())}
def source(key):
    f,=I.glob('*'+key+'*.json')
    assert hashlib.sha256(f.read_bytes()).hexdigest()==pins[f.name[9:]]
    return json.loads(f.read_bytes())
routes=source('all-seeds')
ten=source('simultaneous')['simultaneous']
pinned=source('gate-results')['all']['results']
def bits(k):
    return [i for i in range(k.bit_length())if k>>i&1]
def value(x,k):
    return add(x[i]for i in bits(k))
def defect(k,X):
    return (k.bit_count()+sum(B[X[i]][X[j]]for i,j in combinations(bits(k),2)))%2
Q=[defect(i,E) for i in range(256)]
def support(tag,u):
    return next(k for k in range(256) if value(R[tag],k)==u)
def search(S,x):
    d={x:[]}
    todo=deque(d)
    while todo:
        u=todo.popleft()
        for i,a in enumerate(S):
            if B[u][a] and a^u not in d:
                d[u^a]=d[u]+[i]
                todo.append(a^u)
    assert set(d)=={i for i in range(1,256)if Q[i]==Q[x]}
    return d
D={t:search(R[t],96)for t in R}
# One geometry-only permission. Child held by the first incidence, named by its two ends.
# Different incomparable opens can be obtained by exchanging the two leaves.
def wedge(P,a,b,c):
    return len({a,b,c})==3 and B[P[a]][P[b]] and B[P[a]][P[c]] and not B[P[b]][P[c]]
def launch(t,h):
    return [('open',4,5),('lead',6,8),('fuse',4,8)]+[('route',i,8) for i in D[t][h]]
# Alternative, wider permission on silent mobile writes.
fast={'E':[('open',2,6),('fuse',5,8)],
      'U':[('open',0,1),('lead',3,8),('fuse',5,8),('route',6,8)]}
def reverse(L):
    return [('close' if p=='open' else 'undo-'+p,i,j)for p,i,j in reversed(L)]
def dep(X):
    seen={0:0}
    for i,v in enumerate(X):
        if v in seen:return seen[v]|(1<<i)
        seen.update({x^v:k|(1<<i)for x,k in seen.items()})
    return 0
def check(X,k):
    return audit(tuple(X),k)
from functools import cache
@cache
def audit(X,k):
    assert len(X) in (8,9) and len(span(X))==256 and bool(k)==(len(X)==9)
    assert not value(X,k)
    d=defect(k,X)
    assert d==sum(1-Q[X[i]]for i in bits(k))%2
    return d
def tick(k,i,j):
    return k^(((k>>j)&1)<<i)
def reject(u,v):
    # object identity models confinement. This cannot be inferred from a profile read.
    return u is not v
class Live:
    def __init__(self,t,narrow=True):
        self.X=R[t][:]
        self.k=0
        self.t=t
        self.narrow=narrow
        self.head=[object() for _ in self.X]
        self.saved=None
        self.log=[]
        self.versions=[0]*8  # audit only
    def call(self,p,i,j,offered=None):
        X=self.X
        curr=(self.head[i],self.head[j])
        if p=="close":curr+=(self.head[8],)
        if offered is not None and (len(offered)!=len(curr) or any(map(reject,offered,curr))):return False
        assert i!=j
        k=self.k
        d=check(X,k)
        a,b=X[i],X[j]
        h=B[a][b]
        if p=='open':
            assert h and self.saved is None
            if self.narrow:assert (i,j)==(4,5) and wedge(X,i,j,6)
            self.saved=(i,j)
            self.k=(1<<i)|(1<<j)|256
            X.append(a^b);self.head.append(object());self.versions.append(0)
            assert d==0
        elif p=='close':
            assert self.saved==(i,j) and h and X[8]==a^b
            assert self.head[8] is not None and d==0
            self.head.pop();X.pop();self.versions.pop();self.saved=None;self.k=0
        else:
            assert self.saved is not None
            if p in ('fuse','undo-fuse'):
                assert not h and a!=b and j==8
                if self.narrow:
                    u,v=self.saved
                    assert i==u and wedge(X,u,v,6)
                    assert b==(X[v]^X[6]^(0 if p=='undo-fuse' else X[u]))
                assert k>>j&1
            else:assert h==int(p!='miss')
            if p!='miss':
                X[j]^=a;self.k=tick(k,i,j)
                if not h:d^=(k>>j)&1
            # Even a genuine refusal hands on a distinct current response state.
            self.head[j]=object();self.versions[j]+=1
        assert check(X,self.k)==d
        self.log.append([p,i,j,h,X[:],self.k,d,self.versions[:]])
        return True
def legal(w):
    m=0
    for n,i in enumerate(w):
        if (m>>i&1)^(n&1)^(i in (0,2))==0:return False
        m^=1<<i
    return True
wide=sorted(set(w for w in permutations((0,0,1,1,2,2,3,3)) if legal(w)))
strict=[w for w in wide if len(set(w[:4]))==4]
def sign(w):return sum(a>b for a,b in combinations(w,2))%2
def readers(X,j,O):
    rows={}
    for i,x in enumerate(X):
        if i!=j:rows.setdefault((B[x][O[0]^O[2]],B[x][O[1]^O[3]]),[]).append(i)
    if (1,1) in rows:
        return [4 if 4 in rows[1,1] else rows[1,1][0]]
    return [rows[1,0][0],rows[0,1][0]]
def fixtures():
    for p in ten:
        yield 'axis',p['tag'],p['h'],p['ops'],p['final'],7,None,H,None
    n=0
    for t in R:
        for path in routes[t]['paths']:
            r=pinned[n];n+=1
            g=r['negative']
            assert (r['tag'],r['seed'],r['turns'])==(t,path['seed'],len(path['path']))
            assert all(r['positive'][k]==g[k]for k in ('target','initial','prep','order','writes','refusals'))
            assert path['final'][g['target']]==g['initial']
            yield 'all',t,r['seed'],path['path'],path['final'],g['target'],g['prep'],g['order'],r
    assert n==len(pinned)==270
def exercise(f,w,short=False,change=False):
    label,t,h,path,final,j,prep,O,r=f
    m=Live(t,not short)
    L=launch(t,h) if not short else fast[t]
    for a in L:m.call(*a)
    assert m.X==R[t]+[h] and m.log[-1][6]==1
    install=[('install',i,l) for i,l in path]
    for a in install:m.call(*a)
    assert m.X==final and set(O)==set(H) and sorted(O)==sorted(H)
    actors=[m.X.index(o) for o in O]
    assert j not in actors and set(bits(m.k))==set(actors)
    if prep:m.call('prepare',m.X.index(prep),j)
    before=m.X[:]
    assert [B[m.X[j]][x]for x in O]==[1,0,1,0,0]
    fixed=m.head[:];seq=[fixed[j]];samples=[];obs=[]
    rr=readers(before,j,O)
    seen=[before[j]]
    for l,b in enumerate(w[:4]+(4,)+w[4:]):
        i=actors[b];v=m.head[j]
        # Substitute the same grade on another wire. Also retry the old target.
        assert not m.call('test',i,j,(object(),v))
        for s,x in enumerate(seen[:-1]):
            if x==m.X[j]:assert not m.call('test',i,j,(m.head[i],seq[s]))
        assert m.call('miss' if b==4 else 'test',i,j,(fixed[i],v))
        seen.append(m.X[j]);seq.append(m.head[j])
        if l in (1,6):
            obs.extend(B[m.X[k]][m.X[j]]for k in rr)
            if change:
                c,d=actors[:2]
                m.call('borrow',c,d)
                samples.append(B[m.X[d]][m.X[j]])
                m.call('undo-borrow',c,d)
                assert m.X[d]==O[1] and fixed[d] is not m.head[d]
                fixed[d]=m.head[d]
    assert m.X==before and len(set(seq))==10 and seen[4]==seen[5]
    assert all(fixed[k] is m.head[k]for k in range(9)if k!=j)
    if len(set(w[:4]))==4:
        assert sum(obs)%2==sign(w)
        if change:assert sum(samples)%2==sign(w)
    if prep:m.call('undo-prepare',m.X.index(prep),j)
    for a in reverse(install)+reverse(L):m.call(*a)
    assert m.X==R[t] and m.k==0 and m.saved is None
    paid=len(m.log)-2*len(L)-1
    if r:
        p=r['negative' if sign(w) else 'positive']
        assert (p['writes']+4*change,p['refusals'],p['sign'],p['ok'])==(paid,1,sign(w),True)
    else:assert j==7 and before[j]==128 and paid==18+4*change and rr==[4]
    return m.log,rr,obs,seen


# Physical storage of *values* only. The relative permission check is independent.
class Packed:
    def __init__(self,t):
        self.x=R[t][:]
        self.d=8
        self.k=0
    def cell(self,i):
        # Always store role 8 in the vacated cell d, if d<8.
        assert i!=self.d
        return self.d if i==8 else i
    def read(self,i):
        if i!=self.d:return self.x[self.cell(i)]
        assert self.k>>i&1
        return add(self.x[self.cell(l)]for l in bits(self.k)if l!=i)
    def pivot(self,i):
        assert self.k>>i&1 and self.k>>self.d&1 and 8 in (i,self.d) and i!=self.d
        slot=min(i,self.d)
        self.x[slot]=self.read(self.d)
        self.d=i
    def run(self,p,i,j):
        a,b=self.read(i),self.read(j)
        h=B[a][b]
        if p=='open':
            assert not self.k and self.d==8 and h
            self.k=256|(1<<i)|(1<<j)
        elif p=='close':
            assert self.d==8 and self.read(8)==a^b
            self.k=0
        elif p=='miss':assert not h
        else:
            assert h==(p not in ('fuse','undo-fuse'))
            if j!=self.d:self.x[self.cell(j)]^=a
            self.k=tick(self.k,i,j)
            assert self.k>>self.d&1
        return h
def packing(f,log):
    label,t,h,path,final,j,prep,O,r=f
    cut=len(launch(t,h))
    segment=log[cut-1:len(log)-cut]
    common=511
    for row in segment:common&=row[5]
    assert common and not (common>>j&1)
    # First surviving H in the *demanded order*, not a new priority selector.
    d=8 if common&256 else next(final.index(a)for a in O if common>>final.index(a)&1)
    c=Packed(t)
    for n,(p,i,l,h2,X,k,delta,v) in enumerate(log):
        if d!=8 and n==cut:c.pivot(d)
        if d!=8 and n==len(log)-cut:c.pivot(8)
        assert c.run(p,i,l)==h2 and c.k==k
        assert [c.read(a)for a in range(len(X))]==X
    assert c.x==R[t] and not c.k and c.d==8
    return d,common
def vtest():
    conflicts=set();mult=Counter();
    for w in wide:
        x=128;X=[x];colors=[0];k=0
        for i in w[:4]+(4,)+w[4:]:
            assert B[x][H[i]]==(i!=4)
            x^=H[i]*(i!=4);X.append(x)
            k=(k+1)%6
            colors.append(k)
        assert len(set(zip(X,colors)))==10
        if w in strict:assert len(set(X[:5]))==len(set(X[5:]))==5
        conflicts.update((i,j)for i,j in combinations(range(10),2)if X[i]==X[j])
        mult[max(Counter(X).values())]+=1
    a=[0,2,4,5,7,9];b=[1,3,6,8]
    assert conflicts==set(combinations(a,2))|set(combinations(b,2))
    assert mult=={2:24,3:16,4:4}
    print('44 version windows, max repeats',sorted(mult.items()),'blind conflict graph K6 + K4')
def order():
    for t,S in R.items():
        assert len(search(S,48))==120 and len(D[t])==135
        assert {p['seed']for p in routes[t]['paths']}==set(D[t])
        assert all(Q[x]for x in S) and Q[96]==Q[100]==0
        assert support(t,96)==96 and not B[32][64]
        assert len(fast[t])==len(bits(support(t,100)))-1
        print(t,'one bridge, route distances',sorted(Counter(map(len,D[t].values())).items()),
              'to 100 via',D[t][100],'support of 100',bits(support(t,100)))
        for pre in (True,False):
            X=S[:]
            if not pre:X.append(16^32)
            X[6]^=X[5]
            if pre:X.append(16^32)
            assert X[6]==96 and check(X,dep(X))==0
        # Both leaves can serve as first parent, with distinct positive junctions.
        for p,q in ((5,6),(6,5)):
            m=Live(t,False)
            for args in [('open',4,p),('lead',q,8),('fuse',4,8)]:m.call(*args)
            assert m.X[-1]==96 and check(m.X,m.k)==1
            assert not m.call('undo-fuse',4,8,(object(),m.head[8]))
            stale=m.head[8]
            for args in [('undo-fuse',4,8),('undo-lead',q,8)]:m.call(*args)
            assert not m.call('close',4,p,(m.head[4],m.head[p],stale))
            assert m.call('close',4,p) and m.X==S
def main():
    assert len(wide)==44 and len(strict)==16 and sum(map(sign,wide))==16
    order();vtest()
    tally=Counter();swaps=Counter();pay=Counter();cost=Counter();ds=[];fail=Counter()
    for f in fixtures():
        group,t,h,path,final,j,prep,O,r=f
        for w in words:
            log,rr,obs,seen=exercise(f,w)
            d,common=packing(f,log)
            if h==100:exercise(f,w,short=True)
        if prep:assert h in (191,248,255)
        tally[group,len(rr)*2]+=1;swaps[group,int(d!=8)*2]+=1
        n=8+2*len(path)+2*bool(prep)
        pay[group,n]+=1
        cost[group,n+2*len(launch(t,h))]+=1
        ds.append([group,t,h,launch(t,h),path,final,j,prep,O,rr,d,common])
        for w in wide:
            if w in strict:
                log,rr,obs,seen=exercise(f,w,change=True)
                # Changed B is rebound in the modifier and again before subsequent use.
                assert len(log)==n+5+2*len(launch(t,h))
            else:
                log,rr,obs,seen=exercise(f,w)
                fail[group,int(sum(obs)%2!=sign(w))]+=1
    for k,c in [('comparisons',tally),('pivots',swaps),('gate',pay),('including open and close',cost),('outside prefix / wrong predictor',fail)]:
        print(k,sorted(c.items()))
    assert tally=={('axis',2):10,('all',2):148,('all',4):122}
    assert swaps=={('axis',0):6,('axis',2):4,('all',0):196,('all',2):74}
    print('280 supplied layouts × 44 windows, 16 with extra write control. No physical occurrence inferred.')
    save('plans.json',json.dumps(dict(J=J,R=R,plans=ds,words=wide,strict=strict),separators=(',',':'))+'\n')
words=[(0,1,2,3,3,0,1,2),(0,1,2,3,3,2,1,0)]
if __name__=='__main__':main()
