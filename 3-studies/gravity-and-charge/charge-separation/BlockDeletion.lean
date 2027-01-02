import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.Algebra.Field.ZMod
import ObeliskV6.Bridges.RefinementTable

/-!
# Removing a block of generators and probes

The ambient form is alternating. The surviving questions span H.
The radical of its restriction records exactly the indistinguishable differences.
No finite field, coordinates or choice of a basis is needed until the v6 bridge.
-/
set_option autoImplicit false
namespace Otherness.Block
open Module Submodule LinearMap
variable {K V : Type} [Field K] [AddCommGroup V] [Module K V]
variable {B : LinearMap.BilinForm K V}

theorem plane (a : B.IsAlt) {x y : V} (e : B x y ≠ 0) :
    finrank K (span K ({x,y} : Set V)) = 2 ∧
    Disjoint (span K ({x,y} : Set V)) (B.orthogonal (span K ({x,y} : Set V))) := by
  have rev : B y x ≠ 0 := fun h => e (a.isRefl y x h)
  have unique (s t : K) (hx : B x (s • x + t • y) = 0)
      (hy : B y (s • x + t • y) = 0) : s = 0 ∧ t = 0 := by
    simp only [map_add, map_smul, a.self_eq_zero, smul_eq_mul, mul_zero,
      zero_add, add_zero] at hx hy
    exact ⟨(mul_eq_zero.mp hy).resolve_right rev, (mul_eq_zero.mp hx).resolve_right e⟩
  constructor
  · have li : LinearIndependent K ![x,y] := by
      apply LinearIndependent.pair_iff.mpr
      intro s t he
      apply unique s t <;> rw [he, map_zero]
    have eqr : Set.range ![x,y] = ({x,y} : Set V) := by
      ext z
      simp [eq_comm, or_comm]
    rw [← eqr, finrank_span_eq_card li, Fintype.card_fin]
  · rw [Submodule.disjoint_def]
    intro z hz hz'
    obtain ⟨s,t,rfl⟩ := Submodule.mem_span_pair.mp hz
    obtain ⟨rfl,rfl⟩ := unique s t (hz' x (subset_span (by simp)))
      (hz' y (subset_span (by simp)))
    simp

theorem paired_rank (n : ℕ) :
    ∀ (U : Type) [AddCommGroup U] [Module K U] [FiniteDimensional K U]
      (A : LinearMap.BilinForm K U), A.IsAlt → A.Nondegenerate → finrank K U = n →
        ∃ m : ℕ, n = 2 * m := by
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    intro U _ _ _ A a nd hn
    by_cases nz : n = 0
    · exact ⟨0, by omega⟩
    have : Nontrivial U := Module.finrank_pos_iff.mp (by omega : 0 < finrank K U)
    obtain ⟨x,hx⟩ := exists_ne (0 : U)
    have exists_y : ∃ y, A x y ≠ 0 := by
      by_contra! h
      exact hx (nd.1 x h)
    obtain ⟨y,hy⟩ := exists_y
    let P := span K ({x,y} : Set U)
    obtain ⟨hp,hd⟩ := plane a hy
    have hp' : finrank K P = 2 := hp
    have sum := Submodule.finrank_add_eq_of_isCompl
      ((BilinForm.isCompl_orthogonal_iff_disjoint a.isRefl).mpr hd)
    change finrank K P + finrank K (A.orthogonal P) = finrank K U at sum
    have split : Disjoint (A.orthogonal P) (A.orthogonal (A.orthogonal P)) := by
      rw [BilinForm.orthogonal_orthogonal nd a.isRefl]
      exact hd.symm
    have rest := A.nondegenerate_restrict_of_disjoint_orthogonal a.isRefl split
    obtain ⟨m,hm⟩ := ih (finrank K (A.orthogonal P)) (by omega)
      (A.orthogonal P) (A.restrict (A.orthogonal P)) (fun w => a w.val) rest rfl
    exact ⟨m+1, by omega⟩

/-- The projection on a surviving subspace forgets precisely the radical. -/
def silent (B : LinearMap.BilinForm K V) (H : Submodule K V) : Submodule K H :=
  (B.orthogonal H).comap H.subtype

theorem same_answers (B : LinearMap.BilinForm K V) (H : Submodule K V) (x y : H) :
    (Submodule.Quotient.mk x : H ⧸ silent B H) = Submodule.Quotient.mk y ↔
      ∀ v ∈ H, B v (x : V) = B v (y : V) := by
  rw [Submodule.Quotient.eq, silent, Submodule.mem_comap, BilinForm.mem_orthogonal_iff]
  simp [sub_eq_zero]

theorem silent_eq (B : LinearMap.BilinForm K V) (H : Submodule K V) :
    (silent B H).map H.subtype = H ⊓ B.orthogonal H := by
  rw [silent, Submodule.map_comap_eq, Submodule.range_subtype, inf_comm]

theorem silent_top (B : LinearMap.BilinForm K V) (H : Submodule K V) :
    (B.restrict H).orthogonal ⊤ = silent B H := by
  ext x
  constructor
  · intro hx y hy
    exact hx ⟨y,hy⟩ Submodule.mem_top
  · intro hx y _
    exact hx y.val y.property

variable [FiniteDimensional K V]

theorem rank_mod_radical (a : B.IsAlt) :
    ∃ q : ℕ, finrank K V = 2*q + finrank K (B.orthogonal ⊤) := by
  obtain ⟨P,hP⟩ := Submodule.exists_isCompl (B.orthogonal ⊤)
  have disj : Disjoint P (B.orthogonal P) := by
    rw [Submodule.disjoint_def]
    intro v hv hz
    apply Submodule.disjoint_def.mp hP.disjoint v _ hv
    intro w _
    obtain ⟨x,y,hx,hy,rfl⟩ := Submodule.codisjoint_iff_exists_add_eq.mp hP.codisjoint w
    rw [map_add, LinearMap.add_apply, a.isRefl v x (hx v Submodule.mem_top), hz y hy, add_zero]
  have nd := B.nondegenerate_restrict_of_disjoint_orthogonal a.isRefl disj
  obtain ⟨m,hm⟩ := paired_rank (K := K) _ P (B.restrict P) (fun w => a w.val) nd rfl
  have total := Submodule.finrank_add_eq_of_isCompl hP
  exact ⟨m, by omega⟩

theorem even_quotient (a : B.IsAlt) (H : Submodule K V) :
    ∃ q : ℕ, finrank K (H ⧸ silent B H) = 2*q := by
  have aa : (B.restrict H).IsAlt := fun w => a w.val
  obtain ⟨q,hq⟩ := rank_mod_radical aa
  rw [silent_top] at hq
  have total := Submodule.finrank_quotient_add_finrank (silent B H)
  exact ⟨q, by omega⟩

/-- Blocks are counted in binary pairs. No hypothesis on the deleted
set beyond the dimension of the surviving span is used. -/
theorem deletion (a : B.IsAlt) (nd : B.Nondegenerate) (H : Submodule K V) :
    ∃ m q t k : ℕ,
      finrank K V = 2*m ∧
      finrank K (H ⧸ silent B H) = 2*q ∧
      finrank K (H ⊓ B.orthogonal H : Submodule K V) = t ∧
      finrank K (B.orthogonal H) = t + 2*k ∧
      finrank K H = 2*q + t ∧
      m = q + t + k ∧
      (k = 0 ↔ B.orthogonal H ≤ H) := by
  obtain ⟨m,hm⟩ := paired_rank (K := K) _ V B a nd rfl
  obtain ⟨q,hq⟩ := even_quotient a H
  let t := finrank K (H ⊓ B.orthogonal H : Submodule K V)
  have ht : finrank K (silent B H) = t := by
    rw [← Submodule.finrank_map_subtype_eq H (silent B H), silent_eq]
  have sum := Submodule.finrank_quotient_add_finrank (silent B H)
  have total := BilinForm.finrank_orthogonal nd H
  have le : t ≤ finrank K (B.orthogonal H) :=
    Submodule.finrank_mono (inf_le_right : H ⊓ B.orthogonal H ≤ B.orthogonal H)
  have bound := Submodule.finrank_le H
  let k := m - (q+t)
  have hd : finrank K (B.orthogonal H) = t + 2*k := by omega
  refine ⟨m,q,t,k,hm,hq,rfl,hd,by omega,by omega,?_⟩
  constructor
  · intro hz
    have hEq : H ⊓ B.orthogonal H = B.orthogonal H :=
      Submodule.eq_of_le_of_finrank_le inf_le_right (by change _ ≤ t; omega)
    exact inf_eq_right.mp hEq
  · intro h
    have hEq : t = finrank K (B.orthogonal H) := by
      unfold t
      rw [inf_eq_right.mpr h]
    omega

/-- A codimension-one deletion loses a binary pair internally, although
one coordinate remains in the centre of the surviving relation. -/
theorem one_missing (a : B.IsAlt) (nd : B.Nondegenerate) (H : Submodule K V)
    (codim : finrank K H + 1 = finrank K V) :
    finrank K (H ⧸ silent B H) + 2 = finrank K V ∧
    finrank K (H ⊓ B.orthogonal H : Submodule K V) = 1 ∧
    B.orthogonal H ≤ H := by
  obtain ⟨m,q,t,k,hm,hq,ht,hd,_,_,hk⟩ := deletion a nd H
  have hh := BilinForm.finrank_orthogonal nd H
  exact ⟨by omega, by omega, hk.mp (by omega)⟩

/-- Accounting when a Pauli carrier is specified to have one block of
dimension 2^q for each of the 2^t sector labels. The representation theorem
for this choice of carrier is a separate mathematical input. -/
theorem carrier (a : B.IsAlt) (nd : B.Nondegenerate) (H : Submodule K V)
    {m q t : ℕ} (hm : finrank K V = 2*m)
    (hq : finrank K (H ⧸ silent B H) = 2*q)
    (ht : finrank K (H ⊓ B.orthogonal H : Submodule K V) = t) :
    ∃ k : ℕ, finrank K V - finrank K H = t + 2*k ∧
      m - q = t + k ∧ m - (q + t) = k ∧
      (2:ℕ)^m = (2^t * 2^q) * 2^k ∧
      (q + t = m ↔ B.orthogonal H ≤ H) := by
  obtain ⟨m',q',t',k,hm',hq',ht',hd,_,hmq,hk⟩ := deletion a nd H
  have hh := BilinForm.finrank_orthogonal nd H
  refine ⟨k,by omega,by omega,by omega,?_,?_⟩
  · rw [show m = t + q + k by omega, pow_add, pow_add]
  · rw [← hk]
    omega

end Otherness.Block

namespace Otherness.Charge
open Module Submodule
open ObeliskV6.Cocycles.Z2xZ2
open ObeliskV6.Bridges.RefinementTable
variable {V : Type} [AddCommGroup V] [Module (ZMod 2) V]
variable {B : LinearMap.BilinForm (ZMod 2) V}

def bit (b : Bool) : ZMod 2 := if b then 1 else 0

theorem bit_add : ∀ p q : Bool, bit (xor p q) = bit p + bit q := by decide

theorem bit_cross : ∀ p q : G,
    bit (chiB p q) = bit p.2 * bit q.1 + bit p.1 * bit q.2 := by decide

/-- In the v6 convention gX is the first vector x and gZ is the vector y. -/
def embed (x y : V) (p : G) : V := bit p.2 • x + bit p.1 • y

theorem fuse (x y : V) (p q : G) :
    embed x y (add p q) = embed x y p + embed x y q := by
  simp only [embed, ObeliskV6.Cocycles.Z2xZ2.add, bit_add, add_smul]
  exact add_add_add_comm _ _ _ _

theorem pairing (a : B.IsAlt) (x y : V) (p q : G) :
    B (embed x y p) (embed x y q) = bit (chiB p q) * B x y := by
  have eq : B y x = B x y := by
    rw [← a.neg_eq x y]
    exact (by decide : ∀ z : ZMod 2, -z = z) _
  simp only [embed, map_add, LinearMap.add_apply, map_smul,
    LinearMap.smul_apply, a.self_eq_zero, smul_eq_mul, mul_zero, zero_add, add_zero, eq,
    bit_cross, add_mul, mul_assoc]
  rw [mul_left_comm (bit q.2), mul_left_comm (bit q.1), add_comm]

theorem separates (a : B.IsAlt) {x y : V} (e : B x y ≠ 0) :
    Function.Injective (embed x y) := by
  intro p q h
  have equal : ∀ u, bit (chiB p u) = bit (chiB q u) := by
    intro u
    apply mul_right_cancel₀ e
    rw [← pairing a x y, ← pairing a x y, h]
  exact (by decide : ∀ p q : G, bit (chiB p gX) = bit (chiB q gX) →
     bit (chiB p gZ) = bit (chiB q gZ) → p = q) p q (equal gX) (equal gZ)

/-- Any deleted direction outside a surviving hyperplane has a partner
inside it. Their span realizes precisely v6 charge fusion and otherness. -/
theorem missing_cell [FiniteDimensional (ZMod 2) V] (a : B.IsAlt)
    (nd : B.Nondegenerate) (H : Submodule (ZMod 2) V)
    (codim : finrank (ZMod 2) H + 1 = finrank (ZMod 2) V)
    (x : V) (hx : x ∉ H) :
    ∃ y ∈ H, (∀ v ∈ H, B v y = 0) ∧ B x y ≠ 0 ∧
      Function.Injective (embed x y) ∧
      embed x y gX = x ∧ embed x y gZ = y ∧ embed x y gXZ = x + y ∧
      (∀ p q, embed x y (add p q) = embed x y p + embed x y q) ∧
      (∀ p q, B (embed x y p) (embed x y q) ≠ 0 ↔ chiB p q = true) := by
  have ex : ∃ y ∈ B.orthogonal H, B x y ≠ 0 := by
    by_contra! h
    apply hx
    rw [← LinearMap.BilinForm.orthogonal_orthogonal nd a.isRefl H]
    exact fun y hy => a.isRefl x y (h y hy)
  obtain ⟨y,hy,e⟩ := ex
  have inc := (Block.one_missing a nd H codim).2.2
  refine ⟨y,inc hy,hy,e,separates a e,?_,?_,?_,fuse x y,?_⟩
  · simp [embed, gX, bit]
  · simp [embed, gZ, bit]
  · simp [embed, gXZ, bit]
  · intro p q
    rw [pairing a x y]
    cases chiB p q <;> simp [bit, e]

end Otherness.Charge

#print axioms Otherness.Block.plane
#print axioms Otherness.Block.paired_rank
#print axioms Otherness.Block.same_answers
#print axioms Otherness.Block.silent_eq
#print axioms Otherness.Block.silent_top
#print axioms Otherness.Block.rank_mod_radical
#print axioms Otherness.Block.even_quotient
#print axioms Otherness.Block.deletion
#print axioms Otherness.Block.one_missing
#print axioms Otherness.Block.carrier
#print axioms Otherness.Charge.bit_add
#print axioms Otherness.Charge.bit_cross
#print axioms Otherness.Charge.fuse
#print axioms Otherness.Charge.pairing
#print axioms Otherness.Charge.separates
#print axioms Otherness.Charge.missing_cell

