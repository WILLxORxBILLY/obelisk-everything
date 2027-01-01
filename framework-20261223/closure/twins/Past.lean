import Ways
/-! # Is a thing's own past a pick of twins? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Jan 1, 2027. Ellis session, run 83.
A thing is a start thing or [p, q]: p acted on q, and the two were other. All is made: `T n v` = all things of depth n at most that mean v. Each counts once. A path says where in the past of a thing one looks: at each step the first maker (false) or the second (true). Twins: [p, q] and [q, p]. `Ways` is closure/ways/Ways.lean (run 81). -/
open Finset Matrix
set_option linter.unusedSectionVars false
set_option linter.unnecessarySeqFocus false
namespace Past
inductive Th (I : Type*) | leaf (i : I) | act (p q : Th I) deriving DecidableEq
open Th
variable {I V : Type*} [Fintype I] [DecidableEq I] [AddCommGroup V] [Fintype V] [DecidableEq V] (μ : I → V) (B : V → V → Bool)
/-- what a thing means: the sum of what its start things mean -/
def mean : Th I → V | leaf i => μ i | act p q => mean p + mean q
def size : Th I → ℕ | leaf _ => 1 | act p q => size p + size q
def twin : Th I → Th I | leaf i => leaf i | act p q => act q p
/-- what stands at the end of a path into the past -/
def sub : List Bool → Th I → Option (Th I) | [], x => some x | _ :: _, leaf _ => none | c :: a, act p q => sub a (if c then q else p)
def starts (v : V) : Finset (Th I) := (univ.filter (μ · = v)).image leaf
def pairs (v : V) : Finset (V × V) := univ.filter fun e => e.1 + e.2 = v ∧ B e.1 e.2 = true
/-- all things of depth n at most that mean v -/
def T : ℕ → V → Finset (Th I) | 0, v => starts μ v | n + 1, v => starts μ v ∪ (pairs B v).biUnion fun e => (T n e.1 ×ˢ T n e.2).image fun x => act x.1 x.2
theorem size_pos (x : Th I) : 0 < size x := by induction x <;> simp [size] <;> omega
theorem size_twin (x : Th I) : size (twin x) = size x := by cases x <;> simp [size, twin, add_comm]
theorem twin_twin (x : Th I) : twin (twin x) = x := by cases x <;> rfl
theorem mean_twin (x : Th I) : mean μ (twin x) = mean μ x := by cases x <;> simp [mean, twin, add_comm]
theorem mean_of_mem {n : ℕ} {v : V} {x : Th I} (h : x ∈ T μ B n v) : mean μ x = v := by
  induction n generalizing v x with
  | zero => obtain ⟨i, hi, rfl⟩ := mem_image.1 h; exact (mem_filter.1 hi).2
  | succ n ih =>
    rcases mem_union.1 h with h | h
    · obtain ⟨i, hi, rfl⟩ := mem_image.1 h; exact (mem_filter.1 hi).2
    · obtain ⟨e, he, h⟩ := mem_biUnion.1 h; obtain ⟨y, hy, rfl⟩ := mem_image.1 h
      have := mem_product.1 hy; simp only [mean]; rw [ih this.1, ih this.2]; exact (mem_filter.1 he).2.1
theorem act_mem {n : ℕ} {v : V} {p q : Th I} : act p q ∈ T μ B (n + 1) v ↔ mean μ p + mean μ q = v ∧ B (mean μ p) (mean μ q) = true ∧ p ∈ T μ B n (mean μ p) ∧ q ∈ T μ B n (mean μ q) := by
  constructor
  · intro h; rcases mem_union.1 h with h | h
    · obtain ⟨i, _, e⟩ := mem_image.1 h; cases e
    · obtain ⟨e, he, h⟩ := mem_biUnion.1 h; obtain ⟨y, hy, e'⟩ := mem_image.1 h; cases e'
      have hy := mem_product.1 hy; have a := mean_of_mem μ B hy.1; have b := mean_of_mem μ B hy.2; have he := (mem_filter.1 he).2
      rw [a, b]; exact ⟨he.1, he.2, hy.1, hy.2⟩
  · rintro ⟨a, b, c, d⟩
    exact mem_union_right _ (mem_biUnion.2 ⟨(mean μ p, mean μ q), mem_filter.2 ⟨mem_univ _, a, b⟩, mem_image.2 ⟨(p, q), mem_product.2 ⟨c, d⟩, rfl⟩⟩)
/-- what is made stays -/
theorem stays (n : ℕ) (v : V) : T μ B n v ⊆ T μ B (n + 1) v := by
  induction n generalizing v with
  | zero => exact subset_union_left
  | succ n ih => exact union_subset_union_right (biUnion_mono fun e _ => image_subset_image (product_subset_product (ih e.1) (ih e.2)))
theorem leaf_mem {n : ℕ} {v : V} {i : I} : leaf i ∈ T μ B n v ↔ μ i = v := by
  cases n with
  | zero => simp [T, starts]
  | succ n => simp [T, starts]
/-- how many things of the next depth have a property: count over the two makers -/
theorem count (P : Th I → Prop) [DecidablePred P] (n : ℕ) (v : V) : ((T μ B (n + 1) v).filter P).card = ((starts μ v).filter P).card + ∑ e ∈ pairs B v, ((T μ B n e.1 ×ˢ T μ B n e.2).filter fun x => P (act x.1 x.2)).card := by
  have inj : Function.Injective fun x : Th I × Th I => act x.1 x.2 := by rintro ⟨a, b⟩ ⟨c, d⟩ h; cases h; rfl
  rw [T, filter_union, card_union_of_disjoint, filter_biUnion, card_biUnion]
  · congr 1; refine sum_congr rfl fun e _ => ?_
    rw [filter_image, card_image_of_injective _ inj]
  · intro e _ f _ ne; refine disjoint_left.2 fun x hx hy => ne ?_
    obtain ⟨y, hy1, rfl⟩ := mem_image.1 (mem_filter.1 hx).1; obtain ⟨z, hz1, e'⟩ := mem_image.1 (mem_filter.1 hy).1
    have h := inj e'; subst h
    have a := mem_product.1 hy1; have b := mem_product.1 hz1
    exact Prod.ext ((mean_of_mem μ B a.1).symm.trans (mean_of_mem μ B b.1)) ((mean_of_mem μ B a.2).symm.trans (mean_of_mem μ B b.2))
  · refine disjoint_left.2 fun x hx hy => ?_
    obtain ⟨i, _, rfl⟩ := mem_image.1 (mem_filter.1 hx).1; obtain ⟨e, _, h⟩ := mem_biUnion.1 (mem_filter.1 hy).1; obtain ⟨y, _, h⟩ := mem_image.1 h; cases h
theorem count_all (n : ℕ) (v : V) : (T μ B (n + 1) v).card = (starts μ v).card + ∑ e ∈ pairs B v, (T μ B n e.1).card * (T μ B n e.2).card := by
  have h := count μ B (fun _ => True) n v; simpa [filter_True, card_product] using h
theorem no_sub (c : Bool) (a : List Bool) (v : V) (Q : Option (Th I) → Prop) [DecidablePred Q] (hQ : ¬ Q none) : ((starts μ v).filter fun x => Q (sub (c :: a) x)).card = 0 := by
  rw [card_eq_zero, filter_eq_empty_iff]; intro x hx; obtain ⟨i, _, rfl⟩ := mem_image.1 hx; exact hQ
/-- what stands in the past of a made thing was made, at a depth that fits -/
theorem sub_mem (a : List Bool) {k : ℕ} {v : V} {x y : Th I} (hx : x ∈ T μ B (k + a.length) v) (h : sub a x = some y) : y ∈ T μ B k (mean μ y) := by
  induction a generalizing v x with
  | nil => cases h; rwa [mean_of_mem μ B hx]
  | cons c a ih =>
    cases x with
    | leaf i => cases h
    | act p q => have m := (act_mem μ B (n := k + a.length)).1 hx; cases c with
      | false => exact ih m.2.2.1 h
      | true => exact ih m.2.2.2 h
/-- **One place in the past.** Of all things, at most one in |T k| has the given thing y at the end of the given path. -/
theorem one_place (a : List Bool) (k : ℕ) (v : V) (y : Th I) : ((T μ B (k + a.length) v).filter fun x => sub a x = some y).card * (T μ B k (mean μ y)).card ≤ (T μ B (k + a.length) v).card := by
  induction a generalizing v with
  | nil =>
    by_cases h : y ∈ T μ B k v
    · rw [mean_of_mem μ B h]
      have : ((T μ B (k + ([] : List Bool).length) v).filter fun x => sub [] x = some y).card ≤ 1 := card_le_one.2 fun a ha b hb => by
        have h1 := (mem_filter.1 ha).2; have h2 := (mem_filter.1 hb).2; simp only [sub, Option.some.injEq] at h1 h2; rw [h1, h2]
      calc _ ≤ 1 * (T μ B k v).card := Nat.mul_le_mul_right _ this
        _ = _ := by simp
    · have : ((T μ B (k + ([] : List Bool).length) v).filter fun x => sub [] x = some y) = ∅ := filter_eq_empty_iff.2 fun x hx e => by simp only [sub, Option.some.injEq] at e; exact h (e ▸ hx)
      rw [this]; simp
  | cons c a ih =>
    show ((T μ B (k + a.length + 1) v).filter _).card * _ ≤ (T μ B (k + a.length + 1) v).card
    rw [count, no_sub μ c a v (fun o => o = some y) (by simp), zero_add, count_all, sum_mul]
    refine le_add_left (sum_le_sum fun e _ => ?_)
    cases c with
    | false =>
      have h : ((T μ B (k + a.length) e.1 ×ˢ T μ B (k + a.length) e.2).filter fun x => sub (false :: a) (act x.1 x.2) = some y) = ((T μ B (k + a.length) e.1).filter fun x => sub a x = some y) ×ˢ T μ B (k + a.length) e.2 := by
        ext x; simp [sub, and_right_comm]
      rw [h, card_product, mul_right_comm]; exact Nat.mul_le_mul_right _ (ih e.1)
    | true =>
      have h : ((T μ B (k + a.length) e.1 ×ˢ T μ B (k + a.length) e.2).filter fun x => sub (true :: a) (act x.1 x.2) = some y) = T μ B (k + a.length) e.1 ×ˢ ((T μ B (k + a.length) e.2).filter fun x => sub a x = some y) := by
        ext x; simp [sub, and_assoc]
      rw [h, card_product, mul_assoc]; exact Nat.mul_le_mul_left _ (ih e.2)
theorem sub_size (a : List Bool) {x y : Th I} (h : sub a x = some y) : size y ≤ size x := by
  induction a generalizing x with
  | nil => cases h; exact le_rfl
  | cons c a ih => cases x with
    | leaf i => cases h
    | act p q => cases c with
      | false => exact (ih h).trans (Nat.le_add_right _ _)
      | true => exact (ih h).trans (Nat.le_add_left _ _)
theorem sub_size_lt (c : Bool) (a : List Bool) {x y : Th I} (h : sub (c :: a) x = some y) : size y < size x := by
  cases x with
  | leaf i => cases h
  | act p q => have := size_pos p; have := size_pos q; cases c with
    | false => have := sub_size a (x := p) h; simp only [size]; omega
    | true => have := sub_size a (x := q) h; simp only [size]; omega
/-- **Two places in the past.** Let f keep the size (twin, or "the same"). Of all things of depth k + j at most, at most one in m has at the end of path a what f makes of the end of path b. m = the least number of things of one meaning at depth k or more. -/
theorem two_places (f : Th I → Th I) (hf : ∀ x, size (f x) = size x) (k m : ℕ) (hm : ∀ i, k ≤ i → ∀ w, (T μ B i w).Nonempty → m ≤ (T μ B i w).card) (a b : List Bool) (ne : a ≠ b) (j : ℕ) (ha : a.length ≤ j) (hb : b.length ≤ j) (v : V) :
    ((T μ B (k + j) v).filter fun x => ∃ t, sub b x = some t ∧ sub a x = some (f t)).card * m ≤ (T μ B (k + j) v).card := by
  classical
  -- for one place, with the bound m
  have one : ∀ (n : ℕ) (a : List Bool) (_ : k + a.length ≤ n) (w : V) (y : Th I), ((T μ B n w).filter fun x => sub a x = some y).card * m ≤ (T μ B n w).card := by
    intro n a h w y
    obtain ⟨i, rfl⟩ : ∃ i, n = i + a.length := ⟨n - a.length, by omega⟩
    rcases ((T μ B (i + a.length) w).filter fun x => sub a x = some y).eq_empty_or_nonempty with e | ⟨x, hx⟩
    · rw [e]; simp
    · have hx := mem_filter.1 hx
      exact (Nat.mul_le_mul_left _ (hm i (by omega) _ ⟨y, sub_mem μ B a hx.1 hx.2⟩)).trans (one_place μ B a i w y)
  induction a generalizing b j v with
  | nil =>
    cases b with
    | nil => exact absurd rfl ne
    | cons d b =>
      have : ((T μ B (k + j) v).filter fun x => ∃ t, sub (d :: b) x = some t ∧ sub [] x = some (f t)) = ∅ := filter_eq_empty_iff.2 fun x _ ⟨t, h1, h2⟩ => by
        have := sub_size_lt d b h1; simp only [sub, Option.some.injEq] at h2; rw [h2, hf] at this; exact lt_irrefl _ this
      rw [this]; simp
  | cons c a ih =>
    cases b with
    | nil =>
      have : ((T μ B (k + j) v).filter fun x => ∃ t, sub [] x = some t ∧ sub (c :: a) x = some (f t)) = ∅ := filter_eq_empty_iff.2 fun x _ ⟨t, h1, h2⟩ => by
        have := sub_size_lt c a h2; simp only [sub, Option.some.injEq] at h1; rw [hf, h1] at this; exact lt_irrefl _ this
      rw [this]; simp
    | cons d b =>
      obtain ⟨j, rfl⟩ : ∃ i, j = i + 1 := ⟨j - 1, by simp at ha; omega⟩
      have ha' : a.length ≤ j := by simpa using ha
      have hb' : b.length ≤ j := by simpa using hb
      show ((T μ B (k + j + 1) v).filter _).card * m ≤ (T μ B (k + j + 1) v).card
      have z : ((starts μ v).filter fun x => ∃ t, sub (d :: b) x = some t ∧ sub (c :: a) x = some (f t)).card = 0 := by
        rw [card_eq_zero, filter_eq_empty_iff]; rintro x hx ⟨t, h, _⟩; obtain ⟨i, _, rfl⟩ := mem_image.1 hx; cases h
      rw [count, z, zero_add, count_all, sum_mul]
      refine le_add_left (sum_le_sum fun e _ => ?_)
      -- the two paths part here: hold one maker and count the other
      have left : ∀ a b : List Bool, a.length ≤ j → (((T μ B (k + j) e.1 ×ˢ T μ B (k + j) e.2).filter fun x => ∃ t, sub b x.2 = some t ∧ sub a x.1 = some (f t)).card * m ≤ (T μ B (k + j) e.1).card * (T μ B (k + j) e.2).card) := by
        intro a b ha
        rw [card_filter, sum_product_right, sum_mul]
        refine (sum_le_card_nsmul _ _ (T μ B (k + j) e.1).card fun q _ => ?_).trans (by rw [smul_eq_mul, mul_comm])
        rw [← card_filter]
        cases h : sub b q with
        | none => rw [filter_eq_empty_iff.2 fun i _ ⟨t, h1, _⟩ => by rw [h] at h1; cases h1]; simp
        | some t =>
          refine (Nat.mul_le_mul_right _ (card_le_card fun i hi => ?_)).trans (one (k + j) a (by omega) e.1 (f t))
          obtain ⟨hi, t', h1, h2⟩ := mem_filter.1 hi; rw [h] at h1; cases h1; exact mem_filter.2 ⟨hi, h2⟩
      have right : ∀ a b : List Bool, a.length ≤ j → (((T μ B (k + j) e.1 ×ˢ T μ B (k + j) e.2).filter fun x => ∃ t, sub b x.1 = some t ∧ sub a x.2 = some (f t)).card * m ≤ (T μ B (k + j) e.1).card * (T μ B (k + j) e.2).card) := by
        intro a b ha
        rw [card_filter, sum_product, sum_mul]
        refine (sum_le_card_nsmul _ _ (T μ B (k + j) e.2).card fun q _ => ?_).trans (by rw [smul_eq_mul])
        rw [← card_filter]
        cases h : sub b q with
        | none => rw [filter_eq_empty_iff.2 fun i _ ⟨t, h1, _⟩ => by rw [h] at h1; cases h1]; simp
        | some t =>
          refine (Nat.mul_le_mul_right _ (card_le_card fun i hi => ?_)).trans (one (k + j) a (by omega) e.2 (f t))
          obtain ⟨hi, t', h1, h2⟩ := mem_filter.1 hi; rw [h] at h1; cases h1; exact mem_filter.2 ⟨hi, h2⟩
      cases c <;> cases d
      · have h : ((T μ B (k + j) e.1 ×ˢ T μ B (k + j) e.2).filter fun x => ∃ t, sub (false :: b) (act x.1 x.2) = some t ∧ sub (false :: a) (act x.1 x.2) = some (f t)) = ((T μ B (k + j) e.1).filter fun x => ∃ t, sub b x = some t ∧ sub a x = some (f t)) ×ˢ T μ B (k + j) e.2 := by
          ext x; simp [sub, and_right_comm]
        have g := Nat.mul_le_mul_right (T μ B (k + j) e.2).card (ih b (fun h => ne (by rw [h])) j ha' hb' e.1)
        rw [mul_right_comm, ← card_product, ← h] at g; convert g using 3
        ext x; simp only [mem_filter]
      · convert left a b ha' using 3
      · convert right a b ha' using 3
      · have h : ((T μ B (k + j) e.1 ×ˢ T μ B (k + j) e.2).filter fun x => ∃ t, sub (true :: b) (act x.1 x.2) = some t ∧ sub (true :: a) (act x.1 x.2) = some (f t)) = T μ B (k + j) e.1 ×ˢ ((T μ B (k + j) e.2).filter fun x => ∃ t, sub b x = some t ∧ sub a x = some (f t)) := by
          ext x; simp [sub, and_assoc]
        have g := Nat.mul_le_mul_left (T μ B (k + j) e.1).card (ih b (fun h => ne (by rw [h])) j ha' hb' e.2)
        rw [← mul_assoc, ← card_product, ← h] at g; convert g using 3
        ext x; simp only [mem_filter]
/-- all places in the past that are at most j steps down -/
def places : ℕ → Finset (List Bool) | 0 => {[]} | j + 1 => {[]} ∪ ((places j).image (List.cons false) ∪ (places j).image (List.cons true))
theorem places_len {j : ℕ} {a : List Bool} (h : a ∈ places j) : a.length ≤ j := by
  induction j generalizing a with
  | zero => rw [mem_singleton.1 h]; simp
  | succ j ih =>
    rcases mem_union.1 h with h | h
    · rw [mem_singleton.1 h]; simp
    · rcases mem_union.1 h with h | h <;> (obtain ⟨b, hb, rfl⟩ := mem_image.1 h; simpa using ih hb)
theorem places_card (j : ℕ) : (places j).card ≤ 2 ^ (j + 1) - 1 := by
  induction j with
  | zero => simp [places]
  | succ j ih =>
    have h1 := card_union_le ({[]} : Finset (List Bool)) ((places j).image (List.cons false) ∪ (places j).image (List.cons true))
    have h2 := card_union_le ((places j).image (List.cons false)) ((places j).image (List.cons true))
    have h3 := card_image_le (s := places j) (f := List.cons false); have h4 := card_image_le (s := places j) (f := List.cons true)
    have h5 : 2 ^ (j + 1 + 1) = 2 * 2 ^ (j + 1) := by ring
    have h6 : 0 < 2 ^ (j + 1) := by positivity
    simp only [places, card_singleton] at h1 ⊢; omega
/-- **1. A thing's past is a pick, but for its lowest layers.** Take all things of depth k + j at most, each once. Those that have both twins of one thing within the top j steps of their past are at most 4 ^ (j + 1) / m of all. The same holds for "one thing twice" (f = the same). -/
theorem past_is_a_pick (f : Th I → Th I) (hf : ∀ x, size (f x) = size x) (k m j : ℕ) (hm : ∀ i, k ≤ i → ∀ w, (T μ B i w).Nonempty → m ≤ (T μ B i w).card) (v : V) :
    ((T μ B (k + j) v).filter fun x => ∃ a ∈ places j, ∃ b ∈ places j, a ≠ b ∧ ∃ t, sub b x = some t ∧ sub a x = some (f t)).card * m ≤ 4 ^ (j + 1) * (T μ B (k + j) v).card := by
  classical
  have h : ((T μ B (k + j) v).filter fun x => ∃ a ∈ places j, ∃ b ∈ places j, a ≠ b ∧ ∃ t, sub b x = some t ∧ sub a x = some (f t)) ⊆ ((places j ×ˢ places j).filter fun e => e.1 ≠ e.2).biUnion fun e => (T μ B (k + j) v).filter fun x => ∃ t, sub e.2 x = some t ∧ sub e.1 x = some (f t) := by
    intro x hx; obtain ⟨hx, a, ha, b, hb, ne, h⟩ := mem_filter.1 hx
    exact mem_biUnion.2 ⟨(a, b), mem_filter.2 ⟨mem_product.2 ⟨ha, hb⟩, ne⟩, mem_filter.2 ⟨hx, h⟩⟩
  calc _ ≤ (∑ e ∈ (places j ×ˢ places j).filter fun e => e.1 ≠ e.2, ((T μ B (k + j) v).filter fun x => ∃ t, sub e.2 x = some t ∧ sub e.1 x = some (f t)).card) * m := Nat.mul_le_mul_right _ ((card_le_card h).trans card_biUnion_le)
    _ = ∑ e ∈ (places j ×ˢ places j).filter fun e => e.1 ≠ e.2, ((T μ B (k + j) v).filter fun x => ∃ t, sub e.2 x = some t ∧ sub e.1 x = some (f t)).card * m := sum_mul _ _ _
    _ ≤ ((places j ×ˢ places j).filter fun e => e.1 ≠ e.2).card • (T μ B (k + j) v).card := sum_le_card_nsmul _ _ _ fun e he => by
        have he := mem_filter.1 he; have hp := mem_product.1 he.1
        exact two_places μ B f hf k m hm e.1 e.2 he.2 j (places_len hp.1) (places_len hp.2) v
    _ ≤ _ := by
        rw [smul_eq_mul]; refine Nat.mul_le_mul_right _ ((card_filter_le _ _).trans ?_)
        rw [card_product]; have h1 := places_card j
        calc _ ≤ 2 ^ (j + 1) * 2 ^ (j + 1) := Nat.mul_le_mul (h1.trans (Nat.sub_le _ _)) (h1.trans (Nat.sub_le _ _))
          _ = 4 ^ (j + 1) := by rw [← mul_pow]; norm_num
/-- **2. And m grows as a square at each depth.** d = the number of ways to make v from two that are there. -/
theorem grows (n d m : ℕ) (v : V) (hm : ∀ w, (T μ B n w).Nonempty → m ≤ (T μ B n w).card) (hd : d ≤ ((pairs B v).filter fun e => (T μ B n e.1).Nonempty ∧ (T μ B n e.2).Nonempty).card) : d * (m * m) ≤ (T μ B (n + 1) v).card := by
  rw [count_all]; refine le_add_left ?_
  calc _ ≤ ((pairs B v).filter fun e => (T μ B n e.1).Nonempty ∧ (T μ B n e.2).Nonempty).card • (m * m) := Nat.mul_le_mul_right _ hd
    _ ≤ ∑ e ∈ (pairs B v).filter fun e => (T μ B n e.1).Nonempty ∧ (T μ B n e.2).Nonempty, (T μ B n e.1).card * (T μ B n e.2).card := card_nsmul_le_sum _ _ _ fun e he => Nat.mul_le_mul (hm _ (mem_filter.1 he).2.1) (hm _ (mem_filter.1 he).2.2)
    _ ≤ _ := sum_le_sum_of_subset (filter_subset _ _)
/-- **3. Twins never act on each other.** They mean the same, so they are not other. To hold both, a thing needs a third. -/
theorem twins_never_meet (self : ∀ v, B v v = false) (t : Th I) (n : ℕ) (v : V) : act t (twin t) ∉ T μ B n v := by
  cases n with
  | zero => intro h; obtain ⟨i, _, e⟩ := mem_image.1 h; cases e
  | succ n => intro h; have := ((act_mem μ B).1 h).2.1; rw [mean_twin, self] at this; cases this
/-- put the twin in at one place of the past -/
def swap : List Bool → Th I → Th I | [], x => twin x | _ :: _, leaf i => leaf i | c :: a, act p q => if c then act p (swap a q) else act (swap a p) q
theorem swap_swap (a : List Bool) (x : Th I) : swap a (swap a x) = x := by
  induction a generalizing x with
  | nil => exact twin_twin x
  | cons c a ih => cases x with
    | leaf i => rfl
    | act p q => cases c <;> simp [swap, ih]
theorem mean_swap (a : List Bool) (x : Th I) : mean μ (swap a x) = mean μ x := by
  induction a generalizing x with
  | nil => exact mean_twin μ x
  | cons c a ih => cases x with
    | leaf i => rfl
    | act p q => cases c <;> simp [swap, mean, ih]
theorem swap_mem (both : ∀ v w, B v w = B w v) (a : List Bool) {n : ℕ} {v : V} {x : Th I} (h : x ∈ T μ B n v) : swap a x ∈ T μ B n v := by
  induction a generalizing n v x with
  | nil => cases x with
    | leaf i => exact h
    | act p q => cases n with
      | zero => obtain ⟨i, _, e⟩ := mem_image.1 h; cases e
      | succ n => have h := (act_mem μ B).1 h; exact (act_mem μ B).2 ⟨by rw [add_comm]; exact h.1, by rw [both]; exact h.2.1, h.2.2.2, h.2.2.1⟩
  | cons c a ih => cases x with
    | leaf i => exact h
    | act p q => cases n with
      | zero => obtain ⟨i, _, e⟩ := mem_image.1 h; cases e
      | succ n =>
        have h := (act_mem μ B).1 h
        cases c with
        | false => exact (act_mem μ B).2 (by rw [mean_swap]; exact ⟨h.1, h.2.1, ih h.2.2.1, h.2.2.2⟩)
        | true => exact (act_mem μ B).2 (by rw [mean_swap]; exact ⟨h.1, h.2.1, h.2.2.1, ih h.2.2.2⟩)
theorem sub_swap (a : List Bool) (x : Th I) : sub a (swap a x) = (sub a x).map twin := by
  induction a generalizing x with
  | nil => rfl
  | cons c a ih => cases x with
    | leaf i => rfl
    | act p q => cases c <;> simp [swap, sub, ih]
theorem sub_swap_other (a b : List Bool) (ne : a ≠ b) (len : a.length = b.length) (x : Th I) : sub b (swap a x) = sub b x := by
  induction a generalizing b x with
  | nil => cases b with
    | nil => exact absurd rfl ne
    | cons d b => simp at len
  | cons c a ih => cases b with
    | nil => simp at len
    | cons d b => cases x with
      | leaf i => rfl
      | act p q =>
        have len' : a.length = b.length := by simpa using len
        cases c <;> cases d <;> simp only [swap, sub, if_true, if_false, Bool.false_eq_true]
        · exact ih b (fun h => ne (by rw [h])) len' p
        · exact ih b (fun h => ne (by rw [h])) len' q
/-- the sign that stands at a place: s = any sign on things that are made -/
def val (s : Th I → Bool) (a : List Bool) (x : Th I) : Bool := match sub a x with | some t => s t | none => false
/-- all things of depth n at most, that mean v, and that have at each place of L (all j steps down) a made thing that means what M says -/
def alike (n : ℕ) (v : V) (L : Finset (List Bool)) (M : List Bool → V) : Finset (Th I) := (T μ B n v).filter fun x => ∀ b ∈ L, ∃ t ∈ sub b x, (∀ i, t ≠ leaf i) ∧ mean μ t = M b
theorem swap_alike (both : ∀ v w, B v w = B w v) (n j : ℕ) (v : V) (L : Finset (List Bool)) (M : List Bool → V) (len : ∀ b ∈ L, b.length = j) (a : List Bool) (ha : a ∈ L) {x : Th I} (h : x ∈ alike μ B n v L M) : swap a x ∈ alike μ B n v L M := by
  obtain ⟨h1, h2⟩ := mem_filter.1 h
  refine mem_filter.2 ⟨swap_mem μ B both a h1, fun b hb => ?_⟩
  obtain ⟨t, ht, hl, hm⟩ := h2 b hb
  by_cases e : a = b
  · subst e; refine ⟨twin t, ?_, ?_, by rw [mean_twin]; exact hm⟩
    · rw [sub_swap, Option.mem_def.1 ht]; rfl
    · cases t with
      | leaf i => exact absurd rfl (hl i)
      | act p q => intro i h; cases h
  · exact ⟨t, by rw [sub_swap_other a b e ((len a ha).trans (len b hb).symm)]; exact ht, hl, hm⟩
theorem val_swap (s : Th I → Bool) (odd : ∀ p q, s (act q p) = !(s (act p q))) (n j : ℕ) (v : V) (L : Finset (List Bool)) (M : List Bool → V) (len : ∀ b ∈ L, b.length = j) (a : List Bool) (ha : a ∈ L) {x : Th I} (h : x ∈ alike μ B n v L M) (b : List Bool) (hb : b ∈ L) : val s b (swap a x) = if b = a then !(val s b x) else val s b x := by
  obtain ⟨t, ht, hl, _⟩ := (mem_filter.1 h).2 b hb
  by_cases e : b = a
  · subst e; rw [if_pos rfl, val, val, sub_swap, Option.mem_def.1 ht]
    cases t with
    | leaf i => exact absurd rfl (hl i)
    | act p q => exact odd p q
  · rw [if_neg e, val, val, sub_swap_other a b (Ne.symm e) ((len a ha).trans (len b hb).symm)]
/-- **4. The things themselves make all picks, each as often.** Take all things of one depth and meaning that have the same meanings j steps down. For each way σ to choose the signs down there, as many of these things have just that one. Nothing is weighed but: each thing once. -/
theorem each_pick_as_often (both : ∀ v w, B v w = B w v) (s : Th I → Bool) (odd : ∀ p q, s (act q p) = !(s (act p q))) (n j : ℕ) (v : V) (L : Finset (List Bool)) (M : List Bool → V) (len : ∀ b ∈ L, b.length = j) (σ τ : List Bool → Bool) :
    ((alike μ B n v L M).filter fun x => ∀ b ∈ L, val s b x = σ b).card = ((alike μ B n v L M).filter fun x => ∀ b ∈ L, val s b x = τ b).card := by
  classical
  have one : ∀ (σ : List Bool → Bool) (a : List Bool), a ∈ L → ((alike μ B n v L M).filter fun x => ∀ b ∈ L, val s b x = σ b).card ≤ ((alike μ B n v L M).filter fun x => ∀ b ∈ L, val s b x = (if b = a then !(σ b) else σ b)).card := by
    intro σ a ha
    refine card_le_card_of_injOn (swap a) (fun x hx => ?_) (fun x _ y _ h => by have := congrArg (swap a) h; rwa [swap_swap, swap_swap] at this)
    have hx := mem_filter.1 hx
    refine mem_filter.2 ⟨swap_alike μ B both n j v L M len a ha hx.1, fun b hb => ?_⟩
    rw [val_swap μ B s odd n j v L M len a ha hx.1 b hb, hx.2 b hb]
  have all : ∀ D : Finset (List Bool), D ⊆ L → ∀ σ : List Bool → Bool, ((alike μ B n v L M).filter fun x => ∀ b ∈ L, val s b x = σ b).card ≤ ((alike μ B n v L M).filter fun x => ∀ b ∈ L, val s b x = (if b ∈ D then !(σ b) else σ b)).card := by
    intro D; induction D using Finset.induction_on with
    | empty => intro _ σ; simp
    | insert ha ih =>
      rename_i a D; intro hD σ
      refine (ih (fun b hb => hD (mem_insert_of_mem hb)) σ).trans ((one _ a (hD (mem_insert_self _ _))).trans (le_of_eq ?_))
      congr 1; refine filter_congr fun x _ => forall₂_congr fun b _ => ?_
      by_cases e : b = a
      · subst e; simp [ha]
      · simp [e]
  have half : ∀ σ τ : List Bool → Bool, ((alike μ B n v L M).filter fun x => ∀ b ∈ L, val s b x = σ b).card ≤ ((alike μ B n v L M).filter fun x => ∀ b ∈ L, val s b x = τ b).card := by
    intro σ τ; refine (all (L.filter fun b => σ b ≠ τ b) (filter_subset _ _) σ).trans (le_of_eq ?_)
    congr 1; refine filter_congr fun x _ => forall₂_congr fun b hb => ?_
    by_cases e : σ b = τ b
    · simp [e]
    · have : (!(σ b)) = τ b := by revert e; cases σ b <;> cases τ b <;> simp
      simp [hb, e, this]
  exact le_antisymm (half σ τ) (half τ σ)
/-- the sign of a ring: the product over a set of places -/
def ring (s : Th I → Bool) (A : Finset (List Bool)) (x : Th I) : ℝ := ∏ a ∈ A, Ways.piece (val s a x)
/-- over the things, each once, every ring comes out even -/
theorem ring_even (both : ∀ v w, B v w = B w v) (s : Th I → Bool) (odd : ∀ p q, s (act q p) = !(s (act p q))) (n j : ℕ) (v : V) (L : Finset (List Bool)) (M : List Bool → V) (len : ∀ b ∈ L, b.length = j) (A : Finset (List Bool)) (hA : A ⊆ L) (h : A.Nonempty) : ∑ x ∈ alike μ B n v L M, ring s A x = 0 := by
  obtain ⟨a, ha⟩ := h
  have e : ∑ x ∈ alike μ B n v L M, ring s A x = ∑ x ∈ alike μ B n v L M, - ring s A x := by
    refine sum_nbij' (swap a) (swap a) (fun x hx => swap_alike μ B both n j v L M len a (hA ha) hx) (fun x hx => swap_alike μ B both n j v L M len a (hA ha) hx) (fun x _ => swap_swap a x) (fun x _ => swap_swap a x) fun x hx => ?_
    unfold ring; rw [← mul_prod_erase A _ ha, ← mul_prod_erase A (fun b => Ways.piece (val s b (swap a x))) ha, val_swap μ B s odd n j v L M len a (hA ha) hx a (hA ha), if_pos rfl, Ways.piece_not, neg_mul, neg_neg]
    congr 1; refine prod_congr rfl fun b hb => ?_
    rw [val_swap μ B s odd n j v L M len a (hA ha) hx b (hA (mem_erase.1 hb).2), if_neg (mem_erase.1 hb).1]
  rw [sum_neg_distrib] at e; linarith
theorem ring_mul (s : Th I → Bool) (A C : Finset (List Bool)) (x : Th I) : ring s A x * ring s C x = ring s (symmDiff A C) x := by
  have hA : ring s A x = ring s (A \ C) x * ring s (A ∩ C) x := by unfold ring; rw [← prod_union (disjoint_sdiff_inter A C), sdiff_union_inter]
  have hC : ring s C x = ring s (C \ A) x * ring s (A ∩ C) x := by unfold ring; rw [inter_comm, ← prod_union (disjoint_sdiff_inter C A), sdiff_union_inter]
  have hh : ring s (A ∩ C) x * ring s (A ∩ C) x = 1 := by unfold ring; rw [← prod_mul_distrib]; exact prod_eq_one fun b _ => Ways.piece_sq _
  have hS : ring s (symmDiff A C) x = ring s (A \ C) x * ring s (C \ A) x := by unfold ring; exact prod_union disjoint_sdiff_sdiff
  rw [hA, hC, hS]; calc _ = ring s (A \ C) x * ring s (C \ A) x * (ring s (A ∩ C) x * ring s (A ∩ C) x) := by ring
    _ = _ := by rw [hh, mul_one]
/-- **The size of a bend.** Each gap is a count of N ring signs in a thing's own past. Over the things, each once, its mean square is just N, and two gaps have nothing to do with each other. So a past has a bend, and for most pasts it is about the root of N: small beside N. -/
theorem two_gaps {ι : Type*} [DecidableEq ι] (both : ∀ v w, B v w = B w v) (s : Th I → Bool) (odd : ∀ p q, s (act q p) = !(s (act p q))) (n j : ℕ) (v : V) (L : Finset (List Bool)) (M : List Bool → V) (len : ∀ b ∈ L, b.length = j)
    (N : ℕ) (rings : ι → Fin N → Finset (List Bool)) (inside : ∀ i k, rings i k ⊆ L) (different : ∀ i k i' k', rings i k = rings i' k' → i = i' ∧ k = k') (i i' : ι) :
    ∑ x : {x // x ∈ alike μ B n v L M}, (∑ k, ring s (rings i k) x.1) * (∑ k, ring s (rings i' k) x.1) = if i = i' then (N : ℝ) * (alike μ B n v L M).card else 0 := by
  have two : ∀ A C : Finset (List Bool), A ⊆ L → C ⊆ L → ∑ x : {x // x ∈ alike μ B n v L M}, ring s A x.1 * ring s C x.1 = if A = C then ((alike μ B n v L M).card : ℝ) else 0 := by
    intro A C hA hC
    rw [sum_coe_sort (alike μ B n v L M) fun x => ring s A x * ring s C x, sum_congr rfl fun x _ => ring_mul s A C x]
    by_cases h : A = C
    · subst h; rw [if_pos rfl, symmDiff_self]; simp [ring]
    · rw [if_neg h]; refine ring_even μ B both s odd n j v L M len _ ?_ (nonempty_iff_ne_empty.2 fun e => h (symmDiff_eq_bot.1 (by simpa using e)))
      intro b hb; rcases mem_symmDiff.1 hb with h | h
      · exact hA h.1
      · exact hC h.1
  rw [sum_congr rfl fun x _ => sum_mul_sum _ _ _ _, sum_comm, sum_congr rfl fun k _ => sum_comm, sum_congr rfl fun k _ => sum_congr rfl fun k' _ => two (rings i k) (rings i' k') (inside i k) (inside i' k')]
  by_cases h : i = i'
  · subst h
    rw [if_pos rfl, sum_congr rfl fun k _ => by rw [sum_eq_single k (fun m _ hm => if_neg fun e => hm (different _ _ _ _ e).2.symm) fun h => absurd (mem_univ k) h, if_pos rfl]]
    simp
  · rw [if_neg h]; exact sum_eq_zero fun k _ => sum_eq_zero fun k' _ => if_neg fun e => h (different _ _ _ _ e).1
/-- **5. So "each way once" is "each thing once".** Each gap is a count of N ring signs in a thing's own past, and all these rings are different. Over the things, each once, the mean of those that tell t is the least squares way, if it is a sum in t. No weight on picks is put in. -/
theorem past_gaps_are_least {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ] (both : ∀ v w, B v w = B w v) (s : Th I → Bool) (odd : ∀ p q, s (act q p) = !(s (act p q))) (n j : ℕ) (v : V) (L : Finset (List Bool)) (M : List Bool → V) (len : ∀ b ∈ L, b.length = j)
    (some_thing : (alike μ B n v L M).Nonempty) (N : ℕ) (hN : 0 < N) (rings : ι → Fin N → Finset (List Bool)) (inside : ∀ i k, rings i k ⊆ L) (different : ∀ i k i' k', rings i k = rings i' k' → i = i' ∧ k = k') (A : Matrix κ ι ℝ) (R : Matrix ι κ ℝ)
    (mean_adds : ∀ t i, ∑ x ∈ univ.filter (fun x : {x // x ∈ alike μ B n v L M} => A *ᵥ (fun i => ∑ k, ring s (rings i k) x.1) = t), ((∑ k, ring s (rings i k) x.1) - (R *ᵥ t) i) = 0) (y : ι → ℝ) :
    A *ᵥ (R *ᵥ (A *ᵥ y)) = A *ᵥ y ∧ ∑ i, (R *ᵥ (A *ᵥ y)) i ^ 2 ≤ ∑ i, y i ^ 2 ∧ (∑ i, (R *ᵥ (A *ᵥ y)) i ^ 2 = ∑ i, y i ^ 2 → R *ᵥ (A *ᵥ y) = y) := by
  exact Ways.mean_is_least (fun (x : {x // x ∈ alike μ B n v L M}) i => ∑ k, ring s (rings i k) x.1) (N * (alike μ B n v L M).card) (by have := card_pos.2 some_thing; positivity) (two_gaps μ B both s odd n j v L M len N rings inside different) A R mean_adds y
/-- a sign as sought is there: each start thing plus, and [p, q] = sign of p x sign of q x what the order gives. (Here the order gives minus just when p comes after q in some fixed list; any such rule will do.) -/
theorem such_a_sign (e : Th I → Th I → Bool) (turned : ∀ p q, e q p = !(e p q)) : ∃ s : Th I → Bool, ∀ p q, s (act q p) = !(s (act p q)) := by
  let s : Th I → Bool := fun x => Th.rec (motive := fun _ => Bool) (fun _ => true) (fun p q a b => xor (xor a b) (e p q)) x
  refine ⟨s, fun p q => ?_⟩
  show xor (xor (s q) (s p)) (e q p) = !(xor (xor (s p) (s q)) (e p q))
  rw [turned]; cases s p <;> cases s q <;> cases e p q <;> rfl
end Past
#print axioms Past.stays
#print axioms Past.one_place
#print axioms Past.two_places
#print axioms Past.past_is_a_pick
#print axioms Past.grows
#print axioms Past.twins_never_meet
#print axioms Past.each_pick_as_often
#print axioms Past.ring_even
#print axioms Past.two_gaps
#print axioms Past.past_gaps_are_least
