import Mathlib.Algebra.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Analysis.Normed.Group.InfiniteSum
import Mathlib.Topology.Instances.Real
import Mathlib.Tactic
/-! # How readily two things are compared: if the odds look at the comparisons only, they are even. Lean 4.15.0, Mathlib. Agent-written, Dec 30, 2026. (CHAIN step 146)
Steps 132, 138, 140 and 144 supply that every ready comparison is as likely as any other. Billy, Dec 29, asked "Should whether two things get compared depend only on those two things?":
"Yes, only those two". `OnlyThoseTwo.lean` (Maldacena session) draws what follows for whether. Here the same premises for how readily. The first part (Frame, turn, Thing, spread) is that file's.
1. `one_amount`: let each comparison have an amount, of any sort at all. If it looks at the two only, reads what they mean and names nothing, it is one and the same for any two others, in
   every record.
2. `even_odds`: weaker: only the odds between two comparisons are asked to look at these comparisons only. Then all odds between comparisons of two others are 1.
3. `equal_chance`: so every ready comparison has the chance 1 / (how many are ready).
4. Each premise is needed: `an_order_favoured`, `start_items_favoured`, `the_rare_favoured`.
5. A start with no end (step 154): `still_endless`, `no_next`, and `no_place_alike`: no chance picks a next act there without favouring a place. -/
namespace HowReadily
/-- a comparison: symmetric, silent to itself, additive -/
structure Frame (M : Type) where
  add : M → M → M
  B : M → M → Bool
  comm : ∀ m n, add m n = add n m
  assoc : ∀ m n k, add (add m n) k = add m (add n k)
  back : ∀ m n, add (add m n) n = m
  B_add : ∀ a m n, B a (add m n) = (B a m != B a n)
  self : ∀ a, B a a = false
  symm : ∀ a b, B a b = B b a
variable {M : Type} (F : Frame M)
def turn (a m : M) : M := if F.B a m then F.add m a else m
theorem turn_one {a m : M} (h : F.B a m = true) : turn F a m = F.add m a := if_pos h
theorem turn_zero {a m : M} (h : F.B a m = false) : turn F a m = m := if_neg (by rw [h]; decide)
theorem B_add' (a b m : M) : F.B (F.add a b) m = (F.B a m != F.B b m) := by rw [F.symm, F.B_add, F.symm m a, F.symm m b]
/-- a turn is additive -/
theorem turn_add (a m n : M) : turn F a (F.add m n) = F.add (turn F a m) (turn F a n) := by
  have swap : ∀ m n k, F.add (F.add m n) k = F.add (F.add m k) n := fun m n k => by rw [F.assoc, F.comm n k, ← F.assoc]
  cases h : F.B a m <;> cases k : F.B a n
  · rw [turn_zero F h, turn_zero F k, turn_zero F (by rw [F.B_add, h, k]; rfl)]
  · rw [turn_zero F h, turn_one F k, turn_one F (by rw [F.B_add, h, k]; rfl), F.assoc]
  · rw [turn_one F h, turn_zero F k, turn_one F (by rw [F.B_add, h, k]; rfl), swap]
  · rw [turn_one F h, turn_one F k, turn_zero F (by rw [F.B_add, h, k]; rfl), ← F.assoc, swap m a n, F.back]

inductive Thing (M : Type) | start (m : M) (i : Nat) | made (u v : Thing M)
open Thing
def mean : Thing M → M | start m _ => m | made u v => F.add (mean u) (mean v)
/-- the turn, on every start item of a thing -/
def turnT (a : M) : Thing M → Thing M | start m i => start (turn F a m) i | made u v => made (turnT a u) (turnT a v)
theorem mean_turnT (a : M) : ∀ t, mean F (turnT F a t) = turn F a (mean F t)
  | start _ _ => rfl
  | made u v => by simp only [turnT, mean, mean_turnT a u, mean_turnT a v, turn_add]
abbrev Rec (M : Type) := List (Thing M)
/-- shared turns carry any two others to any other two -/
theorem spread (P : M → M → Prop) (step : ∀ a m n, P m n → P (turn F a m) (turn F a n)) {m n m' n' : M} (h : F.B m n = true) (h' : F.B m' n' = true)
    (p : P m n) : P m' n' := by
  have move : ∀ m m', F.B m m' = true → turn F (F.add m m') m = m' := fun m m' h => by
    rw [turn_one F (by rw [B_add', F.self, F.symm, h]; rfl), F.comm m m', F.comm m, F.back]
  -- the first of the two, along one other
  have first : ∀ m m' n, F.B m m' = true → F.B m n = true → P m n → ∃ k, F.B m' k = true ∧ P m' k := by
    intro m m' n h k p
    have q := step (F.add m m') m n p; rw [move m m' h] at q
    refine ⟨_, ?_, q⟩
    cases e : F.B m' n with
    | true => rw [turn_zero F (by rw [B_add', k, e]; rfl)]; exact e
    | false => rw [turn_one F (by rw [B_add', k, e]; rfl), F.B_add, F.B_add, e, F.symm, h, F.self]; rfl
  have via : ∃ k, F.B m' k = true ∧ P m' k := by
    cases z : F.B m m' with
    | true => exact first m m' n z h p
    | false =>
      have ⟨w, w1, w2⟩ : ∃ w, F.B m w = true ∧ F.B w m' = true := by
        cases e : F.B n m' with
        | true => exact ⟨n, h, e⟩
        | false => cases e' : F.B m n' with
          | true => exact ⟨n', e', by rw [F.symm]; exact h'⟩
          | false => exact ⟨F.add n n', by rw [F.B_add, h, e']; rfl, by rw [B_add', e, F.symm, h']; rfl⟩
      obtain ⟨k, k1, k2⟩ := first m w n w1 h p
      exact first w m' k w2 k1 k2
  -- the second, with the first held
  have second : ∀ k, F.B m' k = true → F.B k n' = true → P m' k → P m' n' := by
    intro k k1 k2 q
    have := step (F.add k n') m' k q
    rwa [move k n' k2, turn_zero F (by rw [B_add', F.symm, k1, F.symm, h']; rfl)] at this
  obtain ⟨k, k1, q⟩ := via
  cases e : F.B k n' with
  | true => exact second k k1 e q
  | false =>
    have := step m' m' k q
    rw [turn_zero F (F.self m'), turn_one F k1] at this
    exact second _ (by rw [F.B_add, k1, F.self]; rfl) (by rw [B_add', e, h']; rfl) this
/-! ## 1. Amounts -/
section Amounts
variable {α : Type}
/-- how readily u is compared with v in the record R: an amount of any sort -/
abbrev Readily (M α : Type) := Rec M → Thing M → Thing M → α
def OnlyTwo (w : Readily M α) : Prop := ∀ R T u v, w R u v = w T u v
def ByMeaning (w : Readily M α) : Prop := ∀ R u v u' v', mean F u = mean F u' → mean F v = mean F v' → w R u v = w R u' v'
def NoNames (w : Readily M α) : Prop := ∀ a R u v, w (R.map (turnT F a)) (turnT F a u) (turnT F a v) = w R u v
/-- **1. One amount for any two others,** in every record. -/
theorem one_amount {w : Readily M α} (two : OnlyTwo w) (mg : ByMeaning F w) (nn : NoNames F w) {R R' : Rec M} {u v u' v' : Thing M}
    (o : F.B (mean F u) (mean F v) = true) (o' : F.B (mean F u') (mean F v') = true) : w R' u' v' = w R u v := by
  have : (fun m n => w R (start m 0) (start n 0) = w R u v) (mean F u') (mean F v') := by
    refine spread F (fun m n => w R (start m 0) (start n 0) = w R u v) (fun a m n p => ?_) o o' (mg R _ _ _ _ rfl rfl)
    rw [← p, ← nn a R (start m 0) (start n 0)]; exact two _ _ _ _
  rw [two R' R, ← this]; exact mg R _ _ _ _ rfl rfl
end Amounts
/-! ## 2. Odds -/
/-- a comparison: u with v, in this order -/
abbrev Act (M : Type) := Thing M × Thing M
def Others (p : Act M) : Prop := F.B (mean F p.1) (mean F p.2) = true
def turnA (a : M) (p : Act M) : Act M := (turnT F a p.1, turnT F a p.2)
/-- the odds of one comparison against another. They look at these comparisons only: no record is named. -/
structure Odds (O : Act M → Act M → ℝ) : Prop where
  pos : ∀ p q, Others F p → Others F q → 0 < O p q
  chain : ∀ p q r, Others F p → Others F q → Others F r → O p q * O q r = O p r
  meaning : ∀ p q p' q' : Act M, mean F p.1 = mean F p'.1 → mean F p.2 = mean F p'.2 → mean F q.1 = mean F q'.1 → mean F q.2 = mean F q'.2 → O p q = O p' q'
  noNames : ∀ a p q, O (turnA F a p) (turnA F a q) = O p q
theorem turn_turn (a m : M) : turn F a (turn F a m) = m := by
  cases h : F.B a m with
  | false => rw [turn_zero F h, turn_zero F h]
  | true => rw [turn_one F h, turn_one F (by rw [F.B_add, h, F.self]; rfl), F.back]
theorem others_turn (a : M) (p : Act M) (o : Others F p) : Others F (turnA F a p) := by
  unfold Others turnA at *; simp only [mean_turnT]
  have R : ∀ m n k, F.B (F.add m n) k = (F.B m k != F.B n k) := B_add' F
  cases h : F.B a (mean F p.1) <;> cases k : F.B a (mean F p.2)
  · rw [turn_zero F h, turn_zero F k]; exact o
  · rw [turn_zero F h, turn_one F k, F.B_add, o, F.symm, h]; rfl
  · rw [turn_one F h, turn_zero F k, R, o, k]; rfl
  · rw [turn_one F h, turn_one F k, F.B_add, R, R, o, k, F.self, F.symm _ a, h]; rfl
/-- a comparison and its turned one are even: going there and going back is the same -/
theorem even_turn {O : Act M → Act M → ℝ} (h : Odds F O) (a : M) (p : Act M) (o : Others F p) : O p (turnA F a p) = 1 := by
  have o' := others_turn F a p o
  have back : O (turnA F a p) p = O p (turnA F a p) := by
    rw [← h.noNames a p (turnA F a p)]
    exact h.meaning _ _ _ _ rfl rfl (by show _ = mean F (turnT F a (turnT F a p.1)); rw [mean_turnT, mean_turnT, turn_turn]) (by show _ = mean F (turnT F a (turnT F a p.2)); rw [mean_turnT, mean_turnT, turn_turn])
  have one : O p p = 1 := by have := h.chain p p p o o o; have q := h.pos p p o o; nlinarith [mul_self_eq_mul_self_iff.1 (by rw [this] : O p p * O p p = O p p * O p p), mul_right_cancel₀ q.ne' (by rw [this, one_mul] : O p p * O p p = 1 * O p p)]
  have sq := h.chain p (turnA F a p) p o o' o; rw [back, one] at sq
  have q := h.pos p _ o o'; nlinarith [mul_self_nonneg (O p (turnA F a p) - 1)]
/-- **2. All odds are even,** between any two comparisons of two others. -/
theorem even_odds {O : Act M → Act M → ℝ} (h : Odds F O) (p q : Act M) (op : Others F p) (oq : Others F q) : O p q = 1 := by
  let s : M → M → Act M := fun m n => (start m 0, start n 0)
  have one : O p p = 1 := by have := h.chain p p p op op op; exact mul_right_cancel₀ (h.pos p p op op).ne' (by rw [this, one_mul])
  have : (fun m n => F.B m n = true ∧ O p (s m n) = 1) (mean F q.1) (mean F q.2) := by
    refine spread F (fun m n => F.B m n = true ∧ O p (s m n) = 1) (fun a m n ⟨o, e⟩ => ?_) op oq ⟨op, by rw [← one]; exact h.meaning _ _ _ _ rfl rfl rfl rfl⟩
    have t := even_turn F h a (s m n) o
    have o' := others_turn F a (s m n) o
    exact ⟨o', by have := h.chain p (s m n) (turnA F a (s m n)) op o o'; rw [e, t, mul_one] at this; exact this.symm⟩
  rw [← this.2]; exact h.meaning _ _ _ _ rfl rfl rfl rfl
/-- **3. Equal chance.** Let P say how likely each ready comparison is in one record, and let the odds between any two of them be O. Then all are equally likely. -/
theorem equal_chance {O : Act M → Act M → ℝ} (h : Odds F O) (ready : Finset (Act M)) (o : ∀ p ∈ ready, Others F p) (P : Act M → ℝ) (sum : ∑ p ∈ ready, P p = 1)
    (odds : ∀ p ∈ ready, ∀ q ∈ ready, P p = O p q * P q) : ∀ p ∈ ready, P p = 1 / ready.card := by
  intro p hp
  have : ∑ q ∈ ready, P q = ready.card * P p := by
    rw [Finset.sum_congr rfl fun q hq => by rw [odds q hq p hp, even_odds F h q p (o q hq) (o p hp), one_mul], Finset.sum_const, nsmul_eq_mul]
  have c : (ready.card : ℝ) ≠ 0 := Nat.cast_ne_zero.2 (Finset.card_ne_zero_of_mem hp)
  rw [sum] at this; field_simp; linarith
/-! ## 4. Each premise is needed. One pair: x = (1,0), y = (0,1). -/
def pair : Frame (Bool × Bool) where
  add m n := (xor m.1 n.1, xor m.2 n.2)
  B m n := xor (m.1 && n.2) (m.2 && n.1)
  comm := by decide
  assoc := by decide
  back := by decide
  B_add := by decide
  self := by decide
  symm := by decide
def depth {M : Type} : Thing M → ℕ | start _ _ => 0 | made u v => depth u + depth v + 1
/-- without "names nothing": x with y three times as readily as y with x -/
theorem an_order_favoured : ∃ w : Readily (Bool × Bool) ℕ, OnlyTwo w ∧ ByMeaning pair w ∧ (∀ R u v, 0 < w R u v) ∧ w [] (start (true, false) 0) (start (false, true) 0) ≠ w [] (start (false, true) 0) (start (true, false) 0) :=
  ⟨fun _ u v => if mean pair u = (true, false) ∧ mean pair v = (false, true) then 3 else 1, fun _ _ _ _ => rfl, fun _ u v u' v' h k => by simp only [h, k], fun _ _ _ => by dsimp only; split_ifs <;> decide, by decide⟩
/-- without "reads what they mean": things made late are compared more readily than start items -/
theorem start_items_favoured : ∃ w : Readily (Bool × Bool) ℕ, OnlyTwo w ∧ NoNames pair w ∧ (∀ R u v, 0 < w R u v) ∧
    w [] (start (true, false) 0) (start (false, true) 0) ≠ w [] (start (true, false) 0) (made (start (true, false) 0) (start (false, true) 0)) := by
  have d : ∀ a (t : Thing (Bool × Bool)), depth (turnT pair a t) = depth t := by
    intro a t; induction t with
    | start => rfl
    | made u v iu iv => show depth _ + depth _ + 1 = _; rw [iu, iv]; rfl
  exact ⟨fun _ u v => depth u + depth v + 1, fun _ _ _ _ => rfl, fun a _ u v => by simp only [d], fun _ _ _ => Nat.succ_pos _, by decide⟩
/-- without "looks at the two only": what makes a rare meaning goes more readily, or less, by how many things there are of it -/
theorem the_rare_favoured : ∃ w : Readily (Bool × Bool) ℕ, ByMeaning pair w ∧ NoNames pair w ∧ (∀ R u v, 0 < w R u v) ∧
    w [start (true, false) 0, start (false, true) 0] (start (true, false) 0) (start (false, true) 0) ≠
      w [start (true, false) 0, start (false, true) 0, start (true, true) 0] (start (true, false) 0) (start (false, true) 0) := by
  have inj : ∀ a m n : Bool × Bool, (turn pair a m = turn pair a n) ↔ m = n := by decide
  refine ⟨fun R u v => (R.filter fun t => decide (mean pair t = pair.add (mean pair u) (mean pair v))).length + 1, fun _ _ _ _ _ h k => by simp only [h, k], fun a R u v => ?_, fun _ _ _ => Nat.succ_pos _, by decide⟩
  simp only [mean_turnT, ← turn_add, List.filter_map, List.length_map, Function.comp_def, inj]
/-! ## 5. A start with no end has no next act (CHAIN step 154) -/
section Endless
/-- what is ready in a record that may be endless -/
def readyIn (R : Set (Thing M)) : Set (Act M) := {p | p.1 ∈ R ∧ p.2 ∈ R ∧ Others F p ∧ made p.1 p.2 ∉ R}
/-- **5a.** If endlessly many comparisons are ready at the start, endlessly many are ready after any finite number of acts. -/
theorem still_endless {S : Set (Thing M)} (st : ∀ t ∈ S, ∀ u v, t ≠ made u v) (inf : (readyIn F S).Infinite) {D : Set (Thing M)} (fin : D.Finite) : (readyIn F (S ∪ D)).Infinite := by
  have inj : Function.Injective fun p : Act M => made p.1 p.2 := fun p q h => by injection h with h1 h2; exact Prod.ext h1 h2
  have f : {p : Act M | made p.1 p.2 ∈ D}.Finite := fin.preimage inj.injOn
  refine (inf.diff f).mono ?_
  rintro p ⟨⟨h1, h2, h3, _⟩, h5⟩
  exact ⟨Or.inl h1, Or.inl h2, h3, fun h => h.elim (fun q => st _ q _ _ rfl) h5⟩
/-- **5b. No next act.** Let endlessly many comparisons be ready, and let the odds look at the two comparisons only. Then no chance picks one of them: the chances cannot add up to 1. -/
theorem no_next {O : Act M → Act M → ℝ} (h : Odds F O) {ready : Set (Act M)} (inf : ready.Infinite) (o : ∀ p ∈ ready, Others F p) (P : Act M → ℝ)
    (odds : ∀ p ∈ ready, ∀ q ∈ ready, P p = O p q * P q) : ¬ HasSum (fun p : ready => P p) 1 := by
  intro s
  haveI : Infinite ready := inf.to_subtype
  obtain ⟨q, hq⟩ := inf.nonempty
  have e : (fun p : ready => P p) = fun _ => P q := by
    funext p; rw [odds p p.2 q hq, even_odds F h p q (o p p.2) (o q hq), one_mul]
  rw [e] at s
  have z : P q = 0 := (summable_const_iff _).1 s.summable
  rw [z] at s; exact one_ne_zero (s.unique hasSum_zero)
end Endless
/-- **5c. No chance is the same in every place.** Here nothing is asked of the odds but this: let g move the acts to other places, so that no act comes back to itself, however often it is moved.
Then no chance that adds up to 1 is unchanged by g. So on a start that has no end and is alike in every place, any chance of the next act favours some place. -/
theorem no_place_alike {A : Type*} (g : A → A) (inj : Function.Injective g) (away : ∀ p n, 0 < n → g^[n] p ≠ p) (P : A → ℝ) (alike : ∀ p, P (g p) = P p) : ¬ HasSum P 1 := by
  intro s
  have z : ∀ p, P p = 0 := by
    intro p
    have orb : ∀ n, P (g^[n] p) = P p := fun n => by induction n with
      | zero => rfl
      | succ n ih => rw [Function.iterate_succ_apply', alike, ih]
    have i : Function.Injective fun n : ℕ => g^[n] p := by
      have key : ∀ m k, g^[m + k] p = g^[m] p → k = 0 := fun m k e => by
        by_contra k0; rw [Function.iterate_add_apply] at e
        exact away p k (Nat.pos_of_ne_zero k0) (inj.iterate m e)
      intro m n e
      rcases le_total m n with l | l
      · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le l; rw [key m k e.symm, add_zero]
      · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le l; rw [key n k e, add_zero]
    have t := s.summable.comp_injective i
    have : (P ∘ fun n : ℕ => g^[n] p) = fun _ => P p := funext orb
    rw [this] at t; exact (summable_const_iff _).1 t
  rw [show P = fun _ => 0 from funext z] at s; exact one_ne_zero (s.unique hasSum_zero)
end HowReadily
#print axioms HowReadily.one_amount
#print axioms HowReadily.even_odds
#print axioms HowReadily.equal_chance
#print axioms HowReadily.an_order_favoured
#print axioms HowReadily.start_items_favoured
#print axioms HowReadily.the_rare_favoured
#print axioms HowReadily.still_endless
#print axioms HowReadily.no_next
#print axioms HowReadily.no_place_alike
