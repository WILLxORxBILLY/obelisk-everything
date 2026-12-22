import Obelisk
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.Pi
set_option exponentiation.threshold 1024
open Obelisk
#print axioms Obelisk.recovery_iff_constant_on_fibres
namespace Transport
def label (x : Fin 192 × Bool) := x.1
theorem loss : ¬ ∃ d : {r // ∃ x, label x = r} → Fin 192 × Bool,
    ∀ x, d ⟨label x,x,rfl⟩ = x := by
  intro hd
  have h := (recovery_iff_constant_on_fibres label id).mp hd
    (0,false) (0,true) rfl
  exact Bool.false_ne_true (congrArg Prod.snd h)
#print axioms loss
theorem repair (x : Fin 192 × Bool) : (label x, x.2) = x := rfl
#print axioms repair
theorem transport {X Y : Type} (mulX : X → X → X) (mulY : Y → Y → Y)
    (f g : X → Y)
    (hf : ∀ a b, f (mulX a b) = mulY (f a) (f b))
    (hg : ∀ a b, g (mulX a b) = mulY (g a) (g b))
    (a b : X) (ha : f a = g a) (hb : f b = g b) :
    f (mulX a b) = g (mulX a b) := by rw [hf,hg,ha,hb]
#print axioms transport
theorem twoLifts {X : Type} (act : X → X) (test : X → Bool) (x y : X)
    (either : y = x ∨ y = act x) (inv : ∀ z, test (act z) = test z) :
    test y = test x := by
  rcases either with h|h
  · rw [h]
  · rw [h,inv]
#print axioms twoLifts
end Transport
theorem Transport.minimumRepair (k : ℕ) (enc : (Fin 560 → Bool) → Fin k → Bool)
    (inj : Function.Injective enc) : 560 ≤ k := by
  have h := Fintype.card_le_of_injective enc inj
  rw [Fintype.card_fun, Fintype.card_fun, Fintype.card_bool, Fintype.card_fin, Fintype.card_fin] at h
  by_contra! hh
  have hi : (2:ℕ)^k ≤ 2^559 := Nat.pow_le_pow_right (by decide) (by omega)
  omega
#print axioms Transport.minimumRepair
