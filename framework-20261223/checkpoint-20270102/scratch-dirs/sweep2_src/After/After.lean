import Reconstruction
import Return

/-! Stable prediction after the three distinct questions. No state count,
stationarity, recurrence or injectivity on the hidden machine is used. -/
namespace ChangeQuestion.After
open ChangeQuestion.Reconstruction ChangeQuestion.Return
open ObeliskV6.Cocycles.Z2xZ2 ObeliskV6.Bridges.RefinementTable
open Ask
set_option autoImplicit false

def core : Machine Ask G where
  answer q p := chiB (charge q) p
  step q p := add p (charge q)

def key : List Ask := [X,Z,Y]
def signal {H : Type} (M : Machine Ask H) (s : H) :=
  (diff M s X Z, diff M (M.step X s) Z Y)

/-- The two adjacent disagreements are (!p₂ XOR p₁, !p₁) in native
coordinates with p₁ the X answer and p₂ the Z answer. -/
theorem identify (p : G) : signal core p = (xor p.1 (!p.2), !p.1) ∧
    go core p key = p := by
  revert p
  decide +kernel

def recover (bits : Bool × Bool) : G := (!bits.2, xor bits.1 bits.2)

theorem left_inverse (p : G) : recover (signal core p) = p := by
  revert p
  decide +kernel

theorem right_inverse (bits : Bool × Bool) : signal core (recover bits) = bits := by
  revert bits
  decide +kernel

/-- A prefix with two questions has at most one difference. No such
fixed prefix distinguishes every pair in this model. -/
theorem short (q r : Ask) :
    ∃ p t : G, p ≠ t ∧ diff core p q r = diff core t q r := by
  cases q <;> cases r <;> decide +kernel

variable {H : Type} (M : Machine Ask H) (s : H)
theorem pin {p : G} (h : Agrees M core s p key) :
    recover (signal M s) = p := by
  have a := h [] X Z [Y] rfl
  have b := h [X] Z Y [] rfl
  have eq : signal M s = signal core p := Prod.ext a b
  rw [eq,left_inverse]

/-- For each continuation one may initially offer a different reference.
The observed prefix alone chooses exactly one for all continuations. -/
theorem stable (fits : ∀ w, ∃ p, Agrees M core s p (key ++ w)) :
    (∀ w, Agrees M core s (recover (signal M s)) (key ++ w)) ∧
    (∀ w, Agrees M core (go M s key) (recover (signal M s)) w) ∧
    (∀ p, Agrees M core s p key → p = recover (signal M s)) := by
  have whole (w) : Agrees M core s (recover (signal M s)) (key ++ w) := by
    obtain ⟨p,h⟩ := fits w
    rw [pin M s (cut key w h).1]
    exact h
  refine ⟨whole,?_,fun _ h => (pin M s h).symm⟩
  intro w
  have tail := (cut key w (whole w)).2
  rw [(identify _).2] at tail
  exact tail

/-- Even with extra hidden memory, the predicted representative follows
the native motion after every history extending the key. -/
theorem transport (fits : ∀ w, ∃ p, Agrees M core s p (key ++ w))
    (u : List Ask) : recover (signal M (go M (go M s key) u)) =
      go core (recover (signal M s)) u := by
  exact pin _ _ (cut u key ((stable M s fits).2.1 (u ++ key))).2

theorem loop (fits : ∀ w, ∃ p, Agrees M core s p (key ++ w))
    (u : List Ask) (q : Ask) :
    let t := go M (go M s key) u
    signal M (M.step q (M.step q t)) = signal M t := by
  have h := transport M s fits (u ++ [q,q])
  rw [append,append] at h
  simp only [go,core,(Motion.reversible _ _).2] at h
  have eq := h.trans (transport M s fits u).symm
  exact (right_inverse _).symm.trans ((congrArg (signal core) eq).trans (right_inverse _))

end ChangeQuestion.After
#print axioms ChangeQuestion.After.identify
#print axioms ChangeQuestion.After.left_inverse
#print axioms ChangeQuestion.After.right_inverse
#print axioms ChangeQuestion.After.short
#print axioms ChangeQuestion.After.pin
#print axioms ChangeQuestion.After.stable
#print axioms ChangeQuestion.After.transport
#print axioms ChangeQuestion.After.loop
