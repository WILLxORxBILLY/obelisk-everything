import Std
namespace Square
-- The only bilinear facts used are alternation, additivity and symmetry.
structure Form (V : Type) where
  add : V → V → V
  b : V → V → Bool
  bil : ∀ u v w, b u (add v w) = (b u v ^^ b u w)
  sym : ∀ u v, b u v = b v u
  alt : ∀ u, b u u = false
variable {V : Type}
theorem synth (J : Form V) (a c x p : V)
    (ha : J.b x a = true) (hc : J.b x c = true)
    (h : J.b a c = false) (pa : J.b p a = true)
    (pc : J.b p c = false) :
    let q := J.add p a
    let r := J.add x p
    let s := J.add r c
    J.b p q = true ∧ J.b r s = true ∧ J.b p r = J.b p x ∧
    J.b p s = J.b p x ∧ J.b q r = J.b p x ∧ J.b q s = J.b p x := by
  have ax := J.sym a x
  have cx := J.sym c x
  have ap := J.sym a p
  have cp := J.sym c p
  have qp := J.sym (J.add p a) p
  have qx := J.sym (J.add p a) x
  have qc := J.sym (J.add p a) c
  have ca := J.sym c a
  have rc := J.sym (J.add x p) c
  have rx := J.sym (J.add x p) x
  have rp := J.sym (J.add x p) p
  have xp := J.sym x p
  simp only [J.bil, J.alt] at *
  cases h0 : J.b p x <;> grind

theorem orient (J : Form V) (x t a : V)
    (hit : J.b x a = true) :
    J.b x (J.add t a) = !(J.b x t) := by
  rw [J.bil,hit]
  cases J.b x t <;> rfl

inductive Made (J : Form V) (seed : V → Prop) : V → Prop where
  | base (x) : seed x → Made J seed x
  | join (x y) : Made J seed x → Made J seed y → Made J seed (J.add x y)
theorem barrier (J : Form V) (seed : V → Prop) (a c : V)
    (h : ∀ x, seed x → J.b a x = J.b c x)
    (x : V) (hx : Made J seed x) : J.b a x = J.b c x := by
  induction hx with
  | base x s => exact h x s
  | join x y _ _ i j => rw [J.bil,J.bil,i,j]

-- One edge colour and either actual side reveal the whole pair.
theorem recover (a b : Bool) :
    (a ^^ b ^^ b = a) ∧ (a ^^ (a ^^ b) = b) := by cases a <;> cases b <;> decide

-- A cross matrix can be absorbed by row and column flips iff even.
theorem mask (a b c d : Bool) :
    (∃ x y z w : Bool, a=(x ^^ z) ∧ b=(x ^^ w) ∧ c=(y ^^ z) ∧ d=(y ^^ w)) ↔
      (a ^^ b ^^ c ^^ d) = false := by
  constructor
  · rintro ⟨x,y,z,w,rfl,rfl,rfl,rfl⟩
    cases x <;> cases y <;> cases z <;> cases w <;> decide
  · intro h
    refine ⟨false,a ^^ c,a,b,?_⟩
    cases a <;> cases b <;> cases c <;> cases d <;> simp_all

theorem crossings :
    7^14 ≤ 9*6^14 ∧ 7^15 > 9*6^15 ∧ 4^14 > 9*3^14 ∧
    31^14 ≤ 81*23^14 ∧ 31^15 > 81*23^15 ∧
    427^27 ≤ 81*363^27 ∧ 427^28 > 81*363^28 := by decide
#print axioms synth
#print axioms orient
#print axioms barrier
#print axioms recover
#print axioms mask
#print axioms crossings
end Square
