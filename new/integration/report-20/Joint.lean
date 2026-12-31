import Std

namespace Joint20

def Covers (f : X → Y) (g : X → Z) := ∀ x y, f x = f y → g x = g y

/-- If the common word is injective, collisions also propagate backwards. -/
theorem two_way (f : X → Y) (g : Y → Z) (inj : ∀ a b, g a = g b → a = b)
    (a b : X) : g (f a) = g (f b) ↔ f a = f b :=
  ⟨inj _ _, congrArg g⟩

theorem paid_pair (record : X → Y) (reply : X → Z)
    (out : Y → Z → X) (law : ∀ x, out (record x) (reply x) = x)
    {x y : X} (a : record x = record y) (b : reply x = reply y) : x = y := by
  calc
    x = out (record x) (reply x) := (law x).symm
    _ = out (record y) (reply y) := by rw [a,b]
    _ = y := law y

theorem periodic_collision (f : X → Y) (u : Y → Y) (t : X → X)
    (step : ∀ x, f (t x) = u (f x)) (s : X → Z) (stable : ∀ x, s (t x) = s x)
    (dec : ∀ x y, f x = f y → s x = s y → x = y)
    {x y : X} (same : f x = f y) (ret : t x = x) : t y = y := by
  apply dec
  · rw [step, ← same, ← step, ret]
  · exact stable y

theorem merge_leaks {pc nc pd nd : Nat}
    (fair : pc + pd = nc + nd) (tilt : nc < pc) : pd < nd := by omega

theorem crossing (p q : Nat) (hp : 0 < q) (hu : p ≤ q)
    (eq : (27*q+p)*(27*q+p) = 28*28*p*q) : p = q := by
  obtain ⟨a,ha⟩ := Nat.exists_eq_add_of_le hu
  subst q
  cases a with
  | zero => rfl
  | succ a =>
    simp only [Nat.add_mul, Nat.mul_add, Nat.mul_assoc, Nat.mul_one, Nat.mul_left_comm p 27, Nat.mul_left_comm a 27] at eq
    rw [Nat.mul_comm a p] at eq
    omega

/-- Integer scaling of the dual sign charge. -/
theorem mode_cut (r a b paidPlus paidMinus miss : Nat)
    (joint : r ≤ paidPlus+paidMinus)
    (pos : paidPlus ≤ a*miss) (neg : paidMinus ≤ b*miss) :
    r ≤ (a+b)*miss := by rw [Nat.add_mul]; omega

theorem agreement_capacity (m n r : Nat) (h : r ≤ n)
    (hm : 1 ≤ m) :
    m*(n-r)+r = n+(m-1)*(n-r) := by
  obtain ⟨a,ha⟩ := Nat.exists_eq_add_of_le hm
  rw [ha,Nat.add_mul]
  simp
  omega

theorem closed_lower (states valid invalid m n d b : Nat)
    (sep : valid + invalid ≤ states)
    (v : n*b ≤ valid) (i : (m-1)*d*b ≤ invalid) :
    (n+(m-1)*d)*b ≤ states := by
  rw [Nat.add_mul]
  omega

theorem strict_saving (n m d e : Nat) (hm : m > 1) (hd : d < e) :
    n+(m-1)*d < n+(m-1)*e := by
  exact Nat.add_lt_add_left (Nat.mul_lt_mul_of_pos_left hd (by omega)) _

theorem ten_at_two_fifths :
    (14*2/5 ≥ 4) ∧ (25*2/5 = 10) ∧
    (64+127*(64-4-2*10) = 5144) ∧ (64+127*(64-4-2*9) = 5398) := by decide

def ok (w : List Nat) := (w.count 0 == 1 && w.count 1 == 1 && w.length == 2)
def check (w : List Nat) := (w.count 0 % 2 == 1 && w.count 1 % 2 == 1 && w.length % 2 == 0)
def words : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => [] :: (words n).flatMap fun w => [0::w,1::w,2::w]
theorem monitor : (words 3).length = 40 ∧ (words 3).all (fun w => ok w == check w) = true := by decide
/-- Clearing the denominator of the extra-monitor bound. -/
theorem monitored (m q n d : Nat) (mpos : 0 < m) (qpos : 1 < q)
    (npos : 0 < n) (fiber : n ≤ q*d) : m*n < n+(m*q-1)*d := by
  have u := Nat.mul_le_mul_left m fiber
  rw [← Nat.mul_assoc] at u
  have t := Nat.mul_pos mpos (show 0 < q by omega)
  obtain ⟨z,hz⟩ := Nat.exists_eq_add_of_le t
  rw [hz,Nat.add_mul,Nat.one_mul] at u
  rw [hz]
  simp only [Nat.add_sub_cancel_left]
  by_cases a : d < n
  · omega
  · have v : m < m*q := by
      simpa using Nat.mul_lt_mul_of_pos_left qpos mpos
    have w := Nat.mul_le_mul_right n (show m ≤ z by omega)
    have y := Nat.mul_le_mul_left z (show n ≤ d by omega)
    omega

#print axioms monitored
#print axioms periodic_collision
#print axioms crossing
#print axioms closed_lower
#print axioms monitor
end Joint20
