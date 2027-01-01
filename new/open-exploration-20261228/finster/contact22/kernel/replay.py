"""Independent shifted-column construction, fixed-point LDL and binary adversaries."""
from check import R,Z,W,k,Q,read,digests
from pathlib import Path
import csv,json,sys,math
from flint import fmpq_mat
assert __debug__
S=1<<512
A=math.isqrt(2*S*S)
assert A*A<2*S*S<(A+1)**2

def interval(x):
    y=x.a*S+x.b*A
    z=y+x.b
    return min(y,z)//1,-(-max(y,z)//1)

def ldl(g,rows):
    m=[[interval(g.get((i,j),Z)) for j in rows] for i in rows]
    minp=None
    for k0,row in enumerate(m):
        d,e=row[k0]
        if e<0:return -1,k0
        assert d>0
        minp=d if minp is None else min(d,minp)
        for i in range(k0+1,len(rows)):
            a,b=m[i][k0]
            for j in range(k0+1,i+1):
                c,f=m[j][k0]
                u,v=m[i][j]
                z=[a*c,a*f,b*c,b*f]
                h,l=max(z),min(z)
                # subtract [l,h]/[d,e] with signs and integer directed division
                m[i][j]=u+(-h)//(d if h>0 else e),v-l//(e if l>0 else d)
    return 1,minp

def pd(price,T,table):
    blocks=k.blocks(T)
    j=('I',0,0,2)
    blocks[0][j,j]-=(Q(price)-Q(1,8))*Q(9,5)
    for lev,g in sorted(blocks.items()):
        g={ij:x for ij,x in g.items() if x!=Z}
        rows=sorted(set(i for i,j in g),reverse=True)
        p,l,n,r,c,h=next(table)
        assert p==price and int(l)==lev and int(n)==len(rows)
        if lev in (0,20):
            v={i:W**i[-1] for i in rows if i[1:3]==(0,0)}
            for i in rows:
                assert sum((g.get((i,j),Z)*x for j,x in v.items()),Z)==Z
            rows.remove(next(iter(v)))
        assert len(rows)==int(r) and int(c)==2*(len(rows)+1)
        def charge(x):
            mat=g.copy()
            v={('I',0,0,0):R(Q(1,2)),('I',0,0,1):-2*W,j:k.ONE,
               ('I',2,0,0):k.ONE,('I',0,2,0):k.ONE}
            for i,a in v.items():
                for h,b in v.items():
                    mat[i,h]=mat.get((i,h),Z)-x*a*b
            return mat
        if not lev:
            s,t=ldl(charge(Q(int(h)+1,10**14)),rows)
            assert s==-1
            print('one step above reserve has negative pivot',t+1)
            s,t=ldl(charge(Q(1,10**6)),rows)
            assert s==(1 if price=='23/200' else -1)
            print('reserve 10^-6, definiteness sign',s)
            g=charge(Q(int(h),10**14))
        else:assert h=='0'
        s,t=ldl(g,rows)
        assert s==1
        print(lev,'positive pivots',r,'minimum >= 2^', t.bit_length()-513)

def entry(v,price,name,i,j,x):
    p,n,a,b,l,h,u,v,f=v
    assert (p,n,int(a),int(b))==(price,name,i,j)
    lo,hi=interval(x)
    assert int(h)-int(l) in (0,1)
    assert (int(l)<<384)<=lo<=hi<=(int(h)<<384)
    u,v,f=map(float.fromhex,(u,v,f))
    assert u==v or math.nextafter(u,math.inf)==v
    assert Q(u)*S<=lo<=hi<=Q(v)*S and f in (u,v)
    if u!=v:
        mid=(Q(u)+Q(v))*S/2
        assert hi<=mid if f==u else lo>=mid
    return Q(f)

def shifted(price,T,intervals,shifts,root):
    coeff={}
    for i,v in enumerate(['1/50','1/50','13/20','27/20',price]):
        entry(next(intervals),price,'header',i,0,R(Q(v)))
    cfg=json.loads((root/digests[price][0]).read_bytes())
    for name in 'ABCDEFGR':
        fs=list(map(tuple,cfg['K'][name][0]))
        m=len(fs)
        H=fmpq_mat([[str(Q(math.comb(x,y),2**(x-y))) if (a,b)==(c,d) and y<=x else 0 for c,d,y in fs] for a,b,x in fs])
        p,n,dim,nn,adds,er,total=next(shifts)
        assert n==name and p==price and int(dim)==m and int(nn)==m*m and int(adds)==sum(x+1 for a,b,x in fs)**2
        def mat(v):
            z=fmpq_mat([[str(getattr(T[name][i,j],v)) for j in fs] for i in fs])
            return H.transpose()*z*H
        G,D=mat('a'),mat('b')
        coeff[name]=Z
        mx,s=0,0
        w=[(W-Q(1,2))**t if a==b==0 else Z for a,b,t in fs]
        for i in range(m):
            for j in range(m):
                x=R(Q(str(G[i,j])),Q(str(D[i,j])))
                row=next(intervals)
                f=entry(row,price,name,i,j,x)
                coeff[name]+=w[i]*w[j]*f
                err=max(abs(int(z)-f*(1<<128)) for z in row[4:6])
                mx=max(mx,err)
                s+=err/2**(fs[i][2]+fs[j][2])
        assert int(er)==math.ceil(mx) and int(total)==math.ceil(s)
    return coeff

def adversary(price,coeff):
    def show(name,u):
        if price=="23/200" and name.startswith("same"):
            assert u==R(Q(8726737367959985208025847,3689348814741910323200),-Q(246829406820741957172439,147573952589676412928))
        if price=="3/20" and name.startswith("W mean"):
            assert u==R(Q(401812574835643460227337,1844674407370955161600),-Q(227299517145848473877149,1475739525896764129280))
        x,y=interval(u)
        a,b=x*10**20//S,-(-y*10**20//S)
        assert b==a+1 and a*b>0
        print('10^20 ×',name,'in',a,b)
        return a,b
    val=Z
    for name,t,p,h,j in [('same',Q(3,2),Q(19,32),Q(3,128),1),('opposite',Q(-1,2),Q(3,32),Q(-1,128),1),('other',Q(1,2),Q(3,32),Q(1,128),8)]:
        inv=dict(A=t**3-2*t*p+h,B=t*p-h,C=h,D=t*t-p,E=p,F=t-Q(1,2),G=1)
        g=sum((coeff[n]*x for n,x in inv.items()),Z)-((Q(3,4)+Q(price))*t*t-2*p)
        val+=g*Q(j,10)
        a,b=show(name+' K64 - L',g)
        if name=='same' and price=='23/200':assert a==1267
    a,b=show('W mean K64 - V/64',val)
    if price=='3/20':assert b<0

if __name__=='__main__':
    root=Path(sys.argv[1])
    f,g,h=[iter(csv.reader(open(name+'.csv'))) for name in ('levels','intervals','shift')]
    for t in (f,g,h):next(t)
    for price in ('23/200','3/20'):
        T=read(root,price)
        pd(price,T,f)
        coeff=shifted(price,T,g,h,root)
        adversary(price,coeff)
    for t in (f,g,h):assert next(t,None) is None
    print('all saved enclosures and levels agree')
