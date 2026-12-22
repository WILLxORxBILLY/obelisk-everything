import Mathlib.Logic.Equiv.Basic
namespace Changes
set_option autoImplicit false
variable {X : Type*}
open scoped Classical

def flip (D : X → X → Bool) (a b t : X) := xor (D a t) (D b t)
def rect (D : X → X → Bool) (a b c d : X) := xor (flip D a b c) (flip D a b d)
def switch (D : X → X → Bool) (s : X → Bool) (a b : X) := xor (D a b) (xor (s a) (s b))

private theorem telescope (x y z : Bool) : xor (xor x y) (xor y z) = xor x z := by
  cases x <;> cases y <;> cases z <;> decide

theorem path (D : X → X → Bool) (x y z t : X) :
    xor (flip D x y t) (flip D y z t) = flip D x z t := telescope _ _ _

theorem recover (D : X → X → Bool) (silent : ∀ t, D t t = false) (x t : X) :
    flip D x t t = D x t := by simp [flip, silent]

theorem diagonal (D : X → X → Bool) (silent : ∀ t, D t t = false)
    (symm : ∀ x y, D x y = D y x) (a b : X) : rect D a b a b = false := by
  simp only [rect,flip,silent,symm b a]
  cases D a b <;> decide

private theorem cancel (a b c d i j k l : Bool) :
    xor (xor (xor a (xor i k)) (xor b (xor j k)))
        (xor (xor c (xor i l)) (xor d (xor j l))) =
    xor (xor a b) (xor c d) := by decide +revert

private theorem solve (u v w a b c : Bool)
    (h : xor (xor u v) (xor w false) = xor (xor a b) (xor c false)) :
    a = xor u (xor (xor v b) (xor w c)) := by decide +revert

/-- All two-arm observations leave exactly a switching ambiguity. -/
theorem ambiguity (D E : X → X → Bool)
    (ds : ∀ x, D x x = false) (es : ∀ x, E x x = false)
    (dr : ∀ x y, D x y = D y x) (er : ∀ x y, E x y = E y x)
    (o : X) :
    (∀ x y z w, rect D x y z w = rect E x y z w) ↔
    ∃ s : X → Bool, E = switch D s := by
  constructor
  · intro h
    refine ⟨fun x => xor (D x o) (E x o),?_⟩
    funext x y
    have k := h x o y o
    simp only [rect,flip,dr o y,er o y,ds,es] at k
    unfold switch
    rw [Bool.xor_comm (xor (D x o) _) (xor (D y o) _)]
    exact solve _ _ _ _ _ _ k
  · rintro ⟨s,rfl⟩ x y z w
    exact (cancel (D x z) (D y z) (D x w) (D y w) (s x) (s y) (s z) (s w)).symm

/-- In a pure inequality model the edge answer is endpoint membership. -/
noncomputable def hit (a b t : X) := decide (t = a ∨ t = b)
noncomputable def edge (a b x y : X) := xor (hit a b x) (hit a b y)

theorem record (a b : X) (h : a ≠ b) (t : X) :
    flip (fun x y => decide (x ≠ y)) a b t = hit a b t := by
  by_cases u : t = a
  · subst t; simp [flip,hit,h.symm]
  by_cases v : t = b
  · subst t; simp [flip,hit,h]
  simp [flip,hit,u,v,Ne.symm u,Ne.symm v]

private theorem parity (a b c d : Bool) :
    xor a b = xor c d ↔ xor a c = xor b d := by decide +revert

/-- Every double-flip record identifies its support up to complementation. -/
theorem complement (a b c d o : X) :
    (∀ x y, edge a b x y = edge c d x y) ↔
    (∀ x, hit a b x = hit c d x) ∨ (∀ x, hit a b x ≠ hit c d x) := by
  constructor
  · intro h
    have k : ∀ x, xor (hit a b x) (hit c d x) = xor (hit a b o) (hit c d o) :=
      fun x => (parity _ _ _ _).mp (h x o)
    cases e : xor (hit a b o) (hit c d o)
    · left; intro x
      have j := (k x).trans e
      cases ha : hit a b x <;> cases hc : hit c d x <;> simp_all
    · right; intro x
      have j := (k x).trans e
      intro eq
      rw [eq,Bool.xor_self] at j
      contradiction
  · rintro (h|h) x y
    · simp only [edge,h]
    · apply (parity _ _ _ _).mpr
      have k : ∀ x, xor (hit a b x) (hit c d x) = true := by
        intro z
        have v := h z
        cases a' : hit a b z <;> cases b' : hit c d z <;> simp_all
      rw [k,k]

#print axioms path
#print axioms recover
#print axioms diagonal
#print axioms ambiguity
#print axioms record
#print axioms complement
end Changes
