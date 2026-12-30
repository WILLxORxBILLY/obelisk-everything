"""Contact equations in exact rationals and verified integer quadtree."""
from pathlib import Path
import sys,subprocess,tempfile,csv
import sympy as sp
if not __debug__:raise SystemExit("requires assertions")
root=Path(__file__).resolve().parent
q=sp.Rational
w,u,p,r,a,b,e,g=sp.symbols('w u p r a b e g')
x=sp.symbols('x')
for t in (0,q(1,5)):
    i=t+x
    if not t:
        U=1+a*x;k=w+p*x;Z=(23*w-4)/40+e*x
        H=w+(-23*w/40+p+q(17,100))*x
        C=k-4*Z/7-U/10+(-w-q(11,25))*x
    else:
        U=u+b*x;k=25*u/9+r*x;Z=281*u/144+g*x
        H=317*u/144+(-9347*u/3600-b/10+5*r/4-3*g/5)*x
        C=1187*u/1050+(-1471*u/600-2*b/25+r/2-16*g/175)*x
    P=(10-27*i+10*i*i)/100; T=q(1,5)-P; M=i+P;N=T+i*M
    const=U*(-T*T+i*M*M+N*P)-2*P*k-i*i*(q(1,5)-i)**2/200
    V0=const-C*i-H*(i*i-q(1,5))-Z*(i**3-3*i/7)
    vp=const-C-4*H/5-4*Z/7+(1-i)*(2*k-U*N)
    R=sp.symbols('R')
    v=V0+R*(C+2*i*H+Z*(3*i*i-q(3,7))+R*(-H-3*i*Z+R*Z))+U*(T*R-(T+M)*i)**2/P
    m0,m1,m2=[sp.diff(v,R,h).subs(R,0)/sp.factorial(h) for h in range(3)]
    disc=4*Z*(m1+2*m0/(1-i))-(m2-m0/(1-i)**2)**2
    for term in [V0,vp,disc] if t else [V0,vp,m0,v.subs(R,1+i)]:
        assert sp.expand(term.subs(x,0))==sp.expand(sp.diff(term,x).subs(x,0))==0
    print("contact value and diagonal derivative exactly zero",t)
with tempfile.TemporaryDirectory() as temp:
    exe=Path(temp)/'verify'
    subprocess.run(['g++','-std=c++17','-O3','-fsanitize=undefined','-fno-sanitize-recover=all',str(root/'cert.cpp'),'-o',str(exe)],check=True)
    check=subprocess.run([str(exe)],capture_output=True,check=True)
    print(check.stderr.decode().strip())
    if '--write' in sys.argv:(root/'mesh.csv').write_bytes(check.stdout)
    assert check.stdout==(root/'mesh.csv').read_bytes()
with (root/'mesh.csv').open() as f:
    rows=list(csv.DictReader(f))
    print("weakest test",min(rows,key=lambda r:int(r['minimum_test'])))
    print("maximum depth",max(len(r['path']) for r in rows))
