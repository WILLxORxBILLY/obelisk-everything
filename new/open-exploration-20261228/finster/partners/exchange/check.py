"""Exact 9-dimensional quotient, both trace signatures over ordered Q(t)."""
import csv
import sympy as S
r,t=S.symbols('r t')
eps=t**10

def inertia(M):
    # Symmetric real forms with all leading minors nonzero. In these
    # examples compute signs of their ratios at t = 0 from the right.
    signs=[1]
    for i in range(1,M.rows+1):
        num,den=S.cancel(M[:i,:i].det(method='domain-ge')).as_numer_denom()
        leading=lambda p:S.Poly(p,t).terms()[-1][1]
        sign=S.sign(leading(num)*leading(den))
        assert sign!=0
        signs.append(sign)
    return sum(a*b for a,b in zip(signs,signs[1:]))

def trace_signatures(f):
    # Companion quotient with monic degree 9. Newton sums, parity blocks.
    q=eps*f-eps**2*r**10-eps*t
    derivative=S.Poly(S.diff(q,r),r).monic()
    a=derivative.all_coeffs()
    assert len(a)==10
    sums=[9]
    for j in range(1,27):
        sums.append(S.expand(-sum(a[i]*sums[j-i] for i in range(1,min(10,j)))
                             -(j*a[j] if j<=9 else 0)))
    def sig(poly):
        b=S.Poly(poly,r)
        def entry(i,j):
            return S.expand(sum(b.nth(z)*sums[i+j+z] for z in range(b.degree()+1)))
        assert all(entry(i,j)==0 for i in range(0,9,2) for j in range(1,9,2))
        return sum(inertia(S.Matrix([[entry(i,j) for j in ix] for i in ix]))
                   for ix in (range(0,9,2),range(1,9,2)))
    signed=sig(q)
    # inertia() checked nondegeneracy of T_q. M_q invertible, so T_q^2 ~ T_1
    return signed,sig(1)

with open('contacts.csv','w',newline='') as o:
    writer=csv.writer(o,lineterminator='\n')
    writer.writerow(['target','f0','f2','f4','f6','f8','sig_q','sig_q2','positive'])
    for k in range(93,97):
        T=S.Rational(k,100)
        a=S.Rational(7,50)-T
        w=(1+S.Rational(4,5)*r**2)/(1+r**2)
        b=S.Rational(7,50)*(2*w**2-1)+2-2*w**2-T
        c=S.Rational(7,50)*(2*w**2-1)+2*(1-w)**2-T
        H=8*w**2+S.Rational(7,50)*(2*w**2-1)**2-T
        f=S.cancel(((8*b*b+c*c)/8-a*(8*b+c)**2/(8*(8+9*a))-H)*(1+r*r)**4)
        u,v=trace_signatures(f)
        vals=[T]+[f.coeff(r,i) for i in range(0,9,2)]+[u,v,(u+v)//2]
        assert vals[-1]==int(k>94)
        writer.writerow(vals)
        print(*vals)

# Synthetic positive-cone controls, kept separate from physical pricing.
a=S.Rational(3,5)
for w in [a,a-S.Rational(1,20)]:
    A=(1+w)*S.eye(3)-w*S.ones(3)
    assert A.det()<0 and max(A.inv())<0
    assert S.simplify(A.det()-((1-w*w)**2-(w+w*w)**2))==0
    A2=S.diag(-1,1,1)*A*S.diag(-1,1,1)
    assert A2.det()==A.det() and A2[0,1]>0 and A2[0,2]>0 and A2[1:,1:].is_positive_definite
    print('synthetic offdiag',-w,'determinant score',-A.det(),'flipped first row excludes all positive completions')
