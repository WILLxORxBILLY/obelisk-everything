"""Construct integer polynomial certificates directly from the product equations."""
import sys, pathlib
sys.path.insert(0,str(pathlib.Path(__file__).resolve().parent))
import os, subprocess, math
import sympy as s
from patterns import patterns
assert __debug__
cases=list(patterns(5))
assert len(cases)==5
def check(program,number):
    out=subprocess.run([os.getenv("SINGULAR","Singular"),"-q"],input=program,
                       capture_output=True,text=True,check=True)
    assert not out.stderr and out.stdout.split()==['0']*number,(out.stdout[:500],out.stderr)
def certify(j,p,q):
    A=s.eye(10)
    M=s.Matrix.vstack(*[A[i,:]+A[i+5,:]-A[p[i],:]-A[q[i]+5,:]for i in range(5)])
    V=s.Matrix.hstack(*M.nullspace())
    assert V.shape==(10,6) and V[-1,:]==s.eye(6)[-1,:]
    assert all(t.is_Integer for t in V) and all(row in V.tolist() for row in s.eye(6).tolist())
    X=V*s.Matrix([*s.symbols("k a b c d"),0])
    print(j,p,q,list(X))
    def moment(u,v):
        def f(i,l):
            x,y='('+str(X[i])+')','('+str(X[l+5])+')'
            return f'({x}^{u}*{y}^{v}+{x}^{v}*{y}^{u})'
        return '+'.join(f(i,i)+'-'+f(p[i],q[i]) for i in range(5))
    U=s.Symbol('U')
    content=iter([12,10,30,30,7,7,56,28,56,18,18,36,30,30,60,30])
    cmds=['ring r=integer,(a,b,c,d,k),dp;']
    B=[]
    for n in range(4,11):
        for i in range((n-4)//2+1):
            expr=f'{math.comb(n,i+1)}*({moment(i+1,n-i-1)})'
            for l in range(i):
                coeff=s.expand((1-U)**2*(1+U)**(n-4-2*l)).coeff(U,i-l)
                expr+=f'-({coeff})*b{n}x{l}'
            b=f'b{n}x{i}'
            t=f't{n}x{i}'
            c=next(content)
            cmds.extend([f'poly {b}={expr};',f'poly {t}={b} div {c};',f'{b}-{c}*{t};'])
            B.append(t)
    cmds+=['ideal T='+','.join(B)+';','ideal I=T[1],T[2],T[3],T[4];',
           'ideal L='+('a,b,c,d' if j==3 else '1')+';',
           'ideal G=std(I*L);']
    for i in range(5,17):
        cmds.append(f'size(reduce({2 if i==7 else 1}*T[{i}]*L,G));')
    if j==3:cmds.append('reduce(3*T[3],std(ideal(T[1],T[2],T[4])));')
    else:cmds.append('reduce(T[6],std(ideal(T[1],T[2],4*T[3],T[4])));')
    check('\n'.join(cmds+['quit;']),29)
    print('16 divisions, 12 higher inclusions, 1 refinement passed')
for j,(p,q) in enumerate(cases):certify(j,p,q)
assert cases[4]==((1,2,3,4,0),(4,0,1,2,3))
check(open('cycle.sing').read(),1)
print('4 saturated adjacent-edge equations imply sum zero')
