import Oct
import Mathlib.Data.Fintype.Card
namespace Directions
set_option maxHeartbeats 2000000
variable {V I : Type} [DecidableEq I] {s : Space V} (f : Frame s I)

def Permitted (g : I → I) :=
  Function.Bijective g ∧ ∀ i j, A f (g i) (g j) = A f i j
abbrev Aut := {g : I → I // Permitted f g}
def fixed (i : I) := ∀ g : Aut f, g.val i = i
def selectable := ∃ i, Recover (read f i) Subtype.val ∧ fixed f i

theorem point_iff (i : I) :
    Recover (fun _ : Aut f => ()) (fun g => g.val i) ↔ fixed f i := by
  rw [fibre]
  constructor
  · intro k g
    exact k g ⟨id,⟨Function.bijective_id,fun _ _ => rfl⟩⟩ rfl
  · intro k u v _
    exact (k u).trans (k v).symm

theorem selection_iff :
    selectable f ↔ ∃ i, safe f i ∧ Recover (fun _ : Aut f => ()) (fun g => g.val i) := by
  simp only [selectable,recover_iff,point_iff]

theorem mark_iff {Y : Type} (tag : Aut f → Y) (i : I) :
    Recover tag (fun g => g.val i) ↔
      ∀ g h, tag g = tag h → g.val i = h.val i := fibre _ _

theorem marked_orbit {Y : Type} [Fintype I] [Fintype Y] (i : I)
    (trans : ∀ j, ∃ g : Aut f, g.val i = j)
    (tag : Aut f → Y) (works : Recover tag (fun g => g.val i)) :
    Fintype.card I ≤ Fintype.card Y := by
  let g := fun j => Classical.choose (trans j)
  have val (j) : (g j).val i = j := Classical.choose_spec (trans j)
  have inj : Function.Injective (fun j => tag (g j)) := by
    intro j k e
    exact (val j).symm.trans (((mark_iff f tag i).mp works _ _ e).trans (val k))
  exact Fintype.card_le_of_injective _ inj

theorem mark_attained (i : I) :
    Recover (fun g : Aut f => g.val i) (fun g => g.val i) :=
  (fibre _ _).mpr (fun _ _ a => a)

/-- Local copies of an unmarked graph may be identified by different maps.
    Transport of the chosen vertex agrees for all such maps exactly for a fixed point. -/
theorem independent_transport (i : I) :
    fixed f i ↔ ∀ u v : I → I, Function.Bijective u → Function.Bijective v →
      (∀ x y, A f (u x) (u y) = A f (v x) (v y)) →
      ∀ x y, u x = i → v y = i → x = y := by
  constructor
  · intro hold u v bu bv e x y ux vy
    let w := fun z => Classical.choose (bu.2 z)
    have rw' (z) : u (w z) = z := Classical.choose_spec (bu.2 z)
    have lw (z) : w (u z) = z := bu.1 (rw' _)
    have bw : Function.Bijective w := ⟨fun a b h => (rw' a).symm.trans
      ((congrArg u h).trans (rw' b)),fun z => ⟨u z,lw z⟩⟩
    have p : Permitted f (v ∘ w) := by
      refine ⟨bv.comp bw,?_⟩
      intro a b
      exact (e _ _).symm.trans (by rw [rw',rw'])
    have m : v (w i) = i := hold ⟨_,p⟩
    have t : w i = x := bu.1 ((rw' i).trans ux.symm)
    exact bv.1 ((congrArg v t.symm).trans (m.trans vy.symm))
  · intro k g
    obtain ⟨y,hy⟩ := g.property.1.2 i
    have e : i = y := k id g.val Function.bijective_id g.property.1
      (fun x t => (g.property.2 x t).symm) i y rfl hy
    exact (congrArg g.val e).trans hy

def turn (t i : Fin 8) := i + t
theorem rotation_pairing :
    ∀ t i j, A oct (turn t i) (turn t j) = A oct i j := by decide +kernel
theorem rotation (t : Fin 8) : Permitted oct (turn t) := by
  have a : ∀ u x y, turn u x = turn u y → x = y := by decide +kernel
  have b : ∀ u y, ∃ x, turn u x = y := by decide +kernel
  exact ⟨⟨fun _ _ => a t _ _,b t⟩,rotation_pairing t⟩

theorem oct_trans (i j : Fin 8) : ∃ g : Aut oct, g.val i = j := by
  have k : ∀ x y, ∃ t, turn t x = y := by decide +kernel
  obtain ⟨t,h⟩ := k i j
  exact ⟨⟨_,rotation t⟩,h⟩

theorem oct_separation :
    (∀ i, Recover (read oct i) Subtype.val) ∧ ¬ selectable oct := by
  refine ⟨oct_all,?_⟩
  rintro ⟨i,_,h⟩
  have d : ∀ j, turn 1 j ≠ j := by decide +kernel
  exact d i (h ⟨_,rotation 1⟩)

theorem oct_exact_bits (i : Fin 8) (b : Nat) :
    (∃ tag : Aut oct → Fin (2^b), Recover tag (fun g => g.val i)) ↔ 3 ≤ b := by
  constructor
  · rintro ⟨tag,h⟩
    have c := marked_orbit oct i (oct_trans i) tag h
    simp only [Fintype.card_fin] at c
    by_contra! k
    have t := Nat.pow_le_pow_right (by decide : 0 < 2) (show b ≤ 2 by omega)
    omega
  · intro h
    have c : 8 ≤ 2^b := Nat.pow_le_pow_right (by decide : 0 < 2) h
    refine ⟨fun g => Fin.castLE c (g.val i),(fibre _ _).mpr ?_⟩
    intro g k e
    exact Fin.ext (congrArg (fun x : Fin (2^b) => x.val) e)

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms point_iff
#print axioms selection_iff
#print axioms mark_iff
#print axioms marked_orbit
#print axioms mark_attained
#print axioms independent_transport
#print axioms rotation_pairing
#print axioms rotation
#print axioms oct_trans
#print axioms oct_separation
#print axioms oct_exact_bits
end Directions
