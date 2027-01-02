"""The same question on states: m anticommuting involutions on C^N. How much do they tell of a state (sum of squared means), and is there a sure point?"""
import numpy as np
r=np.random.default_rng(5); X=np.array([[0,1],[1,0]],complex); Y=np.array([[0,-1j],[1j,0]]); Z=np.diag([1,-1]).astype(complex); I=np.eye(2)
def kr(*a):
    o=np.eye(1)
    for x in a: o=np.kron(o,x)
    return o
def cl(k):
    g=[]
    for j in range(k): g+=[kr(*([Z]*j+[P]+[I]*(k-j-1))) for P in (X,Y)]
    return g+[kr(*([Z]*k))]
for k in range(1,6):
    G=np.array(cl(k)); N=2**k; m=len(G); assert all(np.allclose(G[i]@G[j]+G[j]@G[i],2*(i==j)*np.eye(N)) for i in range(m) for j in range(m))
    p=r.normal(size=(20000,N))+1j*r.normal(size=(20000,N)); p/=np.linalg.norm(p,axis=1)[:,None]; v=np.einsum('na,iab,nb->ni',p.conj(),G,p).real; q=(v**2).sum(1)
    print('k %d  states %d  other words %d : told of a random state least %.4f  mean %.4f  most %.4f   m/(N+1) = %.4f'%(k,N,m,q.min(),q.mean(),q.max(),m/(N+1)))
