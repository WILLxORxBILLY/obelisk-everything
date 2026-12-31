"""Numeric reference only for stimuli and independent checks. O33 order."""
from functools import lru_cache
from itertools import combinations
I=list(combinations(range(6),2))
STD=16897
C=[1,20,4800,2304000,1382400000,928972800000]
S=sum(C[1:])
END=36+28*S
def bit(x,i):return x>>i&1
def F(x):return [i for i in range(6) if bit(x,i)]
def cal(law=STD,chart=0):
    def B(x,y):return sum(bit(law,i)*(bit(x,a)*bit(y,b)^bit(x,b)*bit(y,a)) for i,(a,b) in enumerate(I))%2
    def Q(x):return ((x&chart).bit_count()+sum(bit(law,i)*bit(x,a)*bit(x,b) for i,(a,b) in enumerate(I)))%2
    return B,Q
def frame(image,linear=0):
    b,q=cal()
    assert not q(linear)
    return (sum(b(image[i],image[j])<<a for a,(i,j) in enumerate(I)),
            sum((q(x)^b(x,linear))<<i for i,x in enumerate(image)))
class Tree:
    def __init__(self,law=STD,chart=0):
        self.law,self.chart=law,chart
        self.B,self.Q=cal(law,chart)
        self.fresh=[x for x in range(1,64) if not self.Q(x)]
        self.marks=[x for x in range(1,64) if self.Q(x)]
        assert len(self.fresh)==35 and all(any(self.B(x,1<<i) for i in range(6)) for x in range(1,64))
    @lru_cache(None)
    def makers(self,z,n):
        return [x for x in (self.fresh if n==1 else self.marks) if self.B(x,z)]
    def offset(self,n,i):return sum(12*C[a]*C[n-a] for a in range(1,i))
    def describe(self,t):
        if isinstance(t,int):return 0,t,0,self.fresh.index(t)+1
        (i,x,l,_),(j,y,r,_)=map(self.describe,t)
        assert self.B(x,y) and (i==0)==(j==0) and i+j<=5
        n=i+j or 1
        z=x^y
        d=self.makers(z,n).index(x)
        rank=self.offset(n,i)+(d*C[i]+l)*C[j]+r
        return n,z,rank,36+S*self.marks.index(z)+sum(C[1:n])+rank
    def code(self,t):return self.describe(t)[-1]
    def unrank(self,n,z,r):
        assert 0<=r<C[n]
        if n==1:
            x=self.makers(z,1)[r]
            return (x,x^z)
        i=max(j for j in range(1,n) if self.offset(n,j)<=r)
        d,m=divmod(r-self.offset(n,i),C[i]*C[n-i])
        x=self.makers(z,n)[d]
        l,b=divmod(m,C[n-i])
        return self.unrank(i,x,l),self.unrank(n-i,x^z,b)
    def decode(self,c):
        assert 0<c<END
        if c<=35:return self.fresh[c-1]
        j,r=divmod(c-36,S)
        n=max(n for n in range(1,6) if sum(C[1:n])<=r)
        return self.unrank(n,self.marks[j],r-sum(C[1:n]))
    def ten(self):
        t=self.unrank(5,self.marks[8],C[5]//2+529123)
        assert self.decode(self.code(t))==t
        return t
def interleave(t):
    if isinstance(t,int):return t
    x,y=map(interleave,t)
    assert max(x,y)<2**96
    return sum(((v>>(6*j))&63)<<(12*j+6*i) for j in range(16) for i,v in enumerate((x,y)))
ALT=frame([1,4,2,8,17,32],5)
if __name__=='__main__':
    for l,q in [(STD,0),ALT]:
        t=Tree(l,q)
        print(l,q,t.ten(),t.describe(t.ten()),[t.code(x) for x in t.ten()])
