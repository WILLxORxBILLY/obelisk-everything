"""Exact one-error same-age cut substitution census and Lean projection certificate."""
import math
import sympy as sp
from splice import bp,raw_oracle,DELTA,A,B,D,F,Path,json,sys
CELLS=bp.CELLS
I=[bp.table({c:1}) for c in CELLS]
events=list(map(raw_oracle,I))
base=[[int(x[k]==i) for x in CELLS] for k in [0,1] for i in range(6-k)]
M=sp.Matrix(base+list(zip(*(x[1] for x in events))))
assert M.shape==(21,21) and abs(M.det())==12
V=M.inv()
def margins(x):
    return M[:11,:]*sp.Matrix(x)
assert margins(D)==margins(F) and margins(A)==margins(B)
assert all(q==z for q,z in zip(V[:,11],DELTA))
def row(t,k):
    return sp.Matrix([[sum(v for (_,j),v in zip(CELLS,x[0][t-1]) if j<k) for x in events]])
def census():
    report=[]
    for h,(t,k) in enumerate(bp.SCHEDULE):
        r=V.col(11+h)
        step=math.lcm(*[int(x.q) for x in r])
        p=sp.Matrix([int(step*max(0,x)) for x in r])
        m=sp.Matrix([int(step*max(0,-x)) for x in r])
        assert sum(p)==sum(m)
        assert row(t,k)==M.row(11+h)
        rows=[]
        for q in range(1,6):
            if q==k:continue
            sign=1 if q>k else -1
            a,b=(m,p) if sign==1 else (p,m)
            gap=sign*(row(t,q)-row(t,k))
            assert min(gap)>=0
            ratio=(gap*a)[0]/step
            assert ratio>1 if sign==1 else ratio==1
            if sign<0:
                assert any(g>0 and w==0 for g,w in zip(gap,a))
                assert gap[20]==0
                u,v=sp.Matrix(a),sp.Matrix(b)
                u[20]+=24-sum(a)
                v[20]+=24-sum(b)
                lhs=M*u;lhs[11+h]=(row(t,q)*u)[0]
                assert lhs==M*v
            rows.append(dict(actual=q-1,ratio=str(ratio),free=[list(c) for c,g in zip(CELLS,gap) if not g]))
        report.append(dict(slot=h+1,t=t,required=k-1,step=step,mass=int(sum(p)),rows=rows))
    assert sum(r['ratio']=='1' for h in report for r in h['rows'])==8
    return report

def linear(coef,x):
    terms=[]
    for n,v in zip(coef,x):
        if n==0:continue
        terms.append((' + ' if n>0 and terms else ' - ' if n<0 and terms else '-' if n<0 else '')+(str(abs(int(n)))+'*' if abs(n)>1 else '')+v)
    return ''.join(terms) or '0'
def cert():
    fields=['x'+str(i)+str(j) for i,j in CELLS]
    symbols=['m.'+u for u in fields]
    coeff=[int(v<0) for v in DELTA]
    scale=3
    z=scale*V.T*sp.Matrix(coeff)
    assert all(n.is_integer for n in z)
    z=list(map(int,z));assert z[11]==-57
    r=linear(z[:11]+[0]+z[12:],[f'(obs{i} m)' for i in range(21)])
    premise='\n'.join(f'    (e{i} : obs{i} a = obs{i} b)' for i,n in enumerate(z) if n and i!=11)
    rewrites=', '.join(f'e{i}' for i,n in enumerate(z) if n and i!=11)
    defs='\n'.join('def obs'+str(i)+' (m : Mass) : Int := '+linear(M.row(i),symbols) for i in range(21))
    ext='\n'.join('  '+f+' : Nat' for f in fields)
    return '''import Std
set_option autoImplicit false
set_option maxHeartbeats 5000000
namespace Splice

structure Mass where
'''+ext+'''

'''+defs+'''
def neg (m : Mass) : Int := '''+linear(coeff,symbols)+'''
def total (m : Mass) : Int := '''+linear([1]*21,symbols)+'''

theorem dual (m : Mass) :
    3 * neg m + 57 * obs11 m = '''+r+''' := by
  simp only [neg, '''+', '.join('obs'+str(i) for i in range(21) if z[i])+''']
  omega

theorem threshold (a b : Mass)
'''+premise+'''
    (larger : obs11 a < obs11 b) :
    19 * (obs11 b - obs11 a) ≤ total a ∧ 19 ≤ total a := by
  have u := dual a
  have v := dual b
  rw ['''+rewrites+'''] at u
  have p : 0 ≤ neg b := by unfold neg; omega
  have q : neg a ≤ total a := by unfold neg total; omega
  omega

theorem strictExclusion (gap base rest : Rat)
    (least : gap < base) (nn : 0 ≤ rest) (agree : gap = base + rest) : False := by
  grind

theorem residual (gap base rest : Rat) (eq : gap = base) :
    gap = base + rest ↔ rest = 0 := by
  grind

theorem sixRails (l h : Nat) (small : l < 8) :
    let y := 1 + 2*h
    (2*l)/2 + 8*(y/2) = l + 8*h ∧ y%2 = 1 ∧ (2*l+1)/2 = l ∧ 2*l+1 < 16 := by
  dsimp
  omega

#print axioms dual
#print axioms threshold
#print axioms strictExclusion
#print axioms residual
#print axioms sixRails
end Splice
'''
if __name__=='__main__':
    d=census()
    for name,text in [('Splice.lean',cert()),('census.json',json.dumps(d,indent=1)+'\n')]:
        if '--record' in sys.argv:Path(name).write_text(text)
        assert Path(name).read_text()==text
    print('Determinant',M.det(),'minimum masses',[e['mass'] for e in d])
    print('Forty one-cut rivals. 32 strictly excluded, 8 sharp boundary witnesses.')
