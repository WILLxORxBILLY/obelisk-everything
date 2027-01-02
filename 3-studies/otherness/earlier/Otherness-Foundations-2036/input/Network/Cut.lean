import Relative
import Mathlib.InformationTheory.Hamming

/-! Exact recovery with e adversarial corruptions, allowing an arbitrary
demand rather than insisting on exact reconstruction of the entire input. -/
set_option autoImplicit false
namespace Otherness.Network
open Finset
open scoped Classical
variable {X E Y A V : Type} [Fintype E] [DecidableEq A]

theorem midpoint (a b : E → A) (e : Nat) (h : hammingDist a b ≤ 2*e) :
    ∃ w, hammingDist a w ≤ e ∧ hammingDist b w ≤ e := by
  let D := univ.filter (fun i => a i ≠ b i)
  change D.card ≤ 2*e at h
  obtain ⟨S, sub, len⟩ := exists_subset_card_eq (min_le_left D.card e)
  let w (i : E) := if i ∈ S then b i else a i
  refine ⟨w, ?_, ?_⟩
  · have contain : univ.filter (fun i => a i ≠ w i) ⊆ S := by
      intro i hi
      by_contra miss
      exact (mem_filter.mp hi).2 (by simp [w,miss])
    exact (card_le_card contain).trans (len.le.trans (min_le_right _ _))
  · have contain : univ.filter (fun i => b i ≠ w i) ⊆ D \ S := by
      intro i hi
      have bad := (mem_filter.mp hi).2
      have miss : i ∉ S := fun v => bad (by simp [w,v])
      have diff : a i ≠ b i := by simpa [w,miss,ne_comm] using bad
      exact mem_sdiff.mpr ⟨mem_filter.mpr ⟨mem_univ _,diff⟩,miss⟩
    apply (card_le_card contain).trans
    rw [card_sdiff_of_subset sub]
    omega

def Robust (r : X → E → A) (f : X → Y) (e : Nat) :=
  Decodes (fun p : {p : X × (E → A) // hammingDist (r p.1) p.2 ≤ e} => p.val.2)
          (fun p => f p.val.1)

theorem robust_iff (r : X → E → A) (f : X → Y) (e : Nat) :
    Robust r f e ↔ ∀ a b, f a ≠ f b → 2*e < hammingDist (r a) (r b) := by
  unfold Robust
  rw [check]
  constructor
  · intro rec a b ne
    by_contra! bad
    obtain ⟨w,u,v⟩ := midpoint _ _ e bad
    exact ne (rec ⟨(a,w),u⟩ ⟨(b,w),v⟩ rfl)
  · intro sep a b eq
    by_contra fail
    have low := sep a.val.1 b.val.1 fail
    have top := hammingDist_triangle_right (r a.val.1) (r b.val.1) a.val.2
    change a.val.2 = b.val.2 at eq
    have u : hammingDist (r a.val.1) a.val.2 ≤ e := a.property
    have v : hammingDist (r b.val.1) a.val.2 ≤ e := eq.symm ▸
      (show hammingDist (r b.val.1) b.val.2 ≤ e from b.property)
    omega

namespace Graph
variable (G : Graph V E)
def cut (f : V → Bool) := (univ.filter (fun i => f (G.left i) ≠ f (G.right i))).card

theorem distance (s t : V → Bool) :
    hammingDist (G.read s) (G.read t) = G.cut (fun v => xor (s v) (t v)) := by
  unfold cut hammingDist
  congr 1
  ext i
  rw [Finset.mem_filter, Finset.mem_filter]
  simp only [mem_univ,true_and,read]
  cases s (G.left i) <;> cases s (G.right i) <;>
    cases t (G.left i) <;> cases t (G.right i) <;> decide

theorem relative_robust (a b : V) (e : Nat) :
    Robust G.read (fun s => xor (s a) (s b)) e ↔
    ∀ f : V → Bool, f a ≠ f b → 2*e < G.cut f := by
  rw [robust_iff]
  constructor
  · intro h f hf
    have ne : xor false false ≠ xor (f a) (f b) := by
      revert hf
      cases f a <;> cases f b <;> decide
    have m := h (fun _ => false) f ne
    rw [G.distance] at m
    simpa using m
  · intro h s t diff
    rw [G.distance]
    apply h
    revert diff
    cases s a <;> cases s b <;> cases t a <;> cases t b <;> decide

end Graph
end Otherness.Network
#print axioms Otherness.Network.robust_iff
#print axioms Otherness.Network.Graph.relative_robust
