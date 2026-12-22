import Concentrate
import Crash
open Finset
namespace QB.Space
variable {V : Type} [Fintype V] (A : Space V) (P R : V → ℤ)
theorem readColumns (q : ℤ) (hq : 16 ≤ q) (size : (Fintype.card V : ℤ) = q^2)
    (pu : ∀ x, P x = 0 ∨ P x = 1) (ru : ∀ y, R y = 0 ∨ R y = 1)
    (pc : 2*(∑ x, P x) = q+2) (rc : 2*(∑ y, R y) = q)
    (cap : 8*(∑ y, R y * A.contacts P y) ≤ 3*q)
    (cheap : 4*tot (fun x y => P x * R y * (1+A.b x y)) ≤ q) :
    4*tot (fun x y => P x * R y * (1+A.b x y)) = q ∧
    ∃ e, P e = 1 ∧ ∀ x y, P x = 1 → R y = 1 → A.b x y = 1 → x = e := by
  let M := fun x y => P x * R y * (1+A.b x y)
  let L := fun y => (∑ x, M x y) - 2*(R y - R y * A.contacts P y)
  have non (x y : V) : 0 ≤ M x y := by
    unfold M
    rcases pu x with i|i <;> rcases ru y with j|j <;> rcases A.unit x y with w|w <;>
      rw [i,j,w] <;> decide
  have pos (y : V) : 0 ≤ L y := by
    have z := sum_nonneg (s := univ) (fun x _ => non x y)
    unfold L
    rcases ru y with ry|ry
    · rw [ry,zero_mul]; omega
    rw [ry,one_mul]
    by_cases b : A.contacts P y = 1
    · omega
    have zero : A.contacts P y = 0 := by unfold contacts at *; split_ifs at b ⊢ <;> omega
    rw [A.contact_iff] at b
    push Not at b
    obtain ⟨x,i,j⟩ := b
    have k : A.b x y = 1 := by rw [A.sym]; exact (A.unit y x).resolve_right j
    have l := single_le_sum (f := fun x => M x y) (fun x _ => non x y) (mem_univ x)
    have n : M x y = 2 := by unfold M; rw [i,ry,k]; decide
    omega
  have score : ∑ y, L y = tot M - 2*((∑ y, R y) - ∑ y, R y * A.contacts P y) := by
    simp only [L,sum_sub_distrib,←mul_sum,tot]
    rw [sum_comm]
  change 4*tot M ≤ q at cheap
  have nn := sum_nonneg (s := univ) (fun y _ => pos y)
  have full : 8*(∑ y, R y * A.contacts P y) = 3*q := by omega
  have few (y : V) (ry : R y = 1) : (∑ x, P x * (1+A.b x y)) ≤ 2 := by
    have l := single_le_sum (f := L) (fun x _ => pos x) (mem_univ y)
    have w : L y ≤ 0 := by omega
    simp only [L,M,ry,mul_one,one_mul] at w
    unfold contacts at w
    split at w <;> omega
  exact ⟨show 4*tot M = q by omega,A.concentrate P R q hq size pu ru pc rc full few⟩
end QB.Space
