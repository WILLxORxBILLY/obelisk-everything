import Rings
namespace Spare
open Shared ObeliskV6.Bridges.ReturnRecovery
def wheel : W := [0,2,1,0,0]
def turns : Nat → W
  | 0 => []
  | n+1 => turns n ++ wheel
def out (i : V) : W :=
  if i = 0 then [] else if i = 1 then [0] else if i = 2 then [1] else [2]
theorem baseMod (k x) : base k (x % size k) = base k x := by
  unfold base point
  simp only [Nat.mod_mod]
theorem advance (k x : Nat) : run (step k) (base k x) wheel = base k (x+1) := by
  have e : run (step k) (base k x) [0,2,1] = base k (x+1+half k) := by
    have go (i j : V) (a : L) (v n : Nat) (b : add i a = j) (r : jump k i j = n) :
        step k (i,point k v) a = (j,point k (v+n)) := by
      unfold step
      simp only [b,r,point,Nat.mod_add_mod]
    change step k (step k (step k (0,point k x) 0) 2) 1 = _
    rw [go 0 1 0 x 0 (by decide) rfl,Nat.add_zero,go 1 2 2 x 1 (by decide) rfl,
        go 2 0 1 (x+1) (half k) (by decide) rfl]
    rfl
  change run (step k) (run (step k) (base k x) [0,2,1]) [0,0] = _
  rw [e,twice]
  change base k ((x+1+half k)%size k + half k) = _
  rw [← baseMod k (_ + half k),Nat.mod_add_mod,Nat.add_assoc,
      show half k + half k = size k from rfl,Nat.add_mod_right,baseMod]
theorem roll (k x n) : run (step k) (base k x) (turns n) = base k (x+n) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [turns]
    exact (List.foldl_append).trans ((congrArg (fun y => run (step k) y wheel) ih).trans (advance k _))
theorem departure (k x i) :
    run (step k) (base k x) (out i) = (i,point k x) := by
  have f : ∀ a : L, step k (base k x) a = (key a,point k x) := by
    intro a
    have e : ∀ b, add 0 b = key b := by decide
    have h : ∀ v, jump k 0 v = 0 := fun v => rfl
    change (add 0 a,point k (x % size k + jump k 0 (add 0 a))) = _
    rw [e,h,Nat.add_zero]
    simp [point]
  have cases4 : ∀ j : V, j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 := by decide
  rcases cases4 i with rfl|rfl|rfl|rfl
  · rfl
  · exact f 0
  · exact f 1
  · exact f 2
theorem reached (k) (x : S k) : read (machine k) (turns x.2.val ++ out x.1) = x := by
  rw [joinRun]
  change run (step k) (run (step k) (base k 0) (turns x.2.val)) (out x.1) = x
  rw [roll,Nat.zero_add,departure]
  exact Prod.ext rfl (Fin.ext (Nat.mod_eq_of_lt x.2.isLt))

theorem multiple (n d : Nat) (h : d % (2^n*2) ≠ 0) :
    ∃ r, (r*d) % (2^n*2) = 2^n := by
  induction n with
  | zero => exact ⟨1,by simp at h ⊢; omega⟩
  | succ n ih =>
    have p := Nat.two_pow_pos (n+1)
    by_cases b : d % (2^(n+1)) = 0
    · have t := Nat.mod_lt d (by omega : 0 < 2^(n+1)*2)
      have e := Nat.mod_mod_of_dvd d (show 2^(n+1) ∣ 2^(n+1)*2 from ⟨2,rfl⟩)
      rw [b] at e
      refine ⟨1,?_⟩
      rw [Nat.one_mul]
      by_cases a : d%(2^(n+1)*2) < 2^(n+1)
      · rw [Nat.mod_eq_of_lt a] at e; contradiction
      · rw [Nat.mod_eq_sub_mod (by omega), Nat.mod_eq_of_lt (by omega)] at e
        omega
    · rw [Nat.pow_succ] at b
      obtain ⟨r,hr⟩ := ih b
      refine ⟨2*r,?_⟩
      rw [Nat.mul_assoc,Nat.pow_succ, Nat.mul_comm (2^n*2) 2,Nat.mul_mod_mul_left,hr,Nat.mul_comm]
end Spare
