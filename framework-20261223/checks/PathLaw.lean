/-! # A law that reads only which meanings are present can stop, from a path of four

Agent-written, Dec 28, 2026 (Maldacena session). Lean 4.15.0, core only. Steps 93 and 97.

Two pairs: 16 meanings, written 0 to 15, with sum xor. The start is one thing each of a, b, c, d in a path: a – b, b – c, c – d are other, the
rest are silent. The law reads which meanings are present, and nothing else: "u with v when each is other to all but two of the meanings present".
1. `nameless`: a shared turn of the present meanings and the pair never changes its answer.
2. `reached`: a run is at one of five records, and never makes more than six things.
3. `every_order_ends_there`: from each of them the same six things can still be made (so who went first does not decide), and `stops`: there the
   law allows nothing.
4. `never_made`: [a, b] is made in no run, though a and b are other and there from the start.
5. `no_total_selection`: so no selection can give an allowed pair at every reached record. (D7 does not supply that
   by itself: step 97.)
Step 97's all-or-none is for closed worlds. This start is not closed. -/
namespace PathLaw
abbrev M := Fin 16
def add (m n : M) : M := ⟨m.val ^^^ n.val, Nat.xor_lt_two_pow (n := 4) m.isLt n.isLt⟩
/-- the comparison: bits 0 and 1 are one pair, bits 2 and 3 the other -/
def B (m n : M) : Bool :=
  ((m.val.testBit 0 && n.val.testBit 1) != (m.val.testBit 1 && n.val.testBit 0)) != ((m.val.testBit 2 && n.val.testBit 3) != (m.val.testBit 3 && n.val.testBit 2))
def turn (a m : M) : M := if B a m then add m a else m
def allM : List M := List.finRange 16
def deg (p : M → Bool) (u : M) : Nat := allM.countP fun n => p n && B u n
def law (p : M → Bool) (u v : M) : Bool := deg p u + 2 == allM.countP p && deg p v + 2 == allM.countP p
theorem turn_turn : ∀ a m, turn a (turn a m) = m := by decide
theorem turn_B : ∀ a m n, B (turn a m) (turn a n) = B m n := by decide
theorem turn_perm : ∀ a, (allM.map (turn a)).Perm allM := by
  intro a
  have : ∀ a, (allM.map (turn a)).isPerm allM = true := by decide
  exact List.isPerm_iff.1 (this a)
theorem count_turn (a : M) (q : M → Bool) : (allM.countP fun n => q (turn a n)) = allM.countP q := by
  have h := (turn_perm a).countP_eq q
  rw [List.countP_map] at h; exact h
/-- **The law names nothing.** -/
theorem nameless (a : M) (p : M → Bool) (u v : M) : law (fun m => p (turn a m)) (turn a u) (turn a v) = law p u v := by
  have d : ∀ u, deg (fun m => p (turn a m)) (turn a u) = deg p u := by
    intro u; unfold deg
    have e : (fun n => p (turn a n) && B (turn a u) n) = fun n => (fun n => p n && B u n) (turn a n) := by
      funext n; have := turn_B a u (turn a n); rw [turn_turn] at this; simp only [this]
    rw [e, count_turn a fun n => p n && B u n]
  unfold law; rw [d, d, count_turn a p]

inductive Thing | start (m : M) | made (u v : Thing)
deriving DecidableEq
open Thing
def mean : Thing → M | start m => m | made u v => add (mean u) (mean v)
abbrev Rec := List Thing
def here (R : Rec) (m : M) : Bool := R.any fun t => mean t == m
/-- u and v are there and are other, [u, v] is not yet made, and the law allows it -/
def Allowed (R : Rec) (u v : Thing) : Prop := u ∈ R ∧ v ∈ R ∧ B (mean u) (mean v) = true ∧ made u v ∉ R ∧ law (here R) (mean u) (mean v) = true
def a : Thing := start 1
def b : Thing := start 2
def c : Thing := start 5
def d : Thing := start 8
def S : Rec := [a, b, c, d]
/-- a path: a – b – c – d, and nothing else is other -/
theorem path : B 1 2 = true ∧ B 2 5 = true ∧ B 5 8 = true ∧ B 1 5 = false ∧ B 1 8 = false ∧ B 2 8 = false := by decide
inductive Reach : Rec → Prop
  | start : Reach S
  | act {R : Rec} {u v : Thing} : Reach R → Allowed R u v → Reach (made u v :: R)
def records : List Rec := [S, made b c :: S, made c b :: S, made c b :: made b c :: S, made b c :: made c b :: S]
instance (R : Rec) (u v : Thing) : Decidable (Allowed R u v) := by unfold Allowed; infer_instance
theorem closed_list : ∀ R ∈ records, ∀ u ∈ R, ∀ v ∈ R, Allowed R u v → made u v :: R ∈ records := by decide
/-- **Every run is at one of these five records.** -/
theorem reached {R : Rec} (h : Reach R) : R ∈ records := by
  induction h with
  | start => decide
  | @act R u v _ al ih => exact closed_list R ih u al.1 v al.2.1 al
/-- the six things -/
def End (R : Rec) : Prop := ∀ t, t ∈ R ↔ t = a ∨ t = b ∨ t = c ∨ t = d ∨ t = made b c ∨ t = made c b
theorem end1 : End (made c b :: made b c :: S) := by
  intro t; simp only [S, List.mem_cons, List.mem_nil_iff, or_false]; constructor
  · rintro (h | h | h | h | h | h) <;> simp [h]
  · rintro (h | h | h | h | h | h) <;> simp [h]
theorem end2 : End (made b c :: made c b :: S) := by
  intro t; simp only [S, List.mem_cons, List.mem_nil_iff, or_false]; constructor
  · rintro (h | h | h | h | h | h) <;> simp [h]
  · rintro (h | h | h | h | h | h) <;> simp [h]
inductive Later (R : Rec) : Rec → Prop
  | refl : Later R R
  | act {T : Rec} {u v : Thing} : Later R T → Allowed T u v → Later R (made u v :: T)
/-- **Who went first does not decide:** from every reached record the same six things can still be there. -/
theorem every_order_ends_there {R : Rec} (h : Reach R) : ∃ T, Later R T ∧ End T := by
  have := reached h; simp only [records, List.mem_cons, List.mem_nil_iff, or_false] at this
  rcases this with rfl | rfl | rfl | rfl | rfl
  · exact ⟨_, .act (.act .refl (by decide : Allowed S b c)) (by decide : Allowed (made b c :: S) c b), end1⟩
  · exact ⟨_, .act .refl (by decide : Allowed (made b c :: S) c b), end1⟩
  · exact ⟨_, .act .refl (by decide : Allowed (made c b :: S) b c), end2⟩
  · exact ⟨_, .refl, end1⟩
  · exact ⟨_, .refl, end2⟩
theorem no_seventh : ∀ R ∈ records, R.length = 6 → ∀ u ∈ R, ∀ v ∈ R, ¬ Allowed R u v := by decide
/-- **It acts, and it stops at six things.** -/
theorem stops : Allowed S b c ∧ (∀ R, Reach R → R.length ≤ 6) ∧ ∀ R, Reach R → R.length = 6 → ∀ u v, ¬ Allowed R u v := by
  refine ⟨by decide, fun R h => ?_, fun R h l u v al => no_seventh R (reached h) l u al.1 v al.2.1 al⟩
  have : ∀ R ∈ records, R.length ≤ 6 := by decide
  exact this R (reached h)
/-- **[a, b] is withheld:** a and b are other and there from the start, and no run makes it. -/
theorem never_made : a ∈ S ∧ b ∈ S ∧ B (mean a) (mean b) = true ∧ ∀ R, Reach R → made a b ∉ R := by
  refine ⟨by decide, by decide, by decide, fun R h => ?_⟩
  have : ∀ R ∈ records, made a b ∉ R := by decide
  exact this R (reached h)
/-- **No total selection:** nothing can give an allowed pair at every reached record. -/
theorem no_total_selection : ¬ ∃ sel : Rec → Thing × Thing, ∀ R, Reach R → Allowed R (sel R).1 (sel R).2 := by
  rintro ⟨sel, h⟩
  have r : Reach (made c b :: made b c :: S) := .act (.act .start (by decide)) (by decide)
  exact stops.2.2 _ r (by decide) _ _ (h _ r)
end PathLaw
#print axioms PathLaw.nameless
#print axioms PathLaw.reached
#print axioms PathLaw.every_order_ends_there
#print axioms PathLaw.stops
#print axioms PathLaw.never_made
#print axioms PathLaw.no_total_selection
