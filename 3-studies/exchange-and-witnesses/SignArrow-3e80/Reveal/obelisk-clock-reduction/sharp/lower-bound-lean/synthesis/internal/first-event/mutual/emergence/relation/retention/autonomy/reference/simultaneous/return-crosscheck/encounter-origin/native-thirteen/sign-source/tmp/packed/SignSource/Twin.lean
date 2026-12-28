import Probe
namespace Twin
open Obelisk.Readings.MixedWrites.Persistent
open Encounter Encounter.OrderSensor Pulse SelfRoute Receiver BoundaryFoundation FirstVisit
open Native (Seed packAt embed picture tracePoint)
open Charge (rule allowed raised choose chooseLaw traceMark matching valid)
open ObeliskV6.Bridges.QuaternionClass (Q)
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 18000

-- The two circuits differ only at the first source port (and its inverse).
-- Neither circuit passes the identity of the contact to the write guard.
def compare (d x y v f l r a : H) (s : Space) : H × H × Space × Bool :=
  let l₁ := put l d y
  let l₂ := put l₁ f y
  let r₁ := put r v y
  let r₂ := put r₁ l₂ y
  let l₃ := put l₂ v r₂
  let l₄ := put l₃ f y
  let r₃ := put r₂ x y
  let r₄ := put r₃ l₄ y
  let t := checkL a r₄ s
  let rb := undo (undo r₄ l₄ y) x y
  let lb := undo (undo l₄ f y) v rb
  (undo (undo lb f y) d y,undo (undo rb lb y) v y,t)
def ref (d x y v f : V) :=
  let l := xor (F d y) (F f y)
  let r := xor (F v y) (F l y)
  xor (xor r (F x y)) (F (xor (xor l (F v r)) (F f y)) y)
theorem clean (d x y v f l r a : H) (s : Space) (hl : l.1=0) (hr : r.1=0) (hs : Free s) :
    compare d x y v f l r a s=(l,r,s,mask a.1 (ref d.1 x.1 y.1 v.1 f.1) != 0) := by
  simp only [compare,leftOK _ _ _ hs,revoke]
  simp only [put,push,hl,hr,Pulse.zero,ref]

def test (s : Seed) (alt : Bool) (z : Box) (b : Bool) : Kit × Bool :=
  let g := drive s.x s.y z.2.1 (Native.gate b)
  let k := g.2
  let d := if alt then s.x else z.1.v
  let t := compare d s.x s.y z.1.v z.2.2 k.c k.ar g.1.1 k.work
  ({k with c:=t.1,ar:=t.2.1,work:=t.2.2.1},t.2.2.2)
def target (x y : V) (q : Q) (m alt : Bool) :=
  let p := picture x y (q,m)
  ref (if alt then x else p.v.1) x y p.v.1 (color x (sense x y p.v.2))
def readout (x y : V) (q : Q) (m alt b : Bool) :=
  mask (SelfRoute.pair x y (Native.gate b)).1 (target x y q m alt) != 0
theorem testLaw (s : Seed) (alt : Bool) (z : Point) (b : Bool) :
    test s alt (embed s z) b=(s.k,readout s.x.1 s.y.1 z.1 z.2 alt b) := by
  have d := driveOK s.x s.y s.k s.lit s.free (Native.gate b)
  have a := (Prod.mk.inj d.2).1
  cases alt <;>
    simp only [test,embed,packAt,pack,d.1,
      clean _ _ _ _ _ _ _ _ _ s.free.1 s.free.2.1 s.free.2.2.2.2.2.2,a] <;> rfl

theorem truth : ∀ x y : V, x≠0 → y≠0 → x≠y → ∀ q : Q, ∀ m : Bool,
    readout x y q m false true=readout x y q m true true ∧
    (∀ alt : Bool, ∀ b : Bool, allowed (q,m) →
      (m || readout x y q m alt b)=response (rule alt) (q,m) b) := by
  unfold allowed
  decide +kernel
theorem ports : ∀ x y : V, x≠0 → y≠0 → x≠y → ∀ alt : Bool,
    target x y 0 false alt=F x y ∧ target x y 4 false alt=y ∧
    target x y 2 false alt=(if alt then y else x) ∧
    target x y 7 false alt=F x y ∧ target x y 1 false alt=(if alt then y else x) := by
  decide +kernel
def load (s : Seed) (alt b : Bool) (z : Box) : Box :=
  let r := test s alt z b
  (Native.stamp s.x s.y (z.1.e.1==0 && r.2) z.1,r.1,z.2.2)
theorem sameB (s : Seed) (z : Point) :
    test s false (embed s z) true=test s true (embed s z) true := by
  rw [testLaw,testLaw,(truth _ _ s.lit.1 s.lit.2.1 s.lit.2.2 z.1 z.2).1]
theorem equalLoad (s : Seed) (alt b : Bool) (z : Point) (h : allowed z) :
    load s alt b (embed s z)=Charge.load s alt b (embed s z) := by
  have k : ∀ x y : V, x≠0 → y≠0 → x≠y → ∀ q : Q, ∀ m t c : Bool, allowed (q,m) →
      ((picture x y (q,m)).e.1==0 && readout x y q m t c)=Charge.hit x y q m t c := by
    unfold allowed
    decide +kernel
  rw [load,Charge.load,testLaw,Charge.compareLaw]
  have e : (embed s z).1.e.1=(picture s.x.1 s.y.1 (z.1,z.2)).e.1 := rfl
  rw [e]
  dsimp only
  rw [k _ _ s.lit.1 s.lit.2.1 s.lit.2.2 z.1 z.2 alt b h]
  rfl

def pulse (s : Seed) (alt : Bool) (req : Option Bool) (z : Box) :=
  if Native.pause z.1 then
    let g := choose s z
    let c := req.getD g.2
    Native.contact s.x s.y (load s alt c (z.1,g.1,z.2.2)) c
  else Native.muted s none z
def hold (s : Seed) (alt : Bool) := pulse s alt none
def sendOne (s : Seed) (alt : Bool) (z : Box) (b : Bool) :=
  run (hold s alt) 7 (pulse s alt (some b) z)
def walk (s : Seed) (alt : Bool) (w : W) :=
  w.foldl (sendOne s alt) (Native.startBox s)

theorem launch (s : Seed) (alt b : Bool) (z : Point) (h : allowed z) :
    pulse s alt (some b) (embed s z)=
      Native.tick s.x s.y (some b) (embed s (raised alt z b)) := by
  rw [← Charge.launch s alt b z h]
  simp only [pulse,Charge.pulse,chooseLaw,Option.getD_some]
  rw [show ((embed s z).1,s.k,(embed s z).2.2)=embed s z from rfl,equalLoad _ _ _ _ h]
theorem inside (s : Seed) (alt : Bool) (p : Ports) (h : Native.pause p=false) :
    hold s alt (packAt s p)=Native.tick s.x s.y none (packAt s p) := by
  rw [← Charge.inside _ alt _ h]
  have a : Native.pause (packAt s p).1=false := h
  simp only [hold,pulse,Charge.hold,Charge.pulse,a,Bool.false_eq_true,ite_false]
theorem routing (s : Seed) (alt : Bool) (z : Point) (h : allowed z) (b : Bool) :
    sendOne s alt (embed s z) b=embed s (move (rule alt) z b) := by
  let t := raised alt z b
  have f := (Charge.frame _ _ s.lit.1 s.lit.2.1 s.lit.2.2 z.1 z.2 h alt b).2.2.1
  let p := tracePoint s.x.1 s.y.1 t b
  have e : embed s t=packAt s (p 0) := congrArg (packAt s) (Native.oriented s t b).1.symm
  rw [sendOne,launch _ _ _ _ h,← f]
  change run (hold s alt) 7 (Native.tick s.x s.y (some b) (embed s t))=_
  rw [e]
  apply Native.eight (hold s alt) (Native.tick s.x s.y (some b)) (fun i => packAt s (p i))
  intro i
  have k := Native.stage s t b i
  by_cases hi : i=0
  · rw [ite_eq_left hi] at k ⊢
    exact k
  · rw [ite_eq_right hi] at k ⊢
    have d : Native.pause (p i)=false := (Native.boundary _ _ s.lit.1 s.lit.2.1
      s.lit.2.2 t.1 t.2 b i).trans (by simp [hi])
    rw [inside _ _ _ d]
    exact k
theorem allWords (s : Seed) (alt : Bool) (w : W) :
    walk s alt w=embed s (atWord (rule alt) w) := by
  induction w using List.reverseRecOn with
  | nil => exact Native.blank s
  | append_singleton w b ih =>
    have eq : walk s alt (w++[b])=sendOne s alt (walk s alt w) b := by
      simp only [walk,List.foldl_append,List.foldl_nil,List.foldl_cons]
    rw [eq,ih,routing _ _ _ (valid _ _),snoc]
theorem autonomous (s : Seed) (alt : Bool) (z : Point) (h : allowed z) :
    run (hold s alt) 8 (embed s z) =
      embed s (move (rule alt) z (Native.next z)) := by
  have a : hold s alt (embed s z)=pulse s alt (some (Native.next z)) (embed s z) := by
    simp only [hold,pulse,chooseLaw,Option.getD_some,Option.getD_none]
  rw [show 8=1+7 by decide,Encounter.add]
  change run (hold s alt) 7 (hold s alt (embed s z))=_
  rw [a]
  exact routing s _ _ h _
theorem physical (s : Seed) (alt : Bool) (n : Nat) :
    Encounter.run (hold s alt) (n*8) (Native.startBox s)=
      embed s (State (traceMark alt) (path (traceMark alt) n)) := by
  induction n with
  | zero => rw [matching];exact Native.blank s
  | succ n ih =>
    rw [Nat.succ_mul,Encounter.add,ih,matching,autonomous _ _ _ (valid _ _),
      matching,path,snoc,matching]

theorem onePort (s : Seed) :
    (∀ z : Point, test s false (embed s z) true=test s true (embed s z) true) ∧
    (∀ w, walk s false w=Native.device s w ∧ walk s true w=Charge.walk s true w) ∧
    (∀ n, Turn4 (traceMark false) n ↔ n=2) ∧
    (∀ n, ¬Turn4 (traceMark true) n) := by
  refine ⟨sameB s,fun w => ?_,(FirstVisit.observer lawful s).2.2.1,Charge.never⟩
  rw [allWords,allWords,Native.interaction,Charge.allWords]
  exact ⟨rfl,rfl⟩
end Twin
#print axioms Twin.clean
#print axioms Twin.testLaw
#print axioms Twin.truth
#print axioms Twin.ports
#print axioms Twin.sameB
#print axioms Twin.equalLoad
#print axioms Twin.launch
#print axioms Twin.inside
#print axioms Twin.routing
#print axioms Twin.allWords
#print axioms Twin.autonomous
#print axioms Twin.physical
#print axioms Twin.onePort
