/-! # What disclosures add to one charge plane (step 62). Lean 4.15.0 core, no Mathlib.
`q` is the charge of step 23. A charged item turns others and can be made; its word squares to the sign (step 61). A disclosure adds a
trace t, the profile twin of a made meaning m, and a reader W that tells t from m (step 59). That a formulation discloses is supplied. -/
set_option autoImplicit false
set_option linter.unusedVariables false
namespace Disclosures
section Labels
variable {V : Type} (add : V → V → V) (B : V → V → Bool) (q : V → Bool)

/-- **1. The difference r = t + m between a trace and its meaning.** It is silent to every old item and to the trace, it is
uncharged (so firing never makes it), and it is other to any reader that tells the two apart. -/
theorem trace_minus_meaning (t m W : V) (old : V → Prop)
    (ht : ∀ v, old v → B t v = B m v) (hm : old m) (qt : q t = true) (qm : q m = true) (tells : B t W ≠ B m W)
    (Badd : ∀ x y w, B (add x y) w = xor (B x w) (B y w)) (Bself : ∀ x, B x x = false)
    (hq : ∀ u v, q (add u v) = xor (xor (q u) (q v)) (B u v)) :
    (∀ v, old v → B (add t m) v = false) ∧ q (add t m) = false ∧ B (add t m) W = true := by
  refine ⟨fun v hv => ?_, ?_, ?_⟩
  · rw [Badd, ht v hv]; cases B m v <;> rfl
  · rw [hq, qt, qm, ht m hm, Bself]; rfl
  · rw [Badd]; cases h1 : B t W <;> cases h2 : B m W <;> simp_all

/-- **2. One disclosure, whatever is disclosed and however it is read.** Take r as above and any ρ silent to the old item v and
other to r. Of v, v+r, v+ρ, v+r+ρ, three are charged when v is, and one when v is not. ρ's own charge does not matter. -/
def n (b : Bool) : Nat := if b then 1 else 0
theorem disclosure_counts (v r ρ : V) (hr : q r = false) (h1 : B v r = false) (h2 : B v ρ = false) (h3 : B r ρ = true)
    (Badd : ∀ x y w, B (add x y) w = xor (B x w) (B y w))
    (hq : ∀ u v, q (add u v) = xor (xor (q u) (q v)) (B u v)) :
    n (q v) + n (q (add v r)) + n (q (add v ρ)) + n (q (add (add v r) ρ)) = if q v then 3 else 1 := by
  rw [hq (add v r) ρ, hq v r, hq v ρ, Badd, hr, h1, h2, h3]
  cases q v <;> cases q ρ <;> rfl

/-- **A fresh pair put in the start does the opposite**: one when v is charged, three when it is not. -/
theorem fresh_pair_counts (v a b : V) (ha : q a = true) (hb : q b = true) (h1 : B v a = false) (h2 : B v b = false) (h3 : B a b = true)
    (Badd : ∀ x y w, B (add x y) w = xor (B x w) (B y w))
    (hq : ∀ u v, q (add u v) = xor (xor (q u) (q v)) (B u v)) :
    n (q v) + n (q (add v a)) + n (q (add v b)) + n (q (add (add v a) b)) = if q v then 1 else 3 := by
  rw [hq (add v a) b, hq v a, hq v b, Badd, ha, hb, h1, h2, h3]
  cases q v <;> rfl

/-- **3. Keep one charged item J.** Among items silent to J, exactly one of m and m + J is charged. -/
theorem kept_item_pairs_charged_with_uncharged (J m : V) (hJ : q J = true) (h : B m J = false)
    (hq : ∀ u v, q (add u v) = xor (xor (q u) (q v)) (B u v)) : q (add m J) = !(q m) := by
  rw [hq, hJ, h]; cases q m <;> rfl
/-- So of any two silent items a, b (silent to J too), a + b is made, or a + b + J is: a full silent set exists apart from J. -/
theorem full_silent_set_apart_from_J (J a b : V) (hJ : q J = true) (ha : B a J = false) (hb : B b J = false)
    (Badd : ∀ x y w, B (add x y) w = xor (B x w) (B y w))
    (hq : ∀ u v, q (add u v) = xor (xor (q u) (q v)) (B u v)) : q (add a b) = true ∨ q (add (add a b) J) = true := by
  rw [kept_item_pairs_charged_with_uncharged add B q J (add a b) hJ (by rw [Badd, ha, hb]; rfl) hq]
  cases q (add a b) <;> simp
/-- Items other to J are paired the other way: m and m + J are alike. J turns one into the other. -/
theorem others_come_in_like_pairs (J m : V) (hJ : q J = true) (h : B m J = true)
    (hq : ∀ u v, q (add u v) = xor (xor (q u) (q v)) (B u v)) : q (add m J) = q m := by
  rw [hq, hJ, h]; cases q m <;> rfl
end Labels

/-! ## 4. The count, for every number k of disclosures. -/
/-- (charged, uncharged with neither) after k disclosures from one pair: each step takes (c, d) to (3c + d, c + 3d). -/
def counts : Nat → Nat × Nat
  | 0 => (3, 1)
  | k + 1 => (3 * (counts k).1 + (counts k).2, (counts k).1 + 3 * (counts k).2)
theorem count_formula : ∀ k, (counts k).1 = 2 ^ k * (2 * 2 ^ k + 1) ∧ (counts k).2 + 2 ^ k = 2 * (2 ^ k * 2 ^ k)
  | 0 => by decide
  | k + 1 => by
      obtain ⟨h1, h2⟩ := count_formula k
      have e : 2 ^ (k + 1) = 2 * 2 ^ k := by rw [Nat.pow_succ, Nat.mul_comm]
      simp only [counts, e, Nat.mul_add, Nat.mul_one, Nat.mul_assoc, Nat.mul_left_comm (2 ^ k) 2] at h1 h2 ⊢
      omega
/-- **Charged always lead, by exactly 2·2^k.** The sign of the lead never changes. -/
theorem charged_always_lead (k : Nat) : (counts k).1 = (counts k).2 + 2 * 2 ^ k := by
  obtain ⟨h1, h2⟩ := count_formula k
  rw [Nat.mul_add, Nat.mul_one, Nat.mul_left_comm] at h1; omega

/-! ## 5. On words, with sign e (central, e·e = 1). -/
section Words
variable {G : Type} (mul : G → G → G) (one e : G)
/-- **A kept item is an i for everything silent to it.** J squares to the sign, and J·m squares to 1 when m squares to the sign:
the kept item turns a word that squares to the sign into one that squares to 1. -/
theorem kept_item_gives_square_one (assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)) (ee : mul e e = one)
    (J m : G) (hJ : mul J J = e) (hm : mul m m = e) (sil : mul J m = mul m J) : mul (mul J m) (mul J m) = one := by
  calc mul (mul J m) (mul J m) = mul (mul J m) (mul m J) := by conv => lhs; arg 2; rw [sil]
    _ = mul J (mul (mul m m) J) := by simp only [assoc]
    _ = mul J (mul e J) := by rw [hm]
    _ = mul (mul J e) J := by rw [assoc]
    _ = mul (mul J (mul J J)) J := by rw [hJ]
    _ = mul (mul J J) (mul J J) := by simp only [assoc]
    _ = one := by rw [hJ, ee]
/-- A word cannot do both: act (square to the sign) and be read (square to 1). -/
theorem square_minus_one_is_not_square_one (he : e ≠ one) (w : G) (h : mul w w = e) : mul w w ≠ one := by rw [h]; exact he
end Words
end Disclosures
#print axioms Disclosures.trace_minus_meaning
#print axioms Disclosures.disclosure_counts
#print axioms Disclosures.fresh_pair_counts
#print axioms Disclosures.kept_item_pairs_charged_with_uncharged
#print axioms Disclosures.full_silent_set_apart_from_J
#print axioms Disclosures.others_come_in_like_pairs
#print axioms Disclosures.count_formula
#print axioms Disclosures.charged_always_lead
#print axioms Disclosures.kept_item_gives_square_one
#print axioms Disclosures.square_minus_one_is_not_square_one
