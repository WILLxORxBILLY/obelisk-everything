"""Directed changed-basis entries and a separate audit of Claude's nearest binary64 input."""
import csv, hashlib, itertools, json, math, os, subprocess, sys, tempfile
from fractions import Fraction as Q
from pathlib import Path
from check import digests
assert __debug__
files={
    'prepbulk.py':'763c549e91bf8bdeae4a645d2f3339a58281c1cccf84573066a6064178ee1497',
    'q2.py':'1d5a83985e87f60e6cc75d3e31c61024bea33aace3466fee09b92110e59f482f',
    'bulk.c':'baddfd57b7d058aa0b85dfc3f16acbd1346357b17c2a05e59da0aae4b9a9faba'}
def raw(p,h):
    d=p.read_bytes()
    assert hashlib.sha256(d).hexdigest()==h
    return d

def shift(fs,m):
    # Expand source terms directly, independently on both sides.
    h=[{} for _ in fs]
    for i,(a,b,t) in enumerate(fs):
        for j in range(t+1):
            h[i][fs.index([a,b,j])]=Q(math.comb(t,j),2**(t-j))
    n=len(fs)
    z=[[[Q(0),Q(0)] for _ in fs] for _ in fs]
    terms=0
    for i,j,A,B in m:
        a,b=Q(A),Q(B)
        for p,c in h[i].items():
            for q,d in h[j].items():
                for r,s in ([(p,q),(q,p)] if i!=j else [(p,q)]):
                    z[r][s][0]+=c*d*a
                    z[r][s][1]+=c*d*b
                    terms+=1
    return z,terms

def bounds(a,b,d=1<<128):
    n=math.lcm(a.denominator,b.denominator)
    x,y=int(a*n)*d,int(b*n)*d
    s=math.isqrt(2*y*y)
    lo=(x+s if y>=0 else x-s-1)//n
    hi=lo+int(bool(y or x%n))
    return lo,hi

def side(a,b):
    if b==0:return (a>0)-(a<0)
    if b<0:return -side(-a,-b)
    return 1 if a>=0 or a*a<2*b*b else -1

def bracket(a,b,x):
    # x is the binary64 parsed from the actual coefficient text, checked by rational comparisons.
    u,v=math.nextafter(x,-math.inf),math.nextafter(x,math.inf)
    assert all(map(math.isfinite,[u,x,v]))
    left=(Q(x)+Q(u))/2
    right=(Q(x)+Q(v))/2
    assert side(a-left,b)>=0 and side(a-right,b)<=0
    # If exactly halfway, either midpoint choice would give the stated enclosure.
    s=side(a-Q(x),b)
    return (u,x) if s<0 else (x,v) if s>0 else (x,x)

def prepare(root,price,f,report):
    src=root/'fourteen'
    key,digest=digests[price]
    data=raw(root/key,digest)
    config=json.loads(data)
    with tempfile.TemporaryDirectory() as where:
        p=Path(where)
        for name,h in files.items():
            data0=raw(src/name,h)
            if name.endswith('.py'):(p/name).write_bytes(data0)
        (p/'k.json').write_bytes(data)
        # Create only the numerical reference candidate from the reviewed, pinned input writer.
        subprocess.run([sys.executable,'-E','-s','-B','prepbulk.py','k.json','k.txt','.02','.02','.65','1.35'],cwd=p,capture_output=True,check=True)
        coeff=(p/'k.txt').read_bytes()
    print(price,"Claude input SHA256",hashlib.sha256(coeff).hexdigest())
    lines=iter(coeff.decode().splitlines())
    d=1<<128
    def audit(name,i,j,a,b,x):
        l,h=bounds(a,b,d)
        assert side(a-Q(l,d),b)>=0 and side(a-Q(h,d),b)<=0
        u,v=bracket(a,b,x)
        assert side(a-Q(u),b)>=0 and side(a-Q(v),b)<=0
        f.writerow([price,name,i,j,l,h,u.hex(),v.hex(),x.hex()])
        return max(abs(Q(l,d)-Q(x)),abs(Q(h,d)-Q(x)))
    hdr=list(map(float,next(lines).split()))
    assert len(hdr)==5
    for i,(y,x) in enumerate(zip(['1/50','1/50','13/20','27/20',price],hdr)):
        audit('header',i,0,Q(y),Q(0),x)
    print("kappa, CK binary errors",Q(hdr[4])-Q(price),Q(.75+hdr[4])-Q(3,4)-Q(price))
    count=0
    for name in 'ABCDEFGR':
        fs,m=config['K'][name]
        n=int(next(lines))
        assert len(fs)==n and n<=64
        assert [list(map(int,next(lines).split())) for _ in range(n)]==fs
        z,t=shift(fs,m)
        count+=t
        err=Q()
        mass=Q()
        for i in range(n):
            row=list(map(float,next(lines).split()))
            assert len(row)==n
            for j,x in enumerate(row):
                a,b=z[i][j]
                e=audit(name,i,j,a,b,x)
                err=max(e,err)
                mass+=e/2**(fs[i][2]+fs[j][2])
        def ceil(y):return -((-y*d)//1)
        report.writerow([price,name,n,n*n,t,ceil(err),ceil(mass)])
    assert next(lines,None) is None
    print('ordered term contributions',count)

if __name__=='__main__':
    with open('shift.csv','w') as h, open('intervals.csv','w') as out:
        report=csv.writer(h,lineterminator='\n')
        report.writerow(['price','channel','dimension','entries','term_adds','max_error_scaled_2^128','form_error_scaled_2^128'])
        f=csv.writer(out,lineterminator='\n')
        f.writerow(['price','channel','row','col','lower_times_2^128','upper_times_2^128','lo_hex','hi_hex','prepared_hex'])
        for price in ('23/200','3/20'):
            prepare(Path(sys.argv[1]),price,f,report)
