import Obelisk.Readings.OneOther
import ObeliskV6.Forms.PortCrossRatio
import ObeliskV6.Bridges.FormBoundary

/-! The choice of an inhabited unary alternative and rational sign grading gives an exchange model for the port and remainder forms. -/

/-!
One underlying sort B, one unary symbol s. The only premise about s is Law.
The ordinary convention is that a sort is inhabited. Sentence includes
inhabitation in a single formula when empty sorts are allowed.
All vector spaces and functions below are constructions in the ambient mathematics.
-/
namespace OneLaw

variable {B : Type} (s : B → B)

def Law : Prop := ∀ x y, s x = y ↔ x ≠ y

def Sentence : Prop := ∃ a, ∀ x y, s x = y ↔ (x = a ↔ y ≠ a)

theorem moves (h : Law s) (a : B) : s a ≠ a := fun e => (h a a).mp e rfl

theorem exhaust (h : Law s) (a b : B) : b = a ∨ b = s a := by
  by_cases e : b = a
  · exact .inl e
  · exact .inr ((h a b).mpr (Ne.symm e)).symm

theorem twice (h : Law s) (a : B) : s (s a) = a := (h _ _).mpr (moves s h a)

theorem sentence_iff : Sentence s ↔ Nonempty B ∧ Law s := by
  constructor
  · rintro ⟨a, h⟩
    have ha : ∀ y, s a = y ↔ y ≠ a := fun y => by simpa using h a y
    refine ⟨⟨a⟩, fun x y => ?_⟩
    rw [h]
    by_cases ex : x = a
    · subst x
      simp [ne_comm]
    by_cases ey : y = a
    · subst y
      simp [ex]
    have exy := ((ha x).mpr ex).symm.trans ((ha y).mpr ey)
    simp [ey, exy]
  · rintro ⟨⟨a⟩, h⟩
    refine ⟨a, fun x y => ?_⟩
    rw [h]
    have n := moves s h a
    have hx := exhaust s h a x
    have hy := exhaust s h a y
    grind

theorem model : Sentence Bool.not :=
  (sentence_iff _).mpr ⟨inferInstance, by intro x y; cases x <;> cases y <;> decide⟩

theorem unique (h : Law s) (t : B → B) (ht : Law t) : s = t :=
  funext fun a => (h a (t a)).mpr (Ne.symm (moves t ht a))

/-- Every unary function commuting with the other operation is the identity or that operation. -/
theorem commuting (h : Law s) (a : B) (f : B → B) (hf : ∀ x, f (s x) = s (f x)) :
    f = id ∨ f = s := by
  rcases exhaust s h a (f a) with e | e
  · left
    funext x
    rcases exhaust s h a x with rfl | rfl
    · exact e
    · exact (hf _).trans (congrArg s e)
  · right
    funext x
    rcases exhaust s h a x with rfl | rfl
    · exact e
    · exact (hf _).trans (congrArg s e)

noncomputable section
open Classical
open ObeliskV6.Forms.HarmonicQuadruple
open ObeliskV6.Forms.PortCrossRatio (crossRatio distinctions_cross_ratio)
open ObeliskV6.Forms.BinaryForm (remainder four_det_remainder)
open ObeliskV6.Bridges.FormBoundary
open Obelisk

def shift (f : B → Rat) (b : B) := f (s b)
def delta (a b : B) : Rat := if b = a then 1 else 0
def signAt (a b : B) : Rat := if b = a then 1 else -1
def grade (a : B) (f : B → Rat) (b : B) := signAt a b * f b

/-- Each point indicator minus its translate already gives the contrast. -/
theorem difference (h : Law s) (a b : B) :
    delta a b - shift s (delta a) b = signAt a b := by
  by_cases e : b = a <;> simp [shift, delta, h b a, signAt, e, moves s h] <;> grind

theorem reverse (h : Law s) (a b : B) : signAt (s a) b = -signAt a b := by
  have n := moves s h a
  rcases exhaust s h a b with rfl | rfl <;> simp [signAt, n, Ne.symm n]

/-- Every difference f − f∘s is proportional to the same contrast. -/
theorem unique_difference (h : Law s) (a : B) (f : B → Rat) (b : B) :
    f b - shift s f b = (f a - f (s a)) * signAt a b := by
  have n := moves s h a
  rcases exhaust s h a b with rfl | rfl <;>
    simp [shift, signAt, n, twice s h] <;> grind

/-- The converse tests just the constant amplitude 1. -/
theorem law_iff_anticommute :
    Law s ↔ ∀ (a : B) (f : B → Rat) (b : B),
      shift s (grade a f) b = -grade a (shift s f) b := by
  constructor
  · intro h a f b
    by_cases e : b = a
    · subst b
      simp [grade, shift, signAt, moves s h]; grind
    · simp [grade, shift, signAt, (h b a).mpr e, e]; grind
  · intro h b a
    have u := h a (fun _ => 1) b
    by_cases e : b = a <;> by_cases g : s b = a <;>
      simp [shift, grade, signAt, e, g] at u ⊢ <;> grind

/-! Before any numbers, the two orders leave opposite second entries. -/

def change (p : B × B) := (s p.1, p.2)
def mark (a : B) (p : B × B) := (p.1, if p.1 = a then p.2 else s p.2)
def flip (p : B × B) := (p.1, s p.2)

/-- Only four reversible ways to act within each slot. Modulo the global
flip there is just one nonidentity action, represented by mark. -/
theorem within_slot (h : Law s) (a : B) (f : B × B → B × B)
    (inj : ∀ p q, f p = f q → p = q) (slot : ∀ p, (f p).1 = p.1) :
    f = id ∨ f = flip s ∨ f = mark s a ∨ f = flip s ∘ mark s a := by
  have sections (x : B) :
      (∀ t, f (x,t) = (x,t)) ∨ (∀ t, f (x,t) = (x,s t)) := by
    let g := fun t => (f (x,t)).2
    have comm (t : B) : g (s t) = s (g t) := by
      symm
      apply (h _ _).mpr
      intro e
      have u := inj (x,t) (x,s t) (Prod.ext ((slot (x,t)).trans (slot (x,s t)).symm) e)
      exact moves s h t (congrArg Prod.snd u).symm
    rcases commuting s h a g comm with e | e
    · exact .inl (fun t => Prod.ext (slot _) (congrFun e t))
    · exact .inr (fun t => Prod.ext (slot _) (congrFun e t))
  rcases sections a with ha | ha <;> rcases sections (s a) with hb | hb
  · left
    funext ⟨x,t⟩
    rcases exhaust s h a x with e | e
    · rw [e]; exact ha t
    · rw [e]; exact hb t
  · right; right; left
    funext ⟨x,t⟩
    rcases exhaust s h a x with e | e
    · simp [e, ha, mark]
    · simp [e, hb, mark, moves s h]
  · right; right; right
    funext ⟨x,t⟩
    rcases exhaust s h a x with e | e
    · simp [e, ha, mark, flip]
    · simp [e, hb, mark, flip, moves s h, twice s h]
  · right; left
    funext ⟨x,t⟩
    rcases exhaust s h a x with e | e
    · rw [e]; exact ha t
    · rw [e]; exact hb t

/-- Permutations preserving the partition into slots act on the slots
either identically or by changing the first entry. -/
theorem on_slots (h : Law s) (a : B) (f : B × B → B × B)
    (blocks : ∀ p q, (f p).1 = (f q).1 ↔ p.1 = q.1) :
    (∀ p, (f p).1 = p.1) ∨ (∀ p, (f p).1 = s p.1) := by
  let g := fun x => (f (x,a)).1
  have comm (x : B) : g (s x) = s (g x) := by
    symm
    exact (h _ _).mpr (fun e => moves s h x ((blocks (x,a) (s x,a)).mp e).symm)
  have factor (p : B × B) : (f p).1 = g p.1 := (blocks p (p.1,a)).mpr rfl
  rcases commuting s h a g comm with e | e
  · exact .inl (fun p => (factor p).trans (congrFun e p.1))
  · exact .inr (fun p => (factor p).trans (congrFun e p.1))

theorem crossing (h : Law s) (a : B) (p : B × B) :
    change s (mark s a p) = flip s (mark s a (change s p)) := by
  obtain ⟨x, t⟩ := p
  by_cases e : x = a
  · subst x
    simp [change, mark, flip, moves s h, twice s h]
  · simp [change, mark, flip, e, (h x a).mpr e]

theorem loop (h : Law s) (a : B) (p : B × B) :
    change s (mark s a (change s (mark s a p))) = flip s p ∧ flip s p ≠ p := by
  obtain ⟨x, t⟩ := p
  by_cases e : x = a
  · subst x
    simp [change, mark, flip, moves s h, twice s h]
  · simp [change, mark, flip, e, (h x a).mpr e, moves s h]
    exact (h a x).mpr (Ne.symm e)

/-- The finite loop also recovers the axiom, before arithmetic. -/
theorem law_iff_loop :
    Law s ↔ ∀ a (p : B × B),
      change s (mark s a (change s (mark s a p))) = flip s p ∧ flip s p ≠ p := by
  refine ⟨loop s, fun run => ?_⟩
  have free (x : B) : s x ≠ x := by
    intro e
    exact (run x (x,x)).2 (Prod.ext rfl e)
  have inv (x : B) : s (s x) = x := congrArg Prod.fst (run x (x,x)).1
  intro x a
  constructor
  · rintro rfl
    exact Ne.symm (free x)
  · intro e
    refine Classical.byContradiction fun g => ?_
    have u := congrArg Prod.snd (run a (x,x)).1
    simp only [change, mark, flip, ite_eq_right e, ite_eq_right g, inv] at u
    exact free x u.symm

/-- The sign of the second entry converts the two permutations into X and Z.
The result holds on the full span by linearity. -/
def column (a : B) (p : B × B) (x : B) := signAt a p.2 * delta p.1 x

theorem columns (h : Law s) (a : B) (p : B × B) :
    column a (change s p) = shift s (column a p) ∧
    column a (mark s a p) = grade a (column a p) ∧
    column a (flip s p) = fun x => -column a p x := by
  have neg (t : B) : signAt a (s t) = -signAt a t := by
    by_cases e : t = a <;> simp [signAt, h t a, e, moves s h]
  refine ⟨?_, ?_, ?_⟩
  · funext x
    simp only [column, change, delta, shift, eq_comm (a := x) (b := s p.1), h p.1 x, h x p.1, ne_comm (a := x) (b := p.1)]
  · funext x
    by_cases e : p.1 = a
    · by_cases d : x = a <;> simp [column, mark, e, grade, signAt, delta, d] <;> grind
    · by_cases d : x = p.1
      · subst x
        simp only [column, mark, ite_eq_right e, neg, grade, delta]
        rw [show signAt a p.1 = -1 by simp [signAt, e]]
        grind
      · simp [column, mark, e, grade, delta, d] <;> grind
  · funext x
    simp only [column, flip, neg]
    grind

def coord (a : B) (f : B → Rat) := (f a, f (s a))
def fill (a : B) (p : Rat × Rat) (b : B) := if b = a then p.1 else p.2

theorem coordinates (h : Law s) (a : B) :
    (∀ f, fill a (coord s a f) = f) ∧ (∀ p, coord s a (fill a p) = p) := by
  constructor
  · intro f
    funext b
    rcases exhaust s h a b with rfl | rfl <;> simp [coord, fill, moves s h]
  · intro p
    simp [coord, fill, moves s h]

/-- The four lines in the existing projective convention come from point
indicators, the constant amplitude and the difference. -/
theorem lines (h : Law s) (a : B) :
    coord s a (delta (s a)) = zero ∧ coord s a (delta a) = infty ∧
    coord s a (fun _ => 1) = one ∧ coord s a (fun b => -signAt a b) = pt (-1) := by
  simp [coord, delta, signAt, zero, infty, one, pt, moves s h, Ne.symm (moves s h a)]

theorem actions (h : Law s) (a : B) (f : B → Rat) :
    coord s a (shift s f) = apply (toRat X) (coord s a f) ∧
    coord s a (grade a f) = apply (toRat Z) (coord s a f) := by
  simp [coord, shift, grade, signAt, twice s h, moves s h, apply, toRat, X, Z] <;> grind

/-- All six pairwise projective inequalities, followed by the harmonic relation. -/
theorem distinctions :
    ¬ Same zero infty ∧ ¬ Same zero one ∧ ¬ Same zero (pt (-1)) ∧
    ¬ Same infty one ∧ ¬ Same infty (pt (-1)) ∧ ¬ Same one (pt (-1)) ∧
    crossRatio zero infty one (pt (-1)) = -1 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, distinctions_cross_ratio⟩ <;> simp only [Same, zero, infty, one, pt] <;> grind

/-- Use the actual graph of s to build both matrices. -/
def matrixOf (a : B) (L : (B → Rat) → B → Rat) : M2 Rat :=
  ⟨L (delta a) a, L (delta (s a)) a, L (delta a) (s a), L (delta (s a)) (s a)⟩

theorem pair (h : Law s) (a : B) :
    matrixOf s a (shift s) = toRat X ∧ matrixOf s a (grade a) = toRat Z := by
  simp [matrixOf, shift, grade, signAt, delta, twice s h, moves s h, Ne.symm (moves s h a),
    X, Z, toRat] <;> grind

def fixed (U M : M2 Rat) := U.tr.mul (M.mul U) = M

/-- A trial share has its own trace k. Invariance fixes every entry. -/
theorem invariant (h : Law s) (a : B) (M : M2 Rat) (k : Rat) :
    (fixed (matrixOf s a (shift s)) M ∧ fixed (matrixOf s a (grade a)) M ∧ M.a + M.d = k) ↔
      M = ⟨k / 2, 0, 0, k / 2⟩ := by
  rw [(pair s h a).1, (pair s h a).2]
  cases M
  simp only [fixed, M2.tr, M2.mul, toRat, X, Z, M2.mk.injEq]
  push_cast
  grind

/-- The comparison on the original amplitude functions. -/
def residual (a : B) (x z k : Rat) (f : B → Rat) (b : B) :=
  (f b + x * shift s f b + z * grade a f b - k * f b) / 2

theorem residual_eq (h : Law s) (a : B) (x z k : Rat) :
    matrixOf s a (residual s a x z k) = (remainder x z k).matrix := by
  simp only [matrixOf, residual, shift, grade, signAt, delta, twice s h,
    ite_eq_right (moves s h a), ite_eq_right (Ne.symm (moves s h a)), remainder,
    ObeliskV6.Forms.BinaryForm.Form.matrix, M2.mk.injEq]
  grind

theorem determinant (h : Law s) (a : B) (x z k : Rat) :
    4 * det (matrixOf s a (residual s a x z k)) = (1-k)*(1-k) - x*x - z*z := by
  rw [residual_eq s h, ObeliskV6.Forms.BinaryForm.det_eq, four_det_remainder]

theorem interface {Θ : Type} (h : Law s) (a : B) (p : Pt Rat Θ) (x z : Rat)
    (read : Reads p x z) (low : 0 ≤ p.h) (high : p.h < 1) :
    OnLateralInterface p ↔ det (matrixOf s a (residual s a x z p.h)) = 0 := by
  rw [residual_eq s h, ObeliskV6.Forms.BinaryForm.det_eq]
  have u := interface_iff p x z read
  have v := pointA_iff p x z read
  unfold remainderAt at *
  grind

theorem cell {Θ : Type} (h : Law s) (a : B) (p : Pt Rat Θ) (x z : Rat)
    (read : Reads p x z) :
    IsCell p ↔ 0 ≤ p.h ∧ p.h < 1 ∧
      det (matrixOf s a (residual s a x z p.h)) ≤ 0 ∧ StateOK x z := by
  rw [residual_eq s h, ObeliskV6.Forms.BinaryForm.det_eq]
  exact isCell_iff p x z read

/-- Every nonempty model gives the pair and the determinant for every point of view.
There is no extra distinguished object in the hypothesis. -/
theorem reduction (h : Sentence s) :
    ∃ a, matrixOf s a (shift s) = toRat X ∧ matrixOf s a (grade a) = toRat Z ∧
      ∀ x z k, 4 * det (matrixOf s a (residual s a x z k)) = (1-k)*(1-k) - x*x - z*z := by
  obtain ⟨⟨a⟩, law⟩ := (sentence_iff s).mp h
  exact ⟨a, (pair s law a).1, (pair s law a).2, determinant s law a⟩

theorem binary_witness : Sentence Bool.not ∧ OneOther.Law Bool.not ∧
    ∃ a, matrixOf Bool.not a (shift Bool.not) = toRat X ∧
      matrixOf Bool.not a (grade a) = toRat Z ∧
      ∀ x z k, 4 * det (matrixOf Bool.not a (residual Bool.not a x z k)) =
        (1-k)*(1-k) - x*x - z*z :=
  ⟨model, ((sentence_iff Bool.not).mp model).2, reduction Bool.not model⟩

end
end OneLaw
