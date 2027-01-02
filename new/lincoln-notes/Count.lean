/-
Count.lean -- is there a shared count in the core, or are rounds only supplied? Lean 4.15.0, core only. No `sorry`, no imports.
A thing is how it was made. A *count* gives each thing a number. It *keeps the making* if a whole always has a larger number than each of its two parts.
A count is *read from inside* if it is a function of the thing's own construction: every function on `Th` is that, by definition.
1. `depth_keeps`, `size_keeps`   depth (the longest chain of makers) and size (the number of acts in the construction) both keep the making.
2. `depth_least`                 depth is the least count that keeps the making: every such count is at least the depth, thing by thing.
3. `depth_mir`, `size_mir`       both are kept by the swap of x and y. So their levels need no name (round 57).
4. `levels_are_worlds`           for any count that keeps the making, "all things up to n" holds the parts of all it holds: it is a world.
5. `counts_disagree`             depth and size order two lawful things the other way round: depth puts s first, size puts t first.
   So the core gives many shared counts, and does not pick one. "No waiting" (each thing as early as its parts allow) picks the least: depth.
7. `step_law_is_depth`          the step law (make at once every act of two things there that are other; the one law P2 leaves) has, after n steps, exactly the lawful things of depth at most n. So under it the now IS the count: each thing is first there at the step equal to its depth (`first_at_depth`). Only that steps happen is supplied.
6. `own_past_blind`              a thing's own past is the same in a world that is a level and in one that is not. So no thing can tell whether the world stands at a level.
-/
namespace Count
inductive Th where
  | st : Bool → Th
  | two : Th → Th → Th
  deriving DecidableEq
open Th
def x : Th := st false
def y : Th := st true
def depth : Th → Nat
  | st _ => 0
  | two u v => max (depth u) (depth v) + 1
def size : Th → Nat
  | st _ => 0
  | two u v => size u + size v + 1
def mir : Th → Th
  | st b => st (!b)
  | two u v => two (mir u) (mir v)
def Keeps (f : Th → Nat) : Prop := ∀ u v, f u < f (two u v) ∧ f v < f (two u v)
/-- **1.** -/
theorem depth_keeps : Keeps depth := fun u v => by simp only [depth]; omega
theorem size_keeps : Keeps size := fun u v => by simp only [size]; omega
/-- **2. Depth is the least count that keeps the making.** -/
theorem depth_least (f : Th → Nat) (h : Keeps f) : ∀ t, depth t ≤ f t
  | st _ => Nat.zero_le _
  | two u v => by
    have hu := depth_least f h u; have hv := depth_least f h v; have ⟨a, b⟩ := h u v
    simp only [depth]; omega
/-- **3.** -/
theorem depth_mir : ∀ t, depth (mir t) = depth t
  | st _ => rfl
  | two u v => by simp only [mir, depth, depth_mir u, depth_mir v]
theorem size_mir : ∀ t, size (mir t) = size t
  | st _ => rfl
  | two u v => by simp only [mir, size, size_mir u, size_mir v]
/-- a world: it holds the two parts of every act it holds -/
def World (W : Th → Prop) : Prop := ∀ u v, W (two u v) → W u ∧ W v
/-- **4.** -/
theorem levels_are_worlds (f : Th → Nat) (h : Keeps f) (n : Nat) : World (fun t => f t ≤ n) :=
  fun u v hw => ⟨Nat.le_trans (Nat.le_of_lt (h u v).1) hw, Nat.le_trans (Nat.le_of_lt (h u v).2) hw⟩
/-- two lawful things: s = [[[x,y],x],[[x,y],y]] and t = [x,[x,[x,[x,y]]]] (meanings in GF(2)^2: every act joins two that differ) -/
def xy : Th := two x y
def s : Th := two (two xy x) (two xy y)
def t : Th := two x (two x (two x xy))
/-- **5. Depth and size disagree on which comes first.** -/
theorem counts_disagree : depth s < depth t ∧ size t < size s := by decide
/-- **6. A thing's own past does not show whether the world stands at a level.** The own past of a thing is the thing itself (how it was made); it does not depend on the world. [x,y] is in the world {x, y, [x,y]}, which is no depth level, and in {x, y, [x,y], [y,x]}, which is the level "depth at most 1". -/
def W1 (u : Th) : Prop := u = x ∨ u = y ∨ u = xy
def W2 (u : Th) : Prop := u = x ∨ u = y ∨ u = xy ∨ u = two y x
theorem own_past_blind : W1 xy ∧ W2 xy ∧ (¬ ∀ u, (depth u ≤ 1 ∧ (u = x ∨ u = y ∨ u = xy ∨ u = two y x)) → W1 u) ∧
    (∀ u, W2 u → depth u ≤ 1) := by
  refine ⟨Or.inr (Or.inr rfl), Or.inr (Or.inr (Or.inl rfl)), fun h => ?_, fun u hu => ?_⟩
  · have := h (two y x) ⟨by decide, Or.inr (Or.inr (Or.inr rfl))⟩
    rcases this with e | e | e <;> exact absurd e (by decide)
  · rcases hu with rfl | rfl | rfl | rfl <;> decide
/-! ## The step law -/
def m : Th → Bool × Bool
  | st false => (true, false)
  | st true => (false, true)
  | two u v => (xor (m u).1 (m v).1, xor (m u).2 (m v).2)
/-- lawful: every act in the thing joins two things that are other (their meanings differ) -/
def Lawful : Th → Prop
  | st _ => True
  | two u v => Lawful u ∧ Lawful v ∧ m u ≠ m v
/-- after n steps of the step law -/
def W : Nat → Th → Prop
  | 0, t => ∃ b, t = st b
  | n + 1, t => W n t ∨ ∃ u v, t = two u v ∧ W n u ∧ W n v ∧ m u ≠ m v
/-- **7. Under the step law the things there after n steps are exactly the lawful things of depth at most n.** -/
theorem step_law_is_depth : ∀ n t, W n t ↔ Lawful t ∧ depth t ≤ n
  | 0, t => by
    constructor
    · rintro ⟨b, rfl⟩; exact ⟨trivial, Nat.le_refl _⟩
    · intro ⟨_, hd⟩; cases t with
      | st b => exact ⟨b, rfl⟩
      | two u v => simp only [depth] at hd; omega
  | n + 1, t => by
    constructor
    · rintro (h | ⟨u, v, rfl, hu, hv, ne⟩)
      · have := (step_law_is_depth n t).1 h; exact ⟨this.1, Nat.le_succ_of_le this.2⟩
      · have a := (step_law_is_depth n u).1 hu; have b := (step_law_is_depth n v).1 hv
        exact ⟨⟨a.1, b.1, ne⟩, by simp only [depth]; omega⟩
    · intro ⟨hl, hd⟩; cases t with
      | st b => exact Or.inl ((step_law_is_depth n _).2 ⟨trivial, Nat.zero_le _⟩)
      | two u v =>
        obtain ⟨lu, lv, ne⟩ := hl; simp only [depth] at hd
        exact Or.inr ⟨u, v, rfl, (step_law_is_depth n u).2 ⟨lu, by omega⟩, (step_law_is_depth n v).2 ⟨lv, by omega⟩, ne⟩
/-- each lawful thing is first there at the step equal to its depth -/
theorem first_at_depth (t : Th) (l : Lawful t) : W (depth t) t ∧ ∀ n, n < depth t → ¬ W n t :=
  ⟨(step_law_is_depth _ t).2 ⟨l, Nat.le_refl _⟩, fun n lt h => by have := ((step_law_is_depth n t).1 h).2; omega⟩
end Count
#print axioms Count.depth_least
#print axioms Count.depth_mir
#print axioms Count.levels_are_worlds
#print axioms Count.counts_disagree
#print axioms Count.own_past_blind
#print axioms Count.step_law_is_depth
#print axioms Count.first_at_depth
