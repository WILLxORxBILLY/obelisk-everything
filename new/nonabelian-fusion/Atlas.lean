import Compact
import Kummer
/- The simultaneous root groupoid over the anchored ratio compactification.
Multipliers are retained over zero even though the root coordinate vanishes. -/
set_option autoImplicit false
noncomputable section
open Filter Topology Set
namespace Stable
variable {I : Type}
instance [Fintype I] : Finite (Edge I) :=
  Finite.of_injective Edge.S (by rintro ⟨_,_,_⟩ ⟨_,_,_⟩ h; congr)
abbrev Index (I : Type) := (e : Edge I) → e.Frame
def patch (i : Index I) := {x : Ambient I | ∀ e : Edge I, e.valid (i e) x}
variable {x : Ambient I} {i j k : Index I}
theorem patchOpen [Fintype I] (i : Index I) : IsOpen (patch i) :=
  isOpen_iff_mem_nhds.mpr fun x hx => by
    change ∀ᶠ y in 𝓝 x, ∀ e : Edge I, e.valid (i e) y
    exact eventually_all.mpr fun e => e.openFrame _ (hx e)

theorem patchCover [Fintype I] (hx : x ∈ base I) : ∃ i, x ∈ patch i := by
  have h (e : Edge I) : ∃ p : e.Frame, e.valid p x := by
    by_cases g : e.node x
    · obtain ⟨p,hp⟩ := e.covers hx g
      exact ⟨some p,hp⟩
    · exact ⟨none,g⟩
  choose i hi using h
  exact ⟨i,hi⟩

structure Object (x : Ambient I) where
  i : Index I
  mem : x ∈ base I
  valid : x ∈ patch i
  s : Edge I → ℂ
  root : ∀ e, s e ^ 5 = e.t (i e) x

theorem surj [Fintype I] : Nonempty (Object x) ↔ x ∈ base I := by
  refine ⟨fun h => h.some.mem,fun h => ?_⟩
  obtain ⟨i,hi⟩ := patchCover h
  choose s hs using fun e : Edge I => RootModel.root (e.t (i e) x)
  exact ⟨⟨i,h,hi,s,hs⟩⟩

structure Arrow (A B : Object x) where
  m : Edge I → ℂ
  pow : ∀ e, m e ^ 5 = e.u (A.i e) (B.i e) x
  map : ∀ e, m e * A.s e = B.s e

variable {A B C D : Object x}

theorem vanish (A : Object x) (e : Edge I) : A.s e = 0 ↔ e.node x := by
  rw [← Edge.zero A.mem (A.valid e),← A.root]
  simp

namespace Arrow
@[ext] theorem ext {f g : Arrow A B} (h : ∀ e, f.m e = g.m e) : f = g := by
  cases f; cases g; congr; exact funext h

theorem nz (f : Arrow A B) (e : Edge I) : f.m e ≠ 0 := by
  intro h
  have := (f.pow e).symm
  rw [h,zero_pow (by decide : 5 ≠ 0)] at this
  exact Edge.invertible A.mem (A.valid e) (B.valid e) this

def id (A : Object x) : Arrow A A :=
  ⟨fun _ => 1,fun e => by rw [one_pow,Edge.unit A.mem (A.valid e)],fun _ => one_mul _⟩

def comp (g : Arrow B C) (f : Arrow A B) : Arrow A C where
  m e := g.m e * f.m e
  pow e := by rw [mul_pow,g.pow,f.pow,Edge.cocycle A.mem (A.valid e) (B.valid e) (C.valid e)]
  map e := by rw [mul_assoc,f.map,g.map]

def inv (f : Arrow A B) : Arrow B A where
  m e := (f.m e)⁻¹
  pow e := by
    rw [inv_pow,f.pow]
    exact inv_eq_of_mul_eq_one_left ((Edge.cocycle A.mem (A.valid e) (B.valid e)
      (A.valid e)).trans (Edge.unit A.mem (A.valid e)))
  map e := by rw [← f.map,inv_mul_cancel_left₀ (f.nz e)]

theorem assoc (h : Arrow C D) (g : Arrow B C) (f : Arrow A B) :
    (h.comp g).comp f = h.comp (g.comp f) := ext fun _ => mul_assoc _ _ _
theorem left (f : Arrow A B) : (id B).comp f = f := ext fun _ => one_mul _
theorem right (f : Arrow A B) : f.comp (id A) = f := ext fun _ => mul_one _
theorem cancel (f : Arrow A B) : f.inv.comp f = id A := ext fun e => inv_mul_cancel₀ (f.nz e)
theorem cancel' (f : Arrow A B) : f.comp f.inv = id B := ext fun e => mul_inv_cancel₀ (f.nz e)

theorem connected (A B : Object x) : Nonempty (Arrow A B) := by
  have h (e : Edge I) : ∃ m : ℂ, m^5 = e.u (A.i e) (B.i e) x ∧ m * A.s e = B.s e := by
    have t := Edge.transition A.mem (A.valid e) (B.valid e)
    rw [← A.root,← B.root] at t
    by_cases a : A.s e = 0
    · obtain ⟨m,hm⟩ := RootModel.root (e.u (A.i e) (B.i e) x)
      exact ⟨m,hm,by rw [a,mul_zero, (vanish B e).mpr ((vanish A e).mp a)]⟩
    · refine ⟨B.s e / A.s e,?_,div_mul_cancel₀ _ a⟩
      rw [div_pow,div_eq_iff (pow_ne_zero 5 a)]
      exact t.symm
  choose m hm using h
  exact ⟨⟨m,fun e => (hm e).1,fun e => (hm e).2⟩⟩

def stabilizer (A : Object x) :
    Arrow A A ≃ {m : Edge I → ℂ // ∀ e, m e ^ 5 = 1 ∧ (¬ e.node x → m e = 1)} where
  toFun f := ⟨f.m,fun e => ⟨(f.pow e).trans (Edge.unit A.mem (A.valid e)), fun h =>
    mul_right_cancel₀ (mt (vanish A e).mp h) ((f.map e).trans (one_mul _).symm)⟩⟩
  invFun m := ⟨m.val,fun e => (m.property e).1.trans (Edge.unit A.mem (A.valid e)).symm,
    fun e => by
      by_cases g : e.node x
      · rw [(vanish A e).mpr g,mul_zero]
      · rw [(m.property e).2 g,one_mul]⟩
  left_inv _ := rfl
  right_inv _ := rfl
end Arrow

variable {X : Type} [NormedAddCommGroup X] [NormedSpace ℂ X] {y : X} {f : X → Ambient I}

/-- Analytic test plots use just the finite anchored ratios. -/
structure Plot (f : X → Ambient I) (y : X) : Prop where
  nearby : ∀ᶠ z in 𝓝 y, f z ∈ base I
  cont : ContinuousAt f y
  ana : ∀ a i k, ok a i k (f y) → AnalyticAt ℂ (r a i k ∘ f) y

namespace Plot
variable {e : Edge I} {p q : e.Frame}
theorem equation (h : Plot f y) (hp : e.valid p (f y)) :
    AnalyticAt ℂ (e.t p ∘ f) y := by
  cases p with
  | none => exact analyticAt_const
  | some i => exact h.ana _ _ _ (show e.Good i (f y) from hp).mid

theorem multiplier (h : Plot f y) (hp : e.valid p (f y)) (hq : e.valid q (f y)) :
    AnalyticAt ℂ (e.u p q ∘ f) y := by
  cases p with
  | none => exact h.equation hq
  | some i =>
    change e.Good i (f y) at hp
    cases q with
    | none => exact (h.ana _ _ _ hp.mid).inv (mt (e.divisor h.nearby.self_of_nhds i hp).mp hq)
    | some j => exact (h.ana _ _ _ (hp.inn j.1)).mul (h.ana _ _ _ (hp.ext j.2))

def system (f : X → Ambient I) (i : Index I) (e : Edge I) := e.t (i e) ∘ f

theorem lift [Fintype I] (h : Plot f y) {a b : Object (f y)} (g : Arrow a b) :
    ∃ L : Edge I → X → ℂ, (∀ e, Kummer.Branch y (e.u (a.i e) (b.i e) ∘ f) (L e) ∧
      L e y = g.m e) ∧ ∃ U : Set X, IsOpen U ∧ y ∈ U ∧
      Kummer.Sheet U (system f a.i) (system f b.i) L ∧
      ∀ z ∈ U, ∀ e : Edge I, L e z ^ 5 = e.u (a.i e) (b.i e) (f z) := by
  apply Kummer.overlapAt (fun e => h.multiplier (a.valid e) (b.valid e))
    (fun e => Edge.invertible a.mem (a.valid e) (b.valid e)) _ g.pow
  intro e
  filter_upwards [h.nearby,h.cont.eventually ((patchOpen a.i).eventually_mem a.valid),
    h.cont.eventually ((patchOpen b.i).eventually_mem b.valid)] with z hz ha hb
  exact Edge.transition hz (ha e) (hb e)
end Plot
#print axioms patchOpen
#print axioms patchCover
#print axioms surj
#print axioms Arrow.assoc
#print axioms Arrow.cancel
#print axioms Arrow.connected
#print axioms Arrow.stabilizer
#print axioms Plot.equation
#print axioms Plot.multiplier
#print axioms Plot.lift
end Stable
