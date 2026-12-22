import Unbounded
import Mathlib.GroupTheory.Perm.Basic

/-! Products of exchanges sharing one anchor. A repeated product separates
all integer powers at every other port. Even before using nonreturn, the
fixed point and transport laws give a three-block obstruction. -/
namespace Obelisk.Transfer.Anchors
open Obelisk.One Forcing.Progression
noncomputable section

variable {P : Type} {H : Op P} (h : Axiom H) {i o e x : P}

def act (a b : P) : Equiv.Perm P where
  toFun := s H a b
  invFun := s H a b
  left_inv := ((axiom_iff H).mp h).twice a b
  right_inv := ((axiom_iff H).mp h).twice a b

theorem act_apply (a b z : P) : act h a b z = s H a b z := rfl

theorem act_inv (a b : P) : (act h a b)⁻¹ = act h a b := rfl

theorem square (a b : P) : act h a b * act h a b = 1 := by
  exact mul_inv_cancel (act h a b)

theorem act_conj (a b c d : P) :
    act h a b * act h c d * (act h a b)⁻¹ = act h (act h a b c) (act h a b d) := by
  have k := (axiom_iff H).mp h
  apply Equiv.ext
  intro z
  change s H a b (s H c d (s H a b z)) = s H (s H a b c) (s H a b d) z
  rw [k.carry,k.twice]

/-- The exchange conjugate to F by G shares exactly one fixed port with F.
No coordinate model or progression lemma is needed. -/
theorem noncommute (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e) :
    ¬Commute (act h i e * act h i o * act h i e) (act h i o) := by
  have k := (axiom_iff H).mp h
  have many := of_triple io ie oe
  let d := s H i e o
  have di : d ≠ i := by
    intro eq
    have t := k.twice i e o
    rw [show s H i e o = i from eq,k.anchor many i e ie] at t
    exact io t
  have do' : d ≠ o := fun eq => ((k.fixed many i e ie o).mp eq).elim io.symm oe
  have conj : act h i e * act h i o * act h i e = act h i d := by
    exact (act_conj h i e i o).trans (by rw [act_apply h i e i,k.anchor many _ _ ie]; rfl)
  rw [conj]
  intro commute
  have eq := DFunLike.congr_fun commute.eq o
  change s H i d (s H i o o) = s H i o (s H i d o) at eq
  rw [(k.fixed many i o io o).mpr (.inr rfl)] at eq
  rcases (k.fixed many i o io _).mp eq.symm with fi | fo
  · have t := k.twice i d o
    rw [fi,k.anchor many _ _ di.symm] at t
    exact io t
  · exact ((k.fixed many i d di.symm o).mp fo).elim io.symm do'.symm

def K {M : Type*} [Group M] (a p : M) := a * p * a⁻¹ * p⁻¹

theorem quiet {M : Type*} [Group M] (a p : M) : K a p = 1 ↔ Commute a p := by
  rw [K,mul_inv_eq_one,mul_inv_eq_iff_eq_mul]
  rfl

theorem triple (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e) :
    let F := act h i o
    let G := act h i e
    (K G F, K 1 F, K G F) = (K G F, K F F, K G F) ∧
    K ((G * 1) * G) F = 1 ∧ K ((G * F) * G) F ≠ 1 := by
  intro F G
  have e1 : K 1 F = 1 := (quiet ..).mpr (Commute.one_left _)
  have ff : K F F = 1 := (quiet ..).mpr (Commute.refl _)
  have gg : G * G = 1 := square h _ _
  exact ⟨by rw [e1,ff], by rw [mul_one,gg,e1],(quiet ..).not.mpr (noncommute h io ie oe)⟩

theorem powers_at (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e) (xi : x ≠ i) :
    Function.Injective (fun n : ℕ => ((act h i e * act h i o)^n) x) := by
  let A := {y : P // y ≠ i}
  let _ : Zero A := ⟨⟨o,io.symm⟩⟩
  let u : A := ⟨e,ie.symm⟩
  let v : A := ⟨x,xi⟩
  have nz : u ≠ 0 := fun t => oe (congrArg Subtype.val t.symm)
  let E := name i
  let k := transfer_law E ((axiom_iff H).mp h)
  let L := k.exchange (room nz)
  let d := L.R u 0
  have dn : d ≠ 0 := fun t => nz ((L.reflect_fixed u 0).mp t).symm
  have free : Free L.T d := k.free d dn
  let T := act h i e * act h i o
  have step (a y : A) :
      act h i (E (some a)) (E (some y)) = E (some (L.R a y)) := by
    change s H (E none) (E (some a)) (E (some y)) = _
    rw [← transfer_s,← L.point]
    rfl
  have move (y : A) : T (E (some y)) = E (some (L.T d y)) := by
    change act h i (E (some u)) (act h i (E (some (0:A))) (E (some y))) = _
    rw [step,step,Universal.Exchange.T,L.mid_eq (show L.R u 0 = d from rfl)]
  have trace (n : ℕ) : (T^n) x = E (some ((L.T d)^[n] v)) := by
    induction n with
    | zero => rw [pow_zero]; rfl
    | succ n ih =>
      rw [pow_succ',Equiv.Perm.mul_apply,ih,move,Function.iterate_succ_apply']
  intro a b eq
  change (T^a) x = (T^b) x at eq
  rw [trace,trace] at eq
  apply index_injective L.generated d free
  apply L.uniqueT _ _ v
  rw [L.generated.powers,L.generated.powers]
  exact Option.some.inj (E.injective eq)

theorem orbit_inj (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e) (xi : x ≠ i) :
    Function.Injective (fun n : ℤ => ((act h i e * act h i o)^n) x) := by
  let T := act h i e * act h i o
  intro m n eq
  change (T^m) x = (T^n) x at eq
  let t := -(min m n)
  have hm : ((t+m).toNat : ℤ) = t+m := Int.toNat_of_nonneg (by omega)
  have hn : ((t+n).toNat : ℤ) = t+n := Int.toNat_of_nonneg (by omega)
  have same : (T^(t+m).toNat) x = (T^(t+n).toNat) x := by
    rw [← zpow_natCast,← zpow_natCast T (t+n).toNat,hm,hn,zpow_add,zpow_add,
      Equiv.Perm.mul_apply,Equiv.Perm.mul_apply,eq]
  have result := powers_at h io ie oe xi same
  omega

end
end Obelisk.Transfer.Anchors
#print axioms Obelisk.Transfer.Anchors.act_conj
#print axioms Obelisk.Transfer.Anchors.noncommute
#print axioms Obelisk.Transfer.Anchors.triple
#print axioms Obelisk.Transfer.Anchors.powers_at
#print axioms Obelisk.Transfer.Anchors.orbit_inj
