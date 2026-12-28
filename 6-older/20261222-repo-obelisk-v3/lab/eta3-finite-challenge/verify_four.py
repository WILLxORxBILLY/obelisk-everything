"""Bracket the actual norm-based ratio of each saved rational configuration."""
import json
from pathlib import Path
import sympy as s


def check(name, mass, spacing):
    p=json.loads(Path(__file__).with_name(name+'.json').read_text()); Z=10**11
    energy=[s.Rational(x,Z) for x in p['g']]
    vec=lambda key:s.Matrix([a+s.I*b for a,b in p[key]])
    project=lambda v:(v*v.H/(v.H*v)[0]).applyfunc(s.cancel)
    U=project(vec('v')); V=project(((s.eye(4)-U)*vec('b')).applyfunc(s.cancel))
    T=U-V; P=U+V; assert energy[0]==0 and energy[-1]<=3
    assert min(P.diagonal())>=s.Rational(mass)
    assert min(y-x for x,y in zip(energy,energy[1:]))>=s.Rational(spacing)
    X=s.Matrix(4,4,lambda j,k:s.cancel(T[j,k]/(1+s.I*(energy[j]-energy[k]))))
    X2=(X*X).applyfunc(s.cancel); den=s.cancel(X2.trace()**2+s.cancel((P*X).trace())**2)
    lower=s.cancel(4*((project(vec('w'))*X).trace())**2/den)
    assert lower.is_Rational
    flo=s.floor(lower*10**12)/10**12
    upper=min(flo+s.Rational(1,10**12),s.Rational('10.001174053854021'))
    # All eigenvalues real. det(xI+H) positive coefficients => H positive definite.
    H=den*upper*s.eye(4)-4*X2
    coeffs=(-H).charpoly().all_coeffs()
    assert all(s.cancel(a)>0 for a in coeffs) and lower>flo
    print(name,'actual R in',flo,upper,'; energies',energy,flush=True)


if __name__=='__main__':
    for args in [('active','.001','.15'),('strong','.01','.3'),('floating','0','0')]:
        check(*args)
