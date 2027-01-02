/-
Tie.lean -- who acts? In a hand of two the counts leave one tie, and it is the start. Lean 4.15.0 core only. No `sorry`.
-/
import Two
import Finite
namespace Tie
open Bit Start State Two
/-- **The two held things are equally big only at the start.** After any act, one is bigger. -/
theorem tie_only_at_start (t : List Bool) : total (held t).1 = total (held t).2 ↔ t = [] := by
  constructor
  · intro h
    have e := always_one t; unfold total at h
    have m : ∀ (a b c d : Nat), a + b = c + d → a * d = c * b + 1 → a + b = 1 := by
      intro a b c d s e
      have k : (a + b) * a = (a + b) * c + 1 := by
        have x1 : a * (c + d) = a * c + a * d := Nat.mul_add _ _ _
        have x2 : (a + b) * a = a * (c + d) := by rw [s, Nat.mul_comm]
        have x3 : (a + b) * c = a * c + c * b := by rw [Nat.add_mul, Nat.mul_comm b c]
        omega
      have d1 : (a + b) ∣ 1 := (Nat.dvd_add_iff_right (Nat.dvd_mul_right (a + b) c)).mpr (k ▸ Nat.dvd_mul_right (a + b) a)
      exact Nat.dvd_one.mp d1
    have one := m _ _ _ _ h e
    cases t with
    | nil => rfl
    | cons d t =>
      exfalso; rw [held_cons] at one h e
      have p := always_one t
      generalize held t = g at *; obtain ⟨⟨a, b⟩, ⟨c, d'⟩⟩ := g
      cases d <;> simp only [early, if_true, Bool.false_eq_true, if_false] at one h e p
      · have : a = 0 ∨ a = 1 := by omega
        have : c = 0 ∨ c = 1 := by omega
        rcases ‹a = 0 ∨ a = 1› with r | r <;> rcases ‹c = 0 ∨ c = 1› with q | q <;> subst r <;> subst q <;> simp at p e <;> omega
      · have : b = 0 ∨ b = 1 := by omega
        have : d' = 0 ∨ d' = 1 := by omega
        rcases ‹b = 0 ∨ b = 1› with r | r <;> rcases ‹d' = 0 ∨ d' = 1› with q | q <;> subst r <;> subst q <;> simp at p e <;> omega
  · intro h; subst h; rfl
/-- **By meanings alone no nameless law can say who acts,** at any moment: some turn swaps the two and leaves the present as it is. -/
theorem no_who {V : Type} {add : V → V → V} {B : V → V → Bool} (R : Rules add B) {p q : V} (pq : B p q = true) (who : (V → Prop) → V → V → Prop)
    (n : ∀ a s x y, who (fun w => s (turn add B a w)) (turn add B a x) (turn add B a y) ↔ who s x y) : who (Start.two p q) p q ↔ who (Start.two p q) q p := by
  obtain ⟨qp, pz, qz, zp, zq⟩ := reads R pq
  obtain ⟨s1, s2, s3, s4⟩ := sums R p q
  have tp : turn add B (add p q) p = q := by unfold turn; rw [zp, if_pos rfl]; first | exact s1 | exact s2 | exact s3 | exact s4 | (rw [R.comm]; first | exact s1 | exact s2 | exact s3 | exact s4)
  have tq : turn add B (add p q) q = p := by unfold turn; rw [zq, if_pos rfl]; first | exact s1 | exact s2 | exact s3 | exact s4 | (rw [R.comm]; first | exact s1 | exact s2 | exact s3 | exact s4)
  have k := n (add p q) (Start.two p q) p q
  rw [Missing.two_turn R, tp, tq] at k
  have e : Start.two q p = Start.two p q := by funext x; exact propext or_comm
  rw [e] at k; exact k.symm
/-- the rule "the newest acts, the other gives way" (after a first act, by either) -/
def swing (d : Bool) : Nat → List Bool | 0 => [d] | n+1 => swing d n ++ [if n % 2 = 0 then !d else d]
def fib : Nat → Nat | 0 => 1 | 1 => 1 | n+2 => fib (n+1) + fib n
/-- it is the same as "the bigger acts": the sizes are the Fibonacci numbers -/
theorem swing_sizes (d : Bool) : ∀ n, (if (n % 2 = 0) = (d = true) then total (held (swing d n)).2 = fib (n+2) ∧ total (held (swing d n)).1 = fib (n+1) else total (held (swing d n)).1 = fib (n+2) ∧ total (held (swing d n)).2 = fib (n+1)) := by
  intro n; induction n with
  | zero => cases d <;> decide
  | succ n ih =>
    unfold swing; rw [held_snoc]
    have f : fib (n+1+2) = fib (n+2) + fib (n+1) := rfl
    have g : fib (n+1+1) = fib (n+2) := rfl
    rw [g, f]
    rcases Nat.mod_two_eq_zero_or_one n with e | e
    · have e' : (n+1) % 2 = 1 := by omega
      cases d <;> simp [e, e', step, plus, total] at ih ⊢ <;> omega
    · have e' : (n+1) % 2 = 0 := by omega
      cases d <;> simp [e, e', step, plus, total] at ih ⊢ <;> omega
/-! ## A hand of any finite size leaves out something that the law allows -/
def add2 (x y : Bool × Bool) : Bool × Bool := (xor x.1 y.1, xor x.2 y.2)
def B2 (x y : Bool × Bool) : Bool := xor (x.1 && y.2) (x.2 && y.1)
def mean2 : Finite.Item → Bool × Bool | .start 0 => (true, false) | .start _ => (false, true) | .made a b => add2 (mean2 a) (mean2 b)
theorem every_finite_hand_misses (k : Nat) : ∃ x : Finite.Item, Finite.Allowed mean2 B2 x ∧ ∀ H, Finite.Reach k H → x ∉ H :=
  ⟨Finite.root (Finite.T k 0 0), (Finite.allowed add2 B2 mean2 (fun _ _ => rfl) (true, false) (false, true) rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl k 0 0 (by decide)).1,
   fun _ r => Finite.out_of_reach k 0 0 (by omega) r⟩
/-- the same when many act at once: in one round, everything next held was held, is a start thing, or is made of two things held; at most k are held before and after -/
inductive Rounds (k : Nat) : List Finite.Item → Prop where
  | none : Rounds k []
  | round {H} (H' : List Finite.Item) : Rounds k H → H'.length ≤ k → (∀ x, x ∈ H' → x ∈ H ∨ (∃ i, i < 2 ∧ x = .start i) ∨ ∃ u v, u ∈ H ∧ v ∈ H ∧ x = .made u v) → Rounds k H'
theorem rounds_by_ones {k : Nat} {H : List Finite.Item} (r : Rounds k H) : Finite.Reach (2*k) H ∧ H.length ≤ k := by
  induction r with
  | none => exact ⟨.none, Nat.zero_le _⟩
  | @round H H' _ le ok ih =>
    have grow : ∀ l : List Finite.Item, l.length ≤ k → (∀ x, x ∈ l → x ∈ H') → Finite.Reach (2*k) (l ++ H) := by
      intro l; induction l with
      | nil => exact fun _ _ => ih.1
      | cons x l il =>
        intro ll sub
        have ll : l.length + 1 ≤ k := ll
        have r := il (by omega) (fun y hy => sub y (List.mem_cons_of_mem _ hy))
        have s : (l ++ H).length < 2*k := by rw [List.length_append]; have := ih.2; omega
        rcases ok x (sub x (List.mem_cons_self _ _)) with h | ⟨i, hi, e⟩ | ⟨u, v, hu, hv, e⟩
        · exact .drop _ r (fun y hy => (List.mem_cons.mp hy).elim (fun e => e ▸ List.mem_append.mpr (.inr h)) id) (by show (l ++ H).length + 1 ≤ _; omega)
        · subst e; exact .pick i r hi s
        · subst e; exact .act (l ++ H) u v r (List.mem_append.mpr (.inr hu)) (List.mem_append.mpr (.inr hv)) (fun _ q => q) s
    exact ⟨.drop H' (grow H' le (fun _ q => q)) (fun x hx => List.mem_append.mpr (.inl hx)) (by omega), le⟩
theorem every_finite_hand_misses_at_once (k : Nat) : ∃ x : Finite.Item, Finite.Allowed mean2 B2 x ∧ ∀ H, Rounds k H → x ∉ H := by
  obtain ⟨x, a, h⟩ := every_finite_hand_misses (2*k); exact ⟨x, a, fun H r => h H (rounds_by_ones r).1⟩
#print axioms tie_only_at_start
#print axioms no_who
#print axioms swing_sizes
#print axioms every_finite_hand_misses
#print axioms every_finite_hand_misses_at_once
end Tie
