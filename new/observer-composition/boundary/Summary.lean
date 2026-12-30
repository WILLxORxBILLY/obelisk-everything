import Std
/- Abstract only what the total produce operation supplies. No finiteness,
   probability, retention or scheduling. X is the space of distinguishable
   rows, I the original comparison labels. -/
namespace Summary
structure Law (X I : Type) where
  zero : X
  step : I → X → X
  hit : I → X → Bool
  separate : ∀ x y, (∀ i, hit i x = hit i y) → x = y
  stop : ∀ i, step i zero = zero
  miss : ∀ i x, hit i x = false → step i x = zero
  back : ∀ i x, hit i x = true → step i (step i x) = x

variable {X I Z : Type} (L : Law X I) (R : X → Z)
def Stable := ∀ x y, R x = R y → ∀ i, R (L.step i x) = R (L.step i y)
def Lost (x : X) := R x = R L.zero

theorem collision (s : Stable L R) (x y : X) (d : x ≠ y) (e : R x = R y) :
    Lost L R x ∧ Lost L R y := by
  suffices a : R x = R L.zero from ⟨a,e.symm.trans a⟩
  apply Classical.byContradiction
  intro h
  apply d
  apply L.separate
  intro i
  have g := s _ _ (s x y e i) i
  cases a : L.hit i x <;> cases b : L.hit i y
  · rfl
  · rw [L.miss _ _ a, L.stop, L.back _ _ b] at g
    exact False.elim (h (e.trans g.symm))
  · rw [L.back _ _ a, L.miss _ _ b, L.stop] at g
    exact False.elim (h g)
  · rfl

theorem classification : Stable L R ↔
    (∀ x y, R x = R y → x = y ∨ (Lost L R x ∧ Lost L R y)) ∧
    (∀ i x, L.hit i x = true → (Lost L R x ↔ Lost L R (L.step i x))) := by
  constructor
  · intro s
    constructor
    · intro x y e
      by_cases d : x = y
      · exact Or.inl d
      · exact Or.inr (collision L R s x y d e)
    · intro i x h
      have f (z : X) (e : Lost L R z) : Lost L R (L.step i z) := by
        unfold Lost
        rw [s z _ e i, L.stop]
      exact ⟨f x, fun e => by simpa only [L.back i x h] using f _ e⟩
  · rintro ⟨q,g⟩ x y e i
    rcases q x y e with d|⟨a,b⟩
    · rw [d]
    · have f (z : X) (p : Lost L R z) : R (L.step i z) = R L.zero := by
        cases h : L.hit i z with
        | true => exact (g i z h).mp p
        | false => rw [L.miss _ _ h]
      exact (f _ a).trans (f _ b).symm

-- A direct single-word filter. 'pass' means all tests hit along this path.
def run (x : X) : List I → X
  | [] => x
  | i::w => run (L.step i x) w
def pass (x : X) : List I → Prop
  | [] => True
  | i::w => L.hit i x = true ∧ pass (L.step i x) w

theorem zeroRun (w : List I) : run L L.zero w = L.zero := by
  induction w with
  | nil => rfl
  | cons i w ih => simp only [run,L.stop,ih]

theorem kill {x : X} {w : List I} (h : ¬pass L x w) : run L x w = L.zero := by
  induction w generalizing x with
  | nil => exact False.elim (h trivial)
  | cons i w ih =>
    cases a : L.hit i x with
    | false => simp only [run,L.miss _ _ a,zeroRun]
    | true => exact ih (fun e => h ⟨a,e⟩)

theorem sameHits (transport : ∀ i x y, L.hit i x = true → L.hit i y = true →
      ∀ j, (L.hit j (L.step i x) = L.hit j (L.step i y) ↔ L.hit j x = L.hit j y))
    (x y : X) (w : List I) (h : pass L x w) :
    pass L y w ↔ ∀ j ∈ w, L.hit j x = L.hit j y := by
  induction w generalizing x y with
  | nil => simp [pass]
  | cons i w ih =>
    obtain ⟨a,b⟩ := h
    constructor
    · rintro ⟨c,d⟩ j hj
      rcases List.mem_cons.mp hj with rfl|m
      · exact a.trans c.symm
      · exact (transport i x y a c j).mp ((ih _ _ b).mp d j m)
    · intro e
      have c := (e i (by simp)).symm.trans a
      exact ⟨c,(ih _ _ b).mpr (fun j hj =>
        (transport i x y a c j).mpr (e j (List.mem_cons_of_mem _ hj)))⟩
end Summary
#print axioms Summary.collision
#print axioms Summary.classification
#print axioms Summary.zeroRun
#print axioms Summary.kill
#print axioms Summary.sameHits

namespace Summary
variable {I : Type} (D : I → I → Bool)
def production (i : I) (x : I → Bool) : I → Bool :=
  if x i then fun j => xor (x j) (D i j) else fun _ => false

-- F8 with one primitive actor in the total 'produce' slot. This law even
-- works on the larger set of all answer strings, restricted in the report
-- to those that are actually attainable.
def rows (diag : ∀ i, D i i = false) : Law (I → Bool) I where
  zero _ := false
  step := production D
  hit i x := x i
  separate _ _ e := funext e
  stop _ := rfl
  miss _ _ h := by simp [production,h]
  back i x h := by
    funext j
    simp [production,h,diag]

theorem transport (i : I) (x y : I → Bool) (a : x i = true) (b : y i = true)
    (j : I) : production D i x j = production D i y j ↔ x j = y j := by
  simp [production,a,b]
end Summary
#print axioms Summary.rows
#print axioms Summary.transport
