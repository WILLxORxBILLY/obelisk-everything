/-
Audit26.lean -- audit of TIME.md and Time.lean (round 26). Lean 4.15.0, core only. No `sorry`. Imports Time.
1. `before_in_any`        what went into b comes before b in ANY order that puts things after their makers, also orders with no first, or longer than the numbers. So the class of runs does not matter for that half.
2. `any_order_happens`    of finitely many made things EVERY order that respects "went into the making of" happens in some run that leaves nothing out, one act at a time. No numbering premise.
                          So no question about finitely many things has a fixed answer but those that "went into" gives.
3. `few_before`           for endlessly many things one thing more is fixed: each has only finitely many before it. Of any t b + 2 different things one comes after b.
4. `one_rule_fixes_more`  but if one rule makes all runs and lets nothing wait more than d beats, then a is before b in every run as soon as (d+1) × depth a < depth b, also if a did not go into b.
5. `start_has_two`        if ever two things are there that are other, two start items are other. So F2's positivity speaks of the start, whether U is the start or all that is ever there.
6. `two_acts_not_enough`  a - b - c - d in a row: a and d hang together, and no thing made with two acts holds both. "At most two acts on" is wrong.
-/
import Time
namespace Audit26
open OnlyThoseTwo Thing Now Time
variable {M : Type} (F : Frame M)
/-! ## 1. Any order -/
theorem before_in_any {lt : Thing M → Thing M → Prop} (trans : ∀ a b c, lt a b → lt b c → lt a c) {S : Rec M} (st : ∀ c ∈ S, ∃ m i, c = start m i)
    (makers : ∀ u v, From F S (made u v) → (isMade u → lt u (made u v)) ∧ (isMade v → lt v (made u v))) {a b : Thing M} (ha : isMade a) (hb : From F S b) (h : In a b) : lt a b := by
  have mk : ∀ {c d : Thing M}, In c d → isMade d := fun h => by cases h <;> trivial
  induction h with
  | left => exact (makers _ _ hb).1 ha
  | right => exact (makers _ _ hb).2 ha
  | goL i ih => exact trans _ _ _ (ih (from_makers F st hb).1) ((makers _ _ hb).1 (mk i))
  | goR i ih => exact trans _ _ _ (ih (from_makers F st hb).2) ((makers _ _ hb).2 (mk i))
/-! ## 2. Every order of finitely many things happens -/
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
/-! ## 3. Endlessly many things -/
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
/-! ## 5. Two others are in the start -/
theorem start_has_two {R : Nat → Rec M} (only : ∀ n c, c ∈ R (n+1) → c ∈ R n ∨ ∃ u v, c = made u v ∧ u ∈ R n ∧ v ∈ R n ∧ F.B (mean F u) (mean F v) = true) {n m : Nat} {u v : Thing M} (hu : u ∈ R n) (hv : v ∈ R m)
    (b : F.B (mean F u) (mean F v) = true) : ∃ x ∈ R 0, ∃ y ∈ R 0, F.B (mean F x) (mean F y) = true := by
  apply Classical.byContradiction; intro no
  have still : ∀ n c, c ∈ R n → c ∈ R 0 := fun n => by induction n with
    | zero => exact fun _ h => h
    | succ n ih => intro c h; rcases only n c h with h | ⟨u, v, _, hu, hv, b⟩
                   · exact ih c h
                   · exact absurd ⟨u, ih u hu, v, ih v hv, b⟩ no
  exact no ⟨u, still n u hu, v, still m v hv, b⟩
/-! ## 6. Two acts are not enough -/
/-- four items in a row: 1 - 2 - 4 - 8, each other to its neighbours -/
def row : Frame (Fin 16) where
  add m n := ⟨m.val ^^^ n.val, Nat.xor_lt_two_pow (n := 4) m.isLt n.isLt⟩
  B m n := (((m.val.testBit 0 && n.val.testBit 1) != (m.val.testBit 1 && n.val.testBit 0)) != ((m.val.testBit 1 && n.val.testBit 2) != (m.val.testBit 2 && n.val.testBit 1))) != ((m.val.testBit 2 && n.val.testBit 3) != (m.val.testBit 3 && n.val.testBit 2))
  comm := by decide +kernel
  assoc := by decide +kernel
  back := by decide +kernel
  B_add := by decide +kernel
  self := by decide +kernel
  symm := by decide +kernel
def item (i : Fin 4) : Thing (Fin 16) := start ⟨2 ^ i.val, by revert i; decide⟩ 0
def rowS : Rec (Fin 16) := [item 0, item 1, item 2, item 3]
def acts : Thing M → Nat | start _ _ => 0 | made u v => acts u + acts v + 1
theorem hang_ends : Hang row rowS (item 0) (item 3) :=
  have m : ∀ i, From row rowS (item i) := fun i => .there (by unfold rowS; match i with | 0 => simp | 1 => simp | 2 => simp | 3 => simp)
  .on (v := item 2) (.on (v := item 1) (.next (m 1) (by decide +kernel)) (m 2) (by decide +kernel)) (m 3) (by decide +kernel)
/-- **The two ends of a row of four hang together, and every thing that holds both took three acts or more.** -/
theorem two_acts_not_enough : ∀ w, From row rowS w → In (item 0) w → In (item 3) w → 3 ≤ acts w := by
  have at0 : ∀ u, From row rowS u → acts u = 0 → ∃ i, u = item i := fun u h z => by
    cases h with
    | there h => simp only [rowS, List.mem_cons, List.mem_nil_iff, or_false] at h; rcases h with h | h | h | h <;> exact ⟨_, h⟩
    | made => simp [acts] at z
  have inItem : ∀ i j, ¬ In (item i) (item j) := fun i j h => by cases h
  have eqi : ∀ i j, item i = item j → i = j := fun i j h => by
    have k : ∀ i j, mean row (item i) = mean row (item j) → i = j := by decide +kernel
    exact k i j (congrArg (mean row) h)
  have two : ∀ {c u v : Thing (Fin 16)}, In c (made u v) → c = u ∨ In c u ∨ c = v ∨ In c v := fun h => by cases h with
    | left => exact .inl rfl
    | right => exact .inr (.inr (.inl rfl))
    | goL h => exact .inr (.inl h)
    | goR h => exact .inr (.inr (.inr h))
  have at1 : ∀ u, From row rowS u → acts u = 1 → ∃ i j, u = made (item i) (item j) ∧ row.B (mean row (item i)) (mean row (item j)) = true := fun u h z => by
    cases h with
    | there h => simp only [rowS, List.mem_cons, List.mem_nil_iff, or_false] at h; rcases h with h | h | h | h <;> (rw [h] at z; cases z)
    | made hu hv b => simp only [acts] at z; obtain ⟨i, e⟩ := at0 _ hu (by omega); obtain ⟨j, e'⟩ := at0 _ hv (by omega); subst e; subst e'; exact ⟨i, j, rfl, b⟩
  intro w h h0 h3
  apply Classical.byContradiction; intro lt
  cases h with
  | there h => cases h0 <;> (simp only [rowS, List.mem_cons, List.mem_nil_iff, or_false] at h; rcases h with h | h | h | h <;> cases h)
  | @made u v hu hv b =>
    simp only [acts] at lt
    have cs : (acts u = 0 ∧ acts v = 0) ∨ (acts u = 1 ∧ acts v = 0) ∨ (acts u = 0 ∧ acts v = 1) := by omega
    rcases cs with ⟨x, y⟩ | ⟨x, y⟩ | ⟨x, y⟩
    · obtain ⟨i, e⟩ := at0 _ hu x; obtain ⟨j, e'⟩ := at0 _ hv y; subst e; subst e'
      have p0 : (0 : Fin 4) = i ∨ (0 : Fin 4) = j := by rcases two h0 with h | h | h | h; exact .inl (eqi _ _ h); exact absurd h (inItem _ _); exact .inr (eqi _ _ h); exact absurd h (inItem _ _)
      have p3 : (3 : Fin 4) = i ∨ (3 : Fin 4) = j := by rcases two h3 with h | h | h | h; exact .inl (eqi _ _ h); exact absurd h (inItem _ _); exact .inr (eqi _ _ h); exact absurd h (inItem _ _)
      clear h0 h3 hu hv x y lt
      revert i j; decide +kernel
    · obtain ⟨i, j, e, b1⟩ := at1 _ hu x; obtain ⟨k, e'⟩ := at0 _ hv y; subst e; subst e'
      have q : ∀ c, In (item c) (made (made (item i) (item j)) (item k)) → c = i ∨ c = j ∨ c = k := fun c h => by
        rcases two h with h | h | h | h
        · cases h
        · rcases two h with h | h | h | h; exact .inl (eqi _ _ h); exact absurd h (inItem _ _); exact .inr (.inl (eqi _ _ h)); exact absurd h (inItem _ _)
        · exact .inr (.inr (eqi _ _ h))
        · exact absurd h (inItem _ _)
      have p0 := q 0 h0; have p3 := q 3 h3; clear h0 h3 q hu hv x y lt
      revert i j k; decide +kernel
    · obtain ⟨k, e'⟩ := at0 _ hu x; obtain ⟨i, j, e, b1⟩ := at1 _ hv y; subst e; subst e'
      have q : ∀ c, In (item c) (made (item k) (made (item i) (item j))) → c = i ∨ c = j ∨ c = k := fun c h => by
        rcases two h with h | h | h | h
        · exact .inr (.inr (eqi _ _ h))
        · exact absurd h (inItem _ _)
        · cases h
        · rcases two h with h | h | h | h; exact .inl (eqi _ _ h); exact absurd h (inItem _ _); exact .inr (.inl (eqi _ _ h)); exact absurd h (inItem _ _)
      have p0 := q 0 h0; have p3 := q 3 h3; clear h0 h3 q hu hv x y lt
      revert i j k; decide +kernel
end Audit26
#print axioms Audit26.before_in_any
#print axioms Audit26.any_order_happens
#print axioms Audit26.few_before
#print axioms Audit26.one_rule_fixes_more
#print axioms Audit26.start_has_two
#print axioms Audit26.two_acts_not_enough
