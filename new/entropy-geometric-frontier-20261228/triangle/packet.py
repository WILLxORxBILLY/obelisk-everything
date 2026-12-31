"""Exact joint optimum, residues, returned comparisons and common actors."""
import sys,os,json,runpy
from fractions import Fraction as Q
from collections import Counter
from pathlib import Path
if not __debug__:raise RuntimeError('assertions required')
here=Path(__file__).resolve().parent
os.chdir(here)
engine=runpy.run_path(str(here/'pulse/pulse.py'))
os.chdir(here)
base=json.loads(Path('../action/dynamics.json').read_text())
family=json.loads(Path('pulse/family.json').read_text())
bits=engine['bits']
def save(file,D):
    path=Path(file+'.json')
    s=json.dumps(D,sort_keys=True,separators=(',',':'))+'\n'
    if '--build' in sys.argv:path.write_text(s)
    assert path.read_text()==s
def rank(v):return engine['rank'](v)
def bit(v):return v.bit_count()&1
def masks(A):
    I=[A.index(q)for q in range(512)]
    def ok(v):
        P=[I[q^v] for q in A]
        return all(P[i^256]==(j^256) and (j^P[i%8])&7==0 and not (i^j^P[0])&1
                   for i,j in enumerate(P))
    return [v for v in range(1,512,2)if ok(v)]
def build():
    A=[]
    for i,b in enumerate(bits):
        a=(i>>1)&1;t=(i>>3)&1
        if t:e=b^(i>>5&1);u=i>>6&3
        else:
            e=i>>8
            u=sum(bits[k]==b for k in range(i%32,i%256,32))
            assert u<4
        row=[b,a,e,(u&1)^(a*e),t,(i&1)^(a*t),i>>2&1,i>>4&1,u>>1]
        A.append(sum(x<<j for j,x in enumerate(row)))
    B=A[:];B[0],B[256]=B[256],B[0]
    assert sorted(A)==list(range(512)) and A[0]^B[0]==4
    assert all((A[i]^A[i^256])==4^((i&2)<<2)^(i>>3&1) for i in range(512))
    assert B[A.index(A[0]^1)]==A[0]^1 and B[A.index(A[0]^1)]^B[0]==5
    X,Y=[engine['implementation'](v,'three')for v in (A,B)]
    assert X['payload']==Y['payload'] and X['gates']==Y['gates']
    X['pulses']=engine['compile_pulses'](X['payload'])
    X['second']=Y['advance']
    save('joint',X)
    return A,B
joint,swap=build()
charts={'literal':base['lit'],**{k:v['phase']for k,v in family.items()},'joint':joint,'swap':swap}
def period(A):
    p=len(A)
    while p>1 and A[:p//2]==A[p//2:p]:p//=2
    return p
def inspect(A):
    assert sorted(A)==list(range(512)) and [q&1 for q in A]==bits
    M=masks(A)
    H=[None]+[period([bit(u&q)for q in A])for u in range(1,512)]
    inv=[A.index(q) for q in range(512)]
    P=[p for p in (1,2,4,8,16,32,64,128,256,512)
       if all((inv[q^v]^inv[A[i%p]^v])%p==0 for v in M for i,q in enumerate(A))]
    edges=[(a^b if a^b in M else 0) for a,b in zip(A,A[1:]+A[:1])]
    print(name,'pulses',len(M),'periods',sorted(Counter(H[1:]).items()),'stable',P,'edges',sum(map(bool,edges)))
    assert len(M)==(1 if name=='literal' else 64)
    if name in ['joint','swap']:
        assert [a for a in range(1,512)if H[a]<=32]==[a for a in range(1,512)if a&269==0]
        assert max(p for p in P if p<=32)==32 and M==family['old']['masks']
    return dict(phase=A,mask=M,period=H,stable=P,edge=edges)
out={}
for name,A in charts.items():out[name]=inspect(A)
assert all(x==512 for x in out['literal']['period'][1:])
def v9(i):return 1<<(i%8)|((i&8)<<5)
def vec(i):return (1<<(i%256))|((v9(i)<<256)if i>=256 else 0)
def costs(S):
    size=len(S);half={i%256 for i in S}
    twice=[u for u in half if u in S and u+256 in S]
    k=len(half)+rank(v9(i)for i in twice)-1
    assert k+1==rank(vec(i) for i in S)
    c=Counter(i%16 for i in twice)
    z=3*size**2-2*size+12*sum(j*(j-1)for j in c.values())
    if size>=64:
        h=Counter(vec(i)^vec(j)for i in S for j in S)
        assert z==sum(w*w for w in h.values())
    w=Q(1,size)-Q(z,size**4)
    assert (w==0)==(size==1<<k)
    return dict(k=k,q=533-k,w=str(w),s=sum(1-2*bits[i]for i in S))
def basis(p):
    width=512//p
    code=[None]*512
    for j in range(p):
        G=[[],[],[]]
        for i in range(j,256,p):
            G[2 if i&8 else bits[i]].append(i)
        assert len(G[0])==len(G[1]) and len(G[2])%2==0
        for z,(u,v) in enumerate(list(zip(*G[:2]))+list(zip(G[2][::2],G[2][1::2]))):
            for h,i in enumerate([u,v]):
                for l in (i,i+256):
                    a=(bits[l]^h) if i&8 else l>>8
                    code[l]=bits[l]+2*a+4*z
        assert sorted(code[j::p])==list(range(width))
    assert rank(engine['jets']+engine['trans'](code,9))==265
    return code
levels=[]
for row in base['powers']:
    p=row['p'];cells=[costs(list(range(i,512,p)))for i in range(p)]
    assert [a['s']for a in cells]==row['delta']
    for j in range(1,10):
        good=all(len(set(x))==2**j and len(set(Counter(x).values()))==1
                 for i in range(p) for x in [[q%(1<<j)for q in base['lit'][i::p]]])
        assert good==(p<=base['windows'][j-1]['p'])
    info=dict(**row,cells=cells)
    if p<=32:info['basis']=basis(p)
    print('mod',p,'q exponents',dict(Counter(x['q'] for x in cells)), 'first W',cells[0]['w'])
    levels.append(info)
stops=[]
for j in range(10):
    cells=[costs([i for i,q in enumerate(base['lit']) if q%(1<<j)==k])for k in range(1<<j)]
    stops.append(cells)
    print('signs',j,'mean gain',Q(sum(c['q']-269 for c in cells),len(cells)))
save('packet',dict(charts=out,levels=levels,windows=stops))
print('PASS')
