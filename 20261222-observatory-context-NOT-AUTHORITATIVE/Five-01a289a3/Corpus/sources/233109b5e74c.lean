import Probe
open Finset QB QB.Space
open scoped Classical
noncomputable section
namespace Orbit
variable {V W : Type} [Fintype V] [Fintype W] {q : ℤ}
variable {N : Type} [Fintype N]
def Chart.quartets (C : Chart V q) (R : N → N → N → N → Prop) :=
  ∃ f : N → V, Function.Injective f ∧ (∀ x, C.U x ↔ ∃ i, f i = x) ∧
    ∀ i j k l, R i j k l ↔ C.repeatPair (f i) (f j) (f k) (f l)

theorem Chart.quartetSize (C : Chart V q) (R : N → N → N → N → Prop) (r : C.quartets R) :
    4*(Fintype.card N : ℤ) = q := by
  obtain ⟨f,inj,hit,_⟩ := r
  have v := C.survivors
  rw [sum_boole] at v
  change 4*((univ.filter C.U).card : ℤ) = q at v
  have c : univ.filter C.U = univ.image f := by ext; simp [hit]
  rwa [c,card_image_of_injective _ inj,card_univ] at v

theorem quartetRigid {t : ℤ} (C : Chart V q) (D : Chart W t) (R : N → N → N → N → Prop)
    (r : C.quartets R) (s : D.quartets R) : Same C.A C.h D.A D.h := by
  have eq := (C.quartetSize R r).symm.trans (D.quartetSize R s)
  subst t
  obtain ⟨f,i,v,l⟩ := r
  obtain ⟨g,j,w,k⟩ := s
  have card : Fintype.card V = Fintype.card W := by have := C.size.trans D.size.symm; omega
  let P := fun x y => ∃ u, f u = x ∧ g u = y
  have a (x y : V) (z : W) (p : P x z) (h : P y z) : x = y := by
    obtain ⟨u,rfl,b⟩ := p
    obtain ⟨t,rfl,c⟩ := h
    exact congrArg f (j (b.trans c.symm))
  have b (x : V) (y z : W) (p : P x y) (h : P x z) : y = z := by
    obtain ⟨u,b,rfl⟩ := p
    obtain ⟨t,c,rfl⟩ := h
    exact congrArg g (i (b.trans c.symm))
  obtain ⟨F,e⟩ := enlarge card P a b
  have m : ∀ u, F (f u) = g u := fun u => e _ _ ⟨u,rfl,rfl⟩
  apply sketchRigid (C := C) (D := D)
  refine ⟨F,?_,?_⟩
  · intro x
    simp only [v,w,←m,F.injective.eq_iff]
  · intro x y z t hx hy hz ht
    obtain ⟨u,rfl⟩ := (v x).mp hx
    obtain ⟨o,rfl⟩ := (v y).mp hy
    obtain ⟨p,rfl⟩ := (v z).mp hz
    obtain ⟨d,rfl⟩ := (v t).mp ht
    rw [m,m,m,m,←l,←k]

theorem quartetZero {X : Type} (V : X → Type) [∀ x, Fintype (V x)] (q : X → ℤ)
    (C : ∀ x, Chart (V x) (q x)) (read : X → N → N → N → N → Prop)
    (r : ∀ x, (C x).quartets (read x)) :
    ∃ decode : {l // ∃ x, read x = l} → Catalogue,
      ∀ x, decode ⟨read x,x,rfl⟩ = orbit (C x).A (C x).h := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro x y v
  exact orbit_eq.mpr (quartetRigid _ _ _ (r x) (by rw [v]; exact r y))

def Chart.high (C : Chart V q) (p : V) :=
  q+2 < deg (C.A.Full C.h) p ∧ ∃ x, deg (C.A.Full C.h) p < deg (C.A.Full C.h) x

theorem Chart.high_iff (C : Chart V q) (p : V) : C.high p ↔ C.O p := by
  have h := (C.A.exceptional C.h C.g q C.big C.size C.hu C.e C.c).2
  rw [Chart.high,Chart.O,C.A.insertionFromDegree C.h C.g q C.big C.size C.hu C.c.base
    C.c.added C.c.removed C.c.noRepeat C.c.noInternal]
  apply and_congr_right
  intro _
  refine ⟨?_,fun n => ⟨C.e,h p n⟩⟩
  rintro ⟨x,v⟩ rfl
  exact lt_asymm v (h x (fun e => by rw [e] at v; omega))

def Chart.seen (C : Chart V q) (x : V) := ∀ p, C.high p → ∃ z, C.tri p x z

theorem Chart.extract (C : Chart V q) :
    C.quartets (fun (x y z w : {x // C.seen x}) => ∃ p r a b, C.high p ∧ C.high r ∧
      C.tri p x a ∧ C.tri r y a ∧ C.tri p z b ∧ C.tri r w b) := by
  refine ⟨Subtype.val,Subtype.val_injective,?_,?_⟩
  · intro x
    rw [C.visible]
    simp [Chart.seen,C.high_iff,Chart.all]
  · intro i j k l
    simp only [C.high_iff,Chart.repeatPair]
