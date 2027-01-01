"""From a bare positive comparison matrix to shared products and an alternating extension."""
from reuse import *
from collections import Counter
import time
def add(D,z):
    while z:
        k=z.bit_length()-1
        if k not in D:D[k]=z;return True
        z^=D[k]
    return False
def rank(cols):
    D={}
    for x in cols:add(D,x)
    return len(D)
def contract(G):
    J=list(dict.fromkeys(z for z in G if z))
    indices=[G.index(z) for z in J]
    return [sum(((row>>j)&1)<<k for k,j in enumerate(indices)) for row in J]
def solve(G,save=False):
    M=contract(G);m=len(M)
    assert len(set(M))==m and 0 not in M
    basis=[];D={};idx=[]
    for j,v in enumerate(M):
        if add(D,v):idx.append(j);basis.append(v)
    r=len(D);assert r%2==0
    layers=[r];products=[];tests=0;lower=0
    while len(basis)<m:
        upper=len(basis)
        for j in range(lower,upper):
            for i in range(j):
                v=basis[i]&basis[j];tests+=1
                if add(D,v):basis.append(v);products.append([i,j])
        assert len(basis)>upper
        lower=upper;layers.append(len(basis))
    # Use the actual independent product columns as the dual partners.
    new=basis[r:]
    ext=[v|sum((q>>i&1)<<(m+k) for k,q in enumerate(new)) for i,v in enumerate(M)]+new
    assert len(new)==m-r and rank(ext)==2*m-r
    assert all(not (x>>i&1) for i,x in enumerate(ext))
    assert all((x>>j&1)==(y>>i&1) for i,x in enumerate(ext) for j,y in enumerate(ext))
    if save:
        # Independent replay of each product and its value at every input.
        for k,(i,j) in enumerate(products):
            assert max(i,j)<r+k
            for x in range(m):
                assert (basis[i]>>x&1)*(basis[j]>>x&1)==(ext[m+k]>>x&1)
        return dict(m=m,r=r,original=M,chosen=idx,counts=layers,products=products,extension=ext,tests=tests)
    return m,r,len(layers)-1,tests
def graph(n,mask):
    G=[0]*n
    for k,(i,j) in enumerate(itertools.combinations(range(n),2)):
        if mask>>k&1:
            G[i]|=1<<j;G[j]|=1<<i
    return G
def full(r):
    def swap(x):return ((x&0x55)<<1)^((x&0xaa)>>1)
    return [sum(((swap(x)&y).bit_count()%2)<<(y-1) for y in range(1,1<<r)) for x in range(1,1<<r)]
def native_plane():
    src=H+'''read a = [0,1,1]
read b = [1,0,1]
read c = other(a,b)
read product = change(a,b)
read unit = other(c,product)
read zero = other(c,c)
prove force(zero,0,unit,1)
prove force(zero,0,product,"free")
prove covers([a,b],product)
law = derive([a,b],product)
prove derive([a,b],product)
'''
    native('Triangle',src)
    # External parity tests over the eight subsets of the three probes.
    q=solve(full(2),True)
    cols=[[((x&v).bit_count()%2) for x in range(8)] for v in q['original']+[4]]
    src=H+''.join(f'read {s} = {v}\n' for s,v in zip('abct',cols))
    src+='''read joint = other(other(a,b),c)
read zero = other(t,t)
prove force(zero,0,joint,0)
refute covers([a,b,c],t)
prove covers([a,b,c,t],t)
'''
    native('Cancel',src)
    c=Core()
    re=[sum((v[i]<<k) for k,v in enumerate(cols[:3])) for i in range(8)]
    p=c('odd',records=re,targets=cols[3],probes=[cols[3]])['repair']
    assert p['minimum']==1
    c.close()
def main():
    t=time.perf_counter()
    native_plane();total=0;attempts=0;dist=Counter()
    for n in range(2,7):
        for mask in range(1,1<<(n*(n-1)//2)):
            m,r,d,k=solve(graph(n,mask))
            dist[n,m,r,d]+=1;total+=1;attempts+=k
    dump('exhaust.json',dict(total=total,attempts=attempts,counts=[list(k)+[v] for k,v in sorted(dist.items())]))
    print(total,attempts,time.perf_counter()-t)
    for r in [2,4,6,8]:
        z=solve(full(r),True)
        assert z['m']==(1<<r)-1 and z['r']==r
        assert len(z['counts'])-1==(r-1).bit_length()
        dump('Rank'+str(r)+'.json',z)
        print(r,z['counts'],len(z['products']),len(z['extension']),z['tests'])
    print(time.perf_counter()-t)
if __name__=='__main__':main()
