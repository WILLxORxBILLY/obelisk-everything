import Mathlib.Tactic

/-!
Report 52. Each delivery applies the *same* map to the whole receiver.
The carrier includes every persistent receipt or hidden register used in
recovery. The bound B counts total deliveries, including the first call.
-/
namespace Retry52
open Function
variable {S H O : Type*} {B : ℕ}

/-- Reversible idempotence forces the identity even on an infinite carrier.
    This statement concerns the entire post-state, not its visible output. -/
theorem idempotent (F : S → S) (rev : Injective F) (s : S) :
    F (F s) = F s ↔ F s = s := by
  exact rev.eq_iff

/-- One common positive exponent restores every receiver state, irrespective
    of its initial permit or retained history. Every multiple also restores it. -/
theorem common [Finite S] (U : Equiv.Perm S) :
    ∃ k : ℕ, 0 < k ∧ ∀ (j : ℕ) (s : S), U^[k*j] s = s := by
  refine ⟨orderOf U, orderOf_pos U, fun j s => ?_⟩
  rw [← Equiv.Perm.coe_pow, pow_mul, pow_orderOf_eq_one, one_pow]
  rfl

/-- Even eventual stabilization of one reading forces it to be constant
    from time zero. There is no unbounded steady once-effect on this orbit. -/
theorem eventuallyConstant [Finite S] (U : Equiv.Perm S) (s : S) (read : S → O)
    (target : O) (T : ℕ) (steady : ∀ i, T ≤ i → read (U^[i] s) = target) :
    ∀ i, read (U^[i] s) = target := by
  obtain ⟨k, hk, ret⟩ := common U
  intro i
  have big : T ≤ k*T := by simpa using Nat.mul_le_mul_right T hk
  have h := steady (i+k*T) (by omega)
  rw [iterate_add_apply, ret] at h
  exact h

/-- Distinct prepared states from H can share the *same* visible no-call
    mark. Every positive count must lose that mark through B deliveries.
    The count and prepared state are then both encoded injectively, even
    if no future client explicitly asks to recover either one. -/
theorem separated (F : S → S) (rev : Injective F) (init : H → S) (hin : Injective init)
    (fresh : S → Prop) (test : ∀ h i, i ≤ B → (fresh (F^[i] (init h)) ↔ i = 0)) :
    Injective (fun p : H × Fin (B+1) => F^[p.2.val] (init p.1)) := by
  have apart (h g : H) (i j : Fin (B+1)) (lt : i.val < j.val) :
      F^[i.val] (init h) ≠ F^[j.val] (init g) := by
    intro eq
    have hdiff : F^[i.val] (init h) = F^[i.val] (F^[j.val-i.val] (init g)) := by
      rw [← iterate_add_apply, show i.val+(j.val-i.val) = j.val by omega, eq]
    have hh : fresh (init h) := (test h 0 (by omega)).mpr rfl
    have hn := (test g (j.val-i.val) (by omega)).mp ((rev.iterate _ hdiff) ▸ hh)
    omega
  rintro ⟨h, i⟩ ⟨g, j⟩ eq
  change F^[i.val] (init h) = F^[j.val] (init g) at eq
  rcases lt_trichotomy i.val j.val with lt | same | gt
  · exact (apart h g i j lt eq).elim
  · have heq : i = j := Fin.ext same
    subst j
    exact Prod.ext (hin (rev.iterate _ eq)) rfl
  · exact (apart g h j i gt eq.symm).elim

theorem lowerMany [Fintype S] [Fintype H] (F : S → S) (rev : Injective F)
    (init : H → S) (hin : Injective init) (fresh : S → Prop)
    (test : ∀ h i, i ≤ B → (fresh (F^[i] (init h)) ↔ i = 0)) :
    Fintype.card H * (B+1) ≤ Fintype.card S := by
  simpa using Fintype.card_le_of_injective _ (separated F rev init hin fresh test)

theorem lower [Fintype S] (F : S → S) (rev : Injective F) (s : S) (read : S → O)
    (distinguish : ∀ i, 0 < i → i ≤ B → read (F^[i] s) ≠ read s) :
    B+1 ≤ Fintype.card S := by
  let init (_ : Unit) := s
  let fresh (t : S) := read t = read s
  have test : ∀ h i, i ≤ B → (fresh (F^[i] (init h)) ↔ i = 0) := by
    intro _ i hi
    constructor
    · intro h
      by_contra ne
      exact distinguish i (by omega) hi h
    · rintro rfl
      rfl
  simpa using lowerMany F rev init (fun _ _ _ => Subsingleton.elim _ _) fresh test

/-- An individual orbit returns by the carrier cardinality at latest. -/
theorem returnBound [Fintype S] (F : S → S) (rev : Injective F) (s : S) :
    ∃ i, 0 < i ∧ i ≤ Fintype.card S ∧ F^[i] s = s := by
  by_contra! no
  exact Nat.not_succ_le_self _ (lower F rev s id no)

/-- An optimal bounded-retry carrier. Its zero test is the no-call mark. -/
def rotate (H : Type*) (B : ℕ) : Equiv.Perm (H × ZMod (B+1)) :=
  Equiv.prodCongr (Equiv.refl H) (Equiv.addRight 1)

theorem run (h : H) (B i : ℕ) :
    (rotate H B)^[i] (h, 0) = (h, (i : ZMod (B+1))) := by
  induction i with
  | zero => simp
  | succ i ih =>
    rw [iterate_succ_apply', ih, Nat.cast_succ]
    rfl

theorem upper (h : H) (i : ℕ) (hi : i ≤ B) :
    ((rotate H B)^[i] (h, 0)).2 = 0 ↔ i = 0 := by
  rw [run]
  change (i : ZMod (B+1)) = 0 ↔ i = 0
  rw [← Nat.cast_zero (R := ZMod (B+1)), ZMod.natCast_eq_natCast_iff',
    Nat.mod_eq_of_lt (by omega), Nat.zero_mod]

theorem size [Fintype H] (B : ℕ) : Fintype.card (H × ZMod (B+1)) = Fintype.card H * (B+1) := by
  rw [Fintype.card_prod, ZMod.card]

/-- Finiteness is essential for the readout obstruction. Integer translation
    allows unbounded retries, preserving the precise count in hidden state. -/
theorem infiniteUpper (i : ℕ) :
    ((Equiv.addRight (1 : ℤ))^[i] 0 = 0) ↔ i = 0 := by
  have h : (Equiv.addRight (1 : ℤ))^[i] 0 = (i : ℤ) := by
    induction i with
    | zero => simp
    | succ i ih =>
      rw [iterate_succ_apply', ih, Nat.cast_succ]
      rfl
  rw [h, Nat.cast_eq_zero]

end Retry52
#print axioms Retry52.idempotent
#print axioms Retry52.common
#print axioms Retry52.eventuallyConstant
#print axioms Retry52.separated
#print axioms Retry52.lowerMany
#print axioms Retry52.lower
#print axioms Retry52.returnBound
#print axioms Retry52.run
#print axioms Retry52.upper
#print axioms Retry52.size
#print axioms Retry52.infiniteUpper
