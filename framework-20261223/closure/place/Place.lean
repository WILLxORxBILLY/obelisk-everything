import Past
/-! # What gives two things of one meaning two places? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Jan 1, 2027. Ellis session, run 85.
`Past` is closure/twins/Past.lean (run 83). Here the comparing is a sum: b v w in ZMod 2, added up over what the two mean. "Other" = 1. -/
open Finset Past
set_option linter.unusedSectionVars false
namespace Place
section all
variable {I V : Type*} [Fintype I] [DecidableEq I] [AddCommGroup V] [Fintype V] [DecidableEq V] (μ : I → V) (b : V →+ V →+ ZMod 2)
/-- other or silent -/
def oth (v w : V) : Bool := decide (b v w = 1)
/-- **1. No act tells two things of one meaning apart.** What acts on the one acts on the other, and what comes out means the same. So for acts they are at one place. -/
theorem no_act_tells (n : ℕ) (a x y : Th I) (h : mean μ x = mean μ y) (hx : x ∈ T μ (oth b) n (mean μ x)) (hy : y ∈ T μ (oth b) n (mean μ y)) (v : V) : (Th.act a x ∈ T μ (oth b) (n + 1) v ↔ Th.act a y ∈ T μ (oth b) (n + 1) v) ∧ mean μ (Th.act a x) = mean μ (Th.act a y) := by
  rw [act_mem, act_mem]; simp only [mean, h]; exact ⟨⟨fun k => ⟨k.1, k.2.1, k.2.2.1, hy⟩, fun k => ⟨k.1, k.2.1, k.2.2.1, h ▸ hx⟩⟩, trivial⟩
/-- **2. Places by "who has both in the past" make no row.** Let two places in one past be near if they have a common reader at most h steps above them. In any row of places, each near the next, the last is near the first. So nothing is ever far by small steps. -/
theorem readers_no_row (j h L : ℕ) (p : ℕ → List Bool) (near : ∀ i < L, (p i).take (j - h) = (p (i + 1)).take (j - h)) : (p 0).take (j - h) = (p L).take (j - h) := by
  induction L with
  | zero => rfl
  | succ L ih => exact (ih fun i hi => near i (by omega)).trans (near L (by omega))
/-- two readings that are not always nothing have one thing to which both are other -/
theorem third (f g : V →+ ZMod 2) (hf : ∃ v, f v = 1) (hg : ∃ v, g v = 1) : ∃ v, f v = 1 ∧ g v = 1 := by
  obtain ⟨v, hv⟩ := hf; obtain ⟨w, hw⟩ := hg
  have two : ∀ a : ZMod 2, a = 0 ∨ a = 1 := by decide
  rcases two (g v) with a | a
  · rcases two (f w) with c | c
    · exact ⟨v + w, by rw [map_add, hv, c, add_zero], by rw [map_add, a, hw, zero_add]⟩
    · exact ⟨w, c, hw⟩
  · exact ⟨v, hv, a⟩
/-- two things are from the same cut if they share a maker -/
def share (x y : Th I) : Prop := ∃ m p q r s, x = .act p q ∧ y = .act r s ∧ (m = p ∨ m = q) ∧ (m = r ∨ m = s)
/-- **3. Places by "made from the same" have no far in the whole.** If all is made, any two made things are three such steps from each other at most. -/
theorem whole_is_small (n : ℕ) (p q r s : Th I) (hq : q ∈ T μ (oth b) n (mean μ q)) (hr : r ∈ T μ (oth b) n (mean μ r)) (t : Th I) (ht : t ∈ T μ (oth b) n (mean μ t)) (qt : b (mean μ q) (mean μ t) = 1) (tr : b (mean μ t) (mean μ r) = 1) :
    ∃ x y, x ∈ T μ (oth b) (n + 1) (mean μ x) ∧ y ∈ T μ (oth b) (n + 1) (mean μ y) ∧ share (.act p q) x ∧ share x y ∧ share y (.act r s) :=
  ⟨.act q t, .act t r, (act_mem μ (oth b)).2 ⟨rfl, by simp [oth, qt], hq, ht⟩, (act_mem μ (oth b)).2 ⟨rfl, by simp [oth, tr], ht, hr⟩,
    ⟨q, p, q, q, t, rfl, rfl, .inr rfl, .inl rfl⟩, ⟨t, q, t, t, r, rfl, rfl, .inr rfl, .inl rfl⟩, ⟨r, t, r, r, s, rfl, rfl, .inr rfl, .inl rfl⟩⟩
/-- the start things behind a thing -/
def behind : Th I → Finset I | .leaf i => {i} | .act p q => behind p ∪ behind q
/-- **4. A thing of depth k has at most 2 ^ k start things behind it.** -/
theorem items_behind (k : ℕ) (v : V) (x : Th I) (h : x ∈ T μ (oth b) k v) : size x ≤ 2 ^ k := by
  induction k generalizing v x with
  | zero => obtain ⟨i, _, rfl⟩ := mem_image.1 h; simp [size]
  | succ k ih => cases x with
    | leaf i => simp only [size]; exact Nat.one_le_two_pow
    | act p q => have m := (act_mem μ (oth b)).1 h; have a := ih _ _ m.2.2.1; have c := ih _ _ m.2.2.2; simp only [size]; rw [pow_succ]; omega
/-- a way of n links at most in the start -/
inductive Way : ℕ → I → I → Prop | here (n i) : Way n i i | step {n i j k} : b (μ i) (μ j) = 1 → Way n j k → Way (n + 1) i k
theorem Way.join {n m : ℕ} {i j k : I} (h : Way μ b n i j) (g : Way μ b m j k) : Way μ b (n + m) i k := by
  induction h with
  | here n i => induction g generalizing n with
    | here m i => exact .here _ _
    | @step m i j k a _ ih => have := Way.step a (ih n); rwa [show n + m + 1 = n + (m + 1) from rfl] at this
  | @step n i l j a _ ih => have := Way.step a (ih g); rwa [show n + m + 1 = n + 1 + m by omega] at this
theorem mean_is_sum (x : Th I) (c : V →+ ZMod 2) (h : c (mean μ x) = 1) : ∃ i ∈ behind x, c (μ i) = 1 := by
  induction x with
  | leaf i => exact ⟨i, by simp [behind], h⟩
  | act p q a d =>
    have two : ∀ a : ZMod 2, a = 0 ∨ a = 1 := by decide
    simp only [mean, map_add] at h
    rcases two (c (mean μ p)) with e | e
    · rw [e, zero_add] at h; obtain ⟨i, hi, k⟩ := d h; exact ⟨i, mem_union_right _ hi, k⟩
    · obtain ⟨i, hi, k⟩ := a e; exact ⟨i, mem_union_left _ hi, k⟩
/-- **5. So a thing has a place, as far as it is small.** All start things behind it are linked to each other through the start, by fewer links than it has start things. With 4: fewer than 2 ^ k. -/
theorem has_a_place (sym : ∀ v w, b v w = b w v) (n : ℕ) (v : V) (x : Th I) (h : x ∈ T μ (oth b) n v) (i k : I) (hi : i ∈ behind x) (hk : k ∈ behind x) : Way μ b (size x - 1) i k := by
  induction x generalizing n v i k with
  | leaf m => rw [mem_singleton.1 hi, mem_singleton.1 hk]; exact .here _ _
  | act p q a d =>
    cases n with
    | zero => obtain ⟨m, _, e⟩ := mem_image.1 h; cases e
    | succ n =>
      have m := (act_mem μ (oth b)).1 h
      have o : b (mean μ p) (mean μ q) = 1 := by simpa [oth] using m.2.1
      obtain ⟨u, hu, e⟩ := mean_is_sum μ q (b (mean μ p)) o
      obtain ⟨t, ht, e'⟩ := mean_is_sum μ p (b (μ u)) (by rw [sym]; exact e)
      have l : b (μ t) (μ u) = 1 := by rw [sym]; exact e'
      have sp := size_pos p; have sq := size_pos q
      have across : ∀ i k, i ∈ behind p → k ∈ behind q → Way μ b (size p + size q - 1) i k := fun i k hi hk => by
        have w := (a n _ m.2.2.1 i t hi ht).join μ b (Way.step l (d n _ m.2.2.2 u k hu hk))
        rwa [show size p - 1 + (size q - 1 + 1) = size p + size q - 1 by omega] at w
      have back : ∀ i k, i ∈ behind q → k ∈ behind p → Way μ b (size p + size q - 1) i k := fun i k hi hk => by
        have w := (d n _ m.2.2.2 i u hi hu).join μ b (Way.step e' (a n _ m.2.2.1 t k ht hk))
        rwa [show size q - 1 + (size p - 1 + 1) = size p + size q - 1 by omega] at w
      have more : ∀ {n m i k}, n ≤ m → Way μ b n i k → Way μ b m i k := fun {n m i k} le w => by
        obtain ⟨r, rfl⟩ := Nat.exists_eq_add_of_le le; exact w.join μ b (.here r k)
      rcases mem_union.1 hi with hi | hi <;> rcases mem_union.1 hk with hk | hk
      · exact more (by simp only [size]; omega) (a n _ m.2.2.1 i k hi hk)
      · exact across i k hi hk
      · exact back i k hi hk
      · exact more (by simp only [size]; omega) (d n _ m.2.2.2 i k hi hk)
end all
section row
variable {X I : Type*} [Fintype X] [DecidableEq X] [Fintype I] [DecidableEq I]
/-- the point a -/
def pt (a : X) : X → ZMod 2 := Pi.single a 1
/-- how many points two have in common, even or odd -/
def common (v w : X → ZMod 2) : ZMod 2 := ∑ a, v a * w a
theorem common_pt (a c : X) : common (pt a) (pt c) = if a = c then 1 else 0 := by
  unfold common pt; rw [sum_eq_single a (fun z _ hz => by simp [Pi.single_apply, hz]) (fun h => absurd (mem_univ a) h)]
  by_cases h : a = c <;> simp [Pi.single_apply, h]
theorem common_add_left (u v w : X → ZMod 2) : common (u + v) w = common u w + common v w := by unfold common; rw [← sum_add_distrib]; exact sum_congr rfl fun a _ => by simp [add_mul]
theorem common_add_right (u v w : X → ZMod 2) : common u (v + w) = common u v + common u w := by unfold common; rw [← sum_add_distrib]; exact sum_congr rfl fun a _ => by simp [mul_add]
/-- **6. In a row each thing is a way from one end to another.** Let each start thing join two points (a row: each point and the next), and let two be other if they have one point in common. Then each made thing means just its two ends. Its place is where they are. -/
theorem two_ends (μ : I → X → ZMod 2) (start : ∀ i, ∃ a c, a ≠ c ∧ μ i = pt a + pt c) (n : ℕ) (v : X → ZMod 2) (x : Th I) (h : x ∈ T μ (fun v w => decide (common v w = 1)) n v) : ∃ a c, a ≠ c ∧ mean μ x = pt a + pt c := by
  induction x generalizing n v with
  | leaf i => exact start i
  | act p q hp hq =>
    cases n with
    | zero => obtain ⟨m, _, e⟩ := mem_image.1 h; cases e
    | succ n =>
      have m := (act_mem μ _).1 h
      obtain ⟨a, c, ac, ep⟩ := hp n _ m.2.2.1; obtain ⟨d, e, de, eq⟩ := hq n _ m.2.2.2
      have o : common (mean μ p) (mean μ q) = 1 := by simpa using m.2.1
      have dbl : ∀ z : X, pt z + pt z = 0 := fun z => by funext y; simp only [Pi.add_apply, Pi.zero_apply]; generalize pt z y = r; revert r; decide
      rw [ep, eq, common_add_left, common_add_right, common_add_right, common_pt, common_pt, common_pt, common_pt] at o
      simp only [mean]; rw [ep, eq]
      by_cases h1 : a = d
      · subst h1
        have h2 : a ≠ e := de
        by_cases h4 : c = e
        · subst h4; simp [h2, ac.symm] at o
        · exact ⟨c, e, h4, by rw [show pt a + pt c + (pt a + pt e) = (pt a + pt a) + (pt c + pt e) by abel, dbl, zero_add]⟩
      · by_cases h2 : a = e
        · subst h2
          by_cases h3 : c = d
          · subst h3; simp [h1, ac.symm] at o
          · exact ⟨c, d, h3, by rw [show pt a + pt c + (pt d + pt a) = (pt a + pt a) + (pt c + pt d) by abel, dbl, zero_add]⟩
        · by_cases h3 : c = d
          · subst h3; exact ⟨a, e, h2, by rw [show pt a + pt c + (pt c + pt e) = (pt c + pt c) + (pt a + pt e) by abel, dbl, zero_add]⟩
          · by_cases h4 : c = e
            · subst h4; exact ⟨a, d, h1, by rw [show pt a + pt c + (pt d + pt c) = (pt c + pt c) + (pt a + pt d) by abel, dbl, zero_add]⟩
            · simp [h1, h2, h3, h4] at o
/-- a way of just n start links from one point to another -/
inductive Walk (μ : I → X → ZMod 2) : ℕ → X → X → Prop | nil (a) : Walk μ 0 a a | step {n a b c} : (∃ i, μ i = pt a + pt b) → Walk μ n b c → Walk μ (n + 1) a c
theorem Walk.join {μ : I → X → ZMod 2} {n m : ℕ} {a c e : X} (h : Walk μ n a c) (g : Walk μ m c e) : Walk μ (n + m) a e := by
  induction h with
  | nil a => simpa using g
  | @step n a b c l _ ih => have := Walk.step l (ih g); rwa [show n + m + 1 = n + 1 + m by omega] at this
theorem Walk.turn {μ : I → X → ZMod 2} {n : ℕ} {a c : X} (h : Walk μ n a c) : Walk μ n c a := by
  induction h with
  | nil a => exact .nil a
  | @step n a b c l _ ih => obtain ⟨i, hi⟩ := l; exact ih.join (.step ⟨i, by rw [hi, add_comm]⟩ (.nil a))
/-- each thing comes with a way from its one end to the other, of as many start links as it has start things behind it -/
theorem ends_and_way (μ : I → X → ZMod 2) (start : ∀ i, ∃ a c, a ≠ c ∧ μ i = pt a + pt c) (n : ℕ) (v : X → ZMod 2) (x : Th I) (h : x ∈ T μ (fun v w => decide (common v w = 1)) n v) : ∃ a c, a ≠ c ∧ mean μ x = pt a + pt c ∧ Walk μ (size x) a c := by
  induction x generalizing n v with
  | leaf i => obtain ⟨a, c, ac, e⟩ := start i; exact ⟨a, c, ac, e, .step ⟨i, e⟩ (.nil c)⟩
  | act p q hp hq =>
    cases n with
    | zero => obtain ⟨m, _, e⟩ := mem_image.1 h; cases e
    | succ n =>
      have m := (act_mem μ _).1 h
      obtain ⟨a, c, ac, ep, wp⟩ := hp n _ m.2.2.1; obtain ⟨d, e, de, eq, wq⟩ := hq n _ m.2.2.2
      have o : common (mean μ p) (mean μ q) = 1 := by simpa using m.2.1
      have dbl : ∀ z : X, pt z + pt z = 0 := fun z => by funext y; simp only [Pi.add_apply, Pi.zero_apply]; generalize pt z y = r; revert r; decide
      rw [ep, eq, common_add_left, common_add_right, common_add_right, common_pt, common_pt, common_pt, common_pt] at o
      simp only [mean, size]; rw [ep, eq]
      by_cases h1 : a = d
      · subst h1
        by_cases h4 : c = e
        · subst h4; simp [de, ac.symm] at o
        · exact ⟨c, e, h4, by rw [show pt a + pt c + (pt a + pt e) = (pt a + pt a) + (pt c + pt e) by abel, dbl, zero_add], wp.turn.join wq⟩
      · by_cases h2 : a = e
        · subst h2
          by_cases h3 : c = d
          · subst h3; simp [h1, ac.symm] at o
          · exact ⟨c, d, h3, by rw [show pt a + pt c + (pt d + pt a) = (pt a + pt a) + (pt c + pt d) by abel, dbl, zero_add], wp.turn.join wq.turn⟩
        · by_cases h3 : c = d
          · subst h3; exact ⟨a, e, h2, by rw [show pt a + pt c + (pt c + pt e) = (pt c + pt c) + (pt a + pt e) by abel, dbl, zero_add], wp.join wq⟩
          · by_cases h4 : c = e
            · subst h4; exact ⟨a, d, h1, by rw [show pt a + pt c + (pt d + pt c) = (pt c + pt c) + (pt a + pt d) by abel, dbl, zero_add], wp.join wq.turn⟩
            · simp [h1, h2, h3, h4] at o
/-- **7. Far is a number of acts.** A thing that joins the points a and c, made by any acts in any order, has a way of start links from a to c with one link more than it has acts behind it. So no fewer acts than the distance less one can join them. (A thing with s start things behind it has s - 1 acts behind it.) -/
theorem far (μ : I → X → ZMod 2) (start : ∀ i, ∃ a c, a ≠ c ∧ μ i = pt a + pt c) (n : ℕ) (v : X → ZMod 2) (x : Th I) (h : x ∈ T μ (fun v w => decide (common v w = 1)) n v) (a c : X) (ac : a ≠ c) (e : mean μ x = pt a + pt c) : Walk μ (size x) a c := by
  obtain ⟨a', c', _, e', w⟩ := ends_and_way μ start n v x h
  have k : ∀ z, (if a = z then (1 : ZMod 2) else 0) + (if c = z then 1 else 0) = (if a' = z then 1 else 0) + (if c' = z then 1 else 0) := fun z => by
    have := congrArg (fun f => common f (pt z)) (e.symm.trans e'); simpa only [common_add_left, common_pt] using this
  have ka := k a; have kc := k c
  rw [if_pos rfl, if_neg ac.symm, add_zero] at ka; rw [if_pos rfl, if_neg ac, zero_add] at kc
  by_cases h1 : a' = a
  · subst h1; rw [if_neg ac, zero_add] at kc
    by_cases h2 : c' = c
    · subst h2; exact w
    · rw [if_neg h2] at kc; exact absurd kc (by decide)
  · rw [if_neg h1, zero_add] at ka
    by_cases h2 : c' = a
    · subst h2; rw [if_neg ac, add_zero] at kc
      by_cases h3 : a' = c
      · subst h3; exact w.turn
      · rw [if_neg h3] at kc; exact absurd kc (by decide)
    · rw [if_neg h2] at ka; exact absurd ka (by decide)
end row
end Place
#print axioms Place.no_act_tells
#print axioms Place.readers_no_row
#print axioms Place.third
#print axioms Place.whole_is_small
#print axioms Place.items_behind
#print axioms Place.has_a_place
#print axioms Place.two_ends
#print axioms Place.ends_and_way
#print axioms Place.far
