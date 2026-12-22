import NineEditBoundary
import Mathlib.Data.Nat.Prime.Basic
open Finset
namespace QB.Space
open scoped Classical

theorem forceSize (m : ℕ) (q a b : ℤ) (hq : q = 2^m) (prod : a*b = q^2)
    (lo : q < 2*a) (hi : q ≤ b) : a = q ∧ b = q := by
  have pos : 0 < q := hq.symm ▸ pow_pos (by decide : (0:ℤ) < 2) m
  have e : a.toNat * b.toNat = (2:ℕ)^(m*2) := by
    have h : (a.toNat:ℤ) * b.toNat = (2:ℤ)^(m*2) := by
      rw [Int.toNat_of_nonneg (by omega : 0 ≤ a),Int.toNat_of_nonneg (by omega : 0 ≤ b),
        prod,hq,pow_mul]
    exact_mod_cast h
  obtain ⟨k,_,ek⟩ := (Nat.dvd_prime_pow Nat.prime_two).mp (show a.toNat ∣ 2^(m*2) from ⟨_,e.symm⟩)
  have ea : a = 2^k := by
    have x : (a.toNat:ℤ) = (2:ℤ)^k := by exact_mod_cast ek
    omega
  have l : m ≤ k := by
    by_contra! no
    have r := pow_le_pow_right₀ (by decide : (1:ℤ) ≤ 2) (show k+1 ≤ m by omega)
    rw [pow_succ] at r
    omega
  have j : q ≤ a := by rw [hq,ea]; exact pow_le_pow_right₀ (by decide) l
  constructor <;> nlinarith

variable {V : Type} [Fintype V] (A : Space V) (R : V → ℤ)
noncomputable def contacts (x : V) : ℤ := if ∀ r, R r = 1 → A.b x r = -1 then 1 else 0
noncomputable def flat (p x : V) : ℤ :=
  if ∀ y, A.contacts R y = 1 → A.b x y = A.b x p then 1 else 0

theorem contactWalsh (p : V) (hp : A.contacts R p = 1) (x : V) :
    A.W (A.contacts R) x = (∑ y, A.contacts R y) * (A.flat R p x * A.b x p) := by
  unfold flat
  split
  · rename_i u
    rw [one_mul,sum_mul]
    apply sum_congr rfl
    intro y _
    by_cases e : A.contacts R y = 1
    · rw [u y e]
    · have z : A.contacts R y = 0 := by unfold contacts at *; split_ifs at * <;> simp_all
      rw [z,zero_mul,zero_mul]
  · rename_i no
    push Not at no
    obtain ⟨y,hy,d⟩ := no
    have neg : A.b x (A.add y p) = -1 := by
      rw [A.mul]
      rcases A.unit x y with i|i <;> rcases A.unit x p with j|j <;> simp_all
    have u (z : V) : A.contacts R (A.add (A.add y p) z) = A.contacts R z := by
      have eq (r : V) (hr : R r = 1) : A.b (A.add (A.add y p) z) r = A.b z r := by
        have v (t : V) (h : A.contacts R t = 1) : A.b r t = -1 := by
          unfold contacts at h
          split at h
          · rename_i a; rw [A.sym]; exact a r hr
          · contradiction
        rw [A.sym,A.mul,A.mul,v y hy,v p hp,A.sym z r]
        ring
      unfold contacts
      split_ifs <;> first | rfl | grind
    have l := A.shift (fun t => A.contacts R t * A.b x t) (A.add y p)
    have nb (t : V) : A.b x (A.add (A.add y p) t) = -A.b x t := by rw [A.mul,neg,neg_one_mul]
    simp only [u,nb,mul_neg,sum_neg_distrib] at l
    rw [zero_mul,mul_zero]
    unfold W
    omega
end QB.Space
