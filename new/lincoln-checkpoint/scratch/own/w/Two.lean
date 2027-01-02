/-
Two.lean -- "all of it" from "it goes on", if whether two make may hang on those two only? Lean 4.15.0 core only. No `sorry`. Imports Happen.
1. `any_one_can_wait`    for any one act there is a world, lawful, one way, that goes on for ever and never does it.
   `only_those_two`      so with any rule that says of each act by itself if it may be done, and under which all of it can be made: "it goes on" does not give all of it. Any one act may wait for ever. This is a law with no memory.
2. `in_step_looks_further`  "in step" gives it, but looks at others: the same two may act or not, by what else is done.
3. `with_a_beat`         if there is a beat for all, and at each beat any two others that are there make, all is made. The rule looks at the two only. The beat is shared, and that there is a next one is in `Nat →`.
If the two may look at their own past acts and at how deep things are, it is otherwise: `Audit46.in_the_bare_frame`, no beat.
-/
import Happen
namespace Two
open Audit44 Th Happen
variable {S K : Type}
/-! ## 1. Any one act can wait for ever -/
def path (x y : S) : Nat → List (Act S) | 0 => [] | n + 1 => (tower x y n, st y) :: path x y n
theorem in_path {x y : S} {e : Act S} : ∀ {n}, e ∈ path x y n → ∃ j, j < n ∧ e = (tower x y j, st y)
  | 0, m => nomatch m
  | n + 1, m => (List.mem_cons.1 m).elim (fun c => ⟨n, Nat.lt_succ_self _, c⟩) fun c => let ⟨j, a, b⟩ := in_path c; ⟨j, Nat.lt_succ_of_lt a, b⟩
theorem parts_of_path {x y : S} {g : List (Act S)} : ∀ {n}, g <:+ path x y n → ∃ j, g = path x y j
  | 0, s => ⟨0, List.eq_nil_of_suffix_nil s⟩
  | n + 1, s => (List.suffix_cons_iff.1 s).elim (fun c => ⟨n + 1, c⟩) parts_of_path
theorem path_grows (x y : S) (n j : Nat) : path x y n <:+ path x y (n + j) := by
  induction j with
  | zero => exact List.suffix_refl _
  | succ j ih => exact ih.trans (List.suffix_cons _ _)
theorem path_lawful (N : Net S K) (new : ∀ a b, N.other a b = true → N.other (N.plus a b) b = true) {x y : S} (xy : N.other (N.k x) (N.k y) = true) : ∀ n, Lawful N (path x y n) := fun n => by
  induction n with
  | zero => trivial
  | succ n ih =>
    refine ⟨ih, ?_, trivial, (tower_right N new xy n).2.1, fun m => ?_⟩
    · cases n with
      | zero => trivial
      | succ n => exact List.mem_cons_self _ _
    · obtain ⟨j, l, e⟩ := in_path m; injection e with e _
      have := congrArg depth e; rw [(tower_right N new xy n).2.2, (tower_right N new xy j).2.2] at this; omega
def climb (x y : S) : World (List (Act S)) := ⟨fun g => ∃ n, g <:+ path x y n, fun a ⟨n, b⟩ => ⟨n, List.IsSuffix.trans a b⟩⟩
theorem climb_goes_on (N : Net S K) (new : ∀ a b, N.other a b = true → N.other (N.plus a b) b = true) {x y : S} (xy : N.other (N.k x) (N.k y) = true) : (climb x y).shows [] ∧ One (climb x y) ∧ Always (Lawful N) (climb x y) ∧ GoesOn (climb x y) := by
  refine ⟨⟨0, List.nil_suffix⟩, ?_, ?_, ?_⟩
  · rintro g h ⟨n, a⟩ ⟨j, b⟩
    have b' := b.trans (path_grows x y j n); rw [Nat.add_comm j n] at b'
    exact List.suffix_or_suffix_of_suffix (a.trans (path_grows x y n j)) b'
  · rintro g ⟨n, a⟩; obtain ⟨j, e⟩ := parts_of_path a; rw [e]; exact path_lawful N new xy j
  · rintro g ⟨n, a⟩; obtain ⟨j, e⟩ := parts_of_path a; rw [e]; exact ⟨(tower x y j, st y), j + 1, List.suffix_refl _⟩
/-- **Any one act can wait for ever,** while the rest goes on. -/
theorem any_one_can_wait (N : Net S K) (new : ∀ a b, N.other a b = true → N.other (N.plus a b) b = true) {x y : S} (xy : N.other (N.k x) (N.k y) = true) (e : Act S) : ∃ W : World (List (Act S)), (W.shows [] ∧ One W ∧ Always (Lawful N) W ∧ GoesOn W) ∧ ∀ h, W.shows h → e ∉ h := by
  have yx : N.other (N.k y) (N.k x) = true := (N.back _ _).trans xy
  rcases Classical.em (e.2 = st y) with c | c
  · refine ⟨climb y x, climb_goes_on N new yx, fun h ⟨n, s⟩ m => ?_⟩
    obtain ⟨j, _, q⟩ := in_path (s.subset m); rw [q] at c; injection c with c
    rw [c, N.self] at xy; cases xy
  · refine ⟨climb x y, climb_goes_on N new xy, fun h ⟨n, s⟩ m => ?_⟩
    obtain ⟨j, _, q⟩ := in_path (s.subset m); rw [q] at c; exact c rfl
/-- **With "only those two", "it goes on" does not give all of it.** may: which acts may be done, each looked at by itself. If all of it can be made under it, then any one act can be left out for ever under it, in a world that goes on. -/
theorem only_those_two (N : Net S K) (new : ∀ a b, N.other a b = true → N.other (N.plus a b) b = true) {x y : S} (xy : N.other (N.k x) (N.k y) = true) (may : Act S → Prop) (can : ∃ V : World (List (Act S)), Always (fun h => ∀ e, e ∈ h → may e) V ∧ All N V) {p q : Th S} (r : Right N (two p q)) :
    ∃ W : World (List (Act S)), Always (Lawful N) W ∧ Always (fun h => ∀ e, e ∈ h → may e) W ∧ GoesOn W ∧ ¬ All N W := by
  obtain ⟨V, a, b⟩ := can; obtain ⟨W, ⟨_, _, l, g⟩, n⟩ := any_one_can_wait N new xy (p, q)
  refine ⟨W, l, fun h s e m => ?_, g, fun f => let ⟨h, s, t⟩ := f _ r; n h s t⟩
  obtain ⟨k, sk, t⟩ := b (two e.1 e.2) (lawful_right N (l h s) (two e.1 e.2) m); exact a k sk e t
/-! ## 2. In step -/
/-- The same two, x and [x, y]: right after [x, y] is made they may not act, and with [y, x] made too they may. -/
theorem in_step_looks_further (N : Net S K) (new : ∀ a b, N.other a b = true → N.other (N.plus a b) b = true) {x y : S} (xy : N.other (N.k x) (N.k y) = true) (only : ∀ s, s = x ∨ s = y) :
    Lawful N [(two (st x) (st y), st y), (st x, st y)] ∧ ¬ InStep N [(two (st x) (st y), st y), (st x, st y)] ∧ InStep N [(two (st x) (st y), st y), (st y, st x), (st x, st y)] := by
  have yx : N.other (N.k y) (N.k x) = true := (N.back _ _).trans xy
  have ne : x ≠ y := fun e => by rw [e, N.self] at xy; cases xy
  refine ⟨path_lawful N new xy 2, fun s => ?_, ⟨⟨⟨trivial, fun p q _ d => absurd d (Nat.not_lt_zero _)⟩, fun p q _ d => absurd d (Nat.not_lt_zero _)⟩, fun p q r d => ?_⟩⟩
  · have := s.2 (st y) (st x) ⟨trivial, trivial, yx⟩ (by show 0 < 1; decide)
    rcases List.mem_cons.1 this with c | c
    · injection c with c; injection c with c; exact ne c.symm
    · cases c
  · have d : max (depth p) (depth q) < 1 := d
    cases p with
    | two => exact absurd (Nat.lt_of_le_of_lt (Nat.le_max_left _ _) d) (by simp [depth])
    | st a =>
      cases q with
      | two => exact absurd (Nat.lt_of_le_of_lt (Nat.le_max_right _ _) d) (by simp [depth])
      | st b =>
        have o : N.other (N.k a) (N.k b) = true := r.2.2
        rcases only a with ea | ea <;> rcases only b with eb | eb <;> subst ea <;> subst eb
        · rw [N.self] at o; cases o
        · exact List.mem_cons_of_mem _ (List.mem_cons_self _ _)
        · exact List.mem_cons_self _ _
        · rw [N.self] at o; cases o
/-! ## 3. A beat for all -/
/-- **At each beat any two others that are there make.** f t: what is done by beat t. Then after t beats all things up to t deep are there. -/
theorem with_a_beat (N : Net S K) (f : Nat → List (Act S)) (now : ∀ t p q, There (f t) p → There (f t) q → N.other (kind N p) (kind N q) = true → (p, q) ∈ f (t + 1)) : ∀ t a, Right N a → depth a ≤ t → There (f t) a := fun t => by
  induction t with
  | zero => intro a _ d; cases a with
    | st s => trivial
    | two p q => exact absurd d (by simp [depth])
  | succ t ih => intro a r d; cases a with
    | st s => trivial
    | two p q =>
      have d := Nat.max_le.1 (Nat.le_of_succ_le_succ d)
      exact now t p q (ih p r.1 d.1) (ih q r.2.1 d.2) r.2.2
#print axioms any_one_can_wait
#print axioms only_those_two
#print axioms in_step_looks_further
#print axioms with_a_beat
end Two
