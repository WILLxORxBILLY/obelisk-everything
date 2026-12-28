import ForcedSquares
import Completion

/-!
The eight-element table has the universal property for the given
active products. The target can be any group. The map of the six states
need not be injective, and no value of their inactive products is assumed.
-/
set_option autoImplicit false
namespace Universal
open Triad Triad.Completion
open ForcedSquares (Preserves sign)

variable {G : Type*} [Group G] {t : Table} {f : V → G}

/-- A multiplicative map agreeing with the six specified values. -/
def Extends (t : Table) (f : V → G) (F : E → G) : Prop :=
  (∀ x, F (embed x) = f x) ∧ (∀ u v, F (prod t u v) = F u * F v)

/-- The two missing values are the identity and the common flip. -/
def extend (f : V → G) (u : E) : G :=
  if u.2 = O then (if u.1 then sign f else 1) else f (u.1,label u.2)

theorem at_embed (x : V) : extend f (embed x) = f x := by
  simp [extend,embed,(labels.1 x.2).1,(labels.1 x.2).2]

theorem at_central (s : Bool) : extend f (central s) = if s then sign f else 1 := by
  cases s <;> rfl

theorem at_one : extend f one = 1 := rfl
theorem at_minus : extend f minus = sign f := rfl

theorem cases_E (u : E) : u = one ∨ u = minus ∨ ∃ x, u = embed x := by
  by_cases eq : u.2 = O
  · obtain ⟨s,w⟩ := u
    change w = O at eq
    subst w
    cases s
    · exact .inl rfl
    · exact .inr (.inl rfl)
  · obtain ⟨x,hx⟩ := (image u).mpr eq
    exact .inr (.inr ⟨x,hx.symm⟩)

theorem same_meaning (x y : V) (a : ¬ Active x y) : y = x ∨ y = flip x := by
  obtain ⟨b,i⟩ := x
  obtain ⟨c,j⟩ := y
  have eq : i = j := not_ne_iff.mp a
  subst j
  cases b <;> cases c <;> first | exact .inl rfl | exact .inr rfl

variable (h : Preserves t f)
include h

theorem neg_values (u : E) :
    extend f (neg u) = sign f * extend f u ∧ extend f (neg u) = extend f u * sign f := by
  rcases cases_E u with rfl | rfl | ⟨x,rfl⟩
  · change extend f minus = _ ∧ extend f minus = _
    rw [at_minus,at_one,mul_one,one_mul]
    exact ⟨rfl,rfl⟩
  · change extend f one = _ ∧ extend f one = _
    rw [at_one,at_minus,← pow_two,ForcedSquares.sign_sq h]
    exact ⟨rfl,rfl⟩
  · change extend f (embed (flip x)) = _ ∧ extend f (embed (flip x)) = _
    rw [at_embed,at_embed]
    exact ⟨ForcedSquares.flip_left h x,ForcedSquares.flip_right h x⟩

theorem square_value (x : V) : extend f (prod t (embed x) (embed x)) = f x * f x := by
  rw [lift_square,at_central,← pow_two,ForcedSquares.square h]

theorem pair_value (x y : V) : extend f (prod t (embed x) (embed y)) = f x * f y := by
  by_cases a : Active x y
  · rw [active_embed t x y a,at_embed,h x y a]
  rcases same_meaning x y a with rfl | rfl
  · exact square_value h _
  · have flip_eq : embed (flip x) = prod t (embed x) minus :=
      (sign_action t (embed x)).2.symm
    rw [flip_eq,← associative,(sign_action t _).2,(neg_values h _).2,square_value h,
      ForcedSquares.flip_right h,mul_assoc]

theorem multiplicative (u v : E) : extend f (prod t u v) = extend f u * extend f v := by
  rcases cases_E u with rfl | rfl | ⟨x,rfl⟩
  · rw [(identity t v).1,at_one,one_mul]
  · rw [(sign_action t v).1,at_minus]
    exact (neg_values h v).1
  rcases cases_E v with rfl | rfl | ⟨y,rfl⟩
  · rw [(identity t _).2,at_one,mul_one]
  · rw [(sign_action t _).2,at_minus]
    exact (neg_values h _).2
  · rw [at_embed,at_embed]
    exact pair_value h x y

omit h

/-- Agreement on generators and multiplication forces both missing values. -/
theorem extension_unique {F : E → G} (hf : Extends t f F) : F = extend f := by
  obtain ⟨base,mult⟩ := hf
  funext u
  rcases cases_E u with rfl | rfl | ⟨x,rfl⟩
  · rw [at_one]
    apply mul_left_cancel (a := F one)
    rw [← mult,(identity t one).1,mul_one]
  · rw [at_minus]
    apply mul_left_cancel (a := f x0)
    have eq : prod t (embed x0) minus = embed (flip x0) := (sign_action t (embed x0)).2
    have val := congrArg F eq
    rw [mult,base,base] at val
    rw [val,sign,ForcedSquares.delta,mul_inv_cancel_left]
  · rw [base,at_embed]

theorem universal (h : Preserves t f) : ∃! F : E → G, Extends t f F :=
  ⟨extend f,⟨fun _ => at_embed _,multiplicative h⟩,fun _ hf => extension_unique hf⟩

theorem active_iff : Preserves t f ↔ ∃! F : E → G, Extends t f F := by
  refine ⟨universal,?_⟩
  rintro ⟨F,⟨base,mult⟩,_⟩ x y a
  rw [← base,← active_embed t x y a,mult,base,base]

/-- A realization separating the six original states separates all eight. -/
theorem injective_iff (h : Preserves t f) :
    Function.Injective (extend f) ↔ Function.Injective f := by
  constructor
  · intro inj x y eq
    apply Triad.Completion.injective
    apply inj
    rwa [at_embed,at_embed]
  · intro inj
    have kernel (u : E) (hu : extend f u = 1) : u = one := by
      rcases cases_E u with rfl | rfl | ⟨x,rfl⟩
      · rfl
      · exact (ForcedSquares.nontrivial h inj (at_minus.symm.trans hu)).elim
      · rw [at_embed] at hu
        let z : V := (false,cycle x.2)
        have a : Active z x := ForcedSquares.active_witness x
        have eq : mul t z x = z := inj (by rw [h z x a,hu,mul_one])
        exact ((active_output t z x a).1 (congrArg Prod.snd eq)).elim
    intro u v eq
    have trivial : prod t u (inv t v) = one := by
      apply kernel
      rw [multiplicative h,eq,← multiplicative h,(inverse t v).2,at_one]
    calc
      u = prod t u one := (identity t u).2.symm
      _ = prod t u (prod t (inv t v) v) := by rw [(inverse t v).1]
      _ = v := by rw [← associative,trivial,(identity t v).1]

#print axioms multiplicative
#print axioms extension_unique
#print axioms universal
#print axioms active_iff
#print axioms injective_iff
end Universal
