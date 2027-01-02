import Std
set_option autoImplicit false
namespace Copies
variable {S : Type}

/-- No operation, equality test, finite carrier or time parameter required. -/
theorem two_four (a b c d : S) (diff : b ≠ d)
    (h : a = b → b = c) (k : a = c → b = d) (l : b = c → c = d) :
    a ≠ b ∧ a ≠ c ∧ b ≠ c := by
  have z : b ≠ c := fun e => diff (e.trans (l e))
  exact ⟨fun e => z (h e), fun e => diff (k e), z⟩

theorem binary_hidden (a b c : S) (f : S → Bool)
    (h : a ≠ b ∧ a ≠ c ∧ b ≠ c) :
    ∃ x y : S, x ≠ y ∧ f x = f y := by
  by_cases u : f a = f b
  · exact ⟨a,b,h.1,u⟩
  by_cases v : f a = f c
  · exact ⟨a,c,h.2.1,v⟩
  refine ⟨b,c,h.2.2,?_⟩
  cases ea : f a <;> cases eb : f b <;> cases ec : f c <;> simp_all

/-- s i denotes the record for i+1 copies. -/
def Reuse (s : Nat → S) := ∀ i j, s i = s j → s (i+1) = s (j+1)

theorem shift {s : Nat → S} (h : Reuse s) (i j : Nat)
    (e : s i = s j) (n : Nat) : s (i+n) = s (j+n) := by
  induction n with
  | zero => exact e
  | succ n ih => exact h _ _ ih

theorem multiple {s : Nat → S} (h : Reuse s) (i j p : Nat)
    (hp : i ≤ p) (hij : i < j) (e : s i = s j) (k : Nat) :
    s p = s (p+(j-i)*k) := by
  induction k with
  | zero => simp
  | succ k ih =>
    refine ih.trans ?_
    have w := shift h i j e (p-i+(j-i)*k)
    rw [Nat.mul_succ]
    exact (congrArg s (show p+(j-i)*k = i+(p-i+(j-i)*k) by omega)).trans
      (w.trans (congrArg s (by omega)))

/-- At least m distinct records when every smaller gap divides d.
    This is the lower bound in the Single Difference Theorem. -/
theorem lower {s : Nat → S} (h : Reuse s) (p d m : Nat)
    (size : m ≤ p+2) (divides : ∀ t, 0 < t → t < m → t ∣ d)
    (diff : s p ≠ s (p+d)) (i j : Fin m) (e : s i.val = s j.val) : i = j := by
  have no (x y : Nat) (hxy : x < y) (hy : y < m) (eq : s x = s y) : False := by
    obtain ⟨k,hk⟩ := divides (y-x) (by omega) (by omega)
    apply diff
    rw [hk]
    exact multiple h x y p (by omega) hxy eq k
  apply Fin.ext
  by_cases a : i.val < j.val
  · exact False.elim (no _ _ a j.isLt e)
  by_cases b : j.val < i.val
  · exact False.elim (no _ _ b i.isLt e.symm)
  omega

/-- Both upper constructions, as one-copy extensions on positive counts. -/
theorem cap_reuse (m : Nat) : Reuse (fun i => min m (i+1)) := by
  intro i j e
  dsimp at *
  omega

theorem cap_diff (p d : Nat) (hd : 0 < d) :
    min (p+2) (p+1) ≠ min (p+2) (p+d+1) := by omega

theorem mod_reuse (m : Nat) : Reuse (fun i => (i+1)%m) := by
  intro i j e
  dsimp at *
  rw [Nat.add_mod (i+1) 1, Nat.add_mod (j+1) 1, e]

theorem mod_diff (p d m : Nat) (hd : ¬m ∣ d) :
    (p+1)%m ≠ (p+d+1)%m := by
  intro e
  have qm := Nat.mod_add_div (p+1) m
  have qn := Nat.mod_add_div (p+d+1) m
  apply hd
  refine ⟨(p+d+1)/m - (p+1)/m,?_⟩
  rw [Nat.mul_sub]
  omega

#print axioms two_four
#print axioms binary_hidden
#print axioms lower
#print axioms cap_reuse
#print axioms cap_diff
#print axioms mod_reuse
#print axioms mod_diff
end Copies
