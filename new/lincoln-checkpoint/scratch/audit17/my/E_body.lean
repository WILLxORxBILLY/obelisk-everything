/-! ## 5. x and y must stay at hand -/
/-- endlessly many different things, none of them new after n0: one of them never comes -/
theorem one_never {L : Nat → List Item} (grow : ∀ n, ∃ N, L (n+1) = L n ++ N) (p : Nat → Item) (inj : ∀ a b, a ≠ b → p a ≠ p b) (n0 : Nat)
    (no : ∀ n, n0 ≤ n → ∀ i, p i ∈ L (n+1) → p i ∈ L n) : ∃ i, ∀ n, p i ∉ L n := by
  have fresh : ∃ i, p i ∉ L n0 := by
    apply Classical.byContradiction; intro c
    have := fits ((List.range ((L n0).length+1)).map p) (L n0) (One.nodup_map inj (List.nodup_range _)) (fun x hx => by
      obtain ⟨i, _, e⟩ := List.mem_map.mp hx; subst e; exact Classical.byContradiction (fun q => c ⟨i, q⟩))
    simp at this; omega
  obtain ⟨i, f⟩ := fresh
  have up : ∀ n k, p i ∈ L n → p i ∈ L (n+k) := by
    intro n k h; induction k with
    | zero => exact h
    | succ k ih => obtain ⟨N, e⟩ := grow (n+k); show p i ∈ L (n+k+1); rw [e]; exact List.mem_append.mpr (.inl ih)
  have late : ∀ k, p i ∉ L (n0+k) := by
    intro k; induction k with
    | zero => exact f
    | succ k ih => exact fun h => ih (no (n0+k) (Nat.le_add_right _ _) i h)
  refine ⟨i, fun n h => ?_⟩
  rcases Nat.le_total n0 n with l | l
  · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le l; exact late k h
  · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le l; exact f (up n k h)
/-- **If x and y are not free, two hands and a forward mark are not enough.** x and y stand at places 0 and 1 of the list and are nowhere else; an act uses only things in the (at most two) hands and the thing at the mark.
Things may be made again as often as one likes. So the "one hand" of One.lean rests on x and y being at hand at every moment: without that it is three hands. -/
theorem two_hands_no_free_start (L H : Nat → List Item) (g : Nat → Nat) (l0 : L 0 = [Finite.X, Finite.Y]) (h0 : ∀ w, w ∈ H 0 → w = Finite.X ∨ w = Finite.Y)
    (grow : ∀ n, ∃ N, L (n+1) = L n ++ N ∧ ∀ w, w ∈ N → ∃ u v, (u ∈ H n ∨ (L n)[g n]? = some u) ∧ (v ∈ H n ∨ (L n)[g n]? = some v) ∧ w = .made u v)
    (hand : ∀ (n : Nat) (w : Item), w ∈ H (n+1) → (w ∈ H n ∨ (L n)[g n]? = some w) ∨ ∃ u v, (u ∈ H n ∨ (L n)[g n]? = some u) ∧ (v ∈ H n ∨ (L n)[g n]? = some v) ∧ w = .made u v)
    (len : ∀ n, (H n).length ≤ 2) (fwd : ∀ n, g n ≤ g (n+1)) : ∃ x, XY x ∧ Allowed mean2 B2 x ∧ ∀ n, x ∉ L n := by
  have form : ∀ n, ∃ M, L n = Finite.X :: Finite.Y :: M ∧ ∀ w, w ∈ M → Finite.isMade w = true := by
    intro n; induction n with
    | zero => exact ⟨[], l0, fun w h => absurd h (List.not_mem_nil _)⟩
    | succ n ih =>
      obtain ⟨M, e, h⟩ := ih; obtain ⟨N, e', h'⟩ := grow n
      exact ⟨M ++ N, by rw [e', e]; rfl, fun w hw => (List.mem_append.mp hw).elim (h w) (fun q => by obtain ⟨u, v, _, _, e⟩ := h' w q; rw [e]; rfl)⟩
  have gr : ∀ n, ∃ N, L (n+1) = L n ++ N := fun n => by obtain ⟨N, e, _⟩ := grow n; exact ⟨N, e⟩
  by_cases far : ∃ n0, 2 ≤ g n0
  · obtain ⟨n0, far⟩ := far
    have far : ∀ k, 2 ≤ g (n0+k) := by intro k; induction k with | zero => exact far | succ k ih => exact Nat.le_trans ih (fwd _)
    have mk : ∀ n, n0 ≤ n → ∀ w : Item, (L n)[g n]? = some w → Finite.isMade w = true := by
      intro n hn w e; obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hn; obtain ⟨M, q, h⟩ := form (n0+k); have f := far k
      rw [q] at e; obtain ⟨j, hj⟩ := Nat.exists_eq_add_of_le f; rw [hj, Nat.add_comm 2 j] at e
      exact h w (List.mem_of_getElem? (show M[j]? = some w by simpa using e))
    -- a start thing that is in no hand after n0 is gone for ever, and with it all that needs it at once
    have lose : ∀ (s : Nat) (p : Nat → Item) (bf : Nat → Item), (∀ a b, a ≠ b → p a ≠ p b) → (∀ i, p i = .made (bf i) (.start s)) → (∃ n1, n0 ≤ n1 ∧ Item.start s ∉ H n1) → ∃ i, ∀ n, p i ∉ L n := by
      intro s p bf inj shape ⟨n1, h1, nh⟩
      have gone : ∀ k, Item.start s ∉ H (n1+k) := by
        intro k; induction k with
        | zero => exact nh
        | succ k ih =>
          intro h; rcases hand _ _ h with (h | h) | ⟨u, v, _, _, e⟩
          · exact ih h
          · have := mk _ (Nat.le_trans h1 (Nat.le_add_right _ _)) _ h; cases this
          · cases e
      refine one_never gr p inj n1 (fun n hn i h => ?_)
      obtain ⟨N, e, q⟩ := grow n; rw [e] at h
      refine (List.mem_append.mp h).elim id (fun h => ?_)
      obtain ⟨u, v, _, hv, e'⟩ := q _ h; rw [shape] at e'; injection e' with _ e'; subst e'
      obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hn
      rcases hv with hv | hv
      · exact absurd hv (gone k)
      · have := mk _ (Nat.le_trans h1 (Nat.le_add_right _ _)) _ hv; cases this
    have linj : ∀ m a b, a ≠ b → lf m a ≠ lf m b := fun m a b ne e => ne (by rw [← Finite.num_lf m a, e, Finite.num_lf])
    by_cases hx : ∃ n1, n0 ≤ n1 ∧ Item.start 0 ∉ H n1
    · obtain ⟨i, h⟩ := lose 0 (lf 1) (Finite.before 1) (linj 1) (fun i => Finite.lf_made 1 i) hx
      exact ⟨_, (One.lf_fact i).2.1, (One.lf_fact i).2.2.1, h⟩
    · by_cases hy : ∃ n1, n0 ≤ n1 ∧ Item.start 1 ∉ H n1
      · obtain ⟨i, h⟩ := lose 1 (lf 0) (Finite.before 0) (linj 0) (fun i => Finite.lf_made 0 i) hy
        exact ⟨_, (One.lf_fact i).1.1, (One.lf_fact i).1.2.1, h⟩
      · -- both hands are full of x and y for ever
        have full : ∀ n, n0 ≤ n → ∀ w, w ∈ H n → Finite.isMade w = false := by
          intro n hn w hw
          have a : Item.start 0 ∈ H n := Classical.byContradiction (fun q => hx ⟨n, hn, q⟩)
          have b : Item.start 1 ∈ H n := Classical.byContradiction (fun q => hy ⟨n, hn, q⟩)
          cases w with
          | start i => rfl
          | made u v =>
            have := fits [.made u v, .start 0, .start 1] (H n) (by simp) (fun x hx => by
              simp only [List.mem_cons, List.not_mem_nil, or_false] at hx; rcases hx with e | e | e <;> subst e <;> assumption)
            have := len n; simp at *; omega
        obtain ⟨i, h⟩ := one_never gr (fun i => .made (lf 0 i) (lf 1 i)) (fun a b ne e => linj 0 a b ne (by injection e)) n0 (fun n hn i h => by
          obtain ⟨N, e, q⟩ := grow n; rw [e] at h
          refine (List.mem_append.mp h).elim id (fun h => ?_)
          obtain ⟨u, v, hu, hv, e'⟩ := q _ h; injection e' with e1 e2; subst e1; subst e2
          have m0 : ∀ m, Finite.isMade (lf m i) = true := fun m => Finite.combed_made _ (Finite.lf_combed m i)
          have at_ : ∀ m, (lf m i ∈ H n ∨ (L n)[g n]? = some (lf m i)) → (L n)[g n]? = some (lf m i) := fun m h => h.elim (fun h => by have := full n hn _ h; rw [m0 m] at this; cases this) id
          have := (at_ 0 hu).symm.trans (at_ 1 hv)
          have := congrArg mean2 (Option.some.inj this); rw [(One.lf_fact i).1.2.2, (One.lf_fact i).2.2.2] at this; cases this)
        have f := One.lf_fact i
        exact ⟨.made (lf 0 i) (lf 1 i), ⟨f.1.1, f.2.1⟩, ⟨f.1.2.1, f.2.2.1, by show B2 (mean2 (lf 0 i)) (mean2 (lf 1 i)) = true; rw [f.1.2.2, f.2.2.2]; rfl⟩, h⟩
  · -- the mark never leaves x and y: then it is no mark at all
    obtain ⟨x, xy, a, h⟩ := reach_needed 0 2 0
    have st : ∀ n w, (L n)[g n]? = some w → ∃ i, i < 2 ∧ w = .start i := by
      intro n w e; have l : g n < 2 := Nat.lt_of_not_le (fun q => far ⟨n, q⟩); obtain ⟨M, q, _⟩ := form n; rw [q] at e
      rcases (by omega : g n = 0 ∨ g n = 1) with z | z <;> rw [z] at e
      · exact ⟨0, by decide, by have e : some Finite.X = some w := (by simpa using e); exact (Option.some.inj e).symm⟩
      · exact ⟨1, by decide, by have e : some Finite.Y = some w := (by simpa using e); exact (Option.some.inj e).symm⟩
    have av : ∀ n w, (w ∈ H n ∨ (L n)[g n]? = some w) → Avail 0 [] (H n) (fun _ => 0) w := fun n w h => h.elim (fun h => .inr (.inl h)) (fun h => .inl (st n w h))
    have never := h (fun _ => []) H (fun _ _ => 0) (fun w hw => hw.elim (fun q => absurd q (List.not_mem_nil _)) (fun q => (h0 w q).elim (fun e => ⟨0, by decide, e⟩) (fun e => ⟨1, by decide, e⟩)))
      (fun _ => ⟨[], rfl, fun w h => absurd h (List.not_mem_nil _)⟩)
      (fun n w hw => (hand n w hw).elim (fun q => .inl (av n w q)) (fun ⟨u, v, hu, hv, e⟩ => .inr ⟨u, v, av n u hu, av n v hv, e⟩)) len (fun n k hk => absurd hk (Nat.not_lt_zero _))
    refine ⟨x, xy, a, fun n => ?_⟩
    induction n with
    | zero =>
      intro q; rw [l0] at q
      have q : x = Finite.X ∨ x = Finite.Y := by simpa using q
      exact never 0 (.inl (.inl (q.elim (fun e => ⟨0, by decide, e⟩) (fun e => ⟨1, by decide, e⟩))))
    | succ n ih =>
      intro q; obtain ⟨N, e, s⟩ := grow n; rw [e] at q
      exact (List.mem_append.mp q).elim ih (fun q => by obtain ⟨u, v, hu, hv, e⟩ := s x q; exact never n (.inr ⟨u, v, av n u hu, av n v hv, e⟩))
/-! ## 6. The hypotheses of the "no" theorems are met by real endless runs -/
/-- x, [x,y], [[x,y],y], ...: a run with one mark that goes forward and one hand, nothing made twice, every act between two others -/
theorem once_each_is_met : ∃ (s : Nat → Item) (g : Nat → Nat) (r : Nat → Nat → Item), (∀ n, g n ≤ g (n+1)) ∧ (∀ n, g (n+1) = n) ∧
    (∀ n, (∃ i, s n = .start i) ∨ ∃ u v, One.Has 1 (r n) (s (g n)) u ∧ One.Has 1 (r n) (s (g n)) v ∧ s n = .made u v) ∧
    (∀ n j, j < 1 → r (n+1) j = s n ∨ One.Has 1 (r n) (s (g n)) (r (n+1) j)) ∧ (∀ a b, s a = s b → a = b) ∧ ∀ n, XY (s n) ∧ Allowed mean2 B2 (s n) := by
  let s : Nat → Item := Finite.comb Finite.X Finite.Y
  have al : ∀ n, Allowed mean2 B2 (s n) ∧ (mean2 (s n) = (true, false) ∨ mean2 (s n) = (true, true)) := by
    intro n; induction n with
    | zero => exact ⟨trivial, .inl rfl⟩
    | succ n ih =>
      have o : B2 (mean2 (s n)) (mean2 Finite.Y) = true := by rcases ih.2 with e | e <;> rw [e] <;> rfl
      have m : mean2 (s (n+1)) = add2 (mean2 (s n)) (mean2 Finite.Y) := rfl
      exact ⟨⟨ih.1, trivial, o⟩, by rw [m]; rcases ih.2 with e | e <;> rw [e]; exact .inr rfl; exact .inl rfl⟩
  refine ⟨s, fun n => n - 1, fun n _ => s (n-1), fun n => by show n - 1 ≤ n + 1 - 1; omega, fun n => rfl, fun n => ?_, fun n _ _ => .inl rfl, fun a b e => ?_, fun n => ⟨Past.comb_XY 0 1 (by decide) (by decide) n, (al n).1⟩⟩
  · cases n with
    | zero => exact .inl ⟨0, rfl⟩
    | succ n => exact .inr ⟨s n, Finite.Y, .inr (.inr rfl), .inl ⟨1, rfl⟩, rfl⟩
  · have := congrArg Finite.size e; rw [show s a = Finite.comb (.start 0) (.start 1) a from rfl, show s b = Finite.comb (.start 0) (.start 1) b from rfl, Past.comb_size, Past.comb_size] at this; omega
