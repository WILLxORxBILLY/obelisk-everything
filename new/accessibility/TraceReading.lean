/-
TraceReading.lean (audit). Lean 4.15.0 core only.
F21: a trace h is a query, Q_h(t) = view(ht). Probe = the next thing y. View used here: "is y other to what the trace makes of it?"
Result: for EVERY comparison (symmetric, self-silent, adds up), EVERY query built by `other` from start items is Q_h
for some trace h made only of turns by start items. No independence, no parity premise, any size.
-/
namespace TraceReading
variable {V : Type} (add : V → V → V) (zero : V) (B : V → V → Bool)

structure Laws : Prop where
  assoc : ∀ x y z, add (add x y) z = add x (add y z)
  comm : ∀ x y, add x y = add y x
  self : ∀ x, add x x = zero
  zer : ∀ x, add x zero = x
  addR : ∀ x y z, B x (add y z) = xor (B x y) (B x z)
  sym : ∀ x y, B x y = B y x
  silent : ∀ x, B x x = false

/-- F18 -/
def turn (a x : V) : V := if B a x = true then add x a else x
/-- a trace (F20) acting on y, first letter first -/
def act : List V → V → V | [], y => y | a :: w, y => act w (turn add B a y)
/-- a query of F4: `other` over its leaves, read at y -/
def query : List V → V → Bool | [], _ => false | a :: s, y => xor (B a y) (query s y)
/-- F21 with the view "is y other to what the trace makes of it?" -/
def Q (h : List V) (y : V) : Bool := B y (act add B h y)

theorem act_append (w w' : List V) (y : V) : act add B (w ++ w') y = act add B w' (act add B w y) := by
  induction w generalizing y with
  | nil => rfl
  | cons a w ih => exact ih _

variable {add zero B}
theorem Laws.addL (L : Laws add zero B) (x y z : V) : B (add x y) z = xor (B x z) (B y z) := by
  rw [L.sym, L.addR, L.sym z x, L.sym z y]
theorem Laws.back (L : Laws add zero B) (x u : V) : add (add x u) u = x := by rw [L.assoc, L.self, L.zer]

/-- a positive pair: the turn by u + m is the word u, m, u -/
theorem conj (L : Laws add zero B) (u m : V) (h : B u m = true) (y : V) :
    turn add B u (turn add B m (turn add B u y)) = turn add B (add u m) y := by
  have hmu : B m u = true := by rw [L.sym]; exact h
  unfold turn
  cases p : B u y <;> cases q : B m y <;>
    simp [p, q, L.addR, L.addL, h, hmu, L.silent, L.back]
  · rw [L.assoc, L.comm m u]
  · rw [L.assoc]

/-- u is available: its turn is a word of start items -/
def Avail (add : V → V → V) (B : V → V → Bool) (S : V → Prop) (u : V) : Prop :=
  ∃ w : List V, (∀ i ∈ w, S i) ∧ ∀ y, act add B w y = turn add B u y
def Quiet (B : V → V → Bool) : List V → Prop | [] => True | m :: s => (∀ v ∈ s, B m v = false) ∧ Quiet B s

theorem insert (L : Laws add zero B) (S : V → Prop) : ∀ (M : List V) (u : V), Avail add B S u → (∀ v ∈ M, Avail add B S v) → Quiet B M →
    ∃ M', (∀ v ∈ M', Avail add B S v) ∧ Quiet B M' ∧ (∀ y, query B M' y = xor (B u y) (query B M y)) ∧
      (∀ z, B z u = false → (∀ v ∈ M, B z v = false) → ∀ v ∈ M', B z v = false)
  | [], u, hu, _, _ => ⟨[u], by simpa using hu, by simp [Quiet], by simp [query], by simp⟩
  | m :: s, u, hu, hM, hQ => by
    have hs : ∀ v ∈ s, Avail add B S v := fun v h => hM v (List.mem_cons_of_mem _ h)
    cases hum : B u m
    · obtain ⟨M', a1, a2, a3, a4⟩ := insert L S s u hu hs hQ.2
      refine ⟨m :: M', ?_, ⟨?_, a2⟩, ?_, ?_⟩
      · intro v hv; rcases List.mem_cons.mp hv with rfl | hv
        · exact hM _ (List.mem_cons_self)
        · exact a1 v hv
      · exact a4 m (by rw [L.sym]; exact hum) hQ.1
      · intro y; simp only [query, a3]; cases B m y <;> cases B u y <;> cases query B s y <;> rfl
      · intro z hz hzM v hv; rcases List.mem_cons.mp hv with rfl | hv
        · exact hzM _ (List.mem_cons_self)
        · exact a4 z hz (fun v h => hzM v (List.mem_cons_of_mem _ h)) v hv
    · obtain ⟨wu, su, eu⟩ := hu
      obtain ⟨wm, sm, em⟩ := hM m (List.mem_cons_self)
      have hav : Avail add B S (add u m) := ⟨wu ++ (wm ++ wu), by
          intro i hi; simp only [List.mem_append] at hi
          rcases hi with h | h | h
          · exact su i h
          · exact sm i h
          · exact su i h,
        by intro y; rw [act_append, act_append, eu, em, eu]; exact conj L u m hum y⟩
      obtain ⟨M', a1, a2, a3, a4⟩ := insert L S s (add u m) hav hs hQ.2
      refine ⟨M', a1, a2, ?_, ?_⟩
      · intro y; rw [a3, L.addL]; simp only [query]; cases B m y <;> cases B u y <;> cases query B s y <;> rfl
      · intro z hz hzM
        exact a4 z (by rw [L.addR, hz, hzM m (List.mem_cons_self)]; rfl) (fun v h => hzM v (List.mem_cons_of_mem _ h))

/-- mutually silent actors each add themselves or not, and none disturbs the next -/
theorem quiet_word (L : Laws add zero B) (S : V → Prop) : ∀ M : List V, (∀ v ∈ M, Avail add B S v) → Quiet B M →
    ∃ w : List V, (∀ i ∈ w, S i) ∧ ∀ x, (∀ y, (∀ v ∈ M, B v y = B v x) → B x (act add B w y) = xor (B x y) (query B M x))
  | [], _, _ => ⟨[], by simp, by intro x y _; simp [act, query]⟩
  | m :: s, hM, hQ => by
    obtain ⟨wm, sm, em⟩ := hM m (List.mem_cons_self)
    obtain ⟨w, sw, ew⟩ := quiet_word L S s (fun v h => hM v (List.mem_cons_of_mem _ h)) hQ.2
    refine ⟨wm ++ w, ?_, ?_⟩
    · intro i hi; rcases List.mem_append.mp hi with h | h
      · exact sm i h
      · exact sw i h
    · intro x y hy
      have hm := hy m (List.mem_cons_self)
      rw [act_append, em, ew x]
      · unfold turn; cases h : B m y
        · rw [hm] at h; simp [query, h]
        · rw [hm] at h; simp [query, h, L.addR, L.sym x m]
      · intro v hv
        have e : B v m = false := by rw [L.sym]; exact hQ.1 v hv
        have e2 := hy v (List.mem_cons_of_mem _ hv)
        unfold turn; split
        · rw [L.addR, e, e2]; simp
        · exact e2

theorem quiet_of_leaves (L : Laws add zero B) (S : V → Prop) : ∀ s : List V, (∀ i ∈ s, S i) →
    ∃ M, (∀ v ∈ M, Avail add B S v) ∧ Quiet B M ∧ ∀ y, query B M y = query B s y
  | [], _ => ⟨[], by simp, trivial, fun _ => rfl⟩
  | a :: s, hs => by
    obtain ⟨M, a1, a2, a3⟩ := quiet_of_leaves L S s (fun i h => hs i (List.mem_cons_of_mem _ h))
    obtain ⟨M', b1, b2, b3, _⟩ := insert L S M a ⟨[a], by simpa using hs a (List.mem_cons_self), fun _ => rfl⟩ a1 a2
    exact ⟨M', b1, b2, fun y => by rw [b3, a3]; rfl⟩

/-- **Every query of F4 is a trace of turns by start items, read by "is y other to what the trace makes of it?"** -/
theorem every_query_is_a_trace (L : Laws add zero B) (S : V → Prop) (s : List V) (hs : ∀ i ∈ s, S i) :
    ∃ h : List V, (∀ i ∈ h, S i) ∧ ∀ y, Q add B h y = query B s y := by
  obtain ⟨M, a1, a2, a3⟩ := quiet_of_leaves L S s hs
  obtain ⟨w, sw, ew⟩ := quiet_word L S M a1 a2
  exact ⟨w, sw, fun y => by unfold Q; rw [ew y y (fun _ _ => rfl), L.silent, a3]; simp⟩

/-- for two silent items the trace is just "a, then c" -/
theorem silent_pair_is_a_then_c (L : Laws add zero B) (a c : V) (h : B a c = false) (y : V) :
    Q add B [a, c] y = query B [a, c] y := by
  have hc : B c a = false := by rw [L.sym]; exact h
  unfold Q; simp only [act, turn, query]
  by_cases p : B a y = true <;> by_cases q : B c y = true <;> simp [p, q, L.addR, L.silent, hc, L.sym y a, L.sym y c]
/-- "nothing" is the empty trace -/
theorem nothing_is_empty (L : Laws add zero B) (y : V) : Q add B [] y = false := L.silent y

/-- **Under a law that performs every turn by a start item and keeps the results, every query is enacted in this sense:**
every present y has a present y' (y taken through the trace), and y is other to y' exactly when the query says yes. -/
theorem under_a_law_that_performs_everything (L : Laws add zero B) (S X : V → Prop) (closed : ∀ a y, S a → X y → X (turn add B a y))
    (s : List V) (hs : ∀ i ∈ s, S i) : ∃ h : List V, ∀ y, X y → X (act add B h y) ∧ B y (act add B h y) = query B s y := by
  obtain ⟨h, sh, e⟩ := every_query_is_a_trace L S s hs
  refine ⟨h, fun y hy => ⟨?_, e y⟩⟩
  clear e
  induction h generalizing y with
  | nil => exact hy
  | cons a w ih => exact ih (fun i hi => sh i (List.mem_cons_of_mem _ hi)) _ (closed a y (sh a (List.mem_cons_self)) hy)

/-- **If a query may act once, it makes itself present in two acts**: s turns y, then y turns the result. -/
theorem query_acts_once (L : Laws add zero B) (s y : V) (h : B s y = true) : turn add B y (turn add B s y) = s := by
  unfold turn; rw [ite_eq_left h, ite_eq_left (by rw [L.addR, L.silent, L.sym, h]; rfl), L.comm y s, L.back]

/-- **"Nothing" is never made by a positive act**: no parity and no independence needed. -/
theorem nothing_never (L : Laws add zero B) (a x : V) (h : B a x = true) : turn add B a x ≠ zero := by
  unfold turn; rw [ite_eq_left h]; intro e
  have : x = a := by have := L.back x a; rw [e, L.comm, L.zer] at this; exact this.symm
  rw [this, L.silent] at h; cases h
end TraceReading
#print axioms TraceReading.every_query_is_a_trace
#print axioms TraceReading.silent_pair_is_a_then_c
#print axioms TraceReading.under_a_law_that_performs_everything
#print axioms TraceReading.query_acts_once
#print axioms TraceReading.nothing_never
