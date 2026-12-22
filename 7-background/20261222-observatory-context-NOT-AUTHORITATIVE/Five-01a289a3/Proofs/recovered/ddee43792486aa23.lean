import AnonymousPlane
import ObeliskV6.Bridges.ConstitutiveDistinctions

/-! The three exact rows of the anonymous theorem, represented by
the actual v6 charges X,Z,XZ. The zero charge provides the fourth row.
Each positive pair in any binary alternating space carries this action. -/
set_option autoImplicit false
noncomputable section
namespace Otherness.Return.Native
open ObeliskV6.Cocycles.Z2xZ2
open ObeliskV6.Bridges.RefinementTable
open ObeliskV6.Bridges.ConstitutiveDistinctions
open Otherness.Charge
abbrev neutral : G := ObeliskV6.Cocycles.Z2xZ2.zero

def read (p : G) : Anonymous.Row := (chiB p gX,chiB p gZ,chiB p gXZ)

theorem chart :
    read gX = Anonymous.A ∧ read gZ = Anonymous.B ∧ read gXZ = Anonymous.C ∧
    read neutral = Anonymous.O := by decide +kernel

theorem silent (p : G) : read p = Anonymous.O ↔ p = neutral := by
  rw [chiB_recovers_neutral]
  revert p
  decide +kernel

theorem distinguishes : Function.Injective read :=
  fun {_ _} => (by decide +kernel : ∀ p q : G, read p = read q → p = q) _ _

theorem reads_sum (x y : G) : read (add x y) = Anonymous.add (read x) (read y) := by
  have h := (chiB_recovers_fusion x y (add x y)).mp rfl
  unfold read Anonymous.add
  simp only [h]

theorem four (r : Anonymous.Row) :
    r ∈ Anonymous.responses ↔ ∃! p : G, read p = r := by
  constructor
  · intro h
    have cover : ∀ z : Anonymous.Row, z ∈ Anonymous.responses → ∃ p : G, read p = z := by
      decide +kernel
    obtain ⟨p,hp⟩ := cover r h
    exact ⟨p,hp,fun _ hq => distinguishes (hq.trans hp.symm)⟩
  · rintro ⟨p,rfl,_⟩
    exact (by decide +kernel : ∀ t : G, read t ∈ Anonymous.responses) p

def move (q x : G) : G := if chiB x q then add x q else x

theorem anonymous_step {q x : G} (x0 : x ≠ neutral) (q0 : q ≠ neutral) (ne : x ≠ q) :
    move q x = add x q ∧ read (move q x) = Anonymous.add (read x) (read q) := by
  have h := (otherness_eq_chiB x q).mpr ⟨x0,q0,ne⟩
  simp only [move,h,ite_true,reads_sum,and_self]

theorem two_diagonals (x : G) :
    move x x = x ∧ add x x = neutral ∧ Anonymous.add (read x) (read x) = Anonymous.O := by
  revert x
  decide +kernel

abbrev Live := {x : G // x ≠ neutral}

def step (q x : Live) : Live := ⟨move q.val x.val,
  (by decide +kernel : ∀ u v : G, v ≠ neutral → move u v ≠ neutral) _ _ x.property⟩

theorem record {q x : Live} (ne : q ≠ x) :
    Anonymous.Record q x (step q x) := by
  apply (Anonymous.three ne).mpr
  have distinct : q.val ≠ x.val := fun h => ne (Subtype.ext h)
  have rule : ∀ p t : G, p ≠ neutral → t ≠ neutral → p ≠ t →
      move p t ≠ p ∧ move p t ≠ t ∧
        ∀ v : G, v ≠ neutral → v = p ∨ v = t ∨ v = move p t := by
    decide +kernel
  obtain ⟨a,b,c⟩ := rule _ _ q.property x.property distinct
  refine ⟨fun e => a (congrArg Subtype.val e), fun e => b (congrArg Subtype.val e),fun v => ?_⟩
  rcases c v.val v.property with h|h|h
  · exact Or.inl (Subtype.ext h)
  · exact Or.inr (Or.inl (Subtype.ext h))
  · exact Or.inr (Or.inr (Subtype.ext h))

theorem live_return (q x : Live) : step q (step q x) = x :=
  Subtype.ext ((by decide +kernel : ∀ p t : G, move p (move p t) = t) q.val x.val)

theorem native_forced (f : Live → Live → Live)
    (natural : ∀ g : Equiv.Perm Live, ∀ x y, f (g x) (g y) = g (f x y))
    {p q : Live} (ne : p ≠ q) (rev : f p q = f q p) : f = step := by
  obtain ⟨off,diag,_⟩ := Anonymous.rule f natural ne rev
  funext x y
  by_cases h : x = y
  · subst y
    exact (diag x).trans (Subtype.ext (two_diagonals x.val).1.symm)
  exact Anonymous.unique h (record h) ((Anonymous.three h).mpr (off x y h))

variable {V : Type} [AddCommGroup V] [Module F V]
variable {B : LinearMap.BilinForm F V}

/-- The whole native action, including zero and the diagonal, intertwines
with the ambient transvection on a chosen charge plane. -/
theorem intertwines (a : B.IsAlt) {x y : V} (e : B x y = 1) (q p : G) :
    turn B (embed x y q) (embed x y p) = embed x y (move q p) := by
  unfold turn move
  rw [pairing a x y p q,e,mul_one]
  cases chiB p q <;> simp [bit,fuse]

theorem local_model (a : B.IsAlt) {x y : V} (e : B x y = 1) :
    Function.Injective (embed x y) ∧
    (∀ p q, B (embed x y p) (embed x y q) = bit (chiB p q)) ∧
    (∀ p q, embed x y (add p q) = embed x y p + embed x y q) ∧
    (∀ p q, turn B (embed x y q) (embed x y p) = embed x y (move q p)) := by
  exact ⟨separates a (by rw [e]; decide),fun p q => by rw [pairing a x y p q,e,mul_one],
    fuse x y,fun p q => intertwines a e q p⟩

theorem fills (a : B.IsAlt) {x y : V} (e : B x y = 1) :
    Function.Surjective (embed x y) ↔ OnePlane B := by
  obtain ⟨hx,hy,ne⟩ := edge_nonzero a e
  constructor
  · intro onto
    refine ⟨x,y,e,fun t => ?_⟩
    obtain ⟨⟨u,v⟩,rfl⟩ := onto t
    cases u <;> cases v <;> simp [embed,bit]
  · intro plane t
    have n : (⟨x,hx⟩ : Active V) ≠ ⟨y,hy⟩ := fun h => ne (congrArg Subtype.val h)
    have cover : Four x y := plane_cover a plane n
    rcases cover t with rfl|rfl|rfl|rfl
    · exact ⟨neutral,by simp [embed,bit,neutral,ObeliskV6.Cocycles.Z2xZ2.zero]⟩
    · exact ⟨gX,by simp [embed,bit,gX]⟩
    · exact ⟨gZ,by simp [embed,bit,gZ]⟩
    · exact ⟨gXZ,by simp [embed,bit,gXZ]⟩

end Otherness.Return.Native
#print axioms Otherness.Return.Native.chart
#print axioms Otherness.Return.Native.silent
#print axioms Otherness.Return.Native.four
#print axioms Otherness.Return.Native.reads_sum
#print axioms Otherness.Return.Native.anonymous_step
#print axioms Otherness.Return.Native.two_diagonals
#print axioms Otherness.Return.Native.record
#print axioms Otherness.Return.Native.live_return
#print axioms Otherness.Return.Native.native_forced
#print axioms Otherness.Return.Native.local_model
#print axioms Otherness.Return.Native.fills
