import Choice
namespace Charge
open Obelisk.Readings.MixedWrites.Persistent
open Encounter Encounter.OrderSensor Pulse SelfRoute Receiver
open Native (Seed packAt embed picture)
open ObeliskV6.Bridges.QuaternionClass (Q)
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 21000

-- Inputs x,v,f on the left, y on the right. One borrowed register on each side.
-- Return the borrowed registers to the same hidden and visible values.
def compare (x y v f l r a : H) (s : Space) : H × H × Space × Bool :=
  let r₁ := put r x y
  let l₁ := put l v y
  let l₂ := put l₁ v r₁
  let l₃ := put l₂ f y
  let r₂ := put r₁ l₃ y
  let l₄ := put l₃ v r₂
  let l₅ := put l₄ f r₂
  let r₃ := put r₂ l₅ y
  let t := checkL a r₃ s
  let rb := undo r₃ l₅ y
  let lb := undo (undo l₅ f rb) v rb
  let rc := undo rb lb y
  (undo (undo (undo lb f y) v rc) v y,undo rc x y,t)

def ref (x y v f : V) :=
  let a := F x y
  let b := xor (xor (F v y) (F v a)) (F f y)
  let c := xor a (F b y)
  let d := xor (xor b (F v c)) (F f c)
  xor c (F d y)

theorem restore (x y v f l r a : H) (s : Space) (hl : l.1=0) (hr : r.1=0) (hs : Free s) :
    compare x y v f l r a s=(l,r,s,mask a.1 (ref x.1 y.1 v.1 f.1) != 0) := by
  simp only [compare,leftOK _ _ _ hs,revoke]
  simp only [put,push,hl,hr,Pulse.zero,ref]

def sensePair (s : Seed) (z : Box) (b : Bool) : Kit × Bool :=
  let g := drive s.x s.y z.2.1 (Native.gate b)
  let k := g.2
  let t := compare s.x s.y z.1.v z.2.2 k.c k.ar g.1.1 k.work
  ({k with c:=t.1,ar:=t.2.1,work:=t.2.2.1},t.2.2.2)
def raw (x y : V) (q : Q) (m b : Bool) :=
  let p := picture x y (q,m)
  let a := (SelfRoute.pair x y (Native.gate b)).1
  mask a (ref x y p.v.1 (color x (sense x y p.v.2))) != 0

theorem compareLaw (s : Seed) (z : Point) (b : Bool) :
    sensePair s (embed s z) b=(s.k,raw s.x.1 s.y.1 z.1 z.2 b) := by
  have d := driveOK s.x s.y s.k s.lit s.free (Native.gate b)
  have a := (Prod.mk.inj d.2).1
  simp only [sensePair,embed,packAt,pack,d.1,
    restore _ _ _ _ _ _ _ _ s.free.1 s.free.2.1 s.free.2.2.2.2.2.2,a]
  rfl

def allowed (z : Point) := z.2=true ∨ z.1=0 ∨ z.1=1 ∨ z.1=2 ∨ z.1=4 ∨ z.1=7
theorem relation : ∀ x y : V, x≠0 → y≠0 → x≠y →
    ∀ q : Q, allowed (q,false) → ∀ b : Bool,
        raw x y q false b=response first (q,false) b := by
  unfold allowed
  decide +kernel
theorem central : ∀ x y : V, x≠0 → y≠0 → x≠y →
    ref x y 0 0=F x y ∧ ref x y 0 x=y ∧
    raw x y 0 false true=false ∧ raw x y 4 false true=true := by decide +kernel

-- With the same B wiring an extra permission on A can prevent the meeting.
def early : Rule := ⟨1,3,3,3,3,3⟩
def rule (alt : Bool) := if alt then early else first
theorem table : ∀ alt : Bool, ∀ q : Q, ∀ m c : Bool,
    response (rule alt) (q,m) c=
      (m || (alt && !c) || response first (q,m) c) := by decide +kernel
theorem single : ∀ q : Q, ∀ m c : Bool,
    (response first (q,m) c ≠ response early (q,m) c ↔
      m=false ∧ c=false ∧ odd q=true) := by decide +kernel

-- The selector and the choice of whether to retain the comparison use no sign test.
def choose (s : Seed) (z : Box) : Kit × Bool :=
  let k := z.2.1
  let a := put k.c s.x s.y
  let xr := put k.p a s.y
  let t := checkL z.1.v xr k.work
  ({k with c:=undo a s.x s.y,p:=undo xr a s.y,work:=t.1},(z.1.e.1 != 0)==t.2)
theorem chooseLaw (s : Seed) (z : Point) :
    choose s (embed s z)=(s.k,Native.next z) := by
  have j : ∀ x y : V, x≠0 → y≠0 → x≠y → ∀ q : Q, ∀ m : Bool,
      let p := picture x y (q,m)
      ((p.e.1 != 0)==(mask p.v.1 (F (F x y) y) != 0))=Native.next (q,m) := by decide +kernel
  simp only [choose,embed,packAt,pack,revoke,leftOK _ _ _ s.free.2.2.2.2.2.2]
  simp only [put,push,s.free.1,s.free.2.2.1,Pulse.zero]
  exact Prod.ext rfl (j _ _ s.lit.1 s.lit.2.1 s.lit.2.2 z.1 z.2)
end Charge
