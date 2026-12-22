import Obelisk
import Polar
import Project
import Twins
open QB QB.Space
open scoped Classical
noncomputable section
namespace Orbit
variable {V I N : Type} [Fintype V] [Fintype I] {q : ℤ}

/-- Every active endpoint is named. Additional selected points may also be named. -/
structure Sample (A : Space V) (h : V → ℤ) (p : N → V) : Prop where
  inj : Function.Injective p
  live : ∀ i, h (p i) = 1
  cover : ∀ x y, A.Full h x y = 1 → ∃ i, p i = y

/-- All ternary participants together generate the whole ambient space. -/
theorem Chart.supportSpans (C : Chart V q) (p : N → V)
    (cover : ∀ x y, C.A.Full C.h x y = 1 → ∃ i, p i = y) : Polar.Generates C.A p := by
  intro P _ names add
  have active (y : V) (h : ∃ x, C.edge x y) : P y := by
    obtain ⟨x,t⟩ := h
    obtain ⟨i,rfl⟩ := cover x y t
    exact names i
  obtain ⟨x,_,hx,_⟩ := C.twinMany
  have op (u : V) (hu : C.O u) : P u :=
    active _ ⟨x,C.flipEdge ((C.see x).mp hx _ hu)⟩
  have j : P C.j := by
    have h := add _ _ (op _ C.oa) (op _ (C.cutShiftJ C.oa))
    rwa [C.A.comm C.j C.a,C.A.cancel] at h
  have singular (y : V) (b : C.A.b C.j y = -1) (g : C.g y = 1) : P y := by
    obtain ⟨u,hu,v⟩ := (C.cutHits b).1
    have d : C.A.b C.j (C.A.add u y) = -1 := by
      rw [C.A.mul,C.A.sym C.j u,(C.cutPair hu).1,b,one_mul]
    have t : C.g (C.A.add u y) = 1 := by
      rw [C.c.base.2.2.1,(C.bitsO hu).2,g,v]; decide
    exact active y ⟨u,by simp [edge,Full,line,allBit,v,(C.bitsO hu).1,C.cutKept b g,C.cutKept d t]⟩
  have odd (y : V) (b : C.A.b C.j y = -1) : P y := by
    rcases C.c.base.2.1 y with g|g
    · exact singular y b g
    have v := singular (C.A.add C.j y) (by rw [C.A.radd,b])
      (by rw [C.c.base.2.2.1,C.f.gj,g,b]; decide)
    simpa only [C.A.cancel] using add _ _ j v
  intro y
  rcases C.A.unit C.j y with w|w
  · have e := (C.A.sym _ _).trans C.f.ej
    have v := odd (C.A.add C.e y) (by rw [C.A.mul,e,w,mul_one])
    simpa only [C.A.cancel] using add _ _ (odd _ e) v
  exact odd _ w

def positive (D : N → N → Bool) (i j k : N) :=
  D i j = true ∧ D k = plus (D i) (D j)

theorem endpointDecode (T : Table I) (m k : ℕ) (a : Minimum T m k)
    (p : N → T.V) (s : Sample T.space T.H p) :
    Polar.Generates T.space p ∧ Gives T.space T.H (positive (Polar.gram T.space p).D) := by
  obtain ⟨C,u,v⟩ := chartOf T m k a
  have g : Polar.Generates T.space p := by
    rw [←u]
    exact C.supportSpans p (by rw [u,v]; exact s.cover)
  refine ⟨g,p,s.inj,s.cover,fun i j t => ?_⟩
  simp only [s.live,true_and]
  exact Polar.readPositive g i j t

variable [Fintype N]
theorem endpointZero {X : Type} (J : X → Type) [∀ x, Fintype (J x)]
    (T : ∀ x, Table (J x)) (m k : X → ℕ) (a : ∀ x, Minimum (T x) (m x) (k x))
    (p : ∀ x, N → (T x).V) (s : ∀ x, Sample (T x).space (T x).H (p x)) :
    ∃ decode : {d // ∃ x, (Polar.gram (T x).space (p x)).D = d} →
      Catalogue × (N → N → N → Prop),
      ∀ x, decode ⟨(Polar.gram (T x).space (p x)).D,x,rfl⟩ =
        (orbit (T x).space (T x).H, fun i j t =>
          (T x).space.b (p x i) (p x j) = -1 ∧
          (T x).space.add (p x i) (p x j) = p x t) := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro x y h
  obtain ⟨g,u⟩ := endpointDecode _ _ _ (a x) _ (s x)
  obtain ⟨f,v⟩ := endpointDecode _ _ _ (a y) _ (s y)
  refine Prod.ext (orbit_eq.mpr ?_) ?_
  · rw [h] at u
    exact (orbitFromTriples _ _ _ _ _ _ (a x) (a y) _ u v).2
  funext i j t
  apply propext
  dsimp only
  rw [←Polar.readPositive g,←Polar.readPositive f]
  unfold Polar.tableSum
  rw [h]
end Orbit
end
