import Mathlib
/-! # Which count is time? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 30, 2026.
The first lines are copied from `Growth.lean`. -/
open Finset
namespace Clock
variable {S V : Type*} [AddCommGroup V] [Module (ZMod 2) V] {B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2} {m : S → V}
/-- a derivation (F13), as in `Speed.lean` -/
inductive D (S : Type*) | item : S → D S | fire : D S → D S → D S
def mean (m : S → V) : D S → V | .item s => m s | .fire u v => mean m u + mean m v
def Made (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (m : S → V) : D S → Prop | .item _ => True | .fire u v => Made B m u ∧ Made B m v ∧ B (mean m u) (mean m v) = 1
def depth : D S → ℕ | .item _ => 0 | .fire u v => max (depth u) (depth v) + 1
/-! ## The new part. No rounds here: only things, and how they were made. -/
/-- a line from u to w: things made one from the next. k = the number of acts on it. The partner x may be anything. -/
inductive Line {S : Type*} : D S → D S → ℕ → Prop
  | stay (u) : Line u u 0
  | actor {u v k} (x) : Line u v k → Line u (.fire v x) (k + 1)
  | target {u v k} (x) : Line u v k → Line u (.fire x v) (k + 1)
/-- **1. Forced, up to the unit.** A time T for lines, where only the number of acts can matter (no act is favoured), and which adds up when lines are joined: it is the number of acts times the time of one act. -/
theorem time_is_a_count (T : ℕ → ℝ) (adds : ∀ j k, T (j + k) = T j + T k) : ∀ k, T k = k * T 1 := by
  have z : T 0 = 0 := by have := adds 0 0; simpa using this
  intro k; induction k with
  | zero => simpa using z
  | succ k ih => rw [adds, ih]; push_cast; ring
/-- lines are joined -/
theorem joined {u v w : D S} {j k : ℕ} (a : Line u v j) (b : Line v w k) : Line u w (j + k) := by
  induction b with
  | stay => exact a
  | actor x _ ih => exact .actor x ih
  | target x _ ih => exact .target x ih
/-- **2. No line from u to w has more acts than the depths allow,** -/
theorem line_depth {u w : D S} {k : ℕ} (h : Line u w k) : depth u + k ≤ depth w := by
  induction h with
  | stay => simp
  | actor x _ ih => simp only [depth]; omega
  | target x _ ih => simp only [depth]; omega
/-- and the longest line to w has just as many acts as w is deep. So depth, which a round counts, is the time on the longest line. It needs no schedule. -/
theorem longest_is_depth (w : D S) : ∃ s, Line (.item s) w (depth w) := by
  induction w with
  | item s => exact ⟨s, .stay _⟩
  | fire u v iu iv =>
    rcases le_total (depth u) (depth v) with h | h
    · obtain ⟨s, l⟩ := iv; exact ⟨s, by simp only [depth, max_eq_right h]; exact .target u l⟩
    · obtain ⟨s, l⟩ := iu; exact ⟨s, by simp only [depth, max_eq_left h]; exact .actor v l⟩
/-- **3. Two lines between the same two things need not have the same time.** From x: one line goes by [x, a] and [[x, a], b], the other by [x, c]. They meet in one thing, after 3 acts and after 2. -/
theorem twins (x a b c : S) : let w : D S := .fire (.fire (.fire (.item x) (.item a)) (.item b)) (.fire (.item x) (.item c))
    Line (.item x) w 3 ∧ Line (.item x) w 2 :=
  ⟨.actor _ (.actor _ (.actor _ (.stay _))), .target _ (.actor _ (.stay _))⟩
/-- **4. A pair is a clock that never stops.** From two things that are other, u and y: fire with y again and again. Each firing is allowed, each adds one act to the line and one to the depth, and the meaning goes to and fro: u + y, u, u + y, ... -/
def tick (u y : D S) : ℕ → D S | 0 => .fire u y | n + 1 => .fire (tick u y n) y
theorem ticks (self : ∀ v, B v v = 0) (u y : D S) (hu : Made B m u) (hy : Made B m y) (o : B (mean m u) (mean m y) = 1) (n : ℕ) :
    Made B m (tick u y n) ∧ Line u (tick u y n) (n + 1) ∧ depth (tick u y n) = max (depth u) (depth y) + 1 + n ∧ B (mean m (tick u y n)) (mean m y) = 1 := by
  induction n with
  | zero => exact ⟨⟨hu, hy, o⟩, .actor _ (.stay _), rfl, by simp only [tick, mean, map_add, LinearMap.add_apply]; rw [o, self, add_zero]⟩
  | succ n ih =>
    obtain ⟨a, b, c, d⟩ := ih
    refine ⟨⟨a, hy, d⟩, .actor _ b, ?_, by simp only [tick, mean, map_add, LinearMap.add_apply]; rw [d, self, add_zero]⟩
    simp only [tick, depth] at *; omega
theorem to_and_fro (u y : D S) (n : ℕ) : mean m (tick u y (n + 2)) = mean m (tick u y n) := by
  simp only [tick, mean]; rw [add_assoc, ← two_smul (ZMod 2) (mean m y), show (2 : ZMod 2) = 0 from rfl, zero_smul, add_zero]
/-- **5. No thing holds more than 2^n - 1 acts,** if it is n deep. So no clock in the net, whatever acts of its own record it counts, has counted more. -/
def acts : D S → ℕ | .item _ => 0 | .fire u v => acts u + acts v + 1
theorem record_holds (w : D S) : acts w + 1 ≤ 2 ^ depth w := by
  induction w with
  | item s => simp [acts, depth]
  | fire u v iu iv =>
    have a : 2 ^ depth u ≤ 2 ^ max (depth u) (depth v) := Nat.pow_le_pow_right (by norm_num) (le_max_left _ _)
    have b : 2 ^ depth v ≤ 2 ^ max (depth u) (depth v) := Nat.pow_le_pow_right (by norm_num) (le_max_right _ _)
    have e : 2 ^ depth (.fire u v) = 2 ^ max (depth u) (depth v) + 2 ^ max (depth u) (depth v) := by simp only [depth]; ring
    simp only [acts]; omega
/-- the clock of `SHIFT.md`, section 4: it would count the 2^n (2^n + 1) / 2 things that go through a place in a row. From n = 1 on that is more than any thing of depth n holds. -/
theorem no_such_clock (n : ℕ) (w : D S) (h : depth w ≤ n) (hn : 1 ≤ n) : acts w < 2 ^ n * (2 ^ n + 1) / 2 := by
  have a := record_holds w
  have b : 2 ^ depth w ≤ 2 ^ n := Nat.pow_le_pow_right (by norm_num) h
  have c : 2 ≤ 2 ^ n := by calc 2 = 2 ^ 1 := rfl
                            _ ≤ 2 ^ n := Nat.pow_le_pow_right (by norm_num) hn
  generalize 2 ^ n = s at *
  have : 2 * s ≤ s * (s + 1) := by nlinarith
  omega
/-! ## Signals, without rounds. A signal is something that is made from a thing h: h sits somewhere in it. -/
inductive Ctx (S : Type*) | here : Ctx S | left : Ctx S → D S → Ctx S | right : D S → Ctx S → Ctx S
def fill : Ctx S → D S → D S | .here, h => h | .left c x, h => .fire (fill c h) x | .right x c, h => .fire x (fill c h)
/-- what can be made from a thing can be made from any other thing of the same meaning, and it is deeper by no more than the two things differ -/
theorem swap (h h' : D S) (p : ℕ) (e : mean m h' = mean m h) (d : depth h' ≤ depth h + p) (mh' : Made B m h') : ∀ c : Ctx S, Made B m (fill c h) → Made B m (fill c h') ∧ mean m (fill c h') = mean m (fill c h) ∧ depth (fill c h') ≤ depth (fill c h) + p := by
  intro c; induction c with
  | here => intro _; exact ⟨mh', e, d⟩
  | left c x ih => rintro ⟨a, b, o⟩; obtain ⟨i, j, k⟩ := ih a
                   exact ⟨⟨i, b, by rw [j]; exact o⟩, by simp only [fill, mean, j], by simp only [fill, depth]; omega⟩
  | right x c ih => rintro ⟨a, b, o⟩; obtain ⟨i, j, k⟩ := ih b
                    exact ⟨⟨a, i, by rw [j]; exact o⟩, by simp only [fill, mean, j], by simp only [fill, depth]; omega⟩
/-- a signal from h reaches b at depth n: something made from h, n deep at most, is other to b -/
def Reaches (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (m : S → V) (h b : D S) (n : ℕ) : Prop := ∃ c : Ctx S, Made B m (fill c h) ∧ B (mean m (fill c h)) (mean m b) = 1 ∧ depth (fill c h) ≤ n
/-- **6. On the clocks of the net no signal arrives stretched.** The sender's clock ticks 2 j times between two signals (after an even number of ticks it means the same again). If the first signal reaches b at depth n, the second does so at depth n + 2 j at most. A clock at b shows no more ticks between two depths than there are depths between them (`line_depth`). -/
theorem not_stretched (self : ∀ v, B v v = 0) (u y b : D S) (hu : Made B m u) (hy : Made B m y) (o : B (mean m u) (mean m y) = 1) (i j n : ℕ) (h : Reaches B m (tick u y i) b n) : Reaches B m (tick u y (i + 2 * j)) b (n + 2 * j) := by
  obtain ⟨c, a, l, d⟩ := h
  have e : mean m (tick u y (i + 2 * j)) = mean m (tick u y i) := by
    induction j with
    | zero => rfl
    | succ j ih => rw [show i + 2 * (j + 1) = i + 2 * j + 2 by ring, to_and_fro, ih]
  have t1 := ticks (B := B) (m := m) self u y hu hy o i; have t2 := ticks (B := B) (m := m) self u y hu hy o (i + 2 * j)
  obtain ⟨p, q, r⟩ := swap (B := B) (m := m) (tick u y i) (tick u y (i + 2 * j)) (2 * j) e (by rw [t1.2.2.1, t2.2.2.1]; omega) t2.1 c a
  exact ⟨c, p, by rw [q]; exact l, by omega⟩
/-- **7. A stretch needs a sender's clock that ran slow.** Any two things h, h' of one meaning on one line, k acts apart, while the depth went up by p. The signals reach b at most p depths apart. If b's clock shows q ticks between them, then q ≤ p. So if it shows more than the sender's own k, then k < p: the sender's line did not act at every depth. -/
theorem only_if_slow (h h' b r r' : D S) (k p q n : ℕ) (e : mean m h' = mean m h) (d : depth h' = depth h + p) (mh' : Made B m h') (first : Reaches B m h b n) (at_n : depth r = n) (line : Line r r' q) (at_n' : depth r' ≤ n + p) : Reaches B m h' b (n + p) ∧ q ≤ p ∧ (k < q → k < p) := by
  obtain ⟨c, a, l, f⟩ := first
  obtain ⟨i, j, g⟩ := swap (B := B) (m := m) h h' p e d.le mh' c a
  have := line_depth line
  exact ⟨⟨c, i, by rw [j]; exact l, by omega⟩, by omega, fun x => by omega⟩
end Clock
#print axioms Clock.time_is_a_count
#print axioms Clock.line_depth
#print axioms Clock.longest_is_depth
#print axioms Clock.twins
#print axioms Clock.ticks
#print axioms Clock.to_and_fro
#print axioms Clock.record_holds
#print axioms Clock.no_such_clock
#print axioms Clock.not_stretched
#print axioms Clock.only_if_slow
