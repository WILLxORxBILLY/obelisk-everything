import Endpoint
/-!
For an arbitrary family of records and any specified subset S of its names,
S can be precisely the strict interior iff S is an intersection of two exact
covers. This preserves more information than just the minimum cardinality.
-/
namespace Overlap
open Obelisk Endpoint Lean.Grind
set_option autoImplicit false

universe u
variable {X : Type u} {H : X → X → X → Prop}
variable {α Θ : Type} [CommRing α] [LE α] [LT α] [Std.IsLinearOrder α]
  [Std.LawfulOrderLT α] [OrderedRing α]
variable {a b : α}

def exactCover (H : X → X → X → Prop) (f : X → Bool) :=
  ∀ i j k, H i j k → once false true (f i) (f j) (f k)

def possible (θ : Θ) (a b : α) (H : X → X → X → Prop) (S : X → Prop) :=
  ∃ f : X → α × α,
    (∀ i j k, H i j k → record a b (f i) (f j) (f k)) ∧
    (∀ i, S i ↔ InStrictInterior (ofPair (f i).1 (f i).2 θ))

omit [CommRing α] [LE α] [LT α] [Std.IsLinearOrder α] [Std.LawfulOrderLT α] [OrderedRing α] in
theorem binary [DecidableEq α] {x y z : α}
    (e : a ≠ b) (h : once a b x y z) :
    once false true (decide (x=b)) (decide (y=b)) (decide (z=b)) := by
  rcases h with ⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩ <;> simp [once,e]

omit [CommRing α] [LE α] [LT α] [Std.IsLinearOrder α] [Std.LawfulOrderLT α] [OrderedRing α] in
theorem depths (a b : α) {x y z : Bool}
    (h : once false true x y z) :
    once a b (if x then b else a) (if y then b else a) (if z then b else a) := by
  rcases h with ⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩ <;> simp [once]

theorem square (θ : Θ) (ha : 0 < a) (hab : a < b) (hb : b ≤ 1)
    {x y : α} (hx : x = a ∨ x = b) (hy : y = a ∨ y = b) :
    (InStrictInterior (ofPair x y θ) ↔ x=b ∧ y=a) ∧
    TwoSetpointAdmissible (ofPair x y θ) ∧
    (¬InStrictInterior (ofPair x y θ) ↔ IsCell (ofPair x y θ)) := by
  rw [isCell_ofPair_iff]
  refine ⟨?_,?_,?_⟩
  · simp only [InStrictInterior,ofPair]
    grind
  · rw [TwoSetpointAdmissible,(setpoints_ofPair x y θ).1,(setpoints_ofPair x y θ).2]
    simp only [InCone,ofPair]
    grind
  · simp only [InStrictInterior,ofPair]
    grind

theorem supports (θ : Θ) (ha : 0 < a) (hab : a < b) (hb : b ≤ 1)
    (hu : Used H) (S : X → Prop) :
    possible θ a b H S ↔ ∃ R V : X → Bool, exactCover H R ∧ exactCover H V ∧
      ∀ i, S i ↔ R i = true ∧ V i = true := by
  classical
  have e : a ≠ b := by grind
  constructor
  · rintro ⟨f,rows,loc⟩
    refine ⟨fun i => decide ((f i).1=b),fun i => decide ((f i).2=a),
      fun i j k h => binary e ((margins _ _ _ _ _).mp (rows i j k h)).1,
      fun i j k h => binary (Ne.symm e) ((margins _ _ _ _ _).mp (rows i j k h)).2,?_⟩
    intro i
    rw [loc i]
    simp only [decide_eq_true_eq]
    have bins : ((f i).1 = a ∨ (f i).1 = b) ∧ ((f i).2 = a ∨ (f i).2 = b) := by
      obtain ⟨j,k,h | h | h⟩ := hu i
      all_goals
        have m := (margins _ _ _ _ _).mp (rows _ _ _ h)
        unfold once at m
        grind
    exact (square θ ha hab hb bins.1 bins.2).1
  · rintro ⟨R,V,hR,hV,hS⟩
    refine ⟨fun i => (if R i then b else a, if V i then a else b),?_,?_⟩
    · intro i j k t
      exact (margins _ _ _ _ _).mpr ⟨depths a b (hR i j k t),depths b a (hV i j k t)⟩
    · intro i
      rw [hS i]
      dsimp only
      cases R i <;> cases V i <;> simp [InStrictInterior,ofPair] <;> grind

-- Outside the fixed exact cover each row leaves one edge.
def residual (H : X → X → X → Prop) (R c : X → Bool) :=
  ∀ i j k, H i j k →
    (R i = true → c j ≠ c k) ∧
    (R j = true → c k ≠ c i) ∧
    (R k = true → c i ≠ c j)

theorem forward : ∀ a b c x y z : Bool,
    once false true a b c → once false true x y z →
    (a = true → x = false) → (b = true → y = false) → (c = true → z = false) →
    (a = true → y ≠ z) ∧ (b = true → z ≠ x) ∧ (c = true → x ≠ y) := by
  unfold once
  intros
  grind

theorem back : ∀ a b c x y z : Bool,
    once false true a b c →
    ((a = true → y ≠ z) ∧ (b = true → z ≠ x) ∧ (c = true → x ≠ y)) →
    once false true ((!a) && x) ((!b) && y) ((!c) && z) := by
  unfold once
  intros
  grind

theorem fixed_side {R : X → Bool} (hR : exactCover H R) :
    (∃ V, exactCover H V ∧ ∀ i, R i = true → V i = false) ↔
    ∃ c, residual H R c := by
  constructor
  · rintro ⟨V,hV,h⟩
    exact ⟨V,fun i j k t =>
      forward _ _ _ _ _ _ (hR i j k t) (hV i j k t) (h i) (h j) (h k)⟩
  · rintro ⟨c,h⟩
    refine ⟨fun i => (!(R i)) && c i,fun i j k t =>
      back _ _ _ _ _ _ (hR i j k t) (h i j k t),?_⟩
    intro i e
    simp [e]

#print axioms fixed_side
#print axioms square
#print axioms supports
end Overlap
