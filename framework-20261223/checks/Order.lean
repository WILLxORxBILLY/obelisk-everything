/-
Order.lean -- what is the same about before and after in every order that leaves nothing out. Lean 4.15.0 core only. No `sorry`. Imports Now.
Section 1, 2 and 4 are the auditor's (round 26), and so is the numbering of section 1 (round 20); the question, `before_iff` and section 3 are the Lincoln session's.
1. `any_order_happens`   of finitely many made things EVERY order that respects "went into the making of" happens in some run that leaves nothing out, one act at a time.
2. `before_in_any`       what went into b comes before b in any order that puts things after their makers.   `few_before`: each thing has only finitely many before it.
3. `before_iff`          so of two made things, a is done before b in every such run exactly when a went into the making of b.   `what_gets_made`: what the start and "all of it" fix.
4. `one_rule_fixes_more` one rule fixes more: in rounds a comes before b as soon as a is less deep.
-/
import Now
namespace Order
open OnlyThoseTwo Thing Now
variable {M : Type} (F : Frame M)
/-! ## 1. Every order of finitely many things happens -/
/-- c went into the making of the thing -/
inductive In (c : Thing M) : Thing M → Prop
  | left {v : Thing M} : In c (made c v)
  | right {u : Thing M} : In c (made u c)
  | goL {u v : Thing M} : In c u → In c (made u v)
  | goR {u v : Thing M} : In c v → In c (made u v)
def isMade : Thing M → Prop | start _ _ => False | made _ _ => True
/-- a run that leaves nothing out, one act at a time: t c is the number of the act that makes c. Each thing that can be made has a number, no two have the same, and a thing comes after its makers. (Start items are there from the beginning.) -/
structure Run1 (S : Rec M) (t : Thing M → Nat) : Prop where
  one : ∀ a b, From F S a → From F S b → isMade a → isMade b → t a = t b → a = b
  makers : ∀ u v, From F S (made u v) → (isMade u → t u < t (made u v)) ∧ (isMade v → t v < t (made u v))
/-- two numbers in one -/
def pair (a b : Nat) : Nat := 2 ^ a * (2 * b + 1)
theorem pair_inj : ∀ a b a' b', pair a b = pair a' b' → a = a' ∧ b = b' := by
  intro a; induction a with
  | zero => intro b a' b' h; cases a' with
    | zero => simp [pair] at h; exact ⟨rfl, by omega⟩
    | succ a' => simp only [pair, Nat.pow_succ, Nat.pow_zero, Nat.one_mul] at h; rw [show 2 ^ a' * 2 * (2 * b' + 1) = 2 * (2 ^ a' * (2 * b' + 1)) by ac_rfl] at h; omega
  | succ a ih => intro b a' b' h; cases a' with
    | zero => simp only [pair, Nat.pow_succ, Nat.pow_zero, Nat.one_mul] at h; rw [show 2 ^ a * 2 * (2 * b + 1) = 2 * (2 ^ a * (2 * b + 1)) by ac_rfl] at h; omega
    | succ a' =>
      have : pair a b = pair a' b' := by
        simp only [pair, Nat.pow_succ] at h ⊢
        rw [show 2 ^ a * 2 * (2 * b + 1) = 2 * (2 ^ a * (2 * b + 1)) by ac_rfl, show 2 ^ a' * 2 * (2 * b' + 1) = 2 * (2 ^ a' * (2 * b' + 1)) by ac_rfl] at h; omega
      obtain ⟨x, y⟩ := ih _ _ _ this; exact ⟨by rw [x], y⟩
theorem lt_pow2 : ∀ a : Nat, a < 2 ^ a | 0 => by decide | a+1 => by have := lt_pow2 a; rw [Nat.pow_succ]; omega
theorem pair_big (a b : Nat) : a < pair a b ∧ b < pair a b := by
  have p := lt_pow2 a
  have q : 1 ≤ 2 ^ a := by omega
  constructor
  · calc a < 2 ^ a * 1 := by omega
      _ ≤ _ := Nat.mul_le_mul_left _ (by omega)
  · calc b < 1 * (2 * b + 1) := by omega
      _ ≤ _ := Nat.mul_le_mul_right _ q
theorem from_makers {S : Rec M} (st : ∀ c ∈ S, ∃ m i, c = start m i) {u v : Thing M} (h : From F S (made u v)) : From F S u ∧ From F S v := by
  cases h with
  | there h => obtain ⟨m, i, e⟩ := st _ h; cases e
  | made a b _ => exact ⟨a, b⟩
open Classical in
/-- the place of c in the list -/
noncomputable def pos : List (Thing M) → Thing M → Nat | [], _ => 0 | a :: l, c => if c = a then 0 else pos l c + 1
theorem pos_inj : ∀ (l : List (Thing M)) c d, c ∈ l → d ∈ l → pos l c = pos l d → c = d
  | [], _, _, h, _, _ => by cases h
  | a :: l, c, d, hc, hd, e => by
    unfold pos at e
    by_cases p : c = a <;> by_cases q : d = a <;> simp only [p, q, if_true, if_false] at e ⊢
    · omega
    · omega
    · exact pos_inj l c d ((List.mem_cons.1 hc).resolve_left p) ((List.mem_cons.1 hd).resolve_left q) (by omega)
/-- a number for each thing that can be made of S: no meaning need be numbered -/
noncomputable def cd (S : Rec M) : Thing M → Nat | start m i => 2 * pos S (start m i) | made u v => 2 * pair (cd S u) (cd S v) + 1
theorem cd_makers (S : Rec M) (u v : Thing M) : cd S u < cd S (made u v) ∧ cd S v < cd S (made u v) := by
  have := pair_big (cd S u) (cd S v); simp only [cd]; omega
theorem cd_in (S : Rec M) {c b : Thing M} (h : In c b) : cd S c < cd S b := by
  induction h with
  | left => exact (cd_makers S _ _).1
  | right => exact (cd_makers S _ _).2
  | goL _ ih => exact Nat.lt_trans ih (cd_makers S _ _).1
  | goR _ ih => exact Nat.lt_trans ih (cd_makers S _ _).2
theorem cd_inj {S : Rec M} (st : ∀ c ∈ S, ∃ m i, c = start m i) : ∀ s t, From F S s → From F S t → cd S s = cd S t → s = t
  | start m i, start n j, hs, ht, h => by
    cases hs with | there hs => cases ht with | there ht => exact pos_inj S _ _ hs ht (by simp only [cd] at h; omega)
  | start _ _, made _ _, _, _, h => by simp only [cd] at h; omega
  | made _ _, start _ _, _, _, h => by simp only [cd] at h; omega
  | made u v, made u' v', hs, ht, h => by
    obtain ⟨a, b⟩ := pair_inj _ _ _ _ (show pair (cd S u) (cd S v) = pair (cd S u') (cd S v') by simp only [cd] at h; omega)
    obtain ⟨h1, h2⟩ := from_makers F st hs; obtain ⟨k1, k2⟩ := from_makers F st ht
    rw [cd_inj st u u' h1 k1 a, cd_inj st v v' h2 k2 b]
open Classical in
/-- the first of the list that is c or that c went into; the length of the list if there is none -/
noncomputable def idx : List (Thing M) → Thing M → Nat | [], _ => 0 | a :: l, c => if c = a ∨ In c a then 0 else idx l c + 1
theorem idx_le : ∀ (l : List (Thing M)) c, idx l c ≤ l.length
  | [], _ => Nat.le_refl _
  | a :: l, c => by unfold idx; split; exact Nat.zero_le _; exact Nat.succ_le_succ (idx_le l c)
theorem idx_small (S : Rec M) {D : Nat} : ∀ (l : List (Thing M)) c, (∀ a ∈ l, cd S a < D) → idx l c < l.length → cd S c < D
  | [], _, _, h => absurd h (Nat.not_lt_zero _)
  | a :: l, c, hD, h => by
    unfold idx at h; split at h
    · next p => rcases p with p | p
                · rw [p]; exact hD a (List.mem_cons_self _ _)
                · exact Nat.lt_trans (cd_in S p) (hD a (List.mem_cons_self _ _))
    · exact idx_small S l c (fun a h => hD a (List.mem_cons_of_mem _ h)) (Nat.lt_of_succ_lt_succ h)
/-- what went into c is not later in the list than c -/
theorem idx_down {u c : Thing M} (h : In u c) : ∀ l : List (Thing M), idx l u ≤ idx l c
  | [] => Nat.le_refl _
  | a :: l => by
    have trans : ∀ {x y z : Thing M}, In x y → In y z → In x z := fun h k => by
      induction k with
      | left => exact .goL h
      | right => exact .goR h
      | goL _ ih => exact .goL ih
      | goR _ ih => exact .goR ih
    unfold idx
    by_cases q : c = a ∨ In c a
    · have p : u = a ∨ In u a := .inr (q.elim (fun e => e ▸ h) fun q => trans h q)
      simp only [p, q, if_true]; exact Nat.le_refl _
    · simp only [q, if_false]; split
      · exact Nat.zero_le _
      · exact Nat.succ_le_succ (idx_down h l)
/-- **Every order that respects the making happens.** l is any list of different things in which nothing stands after a thing it went into. Then some run that leaves nothing out, one act at a time, does them in just that order. -/
theorem any_order_happens {S : Rec M} (st : ∀ c ∈ S, ∃ m i, c = start m i) (l : List (Thing M)) (ok : l.Pairwise fun a b => b ≠ a ∧ ¬ In b a) : ∃ t, Run1 F S t ∧ l.Pairwise fun a b => t a < t b := by
  obtain ⟨D, hD⟩ : ∃ D, ∀ a ∈ l, cd S a < D := by
    clear ok; induction l with
    | nil => exact ⟨0, fun _ h => by cases h⟩
    | cons a l ih => obtain ⟨D, h⟩ := ih; exact ⟨D + cd S a + 1, fun c hc => by
        rcases List.mem_cons.1 hc with e | hc
        · rw [e]; omega
        · have := h c hc; omega⟩
  -- a smaller place in the list means a smaller number
  have less : ∀ c d, idx l c < idx l d → idx l c * D + cd S c < idx l d * D + cd S d := fun c d h => by
    have a := idx_small S l c hD (Nat.lt_of_lt_of_le h (idx_le l d))
    have b : (idx l c + 1) * D ≤ idx l d * D := Nat.mul_le_mul_right _ h
    rw [Nat.succ_mul] at b; omega
  refine ⟨fun c => idx l c * D + cd S c, ⟨fun a b ha hb _ _ h => ?_, fun u v _ => ?_⟩, ?_⟩
  · rcases Nat.lt_trichotomy (idx l a) (idx l b) with q | q | q
    · have := less a b q; omega
    · rw [q] at h; exact cd_inj F st a b ha hb (by omega)
    · have := less b a q; omega
  · have one : ∀ c, In c (made u v) → idx l c * D + cd S c < idx l (made u v) * D + cd S (made u v) := fun c h => by
      have a := Nat.mul_le_mul_right D (idx_down h l); have b := cd_in S h; omega
    exact ⟨fun _ => one u .left, fun _ => one v .right⟩
  · have place : ∀ l : List (Thing M), l.Pairwise (fun a b => b ≠ a ∧ ¬ In b a) → l.Pairwise fun a b => idx l a < idx l b := by
      intro l; induction l with
      | nil => intro _; exact .nil
      | cons a l ih =>
        intro ok; obtain ⟨h1, h2⟩ := List.pairwise_cons.1 ok
        have no : ∀ b ∈ l, idx (a :: l) b = idx l b + 1 := fun b hb => by
          have n : ¬ (b = a ∨ In b a) := not_or.2 (h1 b hb)
          show idx (a :: l) b = _; rw [idx]; simp only [n, if_false]
        refine List.pairwise_cons.2 ⟨fun b hb => ?_, ?_⟩
        · rw [no b hb]; unfold idx; rw [if_pos (.inl rfl)]; exact Nat.succ_pos _
        · exact (ih h2).imp_of_mem fun ha hb h => by rw [no _ ha, no _ hb]; exact Nat.succ_lt_succ h
    exact List.Pairwise.imp (fun {a b} h => less a b h) (place l ok)
/-! ## 2. Any order at all, and endlessly many things -/
theorem before_in_any {lt : Thing M → Thing M → Prop} (trans : ∀ a b c, lt a b → lt b c → lt a c) {S : Rec M} (st : ∀ c ∈ S, ∃ m i, c = start m i)
    (makers : ∀ u v, From F S (made u v) → (isMade u → lt u (made u v)) ∧ (isMade v → lt v (made u v))) {a b : Thing M} (ha : isMade a) (hb : From F S b) (h : In a b) : lt a b := by
  have mk : ∀ {c d : Thing M}, In c d → isMade d := fun h => by cases h <;> trivial
  induction h with
  | left => exact (makers _ _ hb).1 ha
  | right => exact (makers _ _ hb).2 ha
  | goL i ih => exact trans _ _ _ (ih (from_makers F st hb).1) ((makers _ _ hb).1 (mk i))
  | goR i ih => exact trans _ _ _ (ih (from_makers F st hb).2) ((makers _ _ hb).2 (mk i))
theorem short : ∀ (n : Nat) (l : List Nat), l.Nodup → (∀ k ∈ l, k < n) → l.length ≤ n
  | 0, [], _, _ => Nat.le_refl _
  | 0, k :: _, _, h => absurd (h k (List.mem_cons_self _ _)) (Nat.not_lt_zero _)
  | n+1, l, nd, h => by
    have a := short n (l.erase n) (nd.sublist (List.erase_sublist _ _)) fun k hk => by
      have := h k (List.mem_of_mem_erase hk)
      have : k ≠ n := fun e => nd.not_mem_erase (e ▸ hk)
      omega
    by_cases m : n ∈ l
    · rw [List.length_erase_of_mem m] at a; omega
    · rw [List.erase_of_not_mem m] at a; omega
/-- **Each thing has only finitely many before it,** in every run. So of endlessly many things all but finitely many come after b. -/
theorem few_before {S : Rec M} {t : Thing M → Nat} (r : Run1 F S t) (b : Thing M) (l : List (Thing M)) (nd : l.Nodup) (made' : ∀ a ∈ l, From F S a ∧ isMade a) (long : t b + 1 < l.length) : ∃ a ∈ l, t b < t a := by
  apply Classical.byContradiction; intro no
  have le : ∀ a ∈ l, t a < t b + 1 := fun a h => Nat.lt_succ_of_le (Nat.le_of_not_lt fun q => no ⟨a, h, q⟩)
  have nd' : (l.map t).Nodup := List.pairwise_map.2 (nd.imp_of_mem fun ha hb ne e => ne (r.one _ _ (made' _ ha).1 (made' _ hb).1 (made' _ ha).2 (made' _ hb).2 e))
  have := short _ _ nd' fun k hk => by obtain ⟨a, ha, e⟩ := List.mem_map.1 hk; rw [← e]; exact le a ha
  rw [List.length_map] at this; omega
/-! ## 3. Before -/
/-- **Before is "went into the making of", and nothing more.** a and b are made things that can be made of S. a is done before b in every run that leaves nothing out, one act at a time, exactly when a went into the making of b. Else a comes after b in some run. -/
theorem before_iff {S : Rec M} (st : ∀ c ∈ S, ∃ m i, c = start m i) {a b : Thing M} (ha : isMade a) (hb : From F S b) : (∀ t, Run1 F S t → t a < t b) ↔ In a b := by
  constructor
  · intro all; apply Classical.byContradiction; intro no
    by_cases e : a = b
    · obtain ⟨t, r, _⟩ := any_order_happens F st [] .nil; have := all t r; rw [e] at this; exact Nat.lt_irrefl _ this
    · obtain ⟨t, r, p⟩ := any_order_happens F st [b, a] (List.pairwise_cons.2 ⟨fun c h => by rw [List.mem_singleton.1 h]; exact ⟨e, no⟩, List.pairwise_singleton _ _⟩)
      have := (List.pairwise_cons.1 p).1 a (List.mem_singleton.2 rfl); have := all t r; omega
  · intro h t r; exact before_in_any F (lt := fun a b => t a < t b) (fun _ _ _ => Nat.lt_trans) st r.makers ha hb h
/-- **What gets made.** `only`: what is new was made of two others that were there. `all`: any two others that are there at some time are compared at some time. Then what is ever there is exactly what can be made of the start. -/
theorem what_gets_made {R : Nat → Rec M} (only : ∀ n c, c ∈ R (n+1) → c ∈ R n ∨ ∃ u v, c = made u v ∧ u ∈ R n ∧ v ∈ R n ∧ F.B (mean F u) (mean F v) = true)
    (all : ∀ u v, (∃ n, u ∈ R n) → (∃ n, v ∈ R n) → F.B (mean F u) (mean F v) = true → ∃ n, made u v ∈ R n) (c : Thing M) : (∃ n, c ∈ R n) ↔ From F (R 0) c := by
  constructor
  · rintro ⟨n, h⟩; induction n generalizing c with
    | zero => exact .there h
    | succ n ih => rcases only n c h with h | ⟨u, v, e, hu, hv, b⟩
                   · exact ih c h
                   · rw [e]; exact .made (ih u hu) (ih v hv) b
  · intro h; induction h with
    | there h => exact ⟨0, h⟩
    | made _ _ b iu iv => exact all _ _ iu iv b
/-! ## 4. One rule fixes more -/
/-- Runs in beats. Things stay; what is new is made of two others that were there; nothing waits more than d beats. Then a is there before b is, in every such run, as soon as (d+1) × depth a < depth b. For d = 0, the rounds: as soon as a is less deep. -/
theorem one_rule_fixes_more {d : Nat} {R : Nat → Rec M} (st : ∀ c ∈ R 0, ∃ m i, c = start m i) (stay : ∀ n c, c ∈ R n → c ∈ R (n+1))
    (only : ∀ n c, c ∈ R (n+1) → c ∈ R n ∨ ∃ u v, c = made u v ∧ u ∈ R n ∧ v ∈ R n ∧ F.B (mean F u) (mean F v) = true)
    (due : ∀ n u v, u ∈ R n → v ∈ R n → F.B (mean F u) (mean F v) = true → made u v ∈ R (n + (d+1))) {a b : Thing M} (ha : From F (R 0) a) (deep : (d+1) * depth a < depth b) :
    a ∈ R ((d+1) * depth a) ∧ b ∉ R ((d+1) * depth a) := by
  have on : ∀ k n c, c ∈ R n → c ∈ R (n+k) := fun k n c h => by induction k with
    | zero => exact h
    | succ k ih => exact stay _ _ ih
  have up : ∀ n m c, n ≤ m → c ∈ R n → c ∈ R m := fun n m c l h => by have := on (m-n) n c h; rwa [Nat.add_sub_cancel' l] at this
  have low : ∀ n c, c ∈ R n → depth c ≤ n := fun n => by induction n with
    | zero => intro c h; obtain ⟨m, i, e⟩ := st c h; rw [e]; exact Nat.le_refl _
    | succ n ih => intro c h; rcases only n c h with h | ⟨u, v, e, hu, hv, _⟩
                   · exact Nat.le_succ_of_le (ih c h)
                   · rw [e]; exact Nat.succ_le_succ (Nat.max_le.2 ⟨ih u hu, ih v hv⟩)
  refine ⟨?_, fun h => by have := low _ _ h; omega⟩
  clear deep; induction ha with
  | there h => exact up 0 _ _ (Nat.zero_le _) h
  | @made u v _ _ o iu iv =>
    have := due _ u v (up _ ((d+1) * max (depth u) (depth v)) u (Nat.mul_le_mul_left _ (Nat.le_max_left _ _)) iu) (up _ ((d+1) * max (depth u) (depth v)) v (Nat.mul_le_mul_left _ (Nat.le_max_right _ _)) iv) o
    show made u v ∈ R ((d+1) * (max (depth u) (depth v) + 1)); rw [Nat.mul_succ]; exact this
#print axioms any_order_happens
#print axioms before_in_any
#print axioms few_before
#print axioms before_iff
#print axioms what_gets_made
#print axioms one_rule_fixes_more
end Order
