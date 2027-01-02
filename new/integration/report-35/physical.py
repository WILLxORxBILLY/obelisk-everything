"""Positive control from the actual 64-message real-product sender."""
from diagrams import *
from bridge import write
from audit import verify_local

def half():
    # Two retained values and eight sent, order a=coordinate+8*sheet.
    V=np.zeros((16,2,8),complex)
    for a in range(16):
        u=a%8;t=a//8
        V[a,0,u]=1j**t
        V[a,1,u^1]=(-1)**u*(-1j)**t
    S=V.reshape(16,16)
    assert np.array_equal(S@S.conj().T,2*np.eye(16))
    for i,j in combinations(range(16),2):
        F=V[i]+V[j]
        assert np.array_equal(F@F.conj().T,2*np.eye(2))
    # Each of the 32 nonzero entries has phase a fourth root of unity.
    # Q contraction has been straightened. The bra old index is then determined
    # up to the sheet, which is summed independently.
    t=np.arange(32**3*8,dtype=int)
    a=np.array([(t>>(5*i))&15 for i in range(3)])
    e=np.array([(t>>(5*i+4))&1 for i in range(3)])
    q=(a%8)^e
    b=np.array([((t>>(15+i))&1)*8 for i in range(3)])
    h={}
    for pi in S3:
        f=e[list(np.argsort(pi))]
        c=b+(q^f)
        six=np.vstack([a,c])
        prod=np.ones(len(t),dtype=complex)
        for i in range(3):
            prod*=V[a[i],e[i],q[i]]*V[c[i],f[i],q[i]].conj()
        for p in O:
            ok=np.logical_and.reduce([six[i]==six[j]for i,j in p])
            val=prod[ok].sum()
            assert val.imag==0 and int(val.real)==val.real
            h[p,perm(pi)]=int(val.real)
    return h
S3=S
h=half()
z=np.array([h[a,e]*h[b,e] for a,b,e in keys],dtype=object)
assert z[unit]==32**6
assert not (equations(4).astype(object)@z).any()
for a,b,e in product(O,O,U):
    assert h[a,e]*h[b,e]==z[idx[a,b,e,I]]
for d in [4,64]:
    for bar in (False,True):verify_local(d,False,bar)
ranks={k:psd(t)for k,t in blocks(64,4,z)}
assert min(ranks.values())>=0
assert z[idx[I,I,I,U[1]]]*64==z[unit]
print('Physical Q=64 r=4: all 288 blocks pass. Third-moment normalization',z[unit])
write('physical',dict(z=z.tolist(),ranks=ranks))
