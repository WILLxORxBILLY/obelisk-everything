"""Independent exact raw kernel oracle. No production polynomial code imported."""
from pathlib import Path
from fractions import Fraction as F
from itertools import product
from functools import lru_cache
import hashlib,json,sys,subprocess,math
from flint import fmpq_mpoly_ctx,fmpq_mat,fmpq as Q
assert __debug__
def dy(t):
    a=float.fromhex(t)
    assert math.isfinite(a)
    return Q(*a.as_integer_ratio())
def sgn(a,b):
    if b<0:return -sgn(-a,-b)
    if not b:return (a>0)-(a<0)
    return 1 if a>=0 or a*a<2*b*b else -1
count=0
def check(interval,a,b,pad=0):
    global count
    l,h=interval
    assert sgn(a-l+pad,b)>=0 and sgn(h-a+pad,-b)>=0,(l,h,a,b,pad)
    count+=1

def feasible(box):
    (wl,wh),(m,_),(dl,dh)=box
    d=min(dh,max(dl,0))
    w=min(wh,max(wl,d))
    v=1024**2-w*w-2*d*d+2*w*d-4*m*1024
    return v>=0 and 3*d*d<=1024**2 and v*v>=4*d*d*(1024**2-2*d*d)
def boxes():
    out=[]
    for i,j,k in product(range(16),range(8),range(-7,10)):
        z=[(1024*n//den,1024*(n+1)//den) for n,den in [(i,16),(j,32),(k,16)]]
        if not feasible(z): continue
        for dim,(l,h) in enumerate(z):
            spans=[]
            for r in range(32):
                part=[*z]
                part[dim]=l+(h-l)*r//32,l+(h-l)*(r+1)//32
                if feasible(part):spans.append(part[dim])
            z[dim]=spans[0][0],spans[-1][1]
        out.append([(F(a,1024),F(b,1024)) for a,b in z])
    assert len(out)==734
    return out
def apply(box,path):
    z=box.copy()
    for op in path:
        if op=='*':
            base=z.copy()
        else:
            d,side=divmod(ord(op)-65,2)
            l,h=z[d];mid=(l+h)/2
            z[d]=(mid,h) if side else (l,mid)
    return base,z
def cr(box):
    return [(dy(float((a+b)/2).hex()),dy(float((b-a)/2).hex())) for a,b in box]
ctx=fmpq_mpoly_ctx.get(['i','j','k'])
@lru_cache(maxsize=6)
def features(axes):
    w,m,d=(c+r*x for (c,r),x in zip(axes,ctx.gens()))
    xi=1-w*w-2*d*d+2*w*d-4*m
    return {i:((xi**a)*(d**b)*(w**e)).to_dict() for i in basis for a,b,e in [i]}
def transform(keys,axes,J=None):
    cols=[features(tuple(axes))[i] for i in keys]
    if J is None:J=sorted(set().union(*cols))
    assert set().union(*cols)<=set(J)
    return J,fmpq_mat([[p.get(j,0) for p in cols] for j in J])
def expand(keys,A,axes):
    ix,X=transform(keys,axes[:3])
    iy,Y=transform(keys,axes[3:])
    t=Y.transpose()
    return ix,iy,[(X*M)*t for M in A]
def read(raw,tensors):
    global basis
    data=Path(raw).read_bytes()
    assert hashlib.sha256(data).hexdigest()=='3ae8b9b4d034a4c3d174c65d71a193d951b7bd9bf43351764cf707252391144d'
    K=json.loads(data)['K']
    basis=set(tuple(i) for I,T in K.values() for i in I)
    assert max(2*a+b+c for a,b,c in basis)==9
    lines=iter(open(tensors))
    out={}
    for name in 'ABCDEFGR':
        I,T=K[name];keys=list(map(tuple,I));n=len(I)
        assert len({(i,j) for i,j,a,b in T})==len(T)==n*(n+1)//2
        A=[fmpq_mat(n,n),fmpq_mat(n,n)]
        for i,j,a,b in T:
            assert i<=j
            A[0][i,j]=A[0][j,i]=Q(a)
            A[1][i,j]=A[1][j,i]=Q(b)
        out[name]=keys,A
        m=int(next(lines));J=[tuple(map(int,next(lines).split())) for _ in range(m)]
        assert len(set(J))==m and max(map(sum,J))<=9
        _,X=transform(keys,[(Q(0),Q(1))]*3,J)
        L,R=[X*M*X.transpose() for M in A]
        for i,j in product(range(m),repeat=2):
            n,h=map(dy,next(lines).split())
            check((-n,h),L[i,j],R[i,j])
    assert next(lines,None)==None
    print('All translated entries checked',count,'max one-shape degree 9')
    return out
expo=sorted([e for e in product(range(4),repeat=6) if sum(e)<=3],key=lambda e:(sum(e),e[::-1]))
assert len(expo)==84
def poly(M,ix,iy):
    return {x+y:M[i,j] for i,x in enumerate(ix) for j,y in enumerate(iy) if M[i,j]}

def deriv(P,u,i,n):
    z=Q(0)
    for e,c in P.items():
        if e[i]<n:continue
        t=c*math.comb(e[i],n)
        for j in range(6):t*=u[j]**(e[j]-(n if i==j else 0))
        z+=t
    return z

def audit(box,path,raw,stream):
    base,z=apply(box,path)
    origin,leaf=cr(base),cr(z)
    off=tuple(Q(a,17) for a in (-13,4,8,15,-6,11))
    sample=[(l+s*x,s) for (l,s),x in zip(leaf,off)]
    shift=[((l-c)/r,s/r) for (c,r),(l,s) in zip(origin,leaf)]
    def interval():return next(stream),next(stream)
    worst=0
    for name,(keys,A) in raw.items():
        err=next(stream);val=interval()
        grads=[[interval(),interval()] for _ in range(6)]
        coeff={e:interval() for e in expo}
        corners=[interval() for _ in range(64)]
        ix,iy,Ms=expand(keys,A,origin)
        full=[poly(M,ix,iy) for M in Ms]
        # Exact tail of the original parent series. Bound abs in Q(sqrt(2)).
        ea=eb=Q(0)
        for e in set(full[0])|set(full[1]):
            if sum(e)<=3:continue
            a,b=[p.get(e,Q(0)) for p in full]
            t=sgn(a,b);ea+=t*a;eb+=t*b
        check((Q(0),err),ea,eb)
        trunc=[]
        for p in full:
            # Re-expand only the cubic Taylor polynomial into the child coordinates.
            q={}
            for e in expo:
                if e not in p:continue
                for h in product(*(range(i+1) for i in e)):
                    t=p[e]
                    for j,(c,r) in enumerate(shift):
                        t*=math.comb(e[j],h[j])*c**(e[j]-h[j])*r**h[j]
                    q[h]=q.get(h,Q(0))+t
            trunc.append(q)
        for e in expo:check(coeff[e],*(p.get(e,Q(0)) for p in trunc))
        def raw_corner(axes):
            rows=[]
            for i in range(8):
                w,m,d=[c+r*(1 if i>>j&1 else -1) for j,(c,r) in enumerate(axes)]
                xi=1-w*w-2*d*d+2*w*d-4*m
                rows.append([xi**a*d**b*w**k for a,b,k in keys])
            return fmpq_mat(rows)
        C=raw_corner(leaf[:3]);D=raw_corner(leaf[3:]).transpose()
        direct=[C*M*D for M in A]
        for k in range(64):
            check(corners[k],*(m[k%8,k//8] for m in direct))
            u=[1 if k&(1<<j) else -1 for j in range(6)]
            check(corners[k],*(sum(c*math.prod(u[j] for j in range(6) if e[j]%2) for e,c in p.items()) for p in trunc))
        # Evaluate the raw powers directly at a non-dyadic offset and extract
        # derivatives via independent one-variable feature expansions.
        J=[(0,0,0)]+[tuple(n*(j==i) for j in range(3)) for i in range(3) for n in (1,2)]
        def jet(axes):
            cols=[features(tuple(axes))[i] for i in keys]
            return fmpq_mat([[p.get(j,0) for p in cols] for j in J])
        X=jet(sample[:3]);Y=jet(sample[3:]).transpose()
        jets=[X*M*Y for M in A]
        for i,n in [(0,0)]+list(product(range(6),(1,2))):
            index=(0,0) if n==0 else ((2*i+n,0) if i<3 else (0,2*(i-3)+n))
            actual=[M[index] for M in jets]
            approximate=[deriv(p,off,i,n) for p in trunc]
            pad=err*math.comb(9,n)*shift[i][1]**n
            place=val if n==0 else grads[i][n-1]
            check(place,*approximate)
            check(place,*actual,pad)
            check((-pad,pad),*(v-w for v,w in zip(actual,approximate)))
        worst=max(worst,float(err))
    assert next(stream,None)==None
    return worst
def main():
    raw=read(sys.argv[1],sys.argv[2]);B=boxes()
    proc=subprocess.Popen([sys.argv[3],sys.argv[2]],stdin=subprocess.PIPE,stdout=subprocess.PIPE,text=True)
    for row in open(sys.argv[4] if len(sys.argv)>4 else 'cases.txt'):
        cid,i,j,margin,*paths=row.split();i,j=int(i),int(j)
        mode=1 if paths[-1][0]=='*' else 1+int(paths.pop())
        assert int(cid)==734*i-i*(i-1)//2+j-i
        box=B[i]+B[j]
        best=None
        for path in paths:
            query=str(mode)+' '+' '.join(float(a).hex() for t in box for a in t)+' '+path
            print(query,file=proc.stdin,flush=True)
            ok,m,*data=proc.stdout.readline().split()
            assert ok=='1'
            if best is None or dy(m)<best[0]:best=dy(m),path,data
        m,path,data=best
        assert m==dy(margin),(cid,path,m,margin)
        # Recheck the endpoint chord maximum independently by rationals.
        s,t,eta,sign,kind,cur=data[:6]
        c=dy(cur)
        assert c>=0 and dy(s)<=dy(t) and dy(eta)>=0
        f=list(map(dy,data[6:134]))
        data=data[134:]
        values=[]
        for x,y in zip(f[:64],f[64:]):
            values.extend([x,y])
            if c:
                u=(y-x+c)/(2*c)
                if 0<u<1:values.append((1-u)*x+u*y+c*u*(1-u))
        assert max(values)<=-m
        print('weight',s,t,'pole',sign,'family',kind,'eta',eta,'exact peak',max(values))
        worst=audit(box,path,raw,iter(map(dy,data)))
        print('id',cid,'path',path,'margin',margin,'largest tail bound',worst.hex(),'PASS',flush=True)
    proc.stdin.close()
    assert proc.wait()==0
    print('Exact scalar containment tests',count)
if __name__=='__main__':main()
