import Recover
import Flags

/-!
# The common interface, stated on cell observations

The input is a yes/no table on the full bounded label set. The label
universe includes the isolated apex. All results below are combinatorial.
-/
namespace AxiomBackend.Common
open ObeliskChoice (Before Cell Interior Lateral)
open Recover (Realizes Read Local table)
variable {B : Type} {C : B → B → Prop} {p : B → B → B} {a b : B}

/-- From the cells alone, recover all three static predicates. -/
theorem fields (h : Realizes C p a b) (x y : B) :
    (Lateral p a b x y ↔ x = y ∧ C x x) ∧
    (Interior p a b x y ↔ ¬ C x y ∧ C x x) ∧
    (Cell p a b x y ∧ x ≠ y ↔ C x y ∧ ¬ C y x) := by
  have hxx := h.diagonal x
  have hxy := h.cell x y
  have hyx := h.cell y x
  have ax := h.first x
  have ay := h.first y
  have xb := h.last x
  have yb := h.last y
  have xy := ObeliskChoice.total p h.law x y
  have asym := ObeliskChoice.antisymm p h.law (x := x) (y := y)
  have amin := ObeliskChoice.antisymm p h.law (x := x) (y := a)
  have xx := ObeliskChoice.refl p h.law x
  simp only [Lateral, Interior, Cell] at *
  grind

/-- A strict cell exists precisely when the carrier has three distinct labels. -/
theorem three (h : Realizes C p a b) :
    (∃ x y, C x y ∧ x ≠ y) ↔ ∃ u v w : B, u ≠ v ∧ v ≠ w ∧ u ≠ w := by
  constructor
  · rintro ⟨x,y,e,n⟩
    have l := h.observable.1
    have xx := l.2.2.1 _ _ e
    have yy := l.2.2.2.1 _ _ e
    exact ⟨x,y,a,n,(h.diagonal _).mp yy,(h.diagonal _).mp xx⟩
  · rintro ⟨u,v,w,uv,vw,uw⟩
    have two : ∃ x y, x ≠ a ∧ y ≠ a ∧ x ≠ y := by
      by_cases e : u = a
      · exact ⟨v,w,by grind,by grind,vw⟩
      by_cases f : v = a
      · exact ⟨u,w,e,by grind,uw⟩
      exact ⟨u,v,e,f,uv⟩
    obtain ⟨x,y,nx,ny,n⟩ := two
    rcases ObeliskChoice.total p h.law x y with xy|yx
    · exact ⟨x,y,(h.cell x y).mpr ⟨nx,h.first _,xy,h.last _⟩,n⟩
    · exact ⟨y,x,(h.cell y x).mpr ⟨ny,h.first _,yx,h.last _⟩,Ne.symm n⟩

/-- A strict cell selects a winning edge, so the actual front-end actions
    can be evaluated in the existing signed word table. -/
theorem edge (h : Realizes C p a b) {x y : B} (e : C x y) (ne : x ≠ y) (t : Flags.Edge) :
    let q := Flags.put x y t
    ObeliskChoice.Valid q ∧
    ObeliskChoice.X q = Flags.put x y (Flags.act ObeliskV6.Forms.HarmonicQuadruple.wX t) ∧
    ObeliskChoice.Z p q = Flags.put x y (Flags.act ObeliskV6.Forms.HarmonicQuadruple.wZ t) ∧
    ObeliskChoice.N q = Flags.put x y (Flags.flip t) := by
  have win : p x y = x := ((h.cell _ _).mp e).2.2.1
  exact Flags.generators p x y ne win ((ObeliskChoice.symm p h.law y x).trans win) t

/-- Bidirectional handoff. On a finite bounded carrier any accepted table
    yields the unique choice operation, including both cuts. -/
theorem common (xs : List B) (covers : ∀ x, x ∈ xs) :
    Local C ↔ ∃ a b, Realizes C (table C) a b ∧
      Selector.Laws (table C) ∧
      (∀ x y, Before (table C) x y ↔ ¬ C x x ∨ C x y) ∧
      (∀ q u v, Realizes C q u v → q = table C ∧ u = a ∧ v = b) := by
  constructor
  · intro hl
    obtain ⟨q,u,v,h⟩ := (Recover.finite_basis C xs covers).mp hl
    have eq := h.table_eq
    subst q
    exact ⟨u,v,h,(Flags.law_iff _).mp h.law,h.comparison,fun _ _ _ k => k.unique h⟩
  · rintro ⟨a,b,h,_⟩
    exact h.observable.1

#print axioms fields
#print axioms three
#print axioms edge
#print axioms common
end AxiomBackend.Common

namespace AxiomBackend.Common
open Classical Obelisk Lean.Grind
variable {B K Θ : Type} [CommRing K] [LE K] [LT K] [Std.IsLinearOrder K]
    [Std.LawfulOrderLT K] [OrderedRing K]

/-- Read the locked cell predicate on one bounded meridian. Inputs are
    labels with any injective calibration into [0,1] including both ends.
    Only the truth table, not the calibration, is passed to Recover.table. -/
def observed (v : B → K) (θ : Θ) (x y : B) := IsCell (ofPair (v x) (v y) θ)

theorem from_locked (v : B → K) (θ : Θ) (a b : B) (lo : v a = 0) (hi : v b = 1)
    (bounds : ∀ x, 0 ≤ v x ∧ v x ≤ 1) (inj : ∀ x y, v x = v y → x = y) :
    Recover.Realizes (observed v θ) (Recover.table (observed v θ)) a b ∧
    ∀ x y, Recover.table (observed v θ) x y = x ↔ v x ≤ v y := by
  let p (x y : B) := if v x ≤ v y then x else y
  have cmp (x y) : ObeliskChoice.Before p x y ↔ v x ≤ v y := by
    unfold ObeliskChoice.Before p
    split <;> grind
  have law : ObeliskChoice.Law p := by
    apply (ObeliskChoice.iff_chain p).mpr
    simp only [cmp]
    refine ⟨fun x => by grind, fun x y => by grind, fun x y h k => inj x y (by grind),
      fun x y z h k => by grind, fun x y => ?_⟩
    unfold p
    split <;> split <;> first | rfl | apply inj <;> grind
  have h : Recover.Realizes (observed v θ) p a b := by
    refine ⟨law, fun x => (cmp _ _).mpr (lo.symm ▸ (bounds x).1),
      fun x => (cmp _ _).mpr (hi.symm ▸ (bounds x).2), fun x y => ?_⟩
    exact (ObeliskChoice.meridian p v a b lo hi cmp inj x y θ).1.symm
  rw [← h.table_eq]
  exact ⟨h,cmp⟩

#print axioms from_locked
end AxiomBackend.Common
