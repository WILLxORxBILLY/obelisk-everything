"""Held or free, for each strength (CHAIN step 622). Agent-written, Jan 2, 2027. Proof of the rough count: HoldAndPart.lean.
The net of step 490 in d = 1 to 5 directions, a box of n places each way with nothing beyond it. One charge in the middle, and K the rest state of light round it (steps 522 and 530): the cost between it and an opposite charge at x is -g K(x). The other charge goes by steps, and for long waves that costs half the square of the wave number (mass 1).
1. K in the middle less K half way to the edge, for larger and larger boxes. That is what it costs to take the two apart, over g. Does it stay, so that they can come free, or does it grow without end?
2. How strong must g be, at least, that the other charge is held? For larger and larger boxes. If this goes to nothing, each strength holds. If it stays, a weak one does not.
3. For d = 3 and g = 2: how far from the middle is the charge that is held, and for g = 1, if the box is large enough? By hand 3 times 2 pi / g."""
import math
import numpy as np
def net(n,d):
    k=np.pi*np.arange(1,n+1)/(n+1); S=np.sqrt(2/(n+1))*np.sin(np.outer(np.arange(1,n+1),k)); w=sum(np.meshgrid(*[2-2*np.cos(k)]*d,indexing='ij'))
    def turn(f):
        for i in range(d): f=np.moveaxis(np.tensordot(S,f,(1,i)),0,i)
        return f
    return turn,w
def box(n,d):
    turn,w=net(n,d); q=np.zeros((n,)*d); m=(n//2,)*d; q[m]=1; K=turn(turn(q)/w); return turn,w,K,m
def least(n,d): # the least g: one over the greatest number of sqrt(K) 2/w sqrt(K)
    turn,w,K,m=box(n,d); r=np.sqrt(np.maximum(K,0)); v=r.copy(); v/=np.sqrt((v**2).sum()); old=0
    for _ in range(400):
        u=r*turn(turn(r*v)*2/w); x=float((u*v).sum()); v=u/np.sqrt((u**2).sum())
        if abs(x-old)<1e-7*x: break
        old=x
    return 1/x
def far(n,g): # mean distance of the charge that is held, d = 3: the lowest state, by using (1 + c H)^-1 split in two again and again
    turn,w,K,m=box(n,3); X=np.indices(K.shape); R=np.sqrt(sum((X[i]-m[i])**2 for i in range(3))); v=np.exp(-g*R/(2*np.pi)/2); t=.5; A=np.exp(-t*w/2); B=np.exp(t*g*K/2)
    for _ in range(int(40*(2*np.pi/g)**2)): v=B*turn(A*turn(B*v)); v/=np.sqrt((v**2).sum())
    return float((v*v*R).sum())
if __name__=='__main__':
    sizes={1:(15,31,63,127,255),2:(15,31,63,127,255),3:(7,15,31,63),4:(7,11,15,23),5:(5,7,9,11)}
    for d,ns in sizes.items():
        a=[]; b=[]
        for n in ns: _,_,K,m=box(n,d); h=list(m); h[0]+=(n+1)//4; a.append(round(float(K[m]-K[tuple(h)]),3)); b.append(round(least(n,d),2 if d>3 else 3))
        print('d =',d,', boxes',ns,': 1. to take them apart, over g',a,'; 2. least g that holds',b)
    print('3. d = 3 : mean distance for g = 2, box 47',round(far(47,2),2),', by hand',round(3*2*math.pi/2,2),'; g = 3, box 39',round(far(39,3),2),', by hand',round(3*2*math.pi/3,2))
