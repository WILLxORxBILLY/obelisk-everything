import Obelisk.Readings.PortAxiom
import Obelisk.Readings.BinarySign
import ObeliskV6.Bridges.UnaryOther

/-! The choice is a marked pair of distinct ports, a third port off the pair,
and the rational grading at the first endpoint. The complementary exchange
acts on the pair. The exchange indexed by the pair itself fixes both ports.
The scalar i^p stays in Fin 4 alongside the rational matrix X^x Z^z. -/

namespace ObeliskV6.Bridges.PortRestriction
open Obelisk Obelisk.One OneLaw Obelisk.BinarySign
open ObeliskV6.Bridges.FormBoundary ObeliskV6.Forms.HarmonicQuadruple
variable {P : Type} {H : Op P} {a b e : P}

abbrev Ends (a b : P) := {x : P // x = a ∨ x = b}

theorem restriction (h : Axiom H) (ab : a ≠ b) (ae : a ≠ e) (be : b ≠ e) :
    (∀ x : Ends a b, s H a b x.val = x.val) ∧
    ∃ f : Ends a b → Ends a b, (∀ x, (f x).val = s H e (s H a b e) x.val) ∧
      OneLaw.Sentence f ∧ OneOther.Law f ∧
      ∀ (Θ : Type) (p : Pt Rat Θ) (u v : Rat), Reads p u v →
        (IsCell p ↔ 0 ≤ p.h ∧ p.h < 1 ∧
          det (matrixOf f ⟨a,.inl rfl⟩ (residual f ⟨a,.inl rfl⟩ u v p.h)) ≤ 0 ∧ StateOK u v) := by
  classical
  obtain ⟨_,_,_,_,ha,hb,_⟩ := h.fourth a b e ab ae be
  let f : Ends a b → Ends a b := fun x =>
    if x.val = a then ⟨b,.inr rfl⟩ else ⟨a,.inl rfl⟩
  have law : OneLaw.Law f := by
    rintro ⟨x,hx⟩ ⟨y,hy⟩
    rcases hx with rfl|rfl <;> rcases hy with rfl|rfl <;>
      simp [f, Subtype.ext_iff, ab, Ne.symm ab]
  refine ⟨fun x => (((axiom_iff H).mp h |>.exchange (of_triple ab ae be)).fixed a b ab x.val).mpr x.property,
    f, ?_, (sentence_iff f).mpr ⟨⟨⟨a,.inl rfl⟩⟩,law⟩,law,fun _ p u v => cell f law _ p u v⟩
  rintro ⟨x,hx⟩
  rcases hx with rfl|rfl <;> simp [f, Ne.symm ab,ha,hb]

noncomputable def matrix (w : SignedWord 1) : Fin 4 × M2 Rat :=
  (w.p, (if w.x 0 then toRat X else M2.one).mul (if w.z 0 then toRat Z else M2.one))

theorem unary {B : Type} {f : B → B} (h : OneOther.Law f) (a : B) (w : SignedWord 1) :
    matrix w = (w.p,
      (if w.x 0 then matrixOf f a (shift f) else M2.one).mul
        (if w.z 0 then matrixOf f a (grade a) else M2.one)) := by
  rw [(pair f h a).1, (pair f h a).2]
  rfl

/-- The projective cocycle is exactly the real matrix multiplication sign. -/
theorem multiply (v w : SignedWord 1) :
    (matrix (BinarySign.Word.mul v w)).1 = v.p + w.p + phase (v.z 0 && w.x 0) ∧
    (matrix v).2.mul (matrix w).2 =
      if v.z 0 && w.x 0 then (matrix (BinarySign.Word.mul v w)).2.neg else (matrix (BinarySign.Word.mul v w)).2 := by
  constructor
  · simp [matrix, BinarySign.Word.mul, dot, crossing_eq_and]
  · cases i : v.x 0 <;> cases j : v.z 0 <;> cases k : w.x 0 <;> cases l : w.z 0 <;>
      simp [matrix, BinarySign.Word.mul, BinarySign.xor, i,j,k,l] <;> decide +kernel

theorem unary_witness :
    OneOther.Law Bool.not ∧
    matrixOf Bool.not false (shift Bool.not) = toRat X ∧
    matrixOf Bool.not false (grade false) = toRat Z := by
  have law : OneOther.Law Bool.not := by unfold OneOther.Law; decide +kernel
  exact ⟨law,(pair Bool.not law false).1,(pair Bool.not law false).2⟩

end ObeliskV6.Bridges.PortRestriction
