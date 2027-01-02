import numpy as np, itertools
def waves(C,act,d,ks=(.05,),angs=(0,15,30,45)):
    """small waves on an even crowd: each seat taken by chance d; mean change by the act, and its slope; then each kind goes one step on"""
    n=len(C); J=np.zeros((n,n))
    for s in itertools.product((0,1),repeat=n):
        t=act(s)
        if t==s: continue
        for j in range(n):
            w=np.prod([(d if s[i] else 1-d) if i!=j else (1 if s[i] else -1) for i in range(n)])
            for i in range(n): J[i,j]+=w*(t[i]-s[i])
    out=[]
    for a in angs:
        for k in ks:
            q=k*np.array([np.cos(np.radians(a)),np.sin(np.radians(a))]); M=np.exp(-1j*(C@q))[:,None]*(np.eye(n)+J); ev=np.linalg.eigvals(M); w=1j*np.log(ev); go=[x for x in w if abs(x.real)/k>.3 and abs(x.imag)<.05]
            x=min(go,key=lambda x:abs(x.imag)) if go else None; g=[z for z in go if abs(abs(z.real)/k-.68)<.1]; z=min(g,key=lambda z:abs(z.imag)); out.append('%d deg: %.4f, %.3f'%(a,abs(z.real)/k,-z.imag/k**2))
    return out
h=3**.5/2; six=np.array([(1,0),(.5,h),(-.5,h),(-1,0),(-.5,-h),(.5,-h),(0,0)])
def fuse(s):
    on=[i for i in range(7) if s[i]]
    if len(on)==2:
        a,b=on
        if b==6: r=((a-1)%6,(a+1)%6)
        elif (b-a) in (2,4): r=((a+1)%6 if b-a==2 else (b+1)%6,6)
        else: return s
        return tuple(int(i in r) for i in range(7))
    return s
four=np.array([(1,0),(0,1),(-1,0),(0,-1)],float)
turn=lambda s: {(1,0,1,0):(0,1,0,1),(0,1,0,1):(1,0,1,0)}.get(tuple(s),tuple(s))
print('six:',waves(six,fuse,.25)); print('four:',waves(four,turn,.5))
print('four, filling 1/4:',waves(four,turn,.25))
print('four, two in ten:',waves(four,turn,.2))
