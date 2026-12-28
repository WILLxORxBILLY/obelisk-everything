import Mathlib.Algebra.Group.Basic

/-! Which total single F18 turns can move retained items to each other?
No finiteness, sampling, or equal-mass assumption. -/
set_option autoImplicit false
namespace PacketTwins

variable {I V : Type} [AddCommGroup V]

structure Frame (I V : Type) [AddCommGroup V] where
  r : I → V
  sep : Function.Injective r
  twice : ∀ v : V, v + v = 0
  B : V → V → Bool
  symm : ∀ v w, B v w = B w v
  alt : ∀ v, B v v = false
  fusion : ∀ u v w, B (u + v) w = (B u w ^^ B v w)

namespace Frame
variable (P : Frame I V) {i j : I}

/-- Unordered distinct-item pairs have distinct sums. -/
def Unique : Prop :=
  ∀ i j k l, i ≠ j → P.r i + P.r j = P.r k + P.r l → k = i ∨ k = j

def D (i k : I) := P.B (P.r i) (P.r k)
def turn (a x : V) := if P.B a x then x+a else x
def Total (a : V) : Prop := ∀ k, ∃ l, P.turn a (P.r k) = P.r l

/-- Equal closed neighborhoods for the elementary comparison. -/
def Twins (i j : I) : Prop :=
  ∀ k, (k = i ∨ P.D i k = true) ↔ (k = j ∨ P.D j k = true)

def Swaps (a : V) (i j : I) : Prop :=
  P.turn a (P.r i) = P.r j ∧ P.turn a (P.r j) = P.r i ∧
  ∀ k, k ≠ i → k ≠ j → P.turn a (P.r k) = P.r k

theorem twins_iff (ne : i ≠ j) :
    P.Twins i j ↔ P.D i j = true ∧ ∀ k, k ≠ i → k ≠ j → P.D i k = P.D j k := by
  constructor
  · intro t
    refine ⟨((t j).mpr (.inl rfl)).resolve_left (Ne.symm ne), ?_⟩
    intro k ki kj
    have e := t k
    simp only [ki,kj,false_or] at e
    cases h : P.D i k <;> cases h' : P.D j k <;> simp_all
  · rintro ⟨d,eq⟩ k
    have ds : P.D j i = true := (P.symm _ _).trans d
    by_cases ki : k = i
    · subst k; simp [ds]
    by_cases kj : k = j
    · subst k; simp [d]
    simp [ki,kj,eq k ki kj]

theorem twin_turn (ne : i ≠ j) (t : P.Twins i j) : P.Swaps (P.r i + P.r j) i j := by
  obtain ⟨d,eq⟩ := (P.twins_iff ne).mp t
  unfold D at d eq
  have ds : P.B (P.r j) (P.r i) = true := (P.symm _ _).trans d
  refine ⟨?_,?_,?_⟩
  · simp [turn,P.fusion,P.alt,ds,← add_assoc,P.twice]
  · rw [add_comm (P.r i)]
    simp [turn,P.fusion,P.alt,d,← add_assoc,P.twice]
  · intro k ki kj
    simp [turn,P.fusion,eq k ki kj]

theorem swaps_total {a : V} (s : P.Swaps a i j) : P.Total a := by
  intro k
  by_cases ki : k = i
  · exact ⟨j,ki.symm ▸ s.1⟩
  by_cases kj : k = j
  · exact ⟨i,kj.symm ▸ s.2.1⟩
  exact ⟨k,s.2.2 k ki kj⟩

include P in
private theorem add_iff {a x y : V} : x+a=y ↔ a=x+y := by
  constructor
  · rintro rfl
    rw [← add_assoc,P.twice,zero_add]
  · rintro rfl
    rw [← add_assoc,P.twice,zero_add]

/-- A nontrivial destination determines its actor. -/
theorem actor {a : V} (ne : i ≠ j) (h : P.turn a (P.r i) = P.r j) :
    a = P.r i + P.r j ∧ P.D i j = true := by
  unfold turn at h
  split at h
  · rename_i hit
    have ha := (P.add_iff).mp h
    rw [ha,P.fusion,P.alt,Bool.false_xor,P.symm] at hit
    exact ⟨ha,hit⟩
  · exact (ne (P.sep h)).elim

/-- Among total turns on these items, the only moves are true-twin swaps. -/
theorem classify (u : P.Unique) {a : V} (ne : i ≠ j) :
    (P.Total a ∧ P.turn a (P.r i) = P.r j) ↔
    a = P.r i + P.r j ∧ P.Twins i j := by
  constructor
  · rintro ⟨total,moved⟩
    obtain ⟨rfl,d⟩ := P.actor ne moved
    refine ⟨rfl,(P.twins_iff ne).mpr ⟨d,?_⟩⟩
    intro k ki kj
    obtain ⟨l,hl⟩ := total k
    unfold turn at hl
    split at hl
    · exact ((u i j k l ne (P.add_iff.mp hl)).elim ki kj).elim
    · rename_i miss
      rw [P.fusion] at miss
      unfold D
      cases h : P.B (P.r i) (P.r k) <;> cases h' : P.B (P.r j) (P.r k) <;> simp_all
  · rintro ⟨rfl,t⟩
    have s := P.twin_turn ne t
    exact ⟨P.swaps_total s,s.1⟩

/-- Every intermediate item stays in the retained set and each actor used
    preserves the entire set. The menu may impose further restrictions. -/
inductive Walk (allowed : V → Prop) (i : I) : I → Prop
  | nil : Walk allowed i i
  | step {j k : I} {a : V} : Walk allowed i j → allowed a → P.Total a →
      P.turn a (P.r j) = P.r k → Walk allowed i k

theorem walk_twins (u : P.Unique) {allowed : V → Prop} (w : P.Walk allowed i j) :
    P.Twins i j := by
  induction w with
  | nil => exact fun _ => Iff.rfl
  | @step j k a _ _ total moved ih =>
    by_cases ne : j = k
    · exact ne ▸ ih
    have t := ((P.classify u ne).mp ⟨total,moved⟩).2
    exact fun l => (ih l).trans (t l)

theorem complete_of_connected (u : P.Unique) {allowed : V → Prop}
    (con : ∀ i j, P.Walk allowed i j) : ∀ i j, i ≠ j → P.D i j = true :=
  fun i j ne => ((P.twins_iff ne).mp (P.walk_twins u (con i j))).1

/-- Completeness suffices with all difference actors available, without
    the unique-sums hypothesis. -/
theorem connected_of_complete (d : ∀ i j, i ≠ j → P.D i j = true)
    {allowed : V → Prop} (all : ∀ i j, i ≠ j → allowed (P.r i + P.r j)) :
    ∀ i j, P.Walk allowed i j := by
  intro i j
  by_cases ne : i = j
  · exact ne ▸ Walk.nil
  have t : P.Twins i j := (P.twins_iff ne).mpr
    ⟨d i j ne,fun k ki kj => (d i k (Ne.symm ki)).trans (d j k (Ne.symm kj)).symm⟩
  have s := P.twin_turn ne t
  exact .step .nil (all i j ne) (P.swaps_total s) s.1

#print axioms twins_iff
#print axioms twin_turn
#print axioms swaps_total
#print axioms actor
#print axioms classify
#print axioms walk_twins
#print axioms complete_of_connected
#print axioms connected_of_complete
end Frame
end PacketTwins
