import Mathlib.Tactic

/- Exact state cost of the two-event interlock. The veto specification
   concerns only the indicated rectangle, not all unbounded counts.
   Symbols x and u below are already committed events. -/
namespace Monitor51
open Function
variable {S : Type*} {l : ℕ}

def top (hl : 1 ≤ l) : Fin l := ⟨l-1, by omega⟩

/-- Already the veto at b = 0 separates the x-only prefixes by a
    common legal x suffix. No invertibility of the x update is needed. -/
theorem preDistinct (hl : 1 ≤ l) (X : S → S) (s : S) (veto : S → Prop)
    (test : ∀ a : Fin l, veto (X^[a.val] s) ↔ a = top hl) :
    Injective (fun a : Fin l => X^[a.val] s) := by
  have apart (i j : Fin l) (hij : i.val < j.val) : X^[i.val] s ≠ X^[j.val] s := by
    intro eq
    let d := l-1-j.val
    let k : Fin l := ⟨d+i.val, by dsimp [d]; omega⟩
    have h : X^[k.val] s = X^[(top hl).val] s := by
      have ht : (top hl).val = d+j.val := by dsimp [top, d]; omega
      rw [ht]
      change X^[d+i.val] s = X^[d+j.val] s
      rw [iterate_add_apply, iterate_add_apply, eq]
    have hk : k = top hl := (test k).mp (h.symm ▸ (test (top hl)).mpr rfl)
    have hn := congrArg Fin.val hk
    dsimp [k, d, top] at hn
    omega
  intro i j h
  apply Fin.ext
  rcases lt_trichotomy i.val j.val with lt | eq | gt
  · exact (apart i j lt h).elim
  · exact eq
  · exact (apart j i gt h.symm).elim

/-- Lower bound. The other l states are inverse u-preimages at
    distances one through l from the veto state. They need not be
    visited on the tested rectangle, but must exist on the carrier. -/
theorem twice [Fintype S] (hl : 1 ≤ l) (f : Fin l → S) (hf : Injective f)
    (U : Equiv.Perm S) (veto : S → Prop)
    (test : ∀ (a : Fin l) (b : ℕ), b ≤ l →
      (veto (U^[b] (f a)) ↔ a = top hl ∧ b = 0)) :
    2*l ≤ Fintype.card S := by
  let t := f (top hl)
  have hv : veto t := (test (top hl) 0 (by omega)).mpr ⟨rfl,rfl⟩
  let q (i : Fin l) := U.symm^[i.val+1] t
  have inv : LeftInverse U U.symm := U.apply_symm_apply
  have ret (i : Fin l) : U^[i.val+1] (q i) = t := inv.iterate _ _
  have away (i j : Fin l) : f i ≠ q j := by
    intro eq
    have h : U^[j.val+1] (f i) = t := by rw [eq, ret]
    have bad := ((test i (j.val+1) (by omega)).mp (h.symm ▸ hv)).2
    omega
  have apart (i j : Fin l) (hij : i.val < j.val) : q i ≠ q j := by
    intro eq
    have h : U^[j.val-i.val] t = t := by
      calc
        _ = U^[j.val-i.val] (U^[i.val+1] (q i)) := by rw [ret]
        _ = U^[j.val-i.val+(i.val+1)] (q i) := (iterate_add_apply _ _ _ _).symm
        _ = U^[j.val+1] (q j) := by rw [eq, show j.val-i.val+(i.val+1) = j.val+1 by omega]
        _ = t := ret j
    have bad := ((test (top hl) (j.val-i.val) (by omega)).mp (h.symm ▸ hv)).2
    omega
  have hq : Injective q := by
    intro i j h
    apply Fin.ext
    rcases lt_trichotomy i.val j.val with lt | eq | gt
    · exact (apart i j lt h).elim
    · exact eq
    · exact (apart j i gt h.symm).elim
  have inj : Injective (Sum.elim f q : Fin l ⊕ Fin l → S) := by
    intro i j h
    cases i with
    | inl a =>
      cases j with
      | inl b => exact congrArg Sum.inl (hf h)
      | inr b => exact (away a b h).elim
    | inr a =>
      cases j with
      | inl b => exact (away b a h.symm).elim
      | inr b => exact congrArg Sum.inr (hq h)
  simpa [two_mul] using Fintype.card_le_of_injective _ inj

theorem lower [Fintype S] (hl : 1 ≤ l) (X : S → S) (s : S)
    (U : Equiv.Perm S) (veto : S → Prop)
    (test : ∀ (a : Fin l) (b : ℕ), b ≤ l →
      (veto (U^[b] (X^[a.val] s)) ↔ a = top hl ∧ b = 0)) :
    2*l ≤ Fintype.card S := by
  apply twice hl (fun a : Fin l => X^[a.val] s) _ U veto test
  exact preDistinct hl X s veto (by intro a; simpa using test a 0 (by omega))

/-- Upper bound with genuinely invertible x and u updates. -/
def plus (n : ℕ) : Equiv.Perm (ZMod n) := Equiv.addRight 1
def minus (n : ℕ) : Equiv.Perm (ZMod n) := Equiv.addRight (-1)

theorem advance (n a : ℕ) (s : ZMod n) :
    (plus n)^[a] s = s + (a : ZMod n) := by
  induction a with
  | zero => simp
  | succ a ih =>
    rw [iterate_succ_apply', ih]
    change s + (a : ZMod n) + 1 = _
    push_cast
    ring

theorem retreat (n b : ℕ) (s : ZMod n) :
    (minus n)^[b] s = s - (b : ZMod n) := by
  induction b with
  | zero => simp
  | succ b ih =>
    rw [iterate_succ_apply', ih]
    change s - (b : ZMod n) + -1 = _
    push_cast
    ring

theorem residue (hl : 1 ≤ l) (a : Fin l) (b : ℕ) (hb : b ≤ l) :
    ((a.val : ZMod (2*l)) - b = ((l-1 : ℕ) : ZMod (2*l))) ↔
      a = top hl ∧ b = 0 := by
  rw [sub_eq_iff_eq_add, ← Nat.cast_add]
  constructor
  · intro h
    have H := congrArg ZMod.val h
    rw [ZMod.val_natCast, ZMod.val_natCast, Nat.mod_eq_of_lt (by omega),
      Nat.mod_eq_of_lt (by omega)] at H
    exact ⟨Fin.ext (by dsimp [top]; omega), by omega⟩
  · rintro ⟨rfl,rfl⟩
    simp [top]

theorem upper (hl : 1 ≤ l) (a : Fin l) (b : ℕ) (hb : b ≤ l) :
    ((minus (2*l))^[b] ((plus (2*l))^[a.val] 0) = ((l-1 : ℕ) : ZMod (2*l))) ↔
      a = top hl ∧ b = 0 := by
  rw [advance, retreat, zero_add]
  exact residue hl a b hb

theorem clear (n a : ℕ) (s : ZMod n) :
    (minus n)^[a] ((plus n)^[a] s) = s := by
  rw [advance, retreat]
  ring

theorem size (hl : 1 ≤ l) : Nat.card (ZMod (2*l)) = 2*l := by
  have : NeZero (2*l) := ⟨by omega⟩
  rw [Nat.card_eq_fintype_card, ZMod.card]

/-- Stream interpretation, true for x and false for u. Inputs are read
    in list order. The residue does not depend on their interleaving. -/
def stream (n : ℕ) (s : ZMod n) : List Bool → ZMod n
  | [] => s
  | bit :: w => stream n ((if bit then plus n else minus n) s) w

theorem interleave (n : ℕ) (w : List Bool) (s : ZMod n) :
    stream n s w = s + (w.count true : ZMod n) - (w.count false : ZMod n) := by
  induction w generalizing s with
  | nil => simp [stream]
  | cons bit tail ih =>
    rw [stream, ih]
    cases bit <;> simp [plus, minus] <;> ring

theorem interlock (hl : 1 ≤ l) (w : List Bool) (ha : w.count true < l)
    (hb : w.count false ≤ l) :
    stream (2*l) 0 w = ((l-1 : ℕ) : ZMod (2*l)) ↔
      w.count true = l-1 ∧ w.count false = 0 := by
  rw [interleave, zero_add]
  simpa [Fin.ext_iff, top] using residue hl ⟨w.count true, ha⟩ (w.count false) hb

theorem streamClear (n : ℕ) (w : List Bool) (s : ZMod n)
    (balanced : w.count true = w.count false) : stream n s w = s := by
  rw [interleave, balanced]
  ring

end Monitor51
#print axioms Monitor51.preDistinct
#print axioms Monitor51.twice
#print axioms Monitor51.lower
#print axioms Monitor51.advance
#print axioms Monitor51.retreat
#print axioms Monitor51.residue
#print axioms Monitor51.upper
#print axioms Monitor51.clear
#print axioms Monitor51.size
#print axioms Monitor51.interleave
#print axioms Monitor51.interlock
#print axioms Monitor51.streamClear
