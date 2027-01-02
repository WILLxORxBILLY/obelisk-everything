import Product.Helpers
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse

/-! The one-dimensional repetition factor. Site 0 represents X and the all-ones
    word represents Z. The edge matrix consists of adjacent pairs. -/
namespace Phantom.Product.Interval
open Matrix Finset
noncomputable section
variable {n : ℕ}

def site (i : Fin (n+1)) : Vec (Fin (n+1)) := Pi.single i 1

def edge (n : ℕ) : Matrix (Fin (n+1)) (Fin n) F :=
  Matrix.of fun i j => (site j.castSucc + site j.succ) i

def square (n : ℕ) : Matrix (Fin (n+1)) (Fin (n+1)) F :=
  Matrix.of fun i => Fin.cons ((site 0 : Vec (Fin (n+1))) i) (edge n i)

theorem square_unit (n : ℕ) : IsUnit (square n) := by
  rw [← Matrix.isUnit_transpose, ← Matrix.mulVec_injective_iff_isUnit]
  intro x y h
  funext i
  induction i using Fin.induction with
  | zero =>
    have h0 : site 0 ⬝ᵥ x = site 0 ⬝ᵥ y := congrFun h 0
    simpa [site] using h0
  | succ j ih =>
    have hj : (site j.castSucc + site j.succ) ⬝ᵥ x =
        (site j.castSucc + site j.succ) ⬝ᵥ y := congrFun h j.succ
    simp [add_dotProduct,site,ih] at hj
    exact hj

theorem square_action (x : Vec (Fin (n+1))) :
    square n *ᵥ x = (x 0) • site 0 + edge n *ᵥ (fun i => x i.succ) := by
  funext i
  simp only [mulVec,dotProduct,Fin.sum_univ_succ,square,Matrix.of_apply,Fin.cons_zero,
    Fin.cons_succ,Pi.add_apply,Pi.smul_apply,smul_eq_mul]
  rw [mul_comm (x 0)]

theorem edge_inj (n : ℕ) : Function.Injective (edge n).mulVec := by
  let push (x : Vec (Fin n)) : Vec (Fin (n+1)) := Fin.cons 0 x
  have hp (x : Vec (Fin n)) : square n *ᵥ push x = edge n *ᵥ x := by
    simp [square_action, push]
  intro x y h
  have he := Matrix.mulVec_injective_of_isUnit (square_unit n)
    ((hp x).trans (h.trans (hp y).symm))
  funext i
  simpa [push] using congrFun he i.succ

theorem edge_span (x : Vec (Fin (n+1))) :
    ∃ (a : F) (t : Vec (Fin n)), x = a • site 0 + edge n *ᵥ t := by
  obtain ⟨y,rfl⟩ := Matrix.mulVec_surjective_iff_isUnit.mpr (square_unit n) x
  exact ⟨_,_,square_action y⟩

theorem edge_sum (t : Vec (Fin n)) : (fun _ => (1 : F)) ⬝ᵥ (edge n *ᵥ t) = 0 := by
  rw [Matrix.dotProduct_mulVec]
  have hz : (fun _ => (1 : F)) ᵥ* edge n = 0 := by
    funext j
    change (fun _ => (1 : F)) ⬝ᵥ (site j.castSucc + site j.succ) = 0
    simp [dotProduct_add,site,CharTwo.add_self_eq_zero]
  rw [hz,zero_dotProduct]

def code (n : ℕ) : Base (Fin (n+1)) (Fin n) Empty where
  A := edge n
  E := 0
  EA _ := by simp
  inj := edge_inj n
  u := site 0
  v := fun _ => 1
  Eu := by simp
  vA := edge_sum
  vu := by simp [site]
  span x _ := edge_span x

theorem dx (n : ℕ) : BaseDX (code n) 1 := by
  intro x _ hx
  have hn : x ≠ 0 := by
    rintro rfl
    exact hx ⟨0,by simp⟩
  obtain ⟨i,hi⟩ := Function.ne_iff.mp hn
  rw [← nn_eq]
  exact Finset.card_pos.mpr ⟨i,mem_filter.mpr ⟨mem_univ _,hi⟩⟩

theorem dz (n : ℕ) : BaseDZ (code n) (n+1) := by
  intro z hz hn
  have h : ∀ i, z i ≠ 0 := by
    intro i
    induction i using Fin.induction with
    | zero => simpa [code,site] using hn
    | succ j ih =>
      have hj : z ⬝ᵥ (edge n *ᵥ Pi.single j 1) = 0 := hz _
      rw [Matrix.mulVec_single_one] at hj
      change z ⬝ᵥ (site j.castSucc + site j.succ) = 0 at hj
      intro h0
      simp [dotProduct_add,site,h0] at hj
      exact ih hj
  simp [wt,h]

theorem x_weight (n : ℕ) : wt (code n).u = 1 := by
  simp [wt,code,site,Pi.single_apply]

theorem z_weight (n : ℕ) : wt (code n).v = n+1 := by simp [wt,code]

theorem col (j : Fin n) : nn (fun i => edge n i j) ≤ 2 := by
  apply le_trans _ (show ({j.castSucc, j.succ} : Finset (Fin (n+1))).card ≤ 2 from
    card_le_two)
  apply Finset.card_le_card
  intro i hi
  by_contra hn
  simp at hn
  simp [edge,site,Pi.single_apply,hn] at hi

theorem row (i : Fin (n+1)) : nn (edge n i) ≤ 2 := by
  let l := univ.filter (fun j : Fin n => i = j.castSucc)
  let r := univ.filter (fun j : Fin n => i = j.succ)
  have hl : l.card ≤ 1 := by
    apply Finset.card_le_one.mpr
    intro a ha b hb
    exact (Fin.castSucc_injective n) ((mem_filter.mp ha).2.symm.trans (mem_filter.mp hb).2)
  have hr : r.card ≤ 1 := by
    apply Finset.card_le_one.mpr
    intro a ha b hb
    exact (Fin.succ_injective n) ((mem_filter.mp ha).2.symm.trans (mem_filter.mp hb).2)
  apply le_trans _ ((card_union_le l r).trans (Nat.add_le_add hl hr))
  apply Finset.card_le_card
  intro j hj
  by_contra hn
  simp [l,r] at hn
  simp [edge,site,Pi.single_apply,hn] at hj

theorem light (n : ℕ) : Light (code n) := by
  constructor
  · exact fun r => (col r).trans (by decide)
  · exact fun t => Empty.elim t
  · exact fun s => (row s).trans (by decide)
  · intro s
    change nn (edge n s) + _ ≤ 6
    have hz : nn (fun t => (code n).E t s) = 0 := by simp [nn]
    rw [hz,add_zero]
    exact (row s).trans (by decide)

end
end Phantom.Product.Interval
