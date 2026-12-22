import Setpoints

/-!
# Inverting the setpoint test

Input: a type S and one binary operation m. The two slots are labelled.
No order, metric, distinguished value, arithmetic or nonemptiness on S
is assumed. The target is literally OneLaw.Setpoints.step under a
linear order. The order is recoverable even if the outputs themselves
are hidden and we can observe only which applications change the pair.
-/
namespace AxiomBackend.Selector

open OneLaw.Setpoints (step)
open Classical

variable {S : Type} (m : S → S → S)

def T (p : S × S) := (p.2, m p.1 p.2)
def Selects : Prop := ∀ x y, m x y = x ∨ m x y = y
def Symmetric : Prop := ∀ x y, m x y = m y x
def Associates : Prop := ∀ x y z, m (m x y) z = m x (m y z)
def Laws : Prop := Selects m ∧ Symmetric m ∧ Associates m

def le (x y : S) : Prop := m x y = x
abbrev strict (r : S → S → Prop) : LT S := ⟨fun x y => r x y ∧ ¬r y x⟩
def Presents (r : S → S → Prop) : Prop :=
  @Std.IsLinearOrder S ⟨r⟩ ∧ T m = @step S (strict r)

/-- The first two conditions already give the pairwise rule.
Transitivity is a separate question involving triples. -/
theorem step_eq (hs : Selects m) (hc : Symmetric m) :
    T m = @step S (strict (le m)) := by
  funext ⟨x, y⟩
  have h := hs x y
  have e := hc x y
  refine Prod.ext rfl ?_
  simp only [T, step]
  split
  · rename_i hlt
    change m y x = y ∧ ¬ m x y = x at hlt
    exact e.trans hlt.1
  · rename_i hn
    change ¬ (m y x = y ∧ ¬ m x y = x) at hn
    grind

theorem linear_of_trans (hs : Selects m) (hc : Symmetric m)
    (ht : ∀ x y z, le m x y → le m y z → le m x z) :
    @Std.IsLinearOrder S ⟨le m⟩ := by
  letI : LE S := ⟨le m⟩
  exact {
    le_refl := fun x => (hs x x).elim id id
    le_trans := ht
    le_antisymm := fun x y hxy hyx => Eq.trans (Eq.symm hxy) ((hc x y).trans hyx)
    le_total := fun x y => (hs x y).imp id (fun h => (hc y x).trans h)
  }

theorem recovered_order (h : Laws m) : @Std.IsLinearOrder S ⟨le m⟩ := by
  obtain ⟨hs, hc, ha⟩ := h
  apply linear_of_trans m hs hc
  intro x y z hxy hyz
  unfold le at *
  have he := ha x y z
  rwa [hxy, hyz, hxy] at he

/-- A linear order realizing the test fixes the operation on every input. -/
theorem of_step [LE S] [LT S] [Std.IsLinearOrder S] [Std.LawfulOrderLT S]
    (h : T m = step) : Laws m ∧ ∀ x y, x ≤ y ↔ le m x y := by
  have hm (x y : S) : m x y = if y < x then y else x :=
    congrArg Prod.snd (congrFun h (x,y))
  refine ⟨⟨?_, ?_, ?_⟩, ?_⟩
  · intro x y
    rw [hm]
    grind
  · intro x y
    rw [hm, hm y x]
    grind
  · intro x y z
    simp only [hm]
    grind
  · intro x y
    rw [le, hm]
    grind

/-- Both existence and identification of the exact relation. -/
theorem inverse (r : S → S → Prop) : Presents m r ↔ Laws m ∧ r = le m := by
  constructor
  · rintro ⟨ho, h⟩
    letI : LE S := ⟨r⟩
    letI : LT S := strict r
    letI : Std.IsLinearOrder S := ho
    letI : Std.LawfulOrderLT S := ⟨fun _ _ => Iff.rfl⟩
    obtain ⟨hl, he⟩ := of_step m h
    exact ⟨hl, funext fun x => funext fun y => propext (he x y)⟩
  · rintro ⟨hl, rfl⟩
    exact ⟨recovered_order m hl, step_eq m hl.1 hl.2.1⟩

theorem exact_basis :
    (Selects m ∧ Symmetric m ∧ Associates m) ↔
    ∃ r, Presents m r ∧ ∀ q, Presents m q → q = r := by
  constructor
  · intro h
    exact ⟨le m, (inverse m _).mpr ⟨h, rfl⟩,
      fun q hq => ((inverse m q).mp hq).2⟩
  · rintro ⟨r, hr, _⟩
    exact ((inverse m r).mp hr).1

/-! Count changes, without indexing the slots by any external order. -/

def observed (x y : S) : Prop :=
  T m (x,y) = (x,y) ∨ T m (T m (x,y)) ≠ T m (x,y)

theorem settles (hs : Selects m) (hc : Symmetric m) (x y : S) :
    T m (T m (x,y)) = (m x y, m x y) ∧
    T m (T m (T m (x,y))) = T m (T m (x,y)) := by
  have hi (z : S) : m z z = z := (hs z z).elim id id
  have e : m y (m x y) = m x y := by
    rcases hs x y with h | h
    · rw [h, hc y x, h]
    · rw [h, hi]
  simp only [T, e, hi, and_self]

/-- Zero or two changes means the first slot is selected. -/
theorem observed_iff (hs : Selects m) (hc : Symmetric m) (x y : S) :
    observed m x y ↔ le m x y := by
  have h := hs x y
  rw [observed, (settles m hs hc x y).1]
  simp only [T, Prod.mk.injEq, le]
  grind

/-- Transitivity of comparisons extracted from the change counts is precisely
the additional constraint that enforces global coherence. -/
theorem trans_iff (hs : Selects m) (hc : Symmetric m) :
    (∀ x y z, observed m x y → observed m y z → observed m x z) ↔ Associates m := by
  simp only [observed_iff m hs hc]
  constructor
  · intro ht
    have hp : Presents m (le m) := ⟨linear_of_trans m hs hc ht, step_eq m hs hc⟩
    exact ((inverse m _).mp hp).1.2.2
  · intro ha
    exact (recovered_order m ⟨hs, hc, ha⟩).le_trans

/-- For a symmetric selector the proposed collision sentence is exactly
nontriviality of the label type. Associativity plays no part in it. -/
theorem collision_iff (hs : Selects m) (hc : Symmetric m) :
    (∃ p q, T m p ≠ T m q ∧ T m (T m p) = T m (T m q)) ↔
    ∃ x y : S, x ≠ y := by
  constructor
  · rintro ⟨p, q, h, _⟩
    apply Classical.byContradiction
    intro hn
    have same (x y : S) : x = y := Classical.byContradiction fun ne => hn ⟨x,y,ne⟩
    exact h (Prod.ext (same _ _) (same _ _))
  · rintro ⟨x, y, h⟩
    refine ⟨(x,y), (y,x), fun e => h (congrArg Prod.fst e.symm), ?_⟩
    rw [(settles m hs hc x y).1, (settles m hs hc y x).1, hc x y]

/-! Deletion witnesses. Even idempotence survives every deletion. -/

def meet (x y : Bool × Bool) : Bool × Bool := (x.1 && y.1, x.2 && y.2)

theorem drop_selects :
    ¬ Selects meet ∧ Symmetric meet ∧ Associates meet ∧
    (∀ x, meet x x = x) ∧ ¬ ∃ r, Presents meet r := by
  have bad : ¬ Selects meet := fun h => absurd (h (true,false) (false,true)) (by decide)
  refine ⟨bad, ?_, ?_, ?_, fun ⟨r, hr⟩ => bad ((inverse meet r).mp hr).1.1⟩
  · intro x y
    simp only [meet, Bool.and_comm]
  · intro x y z
    simp only [meet, Bool.and_assoc]
  · intro x
    simp only [meet, Bool.and_self]

def right (_ y : Bool) := y

theorem drop_symmetric :
    Selects right ∧ ¬ Symmetric right ∧ Associates right ∧
    (∀ x, right x x = x) ∧ ¬ ∃ r, Presents right r := by
  have bad : ¬ Symmetric right := fun h => absurd (h false true) (by decide)
  exact ⟨fun _ _ => Or.inr rfl, bad, fun _ _ _ => rfl, fun _ => rfl,
    fun ⟨r, hr⟩ => bad ((inverse right r).mp hr).1.2.1⟩

inductive Token | a | b | c
open Token

def cyclic : Token → Token → Token
  | a, b | b, a => a
  | b, c | c, b => b
  | c, a | a, c => c
  | x, _ => x

theorem drop_associates :
    Selects cyclic ∧ Symmetric cyclic ∧ ¬ Associates cyclic ∧
    (∀ x, cyclic x x = x) ∧ ¬ ∃ r, Presents cyclic r := by
  have bad : ¬ Associates cyclic := by
    intro h
    have e : c = a := h a b c
    cases e
  refine ⟨?_, ?_, bad, ?_, fun ⟨r, hr⟩ => bad ((inverse cyclic r).mp hr).1.2.2⟩
  · intro x y
    cases x <;> cases y <;> first | exact Or.inl rfl | exact Or.inr rfl
  · intro x y
    cases x <;> cases y <;> rfl
  · intro x
    cases x <;> rfl

/-- Local settling and the front end's collision both survive the 3-cycle. -/
theorem collision_without_order :
    (∀ p, T cyclic (T cyclic (T cyclic p)) = T cyclic (T cyclic p)) ∧
    (∃ p q, T cyclic p ≠ T cyclic q ∧ T cyclic (T cyclic p) = T cyclic (T cyclic q)) ∧
    ¬ ∃ r, Presents cyclic r := by
  obtain ⟨hs, hc, _, _, hn⟩ := drop_associates
  exact ⟨fun p => (settles cyclic hs hc p.1 p.2).2,
    (collision_iff cyclic hs hc).mpr ⟨a, b, by intro e; cases e⟩, hn⟩

#print axioms recovered_order
#print axioms inverse
#print axioms exact_basis
#print axioms settles
#print axioms observed_iff
#print axioms trans_iff
#print axioms collision_iff
#print axioms drop_selects
#print axioms drop_symmetric
#print axioms drop_associates
#print axioms collision_without_order
end AxiomBackend.Selector
