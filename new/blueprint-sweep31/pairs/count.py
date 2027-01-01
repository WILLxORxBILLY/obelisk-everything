"""One-query decoder and literal chronological verification. All arithmetic in Z or Z[sqrt(d)]."""
from itertools import product
from math import isqrt
from collections import Counter,defaultdict

class Ring:
    def __init__(self,draws):
        assert draws in (1,2)
        self.copies=draws
        self.c,self.h=(1,2) if draws==1 else (5,4)
        self.d=self.h**2+1
        # For matrix c I+B, outputs a I+b B in class order E, H, C, S
        self.coef=[(1,0),(self.h,1),(-13,3) if draws==1 else (-43,7),(-1,1)]
    def mul(self,x,y):
        a,b=x;u,v=y
        return a*u+self.d*b*v,a*v+b*u
    def pow(self,x,n):
        assert n>=0
        r=(1,0)
        while n:
            if n&1:r=self.mul(r,x)
            n//=2
            if n:x=self.mul(x,x)
        return r
    @staticmethod
    def scale(x,c):return x[0]*c,x[1]*c
    @staticmethod
    def add(x,y):return x[0]+y[0],x[1]+y[1]
    def round_half(self,x,D):
        a,b=x
        v=isqrt(b*b*self.d)
        if b<0:v=-v-1
        return (a+v+D)//(2*D)
    def nearest(self,x,D,k):
        y=self.mul(x,self.pow((self.h,1),k))
        a=self.round_half(y,D)
        b=self.round_half((self.d*y[1],y[0]),self.d*D)
        return self.mul((a,b),self.pow((-self.h,1),k))
    def recover(self,n,sizes,G,total,spins):
        """Recover requested contraction, without reading G's paths, layout or edge list."""
        m=sum(sizes);k=n+5*m+4
        assert G>=8*k and G%2==0
        # X = (2 sqrt(d))^m * Z / lambda+^total
        x=self.scale(self.mul(self.pow((0,2),m),self.pow((self.c,-1),total)),spins)
        D=(self.c**2-self.d)**total
        step=self.pow((self.c*self.c+self.d,2*self.c),G)
        den=(self.c**2-self.d)**G
        acc=(0,0);cs=[]
        for cnt in product(*(range(z+1) for z in sizes[::-1])):
            digit=self.nearest(x,D,k);cs.append(digit)
            x=self.mul(self.add(x,self.scale(digit,-D)),step);D*=den
            f=digit
            for (a,b),j,z in zip(self.coef,cnt[::-1],sizes):
                f=self.mul(f,self.pow((a,b),z-j))
                f=self.mul(f,self.pow((a,-b),j))
            acc=self.add(acc,f)
        assert x==(0,0)
        scale=self.pow((0,2),m)
        j=m%2
        assert acc[1-j]==0 and acc[j]%scale[j]==0
        return acc[j]//scale[j],cs
    def factor(self,m_original,neg):
        return (2*self.h)**m_original*(-2*self.h)**(2*m_original)*self.h**neg

def lengths(n,edges):
    sizes=[sum(e[-1]==i for e in edges) for i in range(4)]
    G=8*(n+5*len(edges)+4)
    p=G;steps=[]
    for c in sizes:steps.append(p);p*=c+1
    return sizes,G,[steps[i] for x,y,i in edges]

def literal_graph(n,edges,r):
    # Independent exact transfer along every path, for comparison to the chronological computation.
    vals=[];qs=[]
    sizes,G,lens=lengths(n,edges)
    for (u,v,k),l in zip(edges,lens):
        a,b=r.coef[k]
        vals.append([a+b*r.h,b,b,a-b*r.h])
        q1,q2=1,0
        for _ in range(l):q1,q2=r.c*q1+r.d*q2,q1+r.c*q2
        qs.append([q1+q2*r.h,q2,q2,q1-q2*r.h])
    def calc(tab):
        s=0
        for y in product(range(2),repeat=n):
            x=1
            for (i,j,k),value in zip(edges,tab):x*=value[2*y[i]+y[j]]
            s+=x
        return s
    Z=calc(qs)
    ans,ds=r.recover(n,sizes,G,sum(lens),Z)
    assert ans==calc(vals)
    return ans,Z

def schedule(V,edges,copies):
    """Give an actual schedule on a square-grid subgraph. One tap per grid vertex."""
    lo=min(x-y for x,y in V)
    def site(v):return v[0]-v[1]-lo
    def time(v):return v[0]+v[1]
    phases=defaultdict(list);target=Counter()
    for x,y in edges:
        assert sum(abs(a-b) for a,b in zip(x,y))==1 and x in V and y in V
        l=min(site(x),site(y))
        phases[2*min(time(x),time(y))+1].append(('draw',l,None))
        target[min((x,y),key=site)]^=copies%2
    for v in V:phases[2*time(v)+2].append(('tap',site(v),target[v]))
    b=Counter()
    for k in sorted(phases):
        for op,i,r in sorted(phases[k]):
            if op=='tap':
                b[i]^=r
                yield op,i,b[i]
            else:
                for _ in range(copies):yield op,i,None

def chron(seq):
    # Independent fresh draw transitions. Strip known values only after reading.
    rows={0:1};known=0;peak=1
    for op,i,r in seq:
        if op=='tap':
            bit=1<<i
            rows={v&~bit:c for v,c in rows.items() if bool((v^known)&bit)==bool(r)}
            known=(known&~bit)|(r<<i)
        else:
            nxt=Counter()
            for v,c in rows.items():
                for x in (0,1,3):nxt[v^(x<<i)]+=c
            rows=nxt;peak=max(peak,len(rows))
    assert not rows or list(rows)==[0]
    return sum(rows.values()),peak

def main():
    import random
    rng=random.Random(31)
    for copies in (1,2):
        r=Ring(copies)
        # Actual nontrivial source is the edge between vertices 2 and 3 with a sign at 2.
        # Vertex 1 copies 2 and has a sign leaf. Vertices 0 and 4 are the compensation leaves.
        E=[(2,0,2),(2,3,1),(3,4,2),(2,1,0),(1,5,3)]
        sizes,G,lens=lengths(6,E)
        anchors={2:(0,0)}
        directions=[(-1,0),(1,0),(1,0),(0,1),(0,1)]
        V={(0,0)};expanded=[]
        for (u,v,j),L,(dx,dy) in zip(E,lens,directions):
            x,y=anchors[u]
            for _ in range(L):
                prev=x,y;x+=dx;y+=dy
                assert (x,y) not in V
                V.add((x,y));expanded.append((prev,(x,y)))
            anchors[v]=x,y
        seq=list(schedule(V,expanded,copies))
        count,peak=chron(seq)
        ans,Z=literal_graph(6,E,r)
        assert Z==count<<len(V) and ans==r.factor(1,1)
        if copies==2:assert all(b==0 for op,i,b in seq if op=='tap')
        print('Copies',copies,'lengths',lens,'vertices',len(V),'operations',len(seq),
              'peak bins',peak,'count bits',count.bit_length(),'signed sum',ans//r.factor(1,1))
        # Adversarial cancellation, repeated classes, unsorted edges and empty classes.
        for _ in range(35):
            n=rng.randrange(2,7);m=rng.randrange(1,6)
            es=[(*rng.sample(range(n),2),rng.randrange(4)) for k in range(m)]
            literal_graph(n,es,r)
        print('Matched 35 additional contractions')
        for a,b in product((0,1),repeat=2):
            vals=sum((-1)**z for z in (0,a,a+b))
            assert (vals*(-1)**a)**copies==[r.c+r.h,1,1,r.c-r.h][2*a+b]
        for u,v in product((0,1),repeat=2):
            out=[]
            for w in (0,1):
                z=sum((-1)**(a+b) for a,b,c in product((0,1),repeat=3)
                      if not(a and (u or v or w)) and not(w and (u or v))
                      and not(b and (w or c)) and not(w and c))
                # NOR followed by NOT with output summed. Sum is exactly one at the valid NOR value.
                if z:out.append((w,z))
            assert out==[(int(not (u or v)),1)]
        print('Edge signs and NOR controls passed')
if __name__=='__main__':main()
