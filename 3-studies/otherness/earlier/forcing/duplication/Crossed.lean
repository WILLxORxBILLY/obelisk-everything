import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.Module.Basic
import Mathlib.Tactic.Linarith

/-!
One joint test of the proposed outputs asks for left first and right second.
Only its impossibility on the endpoints and its possibility on independent
copies of the combined input matter. The null implication is an extra
condition on a composite experiment, not an axiom on bare ports.
-/
namespace Obelisk.Duplication.Crossed

/-- No numbers or linear structure on the alternatives. -/
theorem no_crossed_test {P : Type*} (l r u : P)
    (left right : P → Prop) (hl : ¬ right l) (hr : ¬ left r)
    (hu : left u ∧ right u) (test : P → Prop)
    (null : ¬ test l → ¬ test r → ¬ test u)
    (copies : ∀ v, v = l ∨ v = r ∨ v = u → (test v ↔ left v ∧ right v)) : False := by
  have a : ¬ test l := fun h => hl ((copies l (.inl rfl)).mp h).2
  have b : ¬ test r := fun h => hr ((copies r (.inr (.inl rfl))).mp h).1
  exact null a b ((copies u (.inr (.inr rfl))).mpr hu)

/-- The fixed-label signed-record law, pooled by possibility (OR).
For a given label z, take A x to mean test (z + H x). Only the
instances (x,0), (y,0) and (x,y) are used. -/
theorem exchange_null {P : Type*} [AddGroup P] (test A : P → Prop)
    (move : ∀ a b, (test (a+b) ∨ test (a-b)) ↔ (A a ∨ A b)) (x y : P) :
    ¬ test x → ¬ test y → ¬ test (x+y) := by
  have old (v : P) (h : A v) : test v := by
    have hit := (move v 0).mpr (.inl h)
    simpa using hit
  intro hx hy h
  exact ((move x y).mp (.inl h)).elim (fun a => hx (old x a)) (fun b => hy (old y b))

theorem no_exchange_copy {P : Type*} [AddGroup P] (x y : P)
    (left right : P → Prop) (hx : ¬ right x) (hy : ¬ left y)
    (hu : left (x+y) ∧ right (x+y)) (test A : P → Prop)
    (move : ∀ a b, (test (a+b) ∨ test (a-b)) ↔ (A a ∨ A b))
    (copies : ∀ v, v = x ∨ v = y ∨ v = x+y → (test v ↔ left v ∧ right v)) : False :=
  no_crossed_test x y (x+y) left right hx hy hu test (exchange_null test A move x y) copies

/-- One instance of the prior parallelogram pooling identity suffices to
supply the null condition for a positive-weight outcome. -/
theorem pooling_null {P : Type*} (w : P → ℝ) (l r u v : P)
    (pool : w u + w v = 2*w l + 2*w r) (nonneg : 0 ≤ w v) :
    ¬ (0 < w l) → ¬ (0 < w r) → ¬ (0 < w u) := by
  intro hl hr hu
  linarith

section Rays
variable {K : Type*} [Field K] {E : Type*} [AddCommGroup E] [Module K E]

/-- Four joint coordinates LL, LR, RL, RR. An arbitrary nonzero residual
vector can encode both a change of scale and input-dependent garbage. -/
abbrev Out (E : Type*) := (E × E) × (E × E)

def independent (v : K × K) (g : E) : Out E :=
  (((v.1*v.1) • g, (v.1*v.2) • g), ((v.2*v.1) • g, (v.2*v.2) • g))

def Copies (f : K × K → Out E) (v : K × K) : Prop :=
  ∃ g : E, g ≠ 0 ∧ f v = independent v g

/-- Additivity on one sum is sufficient. LR alone distinguishes the
independent two-copy target from every additive extension. -/
theorem no_three (f : K × K → Out E)
    (add : f (1,1) = f (1,0) + f (0,1))
    (l : Copies f (1,0)) (r : Copies f (0,1)) : ¬ Copies f (1,1) := by
  obtain ⟨a,_,ha⟩ := l
  obtain ⟨b,_,hb⟩ := r
  rintro ⟨c,hc,he⟩
  rw [he,ha,hb] at add
  have cross := congrArg (fun p : Out E => p.1.2) add
  apply hc
  simpa [independent] using cross

/-- No garbage. Each of the three rays may have its own nonzero scale. -/
theorem no_three_scalar (f : K × K → Out K)
    (add : f (1,1) = f (1,0) + f (0,1))
    (l : Copies f (1,0)) (r : Copies f (0,1)) : ¬ Copies f (1,1) :=
  no_three f add l r

/-- The two definite inputs alone admit an additive copier. -/
def correlate (v : K × K) : Out K := ((v.1,0),(0,v.2))

theorem endpoints :
    (∀ x y : K × K, correlate (x+y) = correlate x + correlate y) ∧
    Copies (correlate (K:=K)) (1,0) ∧ Copies (correlate (K:=K)) (0,1) := by
  refine ⟨fun x y => ?_,⟨1,one_ne_zero,?_⟩,⟨1,one_ne_zero,?_⟩⟩ <;>
    simp [correlate,independent]
end Rays
end Obelisk.Duplication.Crossed
#print axioms Obelisk.Duplication.Crossed.no_crossed_test
#print axioms Obelisk.Duplication.Crossed.exchange_null
#print axioms Obelisk.Duplication.Crossed.no_exchange_copy
#print axioms Obelisk.Duplication.Crossed.pooling_null
#print axioms Obelisk.Duplication.Crossed.no_three
#print axioms Obelisk.Duplication.Crossed.no_three_scalar
#print axioms Obelisk.Duplication.Crossed.endpoints
