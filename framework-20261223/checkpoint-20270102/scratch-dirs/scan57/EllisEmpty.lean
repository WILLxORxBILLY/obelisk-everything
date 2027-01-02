import Mathlib
/-! # Does an empty cell hold something? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 30, 2026.
A new place in an empty cell cuts it into four. That changes nothing real (the silent cut). What can an empty cell hold then? -/
open Finset
namespace Empty
/-! ## What passes the cut -/
/-- six times the content of the cell with the places p q r s, with a sign -/
def content (p q r s : Fin 3 → ℝ) : ℝ :=
  (q 0 - p 0) * ((r 1 - p 1) * (s 2 - p 2) - (r 2 - p 2) * (s 1 - p 1)) - (q 1 - p 1) * ((r 0 - p 0) * (s 2 - p 2) - (r 2 - p 2) * (s 0 - p 0)) + (q 2 - p 2) * ((r 0 - p 0) * (s 1 - p 1) - (r 1 - p 1) * (s 0 - p 0))
/-- **1. Contents add up.** A new place m, wherever it is: the four new cells hold together what the old one held. So a store that goes with the content passes the cut, and to move m changes nothing. -/
theorem content_adds (p q r s m : Fin 3 → ℝ) : content m q r s + content p m r s + content p q m s + content p q r m = content p q r s := by
  unfold content; ring
/-- **2. Nothing else does.** Let there also be a store a for each place, b for each length, c for each wall by its size. The cut makes one new place, new edges with the length L together, and new walls with the size W together; and all lengths may be longer by any factor s. If the cut costs nothing, a = b = c = 0. -/
theorem only_content (a b c L W : ℝ) (hL : 0 < L) (hW : 0 < W) (cut : ∀ s : ℝ, 0 < s → a + b * (s * L) + c * (s ^ 2 * W) = 0) : a = 0 ∧ b = 0 ∧ c = 0 := by
  have h1 := cut 1 one_pos; have h2 := cut 2 two_pos; have h3 := cut 3 three_pos
  have hc : c * W = 0 := by linarith
  have hb : b * L = 0 := by linarith
  refine ⟨by linarith, (mul_eq_zero.1 hb).resolve_right hL.ne', (mul_eq_zero.1 hc).resolve_right hW.ne'⟩
/-- **3. What it does to growing space.** A store c a^k in a space with the content a³ pushes with p = -(k/3) times its density: the work of growing is p times the new content. Places: k = 0. Edges: 1. Walls: 2. Contents: k = 3, so p = - density. -/
theorem push (c a : ℝ) (k : ℕ) (ha : a ≠ 0) : HasDerivAt (fun a : ℝ => c * a ^ k) (-(-((k : ℝ) / 3) * (c * a ^ k / a ^ 3)) * (3 * a ^ 2)) a := by
  have h := (hasDerivAt_pow k a).const_mul c
  convert h using 1
  rcases k with _ | k
  · simp
  · rw [Nat.add_sub_cancel, pow_succ]; field_simp; ring
/-! ## Rest and growth -/
/-- **4. Now space can rest, at one balance.** S = the sum of length * gap over the net (each at the pace of its clocks), m = the matter, C = what the empty cells hold. All lengths longer by the factor x: S goes by x, C by x³. All clocks faster by y: all go by y. At rest in both, m = 2 C. -/
theorem rest_balance (k S m C : ℝ) (lengths : HasDerivAt (fun x : ℝ => -k * (x * S) + m + x ^ 3 * C) 0 1) (clocks : HasDerivAt (fun y : ℝ => y * (-k * S + m + C)) 0 1) : m = 2 * C := by
  have a : HasDerivAt (fun x : ℝ => -k * (x * S) + m + x ^ 3 * C) (-k * S + 3 * C) 1 := by
    have := ((((hasDerivAt_id (1 : ℝ)).mul_const S).const_mul (-k)).add_const m).add ((hasDerivAt_pow 3 (1 : ℝ)).mul_const C)
    convert this using 1; norm_num
  have b : HasDerivAt (fun y : ℝ => y * (-k * S + m + C)) (-k * S + m + C) 1 := by
    have := (hasDerivAt_id (1 : ℝ)).mul_const (-k * S + m + C); convert this using 1; ring
  have e := a.unique lengths; have f := b.unique clocks; linarith
/-- **5. Growth can speed up.** The law is now a'² + 1 = A / a + B a². Then a'' = B a - A / (2 a²): it speeds up just when A < 2 B a³, that is when the matter is less than twice what the empty cells hold. -/
theorem speeds_up (a r : ℝ → ℝ) (q A B t : ℝ) (ha : 0 < a t) (h1 : HasDerivAt a (r t) t) (h2 : HasDerivAt r q t) (law : ∀ᶠ s in nhds t, r s ^ 2 + 1 = A / a s + B * a s ^ 2) (moving : r t ≠ 0) :
    q = B * a t - A / (2 * a t ^ 2) ∧ (0 < q ↔ A < 2 * B * a t ^ 3) := by
  have p := ha
  have d : HasDerivAt (fun s => r s ^ 2 + 1) (2 * r t * q) t := by convert (h2.pow 2).add_const 1 using 1; norm_num
  have e : HasDerivAt (fun s => A / a s + B * a s ^ 2) (-(A * r t) / a t ^ 2 + B * (2 * a t * r t)) t := by
    have := ((hasDerivAt_const t A).div h1 p.ne').add ((h1.pow 2).const_mul B)
    convert this using 1; norm_num
  have u := d.unique (e.congr_of_eventuallyEq law)
  have v : r t * (2 * (q - (B * a t - A / (2 * a t ^ 2)))) = 0 := by
    have : r t * (2 * (q - (B * a t - A / (2 * a t ^ 2)))) = 2 * r t * q - (-(A * r t) / a t ^ 2 + B * (2 * a t * r t)) := by field_simp; ring
    rw [this, u, sub_self]
  have w : q = B * a t - A / (2 * a t ^ 2) := by linarith [(mul_eq_zero.1 v).resolve_left moving]
  refine ⟨w, ?_⟩
  rw [w, sub_pos, div_lt_iff₀ (by positivity)]; constructor <;> intro h <;> nlinarith
/-- **6. That rest does not last.** At the balance the pull B a - A / (2 a²) is nothing, and it grows with a: a little larger, and space runs outward; a little smaller, and it falls. -/
theorem rest_falls (a b A B : ℝ) (ha : 0 < a) (hA : 0 < A) (hB : 0 < B) (rest : B * a - A / (2 * a ^ 2) = 0) (hb : 0 < b) : (a < b → 0 < B * b - A / (2 * b ^ 2)) ∧ (b < a → B * b - A / (2 * b ^ 2) < 0) := by
  have e : A = 2 * B * a ^ 3 := by
    have : A / (2 * a ^ 2) = B * a := by linarith
    rw [div_eq_iff (by positivity)] at this; linarith
  constructor
  · intro h; rw [sub_pos, div_lt_iff₀ (by positivity), e]; have := pow_lt_pow_left₀ h ha.le (three_ne_zero); nlinarith
  · intro h; rw [sub_neg, lt_div_iff₀ (by positivity), e]; have := pow_lt_pow_left₀ h hb.le (three_ne_zero); nlinarith
/-! ## If only differences of the store are seen -/
/-- **7. Then what empty cells hold is not in the law.** Let only such changes be compared that leave each content as it is. To add L times the content to the store changes no comparison. -/
theorem zero_unseen {X : Type*} (V C : X → ℝ) (L : ℝ) (x y : X) (same : C x = C y) : V x + L * C x ≤ V y + L * C y ↔ V x ≤ V y := by rw [same]; constructor <;> intro h <;> linarith
/-- **8. It is in the start.** The rule that is left for growing space (no L in it): a a'' - (1 + a'²) = - 3 A / (2 a). Then (1 + a'² - A / a) / a² never changes: it is a number B that the start has fixed, and the law is a'² + 1 = A / a + B a². -/
theorem from_the_start (a r q : ℝ → ℝ) (A X Y : ℝ) (ha : ∀ s ∈ Set.Ioo X Y, 0 < a s) (h1 : ∀ s ∈ Set.Ioo X Y, HasDerivAt a (r s) s) (h2 : ∀ s ∈ Set.Ioo X Y, HasDerivAt r (q s) s) (rule : ∀ s ∈ Set.Ioo X Y, a s * q s - (1 + r s ^ 2) = -(3 * A / (2 * a s))) :
    ∃ B, ∀ s ∈ Set.Ioo X Y, r s ^ 2 + 1 = A / a s + B * a s ^ 2 := by
  have z : ∀ s ∈ Set.Ioo X Y, HasDerivAt (fun s => (1 + r s ^ 2 - A / a s) / a s ^ 2) 0 s := by
    intro s hs; have p := (ha s hs).ne'
    have := ((((h2 s hs).pow 2).const_add 1).sub ((hasDerivAt_const s A).div (h1 s hs) p)).div ((h1 s hs).pow 2) (pow_ne_zero 2 p)
    convert this using 1
    have e : q s = (1 + r s ^ 2 - 3 * A / (2 * a s)) / a s := by rw [eq_div_iff p]; linarith [rule s hs]
    rw [e]; field_simp; ring
  rcases (Set.Ioo X Y).eq_empty_or_nonempty with no | ⟨o, ho⟩
  · exact ⟨0, fun s hs => absurd hs (by rw [no]; exact Set.not_mem_empty s)⟩
  have key : ∀ h ∈ Set.Ioo X Y, ∀ k ∈ Set.Ioo X Y, h ≤ k → (1 + r k ^ 2 - A / a k) / a k ^ 2 = (1 + r h ^ 2 - A / a h) / a h ^ 2 := fun h hh k hk le =>
    constant_of_has_deriv_right_zero (f := fun s => (1 + r s ^ 2 - A / a s) / a s ^ 2) (fun x hx => (z x ⟨hh.1.trans_le hx.1, hx.2.trans_lt hk.2⟩).continuousAt.continuousWithinAt) (fun x hx => (z x ⟨hh.1.trans_le hx.1, hx.2.trans hk.2⟩).hasDerivWithinAt) k ⟨le, le_rfl⟩
  refine ⟨(1 + r o ^ 2 - A / a o) / a o ^ 2, fun s hs => ?_⟩
  have h : (1 + r s ^ 2 - A / a s) / a s ^ 2 = (1 + r o ^ 2 - A / a o) / a o ^ 2 := by
    rcases le_total s o with le | le
    · exact (key s hs o ho le).symm
    · exact key o ho s hs le
  have p := (ha s hs).ne'
  rw [← h]; field_simp; ring
end Empty
#print axioms Empty.content_adds
#print axioms Empty.only_content
#print axioms Empty.push
#print axioms Empty.rest_balance
#print axioms Empty.speeds_up
#print axioms Empty.rest_falls
#print axioms Empty.zero_unseen
#print axioms Empty.from_the_start
