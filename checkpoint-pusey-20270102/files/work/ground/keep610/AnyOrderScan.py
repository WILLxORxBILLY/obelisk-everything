"""All at once gives nothing (CHAIN step 610). Agent-written, Jan 2, 2027. Proof: AnyOrder.lean.
Steps and marks as in step 602.
1. Do a set of steps in every order, and let each order count the same, with the sign that it has against the first order. What is left? For all steps at one place with 2 to 6 links, for a row of steps, and for the steps round a ring of 4, 6 and 10.
2. The full table of a place with three links and one link farther on: 5 points and 4 links. Let it run by H, the sum of all steps and marks, for a time t. How large is the part along the act that does all three steps at once, along that act with the mark of the far link, and, beside them, along a single step?
3. The same for a square, 4 points and 4 links: how large is the part along the lump that goes round it?"""
import itertools, math
import numpy as np
def orders(n,other): # sum over all orders of the sign: one minus for each two that are other and stand the other way round
    f=[0]*(1<<n); f[0]=1; near=[sum(1<<j for j in range(n) if other(i,j)) for i in range(n)]
    for m in range(1,1<<n):
        for i in range(n):
            if m>>i&1: f[m]+=f[m^(1<<i)]*(-1)**bin((m^(1<<i))&near[i]&~((1<<(i+1))-1)).count('1') # i is done last: a minus for each later one that it is other to and that is done already
    return f[-1]
I,X,Y,Z=np.eye(2),np.array([[0,1],[1,0]]),np.array([[0,-1j],[1j,0]]),np.diag([1,-1])
def kron(*a):
    r=np.eye(1)
    for x in a: r=np.kron(r,x)
    return r
def world(n,links):
    h=(n+1)//2; m=len(links); c=[kron(*([Z]*(i//2)+[X if i%2==0 else Y]+[I]*(h-i//2-1)+[I]*m)) for i in range(n)]; on=lambda e,A: kron(*([I]*(h+e)+[A]+[I]*(m-e-1)))
    return [1j*c[i]@c[j]@on(e,X) for e,(i,j) in enumerate(links)],[on(e,Z) for e in range(m)]
def parts(H,words,ts):
    w,V=np.linalg.eigh(H); out=[]
    for t in ts: U=(V*np.exp(-1j*t*w))@V.conj().T; out.append([round(float(abs(np.trace(W.conj().T@U))/len(H)),4) for W in words])
    return out
if __name__=='__main__':
    print('1. all steps at one place, 2 to 6 links',[orders(d,lambda i,j:i!=j) for d in range(2,7)],'; a row of 2 to 6 steps',[orders(d,lambda i,j:abs(i-j)==1) for d in range(2,7)],'; round a ring of 4, 6 and 10',[orders(d,lambda i,j:(i-j)%d in (1,d-1)) for d in (4,6,10)],'; out of',[math.factorial(d) for d in (4,6,10)])
    s,m=world(5,[(0,1),(0,2),(0,3),(1,4)]); H=sum(s)+sum(m); W=s[0]@s[1]@s[2]; ts=(.3,1,3,10); print('2. (t, all three at once, with the mark of the far link, one step)',[(t,*p) for t,p in zip(ts,parts(H,[W,W@m[3],s[0]],ts))])
    s,m=world(4,[(0,1),(1,2),(2,3),(3,0)]); H=sum(s)+sum(m); R=s[0]@s[1]@s[2]@s[3]; print('3. (t, the lump round the square, one step)',[(t,*p) for t,p in zip(ts,parts(H,[R,s[0]],ts))])
