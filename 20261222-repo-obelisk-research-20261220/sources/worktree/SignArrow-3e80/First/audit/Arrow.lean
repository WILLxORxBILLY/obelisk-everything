import Obelisk.Recovery
namespace Arrow
open Obelisk
variable {X Y Z K : Type}
def Rec (r : X → Y) (t : X → Z) : Prop :=
  ∃ d : {y // ∃ x, r x = y} → Z, ∀ x, d ⟨r x,x,rfl⟩ = t x

theorem stopAllowed (r : X → Y) (t : X → Z) (h : Rec r t) :
    Rec (fun x => id (r x)) t :=
  (recovery_iff_constant_on_fibres _ _).mpr
    ((recovery_iff_constant_on_fibres r t).mp h)

theorem permanent (r : X → Y) (t : X → Z) (k : Y → K)
    (h : ¬ Rec r t) : ¬ Rec (fun x => k (r x)) t := by
  intro a
  apply h
  apply (recovery_iff_constant_on_fibres r t).mpr
  intro x y e
  exact (recovery_iff_constant_on_fibres _ _).mp a x y (congrArg k e)

def Inj (f : X → Y) := ∀ x y, f x = f y → x = y

theorem count {n m : Nat} (f : Fin n → Fin m) (h : Inj f) : n ≤ m := by
  induction n generalizing m with
  | zero => omega
  | succ n ih =>
    cases m with
    | zero => exact Fin.elim0 (f 0)
    | succ m =>
      let a := (f 0).val
      have ne (i : Fin n) : (f i.succ).val ≠ a := by
        intro e
        have eq := h i.succ 0 (Fin.ext e)
        exact Fin.succ_ne_zero i eq
      let g : Fin n → Fin m := fun i =>
        ⟨if (f i.succ).val < a then (f i.succ).val else (f i.succ).val - 1, by
          have := ne i
          have ha : a < m+1 := (f 0).isLt
          split <;> omega⟩
      have ig : Inj g := by
        intro i j e
        have w := congrArg Fin.val e
        simp only [g] at w
        have hi := ne i
        have hj := ne j
        have q : f i.succ = f j.succ := by
          apply Fin.ext
          split at w <;> split at w <;> omega
        have := h _ _ q
        exact Fin.succ_inj.mp this
      exact Nat.succ_le_succ (ih g ig)

-- An indexed collision family forces at least n distinct auxiliary labels.
theorem floor {n m : Nat} (r : X → Y) (t : X → Z) (w : Fin n → X)
    (same : ∀ i j, r (w i) = r (w j)) (sep : Inj (fun i => t (w i)))
    (s : X → Fin m) (ok : Rec (fun x => (r x,s x)) t) : n ≤ m := by
  apply count (fun i => s (w i))
  intro i j e
  exact sep i j ((recovery_iff_constant_on_fibres _ _).mp ok (w i) (w j)
    (Prod.ext (same i j) e))

theorem exactRepair {n m : Nat} (r : X → Y) (t : X → Z) (w : Fin n → X)
    (same : ∀ i j, r (w i) = r (w j)) (sep : Inj (fun i => t (w i)))
    (tag : X → Fin n) (good : ∀ x y, r x = r y → tag x = tag y → t x = t y) :
    (∃ s : X → Fin m, Rec (fun x => (r x,s x)) t) ↔ n ≤ m := by
  constructor
  · rintro ⟨s, ok⟩
    exact floor r t w same sep s ok
  · intro h
    refine ⟨fun x => ⟨(tag x).val, Nat.lt_of_lt_of_le (tag x).isLt h⟩, ?_⟩
    apply (recovery_iff_constant_on_fibres _ _).mpr
    intro x y e
    exact good x y (congrArg Prod.fst e) (Fin.ext (congrArg (fun p => p.2.val) e))

-- On a fixed full family the origin is indexed by 45 centers, 4 coarse
-- slope classes and 3 lifts. Flattened index = 3 * coarse + lift.
abbrev Origin := Fin 540
def coarse (x : Origin) : Nat := x.val / 3
def blank (_ : Origin) := ()
theorem wrongRepair (m : Nat) :
    (∃ s : Origin → Fin m, Rec (fun x => (coarse x,s x)) id) ↔ 3 ≤ m := by
  refine exactRepair coarse id (fun i : Fin 3 => ⟨i.val,by omega⟩) ?_ ?_
    (fun x => ⟨x.val % 3,by omega⟩) ?_
  · intro i j
    simp only [coarse]
    omega
  · intro i j e
    exact Fin.ext (congrArg (fun x : Origin => x.val) e)
  · intro x y a b
    simp only [coarse] at a
    have c := congrArg Fin.val b
    change x.val % 3 = y.val % 3 at c
    simp only [id]
    exact Fin.ext (by omega)

theorem fullRepair (m : Nat) :
    (∃ s : Origin → Fin m, Rec (fun x => (blank x,s x)) id) ↔ 540 ≤ m :=
  exactRepair blank id id (fun _ _ => rfl) (fun _ _ e => e) id (fun _ _ _ e => e)

inductive Step where | stay | addSix | addSeventeen | fill deriving DecidableEq
def read : Step → Origin → Nat
  | .stay | .addSix => fun x => x.val
  | .addSeventeen => coarse
  | .fill => fun _ => 0

theorem forced (s : Step) :
    (s ≠ .stay ∧ Rec (read s) id) ↔ s = .addSix := by
  unfold Rec
  rw [recovery_iff_constant_on_fibres]
  constructor
  · rintro ⟨h, ok⟩
    cases s with
    | stay => contradiction
    | addSix => rfl
    | addSeventeen => exact absurd (ok 0 1 rfl) (by decide)
    | fill => exact absurd (ok 0 1 rfl) (by decide)
  · rintro rfl
    exact ⟨by decide, fun _ _ e => Fin.ext e⟩
#print axioms stopAllowed
#print axioms permanent
#print axioms wrongRepair
#print axioms fullRepair
#print axioms forced
end Arrow

namespace Arrow
open Obelisk
variable {X Y Z T : Type}

-- If two records are computed from the same origin and each recovers it,
-- there is a decoder in each direction on the reachable records.
theorem mutualRecovery (r : X → Y) (s : X → Z) (a : Rec r id) (b : Rec s id) :
    Rec r s ∧ Rec s r := by
  constructor
  · apply (recovery_iff_constant_on_fibres r s).mpr
    intro x y h
    exact congrArg s ((recovery_iff_constant_on_fibres r id).mp a x y h)
  · apply (recovery_iff_constant_on_fibres s r).mpr
    intro x y h
    exact congrArg r ((recovery_iff_constant_on_fibres s id).mp b x y h)

-- A specified update k has no inverse on the image of r exactly
-- when it merges two different readings of r.
theorem arrow (r : X → Y) (k : Y → Z) :
    ¬ Rec (fun x => k (r x)) r ↔
      ∃ x y, k (r x) = k (r y) ∧ r x ≠ r y := by
  unfold Rec
  rw [recovery_iff_constant_on_fibres]
  constructor
  · intro h
    apply Classical.byContradiction
    intro no
    apply h
    intro x y same
    exact Classical.byContradiction (fun ne => no ⟨x,y,same,ne⟩)
  · rintro ⟨x,y,h,ne⟩ ok
    exact ne (ok x y h)

theorem noSingleMark (mark : Origin → Fin 45) :
    ¬ Rec (fun x => (blank x,mark x)) id := by
  intro h
  have bad := (fullRepair 45).mp ⟨mark,h⟩
  omega
#print axioms mutualRecovery
#print axioms arrow
#print axioms noSingleMark
end Arrow
