import Obelisk

open Obelisk.BinarySign Obelisk.Readings.Dynamics.Interface
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.One.Axiom.fourth
#print axioms crossing_eq_and
#print axioms compiled_action
#print axioms Component.equiv_coarsest
namespace NativeBoundary
set_option maxRecDepth 4096
set_option maxHeartbeats 4000000
variable {n : Nat} {A : Type}
abbrev Context (n : Nat) := Word n × Word n
def hi (p : Fin 4) : Bool := decide (2 ≤ p.val)
def lo (p : Fin 4) : Bool := decide (p.val % 2 = 1)
def act (c : Context n) (w : Word n) := (c.1.mul w).mul c.2
def delta (c : Context n) (w : Word n) :=
  (dot c.1.z w.x ^^ dot w.z c.2.x) ^^ ((lo c.1.p ^^ lo c.2.p) && lo w.p)

theorem high_rule : ∀ (p q r : Fin 4) (a b d : Bool),
    hi (p + q + phase a + r + phase (d ^^ b)) =
      (hi q ^^ hi (p + r + phase d) ^^ ((a ^^ b) ^^ ((lo p ^^ lo r) && lo q))) := by
  decide +kernel

theorem low_rule : ∀ (p q r : Fin 4) (a b : Bool),
    lo (p + q + phase a + r + phase b) = (lo p ^^ lo q ^^ lo r) := by
  decide +kernel

theorem read_after (c : Context n) (w : Word n) :
    hi (act c w).p = (hi w.p ^^ hi (c.1.mul c.2).p ^^ delta c w) := by
  simp only [act, Word.mul, delta, dot_left]
  exact high_rule _ _ _ _ _ _

theorem bits : ∀ a b c d e f g h i j : Bool,
    ((((a ^^ b) ^^ c) ^^ ((d ^^ e) ^^ f)) ^^ (g && ((h ^^ i) ^^ j))) =
    (((b ^^ e) ^^ (g && i)) ^^ (((a ^^ c) ^^ (d ^^ f)) ^^ (g && (h ^^ j)))) := by
  decide +kernel

theorem translate (c d : Context n) (w : Word n) :
    delta c (act d w) = (delta c w ^^
      (((dot c.1.z d.1.x ^^ dot c.1.z d.2.x) ^^ (dot d.1.z c.2.x ^^ dot d.2.z c.2.x)) ^^
      ((lo c.1.p ^^ lo c.2.p) && (lo d.1.p ^^ lo d.2.p)))) := by
  simp only [delta,act,Word.mul,dot_left,dot_right,low_rule]
  exact bits _ _ _ _ _ _ _ _ _ _

def machine (m : A → Context n) : Component (Word n) A Bool :=
  ⟨fun _ _ => true, fun w a => act (m a) w, fun w => hi w.p⟩
def key (m : A → Context n) (w : Word n) := (hi w.p, fun a => delta (m a) w)

theorem full_future (m : A → Context n) (u v : Word n) :
    (machine m).Equiv u v ↔ key m u = key m v := by
  constructor
  · intro h
    have now : hi u.p = hi v.p := Component.out_eq h
    refine Prod.ext now (funext fun a => ?_)
    have e : hi (act (m a) u).p = hi (act (m a) v).p := Component.out_eq (Component.equiv_next h a)
    rw [read_after, read_after, now] at e
    change delta (m a) u = delta (m a) v
    exact Bool.xor_right_inj.mp e
  · intro h
    refine Component.equiv_coarsest (machine m) (fun x y => key m x = key m y) ?_ ?_ u v h
    · intro x y e
      have z : hi x.p = hi y.p := congrArg Prod.fst e
      exact Prod.ext z rfl
    · intro x y a e
      have z : hi x.p = hi y.p := congrArg Prod.fst e
      have q (b : A) : delta (m b) x = delta (m b) y := congrFun (congrArg Prod.snd e) b
      change key m (act (m a) x) = key m (act (m a) y)
      apply Prod.ext
      · simp only [key,read_after,z,q]
      · funext b
        simp only [key,translate,q]
#print axioms high_rule
#print axioms low_rule
#print axioms read_after
#print axioms bits
#print axioms translate
#print axioms full_future
end NativeBoundary

namespace NativeBoundary
def X1 : Word 1 := ⟨fun _ => true, fun _ => false, 0⟩
def Z1 : Word 1 := ⟨fun _ => false, fun _ => true, 0⟩
def I1 : Word 1 := ⟨fun _ => false, fun _ => false, 0⟩
def tied (_ : Unit) : Context 1 := (Z1,X1)
def split (left : Bool) : Context 1 := (Z1,if left then I1 else X1)
theorem same_tied : (machine tied).Equiv X1 Z1 := by
  apply (full_future _ _ _).mpr
  exact Prod.ext rfl (funext fun _ => rfl)
theorem separated : ¬ (machine split).Equiv X1 Z1 := by
  intro e
  have bad : hi (act (split true) X1).p = hi (act (split true) Z1).p :=
    Component.out_eq (Component.equiv_next e true)
  exact Bool.noConfusion (show true = false from bad)
#print axioms same_tied
#print axioms separated
end NativeBoundary
