import itertools,collections,numpy as np
T=collections.Counter(); P=list(itertools.combinations(range(4),2))
for s in itertools.product((1,-1),repeat=6):
    a=np.zeros((4,4)); 
    for (i,j),x in zip(P,s): a[i,j]=a[j,i]=x
    ev=np.linalg.eigvalsh(a); sg=tuple(sorted((int((ev>1e-9).sum()),int((ev<-1e-9).sum())))); r=[a[i,j]*a[j,k]*a[k,i] for i,j,k in itertools.combinations(range(4),3)]
    T['rings of three %s: signature %s'%('all alike' if len(set(r))==1 else 'not alike',sg)]+=1
print(dict(T))
I=np.eye(2);X=np.array([[0,1],[1,0]]);Z=np.diag([1.,-1]);Y=1j*X@Z; k=np.kron
e=[1j*m for m in (k(X,I),k(Y,I),k(Z,X),k(Z,Y),k(Z,Z))]; J=e[0]@e[1]@e[2]@e[3]@e[4]; w=e[4]; a=[e[0]@e[1],e[0]@e[2],e[0]@e[3]]
print('J^2 = -1:',np.allclose(J@J,-np.eye(4)),' a^2 = -1:',all(np.allclose(x@x,-np.eye(4)) for x in a),' (Ja)^2 = 1:',all(np.allclose(J@x@J@x,np.eye(4)) for x in a),' each two swap with a minus:',all(np.allclose(x@y,-y@x) for x,y in itertools.combinations(a,2)),' abc=+-Jw:',np.allclose(a[0]@a[1]@a[2],J@w) or np.allclose(a[0]@a[1]@a[2],-J@w))
g=np.random.default_rng(3); m=0; q=0
for _ in range(300): t,*x=g.normal(size=4); r=sum(c*c for c in x); M=sum(c*y for c,y in zip(x,a)); m=max(m,abs(abs(np.linalg.det(t*np.eye(4)+J@M))**.5-abs(t*t-r))); q=max(q,abs(abs(np.linalg.det(t*np.eye(4)+M))**.5-(t*t+r)))
print('with J: |t^2-r^2|, error below 1e-9: %s; without J: t^2+r^2, error below 1e-9: %s'%(m<1e-9,q<1e-9))
