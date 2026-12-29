import Mathlib.NumberTheory.SumFourSquares
import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Ring

/-! Arithmetic of four strict, equally sampled biases at squared radius one half. -/
set_option autoImplicit false
namespace Counts

/-- Positive integer coordinates after removing a common factor of two. -/
def Split (m : ℕ) : Prop :=
  ∃ a b c d : ℕ, 0 < a ∧ a ≤ m ∧ 0 < b ∧ b ≤ m ∧ 0 < c ∧ c ≤ m ∧ 0 < d ∧ d ≤ m ∧
    a^2 + b^2 + c^2 + d^2 = 2*m^2

/-- Each of the eight records has n visits. The four unsigned gaps are a,b,c,d. -/
def Census (n : ℕ) : Prop :=
  ∃ a b c d : ℕ, 0 < a ∧ a ≤ n ∧ 0 < b ∧ b ≤ n ∧ 0 < c ∧ c ≤ n ∧ 0 < d ∧ d ≤ n ∧
    a%2 = n%2 ∧ b%2 = n%2 ∧ c%2 = n%2 ∧ d%2 = n%2 ∧
    a^2 + b^2 + c^2 + d^2 = 2*n^2

theorem residue (x : ℕ) :
    (x%2 = 0 ∧ (x^2%8 = 0 ∨ x^2%8 = 4)) ∨ (x%2 = 1 ∧ x^2%8 = 1) := by
  have h : x%2 = x%8%2 := by omega
  rw [h,Nat.pow_mod]
  have r := Nat.mod_lt x (by decide : 0 < 8)
  interval_cases x%8 <;> decide

theorem even_of_census {n : ℕ} (h : Census n) : 2 ∣ n := by
  obtain ⟨a,b,c,d,_,_,_,_,_,_,_,_,ha,hb,hc,hd,e⟩ := h
  have odd (x : ℕ) (h : x%2 = 1) : x^2%8 = 1 := by have := residue x; omega
  by_contra hn
  have ho : n%2 = 1 := by omega
  have := odd n ho
  have := odd a (ha.trans ho)
  have := odd b (hb.trans ho)
  have := odd c (hc.trans ho)
  have := odd d (hd.trans ho)
  omega

theorem descent {a b c d : ℕ} (h : 8 ∣ a^2+b^2+c^2+d^2) :
    2 ∣ a ∧ 2 ∣ b ∧ 2 ∣ c ∧ 2 ∣ d := by
  have ha := residue a
  have hb := residue b
  have hc := residue c
  have hd := residue d
  omega

theorem exclude (k : ℕ) : ¬ Split (2^k) := by
  induction k with
  | zero =>
    rintro ⟨a,b,c,d,ha,ua,hb,ub,hc,uc,hd,ud,e⟩
    simp only [pow_zero] at *
    have ea : a = 1 := by omega
    have eb : b = 1 := by omega
    have ec : c = 1 := by omega
    have ed : d = 1 := by omega
    simp [ea,eb,ec,ed] at e
  | succ k ih =>
    rintro ⟨a,b,c,d,ha,ua,hb,ub,hc,uc,hd,ud,e⟩
    have h : 8 ∣ a^2+b^2+c^2+d^2 := by
      refine ⟨(2^k)^2, ?_⟩
      rw [e, pow_succ 2 k]
      ring
    obtain ⟨⟨a,rfl⟩,⟨b,rfl⟩,⟨c,rfl⟩,⟨d,rfl⟩⟩ := descent h
    rw [pow_succ 2 k] at ua ub uc ud e
    apply ih
    refine ⟨a,b,c,d,by omega,by omega,by omega,by omega,by omega,by omega,by omega,by omega,?_⟩
    linarith

theorem split_of_census {n : ℕ} (h : Census n) : Split n := by
  obtain ⟨a,b,c,d,ha,ua,hb,ub,hc,uc,hd,ud,_,_,_,_,e⟩ := h
  exact ⟨a,b,c,d,ha,ua,hb,ub,hc,uc,hd,ud,e⟩

/-- The parity condition on the sum of the halved gaps follows from the sphere. -/
theorem sum_even {a b c d m : ℕ} (h : a^2+b^2+c^2+d^2 = 2*m^2) :
    2 ∣ a+b+c+d := by
  have parity (x : ℕ) : x^2%2 = x%2 := by
    rw [Nat.pow_mod]
    have r := Nat.mod_lt x (by decide : 0 < 2)
    interval_cases x%2 <;> decide
  have ha := parity a
  have hb := parity b
  have hc := parity c
  have hd := parity d
  omega

/-- Sort a four-square representation obtained directly from Lagrange. -/
theorem ordered (p : ℕ) :
    ∃ a b c d : ℕ, d ≤ c ∧ c ≤ b ∧ b ≤ a ∧ a^2+b^2+c^2+d^2=p := by
  obtain ⟨r,s,t,u,he⟩ := Nat.sum_four_squares p
  have pair : ∃ a b : ℕ, b ≤ a ∧ a^2+b^2=r^2+s^2 := by
    rcases le_total r s with h|h
    · exact ⟨s,r,h,add_comm _ _⟩
    · exact ⟨r,s,h,rfl⟩
  obtain ⟨x,y,hxy,hp⟩ := pair
  have triple : ∃ a b c : ℕ, c ≤ b ∧ b ≤ a ∧ a^2+b^2+c^2=x^2+y^2+t^2 := by
    rcases le_total t y with h|h
    · exact ⟨x,y,t,h,hxy,rfl⟩
    rcases le_total t x with j|j
    · exact ⟨x,t,y,h,j,by ac_rfl⟩
    · exact ⟨t,x,y,hxy,j,by ac_rfl⟩
  obtain ⟨a,b,c,hc,hb,ht⟩ := triple
  rw [← hp, ← ht] at he
  rcases le_total u c with j|j
  · exact ⟨a,b,c,u,j,hc,hb,he⟩
  rcases le_total u b with k|k
  · exact ⟨a,b,u,c,j,k,hb,by rw [← he]; ac_rfl⟩
  rcases le_total u a with l|l
  · exact ⟨a,u,b,c,hc,k,l,by rw [← he]; ac_rfl⟩
  · exact ⟨u,a,b,c,hc,hb,l,by rw [← he]; ac_rfl⟩

private theorem abs_ok {p : ℕ} {x : ℤ} (n : x ≠ 0) (u : |x| ≤ (p : ℤ)) :
    0 < x.natAbs ∧ x.natAbs ≤ p := by
  have e : (x.natAbs : ℤ) ≤ (p : ℤ) := by simpa using u
  exact ⟨Int.natAbs_pos.mpr n, by exact_mod_cast e⟩

private theorem lift_int {p : ℕ} (u v w z : ℤ)
    (hu : u ≠ 0) (uu : |u| ≤ (p : ℤ))
    (hv : v ≠ 0) (uv : |v| ≤ (p : ℤ))
    (hw : w ≠ 0) (uw : |w| ≤ (p : ℤ))
    (hz : z ≠ 0) (uz : |z| ≤ (p : ℤ))
    (e : u^2+v^2+w^2+z^2 = 2*(p : ℤ)^2) : Split p := by
  obtain ⟨a,b⟩ := abs_ok hu uu
  obtain ⟨c,d⟩ := abs_ok hv uv
  obtain ⟨f,g⟩ := abs_ok hw uw
  obtain ⟨i,j⟩ := abs_ok hz uz
  refine ⟨u.natAbs,v.natAbs,w.natAbs,z.natAbs,a,b,c,d,f,g,i,j,?_⟩
  rw [← Int.natCast_inj]
  push_cast
  simpa only [sq_abs] using e

/-- Two nonzero inputs give a repeated Pythagorean pair. Three or four give a
three-square representation of the squared radius, with the fourth output p. -/
theorem ordered_odd_split {p : ℕ} (a b c d : ℤ) (ho : Odd p)
    (hd : 0 ≤ d) (hc : d ≤ c) (hb : c ≤ b) (ha : b ≤ a)
    (h : 0 < b) (e : a^2+b^2+c^2+d^2=(p : ℤ)) : Split p := by
  have hodd : (p : ℤ) % 2 = 1 := by
    have := Nat.odd_iff.mp ho
    omega
  have diff : a^2+d^2-b^2-c^2 ≠ 0 := by omega
  have ud : |a^2+d^2-b^2-c^2| ≤ (p : ℤ) :=
    abs_le.mpr ⟨by nlinarith [sq_nonneg a, sq_nonneg d],by nlinarith [sq_nonneg b, sq_nonneg c]⟩
  have hpp : 0 < (p : ℤ) := by omega
  have up : |(p : ℤ)| ≤ (p : ℤ) := (abs_of_pos hpp).le
  have aa : 0 < a := by omega
  by_cases z : c = 0
  · have zd : d = 0 := by omega
    subst c
    subst d
    have nn : 2*a*b ≠ 0 := (mul_pos (mul_pos (by decide) aa) h).ne'
    have uu : |2*a*b| ≤ (p : ℤ) := abs_le.mpr
      ⟨by nlinarith [sq_nonneg (a+b)],by nlinarith [sq_nonneg (a-b)]⟩
    refine lift_int _ _ _ _ diff ud nn uu diff ud nn uu ?_
    rw [← e]
    ring
  · have cc : 0 < c := by omega
    have nz : 2*(a*c+b*d) ≠ 0 := by
      have pos := mul_pos aa cc
      have nonneg := mul_nonneg h.le hd
      omega
    have uz : |2*(a*c+b*d)| ≤ (p : ℤ) := abs_le.mpr
      ⟨by linarith [sq_nonneg (a+c),sq_nonneg (b+d)],
       by linarith [sq_nonneg (a-c),sq_nonneg (b-d)]⟩
    have ny : 2*(a*b-c*d) ≠ 0 := by
      intro eq
      have f := mul_le_mul_of_nonneg_right (hc.trans hb) cc.le
      have g := mul_le_mul_of_nonneg_left (hb.trans ha) h.le
      have h1 : a = c := by
        by_contra hn
        have : c*b < a*b := mul_lt_mul_of_pos_right (by omega) h
        nlinarith
      have h2 : b = d := by
        by_contra hn
        have : d*c < b*c := mul_lt_mul_of_pos_right (by omega) cc
        nlinarith
      rw [h1,h2] at e
      omega
    have uy : |2*(a*b-c*d)| ≤ (p : ℤ) := abs_le.mpr
      ⟨by linarith [sq_nonneg (a+b),sq_nonneg (c-d)],
       by linarith [sq_nonneg (a-b),sq_nonneg (c+d)]⟩
    refine lift_int _ _ _ _ hpp.ne' up diff ud nz uz ny uy ?_
    rw [← e]
    ring

theorem prime_split {p : ℕ} (hp : Nat.Prime p) (ho : Odd p) : Split p := by
  obtain ⟨a,b,c,d,hd,hc,hb,e⟩ := ordered p
  have h : 0 < b := by
    by_contra h
    have hb0 : b = 0 := by omega
    have hc0 : c = 0 := by omega
    have hd0 : d = 0 := by omega
    simp only [hb0,hc0,hd0,pow_two,zero_mul,add_zero] at e
    have ha : a ≠ 1 := by
      intro eq
      rw [eq,one_mul] at e
      exact hp.ne_one e.symm
    exact Nat.not_prime_mul ha ha (e.symm ▸ hp)
  exact ordered_odd_split a b c d ho (by omega) (by omega) (by omega) (by omega) (by omega)
    (by exact_mod_cast e)

theorem scale {p k : ℕ} (hp : Split p) (hk : 0 < k) : Split (p*k) := by
  obtain ⟨a,b,c,d,ha,ua,hb,ub,hc,uc,hd,ud,e⟩ := hp
  refine ⟨a*k,b*k,c*k,d*k,mul_pos ha hk,Nat.mul_le_mul_right k ua,
    mul_pos hb hk,Nat.mul_le_mul_right k ub,mul_pos hc hk,Nat.mul_le_mul_right k uc,
    mul_pos hd hk,Nat.mul_le_mul_right k ud,?_⟩
  simp only [mul_pow, ← add_mul, e, mul_assoc]

theorem odd_factor {m : ℕ} (hm : 0 < m) (hn : ∀ j : ℕ, m ≠ 2^j) :
    ∃ p : ℕ, Nat.Prime p ∧ Odd p ∧ p ∣ m := by
  obtain ⟨k,t,ht,he⟩ := Nat.exists_eq_two_pow_mul_odd hm.ne'
  have hne : t ≠ 1 := by
    intro eq
    rw [eq,mul_one] at he
    exact hn k he
  obtain ⟨p,hp,hd⟩ := Nat.exists_prime_and_dvd hne
  have ho : p ≠ 2 := by
    intro eq
    rw [eq] at hd
    have := Nat.odd_iff.mp ht
    omega
  exact ⟨p,hp,hp.odd_of_ne_two ho,he.symm ▸ dvd_mul_of_dvd_right hd _⟩

theorem split_iff (m : ℕ) : Split m ↔ 0 < m ∧ ∀ j : ℕ, m ≠ 2^j := by
  constructor
  · intro h
    constructor
    · obtain ⟨_,_,_,_,ha,ua,_⟩ := h
      exact ha.trans_le ua
    · intro j eq
      exact exclude j (eq ▸ h)
  · rintro ⟨hm,hn⟩
    obtain ⟨p,hp,ho,k,hk⟩ := odd_factor hm hn
    have pos : 0 < k := by
      by_contra h
      have eq : k = 0 := by omega
      rw [eq,mul_zero] at hk
      omega
    rw [hk]
    exact scale (prime_split hp ho) pos

theorem double_census {m : ℕ} (h : Split m) : Census (2*m) := by
  obtain ⟨a,b,c,d,ha,ua,hb,ub,hc,uc,hd,ud,e⟩ := h
  refine ⟨2*a,2*b,2*c,2*d,by omega,by omega,by omega,by omega,by omega,by omega,
    by omega,by omega,by omega,by omega,by omega,by omega,?_⟩
  linarith

/-- The exact arithmetic condition. This statement concerns integer gaps alone. -/
theorem census_iff (n : ℕ) :
    Census n ↔ 0 < n ∧ 2 ∣ n ∧ ∀ j : ℕ, n ≠ 2^j := by
  constructor
  · intro h
    have t := (split_iff n).mp (split_of_census h)
    exact ⟨t.1, even_of_census h, t.2⟩
  · rintro ⟨hn,⟨m,rfl⟩,hne⟩
    apply double_census
    rw [split_iff]
    refine ⟨by omega,fun k h => hne (k+1) ?_⟩
    rw [pow_succ, h, mul_comm]

#print axioms residue
#print axioms even_of_census
#print axioms descent
#print axioms exclude
#print axioms split_of_census
#print axioms sum_even
#print axioms ordered
#print axioms ordered_odd_split
#print axioms prime_split
#print axioms scale
#print axioms odd_factor
#print axioms split_iff
#print axioms double_census
#print axioms census_iff
end Counts
