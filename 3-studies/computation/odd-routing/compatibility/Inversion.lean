import Residue
import Physical
namespace Compatibility
open Succession
open ObeliskV6.Bridges.ExchangeSelectors (a b c)
open ObeliskV6.Bridges.QuaternionFourClass (G gmul gmul_assoc aa)
open ObeliskV6.Bridges.ExchangeSelectors.Return (Reads)
set_option maxHeartbeats 5000000

-- Invert each generating letter, keeping the word in the same order.
-- This is distinct from inverting a whole word.
def reverseLetters (g : G) := if aa g = 1 then minus g else g
def rev (s : T) : T := ⟨reverseLetters s.x,reverseLetters s.y,reverseLetters s.z⟩
def abc : T := ⟨a,b,c⟩

theorem automorphism :
    (∀ g, reverseLetters (reverseLetters g) = g ∧
      (reverseLetters g).val % 4 = g.val % 4) ∧
    (∀ g h, reverseLetters (gmul g h) = gmul (reverseLetters g) (reverseLetters h)) ∧
    (∀ g, g = a ∨ g = b ∨ g = c → gmul (reverseLetters g) g = 0 ∧
      gmul g (reverseLetters g) = 0) ∧
    (∀ u g, compatible u (reverseLetters g) = compatible (!u) g) := by decide +kernel

theorem exchanges (u : Bool) (s : T) : permits u (rev s) = permits (!u) s := by
  have h := automorphism.2.1
  have v : reverseLetters (residue s) = residue (rev s) := by
    unfold residue total rev
    rw [h,h,h]
    rfl
  unfold permits
  rw [← v,automorphism.2.2.2]

theorem generated :
    ok abc ∧ residue abc = 8 ∧ residue (swap abc) = 12 ∧
    gmul (gmul a b) c = 12 ∧ gmul (gmul b a) c = 8 ∧
    (∀ u, permits u abc = !u ∧ permits u (swap abc) = u) := by decide

theorem cycles (u : Bool) {s : Meet} (a' : Triangle s) :
    let d := fun t => permits u (pack t)
    next d (two regular d s) = !(next d s) ∧ eight regular d s = s :=
  eightWrites (candidates u).2.2 a'

-- A single physical ordering at the three chosen lifts calibrates
-- everything once exact matches, exchange and cut invariance hold.
theorem forceOrder {p : T → Bool} (h : Slides p) (e : Anonymous p)
    (unit : p (base false) = true) :
    (∀ s, ok s → p s = hand (unpack s)) ↔ p abc = true := by
  constructor
  · intro v;exact v abc generated.1
  · intro v
    obtain ⟨u,w⟩ := identityEnough h e unit
    have d := w abc generated.1
    rw [v,(generated.2.2.2.2.2 u).1] at d
    have f : u = false := by cases u <;> first | rfl | contradiction
    intro s t
    rw [w s t,f,(residual s t).2]
    have a' : yes s = hand (unpack s) := (valid s.x s.y s.z t).2.1
    rw [← a']
    unfold rule
    cases yes s <;> rfl

theorem orderProbe :
    let response := fun u => fun s : {s : T // ok s} => permits u s.val
    let read := fun u => permits u (base false)
    ¬ Reads read response ∧ Reads (fun u => (read u,permits u abc)) response ∧
    ∀ (Z : Type) (tag : Bool → Z), Reads (fun u => (read u,tag u)) response →
      tag true ≠ tag false := by
  intro response read
  refine ⟨remaining.1,?_,remaining.2.2⟩
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro i j h
  have a' : permits i abc = permits j abc := congrArg Prod.snd h
  apply congrArg response
  exact (by decide : ∀ i j, permits i abc = permits j abc → i = j) i j a'
