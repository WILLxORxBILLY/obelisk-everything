import Minimal

/-!
Two observable checks on one charge force the quaternion row and a signed
exchange about the other axis. The underlying signed multiplication is
chosen from the four refinement rows. No inverse gates or sign choices are supplied.
-/
namespace Forcing.Closure
open ObeliskV6.Bridges.RefinementTable
open ObeliskV6.Cocycles.Z2xZ2
abbrev Map := Signed → Signed
abbrev Row := Bool × Bool
def op (r : Row) := emul (beta r)
def Endo (r : Row) (F : Map) : Prop := ∀ x y, F (op r x y) = op r (F x) (F y)
def e : Signed := (false, zero)
def m : Signed := (true, zero)
def Y : Signed := (false, gXZ)

theorem unit_image {r : Row} {F : Map} (hf : Endo r F) : F e = e := by
  have t : F e = op r (F e) (F e) := by
    have a : op r e e = e := by rcases r with ⟨(_|_),(_|_)⟩ <;> rfl
    simpa only [a] using hf e e
  generalize F e = u at t ⊢
  obtain ⟨a,b,c⟩ := u
  obtain ⟨i,j⟩ := r
  cases a <;> cases b <;> cases c <;> cases i <;> cases j <;> first | rfl | cases t

/-- A gate taking an involution to an element whose square is the central minus is impossible. -/
theorem order_two {r : Row} {F : Map} (hf : Endo r F) (x : Signed)
    (h : op r x x = e) : op r (F x) (F x) = e := by
  rw [← hf,h,unit_image hf]

def Echo (F : Map) : Prop := (F Z).2 = gXZ ∧ F (F Z) = neg Z

theorem row {r : Row} {F G : Map} (hf : Endo r F) (hg : Endo r G)
    (echo : Echo F) (hit : (G Z).2 = gX) : r = (true,true) := by
  obtain ⟨f,k⟩ := echo
  obtain ⟨_|_,_|_⟩ := r
  · have t := order_two hf Z rfl
    rw [← Prod.eta (F Z),f] at t
    cases h : (F Z).1 <;> rw [h] at t <;> cases t
  · have a : op (false,true) (F Z) (F Z) = e := by
      rw [← Prod.eta (F Z), f]
      cases (F Z).1 <;> rfl
    have t := order_two hf (F Z) a
    rw [k] at t
    cases t
  · have t := order_two hg Z rfl
    rw [← Prod.eta (G Z),hit] at t
    cases h : (G Z).1 <;> rw [h] at t <;> cases t
  · rfl

theorem flip {F : Map} (hf : Preserves F) (hz : (F Z).2 ≠ zero)
    (x : Signed) : F (neg x) = neg (F x) := by
  have fm : F m = m := by
    have a : m = mul Z Z := rfl
    rw [a,hf]
    generalize F Z = u at hz ⊢
    obtain ⟨s,z,t⟩ := u
    cases z <;> cases t <;> cases s <;> first | rfl | exact False.elim (hz rfl)
  have mn (y : Signed) : neg y = mul m y := by
    obtain ⟨s,z,t⟩ := y
    cases s <;> cases z <;> cases t <;> rfl
  rw [mn,hf,fm,← mn]

theorem original {F : Map} (hf : Preserves F) (h : Echo F) : AroundX F := by
  obtain ⟨ha,hb⟩ := h
  have hz : (F Z).2 ≠ zero := by rw [ha]; decide
  refine ⟨hf,?_,by rw [ha]; decide⟩
  have hy : F Z = Y ∨ F Z = neg Y := by
    rw [← Prod.eta (F Z), ha]
    cases (F Z).1
    · exact Or.inl rfl
    · exact Or.inr rfl
  have eq : mul Z Y = X := rfl
  rw [← eq,hf]
  rcases hy with h | h
  · rw [h] at hb
    rw [h,hb]
    rfl
  · rw [h, flip hf hz] at hb
    have hh : F Y = Z := by
      have n (x : Signed) : neg (neg x) = x := by simp [neg]
      exact (n _).symm.trans ((congrArg neg hb).trans (n _))
    rw [h,hh]
    rfl

def alt (i j k : Bool) (u : Signed) : Signed :=
  let x : Signed := (i,true,k)
  let z : Signed := (j,gX)
  let a := if u.2.2 then (if u.2.1 then mul x z else x) else (if u.2.1 then z else e)
  if u.1 then neg a else a

theorem alt_pres (i j k : Bool) : Preserves (alt i j k) := by
  rintro ⟨s,a,b⟩ ⟨t,c,d⟩
  cases i <;> cases j <;> cases k <;> cases s <;> cases a <;> cases b <;>
    cases t <;> cases c <;> cases d <;> rfl

theorem alternatives {G : Map} (hg : Preserves G) (hit : (G Z).2 = gX) :
    ∃ i j k, G = alt i j k := by
  have hn : (G Z).2 ≠ zero := by rw [hit]; decide
  have e₀ : mul Z X = neg (mul X Z) := rfl
  have e₁ := congrArg G e₀
  rw [hg,flip hg hn,hg] at e₁
  have h : (G X).2.1 = true := by
    rw [← Prod.eta (G Z), hit] at e₁
    generalize G X = u at e₁ ⊢
    obtain ⟨s,a,b⟩ := u
    cases a <;> cases b <;> cases s <;> cases j : (G Z).1 <;>
      first | rfl | (rw [j] at e₁; cases e₁)
  refine ⟨(G X).1,(G Z).1,(G X).2.2,ext_generators hg (alt_pres _ _ _) ?_ ?_⟩
  · exact Prod.ext rfl (Prod.ext h rfl)
  · exact Prod.ext rfl hit

/-- Eleven positive letters. Read as a composition acting on observables. -/
def word (F G : Map) : Map :=
  let u := G ∘ F ∘ G
  u ∘ u ∘ u ∘ G ∘ G

theorem compile {F G : Map} (hf : AroundX F) (hg : Preserves G) (hit : (G Z).2 = gX) :
    AroundZ (word F G) := by
  obtain ⟨i,j,k,rfl⟩ := alternatives hg hit
  rw [classifyZ]
  rcases (classify F).mp hf with rfl | rfl <;>
    cases i <;> cases j <;> cases k <;>
    first | (left; funext u; rcases u with ⟨(_|_),(_|_),(_|_)⟩ <;> rfl)
          | (right; funext u; rcases u with ⟨(_|_),(_|_),(_|_)⟩ <;> rfl)

end Forcing.Closure

namespace Forcing.Closure
open ObeliskV6.Bridges.RefinementTable
open Quantum
noncomputable section

def Distinguishes (G : Map) : Prop :=
  measure (G Forcing.Z) (pair Quantum.X false) ≠ measure (G Forcing.Z) (pair Quantum.X true)

theorem separates_iff (G : Map) : Distinguishes G ↔ (G Forcing.Z).2 = gX := by
  unfold Distinguishes
  generalize G Forcing.Z = u
  rcases u with ⟨(_|_),(_|_),(_|_)⟩ <;>
    norm_num [gX,gZ,gXZ,Quantum.measure,axis,pair,Quantum.X,Quantum.Y,Quantum.Z,Matrix.one_apply,
      Matrix.trace,Matrix.diag,Matrix.mul_apply,Fin.sum_univ_two]

theorem recovered {r : Row} {F G : Map} (hf : Endo r F) (hg : Endo r G)
    (echo : Echo F) (test : Distinguishes G) :
    r = (true,true) ∧ NoPreferred (refine r) ∧ AroundX F ∧ AroundZ (word F G) ∧
    (∀ a b, observed F (word F G) a = observed F (word F G) b ↔ a = b) := by
  have hit := (separates_iff G).mp test
  obtain rfl := row hf hg echo hit
  have x := original hf echo
  have z := compile x hg hit
  exact ⟨rfl, ((no_preference_iff qCone).mpr rfl).2, x, z, forced_complete x z⟩

def retained (F G : Map) (a : M) :=
  (charge a, measure (F Forcing.Z) a, measure (G Forcing.Z) a)

theorem sharp (F G : Map) (echo : Echo F) :
    Distinguishes G ↔ Function.Injective (retained F G) := by
  constructor
  · intro test a b hab
    have hit := (separates_iff G).mp test
    simp only [retained, Prod.mk.injEq, detectsY echo.1, detectsX hit, full_iff] at hab
    exact hab
  · intro hinj same
    have eq := @hinj (pair Quantum.X false) (pair Quantum.X true)
      (Prod.ext loseX.1 (Prod.ext ((detectsY echo.1 _ _).mpr loseX.2.1) same))
    exact loseX.2.2 (congrArg probe eq)

theorem missing (F G : Map) (echo : Echo F) (fail : ¬Distinguishes G) :
    Function.Surjective (differs (r := retained F G) probe) := by
  exact split_of_witness ⟨_,_,Prod.ext loseX.1
    (Prod.ext ((detectsY echo.1 _ _).mpr loseX.2.1) (not_ne_iff.mp fail)),loseX.2.2⟩
end
end Forcing.Closure

#print axioms Forcing.Closure.recovered
#print axioms Forcing.Closure.sharp
#print axioms Forcing.Closure.missing

namespace Forcing.Closure
open Quantum
open ObeliskV6.Bridges.RefinementTable
noncomputable section

/-- Weighted sum, three times the mean of a mixture of the initial +Y
witness (weight two) with the same witness after one crossing (weight one). -/
def score (u : Signed) : ℂ :=
  2 * (Quantum.measure u rhoPlus).2 +
    (Quantum.measure u (pair Quantum.Z false)).2

theorem score_table (u : Signed) :
    (score u = 2 ∨ score u = -2 ↔ u.2 = gXZ) ∧
    (score u = -1 ↔ u = neg Forcing.Z) ∧
    (score u = 0 ↔ u.2 = gX) := by
  rcases u with ⟨(_|_),(_|_),(_|_)⟩ <;>
    norm_num [score, Quantum.measure, axis, pair, rhoPlus, Quantum.X, Quantum.Y, Quantum.Z,
      gZ, gX, gXZ, Forcing.Z, neg, Matrix.one_apply, Matrix.trace, Matrix.diag,
      Matrix.mul_apply, Fin.sum_univ_two, mul_assoc]

open scoped Matrix
/-- The same witness produces the reference for the second part of the score. -/
theorem crossed_reference :
    B * rhoPlus * Bᴴ = pair Quantum.Z false := by
  have hu := witness.2.2.1
  have h := witness.2.2.2.1
  have hv := mul_eq_one_comm.mp hu
  unfold rhoPlus pair
  rw [← h]
  simp only [Bool.false_eq_true, ite_false, Matrix.mul_smul, Matrix.smul_mul,
    Matrix.mul_add, Matrix.add_mul, Matrix.mul_one, Matrix.mul_assoc, hv, Matrix.mul_one]
  rw [← Matrix.mul_assoc,hv,one_mul]

/-- A test on the one reference mixture, with fixed gate calibrations. -/
theorem from_scores {r : Row} {F G : Map} (hf : Endo r F) (hg : Endo r G)
    (f : score (F Forcing.Z) = 2 ∨ score (F Forcing.Z) = -2)
    (ff : score (F (F Forcing.Z)) = -1)
    (g : score (G Forcing.Z) = 0) :
    r = (true,true) ∧ NoPreferred (refine r) ∧ AroundX F ∧ AroundZ (word F G) ∧
    (∀ a b, observed F (word F G) a = observed F (word F G) b ↔ a = b) :=
  recovered hf hg ⟨(score_table _).1.mp f,(score_table _).2.1.mp ff⟩
    ((separates_iff G).mpr ((score_table _).2.2.mp g))

end
end Forcing.Closure

#print axioms Forcing.Closure.from_scores
#print axioms Forcing.Closure.crossed_reference
