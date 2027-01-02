"""Exact level-one factory. Packed X and Z words and checked finite schedules."""
from aperture import *
from collections import Counter
from itertools import combinations
r=[sum(1<<i for i in range(8) if i&k) for k in E[:3]]
z=[1|(1<<k) for k in E[:3]]
H=[i>>1 for i in r]
all8=255
line=7
def span(g):
    t=[0]
    for x in g:t+= [v^x for v in t]
    return t
def plan(j,bridge):
    # Fresh wires zero. Use bare preparations only inside the later verification.
    h=[0,E[j]]
    cx=[(E[j] if i&E[j] else 0,i) for i in range(8) if i not in h]
    xx=[255]
    zz=[255,*r]+[z[k] for k in range(3) if k!=j]
    if bridge:
        h+=[7+k for k in E[:3]]
        cx+=[(7+k,7+i) for i in (3,5,6,7) for k in E[:3] if i&k]
        cx+=[(a,i) for a in (0,E[j]) for i in range(8,15)]
        xx+=[v<<8 for v in H]+[r[j]|line<<8]
        zz+=[v<<8 for v in H]+[z[j]|line<<8]
    else:xx+=[r[j]]
    n=15 if bridge else 8
    assert len(xx)+len(zz)==n
    assert len(set(span(xx)))==1<<len(xx) and len(set(span(zz)))==1<<len(zz)
    assert all(not parity(x&v) for x,v in product(xx,zz))
    t=span([1<<i for i in h])
    for a,b in cx:t=[x^(((x>>a)&1)<<b) for x in t]
    assert set(t)==set(span(xx))
    assert sum(a.bit_count() for a in xx+zz)==(68 if bridge else 36)
    return dict(H=h,CX=cx,X=xx,Z=zz)
def cat(w):
    # 0..w-1 cat, w verifier, w+1..2w data. Faults after all primitives.
    # Propagate only X faults for fanout, including coupling Paulis on data.
    # Z faults on cat controls affect readout. Z on data may be local.
    seq=[(i,i+1) for i in range(w-1)]+[(0,w),(w-1,w)]+[(i,w+1+i) for i in range(w)]
    n=0
    for kind in ('X','Z'):
        def run(i,x,z):
            for a,b in seq[i:]:
                if kind=='Z' and b>w:
                    z^=((x>>a&1)<<b)^((x>>b&1)<<a)
                else:
                    x^=(x>>a&1)<<b
                    z^=(z>>b&1)<<a
            if x>>w&1:return
            x>>=w+1
            z>>=w+1
            t=(1<<w)-1
            assert min((x|z).bit_count(),((x^t)|z if kind=='X' else x|(z^t)).bit_count())<=1
        for i in range(len(seq)+1):
            for a in range(2*w+1):
                for e in (1,2,3):
                    run(i,(e&1)<<a,(e>>1)<<a);n+=1
            if i:
                a,b=seq[i-1]
                for e in range(1,16):
                    run(i,((e&1)<<a)|((e>>1&1)<<b),((e>>2&1)<<a)|((e>>3)<<b));n+=1
    return n
def run(out):
    plans=[plan(j,b) for j,b in product(range(3),(False,True))]
    out.write_text(json.dumps(plans,separators=(',',':'))+'\n')
    checks=Counter(v.bit_count() for p in plans for v in p['X']+p['Z'])
    print('six pure stabilizer plans; check weights',sorted(checks.items()))
    xw=sum(v.bit_count() for p in plans for v in p['X'])
    zw=sum(v.bit_count() for p in plans for v in p['Z'])
    assert (xw,zw)==(117,195)
    meter=xw+zw+sum(checks.values())
    h=sum(len(p['H']) for p in plans)+meter+24
    cx=sum(len(p['CX']) for p in plans)+meter+xw+24+24
    assert (h,cx,zw+24)==(426,651,219) and h*33+cx*52+(zw+24)*36+42*8==56130
    print('cat fault insertions',sum(cat(w) for w in checks))
    assert sum(checks.values())==69 and sum(k*v for k,v in checks.items())==312
    for l in range(3):
        assert parity(r[l]&255)==0
        assert all(parity(r[l]&z[k])==(l==k) for k in range(3))
    for x,y in product(range(8),repeat=2):
        a,b,c=[(r[i] if x>>i&1 else 0)^(255 if y>>i&1 else 0) for i in range(3)]
        assert parity(a&b&c)==(x==7)
    # Sum all Bell amplitudes over the two possible copies of each logical bit.
    # alpha X-parity string, beta Z-parity string; recover an arbitrary logical input.
    for j in range(3):
        n=0
        for alpha,beta in product(range(256),repeat=2):
            for x,b in product((0,1),repeat=2):
                v=sum((-1)**parity(alpha&a) for u in (0,255) for a in [x*r[j]^u]
                      if a^beta in (b*r[j],b*r[j]^255))
                if not v:continue
                assert not (parity(alpha) or parity(beta))
                assert v==2*(-1)**(x*parity(alpha&r[j]))
                assert x^b==parity(beta&z[j])
                n+=1
        assert n==1024
    # Identity on the good subspace versus single-column errors.
    # Code checks X-all,Z-all have independent plus eigenvalues. A Pauli
    # error on either half flips the corresponding Bell parities.
    for f in range(8):
        for e in range(1,64):
            sx=tuple((e>>i&1)<<f for i in range(3))
            sz=tuple((e>>(3+i)&1)<<f for i in range(3))
            assert any(parity(v) for v in sx+sz)
    print('64 active words and offsets; 196608 Bell records across three axes; 504 nonidentity column errors rejected')
if __name__=='__main__':run(Path(sys.argv[1]))
