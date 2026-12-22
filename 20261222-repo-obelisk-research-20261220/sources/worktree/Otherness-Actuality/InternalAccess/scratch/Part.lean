import Loops
import Obelisk.Recovery
namespace Otherness.Access
open Otherness.Loops
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 12000000

def word (b : Bool) : List X := if b then seven else []
def visible (b : Bool) : X × (X → X) := ((record (word b)).1, run (word b))
theorem identical : visible false = visible true := by
  exact Prod.ext rfl (funext fun x => (sevenId x).symm)

abbrev Exact {Y : Type} (r : Bool → Y) :=
  ∃ d : {y // ∃ b, r b = y} → Bool, ∀ b, d ⟨r b,b,rfl⟩ = b

theorem noInternal {Y : Type} (context : X × (X → X) → Y) :
    ¬ Exact (fun b => context (visible b)) := by
  rw [Exact,Obelisk.recovery_iff_constant_on_fibres]
  intro h
  exact Bool.false_ne_true (h false true (congrArg context identical))

theorem repair {Y : Type} (extra : Bool → Y) :
    Exact (fun b => (visible b,extra b)) ↔ extra false ≠ extra true := by
  rw [Exact,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun h eq => Bool.false_ne_true (h false true (Prod.ext identical eq))
  · intro ne x y eq
    have e := congrArg Prod.snd eq
    change extra x = extra y at e
    cases x <;> cases y <;> first | rfl | exact (ne e).elim | exact (ne e.symm).elim

def unary (f : Bool → Bool) (q p : X) := if f (B p q) then add p q else p
def one (f : Bool → Bool) (b : Bool) (p : X) :=
  (word b).foldl (fun x q => unary f q x) p

theorem allOne (a b : Bool) : ∀ p, one (fun v => if v then a else b) true p = p := by
  cases a <;> cases b <;> decide +kernel

