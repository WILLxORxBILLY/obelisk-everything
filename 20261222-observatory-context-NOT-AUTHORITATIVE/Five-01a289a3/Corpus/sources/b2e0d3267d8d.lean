import Recode
open Finset QB QB.Space
open scoped Classical
noncomputable section
namespace Orbit
variable {V W : Type} [Fintype V] [Fintype W] {q : ℤ}
variable {N I J : Type} [Fintype I] [Fintype J] [Fintype N]
omit [Fintype N] in
def graphOf (L : N → N → N → Prop) (x y : N) := ∃ z, L x y z
omit [Fintype N] in
theorem projEq {L R : N → N → N → Prop} (e : graphOf L = graphOf R) :
    projected L = projected R := by
  funext x y
  unfold graphOf at e
  unfold projected
  rw [show (∃ z, L x y z) ↔ (∃ z, R x y z) from Iff.of_eq (congrFun (congrFun e x) y)]
omit [Fintype N] in
theorem Chart.observe (C : Chart V q) (f : N → V)
    (cover : ∀ x y, C.A.Full C.h x y = 1 → ∃ j, f j = y)
    (T : N → N → N → Prop) (lines : ∀ i j k, T i j k ↔ C.tri (f i) (f j) (f k))
    (x y : N) : graphOf T x y ↔ C.edge (f x) (f y) := by
  constructor
  · rintro ⟨z,v⟩
    exact C.toEdge ((lines _ _ _).mp v)
  intro v
  obtain ⟨b,h,k,t⟩ := C.details v
  obtain ⟨z,m⟩ := cover _ _ (((C.A.reg C.h).2.2.1 _ _).trans v)
  exact ⟨z,(lines _ _ _).mpr ⟨b,h,k,by rwa [m],m.symm⟩⟩

omit [Fintype N] in
theorem Chart.liftGraph (C : Chart V q) (D : Chart W q) (T R : N → N → N → Prop)
    (t : Gives C.A C.h T) (r : Gives D.A D.h R) (same : graphOf T = graphOf R) :
    Same C.A C.h D.A D.h := by
  obtain ⟨f,i,c,l⟩ := t
  obtain ⟨g,j,d,u⟩ := r
  let P := fun x y => ∃ a, f a = x ∧ g a = y
  have left (x y : V) (z : W) (a : P x z) (b : P y z) : x = y := by
    obtain ⟨s,rfl,h⟩ := a
    obtain ⟨t,rfl,k⟩ := b
    exact congrArg f (j (h.trans k.symm))
  have right (x : V) (y z : W) (a : P x y) (b : P x z) : y = z := by
    obtain ⟨s,h,rfl⟩ := a
    obtain ⟨t,k,rfl⟩ := b
    exact congrArg g (i (h.trans k.symm))
  have size : Fintype.card V = Fintype.card W := by have := C.size.trans D.size.symm; omega
  obtain ⟨F,v⟩ := enlarge size P left right
  have m (a : N) : F (f a) = g a := v _ _ ⟨a,rfl,rfl⟩
  have eq (a b : N) : C.edge (f a) (f b) ↔ D.edge (g a) (g b) := by
    rw [←C.observe f c T l,←D.observe g d R u,same]
  have pair (x y : V) : C.edge x y ↔ D.edge (F x) (F y) := by
    constructor
    · intro h
      obtain ⟨a,rfl⟩ := c _ _ (C.flipEdge h)
      obtain ⟨b,rfl⟩ := c _ _ h
      rw [m,m]; exact (eq _ _).mp h
    intro h
    obtain ⟨a,ha⟩ := d _ _ (D.flipEdge h)
    obtain ⟨b,hb⟩ := d _ _ h
    rw [← F.injective ((m a).trans ha),← F.injective ((m b).trans hb)]
    exact (eq _ _).mpr (by rwa [ha,hb])
  apply Shadow.restores (C := C) (D := D)
  refine ⟨F,?_⟩
  intro x y
  have k := pair x y
  unfold edge at k
  rcases (C.A.reg C.h).2.2.2 x y with h|⟨h,_⟩ <;>
    rcases (D.A.reg D.h).2.2.2 (F x) (F y) with w|⟨w,_⟩ <;> omega

theorem orbitFromPairs (A : Table I) (B : Table J) (m k n l : ℕ)
    (a : Minimum A m k) (b : Minimum B n l) (T R : N → N → N → Prop)
    (t : Gives A.space A.H T) (r : Gives B.space B.H R) (same : graphOf T = graphOf R) :
    (2:ℤ)^m = 2^n ∧ Same A.space A.H B.space B.H := by
  have size := sameSize _ _ a.big b.big (by
    rw [←a.equality,←b.equality,←readCount _ _ T t,←readCount _ _ R r,projEq same])
  obtain ⟨C,x,y⟩ := chartOf A m k a
  have v := chartOf B n l b
  rw [←size] at v
  obtain ⟨D,x',y'⟩ := v
  refine ⟨size,?_⟩
  rw [←x,←y] at t ⊢
  rw [←x',←y'] at r ⊢
  exact C.liftGraph D T R t r same

theorem shadowZero {X : Type} (I : X → Type) [∀ x, Fintype (I x)]
    (T : ∀ x, Table (I x)) (m k : X → ℕ) (a : ∀ x, Minimum (T x) (m x) (k x))
    (L : X → N → N → N → Prop) (r : ∀ x, Gives (T x).space (T x).H (L x)) :
    ∃ decode : {g // ∃ x, graphOf (L x) = g} → Catalogue,
      ∀ x, decode ⟨graphOf (L x),x,rfl⟩ = orbit (T x).space (T x).H := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro x y v
  exact orbit_eq.mpr (orbitFromPairs _ _ _ _ _ _ (a x) (a y) _ _ (r x) (r y) v).2
