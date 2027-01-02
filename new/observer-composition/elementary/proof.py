"""Exact checks. Run from the elementary directory. No file imports from the network."""
import sys,os,json
from pathlib import Path
from collections import Counter,defaultdict
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'attachment'))
from stamp import *
from internal import Algebra
ALL=((0,0),*permutations(range(8),2))
def action(h,word):
    for a in word:h=step(h,*a)
    return h
def wedge(v,i,j,k):
    return B(v[i],v[j])and B(v[i],v[k])and not B(v[j],v[k])
def event(v,a,b):
    i,j=a;k,l=b
    return j==k and len({i,j,l})==3 and wedge(v,i,j,l)
def degrees(h):
    return tuple(x.bit_count()for x in gram(h))
def code(h):return ''.join(map(str,sorted(degrees(h))))
def powers(h):
    q=[total(h),total(x for x,d in zip(h,degrees(h))if d==2)]
    for _ in range(3):q.extend(L(h,x)for x in q[-2:])
    return tuple(q)
def test(q,a,b):return B(choose(a,q),choose(b,q))
def probes(q):return test(q,40,65),test(q,4,162),test(q,34,65)
PATH=((0,1),(1,2))
DET=((0,2),(1,2),(0,1))
TWO={'E':'22334455','U':'24444455'}
ALT={'E':'22334444','U':'24444556'}
REC={'E':(201,164,134),'U':(49,30,2)}
def parity(h):return sum((d&1)<<i for i,d in enumerate(degrees(h)))
def triple(v):
    x,y,z=v[:3]
    return 4*B(x,y)+2*B(x,z)+B(y,z)
class Detector(Algebra):
    def note(self,stage):pass
    def lin(self,n,q):return self.total(x for i,x in enumerate(q)if (n>>i)&1)
    def two(self,g,i):
        # r[j] is v when exactly j hits were seen and zero otherwise.
        v=g[i];r=[v]
        for k,w in enumerate(g):
            if i==k:continue
            incoming=[self.delta(z,w)for z in r]
            r=[self.add(r[0],incoming[0])]+[self.add(self.add(r[j],incoming[j]),incoming[j-1])if j<len(r)else incoming[j-1] for j in range(1,min(3,len(r)+1))]
        return r[2]
    def decode(self,g):
        self.note('degree')
        p=self.total(self.two(g,k)for k in range(8))
        self.note('moments')
        q=[self.total(g),p]
        for _ in range(6):q.append(self.total(self.delta(w,q[-2])for w in g))
        self.note('decision')
        d=self.delta(self.lin(40,q),self.lin(65,q))
        self.note('recover')
        def get(n):
            a,b={'E':(4,162),'U':(34,65)}[n]
            y=self.lin(b,q);pulse=self.delta(self.lin(a,q),y)
            return tuple(self.relay(pulse,y,self.lin(i,q))for i in REC[n])
        xyz=tuple(self.add(u,v)for u,v in zip(get('E'),get('U')))
        self.note('inverse')
        # Both destinations selected relative to the actual incoming unordered roster.
        x,y,z=xyz
        def restore(a):
            atz=self.onlyzero(self.add(a,z),y,g)
            aty=self.onlyzero(self.add(a,y),x,g)
            return self.turn(aty,self.turn(atz,a))
        return d,xyz,tuple(map(restore,g))

def isom(v,h):
    A,C=gram(v),gram(h)
    def go(p):
        i=len(p)
        if i==8:return p
        for k in range(8):
            if k in p or A[i].bit_count()!=C[k].bit_count():continue
            if all(B(v[i],v[j])==B(h[k],h[p[j]])for j in range(i)):
                r=go((*p,k))
                if r:return r
    return go(())
def triple_check():
    # Formal independent triple. Every alternating table occurs inside a larger
    # nonsingular space. Distinct placements might be required in the banks.
    group=[];best={}
    steps=list(permutations(range(3),2))
    def nextbit(h,a):
        c,t,u=h>>2,h>>1&1,h&1
        m=[[0,c,t],[c,0,u],[t,u,0]]
        i,j=a
        for r in range(3):
            if r!=i and r!=j:m[j][r]=m[r][j]=m[j][r]^(m[i][j]&m[i][r])
        return 4*m[0][1]+2*m[0][2]+m[1][2]
    group.append(tuple(range(8)));best[group[0]]=0
    for s in group:
        for a in steps:
            r=tuple(nextbit(h,a)for h in s)
            if r not in best:
                group.append(r);best[r]=best[s]+1
    swap=(0,1,2,3,4,6,5,7)
    assert len(group)==24 and best[swap]==3
    print('Triple permutations',len(group),'Fredkin minimum',best[swap])
def prep(b):
    out={};queue=[(b,())];seen={b}
    for h,w in queue:
        out.setdefault(triple(h),w)
        if len(out)==8:return [out[i]for i in range(8)]
        for a in actions(h):
            v=step(h,*a)
            if v not in seen:queue.append((v,(*w,a)));seen.add(v)
    raise AssertionError
def audit():
    triple_check()
    report={};sigs={};dt=Detector()
    for n,b in BANKS.items():
        A=automorphisms(b)
        counts=Counter();orbits=Counter();early=Counter();shown=defaultdict(set);done=set()
        for i,j in actions(b):
            Z={k for k in range(8)if k not in (i,j)and wedge(b,i,j,k)}
            fixed=[k for k in Z if all(p[k]==k for p in A if p[i]==i and p[j]==j)]
            assert not fixed
            orbits[len(Z)]+=1
            stabilizer=[p for p in A if p[i]==i and p[j]==j]
            for k in set(range(8))-{i,j}:
                z=total(b[l] for l in {p[k]for p in stabilizer})
                assert B(b[i],z)==B(b[j],z)
        assert orbits==({2:24}if n=='E'else{2:32,0:8})
        for a,h,_ in opportunities(b):
            for c,v,_ in opportunities(h):
                q=powers(v);yes=bool(event(b,a,c));back=bool(event(b,a,c[::-1]))
                assert yes==(code(v)in TWO.values()) and back==(code(v)in ALT.values())
                assert probes(q)==(yes,yes and n=='E',yes and n=='U')
                assert sigs.setdefault(gram(q),yes)==yes
                counts['forward'if yes else 'reverse' if back else 'other']+=1
                # Exact decoder tested for every distinct positive-or-idle history.
                d,xyz,out=dt.decode(v)
                assert d==choose(40,q)*yes
                assert xyz==(tuple(v[i]for i in (*a,c[1]))if yes else (0,0,0))
                assert out==(b if yes else v)
                if yes:
                    assert len(automorphisms(v))==(1 if n=='E'else 2)
                    assert all(all(p[k]==k for k in (*a,c[1]))for p in automorphisms(v))
                    assert any(tuple(p[i]for i in (0,1,2))==(*a,c[1])for p in A)
                    perm=tuple((5*i+3)%8 for i in range(8))
                    assert dt.decode(tuple(v[i]for i in perm))==(d,xyz,tuple(b[i]for i in perm))
        for a,c in product(ALL,repeat=2):
            v=action(b,(a,c))
            assert (code(v)in TWO.values())==bool(event(b,a,c))
            assert (code(v)in ALT.values())==bool(event(b,a,c[::-1]))
        t=action(b,PATH);assert t==action(b,DET)
        def trace(w):
            g=b
            for a in w:
                assert B(g[a[0]],g[a[1]])
                g=step(g,*a)
            return g
        assert trace(DET)==t and not any(DET[i][1]==DET[i+1][0]for i in range(2))
        simple=((0,1),(1,0),(1,3))
        imp=trace(simple);pi=isom(imp,t)
        assert pi and len({j for _,j in simple})==3
        if n=='E':assert isom(trace(((0,1),(1,3),(3,5))),t)
        # Enumerate every continuation on a newly enabled edge oriented outwards.
        stack=[(b,None,())];depth=[]
        while stack:
            after=[]
            for h,old,w in stack:
                for i,j in actions(h):
                    if w and (w[-1][1]!=i or B(old[i],old[j])):continue
                    v=step(h,i,j)
                    assert (code(v)in TWO.values())==(len(w)==1)
                    after.append((v,h,(*w,(i,j))))
            if after:depth.append(len(after))
            stack=after
            assert len(depth)<=4
        plans=prep(b)
        for t0,w in enumerate(plans):
            g=action(b,w)
            assert triple(g)==t0
            u=step(g,0,1)
            assert triple(u)==(t0^(t0>>2&t0>>1&1))
            echo=(*PATH,(0,1))
            assert triple(action(g,echo))==(0,1,2,3,4,6,5,7)[t0]
            assert action(g,echo*2)==g
        print(n,'openings by clean choices',sorted(orbits.items()),'partition',counts,'outward lengths',depth,'iso',pi)
        print(n,'shortest fixed triple preparations',list(map(len,plans)),'q',powers(t),'selector',REC[n])
        report[n]=dict(plan=plans,clean=depth,opportunities=dict(counts),exchange=pi,terminal=t,mask=REC[n],q=powers(t))
    # Minimal walk depth in the declared mask class, all single comparisons.
    best=100;valid=0
    for a,b in combinations(range(1,256),2):
        if all((choose(a,G)&b).bit_count()%2==target for G,target in sigs.items()):
            valid+=1
            used=a|b
            best=min(best,sum(max([0]+[i//2 for i in range(k,8,2) if used>>i&1])for k in (0,1)))
    print('Distinct moment tables',len(sigs),'exact single-pair masks',valid,'minimum total applications of L',best)
    assert best==5
    return report
if __name__=='__main__':save('evidence/audit.json',audit())
