import Cost
/-! Six fixed activity probes. The pointer can serve as an ordinary
right source while the retained participant is never a destination.
All probes start from the same restored state. -/
namespace Retained
open Shared Spare Joint Participation ObeliskV6.Bridges.ReturnRecovery
open Obelisk.Readings.PortRecovery (F)
variable {X : Type}

def prog0 : Word := [⟨some 3,none,some 1,by decide,by decide⟩,
  ⟨some 0,none,some 1,by decide,by decide⟩,
  ⟨some 0,some 1,some 3,by decide,by decide⟩,
  ⟨some 2,some 1,some 0,by decide,by decide⟩,
  ⟨some 0,none,some 2,by decide,by decide⟩,
  ⟨some 2,some 1,some 3,by decide,by decide⟩,
  ⟨some 3,some 1,some 2,by decide,by decide⟩,
  ⟨some 2,none,some 1,by decide,by decide⟩,
  ⟨some 2,some 1,some 3,by decide,by decide⟩,
  ⟨some 2,none,some 3,by decide,by decide⟩,
  ⟨some 3,none,some 1,by decide,by decide⟩,
  ⟨some 0,none,some 1,by decide,by decide⟩]
def value0 (a x y z : V) : Bool :=
  let r0 := (0 : V) ^^^ F z a
  let r1 := (r0 : V) ^^^ F x a
  let r2 := (z : V) ^^^ F x r1
  let r3 := (x : V) ^^^ F y r1
  let r4 := (y : V) ^^^ F r3 a
  let r5 := (r2 : V) ^^^ F r4 r1
  let r6 := (r4 : V) ^^^ F r5 r1
  let r7 := (r1 : V) ^^^ F r6 a
  let r8 := (r5 : V) ^^^ F r6 r7
  let r9 := (r8 : V) ^^^ F r6 a
  let r10 := (r7 : V) ^^^ F r9 a
  let r11 := (r10 : V) ^^^ F r3 a
  flag r11
theorem eval0 (m : Device X) (b : Board X) (e : ready m b) :
    blink m b prog0 =
      value0 (view m b none) (view m b (some 0)) (view m b (some 2)) (view m b (some 3)) := by
  have q : m.showV (b (some 1)) = 0 := e.2
  simp [blink,view,prog0,execute,gate,sent,q,value0]

def prog1 : Word := [⟨some 0,none,some 1,by decide,by decide⟩,
  ⟨some 3,some 1,some 0,by decide,by decide⟩,
  ⟨some 3,none,some 1,by decide,by decide⟩,
  ⟨some 2,some 1,some 3,by decide,by decide⟩,
  ⟨some 2,some 1,some 0,by decide,by decide⟩,
  ⟨some 0,some 1,some 3,by decide,by decide⟩,
  ⟨some 2,some 1,some 0,by decide,by decide⟩,
  ⟨some 0,none,some 3,by decide,by decide⟩,
  ⟨some 3,none,some 1,by decide,by decide⟩]
def value1 (a x y z : V) : Bool :=
  let r0 := (0 : V) ^^^ F x a
  let r1 := (x : V) ^^^ F z r0
  let r2 := (r0 : V) ^^^ F z a
  let r3 := (z : V) ^^^ F y r2
  let r4 := (r1 : V) ^^^ F y r2
  let r5 := (r3 : V) ^^^ F r4 r2
  let r6 := (r4 : V) ^^^ F y r2
  let r7 := (r5 : V) ^^^ F r6 a
  let r8 := (r2 : V) ^^^ F r7 a
  flag r8
theorem eval1 (m : Device X) (b : Board X) (e : ready m b) :
    blink m b prog1 =
      value1 (view m b none) (view m b (some 0)) (view m b (some 2)) (view m b (some 3)) := by
  have q : m.showV (b (some 1)) = 0 := e.2
  simp [blink,view,prog1,execute,gate,sent,q,value1]

def prog2 : Word := [⟨some 3,none,some 1,by decide,by decide⟩,
  ⟨some 3,some 1,some 2,by decide,by decide⟩,
  ⟨some 2,none,some 1,by decide,by decide⟩,
  ⟨some 2,none,some 3,by decide,by decide⟩,
  ⟨some 2,none,some 0,by decide,by decide⟩,
  ⟨some 3,some 1,some 2,by decide,by decide⟩,
  ⟨some 2,none,some 1,by decide,by decide⟩,
  ⟨some 0,some 1,some 2,by decide,by decide⟩,
  ⟨some 2,none,some 1,by decide,by decide⟩]
def value2 (a x y z : V) : Bool :=
  let r0 := (0 : V) ^^^ F z a
  let r1 := (y : V) ^^^ F z r0
  let r2 := (r0 : V) ^^^ F r1 a
  let r3 := (z : V) ^^^ F r1 a
  let r4 := (x : V) ^^^ F r1 a
  let r5 := (r1 : V) ^^^ F r3 r2
  let r6 := (r2 : V) ^^^ F r5 a
  let r7 := (r5 : V) ^^^ F r4 r6
  let r8 := (r6 : V) ^^^ F r7 a
  flag r8
theorem eval2 (m : Device X) (b : Board X) (e : ready m b) :
    blink m b prog2 =
      value2 (view m b none) (view m b (some 0)) (view m b (some 2)) (view m b (some 3)) := by
  have q : m.showV (b (some 1)) = 0 := e.2
  simp [blink,view,prog2,execute,gate,sent,q,value2]

def decode6 : B3 × B3 → Nine
  | ((false,false,false),(false,false,false)) => ((false,false,false),(false,false,false),(false,false,false))
  | ((false,false,false),(false,false,true)) => ((false,false,false),(false,false,true),(false,true,true))
  | ((false,false,false),(false,true,false)) => ((false,false,false),(true,false,false),(true,true,false))
  | ((false,false,false),(false,true,true)) => ((false,false,false),(true,true,true),(false,false,false))
  | ((false,false,false),(true,false,false)) => ((false,false,false),(false,true,false),(true,false,true))
  | ((false,false,false),(true,false,true)) => ((false,false,false),(false,true,true),(true,true,false))
  | ((false,false,false),(true,true,false)) => ((false,false,false),(true,false,true),(true,false,true))
  | ((false,false,false),(true,true,true)) => ((false,false,false),(true,true,false),(false,true,true))
  | ((false,false,true),(false,true,true)) => ((false,false,true),(false,true,true),(true,true,true))
  | ((false,false,true),(true,false,false)) => ((false,false,true),(false,false,true),(false,true,true))
  | ((false,false,true),(true,false,true)) => ((false,false,true),(true,false,true),(true,true,true))
  | ((false,false,true),(true,true,true)) => ((false,false,true),(true,true,true),(false,true,true))
  | ((false,true,false),(false,false,true)) => ((false,true,false),(false,true,false),(true,false,true))
  | ((false,true,false),(false,true,true)) => ((false,true,false),(true,true,true),(true,false,true))
  | ((false,true,false),(true,false,false)) => ((false,true,false),(true,true,false),(true,true,true))
  | ((false,true,false),(true,true,true)) => ((false,true,false),(false,true,true),(true,true,true))
  | ((false,true,true),(false,false,true)) => ((false,true,true),(true,true,true),(true,true,false))
  | ((false,true,true),(true,false,true)) => ((false,true,true),(false,true,true),(true,true,true))
  | ((false,true,true),(true,true,false)) => ((false,true,true),(false,true,true),(true,true,false))
  | ((false,true,true),(true,true,true)) => ((false,true,true),(true,true,true),(true,true,true))
  | ((true,false,false),(false,true,true)) => ((true,false,false),(true,true,false),(true,true,true))
  | ((true,false,false),(true,false,false)) => ((true,false,false),(true,false,false),(true,true,false))
  | ((true,false,false),(true,false,true)) => ((true,false,false),(true,true,true),(true,true,false))
  | ((true,false,false),(true,true,true)) => ((true,false,false),(true,false,true),(true,true,true))
  | ((true,false,true),(false,false,false)) => ((true,false,true),(true,true,true),(true,false,true))
  | ((true,false,true),(false,false,true)) => ((true,false,true),(true,false,true),(true,false,true))
  | ((true,false,true),(false,true,true)) => ((true,false,true),(true,true,true),(true,true,true))
  | ((true,false,true),(true,true,true)) => ((true,false,true),(true,false,true),(true,true,true))
  | ((true,true,false),(false,true,true)) => ((true,true,false),(true,true,true),(false,true,true))
  | ((true,true,false),(true,false,false)) => ((true,true,false),(true,true,true),(true,true,true))
  | ((true,true,false),(true,false,true)) => ((true,true,false),(true,true,false),(true,true,true))
  | ((true,true,false),(true,true,true)) => ((true,true,false),(true,true,false),(false,true,true))
  | ((true,true,true),(false,false,true)) => ((true,true,true),(true,true,true),(true,false,true))
  | ((true,true,true),(true,false,true)) => ((true,true,true),(true,true,true),(false,false,false))
  | ((true,true,true),(true,true,false)) => ((true,true,true),(true,true,true),(false,true,true))
  | ((true,true,true),(true,true,true)) => ((true,true,true),(true,true,true),(true,true,false))
  | _ => ((false,false,false),(false,false,false),(false,false,false))

def closedForm (a x y z : V) : B3 × B3 :=
  ((outside a x,outside a y,outside a z),(value0 a x y z,value1 a x y z,value2 a x y z))
theorem sixTruth : ∀ a x y z : V, a ≠ 0 →
    decode6 (closedForm a x y z) = relations a x y z := by
  set_option maxHeartbeats 16000000 in decide +kernel

def fixedSix (m : Device X) (b : Board X) : B3 × B3 :=
  ((table m b).1,blink m b prog0,blink m b prog1,blink m b prog2)
theorem feedbackReads (m : Device X) (b : Board X) (e : ready m b) :
    decode6 (fixedSix m b) = aim m b := by
  unfold fixedSix
  rw [measure m b e,eval0 m b e,eval1 m b e,eval2 m b e]
  exact sixTruth _ _ _ _ e.1
theorem feedbackCost (m : Device X) :
    Decode (fun b : {z // ready m z} => fixedSix m b.val)
           (fun b => aim m b.val) := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro i j e
  exact (feedbackReads m _ i.property).symm.trans
    ((congrArg decode6 e).trans (feedbackReads m _ j.property))
def plans := menu.take 3 ++ [prog0,prog1,prog2]
def safe (w : Wire I) := mixed w && w.d != none
theorem fixedSafe : plans.length = 6 ∧
    plans.all (fun p => (p ++ Participation.reverse p).all safe) = true :=
  ⟨rfl,rfl⟩
end Retained
