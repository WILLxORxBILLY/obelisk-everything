from base import *
orders=[o for o in itertools.permutations(range(3))]
def EU(q):
    M=np.zeros((24,24),complex); n=0
    A={(a,p):act(q,a,p) for a in range(3) for p in (0,1)}
    for o in orders:
        for ps in itertools.product((0,1),repeat=3):
            m=np.eye(24,dtype=complex)
            for a,p in zip(o,ps): m=A[a,1-p]@A[a,p]@m
            M+=m; n+=1
    return step(q)@(M/n)
print("order of rows and of even/odd drawn anew each beat (mean):")
for k in (.02,.2,.4,.8):
    r=[]
    for d in (0,15,30,45,60,90,120):
        q=k*np.array([cos(d*pi/180),sin(d*pi/180)]); s=slow(EU(q),q); r.append(([x for x in s if x[0]>.3][0],sorted([x for x in s if x[0]<=.3],key=lambda x:x[1])[0]))
    print(f"  k={k}: speed {min(a[0] for a,_ in r):.5f}..{max(a[0] for a,_ in r):.5f}; sound {min(a[1] for a,_ in r):.4f}..{max(a[1] for a,_ in r):.4f}; stream {min(b[1] for _,b in r):.4f}..{max(b[1] for _,b in r):.4f}")
# the fourth sum that never dies
q=np.zeros(2); M=np.eye(24,dtype=complex)
P=lambda o:[(a,p) for a in o for p in (0,1)]
for p in [P((0,1,2)),P((1,2,0)),P((2,0,1))]: M=U(q,p)@M
w,v=np.linalg.eig(M.T); k=[i for i in range(24) if abs(w[i])>1-1e-9]; print("lasting, size and turn over three beats:",[complex(round(w[i].real,6),round(w[i].imag,6)) for i in k])
V=v[:,k]; known=np.array([np.ones(24)]+[np.tile(C[:,j],4) for j in (0,1)]).T
Q=np.linalg.qr(known)[0]; R=V-Q@(Q.conj().T@V); u,s,_=np.linalg.svd(R); x=u[:,0]; x=x/x[np.argmax(abs(x))]; print("the fourth, by place (0,0),(1,0),(0,1),(1,1) and way 0..5:"); print(np.round(x.real,3).reshape(4,6))
