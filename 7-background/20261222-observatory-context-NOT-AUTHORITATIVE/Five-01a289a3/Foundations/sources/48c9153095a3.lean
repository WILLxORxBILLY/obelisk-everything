import Loops
import Obelisk.Recovery
namespace Otherness.Access
open Otherness.Loops
set_option autoImplicit false
set_option maxRecDepth 32000
set_option synthInstance.maxSize 1024
set_option maxHeartbeats 12000000

def word (b : Bool) : List X := if b then seven else []
def visible (b : Bool) : X × (X → X) := ((record (word b)).1, run (word b))
theorem identical : visible false = visible true := by
  change ((record []).1,run []) = ((record seven).1,run seven)
  have h : run seven = run [] := funext sevenId
  rw [scores.1,scores.2.1,h]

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

theorem oneFails (f : Bool → Bool) : ¬ Exact (fun b => (visible b,one f b)) := by
  rw [Exact,Obelisk.recovery_iff_constant_on_fibres]
  intro h
  apply Bool.false_ne_true
  apply h false true
  apply Prod.ext identical
  change one f false = one f true
  have e : f = (fun v => if v then f true else f false) := by funext v; cases v <;> rfl
  exact funext fun p => (congrArg (fun g => one g true p) e |>.trans (allOne _ _ p)).symm

def joint (f : Bool → Bool → Bool) (q : X) (p : X × X) : X × X :=
  if f (B p.1 q) (B p.2 q) then (add p.1 q,add p.2 q) else p
def probe (f : Bool → Bool → Bool) (b : Bool) :=
  (word b).foldl (fun p q => joint f q p) (D,F)
def odd (f : Bool → Bool → Bool) :=
  f false false ^^ f false true ^^ f true false ^^ f true true

theorem response (f : Bool → Bool → Bool) :
    probe f true = if odd f then (add D G,add F G) else (D,F) := by
  have h : ∀ a b c d : Bool,
      let g := fun u v : Bool => if u then (if v then d else c) else (if v then b else a)
      probe g true = if odd g then (add D G,add F G) else (D,F) := by decide +kernel
  have e : f = (fun u v => if u then (if v then f true true else f true false)
                          else (if v then f false true else f false false)) := by
    funext u v; cases u <;> cases v <;> rfl
  rw [e]
  exact h _ _ _ _

theorem twoTest (f : Bool → Bool → Bool) :
    Exact (fun b => (visible b,probe f b)) ↔ odd f = true := by
  rw [Exact,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h
    cases e : odd f with
    | true => rfl
    | false =>
      have k : probe f false = probe f true := by rw [response,e]; rfl
      exact (Bool.false_ne_true (h false true (Prod.ext identical k))).elim
  · intro e x y eq
    have t := congrArg Prod.snd eq
    change probe f x = probe f y at t
    have ne : probe f false ≠ probe f true := by
      rw [response,e]
      exact (by decide : (D,F) ≠ (add D G,add F G))
    cases x <;> cases y <;> first | rfl | exact (ne t).elim | exact (ne t.symm).elim

theorem oneBit : Exact (fun b => (visible b,B (probe and b).1 (false,false,false,false,false,true))) := by
  rw [Exact,Obelisk.recovery_iff_constant_on_fibres]
  intro x y e
  have t := congrArg Prod.snd e
  change B (probe and x).1 (false,false,false,false,false,true) =
    B (probe and y).1 (false,false,false,false,false,true) at t
  have k : ∀ b, B (probe and b).1 (false,false,false,false,false,true) = b := by decide +kernel
  rwa [k,k] at t
end Otherness.Access
