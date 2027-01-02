"""Signed optimal synthesis. All setup conventions are inherited from Papers 22."""
import sys,pathlib,heapq
sys.path.insert(0,str(pathlib.Path(__file__).resolve().parent))
from setup22 import *
def depth(f,x):
    z=combine(x&255,f)
    return {(2,0):0,(6,2):1,(6,0):2}[z.bit_count(),(z&384).bit_count()]
def optimal():
    (A,f),(B,r)=map(signed,[E,U])
    def go(x,y,a):return f(A[a],x),r(B[a],y)
    def back(x,y,a):return f(A[a],x,True),r(B[a],y,True)
    d={};q=[(0,0,(),(5,5))]
    while q:
        n,l,w,z=heapq.heappop(q)
        if z in d:continue
        assert (z[0]&255) in X and (z[1]&255) in Y and max(z)<512
        assert max(depth(F,z[0]),depth(G,z[1]))==n,z
        d[z]=w
        for a in S:
            y=go(*z,a)
            if y not in d:heapq.heappush(q,(n+(a==197),l+1,w+(a,),y))
    assert len(d)==15876
    for z,w in d.items():
        v=(5,5)
        for a in w:v=go(*v,a)
        assert v==z
        for a in reversed(w):v=back(*v,a)
        assert v==(5,5)
    return d
def main():
    for g,f in [(E,F),(U,G)]:
        R,p=signed(g)
        assert p(5,p(64,128))==197==R[197]
        assert p(64,p(5,128))!=197
        assert combine(128,f)==399 and combine(197,f)==427
        assert not any(p(a,128)&255==197 for a in S[:-1])
        assert p(1,p(4,1))&255 != 5
        for z in range(512):
            v=z
            for a,inv in [(5,True),(64,True),(128,False),(64,False),(5,False)]:
                v=p(a,v,inv)
            assert v==p(197,z)
            assert v==p(128,p(69,p(128,z)),True)==p(69,p(128,p(69,z,True)))
            assert p(128,p(69,p(128,z,True)))==p(197,z,True)
        print('root',g[0],'all 512 signed inputs, lifts',[(a,combine(a,f),R[a])for a in S])
    d=optimal()
    for n in range(3):
        c=Counter(len(w)for w in d.values()if w.count(197)==n)
        print(n,'exceptional',sum(c.values()),sorted(c.items()))
    print('max',max((len(w),w,k)for k,w in d.items()))
if __name__=='__main__':main()
