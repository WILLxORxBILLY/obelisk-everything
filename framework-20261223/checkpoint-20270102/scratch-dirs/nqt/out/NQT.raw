/-! # In the bare frame, no question can tell which law was followed

Agent-written, Dec 26, 2026 (Maldacena session). Lean 4.15.0 core only.

Steps 79 and 81 ask which comparisons get made: all of them, or fewer, by a law that looks at what is present.
Here the law may be anything at all. It may use names, history, the round number and the whole record.
Result: from one x and one y, once one comparison has been made, every law leaves the same meanings present, for
ever, and every judgment of the register (F15, F16, F17's record of queries) comes out the same. -/
namespace NoQueryTells
/-! ## Judgments see which meanings are present, and nothing else -/
/-- the grammar of D7, with the constant as an option; a leaf is a comparison with an anchor (F3) -/
inductive Query (V : Type) | leaf (a : V) | one | other (p q : Query V) | change (p q : Query V)
def eval {V : Type} (B : V → V → Bool) : Query V → V → Bool
  | .leaf a, x => B a x
  | .one, _ => true
  | .other p q, x => xor (eval B p x) (eval B q x)
  | .change p q, x => eval B p x && eval B q x

/-- F15: what is kept (`S`) fixes the answer to `q`, over the things present -/
def Recovers {V : Type} (B : V → V → Bool) (R : List V) (S : List (Query V)) (q : Query V) : Prop :=
  ∀ u, u ∈ R → ∀ v, v ∈ R → (∀ s, s ∈ S → eval B s u = eval B s v) → eval B q u = eval B q v
/-- F16: at the kept values of `u₀`, the answer `b` occurs -/
def Occurs {V : Type} (B : V → V → Bool) (R : List V) (S : List (Query V × Bool)) (q : Query V) (b : Bool) : Prop :=
  ∃ u, u ∈ R ∧ (∀ s, s ∈ S → eval B s.1 u = s.2) ∧ eval B q u = b
def SameMeanings {V : Type} (R R' : List V) : Prop := ∀ m, m ∈ R ↔ m ∈ R'

/-- **1. Copies do not count.** If the same meanings are present, every judgment is the same. -/
theorem same_recovery {V : Type} (B : V → V → Bool) (R R' : List V) (h : SameMeanings R R')
    (S : List (Query V)) (q : Query V) : Recovers B R S q ↔ Recovers B R' S q :=
  ⟨fun r u hu v hv => r u ((h u).2 hu) v ((h v).2 hv), fun r u hu v hv => r u ((h u).1 hu) v ((h v).1 hv)⟩
theorem same_force {V : Type} (B : V → V → Bool) (R R' : List V) (h : SameMeanings R R')
    (S : List (Query V × Bool)) (q : Query V) (b : Bool) : Occurs B R S q b ↔ Occurs B R' S q b :=
  ⟨fun ⟨u, hu, r⟩ => ⟨u, (h u).1 hu, r⟩, fun ⟨u, hu, r⟩ => ⟨u, (h u).2 hu, r⟩⟩

/-! ## One pair, any law -/
def B (x y : Fin 4) : Bool := x != 0 && y != 0 && x != y
def add (x y : Fin 4) : Fin 4 := ⟨(x.val ^^^ y.val) % 4, Nat.mod_lt _ (by decide)⟩
/-- any rule for which comparisons get made: it may read the round, the whole record and the pair -/
abbrev Law := Nat → List (Fin 4) → Fin 4 → Fin 4 → Bool
def round (L : Law) (n : Nat) (R : List (Fin 4)) : List (Fin 4) :=
  R ++ R.flatMap fun u => R.filterMap fun v => if B u v && L n R u v then some (add u v) else none
def run (L : Law) : Nat → List (Fin 4)
  | 0 => [1, 2]
  | n + 1 => round L n (run L n)

theorem mem_round (L : Law) (n : Nat) (R : List (Fin 4)) (m : Fin 4) :
    m ∈ round L n R ↔ m ∈ R ∨ ∃ u, u ∈ R ∧ ∃ v, v ∈ R ∧ (B u v && L n R u v) = true ∧ add u v = m := by
  simp only [round, List.mem_append, List.mem_flatMap, List.mem_filterMap]
  constructor
  · rintro (h | ⟨u, hu, v, hv, h⟩)
    · exact Or.inl h
    · split at h
      · next k => exact Or.inr ⟨u, hu, v, hv, k, Option.some.inj h⟩
      · cases h
  · rintro (h | ⟨u, hu, v, hv, k, e⟩)
    · exact Or.inl h
    · exact Or.inr ⟨u, hu, v, hv, by rw [if_pos k, e]⟩

/-- nothing is never made, whatever the law -/
theorem never_nothing (L : Law) : ∀ n, (0 : Fin 4) ∉ run L n := by
  intro n
  induction n with
  | zero => show (0 : Fin 4) ∉ [1, 2]; decide
  | succ n ih =>
    intro h
    rcases (mem_round L n (run L n) 0).1 h with h | ⟨u, _, v, _, k, e⟩
    · exact ih h
    · have : ∀ u v : Fin 4, add u v = 0 → B u v = false := by decide
      rw [this u v e] at k; cases k
theorem stays (L : Law) (n : Nat) (m : Fin 4) (h : m ∈ run L n) : m ∈ run L (n + 1) :=
  (mem_round L n (run L n) m).2 (Or.inl h)

/-- **2. Every law leaves the same three meanings,** from the first comparison on. The only condition is decision 1:
the comparison of x and y was made, in one order or the other. -/
theorem same_three (L : Law) (made : L 0 [1, 2] 1 2 = true ∨ L 0 [1, 2] 2 1 = true) :
    ∀ n m, m ∈ run L (n + 1) ↔ m = 1 ∨ m = 2 ∨ m = 3 := by
  intro n
  induction n with
  | zero =>
    intro m
    constructor
    · intro h
      have : m ≠ 0 := fun e => never_nothing L 1 (e ▸ h)
      revert this; clear h; revert m; decide
    · intro h
      apply (mem_round L 0 [1, 2] m).2
      rcases h with rfl | rfl | rfl
      · left; decide
      · left; decide
      · right
        rcases made with k | k
        · exact ⟨1, by decide, 2, by decide, by rw [k]; decide, by decide⟩
        · exact ⟨2, by decide, 1, by decide, by rw [k]; decide, by decide⟩
  | succ n ih =>
    intro m
    constructor
    · intro h
      have : m ≠ 0 := fun e => never_nothing L (n + 1 + 1) (e ▸ h)
      revert this; clear h; revert m; decide
    · intro h; exact stays L (n + 1) m ((ih m).2 h)

/-- **3. So no judgment can tell two laws apart,** or one round from another, once a comparison has been made. -/
theorem no_judgment_tells (L L' : Law) (h : L 0 [1, 2] 1 2 = true ∨ L 0 [1, 2] 2 1 = true)
    (h' : L' 0 [1, 2] 1 2 = true ∨ L' 0 [1, 2] 2 1 = true) (n n' : Nat) :
    (∀ S q, Recovers B (run L (n + 1)) S q ↔ Recovers B (run L' (n' + 1)) S q) ∧
    (∀ S q b, Occurs B (run L (n + 1)) S q b ↔ Occurs B (run L' (n' + 1)) S q b) := by
  have e : SameMeanings (run L (n + 1)) (run L' (n' + 1)) := fun m => by rw [same_three L h n m, same_three L' h' n' m]
  exact ⟨same_recovery B _ _ e, same_force B _ _ e⟩

/-! ## The two laws of step 79 -/
def every : Law := fun _ _ _ _ => true
def noCopy : Law := fun _ R u v => !(R.contains (add u v))
/-- the numbers of copies do differ: one stops at four, the other goes on -/
theorem copies_differ : (run noCopy 1).length = 4 ∧ (run noCopy 2).length = 4 ∧ (run every 1).length = 4 ∧
    (run every 2).length = 14 := by decide
theorem every_and_noCopy (n n' : Nat) (S : List (Query (Fin 4))) (q : Query (Fin 4)) :
    Recovers B (run every (n + 1)) S q ↔ Recovers B (run noCopy (n' + 1)) S q :=
  (no_judgment_tells every noCopy (Or.inl rfl) (Or.inl (by decide)) n n').1 S q

/-! ## What a question can tell -/
/-- **4. The first step does show.** Before it, "x and y disagree here" is true of everything present. After it, not
(step 57). So whether a step leaves an item (decision 2) is a real question. -/
theorem first_step_shows : ¬ Occurs B (run every 0) [] (.other (.leaf 1) (.leaf 2)) false ∧
    Occurs B (run every 1) [] (.other (.leaf 1) (.leaf 2)) false := by
  constructor
  · rintro ⟨u, hu, _, h⟩
    have : ∀ u : Fin 4, u ∈ run every 0 → eval B (.other (.leaf 1) (.leaf 2)) u = true := by decide
    rw [this u hu] at h; cases h
  · exact ⟨3, by decide, by simp, by decide⟩
end NoQueryTells
#print axioms NoQueryTells.same_recovery
#print axioms NoQueryTells.same_force
#print axioms NoQueryTells.same_three
#print axioms NoQueryTells.no_judgment_tells
#print axioms NoQueryTells.copies_differ
#print axioms NoQueryTells.every_and_noCopy
#print axioms NoQueryTells.first_step_shows
