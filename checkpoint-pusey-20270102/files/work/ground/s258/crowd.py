import numpy as np, itertools, time
from link import W,sg,T
h=3**.5/2; C=np.array([(1,0),(.5,h),(-.5,h),(-1,0),(-.5,-h),(.5,-h)]); B=np.array([(1,0),(-.5,h)])      # place (x,y) is at x B0 + y B1
assert all(np.allclose(np.array(W[i])@B,C[i]) for i in range(6))
bits=((np.arange(4096)[:,None]>>np.arange(12))&1)
def J(j,d=.5):
    s=np.array([sg(i,j) for i in range(6)]*2); on=bits@s==0; new=bits.copy(); P=[T[j][i] for i in range(6)]; P=P+[6+z for z in P]; new[:,P]=bits; ch=np.where(on[:,None],new-bits,0); n=bits.sum(1); p=d**n*(1-d)**(12-n)
    return (ch*p[:,None]).T@((bits-d)/(d*(1-d)))
def beat(k,Js,order=(0,1,2),place=None):
    """one beat in the mean, each seat by itself, cell of 2 x 2 places; k as a wave in the plane"""
    ix=lambda x,y,i:(x%2)*12+(y%2)*6+i; U=np.eye(24,dtype=complex)
    if place is not None: U=np.kron(np.eye(4),np.eye(6)+place)@U
    for j in order:
        w=np.exp(1j*(C[j]@k))
        for par in (0,1):
            M=np.eye(24,dtype=complex); c=1 if j==2 else 0
            for x in (0,1):
                for y in (0,1):
                    if ((x,y)[c]-par)%2: continue
                    p=[ix(x,y,i) for i in range(6)]; q=[ix(x+W[j][0],y+W[j][1],i) for i in range(6)]
                    M[np.ix_(p,p)]+=Js[j][:6,:6]; M[np.ix_(p,q)]+=Js[j][:6,6:]*w; M[np.ix_(q,p)]+=Js[j][6:,:6]/w; M[np.ix_(q,q)]+=Js[j][6:,6:]
            U=M@U
    G=np.zeros((24,24),complex)
    for x in (0,1):
        for y in (0,1):
            for i in range(6): G[ix(x,y,i),ix(x-W[i][0],y-W[i][1],i)]=np.exp(-1j*(C[i]@k))
    return G@U
if __name__=='__main__':
    for d in (.5,.25):
        Js=[J(j,d) for j in range(3)]; ev=np.linalg.eigvals(beat(np.zeros(2),Js)); print('filling',d,'amounts that last at k=0 in a cell of 4 places (of 24):',int((abs(abs(ev)-1)<1e-9).sum()),'and with factor 1:',int((abs(ev-1)<1e-9).sum()))
        for order in ((0,1,2),(2,1,0)):
            for deg in (0,15,30,45,60,90,120):
                k=.02*np.array([np.cos(np.radians(deg)),np.sin(np.radians(deg))]); z=1j*np.log(np.linalg.eigvals(beat(k,Js,order))); z=z[np.argsort(abs(z))][:4]
                print('  order',order,'direction %3d:'%deg,' | '.join('speed %+.4f lowered %.4f'%(a.real/.02,-a.imag/.02**2) for a in sorted(z,key=lambda a:a.real)))
