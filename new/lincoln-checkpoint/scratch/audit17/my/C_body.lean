/-! ## 4. No mark, or marks that stay near the end: one thing serves for all runs, with any number of acts at once -/
theorem avail_near {K D : Nat} {L H : List Item} {g : Nat → Nat} (near : ∀ k, k < K → L.length ≤ g k + D) {w : Item} (a : Avail K L H g w) :
    w ∈ (.start 0 :: .start 1 :: (H ++ L.drop (L.length - D)) : List Item) := by
  rcases a with ⟨i, hi, e⟩ | a | ⟨k, hk, e⟩
  · rcases (by omega : i = 0 ∨ i = 1) with z | z <;> subst z <;> subst e <;> simp
  · simp [a]
  · have n := near k hk
    have : (L.drop (L.length - D))[g k - (L.length - D)]? = some w := by rw [List.getElem?_drop, show L.length - D + (g k - (L.length - D)) = g k by omega, e]
    simp [List.mem_of_getElem? this]
theorem reach_needed (K m D : Nat) : ∃ x, XY x ∧ Allowed mean2 B2 x ∧ ∀ (L H : Nat → List Item) (g : Nat → Nat → Nat),
    (∀ w, w ∈ L 0 ∨ w ∈ H 0 → ∃ i, i < 2 ∧ w = .start i) →
    (∀ n, ∃ N, L (n+1) = L n ++ N ∧ ∀ w, w ∈ N → Now K (L n) (H n) (g n) w) →
    (∀ (n : Nat) (w : Item), w ∈ H (n+1) → Now K (L n) (H n) (g n) w) → (∀ n, (H n).length ≤ m) →
    (∀ n k, k < K → (L n).length ≤ g n k + D) → ∀ n, ¬ Now K (L n) (H n) (g n) x := by
  obtain ⟨x, xy, a, miss⟩ := Past.no_hand_at_once (m + D + 2)
  refine ⟨x, xy, a, fun L H g st grow hand len near n now => ?_⟩
  let G : Nat → List Item := fun n => .start 0 :: .start 1 :: (H n ++ (L n).drop ((L n).length - D))
  have lG : ∀ n, (G n).length ≤ m + D + 2 := fun n => by have := len n; simp [G]; omega
  have ofNow : ∀ n w, Now K (L n) (H n) (g n) w → w ∈ G n ∨ (∃ i, i < 2 ∧ w = .start i) ∨ ∃ u v, u ∈ G n ∧ v ∈ G n ∧ w = .made u v := fun n w h =>
    h.elim (fun h => .inl (avail_near (near n) h)) (fun ⟨u, v, hu, hv, e⟩ => .inr (.inr ⟨u, v, avail_near (near n) hu, avail_near (near n) hv, e⟩))
  have R : ∀ n, Past.Rounds (m + D + 2) (G n) := by
    intro n; induction n with
    | zero =>
      refine .round _ .none (lG 0) (fun y hy => .inr (.inl ?_))
      rcases List.mem_cons.mp hy with q | hy
      · exact ⟨0, by decide, q⟩
      · rcases List.mem_cons.mp hy with q | hy
        · exact ⟨1, by decide, q⟩
        · exact st y ((List.mem_append.mp hy).elim .inr (fun h => .inl (List.mem_of_mem_drop h)))
    | succ n ih =>
      refine .round _ ih (lG _) (fun y hy => ?_)
      rcases List.mem_cons.mp hy with q | hy
      · exact .inr (.inl ⟨0, by decide, q⟩)
      · rcases List.mem_cons.mp hy with q | hy
        · exact .inr (.inl ⟨1, by decide, q⟩)
        · rcases List.mem_append.mp hy with h | h
          · exact ofNow n y (hand n y h)
          · obtain ⟨N, e, q⟩ := grow n
            rw [e, List.drop_append_eq_append_drop] at h
            rcases List.mem_append.mp h with h | h
            · refine .inl (List.mem_cons_of_mem _ (List.mem_cons_of_mem _ (List.mem_append.mpr (.inr ?_))))
              have : (L n ++ N).length - D = ((L n).length - D) + ((L n ++ N).length - D - ((L n).length - D)) := by rw [List.length_append]; omega
              rw [this, ← List.drop_drop] at h; exact List.mem_of_mem_drop h
            · exact ofNow n y (q y (List.mem_of_mem_drop h))
  exact miss [x] (.round _ (R n) (by simp) (fun y hy => by rw [List.mem_singleton.mp hy]; exact ofNow n x now)) (List.mem_singleton.mpr rfl)
/-- what a mind of One.lean does is a run of this kind -/
theorem mind_run {Q : Type} (M : One.Mind Q) : (∀ n, ∃ N, (One.run M (n+1)).list = (One.run M n).list ++ N ∧ ∀ w, w ∈ N → Now 1 (One.run M n).list [(One.run M n).hand] (fun _ => (One.run M n).place) w) ∧
    ∀ (n : Nat) (w : Item), w ∈ [(One.run M (n+1)).hand] → Now 1 (One.run M n).list [(One.run M n).hand] (fun _ => (One.run M n).place) w := by
  constructor
  · intro n; show ∃ N, (One.tick M (One.run M n)).list = _ ∧ _; unfold One.tick; split
    · exact ⟨[], by simp, fun w h => absurd h (List.not_mem_nil _)⟩
    · next u e => exact ⟨_, rfl, fun w hw => by obtain ⟨p, _, m⟩ := List.mem_flatMap.mp hw; exact act_now e m⟩
  · intro n w hw
    have hw : w = (One.tick M (One.run M n)).hand := List.mem_singleton.mp hw
    unfold One.tick at hw; split at hw
    · exact .inl (.inr (.inl (List.mem_singleton.mpr hw)))
    · next u e =>
      have hw : w = if (M.next (One.run M n).q (mean2 u)).2.2 then u else (One.run M n).hand := hw
      split at hw
      · exact .inl (.inr (.inr ⟨0, by decide, by rw [hw]; exact e⟩))
      · exact .inl (.inr (.inl (List.mem_singleton.mpr hw)))
/-- **The mark must fall behind without a bound:** if a mind with one mark and one hand leaves nothing out, then for every D there is a moment at which more than D things lie between the mark and the end of the list. -/
theorem mark_falls_behind {Q : Type} (M : One.Mind Q) (all : ∀ x, XY x → Allowed mean2 B2 x → ∃ n, x ∈ (One.run M n).list) (D : Nat) : ∃ n, (One.run M n).place + D < (One.run M n).list.length := by
  apply Classical.byContradiction; intro no
  obtain ⟨x, xy, a, h⟩ := reach_needed 1 1 D
  have st : ∀ w, w ∈ (One.run M 0).list ∨ w ∈ [(One.run M 0).hand] → ∃ i, i < 2 ∧ w = .start i := fun w h => by
    have : w = Finite.X ∨ w = Finite.Y := by simpa [One.run, or_comm] using h
    rcases this with e | e
    · exact ⟨0, by decide, e⟩
    · exact ⟨1, by decide, e⟩
  have never := h (fun n => (One.run M n).list) (fun n => [(One.run M n).hand]) (fun n _ => (One.run M n).place) st (mind_run M).1 (mind_run M).2 (fun _ => Nat.le_refl 1)
    (fun n _ _ => Nat.le_of_not_lt (fun c => no ⟨n, c⟩))
  have none : ∀ n, x ∉ (One.run M n).list := by
    intro n; induction n with
    | zero => intro q; obtain ⟨i, hi, e⟩ := st x (.inl q); exact never 0 (.inl (.inl ⟨i, hi, e⟩))
    | succ n ih => intro q; obtain ⟨N, e, s⟩ := (mind_run M).1 n; rw [e] at q; exact (List.mem_append.mp q).elim ih (fun q => never n (s x q))
  obtain ⟨n, q⟩ := all x xy a; exact none n q
/-- **One act for each step of the mark is not enough:** a mind that never lets more than one pair act in one tick leaves something out (the mark goes on at every tick, so it stays at most two places from the end). -/
theorem one_act_a_tick {Q : Type} (M : One.Mind Q) (single : ∀ q m, (M.next q m).2.1.length ≤ 1) : ¬ ∀ x, XY x → Allowed mean2 B2 x → ∃ n, x ∈ (One.run M n).list := by
  intro all; obtain ⟨n, h⟩ := mark_falls_behind M all 2
  have : ∀ n, (One.run M n).list.length ≤ (One.run M n).place + 2 := by
    intro n; induction n with
    | zero => exact Nat.le_refl 2
    | succ n ih =>
      show (One.tick M (One.run M n)).list.length ≤ (One.tick M (One.run M n)).place + 2; unfold One.tick; split
      · exact ih
      · next u e =>
        have l : ∀ ps : List (One.Who × One.Who), ps.length ≤ 1 → (ps.flatMap (One.act (One.run M n).hand u)).length ≤ 1 := by
          intro ps hp; match ps, hp with
          | [], _ => simp
          | [p], _ => simp only [List.flatMap_cons, List.flatMap_nil, List.append_nil]; unfold One.act; split <;> simp
          | _ :: _ :: _, hp => simp at hp
        have := l _ (single (One.run M n).q (mean2 u))
        show ((One.run M n).list ++ _).length ≤ (One.run M n).place + 1 + 2
        rw [List.length_append]; omega
  have := this n; omega
