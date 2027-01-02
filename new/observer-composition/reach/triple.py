"""Universal first-pair ambiguity. Every live overlapping block on three positions."""
from itertools import permutations,product
from pathlib import Path
import sys,json
A=tuple(permutations(range(3),2))
rows=[]
def enum(u,v):
    b=[[0,1,u],[1,0,v],[u,v,0]]
    def pair(i,j):return sum(1 for s,t in A if (i>>s&1 and j>>t&1 and b[s][t]))%2
    def go(x,w):
        yield x,w
        if len(w)==5:return
        for i,j in A:
            if not pair(x[i],x[j]) or w and w[-1]==(i,j):continue
            z=list(x);z[j]^=z[i];yield from go(tuple(z),w+((i,j),))
    d={}
    for x,w in go((1,2,4),()):
        if w and set(w[0])!={0,1} and (x not in d or len(w)<len(d[x])):d[x]=w
    s=lambda a:' '.join(str(i)+str(j)for i,j in a)
    for x,w in go((1,2,4),()):
        if not w or w[0]!=(0,1) or len(w)>4 or len(w)==1 or set(w[-1])=={0,1} or any(set(p)!={0,1}for p in w[:-1]):continue
        alt=d[x]
        assert len(alt)<=len(w)+1
        print(u,v,s(w),'=',s(alt),x)
        rows.append([u,v,s(w),s(alt)])
for u,v in product(range(2),repeat=2):enum(u,v)
assert len(rows)==24
def write(path,s):
    p=Path(path)
    if '--record' in sys.argv:p.write_text(s)
    assert p.read_text()==s
write('evidence/triples.json',json.dumps(rows,separators=(',',':'))+'\n')
s="""import Std
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 10000
namespace Triple53

-- The low three bits are coefficients in the starting formal basis.
abbrev Arrow := Nat × Nat
def bit (x i : Nat) : Nat := (x / 2^i) % 2
def link (x y i j : Nat) := bit x i * bit y j + bit x j * bit y i
def hit (u v x y : Nat) := (link x y 0 1 + u * link x y 0 2 + v * link x y 1 2) % 2
def run (u v : Nat) (z : List Nat) : List Arrow → Option (List Nat)
  | [] => some z
  | (i,j)::w =>
    if i < 3 && j < 3 && hit u v z[i]! z[j]! == 1 then
      run u v (z.set j (z[j]! ^^^ z[i]!)) w
    else none
def cases3 : List (List Arrow) :=
  [[(0,1)], [(0,1),(1,0)], [(0,1),(1,0),(0,1)]].flatMap fun a =>
    [(0,2),(2,0),(1,2),(2,1)].map fun b => a ++ [b]
def ok (u v : Nat) (alts : List (List Arrow)) (w : List Arrow) : Bool :=
  match run u v [1,2,4] w with
  | none => true
  | some z => alts.any fun a =>
    (a.head?.any fun t => t.1 == 2 || t.2 == 2) &&
     a.length <= w.length + 1 && run u v [1,2,4] a == some z
"""
for u,v in product(range(2),repeat=2):
    alts=[[tuple(map(int,e))for e in w.split()]for i,j,_,w in rows if (i,j)==(u,v)]
    s+=f"""theorem chart{u}{v} : cases3.all (ok {u} {v} {alts}) = true := by decide +kernel
#print axioms chart{u}{v}
"""
write('formal/Triple.lean',s+'end Triple53\n')
