from streams import *
out=r"""import Std
namespace Price14

theorem erasure {A K Z : Type} (f : A → K) (d : K → Z) (t : A → Z)
    (x y : A) (same : f x = f y) (split : t x ≠ t y) :
    ¬ (∀ a, d (f a) = t a) := by
  intro eq
  exact split ((eq x).symm.trans ((congrArg d same).trans (eq y)))

theorem transport {A B : Type} (dot : A → A → B) (u v : A → A)
    (hu : ∀ x y, dot (u x) (u y) = dot x y)
    (hv : ∀ x y, dot (v x) (v y) = dot x y) (x y : A) :
    dot (u x) (u y) = dot (v x) (v y) := (hu x y).trans (hv x y).symm

theorem leafBalance (a b r : Int) (edge : a + b = 0) (vertex : a + r = 0)
    (children : r = 0) : b = 0 := by omega

theorem commonSwap (a b x : Bool) : (a != b) = true →
    ((a != x) = true ∨ (b != x) = true) := by
  cases a <;> cases b <;> cases x <;> decide

theorem trade (s t : Int) (h : s*s+t*t ≤ 1000000) : (s+t)*(s+t) ≤ 2000000 := by
  have k : 0 ≤ (s-t)*(s-t) := by
    rcases Int.le_total 0 (s-t) with p|p
    · exact Int.mul_nonneg p p
    · simpa only [Int.neg_mul_neg] using Int.mul_nonneg (Int.neg_nonneg_of_nonpos p) (Int.neg_nonneg_of_nonpos p)
  simp only [Int.sub_mul, Int.mul_sub, Int.add_mul, Int.mul_add] at k ⊢
  omega

theorem bits4 : 2^20 < 1075200 ∧ 1075200 ≤ 2^21 := by decide
theorem bits6 : 2^43 < 16862860541952 ∧ 16862860541952 ≤ 2^44 := by decide
theorem role4 : 2^8 < 2*6*28 ∧ 2^10-1 ≤ 280*14 := by decide
theorem role6 : 2^19 < 2*20*13888 ∧ 2^21-1 ≤ 499968*16 := by decide
theorem joint4 : 560*22 ≤ 2^14 ∧ 2^13 < 560*22 ∧ 560*28 ≤ 2^14 := by decide
theorem joint6 : 2^24 < 999936*25 ∧ 999936*32 ≤ 2^25 := by decide

set_option maxRecDepth 6400
set_option maxHeartbeats 3000000
def matchTest (pairs edges : List (Nat × Nat)) : Bool :=
    pairs.zipIdx.all fun ((_,x),i) => pairs.zipIdx.all fun ((_,y),j) =>
      let a := edges[i]!
      let b := edges[j]!
      i == j || x != y ||
       (a.1 != b.1 && a.1 != b.2 && a.2 != b.1 && a.2 != b.2)
"""
for m in [4,6]:
    data=json.loads(Path(f'certificates/stream{m}.json').read_text())
    load=json.loads(Path(f'certificates/load{m+10}.json').read_text())
    pp=lambda es:str(list(map(tuple,es)))
    out+=f"""def actors{m} : List (Nat × Nat) := {pp(data['pairs'])}
def columns{m} : List Nat := {data['columns']}
def scripts{m} : List (List Nat) := {data['singleton']}
theorem selector{m} :
    (scripts{m}.zipIdx.all fun (w,i) =>
      w.foldl (fun r j => r ^^^ columns{m}[j]!) 0 == 2^i) = true := by decide
"""
    for k in ['contact','high']:
        out+=f"theorem {k}{m} : matchTest actors{m} {pp(load[k])} = true := by decide\n"
out+='''theorem returnOverlap :
    ([(0,1),(0,3),(1,0),(1,3),(3,0),(3,1)] : List (Nat × Nat)).map
       (fun (x,y) => (x+7-y)%7) = [6,4,1,5,3,2] := by decide
theorem balancedRead : 11 - 9 = 2 ∧ 9*2 = 2*9 ∧ 2*4 ≤ 11 := by decide
theorem paidPhases : 6*3 = 18 ∧ 6*7 = 42 := by decide
theorem cover10 : (List.range 11).all (fun i => (List.range 11).all fun j =>
  (List.range 11).all fun k => decide (0 < i ∧ i < j ∧ j < k ∧ i+j+k ≤ 10 →
    i*j ≤ 10)) = true := by decide
'''
out+='end Price14\n'
path=Path('Price.lean')
if '--write' in sys.argv:path.write_text(out)
assert path.read_text()==out
