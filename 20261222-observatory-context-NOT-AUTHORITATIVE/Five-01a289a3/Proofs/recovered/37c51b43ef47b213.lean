import Transvection
import Mathlib.FieldTheory.Finiteness

/-! At most three quarters of a finite binary space can be positive
against a single linear image. No symmetry, nondegeneracy or order
constraint is required until we interpret this as a count of triples. -/
set_option autoImplicit false
noncomputable section
namespace Otherness.Return.Quarter
open Finset
variable {V : Type} [AddCommGroup V] [Module F V]
variable (B : LinearMap.BilinForm F V) (J : V →ₗ[F] V)

def score (x : V) : F := B x (J x)
def polar (u v : V) : F := B u (J v) + B v (J u)

theorem split (x y : V) :
    score B J (x+y) = score B J x + score B J y + polar B J x y := by
  simp only [score,polar,map_add,LinearMap.add_apply]
  abel

theorem quartet (x u v : V) :
    score B J x + score B J (x+u) + score B J (x+v) + score B J (x+u+v) =
      polar B J u v := by
  have h : polar B J (x+u) v = polar B J x v + polar B J u v := by
    simp only [polar,map_add,LinearMap.add_apply]
    abel
  rw [split B J (x+u) v,split B J x v,h]
  calc
    _ = (score B J x + score B J x) + (score B J (x+u) + score B J (x+u)) +
        (score B J v + score B J v) + (polar B J x v + polar B J x v) + polar B J u v := by abel
    _ = _ := by simp only [double,zero_add]

def indicator (z : F) : ℕ := if z = 1 then 1 else 0

theorem odd : ∀ a b c d : F, a+b+c+d = 1 →
    indicator a + indicator b + indicator c + indicator d ≤ 3 := by decide +kernel

theorem complement : ∀ a : F, indicator a + indicator (a+1) = 1 := by decide +kernel

variable [Fintype V]

def count := Fintype.card {x : V // score B J x = 1}

theorem total : (∑ x, indicator (score B J x)) = count B J := by
  rw [count,Fintype.card_subtype,Finset.card_filter]
  rfl

theorem shifted (u : V) :
    (∑ x, indicator (score B J (x+u))) = count B J :=
  (Fintype.sum_equiv (Equiv.addRight u) _ (fun x => indicator (score B J x))
    (fun _ => rfl)).trans (total B J)

theorem curved {u v : V} (h : polar B J u v = 1) :
    4 * count B J ≤ 3 * Fintype.card V := by
  have point (x : V) : indicator (score B J x) + indicator (score B J (x+u)) +
      indicator (score B J (x+v)) + indicator (score B J (x+(u+v))) ≤ 3 := by
    rw [← add_assoc]
    exact odd _ _ _ _ ((quartet B J x u v).trans h)
  have sum := sum_le_sum (s := univ) (fun x _ => point x)
  simp only [sum_add_distrib,total,shifted,sum_const,card_univ,nsmul_eq_mul,Nat.cast_id] at sum
  omega

theorem flat (h : ∀ u v, polar B J u v = 0) :
    count B J = 0 ∨ 2 * count B J = Fintype.card V := by
  by_cases live : ∃ u, score B J u = 1
  · right
    obtain ⟨u,hu⟩ := live
    have point (x : V) :
        indicator (score B J x) + indicator (score B J (x+u)) = 1 := by
      rw [split,hu,h,add_zero]
      exact complement _
    have sum := Fintype.sum_congr _ _ point
    simp only [sum_add_distrib,total,shifted,sum_const,card_univ,nsmul_eq_mul,
      Nat.cast_id,mul_one] at sum
    omega
  · left
    have off (x : V) : indicator (score B J x) = 0 :=
      ite_eq_right (fun e => live ⟨x,e⟩)
    rw [← total]
    simp only [off,sum_const_zero]

theorem bound : 4 * count B J ≤ 3 * Fintype.card V := by
  by_cases h : ∃ u v, polar B J u v = 1
  · obtain ⟨u,v,h⟩ := h
    exact curved B J h
  · have off (u v : V) := (binary (polar B J u v)).resolve_right (fun e => h ⟨u,v,e⟩)
    rcases flat B J off with e|e <;> omega

theorem bound256 (size : Fintype.card V = 256) : count B J ≤ 192 := by
  have h := bound B J
  omega

theorem size8 [FiniteDimensional F V] (dim : Module.finrank F V = 8) :
    Fintype.card V = 256 := by
  rw [Module.card_eq_pow_finrank (K := F),dim]
  decide +kernel

end Otherness.Return.Quarter
#print axioms Otherness.Return.Quarter.quartet
#print axioms Otherness.Return.Quarter.curved
#print axioms Otherness.Return.Quarter.flat
#print axioms Otherness.Return.Quarter.bound
#print axioms Otherness.Return.Quarter.bound256
#print axioms Otherness.Return.Quarter.size8
