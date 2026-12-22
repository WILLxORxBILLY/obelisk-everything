import OrbitEquivalence

/-! The constructor is fixed before the output face family is given.
Moving orbits use the route with no line correction. A stationary
orbit uses only the internal fold constructed from an exchange line. -/
namespace Resolve
open Junction Cross Med TwistStudy
variable {t : Fin 2} (B : Box t) (s r : Bool)
variable {X : Type} (T : X → X) (x : X)

open Classical in
noncomputable def copyAt (R : Obj) (y : X) :=
  sheetAt R (decide (∃ i, act T x i = y ∧ bit i = true))

theorem copyLaw (a : Fourth T) (u : T x ≠ x) (R : Obj) (i : K4) :
    copyAt T x R (act T x i) = row R i := by
  classical
  unfold copyAt row
  have k : (∃ j, act T x j = act T x i ∧ bit j = true) ↔ bit i = true := by
    constructor
    · rintro ⟨j,h,e⟩
      exact (orbitBit T x a u h).symm.trans e
    · exact fun h => ⟨i,rfl,h⟩
  have f : decide (∃ j, act T x j = act T x i ∧ bit j = true) = bit i := by
    cases c : bit i <;> grind
  rw [f]

def Recipe (R : Obj) (D : X → Obj) :=
  (T x ≠ x ∧ ∀ i, D (act T x i) = row R i) ∨
  (T x = x ∧ ∃ p, Exchanges R p ∧ Strict p ∧ D = fun _ => folded R p)

def Generated :=
  ∃ D, Recipe T x (route B s r) D ∧ OnOrbit T x B s D ∧
    (∃ q, Splits T x (route B s r) D q) ∧
    ∀ H, OnOrbit T x B s H → EqOn T x D H

theorem moving (a : Fourth T) (u : T x ≠ x) : Generated B s r T x := by
  let R := route B s r
  let D := copyAt T x R
  have h := copyLaw T x a u R
  have f : OnOrbit T x B s D := by
    intro i
    unfold D
    rw [h,h,rowNext (fixedHalf B s r)]
    refine ⟨?_,rfl⟩
    have z : valid B s R := typed B s r
    obtain ⟨p,e⟩ := (square B s r).1
    unfold row sheetAt
    split
    · exact retype B s z e.1
    · exact z
  have n : Transport T R x D (fun _ => nil) := by
    refine ⟨?_,fun _ => rfl⟩
    intro i
    unfold D
    rw [h]
    exact (Cross.unit _).1
  exact ⟨D,Or.inl ⟨u,h⟩,f,⟨_,splitLaw T x a n⟩,fun _ => compareOutputs T x B s a f⟩

theorem stationary (a : Fourth T) (u : T x = x) (z : t = 0) :
    Generated B s r T x := by
  obtain ⟨p,e,k,b,_⟩ := (build B s r).mpr z
  let D := fun _ : X => folded (route B s r) p
  have h : Realized B s T D := ⟨fun _ => b.1 (),fun _ => b.2 ()⟩
  have f := restrict T x B s a h
  exact ⟨D,Or.inr ⟨u,p,e,k,rfl⟩,f,⟨_,allOrbits T x B s r a D h⟩,
    fun _ => compareOutputs T x B s a f⟩

theorem criterion (a : Fourth T) : Generated B s r T x ↔ t = 0 ∨ T x ≠ x := by
  constructor
  · rintro ⟨_,_,_,⟨_,h⟩,_⟩
    exact (classify B s r T x a).mp ⟨⟨_,h.units⟩,h.separable⟩
  · intro h
    by_cases u : T x = x
    · exact stationary B s r T x a u (h.resolve_right (fun k => k u))
    · exact moving B s r T x a u

/-- Even specifying the support and its action before the target
does not force a bulk. Existence and generation coincide on every orbit. -/
theorem exhaustive (a : Fourth T) :
    (∃ H, OnOrbit T x B s H) ↔ Generated B s r T x := by
  constructor
  · rintro ⟨H,h⟩
    by_cases u : T x = x
    · let F := fun _ : Unit => H x
      have w : H (T x) = rotF (H x) := (h 0).2
      rw [u] at w
      have q : Realized B s id F := ⟨fun _ => (h 0).1,fun _ => w⟩
      have z := (singleton Cross.Phases.clock16 B s r).mp (physical B s r id F q)
      exact stationary B s r T x a u z
    · exact moving B s r T x a u
  · rintro ⟨D,_,h,_⟩
    exact ⟨D,h⟩

def Exhausts := ∀ (Y : Type) (U : Y → Y), Fourth U →
  ∀ y, (∃ H, OnOrbit U y B s H) → Generated B s r U y

theorem always : Exhausts B s r :=
  fun _ U a y => (exhaustive B s r U y a).mp

theorem distinction (f : Bulk) (h : Blind f) (m : Matches f (Contact.repr t)) :
    Exhausts B s r ∧
    (Complete B s r ↔ Matches f twist) ∧
    (Generated B s r id () ↔ Matches f zero) ∧
    (Matches f twist ↔ ¬ ∃ d, Algebra (route B s r) (fun _ => ()) d) := by
  have q := (Contact.normal f h).2 t m
  have w : Fourth (id : Unit → Unit) := fun _ => rfl
  have v := classify B s r id () w
  have z := separable id () w
  have c : act id () = (fun _ => ()) := by funext i; exact fixed id () rfl i
  rw [c] at v z
  refine ⟨always B s r,(generated B s r).trans q.1,?_,?_⟩
  · rw [criterion B s r id () w,← q.2]
    simp
  · rw [← q.1]
    have k : (∃ d, Algebra (route B s r) (fun _ => ()) d) ↔ t = 0 := by
      simpa only [z,and_true,id_eq,ne_eq,not_true_eq_false,or_false] using v
    rw [k]
    omega

theorem controls (w : Contact.Window) :
    (Blind zero ∧ ¬ Matches zero twist ∧ Coherent (exampleBox 0) w ∧
      Exhausts (exampleBox 0) s r ∧ Generated (exampleBox 0) s r id ()) ∧
    (Blind twist ∧ ¬ Matches twist zero ∧ Coherent (exampleBox 1) w ∧
      Exhausts (exampleBox 1) s r ∧ ¬ Generated (exampleBox 1) s r id ()) := by
  obtain ⟨⟨a,_,b⟩,⟨c,_,d⟩⟩ := Cross.survival w
  have v : Fourth (id : Unit → Unit) := fun _ => rfl
  refine ⟨⟨a,b,Cross.all _ w,always _ _ _,stationary _ _ _ id () v rfl rfl⟩,
    ⟨c,d,Cross.all _ w,always _ _ _,?_⟩⟩
  rw [criterion _ _ _ _ _ v]
  simp

end Resolve
#print axioms Resolve.copyLaw
#print axioms Resolve.moving
#print axioms Resolve.stationary
#print axioms Resolve.criterion
#print axioms Resolve.exhaustive
#print axioms Resolve.always
#print axioms Resolve.distinction
#print axioms Resolve.controls
