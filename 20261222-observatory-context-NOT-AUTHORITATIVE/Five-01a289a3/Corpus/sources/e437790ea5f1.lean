import Obelisk.Readings.Overlap
import ObeliskV6.Bridges.FormBoundary

/-! The chosen endpoint records determine a positive contribution in the remainder chart for any supplied reading. -/

/-! Recover the same invariant from the actual remainder form.
No chart orientation is fixed. The given chart only needs to read the point. -/
namespace FormOverlap
open Obelisk Endpoint Overlap ObeliskV6.Bridges.FormBoundary
set_option autoImplicit false
variable {Θ : Type} {a b : Rat}

theorem contribution (θ : Θ) (ha : 0 < a) (hab : a < b) (hb : b ≤ 1)
    {x y : Rat} (hx : x = a ∨ x = b) (hy : y = a ∨ y = b)
    (u v : Rat) (read : Reads (ofPair x y θ) u v) :
    max (4 * (remainderAt (ofPair x y θ) u v).det) 0 =
      if x=b ∧ y=a then b*b - a*a else 0 := by
  rw [det_at _ _ _ read]
  simp only [ofPair]
  have h : a*a < b*b := (lt_iff_sq a b (by grind) (by grind)).mp hab
  have e : a ≠ b := by grind
  rcases hx with rfl|rfl <;> rcases hy with rfl|rfl <;>
    simp [e,Ne.symm e] <;> grind

universe t
variable {X : Type t} {H : X → X → X → Prop}

theorem on_record (θ : Θ) (ha : 0 < a) (hab : a < b) (hb : b ≤ 1)
    (hu : Used H) (f : X → Rat × Rat)
    (h : ∀ i j k, H i j k → record a b (f i) (f j) (f k))
    (i : X) (u v : Rat) (hr : Reads (ofPair (f i).1 (f i).2 θ) u v) :
    let p := ofPair (f i).1 (f i).2 θ
    (0 < (remainderAt p u v).det ↔ InStrictInterior p) ∧
    max (4 * (remainderAt p u v).det) 0 =
      if (f i).1=b ∧ (f i).2=a then b*b - a*a else 0 := by
  have bins : ((f i).1 = a ∨ (f i).1 = b) ∧ ((f i).2 = a ∨ (f i).2 = b) := by
    obtain ⟨j,k,t | t | t⟩ := hu i
    all_goals
      have m := (margins _ _ _ _ _).mp (h _ _ _ t)
      unfold once at m
      grind
  have val := contribution θ ha hab hb bins.1 bins.2 u v hr
  refine ⟨?_,val⟩
  rw [(square θ ha hab hb bins.1 bins.2).1]
  have pos : a*a < b*b := (lt_iff_sq a b (by grind) (by grind)).mp hab
  split at val <;> grind

theorem sample :
    (remainderAt sampleCell (3/4) 0).det = -5/64 ∧
    (remainderAt sampleInteriorPt (1/2) 0).det = 5/64 := by
  decide +kernel

/-- A count on an enumeration of the names. The minimum theorem below
requires each name exactly once. -/
noncomputable def tally (names : List X) (p : X → Prop) : Nat :=
  letI := Classical.propDecidable
  names.countP (fun i => decide (p i))

def costs (names : List X) (H : X → X → X → Prop) (n : Nat) :=
  ∃ R V, exactCover H R ∧ exactCover H V ∧ tally names (fun i => R i = true ∧ V i = true) = n

def detCosts (θ : Θ) (a b : Rat) (names : List X) (H : X → X → X → Prop) (n : Nat) :=
  ∃ (f : X → Rat × Rat) (u v : X → Rat),
    (∀ i j k, H i j k → record a b (f i) (f j) (f k)) ∧
    (∀ i, Reads (ofPair (f i).1 (f i).2 θ) (u i) (v i)) ∧
    tally names (fun i => 0 < (remainderAt (ofPair (f i).1 (f i).2 θ) (u i) (v i)).det) = n

theorem cost_iff (θ : Θ) (ha : 0 < a) (hab : a < b) (hb : b ≤ 1) (hu : Used H)
    (names : List X) (n : Nat) : detCosts θ a b names H n ↔ costs names H n := by
  constructor
  · rintro ⟨f,u,v,h,hr,eq⟩
    obtain ⟨R,V,r,w,e⟩ := (supports θ ha hab hb hu (fun i =>
      0 < (remainderAt (ofPair (f i).1 (f i).2 θ) (u i) (v i)).det)).mp
      ⟨f,h,fun i => (on_record θ ha hab hb hu f h i _ _ (hr i)).1⟩
    exact ⟨R,V,r,w,(congrArg (tally names) (funext fun i => propext (e i).symm)).trans eq⟩
  · rintro ⟨R,V,r,w,eq⟩
    obtain ⟨f,h,e⟩ := (supports θ ha hab hb hu (fun i => R i = true ∧ V i = true)).mpr
      ⟨R,V,r,w,fun _ => Iff.rfl⟩
    let u := fun i => (ofPair (f i).1 (f i).2 θ).r
    have hr : ∀ i, Reads (ofPair (f i).1 (f i).2 θ) (u i) 0 := by
      intro i
      obtain ⟨j,k,t | t | t⟩ := hu i
      all_goals
        have m := (margins _ _ _ _ _).mp (h _ _ _ t)
        unfold once at m
        simp [Reads,u,ofPair]
        grind
    refine ⟨f,u,fun _ => 0,h,hr,?_⟩
    exact (congrArg (tally names) (funext fun i => propext
      ((on_record θ ha hab hb hu f h i _ _ (hr i)).1.trans (e i).symm))).trans eq

theorem minimum_overlap (θ : Θ) (ha : 0 < a) (hab : a < b) (hb : b ≤ 1) (hu : Used H)
    (names : List X) (_enumerates : names.Nodup ∧ ∀ i, i ∈ names)
    (hc : ∃ R, exactCover H R) :
    ∃ n, costs names H n ∧ detCosts θ a b names H n ∧
      ∀ k, costs names H k ∨ detCosts θ a b names H k → n ≤ k := by
  have eq := cost_iff θ ha hab hb hu names
  obtain ⟨R,h⟩ := hc
  have least (k : Nat) (hk : costs names H k) :
      ∃ n, costs names H n ∧ ∀ j, costs names H j → n ≤ j := by
    induction k using Nat.strongRecOn with
    | ind k ih =>
      by_cases ex : ∃ j, j < k ∧ costs names H j
      · obtain ⟨j,hj,c⟩ := ex
        exact ih j hj c
      · exact ⟨k,hk,fun j c => Nat.le_of_not_gt fun lt => ex ⟨j,lt,c⟩⟩
  obtain ⟨n,c,lo⟩ := least _ ⟨R,R,h,h,rfl⟩
  exact ⟨n,c,(eq n).mpr c,fun k e => lo k (e.elim id (eq k).mp)⟩

end FormOverlap
