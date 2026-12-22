import Overlap
namespace LegalParity
open ObeliskV6.Bridges.ExchangeSelectors
open Return Joint Privilege
open Persistent (V F)
set_option synthInstance.maxSize 4096
set_option maxHeartbeats 5000000

-- Either side can hand off. The new label is the most recent mixed result.
def hand (l r : V) (left : Bool) : V × V :=
  if left then (F l r,r) else (l,F l r)
theorem choices : ∀ l r : V, l ≠ 0 → r ≠ 0 → l ≠ r →
    ∀ t : V, t ≠ 0 → t ≠ F l r →
      ∃ b, let z := hand l r b
           z.1 ≠ 0 ∧ z.2 ≠ 0 ∧ z.1 ≠ z.2 ∧ F z.1 z.2 = t := by decide +kernel

-- Product convention, with first event at the right end. Start fixed.
def legal (start : Key) : Path → Bool
  | [] => true
  | [i] => i == start
  | a::b::w => (a != b) && legal start (b::w)
def lead (start k : Key) := if start = k then [k] else [k,start]

theorem testWords : ∀ start i j k : Key, i ≠ j → j ≠ k → i ≠ k →
    let w := lead start j
    legal start (i::w) ∧ legal start (j::k::w) ∧
    (j::k::w).length ≤ 4 ∧ (i::w).length ≤ 4 ∧
    During.parity (i::w) ≠ During.parity (j::k::w) := by decide +kernel

abbrev Short (start : Key) := {w : Path // legal start w ∧ w.length ≤ 4}

theorem shortIff {m : Machine} {x : X} (r : Reuse m x) (start : Key) :
    Reads (fun w : Short start => Joint.actual m x w.val) (fun w => During.parity w.val)
      ↔ m.Regular := by
  unfold Reads
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h
    have distinguish (i j k : Key) (ij : i ≠ j) (jk : j ≠ k) (ik : i ≠ k)
        (e : Joint.actual m x [i] = Joint.actual m x [j,k]) : False := by
      obtain ⟨a,b,c,d,ne⟩ := testWords start i j k ij jk ik
      let w := lead start j
      exact ne (h ⟨i::w,a,d⟩ ⟨j::k::w,b,c⟩ (Privilege.shift r e w))
    have ok (i j k : Key) (ij : i ≠ j) (jk : j ≠ k) (ik : i ≠ k) : Pass m x i j k :=
      (decode _ _ _ _).mpr ⟨distinguish i j k ij jk ik,distinguish i k j ik (Ne.symm jk) ij⟩
    exact (classification r).2.1.mp ⟨ok _ _ _ (by decide) (by decide) (by decide),
      ok _ _ _ (by decide) (by decide) (by decide),ok _ _ _ (by decide) (by decide) (by decide)⟩
  · intro reg u v e
    exact (Obelisk.recovery_iff_constant_on_fibres (Joint.actual m x) During.parity).mp
      ((During.parityIff r).mpr reg) u.val v.val e
end LegalParity
#print axioms LegalParity.choices
#print axioms LegalParity.shortIff
namespace LegalParity
open ObeliskV6.Bridges.ExchangeSelectors
open Return Joint Privilege

-- Three contacts from B do not suffice to force regularity.
def small : List Path := [[],[1],[0,1],[2,1],[1,0,1],[2,0,1],[0,2,1],[1,2,1]]
theorem covered (w : Path) (h : legal 1 w) (len : w.length ≤ 3) : w ∈ small := by
  match w with
  | [] => decide
  | [i] => exact (by decide : ∀ a : Key, legal 1 [a] → [a] ∈ small) i h
  | [i,j] => exact (by decide : ∀ a b : Key, legal 1 [a,b] → [a,b] ∈ small) i j h
  | [i,j,k] => exact (by decide : ∀ a b c : Key, legal 1 [a,b,c] → [a,b,c] ∈ small) i j k h
  | _::_::_::_::_ => simp at len

abbrev Tiny := {w : Path // legal 1 w ∧ w.length ≤ 3}
theorem sharp :
    ¬ Control.machine.Regular ∧ Reuse Control.machine (0,0) ∧
    Reads (fun w : Tiny => Joint.actual Control.machine (0,0) w.val)
      (fun w => During.parity w.val) := by
  obtain ⟨_,_,_,_,u⟩ := readings_witness.2
  refine ⟨Control.failure.2,(u (0,0)).1,?_⟩
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  have tab : ∀ i ∈ small, ∀ j ∈ small, Joint.actual Control.machine (0,0) i =
      Joint.actual Control.machine (0,0) j → During.parity i = During.parity j := by decide +kernel
  exact fun a b => tab _ (covered _ a.property.1 a.property.2) _ (covered _ b.property.1 b.property.2)
end LegalParity
#print axioms LegalParity.sharp
