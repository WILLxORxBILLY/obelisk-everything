import Boundary
/-! A visible Klein-four translation with a cyclic internal coordinate.
The directed cycle on the active labels is a choice for these witnesses.
An edge and its reverse add half a turn. -/
namespace Spare
open Shared ObeliskV6.Bridges.ReturnRecovery
def half (k : Nat) := 2^(k+2)
def size (k : Nat) := half k + half k
theorem hpos (k) : 0 < half k := Nat.two_pow_pos _
theorem positive (k) : 0 < size k := by unfold size; have := hpos k; omega
theorem fourDvd (k) : 4 ∣ half k := Nat.pow_dvd_pow 2 (by omega : 2 ≤ k+2)
abbrev S (k : Nat) := V × Fin (size k)
def point (k i : Nat) : Fin (size k) := ⟨i % size k,Nat.mod_lt _ (positive k)⟩
def base (k i : Nat) : S k := (0,point k i)
def inc (k : Nat) (t : V) :=
  if t = 0 then 0 else if t = 1 then half k else if t = 2 then 1 else half k - 1
def jump (k : Nat) (i j : V) := inc k (shift i j)
def step (k : Nat) (x : S k) (a : L) : S k :=
  let j := add x.1 a
  (j,point k (x.2.val + jump k x.1 j))
def low (x : Cell) (a : L) : Cell :=
  let j := add x.1 a
  (j,x.2 + (if shift x.1 j = 2 then 1 else if shift x.1 j = 3 then 3 else 0))
def view (k) (x : S k) : Cell := (x.1,⟨x.2.val % 4,by omega⟩)
theorem opposite (k : Nat) (i : V) (a : L) :
    jump k i (add i a) + jump k (add i a) i = half k := by
  have p : ∀ x b, let u := shift x (add x b); let v := shift (add x b) x
                   (u = 0 ∧ v = 1) ∨ (u = 1 ∧ v = 0) ∨ (u = 2 ∧ v = 3) ∨ (u = 3 ∧ v = 2) := by decide
  have h := hpos k
  unfold jump
  rcases p i a with ⟨l,r⟩|⟨l,r⟩|⟨l,r⟩|⟨l,r⟩ <;> rw [l,r] <;> simp [inc] <;> omega
theorem twice (k) (x : S k) (a : L) :
    run (step k) x [a,a] = (x.1,point k (x.2.val + half k)) := by
  have e : ∀ v b, add (add v b) b = v := by decide
  change (add (add x.1 a) a,point k ((x.2.val+jump k x.1 (add x.1 a)) % size k +
    jump k (add x.1 a) (add (add x.1 a) a))) = _
  rw [e]
  refine Prod.ext rfl ?_
  apply Fin.ext
  simp only [point]
  rw [Nat.mod_add_mod,Nat.add_assoc,opposite]
theorem period (k) : Four (step k) := by
  intro x a
  change run (step k) (run (step k) x [a,a]) [a,a] = x
  rw [twice,twice]
  refine Prod.ext rfl ?_
  apply Fin.ext
  change ((x.2.val+half k)%size k + half k)%size k = x.2.val
  rw [Nat.mod_add_mod,Nat.add_assoc,show half k + half k = size k from rfl,Nat.add_mod_right,Nat.mod_eq_of_lt x.2.isLt]
theorem repeatMoves (k) (x : S k) (a : L) : run (step k) x [a,a] ≠ x := by
  rw [twice]
  intro e
  have q := congrArg (fun p : S k => p.2.val) e
  change (x.2.val+half k)%size k = x.2.val at q
  have p := hpos k
  have b := x.2.isLt
  unfold size at *
  by_cases h : x.2.val+half k < half k + half k
  · rw [Nat.mod_eq_of_lt h] at q; omega
  · rw [Nat.mod_eq_sub_mod (by omega),Nat.mod_eq_of_lt (by omega)] at q; omega
theorem lowStep (k) (x : S k) (a : L) : view k (step k x a) = low (view k x) a := by
  have h : half k % 4 = 0 := Nat.mod_eq_zero_of_dvd (fourDvd k)
  have p := hpos k
  have l : ∀ t : V, inc k t % 4 = (if t = 2 then 1 else if t = 3 then 3 else 0) := by
    intro t
    have f : t = 0 ∨ t = 1 ∨ t = 2 ∨ t = 3 := by revert t; decide
    rcases f with rfl|rfl|rfl|rfl <;> simp [inc,h] <;> omega
  refine Prod.ext rfl ?_
  apply Fin.ext
  let t := shift x.1 (add x.1 a)
  change ((x.2.val + inc k t) % size k) % 4 =
    (x.2.val%4 + (if t = 2 then (1 : V) else if t = 3 then 3 else 0).val)%4
  rw [Nat.mod_mod_of_dvd _ (show 4 ∣ size k from Nat.dvd_add (fourDvd k) (fourDvd k)),
      Nat.add_mod,l]
  split <;> first | rfl | split <;> rfl
theorem lowRun (k) (x : S k) (w : W) :
    view k (run (step k) x w) = run low (view k x) w := by
  induction w generalizing x with
  | nil => rfl
  | cons a w ih =>
    exact (ih (step k x a)).trans (congrArg (fun z => run low z w) (lowStep k x a))
def machine (k) : Device (S k) :=
  ⟨base k 0,Prod.fst,step k,rfl,fun _ _ => rfl,revFour (period k)⟩
set_option maxHeartbeats 10000000
set_option synthInstance.maxSize 4096
theorem meets (k) : Strong (machine k) := by
  have test : ∀ i j : V, ∀ a b c : L, a ≠ b → a ≠ c → b ≠ c →
      run low (i,j) [a,b,c] ≠ (i,j) ∧ run low (i,j) [a,b] ≠ run low (i,j) [b,a] ∧
      run low (i,j) [a,b,a,b] ≠ (i,j) ∧ ∀ d, run low (i,j) [a,b,c] ≠ run low (i,j) [d,d] := by
    decide +kernel
  have carry (x : S k) (u v : W)
      (h : run low (view k x) u ≠ run low (view k x) v) :
      run (step k) x u ≠ run (step k) x v := by
    intro e
    apply h
    rw [← lowRun,← lowRun,e]
  refine ⟨period k,?_,?_⟩
  · intro x a b c i j l
    obtain ⟨t,o,f,_⟩ := test (view k x).1 (view k x).2 a b c i j l
    exact ⟨repeatMoves k x a,carry x _ [] t,carry x _ _ o,carry x _ [] f⟩
  · intro x a b c d i j l
    exact carry x _ _ ((test (view k x).1 (view k x).2 a b c i j l).2.2.2 d)
end Spare
