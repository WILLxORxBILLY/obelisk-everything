import ByDepth
/- AUDIT11: complete runs exist (so D1 is not empty), exactly when the start holds a positive pair; the rules have an instance. -/
namespace ByDepth
open Item
variable {V : Type} [Inhabited V] (add : V → V → V) (B : V → V → Bool) (first : List V)
def acts (d : Nat) : List (Item × Item) :=
  (upTo add B first d).flatMap (fun u => ((upTo add B first d).filter (fun v => B (mean add first u) (mean add first v))).map (fun v => (u, v)))
variable {add B first}
theorem mem_acts (d : Nat) (u v : Item) : (u, v) ∈ acts add B first d ↔ u ∈ upTo add B first d ∧ v ∈ upTo add B first d ∧ B (mean add first u) (mean add first v) = true := by
  simp only [acts, List.mem_flatMap, List.mem_map, List.mem_filter, Prod.mk.injEq]
  constructor
  · rintro ⟨a, ha, b, ⟨hb, p⟩, rfl, rfl⟩; exact ⟨ha, hb, p⟩
  · rintro ⟨a, b, p⟩; exact ⟨u, a, v, ⟨b, p⟩, rfl, rfl⟩
theorem mono (d e : Nat) (l : d ≤ e) (x : Item) (h : x ∈ upTo add B first d) : x ∈ upTo add B first e := by
  rw [upTo_iff] at h ⊢; exact ⟨h.1, by omega⟩
variable (add B first)
def st : Nat → Nat × Nat
  | 0 => (0, 0)
  | t+1 => if (st t).2 + 1 < (acts add B first (st t).1).length then ((st t).1, (st t).2 + 1) else ((st t).1 + 1, 0)
def order (t : Nat) : Item × Item := (acts add B first (st add B first t).1)[(st add B first t).2]?.getD (.start 0, .start 0)
variable {add B first}
theorem nonempty (p : ∃ q, q ∈ acts add B first 0) (d : Nat) : 0 < (acts add B first d).length := by
  obtain ⟨⟨u, v⟩, h⟩ := p
  rw [mem_acts] at h
  exact List.length_pos_of_mem ((mem_acts d u v).mpr ⟨mono 0 d (Nat.zero_le _) _ h.1, mono 0 d (Nat.zero_le _) _ h.2.1, h.2.2⟩)
theorem inbound (p : ∃ q, q ∈ acts add B first 0) : ∀ t, (st add B first t).2 < (acts add B first (st add B first t).1).length
  | 0 => nonempty p 0
  | t+1 => by
      unfold st; by_cases c : (st add B first t).2 + 1 < (acts add B first (st add B first t).1).length
      · rw [if_pos c]; exact c
      · rw [if_neg c]; exact nonempty p _
theorem order_at (p : ∃ q, q ∈ acts add B first 0) (t : Nat) :
    (acts add B first (st add B first t).1)[(st add B first t).2]? = some (order add B first t) := by
  unfold order; rw [List.getElem?_eq_getElem (inbound p t)]; rfl
theorem inv (p : ∃ q, q ∈ acts add B first 0) : ∀ t,
    (∀ x, x ∈ upTo add B first (st add B first t).1 → present first (order add B first) t x) ∧
    (∀ j, j < (st add B first t).2 → ∀ q, (acts add B first (st add B first t).1)[j]? = some q → present first (order add B first) t (.made q.1 q.2))
  | 0 => by
      refine ⟨fun x hx => ?_, fun j hj => absurd hj (Nat.not_lt_zero _)⟩
      simp only [st, upTo, List.mem_map, List.mem_range] at hx
      obtain ⟨i, hi, e⟩ := hx; exact ⟨i, hi, e.symm⟩
  | t+1 => by
      have ih := inv p t
      have now := order_at p t
      have upd : ∀ j, j < (st add B first t).2 + 1 → ∀ q, (acts add B first (st add B first t).1)[j]? = some q → present first (order add B first) (t+1) (.made q.1 q.2) := by
        intro j hj q hq
        by_cases e : j = (st add B first t).2
        · rw [e, now] at hq; cases hq; exact Or.inr rfl
        · exact Or.inl (ih.2 j (by omega) q hq)
      by_cases c : (st add B first t).2 + 1 < (acts add B first (st add B first t).1).length
      · have e : st add B first (t+1) = ((st add B first t).1, (st add B first t).2 + 1) := by rw [st, if_pos c]
        rw [e]; exact ⟨fun x hx => Or.inl (ih.1 x hx), upd⟩
      · have e : st add B first (t+1) = ((st add B first t).1 + 1, 0) := by rw [st, if_neg c]
        rw [e]; refine ⟨fun x hx => ?_, fun j hj => absurd hj (Nat.not_lt_zero _)⟩
        rw [upTo_iff] at hx
        cases x with
        | start i => exact stays _ _ 0 _ (Nat.zero_le _) ⟨i, hx.1, rfl⟩
        | made u v =>
            have k := hx.2; simp only [depth] at k
            have m : (u, v) ∈ acts add B first (st add B first t).1 := (mem_acts _ u v).mpr
              ⟨(upTo_iff _ _).mpr ⟨hx.1.1, by omega⟩, (upTo_iff _ _).mpr ⟨hx.1.2.1, by omega⟩, hx.1.2.2⟩
            obtain ⟨j, hj, e2⟩ := List.getElem_of_mem m
            exact upd j (by omega) (u, v) (by rw [List.getElem?_eq_getElem hj, e2])
theorem order_run (p : ∃ q, q ∈ acts add B first 0) : Run add B first (order add B first) := by
  intro t
  have m := List.mem_of_getElem? (order_at p t)
  have m' := (mem_acts _ (order add B first t).1 (order add B first t).2).mp m
  exact ⟨(inv p t).1 _ m'.1, (inv p t).1 _ m'.2.1, m'.2.2⟩
theorem visits (p : ∃ q, q ∈ acts add B first 0) (D : Nat) (h : ∃ t, st add B first t = (D, 0)) : ∀ j, j < (acts add B first D).length → ∃ t, st add B first t = (D, j)
  | 0, _ => h
  | j+1, l => by
      obtain ⟨t, e⟩ := visits p D h j (by omega)
      refine ⟨t+1, ?_⟩; rw [st, e]; exact if_pos l
theorem stage (p : ∃ q, q ∈ acts add B first 0) : ∀ D, ∃ t, st add B first t = (D, 0)
  | 0 => ⟨0, rfl⟩
  | D+1 => by
      have pos := nonempty p D
      obtain ⟨t, e⟩ := visits p D (stage p D) ((acts add B first D).length - 1) (by omega)
      refine ⟨t+1, ?_⟩; rw [st, e]; exact if_neg (by show ¬ ((acts add B first D).length - 1 + 1 < (acts add B first D).length); omega)
theorem order_complete (p : ∃ q, q ∈ acts add B first 0) : Complete add B first (order add B first) := by
  intro t u v hu hv b
  have g : ∀ (s : Nat) (x : Item), present first (order add B first) s x → Good add B first x := by
    intro s; induction s with
    | zero => rintro x ⟨i, hi, e⟩; rw [e]; exact hi
    | succ s ih => rintro x (h | e)
                   · exact ih x h
                   · have r := order_run p s; rw [e]; exact ⟨ih _ r.1, ih _ r.2.1, r.2.2⟩
  have m : (u, v) ∈ acts add B first (max (depth u) (depth v)) := (mem_acts _ u v).mpr
    ⟨(upTo_iff _ _).mpr ⟨g t u hu, by omega⟩, (upTo_iff _ _).mpr ⟨g t v hv, by omega⟩, b⟩
  obtain ⟨j, hj, e⟩ := List.getElem_of_mem m
  obtain ⟨s, es⟩ := visits p _ (stage p _) j hj
  refine ⟨s, ?_⟩
  have := order_at p s; rw [es, List.getElem?_eq_getElem hj, e] at this
  exact (Option.some.inj this).symm
/-- **Complete runs exist exactly when the start holds a positive pair.** Without one, no run exists at all and D1 is empty. -/
theorem complete_run_exists_iff : (∃ h, Run add B first h ∧ Complete add B first h) ↔
    ∃ i j, i < first.length ∧ j < first.length ∧ B (first.getD i default) (first.getD j default) = true := by
  constructor
  · rintro ⟨h, r, _⟩
    obtain ⟨⟨i, hi, ei⟩, ⟨j, hj, ej⟩, b⟩ := r 0
    rw [ei, ej] at b; exact ⟨i, j, hi, hj, b⟩
  · rintro ⟨i, j, hi, hj, b⟩
    have p : ∃ q, q ∈ acts add B first 0 := ⟨(.start i, .start j), (mem_acts _ _ _).mpr
      ⟨(upTo_iff _ _).mpr ⟨hi, Nat.le_refl _⟩, (upTo_iff _ _).mpr ⟨hj, Nat.le_refl _⟩, b⟩⟩
    exact ⟨_, order_run p, order_complete p⟩

/-- upper bound on depth along the order: at stage D, step k, nothing deeper than D (+1 once acts of stage D have begun) -/
theorem bounded (p : ∃ q, q ∈ acts add B first 0) : ∀ t x, present first (order add B first) t x →
    depth x ≤ (st add B first t).1 + (if (st add B first t).2 = 0 then 0 else 1)
  | 0, x, h => by obtain ⟨i, _, e⟩ := h; rw [e]; exact Nat.zero_le _
  | t+1, x, h => by
      have old : ∀ y, present first (order add B first) t y → depth y ≤ (st add B first t).1 + 1 := by
        intro y hy; have := bounded p t y hy; split at this <;> omega
      have now : depth x ≤ (st add B first t).1 + 1 := by
        rcases h with h | e
        · exact old x h
        · have m := (mem_acts _ (order add B first t).1 (order add B first t).2).mp (List.mem_of_getElem? (order_at p t))
          have a := ((upTo_iff _ _).mp m.1).2; have b := ((upTo_iff _ _).mp m.2.1).2
          rw [e]; simp only [depth]; omega
      by_cases c : (st add B first t).2 + 1 < (acts add B first (st add B first t).1).length
      · have e : st add B first (t+1) = ((st add B first t).1, (st add B first t).2 + 1) := by rw [st, if_pos c]
        rw [e]; simpa using now
      · have e : st add B first (t+1) = ((st add B first t).1 + 1, 0) := by rw [st, if_neg c]
        rw [e]; simpa using now
/-- **A sort is a schedule.** One complete run of single acts holds, at certain moments, exactly the items of depth at most D, for every D in turn. -/
theorem sort_is_a_schedule (p : ∃ q, q ∈ acts add B first 0) (D : Nat) :
    ∃ t, ∀ x, present first (order add B first) t x ↔ x ∈ upTo add B first D := by
  obtain ⟨t, e⟩ := stage p D
  refine ⟨t, fun x => ⟨fun h => ?_, fun h => (inv p t).1 x (by rw [e]; exact h)⟩⟩
  have b := bounded p t x h; rw [e] at b
  exact (upTo_iff _ _).mpr ⟨(same_in_every_order _ (order_run p) (order_complete p) x).mp ⟨t, h⟩, by simpa using b⟩
#print axioms sort_is_a_schedule
/-- the four assumptions on comparison hold for real tables: one pair, meanings as two bits -/
def add1 (x y : Bool × Bool) : Bool × Bool := (xor x.1 y.1, xor x.2 y.2)
def B1 (x y : Bool × Bool) : Bool := xor (x.1 && y.2) (x.2 && y.1)
theorem rules1 : Rules add1 B1 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · rintro ⟨a, b⟩; cases a <;> cases b <;> rfl
  · rintro ⟨a, b⟩ ⟨c, d⟩ ⟨e, f⟩; cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> rfl
  · rintro ⟨a, b⟩ ⟨c, d⟩; cases a <;> cases b <;> cases c <;> cases d <;> rfl
  · rintro ⟨a, b⟩ ⟨c, d⟩; cases a <;> cases b <;> cases c <;> cases d <;> rfl
#print axioms complete_run_exists_iff
#print axioms rules1
end ByDepth
