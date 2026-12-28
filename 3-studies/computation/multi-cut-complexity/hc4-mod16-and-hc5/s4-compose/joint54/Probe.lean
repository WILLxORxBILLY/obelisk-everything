import Obelisk
import ObeliskV6.Analysis.Substrate.RadicalFlags

namespace Joint54
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.BinarySign.crossing_eq_and
abbrev K := ZMod 2

theorem oneBit : (¬ ∃ d : Unit → Bool, ∀ x : Bool, d () = x) ∧
    (∃ d : Bool → Bool, ∀ x : Bool, d x = x) := by
  constructor
  · rintro ⟨d,h⟩
    have e := (Obelisk.recovery_iff_constant_on_fibres (fun _ : Bool => ()) id).mp
      ⟨fun y => d y.val, h⟩
    exact Bool.false_ne_true (e false true rfl)
  · exact ⟨id, fun _ => rfl⟩
#print axioms oneBit

theorem product (a b : Bool) : Obelisk.BinarySign.crossing a b = (a && b) :=
  Obelisk.BinarySign.crossing_eq_and a b
#print axioms product

variable {n : Type} [Fintype n] [DecidableEq n]
abbrev Mat (n : Type) := Matrix n n K

theorem traceChange (P Q X Y Z : Mat n) (h : P * Q = 1) :
    Matrix.trace ((Q * X * P) * (Q * Y * P) * (Q * Z * P)) =
    Matrix.trace (X * Y * Z) := by
  have step (A B : Mat n) : Q * A * P * (Q * B * P) = Q * (A * B) * P := by
    simp only [← Matrix.mul_assoc]
    rw [Matrix.mul_assoc (Q * A) P Q, h, Matrix.mul_one]
  rw [step, step, Matrix.trace_mul_cycle, ← Matrix.mul_assoc, h, Matrix.one_mul]
#print axioms traceChange

theorem inhabitedTrace : ∃ P Q : Mat (Fin 32), P * Q = 1 ∧ P ≠ 0 :=
  ⟨1, 1, one_mul _, one_ne_zero⟩
#print axioms inhabitedTrace

theorem correction {V : Type} [AddCommMonoid V] [Module K V]
    (g : V →ₗ[K] V →ₗ[K] K) (a b u v : V)
    (h₁ : g a v = 0) (h₂ : g u b = 0) (h₃ : g u v = 0) :
    g (a+u) (b+v) = g a b := by
  simp [map_add,h₁,h₂,h₃]
#print axioms correction

theorem correctionExample :
    ∃ a b u v : K, a*v = 0 ∧ u*b = 0 ∧ u*v = 0 ∧ a*b = 1 :=
  ⟨1,1,0,0, by simp⟩
#print axioms correctionExample

def poly (a : K) (d : n → K) (c : n → n → K) (u : n → K) :=
  a + (∑ i, d i * u i) + ∑ i, ∑ j, c i j * u i * u j

omit [DecidableEq n] in
theorem block (a b : K) (d e : n → K) (c : n → n → K)
    (lt : LinearOrder n) (h : a ≠ b) (eq : ∀ i, d i = e i)
    (sy : ∀ i j, c i j = c j i) (diag : ∀ i, c i i = 0)
    (u : n → K) : poly a d c u ≠ (b + ∑ i, e i * u i) := by
  let F (i j : n) := c i j * u i * u j
  let G (i j : n) := if i < j then F i j else 0
  have he (i j : n) : F i j = G i j + G j i := by
    rcases lt_trichotomy i j with hij|hij|hij
    · simp [G,hij,not_lt.mpr hij.le]
    · subst j
      simp [F,G,diag]
    · simp [G,hij,not_lt.mpr hij.le,F,sy i j,mul_right_comm]
  have zero : (∑ i, ∑ j, F i j) = 0 := by
    simp only [he,Finset.sum_add_distrib]
    rw [Finset.sum_comm (f := fun i j => G j i)]
    exact (show ∀ z : K, z+z=0 from by decide) _
  change a + _ + (∑ i, ∑ j, F i j) ≠ _
  rw [zero,add_zero,funext eq]
  exact fun x => h (add_right_cancel x)
#print axioms block

theorem sampleBlock : ∃ (a b : K) (d e : Fin 2 → K) (c : Fin 2 → Fin 2 → K),
    a ≠ b ∧ (∀ i, d i = e i) ∧ (∀ i j, c i j = c j i) ∧ (∀ i, c i i = 0) ∧ c 0 1 = 1 := by
  refine ⟨0,1,fun _ => 1,fun _ => 1,fun i j => if i = j then 0 else 1,?_⟩
  decide
#print axioms sampleBlock

theorem affineProduct (a b x y : Bool) :
    ((a ^^ x) && (b ^^ y)) = (((a && b) ^^ (a && y)) ^^ (x && b)) ^^ (x && y) := by
  cases a <;> cases b <;> cases x <;> cases y <;> decide
#print axioms affineProduct
theorem sharedDirection (a b x : Bool) :
    ((a ^^ x) && (b ^^ x)) = ((a && b) ^^ ((a ^^ b) && x)) ^^ x := by
  cases a <;> cases b <;> cases x <;> decide
#print axioms sharedDirection
theorem isoTransfer {V W : Type} (f : V → W) (sur : Function.Surjective f)
    (T : V → V → V → K) (S : W → W → W → K)
    (h : ∀ x y z, S (f x) (f y) (f z) = T x y z) (x : V) :
    (∀ y z, S (f x) y z = 0) ↔ ∀ y z, T x y z = 0 := by
  constructor
  · intro e y z
    rw [← h,e]
  · intro e y z
    obtain ⟨a,rfl⟩ := sur y
    obtain ⟨b,rfl⟩ := sur z
    rw [h,e]
#print axioms isoTransfer
theorem sampleTransfer : ∃ f : K → K, Function.Surjective f ∧
    ∀ x y z, f x * f y * f z = x*y*z :=
  ⟨id,Function.surjective_id,fun _ _ _ => rfl⟩
#print axioms sampleTransfer
end Joint54
