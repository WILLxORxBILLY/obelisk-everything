import Anchors
import Mathlib.Algebra.Group.Subgroup.Lattice

/-! Two fixed involutions on one register. Words form the subgroup they
generate. Every commutator is an even translation, seen against F. A
commutator centralizing both words must vanish when GF has infinite order. -/
namespace Obelisk.Transfer.Dihedral
open Obelisk.One Obelisk.Transfer.Anchors

section Algebra
variable {M : Type*} [Group M] {F G : M}

def words (F G : M) : Subgroup M := Subgroup.closure {F,G}

theorem first_mem (F G : M) : F ∈ words F G :=
  Subgroup.subset_closure (Set.mem_insert _ _)

theorem second_mem (F G : M) : G ∈ words F G :=
  Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_singleton _))

local notation "T" => (G * F)

theorem power_mem (F G : M) (n : ℤ) : (G * F)^n ∈ words F G :=
  (words F G).zpow_mem ((words F G).mul_mem (second_mem F G) (first_mem F G)) n

theorem shift_shift (F G : M) (m n : ℤ) :
    (G*F)^m * (G*F)^n = (G*F)^(m+n) := (zpow_add _ _ _).symm

theorem shift_flip (F G : M) (m n : ℤ) :
    (G*F)^m * ((G*F)^n * F) = (G*F)^(m+n) * F := by
  rw [← mul_assoc,← zpow_add]

variable (ff : F * F = 1) (gg : G * G = 1)
include ff gg

theorem through (n : ℤ) : F * T^n = T^(-n) * F := by
  have fi := (mul_eq_one_iff_eq_inv.mp ff).symm
  have gi := (mul_eq_one_iff_eq_inv.mp gg).symm
  have conj : F * T * F⁻¹ = T⁻¹ := by
    rw [mul_inv_rev,← mul_assoc,mul_inv_cancel_right,fi,gi]
  rw [zpow_neg,← inv_zpow,← conj,conj_zpow,inv_mul_cancel_right]

theorem flip_shift (m n : ℤ) : (T^m * F) * T^n = T^(m-n) * F := by
  rw [mul_assoc,through ff gg,← mul_assoc,← zpow_add,sub_eq_add_neg]

theorem flip_flip (m n : ℤ) : (T^m * F) * (T^n * F) = T^(m-n) := by
  rw [← mul_assoc,flip_shift ff gg,mul_assoc,ff,mul_one]

theorem normal (w : M) : w ∈ words F G ↔ ∃ n : ℤ, w = T^n ∨ w = T^n * F := by
  constructor
  · intro hw
    induction hw using Subgroup.closure_induction with
    | mem x hx =>
      rcases Set.mem_insert_iff.mp hx with rfl | hg
      · exact ⟨0,.inr (by rw [zpow_zero,one_mul])⟩
      · rw [Set.mem_singleton_iff.mp hg]
        exact ⟨1,.inr (by rw [zpow_one,mul_assoc,ff,mul_one])⟩
    | one => exact ⟨0,.inl (zpow_zero _).symm⟩
    | mul x y _ _ hx hy =>
      obtain ⟨m,rfl|rfl⟩ := hx <;> obtain ⟨n,rfl|rfl⟩ := hy
      · exact ⟨m+n,.inl (shift_shift ..)⟩
      · exact ⟨m+n,.inr (shift_flip ..)⟩
      · exact ⟨m-n,.inr (flip_shift ff gg _ _)⟩
      · exact ⟨m-n,.inl (flip_flip ff gg _ _)⟩
    | inv x _ hx =>
      obtain ⟨m,rfl|rfl⟩ := hx
      · exact ⟨-m,.inl (zpow_neg _ _).symm⟩
      · have same := flip_flip ff gg m m
        rw [sub_self,zpow_zero] at same
        exact ⟨m,.inr (mul_eq_one_iff_eq_inv.mp same).symm⟩
  · rintro ⟨n,rfl|rfl⟩
    · exact power_mem F G n
    · exact (words F G).mul_mem (power_mem F G n) (first_mem F G)

omit ff gg in
theorem K_iff (a b v : M) : K a b = v ↔ a * b = v * (b * a) := by
  rw [K,mul_inv_eq_iff_eq_mul,mul_inv_eq_iff_eq_mul,mul_assoc]

theorem response_sf (m n : ℤ) : K (T^m) (T^n * F) = T^(2*m) := by
  rw [K_iff,shift_flip,flip_shift ff gg,shift_flip,show 2*m + (n-m) = m+n by omega]

theorem response_fs (m n : ℤ) : K (T^m * F) (T^n) = T^(2*(-n)) := by
  rw [K_iff,flip_shift ff gg,shift_flip,shift_flip,show 2*(-n) + (n+m) = m-n by omega]

theorem response_ff (m n : ℤ) : K (T^m * F) (T^n * F) = T^(2*(m-n)) := by
  rw [K_iff,flip_flip ff gg,flip_flip ff gg,shift_shift,show 2*(m-n) + (n-m) = m-n by omega]

theorem even {a b : M} (ha : a ∈ words F G) (hb : b ∈ words F G) :
    ∃ n : ℤ, K a b = T^(2*n) := by
  obtain ⟨m,rfl|rfl⟩ := (normal ff gg a).mp ha <;>
    obtain ⟨n,rfl|rfl⟩ := (normal ff gg b).mp hb
  · refine ⟨0,?_⟩
    rw [mul_zero,zpow_zero,quiet]
    exact (Commute.refl T).zpow_zpow m n
  · exact ⟨m,response_sf ff gg _ _⟩
  · exact ⟨-n,response_fs ff gg _ _⟩
  · exact ⟨m-n,response_ff ff gg _ _⟩

theorem at_F (n : ℤ) : K (T^n) F = T^(2*n) := by
  simpa only [zpow_zero,one_mul] using response_sf ff gg n 0

theorem covers {a b : M} (ha : a ∈ words F G) (hb : b ∈ words F G) :
    ∃ w ∈ words F G, K a b = K w F := by
  obtain ⟨n,hn⟩ := even ff gg ha hb
  exact ⟨T^n,power_mem F G n,hn.trans (at_F ff gg n).symm⟩

theorem commute_flip (inj : Function.Injective (fun n : ℤ => (G * F)^n)) {m n : ℤ} (h : Commute (T^m) (T^n * F)) : T^m = 1 := by
  have e := h.eq
  rw [shift_flip,flip_shift ff gg] at e
  have eq : m + n = n - m := inj (mul_right_cancel e)
  rw [show m = 0 by omega,zpow_zero]

theorem central (inj : Function.Injective (fun n : ℤ => (G * F)^n)) {a b : M} (ha : a ∈ words F G) (hb : b ∈ words F G)
    (ca : Commute (K a b) a) (cb : Commute (K a b) b) : K a b = 1 := by
  obtain ⟨k,hk⟩ := even ff gg ha hb
  rw [hk] at ca cb
  obtain ⟨m,rfl|rfl⟩ := (normal ff gg a).mp ha
  · obtain ⟨n,rfl|rfl⟩ := (normal ff gg b).mp hb
    · exact (quiet ..).mpr ((Commute.refl T).zpow_zpow m n)
    · exact hk.trans (commute_flip ff gg inj cb)
  · exact hk.trans (commute_flip ff gg inj ca)

end Algebra

section Exchange
variable {P : Type} {H : Op P} (h : Axiom H) {i o e : P}
local notation "F" => (act h i o)
local notation "G" => (act h i e)

theorem free_shift (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e) :
    Function.Injective (fun n : ℤ => (G * F)^n) := by
  intro m n eq
  exact orbit_inj h io ie oe io.symm (DFunLike.congr_fun eq o)

theorem one_register (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e)
    {a b : Equiv.Perm P} (ha : a ∈ words F G) (hb : b ∈ words F G)
    (ca : Commute (K a b) a) (cb : Commute (K a b) b) : K a b = 1 :=
  central (square h i o) (square h i e) (free_shift h io ie oe) ha hb ca cb

theorem two_blocks (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e) :
    K G F ≠ 1 ∧ K (G * F) F = K G F ∧
    K (G * G) F = 1 ∧ K ((G * F) * G) F ≠ 1 := by
  have bad := noncommute h io ie oe
  have ff := square h i o
  have gg := square h i e
  have read : K (G * F) F = K G F := by
    rw [K,K,mul_inv_rev,act_inv,act_inv,mul_assoc G F F,ff,mul_one]
    simp only [mul_assoc]
  refine ⟨?_,read,by rw [gg,quiet]; exact Commute.one_left _,(quiet ..).not.mpr bad⟩
  intro zero
  have eq := ((quiet ..).mp zero).eq
  apply bad
  rw [eq,mul_assoc,gg,mul_one]

end Exchange
end Obelisk.Transfer.Dihedral
#print axioms Obelisk.Transfer.Dihedral.normal
#print axioms Obelisk.Transfer.Dihedral.even
#print axioms Obelisk.Transfer.Dihedral.covers
#print axioms Obelisk.Transfer.Dihedral.one_register
#print axioms Obelisk.Transfer.Dihedral.two_blocks
