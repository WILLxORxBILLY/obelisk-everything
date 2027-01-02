"""Observer 48. One grade term, interpreted either concretely or by the native emitter."""
from law import *

class Algebra:
    def add(self,x,y):return x^y
    def turn(self,x,y):return T(x,y)
    def delta(self,x,y):return self.add(y,self.turn(x,y))
    def total(self,L):return reduce(self.add,L)
    def relay(self,d,y,z):
        a=self.turn(self.add(y,z),d)
        r=self.add(a,d)
        return self.add(a,self.turn(self.add(z,r),d))
    def carry(self,x,y,z):
        return self.relay(self.delta(x,y),y,z)
    def onlyzero(self,h,z,live):
        # Discard z as soon as any pairing with h hits. The list is not ordered by roles.
        for w in live:z=self.add(z,self.carry(h,w,z))
        return z
    def recover(self,g):
        def L(v):return self.total(self.delta(w,v)for w in g)
        s=self.total(g)
        d=self.add(s,L(s))
        even=[self.add(w,self.delta(w,s))for w in g]
        marked=[]
        for v in g:
            test=self.total([v,L(L(v)),d])
            r=v
            for w in even:r=self.add(r,self.delta(r,w))
            v_if_seen=self.add(v,r)
            marked.append(self.onlyzero(test,v_if_seen,g))
        a=self.total(marked)
        recipient=self.add(L(a),d)
        # On the zero impulse, both calculated endpoints are zero.
        old=self.add(a,recipient)
        rebuilt=tuple(self.add(v,self.onlyzero(self.add(v,recipient),a,g))for v in g)
        return a,recipient,old,rebuilt

def audit():
    # All alternating independent binary comparison tables on 3 inputs.
    for p,q,r in product(range(2),repeat=3):
        class Local(Algebra):
            def turn(self,x,y):
                V=[2*p+4*q,p+4*r,q+2*r]
                return (x if (choose(x,V)&y).bit_count()%2 else 0)^y
        a=Local()
        assert a.carry(1,2,4)==4*p and a.relay(0,2,4)==0
    # All permutations of representatives are covered by equivariance.
    for n,g in BANKS.items():
        assert frame(gram(g))
        A=Algebra()
        assert A.recover(g)==(0,0,0,g)
        hits=0
        for i,j in permutations(range(8),2):
            h=step(g,i,j)
            u=A.recover(h)
            active=int(h!=g);hits+=active
            assert u==(active*g[i],active*h[j],active*g[j],g)
            z=u[0]^u[1]
            for k in range(8):
                assert A.relay(u[0],z,h[k])==active*h[k]
            p=tuple((3*k+i+j)%8 for k in range(8))
            assert A.recover(tuple(h[k]for k in p))==(*u[:3],tuple(g[k]for k in p))
        print(n,'56 offers,',hits,'effective. Grade relay, exit-only decoding, permutation and inverse pass.')
if __name__=='__main__':audit()
