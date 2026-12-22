import Recovery
import Mathlib.Data.Finset.Card

namespace Other
variable {I P X Y Z : Type}
def Rec (r : X → Y) (t : X → Z) :=
  ∃ f : {y // ∃ x, r x = y} → Z, ∀ x, f ⟨r x,x,rfl⟩ = t x

-- An arbitrary family of answers on arbitrary probes.
def apart (v : I → P → Bool) (x y : I) := ∃ t, v x t ≠ v y t

theorem exclusion (v : I → P → Bool) (x y z : I) (d : apart v x y) :
    ∃ t, v x t ≠ v y t ∧
      ((v x t ≠ v z t ∧ v y t = v z t) ∨ (v y t ≠ v z t ∧ v x t = v z t)) := by
  obtain ⟨t,h⟩ := d
  refine ⟨t,h,?_⟩
  revert h
  cases v x t <;> cases v y t <;> cases v z t <;> decide

-- No upper bound on the positions. A column per position suffices for the converse.
theorem triangle (R : I → I → Prop) :
    (∃ v : I → I → Bool, ∀ x y, R x y ↔ apart v x y) ↔
    (∀ x, ¬ R x x) ∧ (∀ x y, R x y → R y x) ∧
    (∀ x y z, R x y → R x z ∨ R y z) := by
  classical
  constructor
  · rintro ⟨v,k⟩
    refine ⟨?_,?_,?_⟩
    · intro x h
      obtain ⟨_,n⟩ := (k x x).mp h
      exact n rfl
    · intro x y h
      obtain ⟨t,n⟩ := (k x y).mp h
      exact (k y x).mpr ⟨t,Ne.symm n⟩
    · intro x y z h
      obtain ⟨t,_,u⟩ := exclusion v x y z ((k x y).mp h)
      rcases u with a|a
      · exact Or.inl ((k x z).mpr ⟨t,a.1⟩)
      · exact Or.inr ((k y z).mpr ⟨t,a.1⟩)
  · rintro ⟨diag,sym,cover⟩
    refine ⟨fun x t => decide (R x t),?_⟩
    intro x y
    constructor
    · intro g
      exact ⟨y,by simp [g,diag]⟩
    · rintro ⟨t,n⟩
      by_contra h
      have eq : R x t ↔ R y t :=
        ⟨fun a => sym _ _ ((cover x t y a).resolve_left h),
         fun a => sym _ _ ((cover y t x a).resolve_left (fun b => h (sym _ _ b)))⟩
      simp [eq] at n

-- Raw truth values on three different unordered pairs are independent.
inductive Site where | a | b | c
open Site
def raw (u v w : Bool) : Site → Site → Bool
  | a,b | b,a => u
  | a,c | c,a => v
  | b,c | c,b => w
  | _,_ => false

theorem free (u v w : Bool) :
    ∃ B : Site → Site → Bool, (∀ x, B x x = false) ∧
      (∀ x y, B x y = B y x) ∧ B a b = u ∧ B a c = v ∧ B b c = w := by
  refine ⟨raw u v w,?_,?_,rfl,rfl,rfl⟩
  · intro x; cases x <;> rfl
  · intro x y; cases x <;> cases y <;> rfl

-- No outside observer. Use the rows of the very same raw relation.
theorem native (B : I → I → Bool) (diag : ∀ x, B x x = false)
    (x y : I) (h : B x y = true) (z : I) :
    apart B x y ∧ (apart B x z ∨ apart B y z) := by
  have d : apart B x y := ⟨y,by rw [diag,h];decide⟩
  obtain ⟨t,_,k⟩ := exclusion B x y z d
  exact ⟨d,k.elim (fun a => Or.inl ⟨t,a.1⟩) (fun a => Or.inr ⟨t,a.1⟩)⟩
end Other
#print axioms Other.free
#print axioms Other.native
#print axioms Other.triangle

namespace Other
variable {I P : Type}
-- Every possible profile partition with x and y separated can coexist
-- with a positive raw edge xy, on exactly the original positions.
theorem realization (v : I → P) (x y : I) (ne : v x ≠ v y) :
    ∃ B : I → I → Bool, (∀ i, B i i = false) ∧ (∀ i j, B i j = B j i) ∧
      B x y = true ∧ ∀ i j, apart B i j ↔ v i ≠ v j := by
  classical
  refine ⟨fun i j => decide (v i ≠ v j),by simp,?_,by simp [ne],?_⟩
  · intro i j; simp [ne_comm]
  · intro i j
    constructor
    · rintro ⟨t,e⟩ eq
      simp [eq] at e
    · intro d; exact ⟨j,by simp [d]⟩
end Other
#print axioms Other.realization

namespace Other
open Classical
variable {I P Y : Type}
noncomputable def distinguish (B : I → P → Bool) (x y : I) := decide (apart B x y)

theorem necessary (B : I → P → Bool) (r : I → Y) :
    Rec r B ↔ ∀ x y, apart B x y → r x ≠ r y := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · rintro k x y ⟨t,n⟩ eq
    exact n (congrFun (k x y eq) t)
  · intro k x y eq
    funext t
    by_contra n
    exact k x y ⟨t,n⟩ eq

theorem fixed (B : I → P → Bool) :
    distinguish (distinguish B) = distinguish B := by
  funext x y
  by_cases d : apart B x y
  · have k : apart (distinguish B) x y := by
      have a : ¬ apart B y y := by rintro ⟨_,n⟩; exact n rfl
      exact ⟨y,by simp [distinguish,d,a]⟩
    exact (decide_eq_true k).trans (decide_eq_true d).symm
  · have eq : B x = B y := by
      funext t
      by_contra no
      exact d ⟨t,no⟩
    have k : ¬ apart (distinguish B) x y := by
      rintro ⟨t,n⟩
      apply n; simp [distinguish,apart,eq]; rfl
    unfold distinguish at *
    simp [k,d]

theorem exact_record (B : I → P → Bool) : Rec (distinguish B) B := by
  rw [necessary]
  intro x y d eq
  have n : ¬ apart B y y := by rintro ⟨_,a⟩; exact a rfl
  have k := congrFun eq y
  simp [distinguish,d,n] at k
end Other
#print axioms Other.necessary
#print axioms Other.fixed
#print axioms Other.exact_record
