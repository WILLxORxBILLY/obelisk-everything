"""Sharp scalar rank-one payments on the two FOURTEEN Gram decompositions.
Run from this folder, argument is the pinned finster-20261230 directory.
No originating checker is imported. All logical tests use integers or rationals.
"""
from pathlib import Path
import sys, importlib.util, json, csv, hashlib
from math import isqrt,lcm
from fractions import Fraction as Q
from itertools import product
from flint import fmpz_mat
assert __debug__
sys.set_int_max_str_digits(0)
spec=importlib.util.spec_from_file_location("pauli",Path(__file__).resolve().parents[2]/'kernel/check.py')
k=importlib.util.module_from_spec(spec)
sys.modules["pauli"]=k
spec.loader.exec_module(k)
R,Z,W=k.Radical,k.ZERO,k.W
digests={
'23/200': ('fourteen/kernel_23_200.json','565fea3833058f58bbc90279e318d0adc925530155e5d54589736254df5ddb24'),
'3/20': ('fourteen/kernel_3_20.json','f584bf4a7ffc3db509b8714ad1d4ef3eb45a9c303a3341eb752e8ef61978efd8'),
'9/80': ('fourteen/part_9_80.json','0426396f34aeb975a45663997c5ae046eb7566f95b38a2d465d36068305a90d9'),
'1/8': ('eleven/kernel_all.json','3ae8b9b4d034a4c3d174c65d71a193d951b7bd9bf43351764cf707252391144d')}

def read(root,price):
    f,h=digests[price]
    data=(root/f).read_bytes()
    assert hashlib.sha256(data).hexdigest()==h
    c=json.loads(data)
    assert c['kappa']==price and Q(c['V'])==(16+144*Q(price))/5
    assert c['family']=='all' and sorted(c['K'])==list('ABCDEFGR')
    out={}
    for name,(fs,m) in c['K'].items():
        fs=list(map(tuple,fs))
        assert len(set(fs))==len(fs)<=64
        assert all(len(v)==3 and all(type(r)==int and 0<=r<bound for r,bound in zip(v,[8,8,12])) for v in fs)
        t={}
        for i,j,a,b in m:
            assert type(i)==type(j)==int and 0<=i<=j<len(fs)
            assert (fs[i],fs[j]) not in t
            t[fs[i],fs[j]]=t[fs[j],fs[i]]=R(Q(a),Q(b))
        assert len(t)==len(fs)**2
        out[name]=t
    print(price,"packed",sum(len(m) for fs,m in c['K'].values()),"full",sum(len(t) for t in out.values()))
    return out

def mix(l,a,b):
    n=0
    for name in l:
        assert set(l[name])==set(a[name])|set(b[name])
        for ij,x in l[name].items():
            assert 5*x==4*a[name].get(ij,Z)+b[name].get(ij,Z)
            n+=1
    print(n,"ordered mixing identities including all R padding")

def inverse_charge(g,rows,q):
    n=len(rows)
    den=lcm(*(x.a.denominator for x in g.values()),*(x.b.denominator for x in g.values()),2)
    A=[[int(den*g.get((i,j),Z).a) for j in rows] for i in rows]
    B=[[int(den*g.get((i,j),Z).b) for j in rows] for i in rows]
    L=fmpz_mat([a+[2*v for v in b] for a,b in zip(A,B)]+[b+a for a,b in zip(A,B)])
    rhs=fmpz_mat([[int(den*q.get(i,Z).a)] for i in rows]+[[int(den*q.get(i,Z).b)] for i in rows])
    sol=L.solve(rhs)
    assert L*sol==rhs
    val=sum((q.get(i,Z)*R(Q(str(sol[j,0])),Q(str(sol[n+j,0]))) for j,i in enumerate(rows)),Z)
    d=val.a**2-2*val.b**2
    cap=R(val.a/d,-val.b/d)
    assert val*cap==R(Q(1))
    scale=10**14
    u=1<<128
    v=isqrt(2*u*u)
    def floor(x):
        return (cap.a+cap.b*Q(x,u))*scale//1
    assert floor(v)==floor(v+1)
    hit=floor(v)
    assert hit>0
    print("optimal coefficient × 10^14 in",hit,hit+1, "by exact inverse on",2*n,"rational coordinates")
    return hit,scale

def check(price,T,f):
    shift=Q(price)-Q(1,8)
    for i in range(3):k.contact(T,i,shift)
    print(price,"three forced contacts with first derivatives (w, xi, d)")
    blocks=k.blocks(T)
    key=('I',0,0,2)
    blocks[0][key,key]-=shift*Q(9,5)
    assert sorted(blocks)==[0,15,20,84,265,300]
    for lev,g in sorted(blocks.items()):
        g={ij:x for ij,x in g.items() if x!=Z}
        assert all(g[j,i]==x for (i,j),x in g.items())
        rows=sorted(set(i for i,j in g))
        n=len(rows)
        if lev in (0,20):
            null={i:W**i[-1] for i in rows if i[1:3]==(0,0)}
            for i in rows:
                assert sum((g.get((i,j),Z)*x for j,x in null.items()),Z)==Z
            rows.remove(next(iter(null)))
        charge=0
        if not lev:
            q={("I",0,0,0):R(Q(1,2)),("I",0,0,1):-2*W,("I",0,0,2):k.ONE,
               ("I",2,0,0):k.ONE,("I",0,2,0):k.ONE}
            assert set(q)<=set(i for i,j in g)
            assert sum((null.get(i,Z)*x for i,x in q.items()),Z)==Z
            charge,scale=inverse_charge(g,rows,q)
            for i,j in product(q,repeat=2):
                g[i,j]=g.get((i,j),Z)-Q(charge,scale)*q[i]*q[j]
        den=lcm(*(x.a.denominator for x in g.values()),*(x.b.denominator for x in g.values()))
        d=1<<128
        lo=isqrt(2*d*d)
        assert lo**2<2*d*d<(lo+1)**2
        for b in [lo,lo+1]:
            h={ij:-int(x.a*den)*d-int(x.b*den)*b for ij,x in g.items()}
            mat=fmpz_mat([[h.get((i,j),0) for j in rows] for i in rows])
            cp=mat.charpoly()
            assert len(cp.coeffs())==len(rows)+1 and min(cp.coeffs())>0
        print("level",lev,"size",n,"rank",len(rows),"PD x 2")
        f.writerow([price,lev,n,len(rows),2*(len(rows)+1),charge])

if __name__=='__main__':
    root=Path(sys.argv[1])
    k.angular()
    l,r,a,b=[read(root,p) for p in digests]
    mix(l,a,b)
    with open('levels.csv','w') as h:
        f=csv.writer(h,lineterminator='\n')
        f.writerow(['price','level','size','rank','coefficient_checks','reserve_times_10^14'])
        for name,T in zip(digests,[l,r]):
            check(name,T,f)
