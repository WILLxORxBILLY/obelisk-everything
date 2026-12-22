"""Read pinned Lean certificate DATA as text and verify over the integers.
Run python3 packed.py REPO, where REPO is a working tree or bare repository.
"""
import hashlib, re, subprocess, sys
if hasattr(sys, 'set_int_max_str_digits'):
    sys.set_int_max_str_digits(50000)
if not __debug__:
    raise RuntimeError('assertions required')
ref='996aee5510195f25c271736a74e0aa4a9e0d9e0d'
print('n\tcells_per_sheet\tdegree_f\tadjugate_entries\tverified_rows\tbezout_constant_digits\tsha256_lean_source')
for n,name in enumerate(('Five','Six','Seven','Eight','Nine','Ten'),5):
    src='ObeliskV6/Analysis/KrylovPBHCert'+name+'.lean'
    if len(sys.argv)==1:
        from pathlib import Path
        data=(Path(__file__).resolve().parent.parent/'branches'/src).read_bytes()
    else:data=subprocess.check_output(['git','-C',sys.argv[1],'show',ref+':'+src])
    s=data.decode()
    C=[(p,q) for p in range(n) for q in range(p+1)]
    m=len(C)
    ix={c:i for i,c in enumerate(C)}
    pol={k:[int(a) for a in t.split(',')] for k,t in re.findall(r'def (fE|fI|bS|bT) : IPoly := \[([^\]]+)\]',s)}
    R=int(re.search(r'sheetsDisjoint_of_cert \d+ .* bS bT ([-0-9]+)',s).group(1))
    assert R!=0
    b=[0]*(2*m)
    for f,g in [('fE','bS'),('fI','bT')]:
        for i,x in enumerate(pol[f]):
            for j,y in enumerate(pol[g]):
                b[i+j]+=x*y
    assert b==[R]+[0]*(2*m-1)
    rows=re.findall(r'def adj([EI])(\d+) : List IPoly := \[([^\]]+)\]',s)
    assert len(rows)==2*m
    for side in 'EI':
        f=pol['f'+side]
        assert len(f)==m and f[0] and f[-1]
        # pencil = C + zV. C is symmetric, formed using each undirected edge once.
        A=[{} for i in C];V=[]
        for a,(p,q) in enumerate(C):
            V.append((1 if p==q else 2)*(2*(p if side=='E' else q)+1))
            for c,w in [((p+1,q),4*(p+1) if side=='E' else 4*q+2),
                        ((p,q+1),4*p+2 if side=='E' else 4*(q+1))]:
                if c in ix:
                    h=ix[c]
                    A[a][h]=A[h][a]=-w
        for a in range(m):
            A[a][a]=-sum(A[a].values())
        adj=[(int(i),t) for u,i,t in rows if side==u]
        assert [i for i,_ in adj]==list(range(m))
        for i,t in adj:
            cols=re.findall(r'unpack (\d+) (\d+) (\d+)',t)
            assert len(cols)==m
            out=[[0]*(m+1) for _ in C]
            for j,(bits,length,packed) in enumerate(cols):
                bits=int(bits);length=int(length); packed=int(packed)
                assert 0<=length<=m
                mask=(1<<bits)-1
                for k in range(length):
                    v=packed&mask
                    packed >>= bits
                    x=-(v>>1) if v&1 else v>>1
                    for h,w in A[j].items():
                        out[h][k]+=w*x
                    out[j][k+1]+=V[j]*x
                assert packed==0
            assert all(o==([0]+f if h==i else [0]*(m+1)) for h,o in enumerate(out))
    print(n,m,m-1,2*m*m,2*m,len(str(abs(R))),hashlib.sha256(data).hexdigest(),sep='\t',flush=True)
