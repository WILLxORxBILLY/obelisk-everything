import Unique
import Mathlib.Tactic.FieldSimp

/-!
Equality on every output direction is exactly equality of the associated
positive ray. No global frame is part of the query. The proof evaluates
basis vectors to compare representatives.
-/
namespace ExchangeIncidence
open Obelisk.ExteriorField
noncomputable section

structure Frame where
  a : P
  b : P
  p : P
  ok : Proper a b p

namespace Frame

def act (f : Frame) := J f.a f.b f.p
def value (f : Frame) := Q f.a f.b f.p
def A (f : Frame) := bracket f.b f.p ^ 2 * f.a.v ^ 2 + bracket f.a f.p ^ 2 * f.b.v ^ 2
def B (f : Frame) := -(bracket f.b f.p ^ 2 * f.a.u * f.a.v +
                        bracket f.a f.p ^ 2 * f.b.u * f.b.v)
def C (f : Frame) := bracket f.b f.p ^ 2 * f.a.u ^ 2 + bracket f.a f.p ^ 2 * f.b.u ^ 2

theorem read (f : Frame) (t : P) : f.value t = formAt f.A f.B f.C t := by
  simp only [value,Q,A,B,C,formAt,bracket]
  ring

theorem positive (f : Frame) : 0 < f.A ∧ 0 < f.A*f.C - f.B^2 := by
  apply (all_interior ..).mpr
  exact ⟨f.a,f.b,f.p,f.ok,1,one_pos,fun w => by rw [one_mul]; exact f.read w⟩

theorem action (f : Frame) (t : P) :
    f.act t = ⟨-2*(f.B*t.u+f.C*t.v), 2*(f.A*t.u+f.B*t.v)⟩ := by
  have u := evaluate f.a f.b f.p t ⟨0,1⟩
  have v := evaluate f.a f.b f.p t ⟨1,0⟩
  simp only [bracket,mul_one,mul_zero,sub_zero,zero_sub] at u v
  unfold act
  apply (Port.mk.injEq ..).mpr
  constructor
  · change (J f.a f.b f.p t).u = -2*(f.B*t.u+f.C*t.v)
    rw [u]
    simp only [B,C,bracket]
    ring
  · change (J f.a f.b f.p t).v = 2*(f.A*t.u+f.B*t.v)
    simp only [A,B,bracket]
    linear_combination -v

/-- Directions of all answers agree exactly on each positive ray. -/
theorem exact_ray (f g : Frame) :
    (∀ t, Match (f.act t) (g.act t)) ↔
    (∃ k : ℝ, 0 < k ∧ ∀ t, f.value t = k * g.value t) := by
  constructor
  · intro agree
    have r := agree ⟨1,0⟩
    have s := agree ⟨0,1⟩
    have w := agree ⟨1,1⟩
    simp only [Match,action,bracket] at r s w
    have ab : f.B*g.A = f.A*g.B := by linear_combination -r/4
    have ac : f.C*g.A = f.A*g.C := by linear_combination -(w-r-s)/4
    refine ⟨f.A/g.A,div_pos f.positive.1 g.positive.1,?_⟩
    intro t
    rw [read,read,div_mul_eq_mul_div,eq_div_iff g.positive.1.ne']
    unfold formAt
    linear_combination 2*t.u*t.v*ab + t.v^2*ac
  · rintro ⟨k,_,e⟩ t
    have a : f.A = k*g.A := by simpa [read,formAt] using e ⟨1,0⟩
    have c : f.C = k*g.C := by simpa [read,formAt] using e ⟨0,1⟩
    have h := e ⟨1,1⟩
    simp only [read, formAt, a, c] at h
    have b : f.B = k*g.B := by linear_combination h/2
    simp only [Match,action,bracket,a,b,c]
    ring
end Frame
end
end ExchangeIncidence
#print axioms ExchangeIncidence.Frame.exact_ray

