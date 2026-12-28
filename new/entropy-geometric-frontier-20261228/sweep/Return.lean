import Mathlib.Data.Fintype.Card
import Mathlib.Logic.Function.Iterate
import Mathlib.Data.Nat.ModEq
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Tactic.Ring
open Function

/-! A half-period reversal of a single binary query is a test for
    complete circulation. The size premise is on the return fibre,
    including every controller variable that affects the future. -/
set_option autoImplicit false
namespace SweepReturn

theorem period_dvd (d : ℕ) (a : ℕ → Bool)
    (flip : ∀ i, a (i + 2^d) = !(a i)) (m : ℕ)
    (same : ∀ i, a (i+m) = a i) : 2^(d+1) ∣ m := by
  induction d generalizing a m with
  | zero =>
    have h (j : ℕ) : a (2*j) = a 0 := by
      induction j with
      | zero => rfl
      | succ j ih =>
        rw [show 2*(j+1) = 2*j+2^0+2^0 by omega, flip,flip,Bool.not_not,ih]
    have e : 2 ∣ m := by
      by_contra hn
      have p := same 0
      rw [show 0+m = 2*(m/2)+2^0 by omega, flip,h] at p
      cases hv : a 0 <;> simp [hv] at p
    exact e
  | succ d ih =>
    have e : 2 ∣ m := by
      by_contra hn
      have walk (k : ℕ) (i : ℕ) : a (i + k*m) = a i := by
        induction k with
        | zero => simp
        | succ k h => rw [Nat.succ_mul, ← add_assoc,same,h]
      have twice (k : ℕ) (i : ℕ) : a (i+k*(2*2^(d+1))) = a i := by
        induction k with
        | zero => simp
        | succ k h =>
          rw [Nat.succ_mul, two_mul (2^(d+1)), ← add_assoc, ← add_assoc,
              flip,flip,Bool.not_not, ← two_mul, h]
      have eq := walk (2^(d+1)) 0
      have fact : 0 + 2^(d+1)*m = 2^(d+1)+(m/2)*(2*2^(d+1)) := by
        conv => lhs; rw [show m = 1+2*(m/2) by omega]
        ring
      rw [fact,twice, ← zero_add (2^(d+1)), flip] at eq
      cases hv : a 0 <;> simp [hv] at eq
    obtain ⟨j,rfl⟩ := e
    have half := ih (fun n => a (2*n)) (by
      intro i
      rw [Nat.mul_add, ← Nat.pow_succ', flip]) j (by
      intro i
      rw [Nat.mul_add, same])
    rw [Nat.pow_succ']
    exact Nat.mul_dvd_mul_left 2 half

variable {X : Type} {d : ℕ} (R : X → X) (h : X → Bool)
def Test (d : ℕ) := ∀ x, h (R^[2^d] x) = !(h x)
def past (x : X) (n : ℕ) := h (R^[n] x)

theorem separates {d : ℕ} (test : Test R h d) (x : X)
    (i j : Fin (2^(d+1))) (eq : ∀ k < 2^d, past R h x (i.val+k) = past R h x (j.val+k)) :
    i = j := by
  have fl (n : ℕ) : past R h x (n+2^d) = !(past R h x n) := by
    unfold past
    rw [add_comm,iterate_add_apply,test]
  have ext (k : ℕ) : past R h x (i.val+k) = past R h x (j.val+k) := by
    induction k using Nat.strong_induction_on with
    | ind k ih =>
      by_cases lt : k < 2^d
      · exact eq k lt
      have pos : 0 < 2^d := Nat.pow_pos (by decide)
      have a := ih (k-2^d) (by omega)
      rw [show i.val+k = i.val+(k-2^d)+2^d by omega,
          show j.val+k = j.val+(k-2^d)+2^d by omega, fl, fl, a]
  have bound (u v : Fin (2^(d+1))) (le : u ≤ v)
      (e : ∀ k, past R h x (u.val+k) = past R h x (v.val+k)) : u = v := by
    have dv := period_dvd d (fun n => past R h x (u.val+n))
      (by intro n; simp only [← add_assoc, fl]) (v.val-u.val) (by
        intro n
        have l : u.val ≤ v.val := le
        rw [show u.val+(n+(v.val-u.val)) = v.val+n by omega, e])
    have z := Nat.eq_zero_of_dvd_of_lt dv (by omega)
    exact Fin.ext (by omega)
  rcases le_total i j with le|le
  · exact bound i j le ext
  · exact (bound j i le (fun k => (ext k).symm)).symm

theorem visits [Fintype X] (size : Fintype.card X = 2^(d+1)) (test : Test R h d) (x : X) :
    Bijective (fun i : Fin (2^(d+1)) => R^[i.val] x) := by
  apply (Fintype.bijective_iff_injective_and_card _).mpr
  refine ⟨?_,by rw [Fintype.card_fin,size]⟩
  intro i j eq
  change R^[i.val] x = R^[j.val] x at eq
  apply separates R h test x i j
  intro k _
  unfold past
  rw [add_comm i.val,add_comm j.val,iterate_add_apply,iterate_add_apply,eq]

/-- A reusable observation string over one half of the period already
    separates every pair of actual states, even if R was not assumed injective. -/
theorem recovered [Fintype X] (size : Fintype.card X = 2^(d+1)) (test : Test R h d) :
    Injective (fun x : X => fun k : Fin (2^d) => past R h x k.val) := by
  intro x y same
  obtain ⟨i, hi⟩ := (visits R h size test x).2 x
  obtain ⟨j, hj⟩ := (visits R h size test x).2 y
  change R^[i.val] x = x at hi
  change R^[j.val] x = y at hj
  have e : i=j := by
    apply separates R h test x
    intro k hk
    unfold past
    rw [add_comm i.val,add_comm j.val,iterate_add_apply,iterate_add_apply,hi,hj]
    exact congrFun same ⟨k,hk⟩
  rw [e] at hi
  exact hi.symm.trans hj

#print axioms period_dvd
#print axioms separates
#print axioms visits
#print axioms recovered
end SweepReturn
