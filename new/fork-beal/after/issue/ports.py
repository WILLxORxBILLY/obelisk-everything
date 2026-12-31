"""Report 13. Independent execution of fixed words, affine cell splitting and audits."""
from itertools import product
from pathlib import Path
from collections import Counter
import json
import sys

NOT, AND = "x35x5x", "3x5y585x5y385"  # Blueprint 12, Rails.lean, lines 42/44
HERE = Path(__file__).parent


def hit(a,b):
    return ((((a & 85)<<1 | (a & 170)>>1) & b).bit_count() & 1)


def turn(a,b):
    return b ^ (a * hit(a,b))


def word(code):
    """Rows are 00 01 10 11, values are destination profile names."""
    return [dict(x=1+(x>>1), y=1+(x&1)) for x in range(4)]


def levels(name):
    code={'NOT':NOT, 'AND':AND, 'NAND':AND+NOT}[name]
    values=[[1]*4]
    # NAND uses two distinct destinations. Its second word sees the first result.
    xy=word(code)
    for k,t in enumerate(code):
        if name=='NAND' and k==len(AND):
            xy=[dict(x=a) for a in values[-1]]
            prev=[1]*4
        else:
            prev=values[-1]
        values.append([turn(actor[t] if t in actor else int(t),v)
                       for actor,v in zip(xy,prev)])
    active=[i for i,v in enumerate(values[-1]) if v==2]
    assert active=={'NOT':[0,1],'AND':[3],'NAND':[0,1,2]}[name]
    return dict(actors=code,values=values,all=[len(set(v)) for v in values],
                success=[len({v[i] for i in active}) for v in values],count=len(active))


class Rail:
    """Each instruction is (address of actor, address of recipient)."""
    def __init__(self,n):
        self.n=n
        self.base=[1,2,3,5,8,1]+[1]*n
        self.code=[]
        self.A=self.T=0

    def gate(self,x,y=None):
        z=len(self.base)
        self.base.append(1)
        actors={'x':x,'y':y,'3':2,'5':3,'8':4}
        self.code.extend((actors[t],z) for t in (AND if y is not None else NOT))
        self.A+=int(y is not None)
        self.T+=int(y is None)
        return z

    def finish(self,z):
        self.probe=len(self.code)
        self.code=self.code+[(z,5),(z,5)]+self.code[::-1]
        assert len(self.code)==2*(13*self.A+6*self.T)+2
        return self

    def init(self,x):
        return self.base[:6]+[1+((x>>i)&1) for i in range(self.n)]+self.base[6+self.n:]

    def run(self,x):
        b=self.init(x)
        answer=None
        cuts=b[:]
        for j,(u,v) in enumerate(self.code):
            if j==self.probe:
                answer=hit(b[u],b[v])
            b[v]=turn(b[u],b[v])
            cuts.append(b[v])
        assert b==self.init(x)
        return answer,cuts


def fixture(n,kind):
    r=Rail(n)
    z=1
    if kind=='NOT':
        return r.finish(r.gate(6))
    if kind=='NAND':
        return r.finish(r.gate(r.gate(6,7)))
    if kind=='star':
        for i in range(1,n):
            p=r.gate(r.gate(6,6+i))
            z=p if i==1 else r.gate(z,p)
    if kind=='dot':
        # z equals dot product. x^y = (x | y) & !(x & y)
        assert n%2==1
        z=5+n
        for j in range(n//2):
            p=r.gate(6+j,6+j+n//2)
            z=r.gate(r.gate(r.gate(r.gate(z),r.gate(p))),r.gate(r.gate(z,p)))
        z=r.gate(z)
    return r.finish(z)


def restrict(cell,row,value):
    """Intersect the raw affine cell with dot(row,x)=value."""
    origin,basis=cell
    delta=value^((origin & row).bit_count()&1)
    pivot=next((u for u in basis if (u & row).bit_count()&1),None)
    if pivot is None:
        return None if delta else cell
    return origin^(pivot*delta),[u^(pivot*((row & u).bit_count()&1))
                                 for u in basis if u!=pivot]


def masks(base,basis,expr):
    """A varying projected bit supplies an affine coordinate on the cell.
    Return equations on raw inputs by solving for a dual vector once per row.
    Here expr is the image at the base followed by images at base+direction.
    """
    result=[]
    for bit in range(4):
        vals=[((v^expr[0])>>bit)&1 for v in expr[1:]]
        if not any(vals):
            continue
        # Every basis produced by branch() has distinct pivot columns.
        # Derive raw dual rows by ordinary elimination, also on arbitrary cells.
        mat={}
        for row,value in zip(basis,vals):
            while row:
                p=row.bit_length()-1
                if p not in mat:
                    mat[p]=(row,value)
                    break
                t,w=mat[p]
                row^=t
                value^=w
            assert row
        dual=0
        for p,(row,value) in sorted(mat.items()):
            dual|=(value^((row & dual).bit_count()&1))<<p
        result.append(dual)
    return result


def branch(cell,matrix):
    cells=[cell]
    for expr in matrix:
        for mask in masks(*cell,expr):
            cells=[q for c in cells for v in (0,1) if (q:=restrict(c,mask,v)) is not None]
    return cells


def audit(r,depth,cell=None):
    """No truth table is provided here. The seed bits are little-endian."""
    if cell is None:
        cell=(0,[1<<i for i in range(r.n)])
    visits=0
    def solve(cell,d):
        nonlocal visits
        visits+=1
        x,basis=cell
        b=list(zip(*(r.init(t) for t in [x]+[x^u for u in basis])))
        mark=None
        for i,(u,v) in enumerate(r.code):
            a,w=b[u],b[v]
            # Affine image generated from basis differences at the current cut.
            points={(a[0],w[0])}
            for p,q in zip(a[1:],w[1:]):
                points |= {(i^p^a[0],j^q^w[0]) for i,j in points}
            assert len(points) in (1,2,4)
            if len({turn(p,q) for p,q in points})>2:
                if d==0:
                    return 0,1<<len(basis),None
                kids=branch(cell,(a,w))
                assert len(kids)==4 and all(len(c[1])==len(basis)-2 for c in kids)
                values=[solve(c,d-1) for c in kids]
                return (sum(z[0] for z in values),sum(z[1] for z in values),
                        next((z[2] for z in values if z[2] is not None),None))
            if i==r.probe:
                mark=[hit(p,q) for p,q in zip(a,w)]
            b[v]=[turn(p,q) for p,q in zip(a,w)]
        assert mark is not None
        if all(t==mark[0] for t in mark):
            return (1<<len(basis),0,x) if mark[0] else (0,0,None)
        candidate=x if mark[0] else x^basis[mark.index(1)-1]
        return 1<<(len(basis)-1),0,candidate
    total,unresolved,sample=solve(cell,depth)
    if sample is not None:
        assert r.run(sample)[0]
    return dict(d=depth,nodes=visits,closed=total,unresolved=unresolved,witness=sample)


def benchmark(n,kind):
    r=fixture(n,kind)
    # Only this independent audit enumerates the cube.
    allrows=[r.run(i) for i in range(1<<n)]
    good=[cuts for ok,cuts in allrows if ok]
    for x,(ans,_) in enumerate(allrows):
        if kind=='star':
            assert ans==int(x%2==0 or x==1)
        if kind=='dot':
            a=(1<<(n//2))-1
            assert ans==int((x>>(n-1))==((x&a&(x>>(n//2))).bit_count()%2))
    def peak(cuts):
        return max(len(set(t)) for t in zip(*cuts))
    p=peak([v for _,v in allrows])
    q=peak(good)
    assert p<=3
    stats=[]
    for d in range(4):
        t=audit(r,d)
        t['missing']=len(good)-t['closed']
        assert 0<=t['missing']<=t['unresolved']
        if q<=2:
            assert 4**d*t['missing']<=3**d*(1<<n)
        stats.append(t)
    L=len(r.code)
    M=len(r.base)
    return dict(name=kind,n=n,A=r.A,T=r.T,turns=L,slots=M,
                rom=2*L*(M-1).bit_length(),clock=L.bit_length(),accepted=len(good),
                peak=p,goodPeak=q,depth=stats)


def starts(actors):
    return [s for s in range(1,64) if possible(actors,s)]


def possible(actors,s):
    for a in actors:
        if not hit(a,s):
            return False
        s^=a
    return True


def contacts():
    # Adjacent pairs, standard chart. All 63 labels and all hitting partners.
    def charge(x):
        return (x & (x>>1) & 21).bit_count()%2
    tests=0
    for x,y in product(range(1,64),repeat=2):
        if not hit(x,y):
            continue
        for s in range(2):
            t=x^((1-charge(x))<<6)
            h=128^(64*s)
            v=128^(charge(x)*y)
            k=v^t
            g=turn(k,h)
            moved=turn(g,t)
            restored=turn(g,moved)
            back=turn(restored,g)
            assert (moved!=t)==(back!=g)==bool(s)
            assert restored==t and turn(v,turn(k,back))==h
            assert (turn(v,turn(k,g))!=h)==bool(s)
            tests+=1
    assert tests==4032
    fresh=[i for i in range(1,64) if not charge(i)]
    cherries=[(x,y) for x,y in product(fresh,repeat=2) if hit(x,y)]
    assert len(cherries)==560 and all(len(starts(c))==16 for c in cherries)
    assert starts([1,2])==list(range(2,64,4))
    assert (1,15) in cherries and hit(3,14) and starts([1,2,1,15])==[]
    # Cross-check the four-leaf count by intersecting start masks.
    tables={c:sum(1<<i for i in starts(c)) for c in cherries}
    shifted={(r,c):sum(1<<(s^r) for s in starts(c)) for r in {a^b for a,b in cherries}
             for c in cherries}
    hist=Counter((tables[(a,b)] & shifted[(a^b,(c,d))]).bit_count()
        for (a,b),(c,d) in product(cherries,repeat=2) if hit(a^b,c^d))
    assert hist=={0:6720,4:120960,8:6720}
    assert starts([1,4])==starts([4,1]) and 10 in starts([1,4])
    assert hit(8,3)!=hit(8,7) and hit(1,2)==hit(5,6)==1
    return dict(echo=tests,starts=starts([1,2]),four=sorted(hist.items()))


def main():
    words={k:levels(k) for k in ('NOT','AND','NAND')}
    cases=[benchmark(n,k) for n,k in [(2,'NOT'),(2,'NAND'),(6,'star'),(10,'star'),(5,'dot'),(9,'dot')]]
    # d=floor((n-1)/2). Lower bound by simple count with half the mass left.
    bounds=[]
    for n in (3,7,11,21,41,81,121,161):
        d=(n-1)//2
        lower=(4**d+4*3**d-1)//(4*3**d)
        bounds.append(dict(n=n,d=d,lower=lower))
    data=dict(words=words,cases=cases,bounds=bounds,bridge=contacts())
    for r in cases:
        print(r['name'],r['n'],r['turns'],r['peak'],r['goodPeak'],r['accepted'],
              [s['missing'] for s in r['depth']])
    large=fixture(128,'star')
    print("128 seed bits, no cube enumeration",audit(large,1))
    print(data['bridge'])
    print('cover lower',bounds[-1])
    path=HERE/'ports.json'
    raw=json.dumps(data,separators=(',',':'))+'\n'
    if '--write' in sys.argv:
        path.write_text(raw)
    assert path.read_text()==raw
    print("PASS",len(raw.encode()),"bytes")


if __name__=='__main__':
    main()
