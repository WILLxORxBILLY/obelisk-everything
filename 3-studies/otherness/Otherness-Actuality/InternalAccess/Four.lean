import Loops
import Obelisk.Recovery
set_option autoImplicit false
namespace Otherness.Four
open Otherness.Loops

def step (q x : X) := if B x q then add x q else x
def mask (q x : X) := add (step q x) x
def gate (q x y z : X) := mask (mask (mask q x) y) z

theorem clear : ∀ x : X, add x x = Z := by decide +kernel
theorem undo (x q : X) : add (add x q) x = q := by
  rcases x with ⟨a,b,c,d,e,f⟩
  rcases q with ⟨g,h,i,j,k,l⟩
  have t : ∀ a b : Bool, ((a ^^ b) ^^ a) = b := by decide
  simp only [add,t]
theorem masked (q x : X) : mask q x = if B x q then q else Z := by
  unfold mask step
  split
  · exact undo x q
  · exact clear x
theorem allOther (q x y z : X) :
    gate q x y z = if B x q && B y q && B z q then q else Z := by
  unfold gate
  rw [masked q x]
  cases hx : B x q <;> cases hy : B y q <;> cases hz : B z q <;>
    simp [masked,hy,hz]

abbrev FourX := X × X × X × X
def joint (q : X) : FourX → FourX
  | (a,b,c,d) => (add a (gate q b c d),add b (gate q a c d),
      add c (gate q a b d),add d (gate q a b c))
def initial : FourX := (D,F,(false,false,false,false,false,true),A)
def outcome (b : Bool) := (if b then seven else []).foldl (fun s q => joint q s) initial
def two (u v w : Bool) := (u && v) || (v && w) || (w && u)
def fork : FourX → Bool
  | (a,b,c,d) => two (B a b) (B a c) (B a d) || two (B b a) (B b c) (B b d) ||
    two (B c a) (B c b) (B c d) || two (B d a) (B d b) (B d c)
def readout (b : Bool) := fork (outcome b)
set_option maxRecDepth 32000
set_option maxHeartbeats 4000000
theorem values : readout false = false ∧ readout true = true := by decide +kernel
theorem recover :
    ∃ d : {y // ∃ b, readout b = y} → Bool, ∀ b, d ⟨readout b,b,rfl⟩ = b := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro b c h
  cases b <;> cases c <;> simp [values.1,values.2] at *
end Otherness.Four
