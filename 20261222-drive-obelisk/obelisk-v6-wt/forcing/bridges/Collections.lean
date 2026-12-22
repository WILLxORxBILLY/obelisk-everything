import Mathlib.Algebra.FreeAbelianGroup.Finsupp
import Mathlib.Data.ZMod.Basic
import Mathlib.GroupTheory.QuotientGroup.Defs

/-! Finite signed collections without a choice of orientation.

Combining inputs commutatively and treating reversal as inverse are the
assumptions tested here. The initial object imposes only those equations.
The reversal need not have finitely many orbits, or even any orbits.
-/

namespace Forcing.Bridges.Collections
noncomputable section
open FreeAbelianGroup (of lift)

universe u
variable {A : Type u} (R : A → A)

def relations : AddSubgroup (FreeAbelianGroup A) :=
  AddSubgroup.closure (Set.range fun x => of (R x) + of x)

abbrev Signed := FreeAbelianGroup A ⧸ relations R

def single (x : A) : Signed R := QuotientAddGroup.mk' (relations R) (of x)

theorem opposite (x : A) : single R (R x) = -single R x := by
  apply add_eq_zero_iff_eq_neg.mp
  unfold single
  rw [← map_add, QuotientAddGroup.mk'_apply, QuotientAddGroup.eq_zero_iff]
  exact AddSubgroup.subset_closure ⟨x,rfl⟩

variable {G : Type*} [AddCommGroup G]

theorem ext_single {g h : Signed R →+ G} (agree : ∀ x, g (single R x) = h (single R x)) :
    g = h := by
  have t : g.comp (QuotientAddGroup.mk' (relations R)) =
      h.comp (QuotientAddGroup.mk' (relations R)) := FreeAbelianGroup.lift_ext _ _ agree
  apply AddMonoidHom.ext
  intro v
  exact QuotientAddGroup.induction_on v (fun w => DFunLike.congr_fun t w)

/-- Every assignment into an abelian group that respects reversal extends
    to the signed collections, in exactly one way. -/
theorem universal (f : A → G) (compat : ∀ x, f (R x) = -f x) :
    ∃! g : Signed R →+ G, ∀ x, g (single R x) = f x := by
  have killed : relations R ≤ (lift f).ker := by
    apply (AddSubgroup.closure_le _).mpr
    rintro _ ⟨x, rfl⟩
    change lift f (of (R x) + of x) = 0
    rw [map_add, FreeAbelianGroup.lift_apply_of, FreeAbelianGroup.lift_apply_of,
      compat, neg_add_cancel]
  let g := QuotientAddGroup.lift (relations R) (lift f) killed
  have e (x : A) : g (single R x) = f x := by
    rw [single,QuotientAddGroup.mk'_apply]
    exact (QuotientAddGroup.lift_mk _ killed _).trans (FreeAbelianGroup.lift_apply_of f x)
  exact ⟨g,e,fun h eq => ext_single R (fun x => (eq x).trans (e x).symm)⟩

/-- An identity follows from the two assumptions precisely when all
    compatible additive readings of the original formal sums agree. -/
theorem exact_test (u v : FreeAbelianGroup A) :
    QuotientAddGroup.mk' (relations R) u = QuotientAddGroup.mk' (relations R) v ↔
    ∀ {T : Type u} [AddCommGroup T] (f : A → T), (∀ x, f (R x) = -f x) →
      lift f u = lift f v := by
  constructor
  · intro eq T _ f compat
    obtain ⟨g,hg,_⟩ := universal R f compat
    have t : lift f = g.comp (QuotientAddGroup.mk' (relations R)) := by
      apply FreeAbelianGroup.lift_ext
      intro x
      exact (FreeAbelianGroup.lift_apply_of f x).trans (hg x).symm
    rw [t,AddMonoidHom.comp_apply,AddMonoidHom.comp_apply,eq]
  · intro all
    have t : lift (single R) = QuotientAddGroup.mk' (relations R) :=
      FreeAbelianGroup.lift_ext _ _ (FreeAbelianGroup.lift_apply_of (single R))
    simpa only [t] using all (single R) (opposite R)

/-- The underlying orbit set has no chosen orientations. -/
def orbitSetoid (inv : Function.Involutive R) : Setoid A where
  r x y := x = y ∨ R x = y
  iseqv := by
    refine ⟨fun _ => .inl rfl, ?_, ?_⟩
    · rintro x _ (rfl|rfl)
      · exact .inl rfl
      · exact .inr (inv x)
    · rintro x _ _ (rfl|rfl) h
      · exact h
      · rcases h with rfl|rfl
        · exact .inr rfl
        · exact .inl (inv x).symm

variable (inv : Function.Involutive R)

abbrev Pair := Quotient (orbitSetoid R inv)

def orbit (x : A) : Pair R inv := Quotient.mk _ x

/-- An arbitrary representative is used here only to exhibit coordinates
    after constructing Signed and proving its universal property. -/
theorem free_on_pairs (free : ∀ x, R x ≠ x) :
    Nonempty (Signed R ≃+ FreeAbelianGroup (Pair R inv)) := by
  classical
  let o := orbit R inv
  let f (x : A) : FreeAbelianGroup (Pair R inv) :=
    if x = (o x).out then of (o x) else -of (o x)
  have cases' (x : A) : x = (o x).out ∨ R x = (o x).out :=
    Quotient.exact (Quotient.out_eq (o x)).symm
  have prop (x : A) : f (R x) = -f x := by
    have e : o (R x) = o x := Quotient.sound (Or.inr (inv x))
    unfold f
    rw [e]
    rcases cases' x with h|h
    · rw [← h,ite_eq_right (free x),ite_eq_left rfl]
    · rw [← h,ite_eq_left rfl,ite_eq_right (Ne.symm (free x)),neg_neg]
  obtain ⟨g,out,_⟩ := universal R f prop
  let d := lift (fun p : Pair R inv => single R p.out)
  have dg : d.comp g = AddMonoidHom.id (Signed R) := by
    apply ext_single
    intro x
    rw [AddMonoidHom.comp_apply,out,AddMonoidHom.id_apply]
    unfold f
    split
    · next h => rw [show d (of (o x)) = single R (o x).out by simp [d],← h]
    · next h =>
        rw [map_neg,show d (of (o x)) = single R (o x).out by simp [d],
          ← (cases' x).resolve_left h,opposite,neg_neg]
  have gd : g.comp d = AddMonoidHom.id (FreeAbelianGroup (Pair R inv)) := by
    apply FreeAbelianGroup.lift_ext
    intro p
    rw [AddMonoidHom.comp_apply,AddMonoidHom.id_apply]
    have e : o p.out = p := Quotient.out_eq p
    rw [show d (of p) = single R p.out by simp [d],out]
    simp [f,e]
  exact ⟨{ toFun := g, invFun := d,
           left_inv := fun a => DFunLike.congr_fun dg a,
           right_inv := fun a => DFunLike.congr_fun gd a,
           map_add' := g.map_add }⟩


/-- Even adding an empty record and commuting composition does not identify
opposite records with additive inverses. Distinct labels remain distinct. -/
theorem unordered_without_cancellation (x : A) :
    Function.Injective (of : A → FreeAbelianGroup A) ∧ of x + of (R x) ≠ 0 := by
  refine ⟨FreeAbelianGroup.of_injective, ?_⟩
  intro e
  have h := congrArg (lift (fun _ : A => (1 : ℤ))) e
  rw [map_add,FreeAbelianGroup.lift_apply_of,FreeAbelianGroup.lift_apply_of,map_zero] at h
  exact (by decide : (1:ℤ)+1 ≠ 0) h

include inv in
/-- Detect each directed record separately without choosing an orientation
on any other orbit. -/
theorem separates (free : ∀ x, R x ≠ x) : Function.Injective (single R) := by
  classical
  intro a b h
  let f (t : A) : ℤ := (if t = a then 1 else 0) - (if R t = a then 1 else 0)
  have compat (x : A) : f (R x) = -f x := by simp only [f,inv x,neg_sub]
  obtain ⟨g,e,_⟩ := universal R f compat
  have t := (e a).symm.trans ((congrArg g h).trans (e b))
  by_contra ab
  unfold f at t
  rw [ite_eq_left (rfl : a = a),ite_eq_right (free a),ite_eq_right (Ne.symm ab)] at t
  split at t <;> revert t <;> decide

/-- Any two inverse labels commute in every group. With two independent
orbits one can instead realize distinct labels by noncommuting elements. -/
theorem one_orbit_commutes {B : Type*} [Group B] {x y : A} (same : x = y ∨ R x = y)
    (f : A → B) (c : ∀ t, f (R t) = (f t)⁻¹) : f x * f y = f y * f x := by
  rcases same with rfl | rfl
  · rfl
  · rw [c,mul_inv_cancel,inv_mul_cancel]

include inv in
theorem two_orbits_distinguish_order (free : ∀ x, R x ≠ x)
    {x y : A} (xy : x ≠ y) (apart : R x ≠ y) :
    ∃ f : A → Multiplicative (Signed R) × Equiv.Perm (Fin 3),
      Function.Injective f ∧ (∀ t, f (R t) = (f t)⁻¹) ∧ f x * f y ≠ f y * f x := by
  classical
  let p : Equiv.Perm (Fin 3) := Equiv.swap 0 1
  let q : Equiv.Perm (Fin 3) := Equiv.swap 1 2
  let s (t : A) := if t = x ∨ R t = x then p else q
  let f (t : A) := (Multiplicative.ofAdd (single R t),s t)
  refine ⟨f,?_,?_,?_⟩
  · intro a b e
    exact separates R inv free (Multiplicative.ofAdd.injective (congrArg Prod.fst e))
  · intro t
    apply Prod.ext
    · change Multiplicative.ofAdd (single R (R t)) = Multiplicative.ofAdd (-single R t)
      rw [opposite]
    · change s (R t) = (s t)⁻¹
      simp only [s,inv t,or_comm (a := R t = x),p,q,apply_ite Inv.inv,Equiv.swap_inv]
  · have other : R y ≠ x := fun h => apart ((congrArg R h).symm.trans (inv y))
    have sx : s x = p := by simp [s]
    have sy : s y = q := by simp [s,xy.symm,other]
    intro eq
    have bad : s x * s y = s y * s x := congrArg Prod.snd eq
    rw [sx,sy] at bad
    let read (sig : Equiv.Perm (Fin 3)) := sig 0
    exact (by decide : read (p*q) ≠ read (q*p)) (congrArg read bad)


include inv in
/-- Common repetitions cancel on signed inputs exactly for a free reversal.
A fixed generator could be its own inverse while still detected by parity.
This proof is prior to any relations on bracketed outputs. -/
theorem cancel_repetitions_iff :
    (∀ (n : ℕ), n ≠ 0 → Function.Injective (fun v : Signed R => n • v)) ↔
    (∀ x, R x ≠ x) := by
  constructor
  · intro cancel a fixed
    have opp := opposite R a
    rw [fixed] at opp
    have gone : single R a = 0 := cancel 2 (by decide) (by
      change 2 • single R a = (2 : ℕ) • (0 : Signed R)
      rw [two_nsmul,smul_zero]
      exact add_eq_zero_iff_eq_neg.mpr opp)
    obtain ⟨f,e,_⟩ := universal R (fun _ => (1 : ZMod 2))
      (fun _ => (ZMod.neg_eq_self_mod_two _).symm)
    have h := e a
    rw [gone,map_zero] at h
    exact (by decide : (0 : ZMod 2) ≠ 1) h
  · intro free n hn v w eq
    obtain ⟨e⟩ := free_on_pairs R inv free
    let g := e.trans (FreeAbelianGroup.equivFinsupp _)
    have t := congrArg g eq
    change g (n • v) = g (n • w) at t
    rw [map_nsmul,map_nsmul] at t
    exact g.injective ((nsmul_right_inj hn).mp t)

end
end Forcing.Bridges.Collections
#print axioms Forcing.Bridges.Collections.universal
#print axioms Forcing.Bridges.Collections.exact_test
#print axioms Forcing.Bridges.Collections.free_on_pairs
#print axioms Forcing.Bridges.Collections.unordered_without_cancellation
#print axioms Forcing.Bridges.Collections.separates
#print axioms Forcing.Bridges.Collections.one_orbit_commutes
#print axioms Forcing.Bridges.Collections.two_orbits_distinguish_order
#print axioms Forcing.Bridges.Collections.cancel_repetitions_iff
