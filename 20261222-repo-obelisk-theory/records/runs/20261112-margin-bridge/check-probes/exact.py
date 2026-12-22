# exact / high-precision checks of the closed forms (independent checker, tracker #196)
from fractions import Fraction as F
from decimal import Decimal as D, getcontext
getcontext().prec = 60
# 1. discriminant identity: k^2(g+1)^2 - 4k(kg+lam+a) == 4k(m-a), m = k(g-1)^2/4 - lam, on rational grid
ok = True
for k in (F(1), F(1,3), F(5,2)):
    for g in (F(2), F(3), F(7,2), F(11,3)):
        for lam in (F(3,4), F(1,5)):
            for a in (F(0), F(1,7), F(2)):
                m = k*(g-1)**2/4 - lam
                ok &= (k*k*(g+1)**2 - 4*k*(k*g+lam+a) == 4*k*(m-a))
print('discriminant identity on grid:', ok)
# 2. record's resting states exactly
g, k, lam = F(3), F(1), F(3,4)
for r in (F(2,5), F(2,3)):
    print('root check rho', r, (k*g+lam)*r*r - k*(g+1)*r + k == 0, ' e = g - 1/rho =', g - 1/r)
print('margin at record values', k*(g-1)**2/4 - lam)
# m >= 0 without gam > 1: k=4, lam=3/4, gam=1/10
k, lam, g = F(4), F(3,4), F(1,10)
m = k*(g-1)**2/4 - lam
print('k=4,lam=3/4,gam=0.1: m =', m, '; roots in e are (g-1)/2 +- sqrt(m/k), both negative:', (g-1)/2, '+-', float((m/k))**0.5)
# 3. shift per unit push at k=1, high precision central difference vs formula
def rho_lit(g, lam, a):
    Dsc = (g-1)**2 - 4*(lam+a)
    return ((g+1) + Dsc.sqrt()) / (2*(g+lam+a))
lam = D(3)/D(4)
for g in (D('2.74'), D('2.8'), D(3), D('3.5'), D(5), D(6)):
    m = (g-1)**2/4 - lam; h = D(10)**-25
    num = -(rho_lit(g, lam, h) - rho_lit(g, lam, -h))/(2*h)
    form = (1/(2*m.sqrt()) + rho_lit(g, lam, D(0)))/(g+lam)
    print(f'gam {g}: -drho/da {float(num):.12f}  formula {float(form):.12f}  rel diff {float(abs(num-form)/form):.1e}')
