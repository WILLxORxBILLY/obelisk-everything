import Past
/-! # Does each ring count once, for its nearest reader? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Jan 1, 2027. Ellis session, run 84.
A ring = a set of places in the past of a thing whose things add up to nothing. A reader of it = a thing that has all of them in its past. `Past` is closure/twins/Past.lean (run 83), `Ways` is closure/ways/Ways.lean (run 81). -/
open Finset Matrix Past
set_option linter.unusedSectionVars false
namespace Reader
variable {I V : Type*} [Fintype I] [DecidableEq I] [AddCommGroup V] [Fintype V] [DecidableEq V] (μ : I → V) (B : V → V → Bool)
/-- **1. In one past each ring has just one nearest reader:** the lowest place from which all its things are seen. -/
theorem one_nearest (A : Finset (List Bool)) (h : A.Nonempty) : ∃! c : List Bool, (∀ a ∈ A, c <+: a) ∧ ∀ d, (∀ a ∈ A, d <+: a) → d <+: c := by
  classical
  obtain ⟨a, ha⟩ := h
  let P : Finset (List Bool) := a.inits.toFinset.filter fun c => ∀ b ∈ A, c <+: b
  have hP : P.Nonempty := ⟨[], by simp [P]⟩
  obtain ⟨c, hc, big⟩ := P.exists_max_image List.length hP
  have hc' := (mem_filter.1 hc).2
  have top : ∀ d, (∀ b ∈ A, d <+: b) → d <+: c := fun d hd =>
    List.prefix_of_prefix_length_le (hd a ha) (hc' a ha) (big d (mem_filter.2 ⟨by simpa using hd a ha, hd⟩))
  exact ⟨c, ⟨hc', top⟩, fun d ⟨h1, h2⟩ => (top d h1).eq_of_length_le (h2 c hc').length_le⟩
/-- **2. But most rings have the top as nearest reader.** Of all ways to take k + 1 places from the two halves of a past, m in each, only one in 2 ^ k lies in one half. -/
theorem mostly_top (k m : ℕ) : (univ.filter fun f : Fin (k + 1) → Bool × Fin m => ∀ i, (f i).1 = (f 0).1).card * 2 ^ k = Fintype.card (Fin (k + 1) → Bool × Fin m) := by
  have e : (univ.filter fun f : Fin (k + 1) → Bool × Fin m => ∀ i, (f i).1 = (f 0).1) = (univ : Finset (Bool × (Fin (k + 1) → Fin m))).image fun g i => (g.1, g.2 i) := by
    ext f; constructor
    · intro h; exact mem_image.2 ⟨((f 0).1, fun i => (f i).2), mem_univ _, by ext i <;> simp [(mem_filter.1 h).2 i]⟩
    · intro h; obtain ⟨g, _, rfl⟩ := mem_image.1 h; simp
  rw [e, card_image_of_injective]
  · simp only [card_univ, Fintype.card_prod, Fintype.card_bool, Fintype.card_fin, Fintype.card_fun, mul_pow]; ring
  · rintro ⟨a, g⟩ ⟨b, h⟩ e; have h0 := congrFun e 0; simp only [Prod.mk.injEq] at h0
    exact Prod.ext h0.1 (funext fun i => (Prod.mk.inj (congrFun e i)).2)
/-- **3. No act closes a ring.** What is made never means nothing: the last act would join two that mean the same, and these are not other. -/
theorem no_ring_closes (two : ∀ v : V, v + v = 0) (self : ∀ v, B v v = false) (start : ∀ i, μ i ≠ 0) (n : ℕ) : T μ B n 0 = ∅ := by
  refine eq_empty_iff_forall_not_mem.2 fun x h => ?_
  cases x with
  | leaf i => exact start i ((leaf_mem μ B).1 h)
  | act p q => cases n with
    | zero => obtain ⟨i, _, e⟩ := mem_image.1 h; cases e
    | succ n =>
      obtain ⟨a, b, _, _⟩ := (act_mem μ B).1 h
      have : mean μ p = mean μ q := by
        have h := congrArg (· + mean μ q) a; simpa [add_assoc, two] using h
      rw [this, self] at b; cases b
section signs
variable (σ : I → ℝ) (e : Th I → Th I → ℝ)
/-- the sign of a thing: the signs of its makers, and what the order gives -/
def sg : Th I → ℝ | .leaf i => σ i | .act p q => sg p * sg q * e p q
/-- what all orders in the past give, and no more -/
def orders : Th I → ℝ | .leaf _ => 1 | .act p q => orders p * orders q * e p q
/-- how often a start thing stands in the past -/
def often : Th I → I → ℕ | .leaf i => Pi.single i 1 | .act p q => often p + often q
/-- **4. An act has one ring of its own:** the two and what they make. Its sign is the order, and nothing else. -/
theorem own_ring (hσ : ∀ i, σ i * σ i = 1) (he : ∀ p q, e p q * e p q = 1) (p q : Th I) : sg σ e (.act p q) * sg σ e p * sg σ e q = e p q := by
  have sq : ∀ x, sg σ e x * sg σ e x = 1 := by
    intro x; induction x with
    | leaf i => exact hσ i
    | act p q a b => calc _ = (sg σ e p * sg σ e p) * (sg σ e q * sg σ e q) * (e p q * e p q) := by simp only [sg]; ring
        _ = 1 := by rw [a, b, he]; norm_num
  calc _ = (sg σ e p * sg σ e p) * (sg σ e q * sg σ e q) * e p q := by simp only [sg]; ring
    _ = _ := by rw [sq, sq]; ring
theorem sign_is_orders (x : Th I) : sg σ e x = (∏ i, σ i ^ often x i) * orders e x := by
  induction x with
  | leaf i => simp [sg, orders, often, Pi.single_apply, pow_ite, prod_ite_eq']
  | act p q a b => simp only [sg, orders, often, Pi.add_apply, pow_add, prod_mul_distrib]; rw [a, b]; ring
/-- **5. And each ring is made of such own rings.** If each start thing stands an even number of times behind a ring, the sign of the ring is the product of the orders of the acts behind it. -/
theorem ring_is_orders {κ : Type*} (hσ : ∀ i, σ i * σ i = 1) (A : Finset κ) (x : κ → Th I) (even : ∀ i, Even (∑ k ∈ A, often (x k) i)) : ∏ k ∈ A, sg σ e (x k) = ∏ k ∈ A, orders e (x k) := by
  rw [prod_congr rfl fun k _ => sign_is_orders σ e (x k), prod_mul_distrib, prod_comm]
  have h : ∀ i, ∏ k ∈ A, σ i ^ often (x k) i = 1 := fun i => by
    rw [prod_pow_eq_pow_sum]; obtain ⟨r, hr⟩ := even i; rw [hr, ← two_mul, pow_mul, sq, hσ, one_pow]
  rw [prod_congr rfl fun i _ => h i, prod_const_one, one_mul]
end signs
section new
open Module
variable {K P Q W : Type*} [Field K] [AddCommGroup P] [Module K P] [FiniteDimensional K P] [AddCommGroup Q] [Module K Q] [FiniteDimensional K Q] [AddCommGroup W] [Module K W] [FiniteDimensional K W]
/-- **6. What a reader can tell of rings, and its makers can not.** f = what sets of things in the past of the first maker mean, g = the same for the second. Closed sets = those that mean nothing. The reader has just as many more free ring signs than both makers, as they have free meanings in common. -/
theorem new_at_reader (f : P →ₗ[K] W) (g : Q →ₗ[K] W) : finrank K (LinearMap.ker (f.coprod g)) = finrank K (LinearMap.ker f) + finrank K (LinearMap.ker g) + finrank K (LinearMap.range f ⊓ LinearMap.range g : Submodule K W) := by
  have a := LinearMap.finrank_range_add_finrank_ker f; have b := LinearMap.finrank_range_add_finrank_ker g; have c := LinearMap.finrank_range_add_finrank_ker (f.coprod g)
  have d := Submodule.finrank_sup_add_finrank_inf_eq (LinearMap.range f) (LinearMap.range g)
  rw [LinearMap.range_coprod, finrank_prod] at c; omega
/-- so never more than there are free meanings in all, however deep the makers are -/
theorem few_new (f : P →ₗ[K] W) (g : Q →ₗ[K] W) : finrank K (LinearMap.ker (f.coprod g)) ≤ finrank K (LinearMap.ker f) + finrank K (LinearMap.ker g) + finrank K W := by
  rw [new_at_reader]; exact Nat.add_le_add_left (Submodule.finrank_le _) _
end new
section apart
variable {κ : Type*} [Fintype κ] [DecidableEq κ]
/-- the places that stand in an odd number of the rings F -/
def odd (L : Finset (List Bool)) (A : κ → Finset (List Bool)) (F : Finset κ) : Finset (List Bool) := L.filter fun a => Odd (F.filter fun k => a ∈ A k).card
theorem ring_prod (s : Th I → Bool) (L : Finset (List Bool)) (A : κ → Finset (List Bool)) (inside : ∀ k, A k ⊆ L) (F : Finset κ) (x : Th I) : ∏ k ∈ F, ring s (A k) x = ring s (odd L A F) x := by
  have e : ∀ k, ring s (A k) x = ∏ a ∈ L, if a ∈ A k then Ways.piece (val s a x) else 1 := fun k => by
    unfold ring; rw [prod_ite_mem, inter_eq_right.2 (inside k)]
  rw [prod_congr rfl fun k _ => e k, prod_comm]; unfold ring odd; rw [prod_filter]
  refine prod_congr rfl fun a _ => ?_
  rw [prod_ite, prod_const_one, mul_one, prod_const]
  by_cases h : Odd (F.filter fun k => a ∈ A k).card
  · rw [if_pos h]; obtain ⟨r, hr⟩ := h; rw [hr, pow_add, pow_mul, sq, Ways.piece_sq, one_pow, one_mul, pow_one]
  · rw [if_neg h]; obtain ⟨r, hr⟩ := Nat.not_odd_iff_even.1 h; rw [hr, ← two_mul, pow_mul, sq, Ways.piece_sq, one_pow]
/-- **7. Rings of which no set closes up are free of each other.** Over the things, each once, each pattern of their signs is had equally often: by one in 2 ^ (number of rings). -/
theorem untied (both : ∀ v w, B v w = B w v) (s : Th I → Bool) (turned : ∀ p q, s (.act q p) = !(s (.act p q))) (n j : ℕ) (v : V) (L : Finset (List Bool)) (M : List Bool → V) (len : ∀ b ∈ L, b.length = j) (A : κ → Finset (List Bool)) (inside : ∀ k, A k ⊆ L)
    (free : ∀ F : Finset κ, F.Nonempty → (odd L A F).Nonempty) (τ : κ → Bool) : (((alike μ B n v L M).filter fun x => ∀ k, ring s (A k) x = Ways.piece (τ k)).card : ℝ) * 2 ^ Fintype.card κ = (alike μ B n v L M).card := by
  have pm : ∀ (C : Finset (List Bool)) x, ring s C x = 1 ∨ ring s C x = -1 := by
    intro C x; have h : ring s C x * ring s C x = 1 := by unfold ring; rw [← prod_mul_distrib]; exact prod_eq_one fun b _ => Ways.piece_sq _
    exact mul_self_eq_one_iff.1 h
  have one : ∀ x, (if ∀ k, ring s (A k) x = Ways.piece (τ k) then (1:ℝ) else 0) * 2 ^ Fintype.card κ = ∏ k, (Ways.piece (τ k) * ring s (A k) x + 1) := by
    intro x
    by_cases h : ∀ k, ring s (A k) x = Ways.piece (τ k)
    · rw [if_pos h, one_mul, prod_congr rfl fun k _ => by rw [h k, Ways.piece_sq], prod_const, card_univ]; norm_num
    · rw [if_neg h, zero_mul]; obtain ⟨k, hk⟩ := not_forall.1 h; symm; refine prod_eq_zero (mem_univ k) ?_
      rcases pm (A k) x with a | a <;> rw [a] at hk ⊢ <;> cases hτ : τ k <;> simp_all [Ways.piece]
  rw [← sum_boole, sum_mul, sum_congr rfl fun x _ => one x, sum_congr rfl fun x _ => prod_add_one univ, sum_comm, sum_eq_single ∅]
  · simp
  · intro F _ hF
    rw [sum_congr rfl fun x _ => by rw [prod_mul_distrib, ring_prod s L A inside F x], ← mul_sum, ring_even μ B both s turned n j v L M len (odd L A F) (filter_subset _ _) (free F (nonempty_iff_ne_empty.2 hF)), mul_zero]
  · intro h; exact absurd (mem_powerset.2 (empty_subset _)) h
/-- rings that share no act are of that kind -/
theorem apart_free (L : Finset (List Bool)) (A : κ → Finset (List Bool)) (inside : ∀ k, A k ⊆ L) (some_ : ∀ k, (A k).Nonempty) (apart : ∀ k l, k ≠ l → Disjoint (A k) (A l)) (F : Finset κ) (hF : F.Nonempty) : (odd L A F).Nonempty := by
  obtain ⟨k, hk⟩ := hF; obtain ⟨a, ha⟩ := some_ k
  refine ⟨a, mem_filter.2 ⟨inside k ha, ?_⟩⟩
  have : (F.filter fun l => a ∈ A l) = {k} := by
    ext l; rw [mem_filter, mem_singleton]; constructor
    · rintro ⟨_, h⟩; by_contra ne; exact disjoint_left.1 (apart l k ne) h ha
    · rintro rfl; exact ⟨hk, ha⟩
  rw [this]; exact odd_one
/-- if a set of them closes up, it is tied: the product is plus in each thing -/
theorem tied (s : Th I → Bool) (L : Finset (List Bool)) (A : κ → Finset (List Bool)) (inside : ∀ k, A k ⊆ L) (F : Finset κ) (closed : odd L A F = ∅) (x : Th I) : ∏ k ∈ F, ring s (A k) x = 1 := by
  rw [ring_prod s L A inside, closed]; simp [ring]
/-- **8. So if each act counts once, the things are run 81's ways, exactly.** N rings for each gap, and no two of all these rings share an act. What one counts over the things is what one counts over all ways, each once: for whatever one asks (Φ) of the gaps. -/
theorem acts_once_are_ways {ι : Type*} [Fintype ι] [DecidableEq ι] (both : ∀ v w, B v w = B w v) (s : Th I → Bool) (turned : ∀ p q, s (.act q p) = !(s (.act p q))) (n j : ℕ) (v : V) (L : Finset (List Bool)) (M : List Bool → V) (len : ∀ b ∈ L, b.length = j)
    (N : ℕ) (A : ι × Fin N → Finset (List Bool)) (inside : ∀ k, A k ⊆ L) (some_ : ∀ k, (A k).Nonempty) (apart : ∀ k l, k ≠ l → Disjoint (A k) (A l)) (Φ : (ι → ℝ) → ℝ) :
    (∑ x ∈ alike μ B n v L M, Φ fun i => ∑ k, ring s (A (i, k)) x) * 2 ^ Fintype.card (ι × Fin N) = (alike μ B n v L M).card * ∑ w : ι × Fin N → Bool, Φ (Ways.reading w) := by
  classical
  let pat : Th I → ι × Fin N → Bool := fun x k => decide (ring s (A k) x = 1)
  have pm : ∀ k x, ring s (A k) x = Ways.piece (pat x k) := by
    intro k x; have h : ring s (A k) x * ring s (A k) x = 1 := by unfold ring; rw [← prod_mul_distrib]; exact prod_eq_one fun b _ => Ways.piece_sq _
    rcases mul_self_eq_one_iff.1 h with a | a
    · simp [pat, a, Ways.piece]
    · have : ¬ (-1 : ℝ) = 1 := by norm_num
      simp [pat, a, Ways.piece, this]
  have inj : ∀ a b : Bool, Ways.piece a = Ways.piece b → a = b := by intro a b; cases a <;> cases b <;> norm_num [Ways.piece]
  rw [← sum_fiberwise_of_maps_to (s := alike μ B n v L M) (t := univ) (g := pat) (fun x _ => mem_univ _), sum_mul, mul_sum]
  refine sum_congr rfl fun w _ => ?_
  have h1 : ∀ x ∈ (alike μ B n v L M).filter (fun x => pat x = w), (Φ fun i => ∑ k, ring s (A (i, k)) x) = Φ (Ways.reading w) := fun x hx => by
    congr 1; funext i; unfold Ways.reading; exact sum_congr rfl fun k _ => by rw [pm, (mem_filter.1 hx).2]
  have h2 : (alike μ B n v L M).filter (fun x => pat x = w) = (alike μ B n v L M).filter fun x => ∀ k, ring s (A k) x = Ways.piece (w k) := by
    refine filter_congr fun x _ => ⟨fun h k => by rw [pm, h], fun h => funext fun k => inj _ _ (by rw [← pm, h])⟩
  rw [sum_congr rfl h1, sum_const, nsmul_eq_mul, h2, ← untied μ B both s turned n j v L M len A inside (apart_free L A inside some_ apart) w]; ring
end apart
section layers
/-- what the order of the act at a place gives; 0 if there is no act at that place -/
def order_at (e : V → V → ℝ) (a : List Bool) (x : Th I) : ℝ := match sub a x with | some (.act p q) => e (mean μ p) (mean μ q) | _ => 0
theorem acts_other (a : List Bool) {n : ℕ} {v : V} {x p q : Th I} (h : x ∈ T μ B n v) (ha : sub a x = some (.act p q)) : B (mean μ p) (mean μ q) = true := by
  induction a generalizing n v x with
  | nil =>
    simp only [Past.sub, Option.some.injEq] at ha; subst ha
    cases n with
    | zero => obtain ⟨i, _, e⟩ := mem_image.1 h; cases e
    | succ n => exact ((act_mem μ B).1 h).2.1
  | cons c a ih => cases x with
    | leaf i => cases ha
    | act r s => cases n with
      | zero => obtain ⟨i, _, e⟩ := mem_image.1 h; cases e
      | succ n => have m := (act_mem μ B).1 h; cases c with
        | false => exact ih m.2.2.1 ha
        | true => exact ih m.2.2.2 ha
theorem order_swap_other (e : V → V → ℝ) (a b : List Bool) (ne : a ≠ b) (len : b.length ≤ a.length) (x : Th I) : order_at μ e b (swap a x) = order_at μ e b x := by
  induction a generalizing b x with
  | nil => cases b with
    | nil => exact absurd rfl ne
    | cons d b => simp at len
  | cons c a ih => cases x with
    | leaf i => rfl
    | act p q => cases b with
      | nil => cases c <;> simp [order_at, swap, Past.sub, mean_swap]
      | cons d b =>
        have len' : b.length ≤ a.length := by simpa using len
        cases c <;> cases d
        · exact ih b (fun h => ne (by rw [h])) len' p
        · rfl
        · rfl
        · exact ih b (fun h => ne (by rw [h])) len' q
/-- **9. The orders of all acts of a past are free of each other, on all layers together.** Take any places, high and low. Over all things of one depth and meaning, each once, the product of the orders there comes out even. (Turn the deepest of them: no other one of them changes.) -/
theorem orders_free (both : ∀ v w, B v w = B w v) (e : V → V → ℝ) (turned : ∀ v w, B v w = true → e w v = - e v w) (n : ℕ) (v : V) (A : Finset (List Bool)) (h : A.Nonempty) : ∑ x ∈ T μ B n v, ∏ a ∈ A, order_at μ e a x = 0 := by
  obtain ⟨a, ha, deep⟩ := A.exists_max_image List.length h
  have s : ∑ x ∈ T μ B n v, ∏ b ∈ A, order_at μ e b x = ∑ x ∈ T μ B n v, - ∏ b ∈ A, order_at μ e b x := by
    refine sum_nbij' (swap a) (swap a) (fun x hx => swap_mem μ B both a hx) (fun x hx => swap_mem μ B both a hx) (fun x _ => swap_swap a x) (fun x _ => swap_swap a x) fun x hx => ?_
    have self : order_at μ e a (swap a x) = - order_at μ e a x := by
      unfold order_at; rw [sub_swap]
      cases hs : sub a x with
      | none => simp
      | some t => cases t with
        | leaf i => simp [twin]
        | act p q => simpa [twin] using turned _ _ (acts_other μ B a hx hs)
    rw [← mul_prod_erase A _ ha, ← mul_prod_erase A (fun b => order_at μ e b (swap a x)) ha, self, neg_mul, neg_neg]
    congr 1; exact prod_congr rfl fun b hb => (order_swap_other μ e a b (Ne.symm (mem_erase.1 hb).1) (deep b (mem_erase.1 hb).2) x).symm
  rw [sum_neg_distrib] at s; linarith
end layers
/-- **10. The length of a ring does not matter, if no act counts twice.** Each ring takes at least one of the m copies of some act, and no two rings take the same one. So there are at most m rings, for rings of four and rings of six alike. -/
theorem at_most_copies {κ : Type*} [Fintype κ] (A : κ → Finset (List Bool)) (K : Finset (List Bool)) (takes : ∀ k, (A k ∩ K).Nonempty) (apart : ∀ k l, k ≠ l → Disjoint (A k) (A l)) : Fintype.card κ ≤ K.card := by
  classical
  choose f hf using takes
  refine card_le_card_of_injOn f (fun k _ => (mem_inter.1 (hf k)).2) fun k _ l _ h => ?_
  by_contra ne; exact disjoint_left.1 (apart k l ne) (mem_inter.1 (hf k)).1 (h ▸ (mem_inter.1 (hf l)).1)
/-- and m rings can be had, for each length: take the copies in turn -/
theorem copies_give {P : Type*} [DecidableEq P] (len m : ℕ) (c : Fin len → Fin m → P) (one : ∀ i k i' k', c i k = c i' k' → i = i' ∧ k = k') (k l : Fin m) (ne : k ≠ l) : Disjoint (univ.image fun i => c i k) (univ.image fun i => c i l) := by
  refine disjoint_left.2 fun x hx hy => ?_
  obtain ⟨i, _, rfl⟩ := mem_image.1 hx; obtain ⟨i', _, h⟩ := mem_image.1 hy
  exact ne (one _ _ _ _ h).2.symm
end Reader
#print axioms Reader.one_nearest
#print axioms Reader.mostly_top
#print axioms Reader.no_ring_closes
#print axioms Reader.own_ring
#print axioms Reader.ring_is_orders
#print axioms Reader.new_at_reader
#print axioms Reader.few_new
#print axioms Reader.untied
#print axioms Reader.tied
#print axioms Reader.acts_once_are_ways
#print axioms Reader.orders_free
#print axioms Reader.at_most_copies
#print axioms Reader.copies_give
