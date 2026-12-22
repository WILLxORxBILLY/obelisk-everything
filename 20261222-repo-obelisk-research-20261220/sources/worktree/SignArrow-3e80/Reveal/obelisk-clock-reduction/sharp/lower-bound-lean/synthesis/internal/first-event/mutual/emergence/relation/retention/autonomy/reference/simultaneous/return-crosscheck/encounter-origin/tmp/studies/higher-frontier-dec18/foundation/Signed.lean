import Obelisk

namespace Signs
open Obelisk.BinarySign

def overlap {n : Nat} (a b : Word n) := dot a.z b.x ^^ dot b.z a.x
def shift {n : Nat} (s : Bool) (a : Word n) : Word n := ⟨a.x,a.z,a.p + phase s⟩

theorem shuffle : ∀ p q : Fin 4, ∀ t u : Bool,
    p + q + phase t = q + p + phase u + phase (t ^^ u) := by decide +kernel

theorem signedLaw {n : Nat} (a b : Word n) :
    a.mul b = shift (overlap a b) (b.mul a) := by
  have e (u v : Mask n) : xor u v = xor v u := by
    funext i
    exact Bool.xor_comm _ _
  unfold Word.mul shift overlap
  simp only [e a.x b.x,e a.z b.z,shuffle a.p b.p (dot a.z b.x) (dot b.z a.x)]

theorem scalarTest : ∀ p : Fin 4, ∀ t : Bool, p + phase t = p ↔ t = false := by
  decide +kernel

theorem commute_iff {n : Nat} (a b : Word n) :
    a.mul b = b.mul a ↔ overlap a b = false := by
  rw [signedLaw a b]
  constructor
  · intro e
    exact (scalarTest (b.mul a).p (overlap a b)).mp (congrArg SignedWord.p e)
  · intro e
    simp [e,shift,phase]

theorem faithfulAction {n : Nat} (a : Word n) (x y : Mask n) (p q : Fin 4)
    (h : a.act x p = a.act y q) : x = y ∧ p = q := by
  have eq : x = y := by
    funext i
    have t := congrFun (congrArg Prod.fst h) i
    change (a.x i ^^ x i) = (a.x i ^^ y i) at t
    cases e : a.x i <;> simp [e] at t <;> exact t
  subst y
  have u := congrArg Prod.snd h
  change a.p + phase (dot a.z x) + p = a.p + phase (dot a.z x) + q at u
  exact ⟨rfl, (by have cancel : ∀ a b c : Fin 4, a + b = a + c → b = c := by decide
                  exact cancel _ _ _ u)⟩

end Signs
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.BinarySign.compiled_action
#print axioms Obelisk.BinarySign.grouping
#print axioms Signs.shuffle
#print axioms Signs.signedLaw
#print axioms Signs.scalarTest
#print axioms Signs.commute_iff
#print axioms Signs.faithfulAction
