import Mathlib.Algebra.Module.LinearMap.End
import Join
import ObeliskV6.Bridges.SignedWords

/-!
# The interface from an arbitrary process to the existing eight signed words

The carrier of the word evaluation only needs multiplication, unit and a
distributive involutive sign. No additive, ordered or metric structure is used
in the universal property. The final application uses the front end's
specific free integer module construction.
-/
namespace AxiomBackend.Words
open ObeliskV6.Forms.HarmonicQuadruple (Word wX wZ wXZ)
open ObeliskV6.Bridges.SignedWords (W omega toBool lift_mul)

def minus : Word := ⟨true,false,false⟩

section Eval
variable {R : Type*} [Monoid R] [HasDistribNeg R] (X Z : R)

def eval (a : Word) : R :=
  let t := (if a.i then X else 1) * (if a.j then Z else 1)
  if a.s then -t else t

def Laws : Prop := X * X = 1 ∧ Z * Z = 1 ∧ X * Z = -(Z * X)

def Multiplies : Prop := ∀ a b : Word,
  eval X Z (a.mul b) = eval X Z a * eval X Z b

@[simp] theorem unit : eval X Z Word.one = 1 := by simp [eval, Word.one]
@[simp] theorem sign : eval X Z minus = -1 := by simp [eval, minus]
@[simp] theorem first : eval X Z wX = X := by simp [eval, wX]
@[simp] theorem second : eval X Z wZ = Z := by simp [eval, wZ]

theorem exact_laws : Multiplies X Z ↔ Laws X Z := by
  constructor
  · intro f
    have a := f wX wX
    have b := f wZ wZ
    have c := f wZ wX
    simp [eval, Word.mul, wX, wZ] at a b c
    exact ⟨a.symm, b.symm, by rw [← c, neg_neg]⟩
  · rintro ⟨a,b,c⟩ ⟨_|_, _|_, _|_⟩ ⟨_|_, _|_, _|_⟩ <;>
      simp only [eval, Word.mul, Bool.xor_false,
        Bool.xor_true, Bool.not_false, Bool.not_true, Bool.and_true, Bool.and_false,
        Bool.false_eq_true, ↓reduceIte, mul_neg, neg_mul, neg_neg, one_mul, mul_one,
        mul_assoc, a, b, show Z * X = -(X * Z) by rw [c, neg_neg],
        show X * (X * Z) = Z by rw [← mul_assoc, a, one_mul],
        show Z * (X * Z) = -X by rw [← mul_assoc, show Z * X = -(X * Z) by
          rw [c, neg_neg], neg_mul, mul_assoc, b, mul_one]]

theorem quarter (h : Laws X Z) : (X * Z) * (X * Z) = -1 := by
  have f := (exact_laws X Z).mpr h
  have t := f wX wZ
  rw [first, second] at t
  rw [← t, ← f]
  exact sign X Z

/-- This uses the repository's exact W, bit order and cocycle. -/
theorem multiplier (h : Laws X Z) (a b : ObeliskV6.Cocycles.Z2xZ2.G) :
    eval X Z (W a) * eval X Z (W b) =
      eval X Z ⟨toBool (omega a b), (ObeliskV6.Cocycles.Z2xZ2.add a b).2,
        (ObeliskV6.Cocycles.Z2xZ2.add a b).1⟩ := by
  rw [← (exact_laws X Z).mpr h, lift_mul]

/-- A noncentral word has a commutator equal to the central minus sign. -/
theorem test (a : Word) : a = Word.one ∨ a = minus ∨
    ∃ b : Word, ((a.mul b).mul a.inv).mul b.inv = minus := by
  obtain ⟨_|_, _|_, _|_⟩ := a <;>
    first | exact .inl rfl | exact .inr (.inl rfl)
          | exact .inr (.inr ⟨wX,rfl⟩) | exact .inr (.inr ⟨wZ,rfl⟩)

theorem faithful (h : Laws X Z) :
    Function.Injective (eval X Z) ↔ (1 : R) ≠ -1 := by
  have f := (exact_laws X Z).mpr h
  obtain ⟨assoc, u, inv⟩ := ObeliskV6.Forms.HarmonicQuadruple.word_group
  constructor
  · intro i e
    exact (by decide : Word.one ≠ minus) (i (by rw [unit, sign]; exact e))
  · intro ne a b e
    have kernel : ∀ w, eval X Z w = 1 → w = Word.one := by
      intro w hw
      have hi : eval X Z w.inv = 1 := by
        have t := f w w.inv
        rwa [(inv w).1, unit, hw, one_mul, eq_comm] at t
      rcases test w with ok | rfl | ⟨v, hv⟩
      · exact ok
      · exact (ne (hw.symm.trans (sign X Z))).elim
      · apply False.elim
        apply ne
        have t := congrArg (eval X Z) hv
        rwa [f, f, f, hw, hi, one_mul, mul_one, ← f, (inv v).1, unit, sign] at t
    have k := kernel (a.mul b.inv) (by rw [f, e, ← f, (inv b).1, unit])
    have s := congrArg (fun w : Word => w.mul b) k
    simpa only [assoc, (inv b).2, (u a).2, (u b).1] using s

theorem order_matters (h : Laws X Z) :
    Function.Injective (eval X Z) ↔ X * Z ≠ Z * X := by
  have f := (exact_laws X Z).mpr h
  constructor
  · intro i e
    apply (by decide : wX.mul wZ ≠ wZ.mul wX)
    exact i (by rw [f, f, first, second, e])
  · intro ne
    apply (faithful X Z h).mpr
    intro e
    apply ne
    calc X * Z = -(Z * X) := h.2.2
         _ = (-1 : R) * (Z * X) := by rw [neg_mul, one_mul]
         _ = Z * X := by rw [← e, one_mul]

end Eval

/-- Three independent equations even with a noncollapsed sign. -/
theorem omit_X : ∃ x z : ℤ, x*x ≠ 1 ∧ z*z = 1 ∧ x*z = -(z*x) :=
  ⟨0,1,by decide⟩
theorem omit_Z : ∃ x z : ℤ, x*x = 1 ∧ z*z ≠ 1 ∧ x*z = -(z*x) :=
  ⟨1,0,by decide⟩
theorem omit_sign : ∃ x z : ℤ, x*x = 1 ∧ z*z = 1 ∧ x*z ≠ -(z*x) :=
  ⟨1,1,by decide⟩

open OneLaw.Graded
noncomputable section

-- Use the same multiplication instance for the monoid and its sign.
local instance endSign {M : Type*} [AddCommGroup M] [Module ℤ M] :
    @HasDistribNeg (Module.End ℤ M) (inferInstance : Monoid (Module.End ℤ M)).toMul :=
  (inferInstance : HasDistribNeg (Module.End ℤ M))

variable {A : Type*} (s : A → A)

abbrev Xs := Layer.swap (Process.extend s ℤ)
abbrev Zs := Layer.contrast (Process.extend s ℤ)

theorem laws_from_process : Laws (Xs s) (Zs s) := by
  obtain ⟨a,b,c,_⟩ := Layer.pair_laws (Process.extend s ℤ)
  exact ⟨(pow_two _).symm.trans a, (pow_two _).symm.trans b, c⟩

/-- All words compose for every self-map. The front-end condition is exactly
    what makes the eight existing Obelisk words distinguishable. -/
theorem process_iff :
    Multiplies (Xs s) (Zs s) ∧
    (Function.Injective (eval (Xs s) (Zs s)) ↔ Process.collision s) :=
  ⟨(exact_laws _ _).mpr (laws_from_process s),
   (order_matters _ _ (laws_from_process s)).trans (Process.order_iff s ℤ)⟩

theorem setpoints :
    let s := OneLaw.Setpoints.step (S := Rat)
    Multiplies (Xs s) (Zs s) ∧ Function.Injective (eval (Xs s) (Zs s)) :=
  ⟨(process_iff _).1, (process_iff _).2.mpr OneLaw.Setpoints.witness⟩

end
#print axioms exact_laws
#print axioms quarter
#print axioms multiplier
#print axioms faithful
#print axioms order_matters
#print axioms omit_X
#print axioms omit_Z
#print axioms omit_sign
#print axioms process_iff
#print axioms setpoints
end AxiomBackend.Words
