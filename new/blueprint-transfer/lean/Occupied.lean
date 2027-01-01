import Rollback
import Signs
namespace Transfer
open Eight

theorem polarLeft (x y z : G) : B (x ^^^ y) z = (B x z ^^ B y z) := by
  simp only [B, BitVec.getElem_xor, Bool.and_xor_distrib_right]
  have step (a b c d e : Bool) (h : a = (b ^^ c)) :
      (a ^^ (d ^^ e)) = (b ^^ d ^^ (c ^^ e)) := by rw [h, shuffle]
  repeat apply step
  rfl

theorem alternating : ∀ a : G, B a a = false := by decide +kernel

def act (x a : W) : W := if B x.1 a.1 then mul x a else x
def undo (y a : W) : W := if B y.1 a.1 then mul y (inv a) else y

theorem sameGuard (x a : W) : B (act x a).1 a.1 = B x.1 a.1 := by
  unfold act
  split
  · simp only [mul,polarLeft,alternating,Bool.xor_false]
  · rfl

theorem undoAct (x a : W) : undo (act x a) a = x := by
  rw [undo,sameGuard]
  by_cases h : B x.1 a.1
  · simp [act,h,inverseRight]
  · simp [act,h]

-- The dictionary at the returned quotient node maps incoming-edge slots
-- to predecessor, label and occupied actor. Neither input appears in back.
structure Edge where
  parent : Nat
  symbol : Nat
  actor : W

structure Delivery where
  edge : Edge
  old : W
  current : W
  witness : W
  hit : Bool
  beforeIndex : Nat
  afterIndex : Nat

def step (dictionary : Nat → Edge) (xs : List Nat) (e i : Nat) (x ref : W) : Delivery :=
  let r := dictionary e
  ⟨r,x,act x r.actor,ref,B x.1 r.actor.1,i,off xs e + i⟩

def back (dictionary : Nat → Edge) (xs : List Nat) (j : Nat) (y ref : W) : Option Delivery :=
  (decode xs j).map fun v =>
    let r := dictionary v.1
    ⟨r,undo y r.actor,y,ref,B y.1 r.actor.1,v.2,j⟩

theorem exactBack (dictionary : Nat → Edge) (xs : List Nat) (e i : Nat) (x ref : W)
    (ok : valid xs e i) :
    let out := step dictionary xs e i x ref
    back dictionary xs out.afterIndex out.current out.witness = some out := by
  simp only [step,back,(encodeDecode ok).2,Option.map_some,undoAct,sameGuard]

theorem stationary (dictionary : Nat → Edge) (xs : List Nat) (e i : Nat) (x ref : W)
    (ok : valid xs e i) (miss : B x.1 (dictionary e).actor.1 = false) :
    let out := step dictionary xs e i x ref
    out.current = x ∧ out.hit = false ∧ back dictionary xs out.afterIndex x ref = some out := by
  have backNow := exactBack dictionary xs e i x ref ok
  simpa only [step,act,miss,Bool.false_eq_true,ite_false,true_and] using backNow

-- The trusted "footprint" is relational structure, not the delivered
-- value record. An adversary that can imitate every value can copy it.
inductive Source | intended | signedCopy deriving DecidableEq
structure Cut where
  demand : Nat
  actor : Nat
  target : Nat
  response : Nat
  source : Source
  eventCount : Nat

def Genuine (c : Cut) : Prop := c.demand = c.actor ∧ c.actor = c.target ∧
  c.target = c.response ∧ c.source = .intended ∧ c.eventCount = 1

def joint : Cut := ⟨0,0,0,0,.intended,1⟩
def splitCut : Cut := ⟨0,0,1,1,.intended,1⟩
def copied : Cut := ⟨0,0,0,0,.signedCopy,1⟩
def duplicate : Cut := ⟨0,0,0,0,.intended,2⟩
def skipped : Cut := ⟨0,0,0,0,.intended,0⟩

theorem jointOnly : Genuine joint ∧ ¬ Genuine splitCut ∧ ¬ Genuine copied ∧
    ¬ Genuine duplicate ∧ ¬ Genuine skipped := by
  simp [Genuine,joint,splitCut,copied,duplicate,skipped]

theorem provenance {V : Type} (payload : Cut → V) (bad : Cut)
    (wrong : ¬ Genuine bad) (same : payload joint = payload bad) :
    ¬ ∃ judge : V → Prop, ∀ c, judge (payload c) ↔ Genuine c := by
  rintro ⟨judge,h⟩
  have ok := (h joint).mpr jointOnly.1
  rw [same] at ok
  exact wrong ((h bad).mp ok)

-- A post-fork target fault and a reference fault give exactly the same
-- closed reading, but the target repairs demanded by the two cases differ.
theorem collision (x a : W) (p : Bool) :
    terminal (mul x a) (twist x (!p)) a =
    terminal (twist (mul x a) true) (twist x p) a := by
  rw [exactRead]
  simpa [twist] using (defect x a p false true).symm

theorem notRepairable (x a : W) (p : Bool) :
    ¬ ∃ repair : W → Bool, ∀ t r : Bool,
        repair (terminal (twist (mul x a) r) (twist x (p ^^ t)) a) = t := by
  rintro ⟨f,h⟩
  have t := h true false
  have r := h false true
  have val (s u : Bool) : terminal (twist (mul x a) u) (twist x s) a = (0,s ^^ u) := by
    simpa [twist] using defect x a s false u
  rw [val] at t r
  cases p <;> simp_all

-- A temporal anchor for the same target separates the independent faults.
def paired (x a : W) (p t r : Bool) : Bool × Bool :=
  let y := twist x (p ^^ t)
  let read := terminal (twist (mul x a) r) y a
  let delta := x.2 ^^ y.2
  (p ^^ delta,read.2 ^^ delta)

theorem twoReads (x a : W) (p t r : Bool) : paired x a p t r = (t,r) := by
  have h : terminal (twist (mul x a) r) (twist x (p ^^ t)) a = (0,p ^^ t ^^ r) := by
    simpa [twist] using defect x a (p ^^ t) false r
  simp only [paired,h]
  simp only [twist]
  cases x.2 <;> cases p <;> cases t <;> cases r <;> decide

theorem noBit (f : Bool × Bool → Bool) (recover : Bool → Bool × Bool)
    (ok : ∀ pair, recover (f pair) = pair) : False := by
  have h : ∀ a b, f a = f b → a = b := by
    intro a b same
    rw [← ok a, ← ok b, same]
  have ab := h (false,false) (false,true)
  have ac := h (false,false) (true,false)
  have bc := h (false,true) (true,false)
  generalize f (false,false) = u at *
  generalize f (false,true) = v at *
  generalize f (true,false) = w at *
  cases u <;> cases v <;> cases w <;> simp_all

end Transfer
#print axioms Transfer.polarLeft
#print axioms Transfer.alternating
#print axioms Transfer.sameGuard
#print axioms Transfer.undoAct
#print axioms Transfer.exactBack
#print axioms Transfer.stationary
#print axioms Transfer.jointOnly
#print axioms Transfer.provenance
#print axioms Transfer.collision
#print axioms Transfer.notRepairable
#print axioms Transfer.twoReads
#print axioms Transfer.noBit
