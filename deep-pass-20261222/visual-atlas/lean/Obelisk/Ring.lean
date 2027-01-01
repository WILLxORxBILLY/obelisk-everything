/-
  Theorem 12 of RESULTS.md: the odd ring. Agent-written. Lean 4.15.0 with Mathlib v4.15.0.
  The residents stand on a ring with n places, n at least 3. An order of the hits is a list that holds each resident once; [i, j] <+ l says that i hits before j.
-/
import Mathlib

set_option linter.unusedSectionVars false
open Finset
open scoped List

namespace Obelisk

/-! ### Which of two stands first in a list -/
section lists
variable {ι : Type*} [DecidableEq ι]

theorem one_first : ∀ {l : List ι} {i j : ι}, i ∈ l → j ∈ l → i ≠ j → [i, j] <+ l ∨ [j, i] <+ l
  | [], _, _, h, _, _ => absurd h (List.not_mem_nil _)
  | x :: l, i, j, hi, hj, hij => by
    rcases List.mem_cons.1 hi with h1 | h1
    · rcases List.mem_cons.1 hj with h2 | h2
      · exact absurd (h1.trans h2.symm) hij
      · rw [h1]; exact Or.inl (List.Sublist.cons₂ _ (List.singleton_sublist.2 h2))
    · rcases List.mem_cons.1 hj with h2 | h2
      · rw [h2]; exact Or.inr (List.Sublist.cons₂ _ (List.singleton_sublist.2 h1))
      · rcases one_first h1 h2 hij with h | h
        · exact Or.inl (h.cons _)
        · exact Or.inr (h.cons _)

theorem not_both : ∀ {l : List ι} {i j : ι}, l.Nodup → [i, j] <+ l → ¬ [j, i] <+ l
  | [], _, _, _, h, _ => by cases h
  | x :: l, i, j, hl, h, h' => by
    obtain ⟨hx, hl'⟩ := List.nodup_cons.1 hl
    have mem : ∀ {a b : ι}, [a, b] <+ l → a ∈ l ∧ b ∈ l := fun s => ⟨s.subset (by simp), s.subset (by simp)⟩
    cases h with
    | cons _ h => cases h' with
      | cons _ h' => exact not_both hl' h h'
      | cons₂ _ h' => exact hx (mem h).2
    | cons₂ _ h => cases h' with
      | cons _ h' => exact hx (mem h').2
      | cons₂ _ h' => exact hx (List.singleton_sublist.1 h)

/-- an order holds each resident once -/
def Order (l : List ι) : Prop := l.Nodup ∧ ∀ i, i ∈ l

theorem flip {l : List ι} (hl : Order l) {i j : ι} (hij : i ≠ j) : [j, i] <+ l ↔ ¬ [i, j] <+ l :=
  ⟨fun h h' => not_both hl.1 h h', fun h => (one_first (hl.2 i) (hl.2 j) hij).resolve_left h⟩

theorem Order.reverse {l : List ι} (hl : Order l) : Order l.reverse := ⟨List.nodup_reverse.2 hl.1, fun i => List.mem_reverse.2 (hl.2 i)⟩

theorem reverse_first {l : List ι} {i j : ι} : [i, j] <+ l.reverse ↔ [j, i] <+ l := by
  rw [show [i, j] = [j, i].reverse from rfl, List.reverse_sublist]
end lists

/-! ### The product of the hits -/
section sign
variable {ι : Type*} [DecidableEq ι] {A : Type*} [Ring A] {o : ι → ι → Bool} {r : ι → A}

/-- two orders in which every pair that is other stands alike give the same product -/
theorem same_product (h : ∀ i j, o i j = false → r i * r j = r j * r i) :
    ∀ l l' : List ι, l.Nodup → l.Perm l' → (∀ i j, o i j = true → [i, j] <+ l → [i, j] <+ l') → (l.map r).prod = (l'.map r).prod
  | [], l', _, hp, _ => by rw [List.nil_perm.1 hp]
  | x :: l, l', hl, hp, ho => by
    obtain ⟨hx, hl1⟩ := List.nodup_cons.1 hl
    have hl2 : l'.Nodup := hp.nodup_iff.1 hl
    obtain ⟨a, b, rfl⟩ := List.append_of_mem (hp.subset (List.mem_cons_self x l))
    have hxa : x ∉ a := fun e => (List.nodup_append.1 hl2).2.2 e (List.mem_cons_self x b)
    have hp' : l.Perm (a ++ b) := (hp.trans List.perm_middle).cons_inv
    have com : ∀ y ∈ a, r x * r y = r y * r x := by
      intro y hy
      apply h
      by_contra hne
      have hoy : o x y = true := by simpa using hne
      have hyx : y ≠ x := fun e => hxa (e ▸ hy)
      have hyl : y ∈ l := hp'.symm.subset (List.mem_append_left b hy)
      have s := ho x y hoy (List.Sublist.cons₂ _ (List.singleton_sublist.2 hyl))
      have s' : [y, x] <+ a ++ x :: b := by
        have := List.Sublist.append (List.singleton_sublist.2 hy) (List.singleton_sublist.2 (List.mem_cons_self x b))
        simpa using this
      exact not_both hl2 s s'
    have move : ∀ m : List ι, (∀ y ∈ m, r x * r y = r y * r x) → r x * (m.map r).prod = (m.map r).prod * r x := by
      intro m hm
      induction m with
      | nil => simp
      | cons y m ih =>
        rw [List.map_cons, List.prod_cons, ← mul_assoc, hm y (List.mem_cons_self y m), mul_assoc, ih (fun z hz => hm z (List.mem_cons_of_mem y hz)), mul_assoc]
    have ih := same_product h l (a ++ b) hl1 hp' (by
      intro i j hij s
      have s1 := ho i j hij (s.cons x)
      have hi : i ≠ x := fun e => hx (e ▸ s.subset (by simp))
      have hj : j ≠ x := fun e => hx (e ▸ s.subset (by simp))
      have s2 := s1.erase x
      rw [List.erase_append_right _ hxa, List.erase_cons_head, List.erase_cons_tail (by simpa using hi), List.erase_cons_tail (by simpa using hj), List.erase_nil] at s2
      exact s2)
    rw [List.map_cons, List.prod_cons, ih, List.map_append, List.prod_append, ← mul_assoc, move a com, List.map_append, List.prod_append, List.map_cons, List.prod_cons, mul_assoc]

/-- how many pairs of a list are other -/
def others (o : ι → ι → Bool) : List ι → ℕ
  | [] => 0
  | x :: l => l.countP (o x) + others o l

theorem reverse_product (h : ∀ i j, i ≠ j → r i * r j = (if o i j then -1 else 1) * (r j * r i)) :
    ∀ l : List ι, l.Nodup → (l.map r).prod = (-1) ^ others o l * (l.reverse.map r).prod
  | [], _ => by simp [others]
  | x :: l, hl => by
    obtain ⟨hx, hl'⟩ := List.nodup_cons.1 hl
    have past : ∀ m : List ι, x ∉ m → r x * (m.map r).prod = (-1) ^ m.countP (o x) * ((m.map r).prod * r x) := by
      intro m hm
      induction m with
      | nil => simp
      | cons y m ih =>
        have hxy : x ≠ y := fun e => hm (by simp [e])
        have hm' : x ∉ m := fun e => hm (by simp [e])
        have c : ∀ (k : ℕ) (a : A), a * (-1) ^ k = (-1) ^ k * a := fun k a => ((Commute.neg_one_left a).pow_left k).eq.symm
        rw [List.map_cons, List.prod_cons, ← mul_assoc, h x y hxy]
        cases hoy : o x y
        · simp only [Bool.false_eq_true, if_false, one_mul]
          have e1 : (y :: m).countP (o x) = m.countP (o x) := by simp [List.countP_cons, hoy]
          rw [mul_assoc, ih hm', ← mul_assoc, c, e1]
          simp only [mul_assoc]
        · simp only [if_true]
          have e1 : (y :: m).countP (o x) = m.countP (o x) + 1 := by simp [List.countP_cons, hoy]
          rw [mul_assoc, mul_assoc, ih hm', ← mul_assoc (r y), c, e1, pow_succ']
          simp only [mul_assoc]
    have e : ((x :: l).reverse.map r).prod = (l.reverse.map r).prod * r x := by simp
    rw [e, List.map_cons, List.prod_cons, past l hx, reverse_product h l hl', others, pow_add]
    simp only [mul_assoc]

theorem twice_others (hs : ∀ i j, o i j = o j i) (hi : ∀ i, o i i = false) : ∀ l : List ι, 2 * others o l = (l.map (fun x => l.countP (o x))).sum
  | [] => by simp [others]
  | x :: l => by
    have e : ∀ m : List ι, (m.map (fun y => (x :: l).countP (o y))).sum = m.countP (o x) + (m.map (fun y => l.countP (o y))).sum := by
      intro m
      induction m with
      | nil => simp
      | cons y m ih =>
        rw [List.map_cons, List.sum_cons, ih, List.countP_cons, List.map_cons, List.sum_cons, List.countP_cons, hs y x]
        ring
    have e1 : (x :: l).countP (o x) = l.countP (o x) := by simp [List.countP_cons, hi]
    rw [List.map_cons, List.sum_cons, e, e1, others, mul_add, twice_others hs hi l]
    ring
end sign

/-! ### The ring -/
section ring
variable {n : ℕ} [NeZero n]

/-- neighbours on the ring are other -/
def nextTo (i j : ZMod n) : Bool := decide (j = i + 1 ∨ i = j + 1)

/-- each resident may hit only while it is other to the thing: at the start that is χ, and each hit of a neighbour changes it -/
def LawfulHits (χ : ZMod n → ZMod 2) (l : List (ZMod n)) : Prop :=
  ∀ i, χ i + (if [i - 1, i] <+ l then 1 else 0) + (if [i + 1, i] <+ l then 1 else 0) = 1

/-- one when i hits before its neighbour i + 1 -/
def up (l : List (ZMod n)) (i : ZMod n) : ZMod 2 := if [i, i + 1] <+ l then 1 else 0

theorem one_ne (hn : 3 ≤ n) : (1 : ZMod n) ≠ 0 := by
  haveI : Fact (1 < n) := ⟨by omega⟩
  exact one_ne_zero

theorem two_ne (hn : 3 ≤ n) : (2 : ZMod n) ≠ 0 := by
  intro h
  have : ((2 : ℕ) : ZMod n) = 0 := by exact_mod_cast h
  rw [ZMod.natCast_zmod_eq_zero_iff_dvd] at this
  exact absurd (Nat.le_of_dvd (by norm_num) this) (by omega)

theorem lawful_iff (hn : 3 ≤ n) {χ : ZMod n → ZMod 2} {l : List (ZMod n)} (hl : Order l) : LawfulHits χ l ↔ ∀ i, χ i = up l (i - 1) + up l i := by
  have key : ∀ i, (χ i + (if [i - 1, i] <+ l then 1 else 0) + (if [i + 1, i] <+ l then 1 else 0) = 1) ↔ χ i = up l (i - 1) + up l i := by
    intro i
    have hne : i ≠ i + 1 := fun e => one_ne hn (by simpa using e.symm)
    have e1 : (if [i - 1, i] <+ l then (1 : ZMod 2) else 0) = up l (i - 1) := by simp [up]
    have e2 : (if [i + 1, i] <+ l then (1 : ZMod 2) else 0) = 1 + up l i := by
      unfold up
      by_cases h : [i, i + 1] <+ l
      · rw [if_neg (fun h' => (flip hl hne).1 h' h), if_pos h]; decide
      · rw [if_pos ((flip hl hne).2 h), if_neg h]; decide
    rw [e1, e2]
    generalize χ i = a; generalize up l (i - 1) = b; generalize up l i = c
    revert a b c; decide
  exact forall_congr' key

/-- what does not change from place to place is the same all round -/
theorem all_round {α : Type*} {f : ZMod n → α} (h : ∀ i, f i = f (i - 1)) (i : ZMod n) : f i = f 0 := by
  have : ∀ k : ℕ, f (k : ZMod n) = f 0 := by
    intro k
    induction k with
    | zero => simp
    | succ k ih => rw [← ih, h ((k + 1 : ℕ) : ZMod n)]; congr 1; push_cast; ring
  rw [← ZMod.natCast_zmod_val i]; exact this _

theorem sum_around {α : Type*} [AddCommMonoid α] (f : ZMod n → α) : ∑ k ∈ range n, f (k : ZMod n) = ∑ i, f i := by
  refine Finset.sum_nbij' (fun k => (k : ZMod n)) (fun i => i.val) ?_ ?_ ?_ ?_ ?_
  · intro k _; exact mem_univ _
  · intro i _; exact mem_range.2 (ZMod.val_lt i)
  · intro k hk; exact ZMod.val_cast_of_lt (mem_range.1 hk)
  · intro i _; exact ZMod.natCast_zmod_val i
  · intro k _; rfl

/-- a change at each place that adds up to zero comes from a function on the ring -/
theorem potential {α : Type*} [AddCommGroup α] (f : ZMod n → α) (h : ∑ i, f i = 0) : ∃ g : ZMod n → α, ∀ i, g (i + 1) = g i + f i := by
  let F : ℕ → α := fun k => ∑ j ∈ range k, f (j : ZMod n)
  have per : Function.Periodic F n := by
    intro k
    show ∑ j ∈ range (k + n), f (j : ZMod n) = _
    rw [add_comm k n, sum_range_add, sum_around, h, zero_add]
    exact sum_congr rfl (fun j _ => by push_cast; simp)
  refine ⟨fun i => F i.val, fun i => ?_⟩
  have e : ∀ k : ℕ, F ((k : ZMod n)).val = F k := fun k => by rw [ZMod.val_natCast]; exact per.map_mod_nat k
  have : i + 1 = ((i.val + 1 : ℕ) : ZMod n) := by push_cast; rw [ZMod.natCast_zmod_val]
  show F (i + 1).val = F i.val + f i
  rw [this, e]
  show ∑ j ∈ range (i.val + 1), f (j : ZMod n) = _
  rw [sum_range_succ, ZMod.natCast_zmod_val]

/-- **Theorem 12 (a), only if.** -/
theorem start_must_fit (hn : 3 ≤ n) {χ : ZMod n → ZMod 2} {l : List (ZMod n)} (hl : Order l) (h : LawfulHits χ l) : χ ≠ 0 ∧ ∑ i, χ i = 0 := by
  rw [lawful_iff hn hl] at h
  constructor
  · intro h0
    have two : ∀ a b : ZMod 2, 0 = a + b → b = a := by decide
    have const := all_round (f := up l) (fun i => two _ _ (by rw [← h i, h0]; rfl))
    -- then every resident hits before the next one, or every one after it: impossible in a list
    have hnil : l ≠ [] := fun e => by have := hl.2 0; rw [e] at this; exact List.not_mem_nil _ this
    have hne : ∀ i : ZMod n, i ≠ i + 1 := fun i e => one_ne hn (by simpa using e.symm)
    obtain ⟨x, m, rfl⟩ := List.exists_cons_of_ne_nil hnil
    have hx := (List.nodup_cons.1 hl.1).1
    have first : ∀ i, i ≠ x → ¬ [i, x] <+ x :: m := by
      intro i hi s
      cases s with
      | cons _ s => exact hx (s.subset (by simp))
      | cons₂ _ s => exact hi rfl
    have a1 : up (x :: m) (x - 1) = 0 := by
      unfold up
      rw [if_neg]
      rw [sub_add_cancel]
      exact first _ (fun e => one_ne hn (by simpa using e))
    have a2 : up (x :: m) x = 1 := by
      unfold up
      rw [if_pos]
      refine List.Sublist.cons₂ _ (List.singleton_sublist.2 ?_)
      exact (List.mem_cons.1 (hl.2 (x + 1))).resolve_left (fun e => hne x e.symm)
    rw [const (x - 1)] at a1
    rw [const x, a1] at a2
    exact absurd a2 (by decide)
  · have s : ∑ i, up l (i - 1) = ∑ i, up l i := Equiv.sum_comp (Equiv.subRight (1 : ZMod n)) (up l)
    rw [Finset.sum_congr rfl (fun i _ => h i), sum_add_distrib, s]
    have : ∀ a : ZMod 2, a + a = 0 := by decide
    exact this _

/-- **Theorem 12 (a), if.** -/
theorem order_exists (hn : 3 ≤ n) {χ : ZMod n → ZMod 2} (h0 : χ ≠ 0) (hs : ∑ i, χ i = 0) : ∃ l : List (ZMod n), Order l ∧ LawfulHits χ l := by
  classical
  have two : ∀ a : ZMod 2, a = 0 ∨ a = 1 := by decide
  -- who hits first of each two neighbours
  obtain ⟨g, hg⟩ := potential (fun i => χ (i + 1)) (by rw [← hs]; exact Equiv.sum_comp (Equiv.addRight (1 : ZMod n)) χ)
  have hg' : ∀ i, χ i = g (i - 1) + g i := by
    intro i
    have := hg (i - 1)
    simp only [sub_add_cancel] at this
    rw [this]
    have : ∀ a b : ZMod 2, b = a + (a + b) := by decide
    exact this _ _
  let U := univ.filter (fun i => g i = 1)
  let D := univ.filter (fun i => ¬ g i = 1)
  have hU : U.Nonempty := by
    by_contra h
    have z : ∀ i, g i = 0 := fun i => (two (g i)).resolve_right (fun e => h ⟨i, mem_filter.2 ⟨mem_univ _, e⟩⟩)
    exact h0 (funext (fun i => by rw [hg' i, z, z]; rfl))
  have hD : D.Nonempty := by
    by_contra h
    have z : ∀ i, g i = 1 := fun i => by by_contra e; exact h ⟨i, mem_filter.2 ⟨mem_univ _, e⟩⟩
    exact h0 (funext (fun i => by rw [hg' i, z, z]; show (1 : ZMod 2) + 1 = 0; decide))
  -- heights: go up by the number of falls, and down by the number of rises
  let c : ZMod n → ℤ := fun i => if g i = 1 then (D.card : ℤ) else -(U.card : ℤ)
  have hc : ∑ i, c i = 0 := by
    show ∑ i, (if g i = 1 then (D.card : ℤ) else -(U.card : ℤ)) = 0
    rw [sum_ite, sum_const, sum_const, nsmul_eq_mul, nsmul_eq_mul]
    show (U.card : ℤ) * D.card + D.card * -(U.card : ℤ) = 0
    ring
  obtain ⟨P, hP⟩ := potential c hc
  let p : ZMod n → ℤ := fun i => i.val + n * P i
  have hv : ∀ i : ZMod n, (i.val : ℤ) < n ∧ 0 ≤ (i.val : ℤ) := fun i => ⟨by exact_mod_cast ZMod.val_lt i, by positivity⟩
  have inj : Function.Injective p := by
    intro i j e
    have e' : (i.val : ℤ) + n * P i = j.val + n * P j := e
    have m := congrArg (fun t : ℤ => t % n) e'
    simp only [Int.add_mul_emod_self_left, Int.emod_eq_of_lt (hv i).2 (hv i).1, Int.emod_eq_of_lt (hv j).2 (hv j).1] at m
    exact ZMod.val_injective n (by exact_mod_cast m)
  have up_or_down : ∀ i, (g i = 1 → p i < p (i + 1)) ∧ (¬ g i = 1 → p (i + 1) < p i) := by
    intro i
    have a := hv i; have b := hv (i + 1)
    have cU : (1 : ℤ) ≤ U.card := by exact_mod_cast card_pos.2 hU
    have cD : (1 : ℤ) ≤ D.card := by exact_mod_cast card_pos.2 hD
    have n0 : (0 : ℤ) < n := by exact_mod_cast (show 0 < n by omega)
    constructor
    · intro h
      have : P (i + 1) = P i + D.card := by rw [hP i]; show P i + (if g i = 1 then _ else _) = _; rw [if_pos h]
      show (i.val : ℤ) + n * P i < (i + 1).val + n * P (i + 1)
      rw [this, mul_add]
      nlinarith
    · intro h
      have : P (i + 1) = P i - U.card := by rw [hP i]; show P i + (if g i = 1 then _ else _) = _; rw [if_neg h]; ring
      show ((i + 1).val : ℤ) + n * P (i + 1) < i.val + n * P i
      rw [this, mul_sub]
      nlinarith
  -- the residents, sorted by height
  let R : ZMod n → ZMod n → Prop := fun i j => p i ≤ p j
  haveI : DecidableRel R := fun i j => inferInstanceAs (Decidable (p i ≤ p j))
  haveI : IsTotal (ZMod n) R := ⟨fun i j => le_total (p i) (p j)⟩
  haveI : IsTrans (ZMod n) R := ⟨fun i j k h1 h2 => le_trans (show p i ≤ p j from h1) h2⟩
  haveI : IsAntisymm (ZMod n) R := ⟨fun i j h1 h2 => inj (le_antisymm (show p i ≤ p j from h1) h2)⟩
  have hl : Order (univ.sort R) := ⟨Finset.sort_nodup R univ, fun i => (Finset.mem_sort R).2 (mem_univ i)⟩
  have first : ∀ i j, p i < p j → [i, j] <+ univ.sort R := by
    intro i j h
    refine (one_first (hl.2 i) (hl.2 j) (fun e => by rw [e] at h; exact lt_irrefl _ h)).resolve_right (fun s => ?_)
    have := (Finset.sort_sorted R univ).sublist s
    have : R j i := by simpa using this
    exact absurd h (not_lt.2 this)
  refine ⟨univ.sort R, hl, (lawful_iff hn hl).2 (fun i => ?_)⟩
  have hne : ∀ i : ZMod n, i ≠ i + 1 := fun i e => one_ne hn (by simpa using e.symm)
  have hu : ∀ i, up (univ.sort R) i = g i := by
    intro i
    unfold up
    rcases two (g i) with h | h
    · have h' : ¬ g i = 1 := by rw [h]; decide
      rw [if_neg (fun s => (flip hl (hne i)).1 (first _ _ ((up_or_down i).2 h')) s), h]
    · rw [if_pos (first _ _ ((up_or_down i).1 h)), h]
  rw [hu, hu, hg' i]

/-- **Theorem 12 (b).** Two lawful orders put every two neighbours alike, or every two neighbours the other way round. -/
theorem at_most_two (hn : 3 ≤ n) {χ : ZMod n → ZMod 2} {l l' : List (ZMod n)} (hl : Order l) (hl' : Order l') (h : LawfulHits χ l) (h' : LawfulHits χ l') :
    (∀ i, [i, i + 1] <+ l ↔ [i, i + 1] <+ l') ∨ (∀ i, [i, i + 1] <+ l ↔ ¬ [i, i + 1] <+ l') := by
  rw [lawful_iff hn hl] at h
  rw [lawful_iff hn hl'] at h'
  have four : ∀ a b c d : ZMod 2, a + b = c + d → b + d = a + c := by decide
  have const : ∀ i, up l i + up l' i = up l 0 + up l' 0 := fun i => all_round (f := fun i => up l i + up l' i) (fun i => four _ _ _ _ (by rw [← h i, ← h' i])) i
  have iff1 : ∀ (m : List (ZMod n)) (i : ZMod n), up m i = 1 ↔ [i, i + 1] <+ m := by
    intro m i; unfold up; split_ifs with c
    · simp [c]
    · simp [c]
  have cases2 : ∀ a b : ZMod 2, (a + b = 0 → (a = 1 ↔ b = 1)) ∧ (a + b = 1 → (a = 1 ↔ ¬ b = 1)) := by decide
  rcases (by decide : ∀ a : ZMod 2, a = 0 ∨ a = 1) (up l 0 + up l' 0) with e | e
  · left; intro i; rw [← iff1, ← iff1]; exact (cases2 _ _).1 ((const i).trans e)
  · right; intro i; rw [← iff1, ← iff1]; exact (cases2 _ _).2 ((const i).trans e)

/-- **Theorem 12 (b), and there are two.** The reverse of a lawful order is lawful, and it puts every two neighbours the other way round. -/
theorem reverse_lawful (hn : 3 ≤ n) {χ : ZMod n → ZMod 2} {l : List (ZMod n)} (hl : Order l) (h : LawfulHits χ l) :
    LawfulHits χ l.reverse ∧ ∀ i, [i, i + 1] <+ l ↔ ¬ [i, i + 1] <+ l.reverse := by
  have hne : ∀ i : ZMod n, i ≠ i + 1 := fun i e => one_ne hn (by simpa using e.symm)
  have o : ∀ i, [i, i + 1] <+ l ↔ ¬ [i, i + 1] <+ l.reverse := fun i => by rw [reverse_first, flip hl (hne i), not_not]
  refine ⟨(lawful_iff hn hl.reverse).2 (fun i => ?_), o⟩
  have hu : ∀ i, up l.reverse i = 1 + up l i := by
    intro i; unfold up
    by_cases c : [i, i + 1] <+ l
    · rw [if_pos c, if_neg ((o i).1 c)]; decide
    · rw [if_neg c, if_pos (by by_contra c'; exact c ((o i).2 c'))]; decide
  rw [hu, hu, (lawful_iff hn hl).1 h i]
  generalize up l (i - 1) = a; generalize up l i = b
  revert a b; decide

/-- each resident has two neighbours, so the ring has n pairs of neighbours -/
theorem ring_pairs (hn : 3 ≤ n) {l : List (ZMod n)} (hl : Order l) : others nextTo l = n := by
  classical
  have hs : ∀ i j : ZMod n, nextTo i j = nextTo j i := fun i j => by simp only [nextTo, or_comm]
  have hi : ∀ i : ZMod n, nextTo i i = false := fun i => by simp [nextTo, one_ne hn]
  have two : ∀ x : ZMod n, l.countP (nextTo x) = 2 := by
    intro x
    have e : l.toFinset = univ := by ext i; simp [hl.2 i]
    rw [List.countP_eq_length_filter, ← List.toFinset_card_of_nodup (hl.1.filter _), List.toFinset_filter, e]
    have : univ.filter (fun j => nextTo x j = true) = {x + 1, x - 1} := by
      ext j
      simp only [nextTo, mem_filter, mem_univ, true_and, decide_eq_true_eq, mem_insert, mem_singleton]
      constructor
      · rintro (h | h)
        · exact Or.inl h
        · right; rw [h]; ring
      · rintro (h | h)
        · exact Or.inl h
        · right; rw [h]; ring
    rw [this, card_pair]
    intro h
    apply two_ne hn
    have := congrArg (· - (x - 1)) h
    simp only [sub_self] at this
    rw [← this]; ring
  have t := twice_others hs hi l
  have len : l.length = n := by
    have e : l.toFinset = univ := by ext i; simp [hl.2 i]
    rw [← List.toFinset_card_of_nodup hl.1, e, card_univ, ZMod.card]
  rw [List.map_congr_left (fun x _ => two x), List.map_const', List.sum_replicate, len, smul_eq_mul] at t
  omega

/-- **Theorem 12 (c).** Neighbours anticommute and all other residents commute. Two lawful orders that put the neighbours the other way round give products
    that differ by the sign (-1)^n: minus one exactly when the ring is odd. -/
theorem ring_sign (hn : 3 ≤ n) {A : Type*} [Ring A] {r : ZMod n → A} (h : ∀ i j, i ≠ j → r i * r j = (if nextTo i j then -1 else 1) * (r j * r i))
    {l l' : List (ZMod n)} (hl : Order l) (hl' : Order l') (o : ∀ i, [i, i + 1] <+ l ↔ ¬ [i, i + 1] <+ l') : (l.map r).prod = (-1) ^ n * (l'.map r).prod := by
  have hne : ∀ i : ZMod n, i ≠ i + 1 := fun i e => one_ne hn (by simpa using e.symm)
  rw [reverse_product h l hl.1, ring_pairs hn hl]
  congr 1
  apply same_product (o := nextTo)
  · intro i j hij
    by_cases e : i = j
    · rw [e]
    · rw [h i j e, hij]; simp
  · exact hl.reverse.1
  · exact (List.perm_ext_iff_of_nodup hl.reverse.1 hl'.1).2 (fun i => ⟨fun _ => hl'.2 i, fun _ => hl.reverse.2 i⟩)
  · intro i j hij s
    rw [reverse_first] at s
    have hij' : j = i + 1 ∨ i = j + 1 := by simpa [nextTo] using hij
    rcases hij' with rfl | rfl
    · by_contra c
      exact (flip hl (hne i)).1 s ((o i).2 c)
    · exact (flip hl' (hne j)).2 ((o j).1 s)
end ring

end Obelisk

#print axioms Obelisk.same_product
#print axioms Obelisk.start_must_fit
#print axioms Obelisk.order_exists
#print axioms Obelisk.at_most_two
#print axioms Obelisk.reverse_lawful
#print axioms Obelisk.ring_sign
