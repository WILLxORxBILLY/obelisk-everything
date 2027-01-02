"""An independent fixed-word realization on the three-colour service."""
from itertools import combinations, permutations, product

# Edge order 01,02,12. Each triple is independent as a formal grade list.
# Positions 0,1,2 are the requested actor, recipient, and fixed helper.
PATTERNS=((1,1,0),(1,0,1),(0,1,1),(1,1,1))
MENU=((0,2),(1,2),(0,3),(1,3),(3,2),(2,3))
UNSIGNED=(21,12,2)*3+(21,12)
ORIENTED=(21,12,2,21,12,-2,21,12,-2,-21,-12)
FORWARD=(21,21,21,12,2,21,12,2,21,21,21,12,2,21,12)


class Law:
    def __init__(self,n,entries,signed=True):
        assert len(entries)==n*(n-1)//2
        rows=[0]*n
        for (i,j),b in zip(combinations(range(n),2),entries):
            rows[i]|=b<<j
            rows[j]|=b<<i
        self.bit=(1<<n) if signed else 0
        # Signs from commuting lower-index generators across higher-index
        # generators and from the n negative squares.
        cocycle=[(x&((1<<i)-1))|(1<<i) for i,x in enumerate(rows)]
        self.gram=[0]
        self.phase=[0]
        for a,b in zip(rows,cocycle):
            self.gram += [x^a for x in self.gram]
            self.phase += [x^b for x in self.phase]
        self.mask=(1<<n)-1
    def ask(self,a,b):
        return (self.gram[a&self.mask]&b).bit_count()%2
    def step(self,v,i,j,inv=False):
        a,b=v[i],v[j]
        if not self.ask(a,b):return v
        sign=((self.phase[b&self.mask]&a).bit_count()^inv)%2
        return v[:j]+((a^b)^(sign*self.bit),)+v[j+1:]
    def run(self,v,word):
        for i,j,inv in word:v=self.step(v,i,j,inv)
        return v


def word(codes,perm=(0,1,2)):
    return [(perm[abs(k)//10],perm[abs(k)%10],k<0)for k in codes]


def shortest(patterns,signed,both):
    # States are simultaneous images of a formal basis under one common
    # word, at each comparison pattern. A backwards edge uses the inverse
    # of the corresponding allowed forward command.
    laws=[Law(3,r,signed)for r in patterns]
    start=((1,2,4),)*len(laws)
    goal=tuple(law.step(v,0,1)for v,law in zip(start,laws))
    left,right=[start],[goal]
    seen,other={start},{goal}
    ops=[(i,j,inv)for i,j in permutations(range(3),2)if 2 in (i,j)
         for inv in ([0,1] if both else [0])]
    for d in range(1,16):
        nxt=[]
        for v in left:
            for i,j,inv in ops:
                u=tuple(law.step(g,i,j,inv^(d%2==0))for g,law in zip(v,laws))
                if u in other:return d
                if u not in seen:
                    seen.add(u)
                    nxt.append(u)
        left,right=right,nxt
        seen,other=other,seen
    raise AssertionError


def star_min(k,i,j,signed):
    laws=[Law(4,tuple(int(w[a]!=w[b])for a,b in combinations(range(4),2)),signed)
          for w in [(0,1,x,y)for x,y in product(range(3),repeat=2)]]
    ini=((1,2,4,8),)*len(laws)
    def step(v,a,b,z=0):
        return tuple(law.step(g,a,b,z)for g,law in zip(v,laws))
    end=step(ini,i,j)
    left,right=[ini],[end]
    seen,other={ini},{end}
    ops=[(a,b)for a,b in permutations(range(4),2) if k in (a,b)]
    for d in range(1,16):
        new=[]
        for v in left:
            for a,b in ops:
                u=step(v,a,b,d%2==0)
                if u in other:
                    return d
                if u not in seen:
                    seen.add(u)
                    new.append(u)
        left,right=right,new
        seen,other=other,seen
    raise AssertionError

STAR=(
    (0,1,2,(1,10),(1,10,1,1,2,10,1)),
    (0,2,3,(20,10,2,20),(3,3,3,30,20,3,30,20,3,3,3,30,20,3,30)),
    (2,0,3,(21,12,20,2),(12,12,21,12,2,2,20,2,23,2,20,12,21)),
)

def verify_stars():
    for k,i,j,p,w in STAR:
        direct=p+(k*10+j,)+tuple(-x for x in p[::-1])
        assert star_min(k,i,j,False)==len(direct)
        assert star_min(k,i,j,True)==len(w)
        for x,y in product(range(3),repeat=2):
            colours=(0,1,x,y)
            law=Law(4,tuple(int(colours[a]!=colours[b])for a,b in combinations(range(4),2)))
            for s in range(16):
                v=tuple((1<<i)^(((s>>i)&1)*16) for i in range(4))
                assert law.run(v,word(p,range(4)))[k]==v[i]
                for q in (direct,w):
                    assert all(k in divmod(abs(r),10) for r in q)
                    assert law.run(v,word(q,range(4)))==law.step(v,i,j)
        print('Star',k,'target',i,j,'minimum unsigned/oriented and forward-only',len(direct),len(w))


def check():
    verify_stars()
    for codes,signed,both in [(UNSIGNED,False,False),(ORIENTED,True,True),(FORWARD,True,False)]:
        print('Fixed triple',('unsigned' if not signed else 'signed oriented' if both else 'signed forward'),len(codes))
        assert shortest(PATTERNS,signed,both)==len(codes)
        for bits in PATTERNS+((0,0,0),):
            law=Law(3,bits,signed)
            for q in range(8):
                g=tuple((1<<j)^(((q>>j)&1)*law.bit)for j in range(3))
                h=law.run(g,word(codes))
                assert h==law.step(g,0,1)
                assert law.run(h,word([-k for k in codes[::-1]]))==g
    # Actual basis restriction of either opening. E=(1,2,4,8), U=(14,13,11,7)
    # in the same low four E coordinates.
    law=Law(4,(1,1,0,0,1,1),True)
    assert all(law.ask(i,j)==law.ask(m,n)
               for i,m in zip((1,2,4,8),(14,13,11,7))
               for j,n in zip((1,2,4,8),(14,13,11,7)))
    for name,b in [('E',(1,2,4,8)),('U',(14,13,11,7))]:
        states=[b]
        for g in states:
            for i,j in MENU:
                v=tuple(x&15 for x in law.step(g,i,j))
                if v not in states:states.append(v)
        assert len(states)==54
        shapes={tuple(law.ask(g[i],g[j])for i,j in combinations(range(4),2))for g in states}
        assert shapes=={tuple(int(c[i]!=c[j])for i,j in combinations(range(4),2))for c in [(0,1,x,y)for x,y in product(range(3),repeat=2)]}
        for k in range(4):
            patterns=set()
            for v in states:
                for q in range(16):
                    f=tuple(x^(((q>>j)&1)<<4) for j,x in enumerate(v))
                    for i,j in MENU:
                        h=law.step(f,i,j)
                        if k in (i,j):continue
                        shape=tuple(law.ask(f[a],f[b])for a,b in [(i,j),(i,k),(j,k)])
                        patterns.add(shape)
                        assert law.run(f,word(ORIENTED,(i,j,k)))==h
                        assert law.run(f,word(FORWARD,(i,j,k)))==h
            assert patterns<=set(PATTERNS)|{(0,0,0)}
            print(name,'star',k,'54 cuts, 16 signs, all six letters',len(patterns),'emulated patterns')
    print('Uniform replay passed.')


if __name__=='__main__':
    check()
