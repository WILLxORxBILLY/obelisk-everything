import Std

/-!
Isolation on a list of connected components. Inputs are bounds on actors,
letters, identifications, and available denominator units at p. This
combinatorial implication does not assume or construct a p-adic field.
-/
namespace Unary29

structure Part where
  v : Nat
  d : Nat
  w : Nat
  u : Nat

def tally (f : Part → Nat) (xs : List Part) := (xs.map f).sum

theorem tally_cons (a : Part) (xs : List Part) (f : Part → Nat) :
    tally f (a::xs) = f a + tally f xs := by simp [tally]

def Law (p : Nat) (c : Part) : Prop :=
  1 ≤ c.v ∧ 1 ≤ c.w ∧ c.v ≤ c.d+1 ∧ p*c.u+c.d ≤ c.w ∧ 5*c.w ≤ (2*p+3)*c.v

def Triple (p : Nat) (c : Part) : Prop :=
  c.v = 3 ∧ c.d = 2 ∧ c.u = 1 ∧ c.w = p+2

theorem strict {p : Nat} (hp : 5 < p) {c : Part} (h : Law p c) (hu : 1 ≤ c.u) :
    5*c.u < 2*c.v := by
  unfold Law at h
  rw [Nat.add_mul, Nat.mul_assoc 2 p c.v] at h
  have hm := Nat.mul_le_mul_left p hu
  rw [Nat.mul_one] at hm
  have hv : 2 < c.v := by
    apply Nat.lt_of_not_ge
    intro small
    have hvt := Nat.mul_le_mul_left p small
    rw [Nat.mul_two] at hvt
    omega
  apply Nat.lt_of_not_ge
  intro bad
  have mult := Nat.mul_le_mul_left p bad
  rw [Nat.mul_left_comm p 2, Nat.mul_left_comm p 5] at mult
  omega

theorem localCost {p : Nat} (hp : 5 < p) {c : Part} (h : Law p c) :
    2*c.u ≤ c.d ∧ (p+2)*c.u ≤ c.w := by
  have bound : 2*c.u ≤ c.d := by
    by_cases hu : 1 ≤ c.u
    · have hs := strict hp h hu
      unfold Law at h
      omega
    · omega
  rw [Nat.add_mul]
  unfold Law at h
  omega

theorem localTight {p : Nat} (hp : 5 < p) {c : Part} (h : Law p c)
    (eq : c.w ≤ (p+2)*c.u) : Triple p c := by
  have hu : 1 ≤ c.u := by
    by_cases e : c.u = 0
    · rw [e, Nat.mul_zero] at eq
      unfold Law at h
      omega
    · omega
  have hs := strict hp h hu
  rw [Nat.add_mul] at eq
  unfold Law at h
  have u : c.u = 1 := by omega
  rw [u, Nat.mul_one] at h eq
  unfold Triple
  omega

theorem totalCost {p : Nat} (hp : 5 < p) {xs : List Part} (ok : ∀ c ∈ xs, Law p c) :
    2 * tally Part.u xs ≤ tally Part.d xs ∧
    (p+2) * tally Part.u xs ≤ tally Part.w xs := by
  induction xs with
  | nil => simp [tally]
  | cons a xs ih =>
    have first := localCost hp (ok a (by simp))
    have tail := ih (fun c h => ok c (by simp [h]))
    simp only [tally_cons, Nat.mul_add]
    omega

theorem tight {p : Nat} (hp : 5 < p) {xs : List Part} (ok : ∀ c ∈ xs, Law p c)
    (eq : tally Part.w xs ≤ (p+2)*tally Part.u xs) :
    xs.length = tally Part.u xs ∧
    tally Part.v xs = 3*tally Part.u xs ∧
    tally Part.d xs = 2*tally Part.u xs ∧
    ∀ c ∈ xs, Triple p c := by
  induction xs with
  | nil => simp [tally]
  | cons a xs ih =>
    have ha := ok a (by simp)
    have rest : ∀ c ∈ xs, Law p c := fun c h => ok c (by simp [h])
    have hs := totalCost hp rest
    have here := localCost hp ha
    simp only [tally_cons, Nat.mul_add] at eq
    have c := localTight hp ha (by omega)
    have tail := ih rest (by omega)
    have all : ∀ z ∈ a::xs, Triple p z := by
      intro z hz
      rcases List.mem_cons.mp hz with he|ht
      · rwa [he]
      · exact tail.2.2.2 z ht
    simp only [tally_cons, List.length_cons]
    unfold Triple at c
    exact ⟨by omega, by omega, by omega, all⟩

theorem isolate {p r : Nat} (hp : 5 < p) {xs : List Part} (ok : ∀ c ∈ xs, Law p c)
    (w : tally Part.w xs = (p+2)*r) (enough : r ≤ tally Part.u xs) :
    tally Part.u xs = r ∧ xs.length = r ∧ tally Part.v xs = 3*r ∧
    tally Part.d xs = 2*r ∧ ∀ c ∈ xs, Triple p c := by
  have hs := (totalCost hp ok).2
  rw [w] at hs
  have u := Nat.le_antisymm (Nat.le_of_mul_le_mul_left hs (by omega)) enough
  rw [← u] at w ⊢
  exact ⟨rfl, tight hp ok (by omega)⟩

theorem shortfall {p r : Nat} (hp : 5 < p) {xs : List Part} (ok : ∀ c ∈ xs, Law p c)
    (w : tally Part.w xs = (p+2)*r)
    (bad : ∃ c ∈ xs, ¬ Triple p c) : tally Part.u xs < r := by
  obtain ⟨c,h,z⟩ := bad
  exact Nat.lt_of_not_ge fun e => z ((isolate hp ok w e).2.2.2.2 c h)


theorem actorBound {p : Nat} {xs : List Nat} (bound : ∀ x ∈ xs, 5*x ≤ 2*p+3) :
    5*xs.sum ≤ (2*p+3)*xs.length := by
  induction xs with
  | nil => simp
  | cons a ys ih =>
    have hi := ih (fun x h => bound x (by simp [h]))
    have ha := bound a (by simp)
    rw [List.sum_cons, List.length_cons, Nat.mul_succ, Nat.mul_add]
    omega

theorem fromComponent {p : Nat} {xs : List Nat} {d : Nat}
    (nonempty : 1 ≤ xs.length) (positive : 1 ≤ xs.sum)
    (connected : xs.length ≤ d + 1) (canMerge : d ≤ xs.sum)
    (bound : ∀ x ∈ xs, 5*x ≤ 2*p+3) :
    Law p ⟨xs.length,d,xs.sum,(xs.sum-d)/p⟩ := by
  exact ⟨nonempty,positive,connected,
    Nat.add_le_of_le_sub canMerge (Nat.mul_div_le (xs.sum-d) p),actorBound bound⟩

theorem smallFactorials {r p : Nat} (hp : 5 < p) (hr : r < p-1) :
    (p+2)*r < p*p := by
  have pp : 0 < p*p := Nat.mul_pos (by omega) (by omega)
  have h := Nat.mul_le_mul_left (p+2) (by omega : r ≤ p-2)
  rw [Nat.mul_sub, Nat.add_mul p 2 p, Nat.mul_two (p+2)] at h
  omega

end Unary29
