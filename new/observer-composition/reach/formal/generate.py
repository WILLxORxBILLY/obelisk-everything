"""Produce concrete non-retention witnesses as kernel decisions."""
from pathlib import Path
import json,sys
root=Path(__file__).resolve().parents[1]
data=json.loads((root/'evidence/route.json').read_text())
tables=json.loads((root/'evidence/forest.json').read_text())
s="""import Std
set_option autoImplicit false
set_option maxRecDepth 10000
set_option maxHeartbeats 4000000
namespace Exact53
abbrev I := Fin 8
abbrev Chart := List Nat
def edge (m : Chart) (i j : I) := (m[i.val]!).testBit j.val
def deg (m : Chart) (i : I) := ((List.finRange 8).filter (edge m i)).length
def prior (m : Chart) (i : I) := ((List.finRange 8).foldl
    (fun r j => if edge m i j then min r (deg m j) else r) 8) % 2
def next (m : Chart) (i j a b : I) : Bool :=
  if a = j then if b = j then false else edge m a b ^^ edge m i b
  else if b = j then edge m a b ^^ edge m a i else edge m a b
def ok (m n : Chart) (i j : I) (perm : List I) : Bool :=
  let p := fun a : I => perm[a.val]!
  edge m i j && (List.finRange 8).all (fun a => p (p a) == a &&
    (List.finRange 8).all (fun b => next m i j a b == edge n a b &&
      edge n a b == edge n (p a) (p b)))
def fails (m n : Chart) (i j : I) (perm : List I) (a : I) : Bool :=
  ok m n i j perm && prior m a != prior m perm[a.val]!
def lost (m : Chart) (i j : I) (perm : List I) : Bool :=
  let inPair := fun x : I => x == 0 || x == 1
  let p := fun x : I => perm[x.val]!
  edge m i j && (!(inPair (p 0)) || !(inPair (p 1))) &&
    (List.finRange 8).all (fun a => p (p a) == a &&
       (List.finRange 8).all (fun b => next m i j a b == next m i j (p a) (p b)))
"""
def add(title,expr):
    global s
    s+=f'theorem {title} : {expr} = true := by decide +kernel\n#print axioms {title}\n'
for k,d in enumerate(data['reps']):
    for item in d['loss']:
        h=item['cut'];p=item['perm'];m,n=[e['M'] for e in d['events'][h-1:h+1]]
        i,j=d['word'].split()[h-1]
        assert all(p[p[i]]==i for i in range(8))
        add(f'class{k+1}cut{h}',f'fails {m} {n} {i} {j} {p} {item["pair"][0]}')
for a,old,t,w,p,k in tables['forks'][0]['records']:
    if p and a not in ('01','10'):
        assert all(p[p[i]]==i for i in range(8))
        add('old'+a,f'lost {tables["V"][1]} {a[0]} {a[1]} {p}')
s+='end Exact53\n'
p=root/'formal/Exact.lean'
if '--record'in sys.argv:p.write_text(s)
assert p.read_text()==s
