import Mathlib.Data.Rat.Cast.Order
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-!
For a pair of amplitudes over ℚ or ℚ(i), finite sums of outer products give
exactly the positive semidefinite forms. The entries (a,b,c,d) denote
[[a,b−ic],[b+ic,d]]. The flag 'imag' allows imaginary amplitude components.
All multiplicities are natural numbers. No square roots or real completion.
-/
namespace ObeliskGram

/-- The empty sum and the operation of adjoining one column (u+iv, x+iy).
Every derivation is finite. -/
inductive Gram (imag : Prop) : ℚ → ℚ → ℚ → ℚ → Prop where
  | zero : Gram imag 0 0 0 0
  | add {a b c d : ℚ} (g : Gram imag a b c d)
      (u v x y : ℚ) (ok : imag ∨ (v = 0 ∧ y = 0)) :
      Gram imag (a + (u^2+v^2)) (b + (u*x+v*y)) (c + (u*y-v*x)) (d + (x^2+y^2))

def PSD (a b c d : ℚ) : Prop :=
  ∀ p q r s : ℚ, 0 ≤ a*(p^2+q^2) + 2*b*(p*r+q*s) + 2*c*(p*s-q*r) + d*(r^2+s^2)

variable {imag : Prop} {a b c d : ℚ}

theorem Gram.psd (g : Gram imag a b c d) : PSD a b c d := by
  intro p q r s
  induction g with
  | zero => simp
  | add g u v x y _ ih =>
    linarith only [ih, sq_nonneg (u*p+v*q+x*r+y*s), sq_nonneg (u*q-v*p+x*s-y*r)]

theorem Gram.allowed (g : Gram imag a b c d) : imag ∨ c = 0 := by
  induction g with
  | zero => exact Or.inr rfl
  | add g u v x y ok ih =>
    rcases ih with h | h
    · exact Or.inl h
    rcases ok with h' | ⟨rfl,rfl⟩
    · exact Or.inl h'
    · right; simp [h]

theorem PSD.minors (h : PSD a b c d) : 0 ≤ a ∧ 0 ≤ d ∧ b^2+c^2 ≤ a*d := by
  have ha : 0 ≤ a := by simpa using h 1 0 0 0
  have hd : 0 ≤ d := by simpa using h 0 0 1 0
  refine ⟨ha, hd, ?_⟩
  rcases ha.eq_or_lt with h0 | hp
  · subst a
    apply (mul_le_mul_iff_right₀ (show 0 < d+2 by linarith)).mp
    linarith only [h (-(d+1)) 0 b c]
  · apply (mul_le_mul_iff_right₀ hp).mp
    linarith only [h (-b) c a 0]

/-- Writing w = p/q, use pq copies with amplitude 1/q. -/
private theorem copies (w : ℚ) (hw : 0 ≤ w) :
    ∃ n : ℕ, ∃ t : ℚ, (n : ℚ)*t^2 = w := by
  refine ⟨w.num.toNat * w.den, 1/w.den, ?_⟩
  have hn : (w.num.toNat : ℚ) = (w.num : ℚ) := by
    exact_mod_cast Int.toNat_of_nonneg (Rat.num_nonneg.mpr hw)
  have hd : (w.den : ℚ) ≠ 0 := by exact_mod_cast w.den_ne_zero
  rw [Nat.cast_mul, hn]
  calc
    _ = (w.num : ℚ) / w.den := by field_simp
    _ = w := w.num_div_den

/-- A nonnegative rational multiplier abbreviates repeated columns. -/
private theorem weighted (g : Gram imag a b c d) (u x y w : ℚ)
    (hw : 0 ≤ w) (ok : imag ∨ y = 0) :
    Gram imag (a+w*u^2) (b+w*(u*x)) (c+w*(u*y)) (d+w*(x^2+y^2)) := by
  obtain ⟨n,t,rfl⟩ := copies w hw
  clear hw
  induction n with
  | zero => simpa using g
  | succ n ih =>
    have h := ih.add (t*u) 0 (t*x) (t*y)
      (ok.imp_right fun hy => ⟨rfl, by rw [hy,mul_zero]⟩)
    rw [Nat.cast_succ]
    convert h using 1 <;> ring

theorem of_minors (ha : 0 ≤ a) (hd : 0 ≤ d) (det : b^2+c^2 ≤ a*d)
    (ok : imag ∨ c = 0) : Gram imag a b c d := by
  rcases ha.eq_or_lt with h0 | hp
  · subst a
    have hb : b = 0 := by nlinarith [sq_nonneg c]
    have hc : c = 0 := by nlinarith [sq_nonneg b]
    subst b; subst c
    simpa using weighted (Gram.zero (imag := imag)) 0 1 0 d hd (Or.inr rfl)
  have h₁ := weighted (Gram.zero (imag := imag)) a b c (1/a) (by positivity) ok
  have hw : 0 ≤ d - (b^2+c^2)/a :=
    sub_nonneg.mpr ((div_le_iff₀ hp).mpr (by rwa [mul_comm d]))
  have h₂ := weighted h₁ 0 1 0 _ hw (Or.inr rfl)
  convert h₂ using 1 <;> field_simp <;> ring

theorem gaussian_iff : Gram True a b c d ↔ PSD a b c d := by
  refine ⟨Gram.psd, fun h => ?_⟩
  obtain ⟨ha,hd,hdet⟩ := h.minors
  exact of_minors ha hd hdet (Or.inl trivial)

theorem rational_iff : Gram False a b 0 d ↔ ∀ p r : ℚ, 0 ≤ a*p^2 + 2*b*p*r + d*r^2 := by
  refine ⟨fun g p r => by simpa [mul_assoc] using g.psd p 0 r 0, fun h => ?_⟩
  have H : PSD a b 0 d := by
    intro p q r s
    linarith only [h p r, h q s]
  obtain ⟨ha,hd,hdet⟩ := H.minors
  exact of_minors ha hd hdet (Or.inr rfl)

/-- The trace t is free. Taking t = 1 gives the state ball and t = 1−h
gives the cone for a trial removal of h times the invariant state. -/
theorem cone_iff (t x y z : ℚ) :
    Gram imag ((t+z)/2) (x/2) (y/2) ((t-z)/2) ↔
      0 ≤ t ∧ x^2+y^2+z^2 ≤ t^2 ∧ (imag ∨ y = 0) := by
  constructor
  · intro g
    obtain ⟨ha,hd,hdet⟩ := g.psd.minors
    exact ⟨by linarith, by linarith, g.allowed.imp_right (by intro h; linarith)⟩
  · rintro ⟨ht,h,ok⟩
    have hz : z^2 ≤ t^2 := by linarith [sq_nonneg x, sq_nonneg y]
    have hzt := (sq_le_sq₀ (abs_nonneg z) ht).mp (by simpa using hz)
    obtain ⟨hl,hu⟩ := abs_le.mp hzt
    exact of_minors (by linarith) (by linarith) (by linarith)
      (ok.imp_right (by intro h'; rw [h',zero_div]))

theorem state_iff (x y z : ℚ) :
    Gram True ((1+z)/2) (x/2) (y/2) ((1-z)/2) ↔ x^2+y^2+z^2 ≤ 1 := by
  simp [cone_iff]

theorem real_state_iff (x z : ℚ) :
    Gram False ((1+z)/2) (x/2) 0 ((1-z)/2) ↔ x^2+z^2 ≤ 1 := by
  simpa using (cone_iff (imag := False) 1 x 0 z)

end ObeliskGram

#print axioms ObeliskGram.gaussian_iff
#print axioms ObeliskGram.rational_iff
#print axioms ObeliskGram.cone_iff
#print axioms ObeliskGram.state_iff
#print axioms ObeliskGram.real_state_iff
