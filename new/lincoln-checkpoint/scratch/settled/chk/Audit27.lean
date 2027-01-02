/-
Audit27.lean -- audit of NOW.md and of step 176 (round 27). Lean 4.15.0, core only. No `sorry`. Imports Now176, When.
1. `only_two_gives_the_least`  no beat, no moment. A rule says at which stock of things u with v may go. If it looks at the two only (their being there, and nothing else that is or is not there), then what has to be there before [u, v] is just:
                               the start, u, v, and what went into them. So "only those two" by itself gives the least order.
   `a_barrier_looks_further`   a beat that begins only when the one before is all done looks at more than the two.
2. `waits_for_nothing_else`    "nothing waits", said without a moment: whatever is before [u, v] is u, v, or before one of them. The one order that does this is "went into the making of".
   `no_line`, `rounds_wait`    no order that puts [x, y] and [y, x] one before the other does it; nor does "less deep", taken as an order.
3. `nameless_both`             size and depth are both nameless, and both read how a thing was made.
4. `either_side`               the order of writing (F13, D3) does not order two others: both [a, b] and [b, a] are made.
-/
import Now176
import When
namespace Audit27
open OnlyThoseTwo Thing Now
variable {M : Type} (F : Frame M)
/-! ## 1. Only those two, with no moment -/
/-- a stock of things that can be there: the start, and with each made thing its makers -/
def Stock (S : Rec M) (H : Thing M → Prop) : Prop := (∀ c ∈ S, H c) ∧ ∀ u v, H (made u v) → H u ∧ H v
theorem Stock.down {S : Rec M} {H : Thing M → Prop} (s : Stock S H) {d c : Thing M} (h : Order.In d c) : H c → H d := by
  induction h with
  | left => exact fun h => (s.2 _ _ h).1
  | right => exact fun h => (s.2 _ _ h).2
  | goL _ ih => exact fun h => ih (s.2 _ _ h).1
  | goR _ ih => exact fun h => ih (s.2 _ _ h).2
/-- `May H u v`: with the things of H there, and no others, u with v may go. It looks at the two only: once both are there, no other thing that is there or missing makes a difference.
Then d has to be there before u with v can go exactly when d is a start item, or u, or v, or went into one of them. -/
theorem only_two_gives_the_least {S : Rec M} (May : (Thing M → Prop) → Thing M → Thing M → Prop)
    (two : ∀ H H' u v, Stock S H → Stock S H' → H u → H v → H' u → H' v → May H u v → May H' u v) {u v : Thing M} (goes : ∃ H, Stock S H ∧ H u ∧ H v ∧ May H u v) (d : Thing M) :
    (∀ H, Stock S H → H u → H v → May H u v → H d) ↔ d ∈ S ∨ d = u ∨ d = v ∨ Order.In d u ∨ Order.In d v ∨ ∃ c ∈ S, Order.In d c := by
  constructor
  · intro all
    obtain ⟨H, sH, hu, hv, m⟩ := goes
    let H0 : Thing M → Prop := fun d => d ∈ S ∨ d = u ∨ d = v ∨ Order.In d u ∨ Order.In d v ∨ ∃ c ∈ S, Order.In d c
    have s0 : Stock S H0 := by
      refine ⟨fun c h => .inl h, fun p q h => ?_⟩
      have go : ∀ r, Order.In r (made p q) → H0 r := fun r k => by
        rcases h with h | h | h | h | h | ⟨c, hc, h⟩
        · exact .inr (.inr (.inr (.inr (.inr ⟨_, h, k⟩))))
        · exact .inr (.inr (.inr (.inl (h ▸ k))))
        · exact .inr (.inr (.inr (.inr (.inl (h ▸ k)))))
        · exact .inr (.inr (.inr (.inl (Now176.in_trans k h))))
        · exact .inr (.inr (.inr (.inr (.inl (Now176.in_trans k h)))))
        · exact .inr (.inr (.inr (.inr (.inr ⟨c, hc, Now176.in_trans k h⟩))))
      exact ⟨go _ .left, go _ .right⟩
    exact all H0 s0 (.inr (.inl rfl)) (.inr (.inr (.inl rfl))) (two H H0 u v sH s0 hu hv (.inr (.inl rfl)) (.inr (.inr (.inl rfl))) m)
  · intro h H s hu hv _
    rcases h with h | h | h | h | h | ⟨c, hc, h⟩
    · exact s.1 d h
    · exact h ▸ hu
    · exact h ▸ hv
    · exact s.down h hu
    · exact s.down h hv
    · exact s.down h (s.1 c hc)
/-- the rule of a barrier: u with v goes only when all that is less deep than [u, v] is there -/
def Barrier (S : Rec M) (H : Thing M → Prop) (u v : Thing M) : Prop := ∀ c, From F S c → depth c < depth (made u v) → H c
/-- **A barrier looks further than the two.** x and [y, x] are there in both stocks. In one x with [y, x] may go, in the other it must wait: for [x, y]. -/
theorem a_barrier_looks_further : ∃ H H' : Thing (Fin 4) → Prop, Stock [x, y] H ∧ Stock [x, y] H' ∧ H x ∧ H (made y x) ∧ H' x ∧ H' (made y x) ∧ Barrier one [x, y] H x (made y x) ∧ ¬ Barrier one [x, y] H' x (made y x) := by
  have st : ∀ c ∈ [x, y], ∃ m i, c = start m i := fun c h => by
    rcases List.mem_cons.1 h with h | h
    · exact ⟨_, _, h⟩
    · exact ⟨_, _, List.mem_singleton.1 h⟩
  have fx : From one [x, y] x := .there (.head _)
  have fy : From one [x, y] y := .there (.tail _ (.head _))
  refine ⟨fun c => From one [x, y] c, fun c => c = x ∨ c = y ∨ c = made y x, ⟨fun c h => .there h, fun u v h => Order.from_makers one st h⟩, ⟨fun c h => ?_, fun u v h => ?_⟩, fx, .made fy fx (by decide), .inl rfl, .inr (.inr rfl), fun c h _ => h, fun h => ?_⟩
  · rcases List.mem_cons.1 h with h | h
    · exact .inl h
    · exact .inr (.inl (List.mem_singleton.1 h))
  · rcases h with h | h | h
    · cases h
    · cases h
    · injection h with e1 e2; exact ⟨.inr (.inl e1), .inl e2⟩
  · rcases h (made x y) (.made fx fy (by decide)) (by decide) with h | h | h
    · cases h
    · cases h
    · injection h with h _; injection h with h _; exact absurd h (by decide)
/-! ## 2. "Nothing waits", with no moment -/
/-- **A thing waits for nothing but its two makers.** Whatever is before [u, v] is u, or v, or before one of them; nothing is before a start item. The one order that does this is "went into the making of". -/
theorem waits_for_nothing_else {lt : Thing M → Thing M → Prop} (first : ∀ d m i, ¬ lt d (start m i)) (mk : ∀ u v, lt u (made u v) ∧ lt v (made u v)) (up : ∀ d u v, lt d u ∨ lt d v → lt d (made u v))
    (none : ∀ d u v, lt d (made u v) → d = u ∨ d = v ∨ lt d u ∨ lt d v) : ∀ c d, lt d c ↔ Order.In d c := by
  intro c; induction c with
  | start m i => exact fun d => ⟨fun h => absurd h (first d m i), fun h => by cases h⟩
  | made u v iu iv =>
    intro d; constructor
    · intro h; rcases none d u v h with h | h | h | h
      · exact h ▸ .left
      · exact h ▸ .right
      · exact .goL ((iu d).1 h)
      · exact .goR ((iv d).1 h)
    · intro h; cases h with
      | left => exact (mk _ _).1
      | right => exact (mk _ _).2
      | goL h => exact up d u v (.inl ((iu d).2 h))
      | goR h => exact up d u v (.inr ((iv d).2 h))
/-- **No line does it.** If a thing waits for nothing but its makers, [x, y] and [y, x] are not one before the other. So where acts stand in a line, one by one, something waits. -/
theorem no_line {lt : Thing M → Thing M → Prop} (first : ∀ d m i, ¬ lt d (start m i)) (none : ∀ d u v, lt d (made u v) → d = u ∨ d = v ∨ lt d u ∨ lt d v) (m n : M) (i j : Nat) :
    ¬ lt (made (start m i) (start n j)) (made (start n j) (start m i)) := fun h => by
  rcases none _ _ _ h with h | h | h | h
  · cases h
  · cases h
  · exact first _ _ _ h
  · exact first _ _ _ h
/-- **Nor does "less deep".** [x, y] is less deep than [x, [y, x]], and is no maker of it, nor less deep than one. -/
theorem rounds_wait : let d : Thing (Fin 4) := made x y; let v : Thing (Fin 4) := made y x
    depth d < depth (made x v) ∧ ¬ (d = x ∨ d = v ∨ depth d < depth x ∨ depth d < depth v) := by
  refine ⟨by decide, fun h => ?_⟩
  rcases h with h | h | h | h
  · cases h
  · injection h with h _; injection h with h _; exact absurd h (by decide)
  · exact absurd h (by decide)
  · exact absurd h (by decide)
/-! ## 3. Size and depth -/
/-- both are nameless: no shared turn changes them -/
theorem nameless_both (a : M) : ∀ c : Thing M, Now176.size (turnT F a c) = Now176.size c ∧ depth (turnT F a c) = depth c
  | start _ _ => ⟨rfl, rfl⟩
  | made u v => by obtain ⟨a1, a2⟩ := nameless_both a u; obtain ⟨b1, b2⟩ := nameless_both a v; exact ⟨by simp only [turnT, Now176.size, a1, b1], by simp only [turnT, depth, a2, b2]⟩
/-- both read how a thing was made: x and [[x, y], y] mean the same, and have another size and another depth -/
theorem both_read_making : mean one x = mean one (made (made x y) y) ∧ Now176.size x ≠ Now176.size (made (made x y) y) ∧ depth x ≠ depth (made (made x y) y) := by decide
/-- on the clock of sizes something waits: [[x, y], [x, [x, y]]] has size 5 and its larger maker size 3 -/
theorem size_waits : Now176.size (made (made x y) (made x (made x y))) = 5 ∧ Now176.size (made x y) = 2 ∧ Now176.size (made x (made x y)) = 3 := by decide
/-! ## 4. The order of writing -/
theorem either_side {S : Rec M} {a b : Thing M} (ha : From F S a) (hb : From F S b) (o : F.B (mean F a) (mean F b) = true) : From F S (made a b) ∧ From F S (made b a) :=
  ⟨.made ha hb o, .made hb ha (by rw [F.symm]; exact o)⟩
end Audit27
#print axioms Audit27.only_two_gives_the_least
#print axioms Audit27.a_barrier_looks_further
#print axioms Audit27.waits_for_nothing_else
#print axioms Audit27.no_line
#print axioms Audit27.rounds_wait
#print axioms Audit27.nameless_both
#print axioms Audit27.both_read_making
#print axioms Audit27.size_waits
