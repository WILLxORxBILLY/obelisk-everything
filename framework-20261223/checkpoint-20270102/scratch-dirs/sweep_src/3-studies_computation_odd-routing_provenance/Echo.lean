import Contacts
namespace Provenance
open Compatibility Continuing Act
open Moving (axis active compose)
open ObeliskV6.Bridges.QuaternionFourClass (G)
open ObeliskV6.Bridges.ExchangeSelectors.Return (Reads)
set_option maxHeartbeats 160000000
set_option maxRecDepth 16000

def there := [d,f,F,c]
def back := [c,F,f,d]
def pulse (k r : Bool) (s : Sites) :=
  if allow k r s F then attempt k r s F else attempt k r s f
def cycle (k r : Bool) (s : Sites) : Nat → Sites
  | 0 => s
  | n+1 => pulse k r (cycle k r s n)
def unique (k r : Bool) (s : Sites) := allow k r s F != allow k r s f
def uniqueRun (k r : Bool) (s : Sites) : Nat → Bool
  | 0 => true
  | n+1 => unique k r s && uniqueRun k r (pulse k r s) n
def middle (k r : Bool) (s : Sites) := act k r s there
def signal (k r : Bool) (s : Sites) := axis (pulse k r (middle k r s)).v == 0
def restore (k r : Bool) (s : Sites) := act k r (cycle k r (middle k r s) 8) back

-- At the middle, U and A remain, V and B encode the comparison.
theorem outwards : ∀ u v, active u v → ∀ k r e,
    let s := seat r u v e
    let m := middle k r s
    validPath k r s there = true ∧
    m = ⟨u,mark e u,mark (!e) (compose r v u),minus v⟩ := by decide +kernel

theorem homewards : ∀ u v, active u v → ∀ k r e,
    let m : Sites := ⟨u,mark e u,mark (!e) (compose r v u),minus v⟩
    validPath k r m back = true ∧ act k r m back = seat r u v e := by decide +kernel

theorem readout : ∀ u v, active u v → ∀ k r e,
    let m : Sites := ⟨u,mark e u,mark (!e) (compose r v u),minus v⟩
    (axis (pulse k r m).v == 0) = e ∧ (axis (pulse k r m).b == 0) = !e ∧
    uniqueRun k r m 8 = true ∧ cycle k r m 8 = m := by decide +kernel

theorem sound (u v : G) (h : active u v) (k r e : Bool) :
    let s := seat r u v e
    signal k r s = e ∧ (signal k r s = false ↔ redistribution s) ∧
    restore k r s = s ∧ validPath k r s there = true ∧
    uniqueRun k r (middle k r s) 8 = true ∧ validPath k r (middle k r s) back = true := by
  have a := outwards u v h k r e
  have b := homewards u v h k r e
  have t := readout u v h k r e
  have j := label u v h r e
  intro s
  have q : signal k r s = e := by
    unfold signal s
    rw [a.2];exact t.1
  refine ⟨q,?_,?_,a.1,?_,?_⟩
  · rw [cut s j.1,q,j.2.1]
  · unfold restore s
    rw [a.2,t.2.2.2];exact b.2
  · unfold s;rw [a.2];exact t.2.2.1
  · unfold s;rw [a.2];exact b.1
