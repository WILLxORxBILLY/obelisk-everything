"""Produce kernel reductions for every short word used by the local lemma."""
import json
s=open("Law.lean").read()
print('import Std\nnamespace Local\nset_option maxRecDepth 50000\nset_option maxHeartbeats 16000000')
print(s[s.index("abbrev Term"):s.index("def witness")])
print("""def verifies (g w : List Nat) (k : Nat) : Bool :=
  w.all (fun i => 2*i+1 < g.length) && (w.length ≤ k) && w.length%2 == 0 &&
  w.foldl (fun p i => p ^^^ (1 <<< i)) 0 == (0 : Nat) &&
  expand g w == [(0,-((2:Int)^(w.length/2)))]""")
for n,table in json.load(open('triangle.json')).items():
    for m,g,r,mult,w in table['orbits']:
        if not w:continue
        name=f'certificate_{n}_{m}'
        k={2:8,4:12,6:20}[r]
        print(f'theorem {name} : verifies {g} {list(map(int,w))} {k} = true := by decide +kernel')
        print('#print axioms '+name)
print('end Local')
