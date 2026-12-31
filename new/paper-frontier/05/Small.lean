-- Lean 4.15.0 core, no external packages
namespace Frontier05

-- The pairing inequality for one consecutive pair in B2 after clearing denominators.
theorem paired (a b x y : Nat) (hab : b ≤ a) (hxy : y ≤ x) :
    (a-b)*x + b*y ≤ a*x := by
  calc
    _ ≤ (a-b)*x + b*x := Nat.add_le_add_left (Nat.mul_le_mul_left _ hxy) _
    _ = a*x := by rw [← Nat.add_mul, Nat.sub_add_cancel hab]

-- Elimination of the rank-nine trace alternatives, after cyclically rotating
-- the unique real trace into position. sign is the real trace.
theorem nine (a b : Nat) (s : Int) (hr : a+b+b=9)
    (ht : (a:Int)-b = s) (hs : s = 3 ∨ s = -3) :
    (s = 3 ∧ a = 5 ∧ b = 2) ∨ (s = -3 ∧ a = 1 ∧ b = 4) := by
  omega

-- Exact joint second moment after multiplying through by positive denominators.
-- p/q is the marginal purity. c/d is the observed collision probability.
theorem joint (p q c d : Nat) (hq : 0 < q) (hd : 0 < d)
    (h : 12*c*q = (q+2*p)*d) : 4*c = d ↔ p = q := by
  have h' : 3*(4*c)*q = (q+2*p)*d := by rw [← Nat.mul_assoc 3 4]; exact h
  constructor
  · intro hc
    rw [hc, Nat.mul_right_comm] at h'
    have := Nat.eq_of_mul_eq_mul_right hd h'
    omega
  · intro he
    rw [he, show q + 2*q = 3*q by omega, Nat.mul_right_comm 3 q d] at h'
    have := Nat.eq_of_mul_eq_mul_right hq h'
    omega

-- Reversal character cancellation for all symmetric measurements.
theorem evenCharacter {A : Type} (w : Bool → Bool → A) (flip : ∀ i j, w (!i) j = w i j)
    (score : A → Int) :
    score (w true true) - score (w false true) -
    score (w true false) + score (w false false) = 0 := by
  have h : ∀ j, w true j = w false j := flip false
  rw [h, h]
  omega

#print axioms paired
#print axioms nine
#print axioms joint
#print axioms evenCharacter
-- Full four-slot inversion-even kernel of the two-triangle fibre.
theorem kernel (a b c d : Int) (h : a = d) (g : b = c) :
    a+b+c+d=0 ↔ ∃ t : Int, a=t ∧ b= -t ∧ c= -t ∧ d=t := by
  constructor
  · intro hz
    exact ⟨a, by omega⟩
  · rintro ⟨t,ht⟩
    omega

-- T3, local extension for arbitrary counts followed by iteration.
theorem choose (a b c : Nat) (h : a+b+c ≤ 5) :
    a ≤ 1 ∨ b ≤ 1 ∨ c ≤ 1 := by omega

def cost : List (Nat × Nat × Nat) → Nat
  | [] => 0
  | (a,b,c)::xs => min a (min b c) + cost xs

theorem reinsert (xs : List (Nat × Nat × Nat))
    (h : ∀ t ∈ xs, t.1 + t.2.1 + t.2.2 ≤ 5) : cost xs ≤ xs.length := by
  induction xs with
  | nil => exact Nat.le_refl _
  | cons t xs ih =>
    obtain ⟨a,b,c⟩ := t
    have ht := choose a b c (h _ (List.mem_cons_self ..))
    have hx := ih (fun t hm => h t (List.mem_cons_of_mem _ hm))
    simp only [cost, List.length_cons]
    omega

#print axioms kernel
#print axioms reinsert
end Frontier05
