import PairBridge
/-!
All tests use the dictionary's Covers and turnProfile. Paths are witnesses
quantified over in a test. They neither store a trace nor cause a step.
-/
open ObeliskUnified ObeliskDictionary ObeliskBridge
namespace Preservation
variable {X R Y Z : Type}

theorem append_keeps {r : X → R} {q : X → Y} (ok : Covers r q) (extra : X → Z) :
    Covers (fun x => (r x, extra x)) q :=
  fun x y h => ok x y (congrArg Prod.fst h)

theorem no_repair {r : X → R} {q : X → Y} (bad : ¬ Covers r q) (f : R → Z) :
    ¬ Covers (fun x => f (r x)) q :=
  fun ok => bad (fun x y h => ok x y (congrArg f h))

-- Start at any available state. Zero further actions is the empty suffix
-- of F20. There is no identity action added to the alphabet.
inductive Path (E : X → X → Prop) (x : X) : X → Prop
| nil : Path E x x
| more {y z : X} : Path E x y → E y z → Path E x z

abbrev Cases (E : X → X → Prop) := {p : X × X // Path E p.1 p.2}
def Pool (E : X → X → Prop) (r : X → R) (q : X → Y) :=
  Covers (fun i : Cases E => r i.val.2) (fun i => q i.val.1)

theorem pool_iff (E : X → X → Prop) (r : X → R) (q : X → Y) :
    Pool E r q ↔ Covers r q ∧ ∀ x y, E x y → q x = q y := by
  constructor
  · intro h
    exact ⟨fun x y e => h ⟨(x,x),.nil⟩ ⟨(y,y),.nil⟩ e,
      fun x y e => h ⟨(x,y),.more .nil e⟩ ⟨(y,y),.nil⟩ rfl⟩
  · rintro ⟨h,k⟩
    have survives : ∀ x y, Path E x y → q x = q y := by
      intro x y p
      induction p with
      | nil => rfl
      | more _ edge ih => exact ih.trans (k _ _ edge)
    intro i j eq
    exact (survives _ _ i.property).trans
      ((h _ _ eq).trans (survives _ _ j.property).symm)

-- Removing any set of continuations cannot invalidate this requirement.
theorem restrict_pool {E E' : X → X → Prop} {r : X → R} {q : X → Y}
    (h : Pool E r q) (sub : ∀ x y, E' x y → E x y) : Pool E' r q :=
  (pool_iff _ _ _).mpr ⟨((pool_iff _ _ _).mp h).1,
    fun x y e => ((pool_iff _ _ _).mp h).2 x y (sub x y e)⟩

-- Any test of a final record on a given family of traces. If it already
-- succeeds on the empty suffix it cannot require execution. Existence is
-- necessary to avoid vacuity when claiming a nonempty successful route.
theorem need_nonempty {A : Type} (r : List A → X → R) (q : X → Y)
    (ok : ∃ w, Covers (r w) q) :
    ((∃ w, Covers (r w) q) ∧ ∀ w, Covers (r w) q → w ≠ []) ↔
      ¬ Covers (r []) q := by
  constructor
  · exact fun h empty => h.2 [] empty rfl
  · exact fun bad => ⟨ok, fun _ h e => bad (e ▸ h)⟩

abbrev P (n : Nat) := Fin n → Bool
variable {n : Nat} (D : Fin n → Fin n → Bool)
theorem shift (q a x : P n) :
    pairD D q (turnProfile D a x) =
      xor (pairD D q x) (pairD D a x && pairD D q a) := by
  cases e : pairD D a x with
  | false => simp [turnProfile,e]
  | true =>
    have h := pairD_comb_right D q x a true
    simp only [Bool.true_and] at h
    simp only [turnProfile,e,↓reduceIte,Bool.true_and]
    exact h

theorem exactly_silent (q a x : P n) (pos : pairD D a x = true) :
    pairD D q (turnProfile D a x) = pairD D q x ↔ pairD D q a = false := by
  rw [shift, pos]
  cases pairD D q x <;> cases pairD D q a <;> decide

-- E indexes possibilities only. This is pooled recovery for a family
-- of questions, with no branch label and no clock in the record.
theorem keep_family {I : Type} (w : I → P n) (allowed : P n → P n → Prop)
    (r : P n → R) :
    Pool (fun x y => ∃ a, allowed x a ∧ y = turnProfile D a x) r
      (fun x i => pairD D (w i) x) ↔
    Covers r (fun x i => pairD D (w i) x) ∧
    ∀ x a, allowed x a → pairD D a x = true → ∀ i, pairD D (w i) a = false := by
  rw [pool_iff]
  constructor
  · rintro ⟨h,k⟩
    exact ⟨h,fun x a e pos i => (exactly_silent D _ _ _ pos).mp
      (congrFun (k x _ ⟨a,e,rfl⟩).symm i)⟩
  · rintro ⟨h,k⟩
    refine ⟨h,?_⟩
    rintro x _ ⟨a,e,rfl⟩
    funext i
    cases t : pairD D a x with
    | false => simp [turnProfile,t]
    | true => exact ((exactly_silent D _ _ _ t).mpr (k x a e t i)).symm

-- Full input domain, a single final comparison, the same word applied
-- to every input. Pulling the probe backwards reads the initial input.
def run (x : P n) : List (P n) → P n
| [] => x
| a::w => run (turnProfile D a x) w

def pull (r : P n) : List (P n) → P n
| [] => r
| a::w => turnProfile D a (pull r w)

variable (sym : ∀ i j, D i j = D j i)
include sym in
theorem pull_read (r x : P n) (w : List (P n)) :
    pairD D r (run D x w) = pairD D (pull D r w) x := by
  induction w generalizing x with
  | nil => rfl
  | cons a w ih =>
    simp only [run,pull,ih]
    rw [pairD_symm D sym (turnProfile D a _) x,shift,shift,
        pairD_symm D sym x (pull D r w),pairD_symm D sym x a,
        pairD_symm D sym a (pull D r w),Bool.and_comm]

-- Zero maps to zero, so an arbitrary decoder of one bit cannot use a
-- complement to obtain a nonconstant comparison.
theorem one_bit (f g : X → Bool) (h : ∃ x, g x = true)
    (z : ∃ x, f x = false ∧ g x = false) :
    Covers f g ↔ ∀ x, f x = g x := by
  obtain ⟨y,hy⟩ := h
  obtain ⟨t,ht,gt⟩ := z
  constructor
  · intro c x
    have fy : f y = true := by
      cases ey : f y with
      | true => rfl
      | false => have eq := c y t (ey.trans ht.symm); simp [hy,gt] at eq
    cases ex : f x with
    | true => exact (hy.symm.trans (c x y (ex.trans fy.symm)).symm)
    | false => exact gt.symm.trans (c x t (ex.trans ht.symm)).symm
  · exact fun eq x y e => (eq x).symm.trans (e.trans (eq y))

theorem zero_read (r : P n) : pairD D r (fun _ => false) = false := by
  have h := pairD_comb_right D r (fun _ => false) (fun _ => false) true
  simp at h
  exact h

include sym in
theorem transport_iff (r q : P n) (visible : ∃ x, pairD D q x = true)
    (w : List (P n)) :
    Covers (fun x => pairD D r (run D x w)) (pairD D q) ↔
      ∀ x, pairD D (pull D r w) x = pairD D q x := by
  simp only [pull_read D sym]
  exact one_bit _ _ visible ⟨_,zero_read D _,zero_read D _⟩

end Preservation
#print axioms Preservation.append_keeps
#print axioms Preservation.no_repair
#print axioms Preservation.pool_iff
#print axioms Preservation.restrict_pool
#print axioms Preservation.need_nonempty
#print axioms Preservation.shift
#print axioms Preservation.exactly_silent
#print axioms Preservation.keep_family
#print axioms Preservation.transport_iff

namespace Preservation
open ObeliskBridge
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
include sym diag
/-- On the full input space, the one-turn solution for two different
visible probes is unique up to equality of comparison profiles. -/
theorem one_turn (r q a : P n) (visible : ∃ x, pairD D q x = true)
    (diff : ¬ ∀ x, pairD D r x = pairD D q x) :
    Covers (fun x => pairD D r (turnProfile D a x)) (pairD D q) ↔
      pairD D r q = true ∧ ∀ x, pairD D a x = pairD D (otherProfile r q) x := by
  have sum (x : P n) : pairD D (otherProfile r q) x = xor (pairD D r x) (pairD D q x) := by
    have s := pairD_comb_left D r q x true
    simp only [Bool.true_and] at s
    exact s
  have iff := one_bit (fun x => pairD D r (turnProfile D a x)) (pairD D q) visible
    ⟨fun _ => false,by rw [shift,zero_read,zero_read]; rfl,zero_read D _⟩
  rw [iff]
  constructor
  · intro h
    have hit : pairD D r a = true := by
      cases e : pairD D r a with
      | true => rfl
      | false =>
        apply False.elim
        apply diff
        intro x
        have k := h x
        simpa only [shift,e,Bool.and_false,Bool.xor_false] using k
    have equalRows (x : P n) : pairD D a x = pairD D (otherProfile r q) x := by
      rw [sum,← h x,shift,hit]
      cases pairD D r x <;> cases pairD D a x <;> rfl
    refine ⟨?_,equalRows⟩
    rw [pairD_symm D sym r a, equalRows r,sum,pairD_self D sym diag,
        Bool.false_xor,pairD_symm D sym q r] at hit
    exact hit
  · rintro ⟨hit,eq⟩ x
    rw [shift,pairD_symm D sym r a,eq,eq,sum,sum,pairD_self D sym diag,
        pairD_symm D sym q r,hit]
    cases pairD D r x <;> cases pairD D q x <;> rfl
end Preservation
#print axioms Preservation.one_turn
