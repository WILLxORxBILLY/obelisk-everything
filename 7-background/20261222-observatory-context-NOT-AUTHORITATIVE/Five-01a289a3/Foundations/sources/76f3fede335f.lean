import InternalCycle
import SharedProduct

/-! Two independent operational tests of the *same* product law.
Transport is the rational rank-one two-coset model of EndTable.
Neither operation on bare labels is a condition on a bulk by itself. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory
namespace Two
open Circuit
theorem any_pair : ∀ a b : V, a ≠ 0 → b ≠ 0 → a ≠ b →
    (∀ y, s a (s b y) = turn y) ∨ (∀ y, s a (s b y) = back y) := by decide +kernel
theorem lifted_order :
    (∀ x, vis (cycleMap x) = turn (vis x) ∧ vis (cycleMap (cycleMap x)) = back (vis x) ∧
      cycleMap (cycleMap (cycleMap x)) = x) ∧ cycleMap 1 ≠ 1 ∧ cycleMap (cycleMap 1) ≠ 1 :=
  by decide +kernel

theorem pair_iff (t : Bool) (a b : V) (ha : a ≠ 0) (hb : b ≠ 0) (ne : a ≠ b) :
    Lifts (prod t) (fun y => s a (s b y)) ↔ t = true := by
  rcases any_pair a b ha hb ne with p|p
  · rw [show (fun y => s a (s b y)) = turn from funext p]; exact (lift_iff t).1
  · rw [show (fun y => s a (s b y)) = back from funext p]; exact (lift_iff t).2

#print axioms any_pair
#print axioms lifted_order
#print axioms pair_iff
end Two

namespace Return
-- A single output bit suffices on each fixed preparation. With the
-- preparation forgotten the endpoints alone no longer suffice.
def sign (g : E) := (g.val/2)%2 == 1
theorem sign_decoder (p : E) : Reads (fun w => sign (after true p w)) Prod.fst := by
  rw [fibres]
  rintro ⟨b,i⟩ ⟨c,j⟩
  exact (by decide +kernel : ∀ p b i c j,
    sign (after true p (b,i)) = sign (after true p (c,j)) → b = c) p b i c j

theorem forgotten :
    ¬ Reads (fun w : E × Trial => after true w.1 w.2) (fun w => w.2.1) := by
  intro h
  have bad := (fibres _ _).mp h (0,false,0) (2,true,0) rfl
  contradiction

#print axioms sign_decoder
#print axioms forgotten
end Return

namespace Two
open Circuit Circuit.Routes Return

-- Attach the tested operation to the actual transport table. No choice
-- of product parameter, coordinates on the classes or bulk verdict is given.
def Admits (A : Dec) (test : Bool → Prop) := ∃ t, Table A (prod t) ∧ test t
theorem admits_iff (A : Dec) (test : Bool → Prop) (ht : ∀ t, test t ↔ t = true) :
    Admits A test ↔ Table A H := by
  simp only [Admits,ht]
  exact ⟨fun ⟨_,p,rfl⟩ => p,fun h => ⟨true,h,rfl⟩⟩

theorem selectors (f : Bulk) (hf : Blind f) (d : G) (hd : Central d) (odd : aa d = 1)
    (i : Fin 4) (l : I) (A : Dec) (ha : Decorates f d i l A)
    (p q : V) (hp : p ≠ 0) (hq : q ≠ 0) (ne : p ≠ q) (m : Machine) :
    (Admits A (fun t => Lifts (prod t) (fun y => s p (s q y))) ↔ Table A H) ∧
    (Admits A Round ↔ Table A H) ∧
    (Table A H ↔ Matches f twist) ∧ (Matches f twist ↔ Changes f d i) ∧
    (Admits A m.Uses ↔ m.Test ∧ Matches f twist) := by
  obtain ⟨_,ht,hc⟩ := (end_iff f hf d hd odd i l).2 A ha
  refine ⟨admits_iff _ _ (fun t => pair_iff t p q hp hq ne),
    admits_iff _ _ round_iff,ht,ht.symm.trans hc,?_⟩
  constructor
  · rintro ⟨t,table,used⟩
    obtain ⟨test,rfl⟩ := (m.uses_iff t).mp used
    exact ⟨test,ht.mp table⟩
  · rintro ⟨test,tw⟩
    exact ⟨true,ht.mpr tw,(m.uses_iff true).mpr ⟨test,rfl⟩⟩

theorem fixed_table (f : Bulk) (hf : Blind f) (d : G) (hd : Central d) (odd : aa d = 1)
    (i : Fin 4) (l : I) (A : Dec) (ha : Decorates f d i l A)
    (t : Bool) (tab : Table A (prod t)) :
    (Lifts (prod t) turn ↔ Matches f twist) ∧
    (Round t ↔ Changes f d i) ∧ (Round t ↔ Matches f twist) := by
  obtain ⟨_,ht,hc⟩ := (end_iff f hf d hd odd i l).2 A ha
  have exactT : t = true ↔ Table A H := by
    cases t
    · exact iff_of_false (by decide) (incompatible A tab)
    · exact iff_of_true rfl tab
  exact ⟨(lift_iff t).1.trans (exactT.trans ht),
    (round_iff t).trans (exactT.trans hc),(round_iff t).trans (exactT.trans ht)⟩

-- A separate return device may pass its test alongside an untwisted wall.
theorem independent :
    example16.Test ∧ ∃ A, Decorates zero tt 0 0 A ∧ Table A D ∧ ¬ Table A H := by
  obtain ⟨⟨A,h⟩,p⟩ := end_iff zero controls.1 tt (by unfold Central; decide) (by decide) 0 0
  have hd := (p A h).1.mpr ((to_zero zero).mpr (flat _))
  exact ⟨realized,A,h,hd,incompatible A hd⟩

#print axioms admits_iff
#print axioms selectors
#print axioms fixed_table
#print axioms independent
end Two
end TwistStudy.Memory
