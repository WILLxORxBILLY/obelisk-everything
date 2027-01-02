import Obelisk
import Obelisk.Readings.Continuations
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic.Linarith

namespace TriangleCover
/-- Constancy of one nonconstant word parity contradicts coverage. -/
theorem parity_obstruction {X W : Type} (read : X → W) (parity : W → Bool)
    (nontrivial : Function.Surjective parity)
    (recovers : ∃ d : {b // ∃ _ : X, () = b} → Bool,
      ∀ x : X, d ⟨(),x,rfl⟩ = parity (read x)) :
    ¬ Function.Surjective read := by
  intro sur
  have h := (Obelisk.recovery_iff_constant_on_fibres
    (fun _ : X => ()) (fun x => parity (read x))).mp recovers
  obtain ⟨u,hu⟩ := nontrivial true
  obtain ⟨v,hv⟩ := nontrivial false
  obtain ⟨x,rfl⟩ := sur u
  obtain ⟨y,rfl⟩ := sur v
  have e := h x y rfl
  simp [hu,hv] at e
open ObeliskSearch
theorem future {I P : Type} (E : I → P → Prop) (h : Irredundant E)
    (s t : P → Prop) (same : ∀ i, Hit (E i) s ↔ Hit (E i) t) :
    SameFuture E s t := (memory_iff h s t).mpr same
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms parity_obstruction
#print axioms future

/-- The zero set of a parity contains all binary sums of selected tests. -/
theorem transfer {X Y : Type} (add : Y → Y → Y) (lift : X → Y)
    (test : X → Prop) (q : Y → Bool)
    (linear : ∀ a b, q (add a b) = (q a ^^ q b))
    (zero : ∀ x, test x → q (lift x) = false)
    (spans : ∀ S : Y → Prop, (∀ x, test x → S (lift x)) →
      (∀ a b, S a → S b → S (add a b)) → ∀ x, S (lift x)) :
    ∀ x, q (lift x) = false := by
  apply spans (fun y => q y = false) zero
  intro a b ha hb
  simp only [linear, ha, hb, Bool.false_xor]

/-- Every singular vector lies in a self-orthogonal anchor if
its translates by anchor vectors are singular and the anchor is self-dual. -/
theorem confinement {Y : Type} (add : Y → Y → Y) (q : Y → Bool)
    (anchor image : Y → Prop)
    (inc : ∀ x, anchor x → image x)
    (closed : ∀ x y, image x → image y → image (add x y))
    (singular : ∀ x, image x → q x = false)
    (self : ∀ x, (∀ y, anchor y → (q (add x y) ^^ q x ^^ q y) = false) → anchor x) :
    ∀ x, image x → anchor x := by
  intro x hx
  apply self
  intro y hy
  simp [singular _ hx, singular _ (inc y hy), singular _ (closed x y hx (inc y hy))]

theorem pairBound (n : ℕ) (h : 16*n*n ≤ 11*(n*n+3*n)) : n ≤ 6 := by
  by_contra! hn
  have : 0 < (5*n - 33)*n := Nat.mul_pos (by omega) (by omega)
  rw [Nat.sub_mul] at this
  nlinarith

theorem overlap (affine escape : ℕ) (count : affine + escape = 330)
    (h : affine ≤ 8) : 322 ≤ escape := by omega

theorem fullRank (deficient full incidence : ℕ) (count : deficient + full = 330)
    (doubleCount : 28*deficient = incidence) (cap : incidence ≤ 6174) :
    110 ≤ full := by omega

#print axioms transfer
#print axioms confinement
#print axioms pairBound
#print axioms overlap
#print axioms fullRank

/-- Two three-dimensional kernels share at least three dimensions in the
only surviving intersection type, hence exhaust the three common axes. -/
theorem twoCharts (k shared width : ℕ)
    (cases : (k=0 ∧ shared=0 ∧ width=30) ∨ (k=1 ∧ shared=0 ∧ width=28) ∨
             (k=2 ∧ shared=1 ∧ width=30) ∨ (k=3 ∧ shared=3 ∧ width=30))
    (room : 6 + width ≤ 33 + shared) : k=3 ∧ shared=3 := by omega

/-- A common physical direction with three nonzero evaluations
cannot be realized by a test omitting at least one of those edges. -/
theorem missed {X Y : Type} (test : X → Prop) (eval : X → Y)
    (a b c : Y → Bool)
    (omits : ∀ x, test x → a (eval x) = false ∨ b (eval x) = false ∨ c (eval x) = false)
    (y : Y) (h : a y = true ∧ b y = true ∧ c y = true) :
    ¬ ∃ x, test x ∧ eval x = y := by
  rintro ⟨x,hx,rfl⟩
  have e := omits x hx
  simp [h.1,h.2.1,h.2.2] at e

theorem uncovered (affine escape : ℕ) (count : affine + escape = 330)
    (h : affine ≤ 1) : 329 ≤ escape := by omega
#print axioms twoCharts
#print axioms missed
#print axioms uncovered
end TriangleCover
