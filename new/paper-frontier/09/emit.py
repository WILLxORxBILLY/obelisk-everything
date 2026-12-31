"""Emit compact incidence and comparison data. No search is trusted by the Lean tests."""
from pathlib import Path
import sys, json
sys.path.insert(0,str(Path.cwd()))
from certify import poly,Q,L,normal,dot,compress,marked
fs,pts,vs,_=poly()
pts=sorted(pts)
facets={normal(p):p for p in json.loads(Path('cuts.json').read_text())+[[1,0,0],[0,1,0],[0,0,1]]}
U=[(v,compress(v)) for v in vs if v[0]>=v[1]]
def lean(tag,kind,rows):
    return 'def '+tag+' : List '+kind+' := [\n  '+',\n  '.join(rows)+']\n'
def pack(a):return '⟨'+','.join(map(str,a))+'⟩'
print('''import Std
namespace Global
set_option maxRecDepth 100000
set_option maxHeartbeats 12000000
set_option autoImplicit false
def Q : Nat := 10^7
def L : Nat := 10^9
structure Box where
  x : Nat
  y : Nat
  z : Nat
  a : Nat
  b : Nat
structure Pt where
  x : Nat
  y : Nat
  z : Nat
  d : Nat
  box : Nat
structure Face where
  mode : Nat
  x : Nat
  y : Nat
  z : Nat
  i : Nat
  j : Nat
  k : Nat
structure Flag where
  v : Nat
  f : Nat
  g : Nat
  h : Nat
  u : Nat
  w : Nat
  t : Nat
''')
print(lean('ordinary','Box',[pack((*v,*h)) for v,h in U]))
print(lean('marks','Box',[pack((*v,*h)) for v,h in marked()]))
def tag(u):
 x,y,z=[(i*Q+u[3]-1)//u[3] for i in u[:3]]
 return next(i for i,(v,_) in enumerate(U) if v==(max(x,y),min(x,y),z))
print(lean('points','Pt',[pack((*u,tag(u))) for u in pts]))
print(lean('faces','Face',[pack((0,*a,*facets[a])) if A else pack((1+a.index(-1),0,0,0,0,0,0)) for a,A in fs]))
T=[{i for i,(a,A) in enumerate(fs) if dot(a,u)==A*u[3]} for u in pts]
def near(i,j):
 return next(k for k,t in enumerate(T) if k!=i and T[i]-{j}<=t)
print(lean('flags','Flag',[pack((i,*sorted(t),*(near(i,j) for j in sorted(t)))) for i,t in enumerate(T)]))
print(Path('Proof.txt').read_text(),end='')
