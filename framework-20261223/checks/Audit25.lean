/-
Audit25.lean -- audit of EVERY.md and EveryRun.lean (round 25). Lean 4.15.0, core only. No `sorry`. Imports EveryRun.
1. `drawn_wait`       with endlessly many possibilities at one moment there need be no deadline: a wait drawn at once ends in every run, and for every d some run waits longer than d.
2. `none_may_wait'`   `none_may_wait` with nothing hidden: a rule says which batches may go at a record; a ready comparison may be passed over now if some batch that may go is without it. The premises are asked of ready ones only.
                      The run is legal at every beat. It does not matter how the choices for different comparisons hang together.
3. `bounded_wait`     but if HOW LONG a ready comparison may wait is one number d for all, nothing is left out in any run, and chance may still decide when.
-/
import EveryRun
namespace Audit25
open OnlyThoseTwo Thing Now
/-! ## 1. No deadline without finitely many possibilities -/
/-- a wait: not drawn yet, or so many beats to go -/
inductive St | draw | left (n : Nat)
/-- from `draw` any number may come; then it counts down; at 0 the comparison is done -/
inductive Next : St → St → Prop
  | drawn (n : Nat) : Next .draw (.left n)
  | on (n : Nat) : Next (.left (n+1)) (.left n)
  | done : Next (.left 0) (.left 0)
theorem drawn_wait : (∀ f : Nat → St, f 0 = .draw → (∀ n, Next (f n) (f (n+1))) → ∃ n, f n = .left 0) ∧
    ∀ d, ∃ f : Nat → St, f 0 = .draw ∧ (∀ n, Next (f n) (f (n+1))) ∧ ∀ n, n ≤ d → f n ≠ .left 0 := by
  constructor
  · intro f f0 r
    have down : ∀ k n, f n = .left k → ∃ m, f m = .left 0 := by
      intro k; induction k with
      | zero => exact fun n h => ⟨n, h⟩
      | succ k ih => intro n h; have := r n; rw [h] at this; generalize e : f (n+1) = t at this; cases this; exact ih _ e
    have := r 0; rw [f0] at this; generalize e : f (0+1) = t at this; cases this with
    | drawn n => exact down n 1 e
  · intro d
    refine ⟨fun n => match n with | 0 => .draw | n+1 => .left (d - n), rfl, fun n => ?_, fun n l => ?_⟩
    · cases n with
      | zero => exact .drawn _
      | succ n =>
        show Next (.left (d - n)) (.left (d - (n+1)))
        rcases Nat.eq_zero_or_pos (d - n) with z | z
        · rw [z, show d - (n+1) = 0 by omega]; exact .done
        · rw [show d - n = (d - (n+1)) + 1 by omega]; exact .on _
    · cases n with
      | zero => intro h; cases h
      | succ n => intro h; injection h with h; omega
/-! ## 2. None may wait, with legal batches -/
variable {M : Type} (F : Frame M)
theorem turn_twice (a m : M) : turn F a (turn F a m) = m := by
  cases h : F.B a m with
  | true => rw [turn_one F h, turn_one F (by rw [F.B_add, h, F.self]; rfl), F.back]
  | false => rw [turn_zero F h, turn_zero F h]
theorem turnT_twice (a : M) : ∀ t, turnT F a (turnT F a t) = t
  | start m i => by simp only [turnT, turn_twice]
  | made u v => by simp only [turnT, turnT_twice a u, turnT_twice a v]
/-- a sum of two others is neither of them -/
theorem new_meaning {a b : M} (h : F.B a b = true) : F.add a b ≠ a ∧ F.add a b ≠ b := by
  constructor
  · intro e; have : F.B a (F.add a b) = true := by rw [F.B_add, F.self, h]; rfl
    rw [e, F.self] at this; cases this
  · intro e; have : F.B b (F.add a b) = true := by rw [F.B_add, F.self, F.symm, h]; rfl
    rw [e, F.self] at this; cases this
theorem ready_turn {a : M} {R : Rec M} {u v : Thing M} (r : Ready F R u v) : Ready F (R.map (turnT F a)) (turnT F a u) (turnT F a v) := by
  refine ⟨List.mem_map.2 ⟨u, r.1, rfl⟩, List.mem_map.2 ⟨v, r.2.1, rfl⟩, ?_, fun h => ?_⟩
  · exact (beat_rule F r.2.2.1).2.2.1 a R u v r.2.2.1
  · obtain ⟨c, hc, e⟩ := List.mem_map.1 h
    have : c = made u v := by rw [← turnT_twice F a c, e]; show made _ _ = _; rw [turnT_twice, turnT_twice]
    exact r.2.2.2 (this ▸ hc)
/-- **None may wait.** `Batch R b`: at the record R the batch b may be what goes now. A ready comparison may be passed over now if some such batch is without it. Whether it may looks at the two only, at what they mean, and names nothing; all this is asked of ready ones only.
If somewhere some ready one may be passed over, then from every start with x, y other and [x, y] not there, there is a legal run, a batch that may go at every beat, in which [x, y] is never made. -/
theorem none_may_wait' (Batch : Rec M → Rec M → Prop) (May : Rec M → Thing M → Thing M → Prop) (may : ∀ R u v, May R u v ↔ ∃ b, Batch R b ∧ made u v ∉ b)
    (two : ∀ R T u v, Ready F R u v → Ready F T u v → May R u v → May T u v)
    (mg : ∀ R u v u' v', Ready F R u v → Ready F R u' v' → mean F u = mean F u' → mean F v = mean F v' → May R u v → May R u' v')
    (nn : ∀ a R u v, Ready F R u v → May R u v → May (R.map (turnT F a)) (turnT F a u) (turnT F a v))
    (some : ∃ R u v, Ready F R u v ∧ May R u v) {S : Rec M} {x y : Thing M} (r0 : Ready F S x y) :
    ∃ R : Nat → Rec M, R 0 = S ∧ (∀ n, ∃ b, Batch (R n) b ∧ R (n+1) = R n ++ b) ∧ ∀ n, made x y ∉ R n := by
  -- one and the same answer for all ready ones
  let L : Law M := fun _ u v => F.B (mean F u) (mean F v) = true ∧ ∃ R, Ready F R u v ∧ May R u v
  have all : ∀ u v, F.B (mean F u) (mean F v) = true → ∃ R, Ready F R u v ∧ May R u v := fun u v b => (every_other F (L := L) (fun _ _ _ _ h => h)
    (fun _ u v u' v' e e' ⟨b, R, r, m⟩ => by
      have b' : F.B (mean F u') (mean F v') = true := by rw [← e, ← e']; exact b
      have sm : ∀ a b : Thing M, made a b ≠ a ∧ made a b ≠ b := fun a b => ⟨fun h => by have := congrArg sizeOf h; simp at this; omega, fun h => by have := congrArg sizeOf h; simp at this⟩
      have nm := new_meaning F b
      have T1 : Ready F [u, v, u', v'] u v := ⟨by simp, by simp, b, fun h => by
        simp only [List.mem_cons, List.mem_nil_iff, or_false] at h
        rcases h with h | h | h | h
        · exact (sm u v).1 h
        · exact (sm u v).2 h
        · exact nm.1 ((congrArg (mean F) h).trans e.symm)
        · exact nm.2 ((congrArg (mean F) h).trans e'.symm)⟩
      have T2 : Ready F [u, v, u', v'] u' v' := ⟨by simp, by simp, b', fun h => by
        simp only [List.mem_cons, List.mem_nil_iff, or_false] at h
        have nm' := new_meaning F b'
        rcases h with h | h | h | h
        · exact nm'.1 ((congrArg (mean F) h).trans e)
        · exact nm'.2 ((congrArg (mean F) h).trans e')
        · exact (sm u' v').1 h
        · exact (sm u' v').2 h⟩
      exact ⟨b', _, T2, mg _ u v u' v' T1 T2 e e' (two _ _ _ _ r T1 m)⟩)
    (fun a _ u v ⟨b, R, r, m⟩ => ⟨(ready_turn F (a := a) r).2.2.1, _, ready_turn F r, nn a R u v r m⟩)
    (by obtain ⟨R, u, v, r, m⟩ := some; exact ⟨[], u, v, r.2.2.1, r.2.2.1, R, r, m⟩) [] u v b).2
  have pick : ∀ R, ∃ b, Ready F R x y → Batch R b ∧ made x y ∉ b := fun R => by
    by_cases r : Ready F R x y
    · obtain ⟨T, t, m⟩ := all x y r.2.2.1; obtain ⟨b, h⟩ := (may R x y).1 (two T R x y t r m); exact ⟨b, fun _ => h⟩
    · exact ⟨[], fun h => absurd h r⟩
  obtain ⟨g, hg⟩ := Classical.axiomOfChoice pick
  let f : Nat → Rec M := fun n => Nat.rec S (fun _ R => R ++ g R) n
  have rd : ∀ n, Ready F (f n) x y := fun n => by
    induction n with
    | zero => exact r0
    | succ n ih => exact ⟨List.mem_append.2 (.inl ih.1), List.mem_append.2 (.inl ih.2.1), ih.2.2.1, fun h => (List.mem_append.1 h).elim ih.2.2.2 (hg _ ih).2⟩
  exact ⟨f, rfl, fun n => ⟨g (f n), (hg _ (rd n)).1, rfl⟩, fun n => (rd n).2.2.2⟩
/-! ## 3. A bound on the wait -/
/-- **How long, and not whether now.** Things stay, and each two others that are there have been compared after at most d more beats; when, within that, may be left to chance. d is one number for all: it looks at nothing but the two and names nothing.
Then in every run each thing that can be made is there after (d+1) × its depth beats. For d = 0 these are the rounds. -/
theorem bounded_wait {d : Nat} {R : Nat → Rec M} (stay : ∀ n c, c ∈ R n → c ∈ R (n+1)) (due : ∀ n u v, u ∈ R n → v ∈ R n → F.B (mean F u) (mean F v) = true → made u v ∈ R (n + (d+1))) :
    ∀ c, From F (R 0) c → c ∈ R ((d+1) * depth c) := by
  have on : ∀ k n c, c ∈ R n → c ∈ R (n+k) := fun k n c h => by induction k with
    | zero => exact h
    | succ k ih => exact stay _ _ ih
  have up : ∀ n m c, n ≤ m → c ∈ R n → c ∈ R m := fun n m c l h => by have := on (m-n) n c h; rwa [Nat.add_sub_cancel' l] at this
  intro c h; induction h with
  | there h => exact up 0 _ _ (Nat.zero_le _) h
  | @made u v _ _ b iu iv =>
    have a := up _ ((d+1) * max (depth u) (depth v)) u (Nat.mul_le_mul_left _ (Nat.le_max_left _ _)) iu
    have b' := up _ ((d+1) * max (depth u) (depth v)) v (Nat.mul_le_mul_left _ (Nat.le_max_right _ _)) iv
    have := due _ u v a b' b; show made u v ∈ R ((d+1) * (max (depth u) (depth v) + 1)); rw [Nat.mul_succ]; exact this
end Audit25
#print axioms Audit25.drawn_wait
#print axioms Audit25.none_may_wait'
#print axioms Audit25.bounded_wait
