import Otherness
import FourthProbe
import Mathlib.SetTheory.Cardinal.Finite

/-! Binary repairs, restriction, extension and calibrated counts.
A complete bit is arbitrary on one chosen member of each pair and then fixed
on its mate. Only the image of the retained description indexes these choices.
No linearity is imposed on the bit. -/
set_option autoImplicit false
namespace Obeliskal
open Forcing
variable {X Y : Type}

private theorem undo (a b : Bool) : ((a ^^ b) ^^ b) = a := by
  cases a <;> cases b <;> rfl

def Repairs (r : X → Y) := {p : X → Bool // Recovers (augment r p) id}

/-- A bit offset on the image, including singleton fibres, always works. -/
def encodeOffset (r : X → Y) (q : X → Bool) (faith : Recovers (augment r q) id)
    (f : Set.range r → Bool) : Repairs r :=
  ⟨fun x => (f ⟨r x, x, rfl⟩) ^^ q x, by
    rw [binary_repair r q faith]
    refine ⟨f, ?_⟩
    intro x
    exact (undo (f ⟨r x,x,rfl⟩) (q x)).symm⟩

theorem offset_bijective (r : X → Y) (q : X → Bool) (faith : Recovers (augment r q) id) :
    Function.Bijective (encodeOffset r q faith) := by
  constructor
  · intro f g h
    funext y
    obtain ⟨v,x,rfl⟩ := y
    have e := congrFun (congrArg (fun p : Repairs r => p.val) h) x
    change (f ⟨r x,x,rfl⟩ ^^ q x) = (g ⟨r x,x,rfl⟩ ^^ q x) at e
    cases c : q x <;> rw [c] at e <;> simpa using e
  · rintro ⟨p,hp⟩
    obtain ⟨f,hf⟩ := (binary_repair r q faith p).mp hp
    refine ⟨f, Subtype.ext ?_⟩
    funext x
    change (f ⟨r x,x,rfl⟩ ^^ q x) = p x
    rw [hf]
    exact undo (p x) (q x)

theorem count_repairs (r : X → Y) [Finite (Set.range r)]
    (q : X → Bool) (faith : Recovers (augment r q) id) :
    Nat.card (Repairs r) = 2 ^ Nat.card (Set.range r) := by
  rw [← Nat.card_congr (Equiv.ofBijective _ (offset_bijective r q faith)), Nat.card_fun]
  simp

/-- Restriction is valid even when a predicate removes one member of a fibre. -/
theorem restrict_repair (r : X → Y) (q : X → Bool) (faith : Recovers (augment r q) id)
    (P : X → Prop) :
    Recovers (augment (fun t : Subtype P => r t.val) (fun t => q t.val)) id := by
  rw [faithful] at faith ⊢
  intro a b eq
  exact Subtype.ext (faith eq)

/-- Any complete binary repair on a subset extends to a complete repair on X,
provided one ambient complete bit q is known. -/
theorem extend_repair (r : X → Y) (q : X → Bool) (faith : Recovers (augment r q) id)
    (P : X → Prop) (p : Subtype P → Bool)
    (hp : Recovers (augment (fun t : Subtype P => r t.val) p) id) :
    ∃ p' : X → Bool, Recovers (augment r p') id ∧ ∀ t : Subtype P, p' t.val = p t := by
  classical
  let s := fun t : Subtype P => r t.val
  let bit := fun t : Subtype P => q t.val
  have ok : Recovers (augment s bit) id := restrict_repair r q faith P
  obtain ⟨f,hf⟩ := (binary_repair s bit ok p).mp hp
  let g : Set.range r → Bool := fun y =>
    if h : y.val ∈ Set.range s then f ⟨y.val,h⟩ else false
  refine ⟨(encodeOffset r q faith g).val,(encodeOffset r q faith g).property,?_⟩
  intro t
  change (g ⟨s t,t.val,rfl⟩ ^^ bit t) = p t
  have m : s t ∈ Set.range s := ⟨t,rfl⟩
  dsimp [g]
  rw [dite_eq_left m,hf]
  exact undo (p t) (bit t)

open Response
variable {W : Type} (B : Algebra W)

def inside (s : List W) (t : {w // B.InSpan s w}) := record B s t.val

theorem survivor_repair (s : List W) (x : W)
    (span : ∀ t, B.InSpan (x :: s) t) (essential : ¬ B.InSpan s x) :
    (¬ Recovers (inside B s) id) ∧
    Recovers (augment (inside B s) (fun t => B.test x t.val)) id ∧
    (∀ p, Recovers (augment (inside B s) p) id ↔
      Recovers (inside B s) (fun t => p t ^^ B.test x t.val)) ∧
    (∀ p, Recovers (augment (inside B s) p) id →
      ∃ p' : W → Bool, Recovers (augment (record B s) p') id ∧
        ∀ t : {w // B.InSpan s w}, p' t.val = p t) := by
  have ok := (repair_cell B s x span essential).2.1
  have small := restrict_repair _ _ ok (B.InSpan s)
  refine ⟨?_,small,binary_repair _ _ small,extend_repair _ _ ok (B.InSpan s)⟩
  obtain ⟨u,hu,xu,_⟩ := B.unique_dual span essential
  have live := B.dual_survives span hu xu
  obtain ⟨ne,mem,same⟩ := B.survivor_pair span hu xu u
  intro h
  apply ne
  have e : inside B s ⟨B.join u u,mem.mpr live⟩ = inside B s ⟨u,live⟩ :=
    funext fun k => (same _).mpr (.inr rfl) _ k.property
  exact congrArg Subtype.val ((faithful _).mp h e)

open ObeliskV6.Cocycles.Z2xZ2 FourthProbe

/-- Coordinates on the eight survivors are (A,B,D). The C coordinate is A XOR B. -/
def cube8 (t : G × Bool) := onABC (pair t.1 t.2)

theorem cube8_faith : Recovers (augment cube8 Prod.snd) id := by
  rw [faithful]
  intro a b e
  exact congrArg (fun t : (G × Bool) × Bool => (t.1.1,t.2)) e

theorem cube8_missing : ¬ Recovers cube8 id := by
  intro h
  have e := (faithful _).mp h (show cube8 (zero,false) = cube8 (zero,true) from rfl)
  exact Bool.false_ne_true (congrArg Prod.snd e)

def cube8_range : G ≃ Set.range cube8 where
  toFun q := ⟨cube8 (q,false),⟨(q,false),rfl⟩⟩
  invFun t := t.val.1
  left_inv _ := rfl
  right_inv t := by
    obtain ⟨_,⟨q,d⟩,rfl⟩ := t
    rfl

theorem cube8_count : Nat.card (Repairs cube8) = 16 := by
  rw [count_repairs _ _ cube8_faith, ← Nat.card_congr cube8_range]
  simp [G]

theorem full_faith : Recovers (augment onABC (fun w => w.2.2)) id := by
  rw [faithful]
  intro a b e
  exact congrArg (fun t : (G × Bool) × Bool => (t.1.1,(t.1.2,t.2))) e

def full_range : G × Bool ≃ Set.range onABC where
  toFun t := ⟨t,⟨(t.1,(t.2,false)),rfl⟩⟩
  invFun t := t.val
  left_inv _ := rfl
  right_inv _ := rfl

theorem full_count : Nat.card (Repairs onABC) = 256 := by
  rw [count_repairs _ _ full_faith, ← Nat.card_congr full_range]
  simp [G]

#print axioms offset_bijective
#print axioms count_repairs
#print axioms restrict_repair
#print axioms extend_repair
#print axioms survivor_repair
#print axioms cube8_faith
#print axioms cube8_missing
#print axioms cube8_count
#print axioms full_faith
#print axioms full_count

#print axioms undo
end Obeliskal
