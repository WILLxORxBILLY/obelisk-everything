"""Test the scope of Vacuum.lean using the project's independent metric computation."""
from pathlib import Path
from runpy import run_path
from sympy import diag, zeros

wave = run_path(str(Path(__file__).resolve().parents[1] / 'focusing' / 'verify.py'))
for shear in [0, 1]:
    values = {wave[k]: 0 for k in ('b','h','e')}
    values[wave['d']] = shear
    ric = wave['ric'].subs(values)
    tide = wave['tidal'].subs(values)
    assert ric == zeros(4)
    assert tide == diag(-shear, shear)
    print(f'Vacuum control d={shear}. Ricci vanishes, transverse eigenvalues {-shear}, {shear}.')

# On the central ray, x=y=0, first metric derivatives vanish. Thus the
# coordinate transverse basis is parallel there, and s=u is affine.
from sympy import symbols, cos, cosh, diff, eye, simplify
s = symbols('s', real=True)
J = diag(cosh(s), cos(s))
assert (diff(J, s, 2) + tide * J).applyfunc(simplify) == zeros(2)
assert J.subs(s,0) == eye(2) and diff(J,s).subs(s,0) == zeros(2)
area = J.det()
assert [diff(area,s,k).subs(s,0) for k in range(5)] == [1,0,0,0,-4]
print('Initially parallel vacuum pencil with d=1. Area =', area.series(s,0,8))
