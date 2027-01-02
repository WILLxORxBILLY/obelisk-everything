from pathlib import Path
import json
s=Path('../24/Guard.lean').read_text()
print(s[:s.index('-- Scale')]+s[s.index('def graph'):s.index('def w :')])
g=json.loads(Path('../24/delay.txt').read_text().split('graph ')[1])
w=[ord(c)-48 for c in next(l.split()[-1] for l in Path('full159.txt').read_text().splitlines() if l.startswith('witness 21'))]
def col(j):
 x=0
 for i in w:x^=((i==j)^((g[i]&x).bit_count()%2))<<i
 return x
v=list(map(col,range(11)))
assert sum(1<<j for j,x in enumerate(v) if x!=1181*(1181>>j&1))==832
print(f"""def w : List Nat := {w}
def col (j : Nat) := w.foldl (step j) 0
theorem calibration : w.length = 159 ∧ (List.range 11).map col =
   {v} := by decide +kernel""")
a=[[int(k) for k in c['groups']] for c in json.load(open('cases.json'))]
print(f'def cases : List (List Nat) := {a}')
print("""def ok (w : List Nat) : Bool :=
 [4,14].contains w[1]! && [1,14,61].contains w[2]! && w[3]! == 614 &&
 [14,614].contains w[4]! && [61,614].contains w[5]!
theorem menu : cases.length = 45 ∧ cases.all ok = true := by decide +kernel

-- A priced prefix plus a certified continuation
def extend (p c floor : Nat) := max (p+c) floor
theorem allowance (p c floor rest cap : Nat) :
    extend p c floor + rest ≤ cap ↔ p+c+rest ≤ cap ∧ floor+rest ≤ cap := by
  unfold extend; omega
theorem cheaper (p q c f : Nat) (h : p ≤ q) : extend p c f ≤ extend q c f := by
  unfold extend; omega
theorem narrow (n : Nat) (lo : 163 < n) (hi : n ≤ 169) (odd : n % 2 = 1) :
    n = 165 ∨ n = 167 ∨ n = 169 := by omega
#print axioms allowance
#print axioms cheaper
#print axioms narrow
#print axioms calibration
#print axioms menu
end Guard""")
