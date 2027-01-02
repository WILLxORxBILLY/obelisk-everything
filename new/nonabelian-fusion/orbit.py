"""Pure pair loops only. Gauge F = [[A,1],[-A,-A]] over the fifth cyclotomic ring."""

from collections import deque, Counter
import numpy as np

def pure(d,p,z):
    # '1' in a mask denotes a vacuum. Use one vertex from each pair.
    A=(1+z+pow(z,-1,p))%p
    assert pow(z,5,p)==1 and z!=1 and (A*A-A-1)%p==0
    F=np.array([[A,1],[-A,-A]],dtype=np.int64)
    assert np.array_equal(F@F%p,np.eye(2))
    B=F@np.diag([1,z])@F%p
    allowed=[x for x in range(2**d) if not x&(x<<1)]
    a={x:i for i,x in enumerate(allowed)}
    gen=[np.diag([z if x&1 else 1 for x in allowed])]
    for i in range(d):
        bit=1<<i
        g=np.eye(len(a),dtype=np.int64)
        for x in allowed:
            if x&bit: continue
            if x+bit in a:
                ix=[a[x],a[x+bit]]
                g[np.ix_(ix,ix)]=B
            elif x&(bit>>1) and x&(bit<<1):
                g[a[x],a[x]]=z
        gen.append(g)
    for g in gen:
        assert np.array_equal(np.linalg.matrix_power(g,5)%p,np.eye(len(a)))
    return gen,a

def profile(d,p,z,drop=False):
    gen,a=pure(d,p,z)
    if drop: gen=gen[:-1]
    # Keep actual orbit vectors, never project a row operation back to a vector.
    u=np.zeros(len(a),dtype=np.int64);u[0]=1
    todo=deque([(0,u)])
    left,right=np.triu_indices(len(u))
    rows={}
    levels=Counter()
    while todo and len(rows)<len(left):
        level,v=todo.popleft()
        r=v[left]*v[right]%p
        while r.any():
            j=int(np.argmax(r!=0))
            if j not in rows:
                rows[j]=(r*pow(int(r[j]),-1,p))%p
                levels[level]+=1
                todo.extend((level+1,g@v%p) for g in gen)
                break
            r=(r-r[j]*rows[j])%p
    n=len(a) if not drop else sum(not x&(1<<(d-1)) for x in a)
    assert len(rows)==n*(n+1)//2
    return list(levels.values())

def contrast(p,z):
    gen,a=pure(6,p,z)
    def defect(i,j,k):
        w=np.zeros(21,dtype=np.int64)
        w[a[0]],w[a[1]],w[a[2]],w[a[4]],w[a[5]]=1,i,j,k,i*k
        v=gen[2]@w%p
        return int(v[a[0]]*v[a[5]]-v[a[1]]*v[a[4]])%p
    C=(defect(1,1,1)-defect(1,0,1))%p
    assert C
    for i in range(7):
        for j in range(7):
            for k in range(7):
                assert (defect(i,j,k)-defect(i,0,k)-C*i*j*k)%p==0
    return C

if __name__=='__main__':
    for p,z in [(31,2),(71,25),(101,36)]:
        print('Symmetric square orbit',p,'by positive loop length',profile(6,p,z),
              'omit last',sum(profile(6,p,z,True)),'defect coefficient',contrast(p,z))
