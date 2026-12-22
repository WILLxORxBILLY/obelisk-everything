import DualitySelection

/-! Coefficient support for ordered sums of paths of arbitrary finite
width. Each wire carries one of the two eigenvalue signs of the
half-turn. Coefficients can vary arbitrarily at a fixed sign word.
This over-approximates numerical realizability by a fixed set of gates. -/
namespace Duality
open Halfway
open Junction (Arrow Obj halfTurn)

inductive Path : List Bool → List Bool → Rat → Prop
  | zero (u v) : Path u v 0
  | fixed (u r) : Path u u r
  | cup (b r) : Path [] [b,b] r
  | cap (b r) : Path [b,b] [] r
  | parallel {u v s t a b} : Path u v a → Path s t b → Path (u++s) (v++t) (a*b)
  | serial {u v w a b} : Path u v a → Path v w b → Path u w (a*b)
  | sum {u v a b} : Path u v a → Path u v b → Path u v (a+b)

def charge : List Bool → Int → Int
  | [],z => z
  | b::u,z => (if b then 1 else 0) - charge u z

theorem catCharge (u v : List Bool) (z : Int) :
    charge (u++v) z = charge u (charge v z) := by
  induction u with
  | nil => rfl
  | cons b u ih => simp only [List.cons_append,charge,ih]

theorem conserved {u v : List Bool} {r : Rat} (p : Path u v r) :
    r = 0 ∨ ∀ z, charge u z = charge v z := by
  induction p with
  | zero => exact .inl rfl
  | fixed => exact .inr fun _ => rfl
  | cup | cap => right; intro z; simp only [charge]; omega
  | parallel _ _ h k =>
    rcases h with h|h
    · left; rw [h]; grind
    rcases k with k|k
    · left; rw [k]; grind
    right; intro z; rw [catCharge,catCharge,h,k]
  | serial _ _ h k =>
    rcases h with h|h
    · left; rw [h]; grind
    rcases k with k|k
    · left; rw [k]; grind
    exact .inr fun z => (h z).trans (k z)
  | sum _ _ h k => grind

theorem endpoints (a b c d : Bool) (r : Rat) :
    Path [a,b] [c,d] r ↔ r = 0 ∨ (a = c ∧ b = d) ∨ (a = b ∧ c = d) := by
  constructor
  · intro p
    rcases conserved p with h|h
    · exact .inl h
    have e := h 0
    cases a <;> cases b <;> cases c <;> cases d <;> simp [charge] at e ⊢
  · rintro (h|⟨rfl,rfl⟩|⟨rfl,rfl⟩)
    · rw [h]; exact .zero _ _
    · exact .fixed _ _
    · simpa using (Path.serial (.cap _ r) (.cup _ 1) : Path [a,a] [c,c] (r*1))

def sgn (b : Bool) : Rat := if b then -1 else 1
def cut (a b : Bool) (v : PairVec) : PairVec := fun i j =>
  (v i j + sgn a * v (halfTurn i) j + sgn b * v i (halfTurn j) +
    sgn a * sgn b * v (halfTurn i) (halfTurn j)) / 4

theorem cutWeights (a b : Bool) (v : PairVec) : weights (sgn a) (sgn b) (cut a b v) := by
  cases a <;> cases b <;> constructor <;> intro i j <;>
    simp only [cut,sgn,(changes i).2,(changes j).2] <;> simp <;> grind

theorem partition (v : PairVec) (i j : I) :
    cut false false v i j + cut false true v i j +
    cut true false v i j + cut true true v i j = v i j := by
  simp [cut,sgn] <;> grind

def Ordered (g : Map2) :=
  ∀ a b v, weights (sgn a) (sgn b) v → ∀ c d i j,
    Path [a,b] [c,d] (cut c d (g v) i j)

def KeepsMixed (g : Map2) :=
  ∀ a b, a ≠ b → ∀ v, weights (sgn a) (sgn b) v → weights (sgn a) (sgn b) (g v)

theorem necessary {g : Map2} (h : Ordered g) : KeepsMixed g := by
  · intro a b n v t
    have e (i j : I) := partition (g v) i j
    have p (c d : Bool) (k : ¬ (a = c ∧ b = d)) (i j : I) : cut c d (g v) i j = 0 := by
      have w := (endpoints a b c d _).mp (h a b v t c d i j)
      grind
    have eq : cut a b (g v) = g v := by
      funext i j
      have u := e i j
      cases a <;> cases b <;> first | exact (n rfl).elim | skip
      · rw [p false false (by decide),p true false (by decide),p true true (by decide)] at u
        grind
      · rw [p false false (by decide),p false true (by decide),p true true (by decide)] at u
        grind
    have w := cutWeights a b (g v)
    rw [eq] at w
    exact w

theorem supportedProgram {F : Obj} {p : Arrow} {g : Map2} {C : Prop}
    (e : Cross.Hom F F p) (n0 : ¬ odd p) (m : Can p C False g) : Ordered g := by
  · intro a b v t c d i j
    rw [endpoints]
    by_cases n : a = b
    · by_cases k : c = d
      · exact .inr (.inr ⟨n,k⟩)
      subst b
      have fixed : central v = v := by
        funext x y
        change v (halfTurn x) (halfTurn y) = _
        rw [t.1,t.2]
        cases a <;> simp [sgn] <;> grind
      have w := invariant e m v
      rw [fixed] at w
      have l : g v i j = g v (halfTurn i) (halfTurn j) := congrFun (congrFun w i) j
      have r : g v (halfTurn i) j = g v i (halfTurn j) := by
        have q : g v (halfTurn i) j = g v (halfTurn (halfTurn i)) (halfTurn j) :=
          congrFun (congrFun w (halfTurn i)) j
        rwa [(changes i).2] at q
      left
      cases c <;> cases d <;> simp [cut,sgn] <;> grind
    have s := keeps t m e n0 (by intros; cases a <;> cases b <;> simp [sgn] <;> grind)
      (fun f => f.elim)
    by_cases u : a = c ∧ b = d
    · exact .inr (.inl u)
    left
    simp only [cut,s.1,s.2]
    cases a <;> cases b <;> cases c <;> cases d <;> simp [sgn] <;> grind

theorem anyWidth {g : Map2} (a : Adds g) (h : Ordered g) (k : Kraus g) :
    3 * wins g ≤ 2 * seen g :=
  ceiling a ⟨necessary h false true (by decide) pm types.1,
    necessary h true false (by decide) mp types.2⟩ k

end Duality
#print axioms Duality.catCharge
#print axioms Duality.conserved
#print axioms Duality.endpoints
#print axioms Duality.cutWeights
#print axioms Duality.partition
#print axioms Duality.necessary
#print axioms Duality.supportedProgram
#print axioms Duality.anyWidth
