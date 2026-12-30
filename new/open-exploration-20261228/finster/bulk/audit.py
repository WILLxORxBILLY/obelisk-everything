"""Exact checks for the footprint of the bulk pass and its root subroutine."""
import math,sys,subprocess,tempfile
from fractions import Fraction as Q
from itertools import product
from pathlib import Path

def outside(i,j,k):
    w,u,m,l,r=map(Q,[Q(i,16),Q(i+1,16),Q(j,32),Q(k-7,16),Q(k-6,16)])
    amin=max(0,l,-r)
    P=(1-w*w)/2
    if amin**2>P or max(0,w-2*r,2*l-u)**2+2*amin**2>1:return True
    # d has constant weak sign on the initial grid.
    def less(a,b,c):  # a < b sqrt(c), b,c >= 0
        return a<0 or a*a<b*b*c
    v=P-amin**2-2*m
    if r<=0:return less(v-amin*w,amin,1-2*l*l)
    assert l>=0
    return all(less(v+d*u,d,1-2*r*r) for d in [l,r])

def grid():
    boxes=[x for x in product(range(16),range(8),range(17)) if not outside(*x)]
    print('initial boxes',len(boxes),'pairs',len(boxes)*(len(boxes)+1)//2)
    return boxes

def estimate(s,z):
    r=s/3
    for _ in range(40):
        a=z/(r*r*r)
        slope=3-3*a/r
        if slope<1e-9:break
        dx=(3*r+a-s)/slope
        r-=dx
        if abs(dx)<1e-15*s:break
    return r*(1+1e-9)
def poly(r,s,z):return 3*r**4-s*r**3+z
def enclose(s,z,steps=96):
    # Exact monotone branch including its stationary lower endpoint.
    assert isinstance(s,Q) and isinstance(z,Q) and 0<=256*z<=s**4 and s>=0
    a,b=s/4,s/3
    for _ in range(steps):
        c=(a+b)/2
        if poly(c,s,z)<0:a=c
        else:b=c
    assert poly(a,s,z)<=0<=poly(b,s,z)
    return a,b
def test(s,j):
    z=(s/4)**4
    for _ in range(j):z=math.nextafter(z,0.)
    r=estimate(s,z)
    if 4*math.sqrt(math.sqrt(z))>=s:return
    u,a,b=map(Q,[r,s,z])
    if u>a/4 and poly(u,a,b)<0:return u,a,b
def original(root,boxes,tests):
    # Compile the original two scalar routines, without changing expressions.
    cfile=Path(root,'eleven','bulk.c')
    with tempfile.TemporaryDirectory() as folder:
        p=Path(folder,'test.c')
        p.write_text('#define main archived_main\n#include "'+str(cfile.resolve())+'"\n#undef main\n'+r"""
int main(){
  for(int i=0;i<16;i++)for(int j=0;j<8;j++)for(int k=0;k<17;k++){
    double lo[3]={i/16.,j/32.,(k-7)/16.},hi[3]={(i+1)/16.,(j+1)/32.,(k-6)/16.};
    if(!outside(lo,hi))printf("%d %d %d\n",i,j,k);
  }
  double s,z;
  while(scanf("%lf%lf",&s,&z)==2){
    double r=s>4*sqrt(sqrt(z))?rootr(s,z)*(1+1e-9):s/4;
    printf("%a\n",r);
  }
}
""")
        more=[]
        for d in range(1,9):
            for i in range(1,2**d,2):
                s=i/2**d
                z=(s/4)**4
                for j in range(1,17):
                    z=math.nextafter(z,0.)
                    more.append((j,Q(s),Q(z)))
        sample=tests+more
        inputs=''.join(f'{float(s).hex()} {float(z).hex()}\n' for r,s,z in sample)
        for flags in [['-fno-fast-math','-ffp-contract=off'],['-march=native','-ffast-math']]:
            exe=Path(folder,'test')
            subprocess.run(['gcc','-O3','-fopenmp',*flags,str(p),'-lm','-o',str(exe)],check=True)
            rows=subprocess.check_output([str(exe)],input=inputs,text=True).splitlines()
            assert [tuple(map(int,v.split())) for v in rows[:-len(sample)]]==boxes
            print('grid identical',flags)
            for (r,s,z),line in zip(tests,rows[len(boxes):]):
                u=Q(float.fromhex(line))
                if '-fno-fast-math' in flags:assert u==r
                print('root',s,'estimate',u,'sign',int(poly(u,s,z)>0)-int(poly(u,s,z)<0))

            bad=[]
            for (j,s,z),line in zip(more,rows[len(boxes)+len(tests):]):
                r=Q(float.fromhex(line))
                if s/4<r and poly(r,s,z)<0:
                    bad.append((j,s,r,z))
            assert bad
            print('fewest ulps, then least denominator',min(bad,key=lambda t:(t[0],t[1].denominator,t[1])))
            print('coarsest s then fewest ulps',bad[0])
            print('failing upper enclosures with estimate strictly above s/4',len(bad),'of',len(more))
if __name__=='__main__':
    boxes=grid()
    assert len(boxes)==800
    small=next(test(i/2**d,1) for d in range(1,6) for i in range(1,2**d,2) if test(i/2**d,1))
    assert small[1]==Q(31,32)
    assert all(not test(.5,k) for k in range(1,5))
    tests=[small,test(.5,5)]
    for r,s,z in tests:
        lo,hi=enclose(s,z)
        assert s/4<r<lo and hi< Q(1,4)
        print('s',s,'Z',z,'r',r,'quartic',poly(r,s,z))
        print('bracket',lo,hi)
    original(sys.argv[1],boxes,tests)
