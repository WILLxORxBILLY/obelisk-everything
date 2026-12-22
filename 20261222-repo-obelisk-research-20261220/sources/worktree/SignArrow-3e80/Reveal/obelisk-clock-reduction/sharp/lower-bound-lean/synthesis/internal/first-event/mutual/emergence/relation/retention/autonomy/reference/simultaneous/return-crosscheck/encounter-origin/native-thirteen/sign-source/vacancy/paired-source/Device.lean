import Fiber
namespace PairedDevice
open Obelisk.Readings.MixedWrites.Persistent
open Encounter Encounter.OrderSensor Pulse SelfRoute Receiver BoundaryFoundation FirstVisit
open Native (Seed packAt embed picture tracePoint)
open Charge (choose chooseLaw)
open ObeliskV6.Bridges.QuaternionClass (Q)
set_option autoImplicit false
set_option maxHeartbeats 6200000
set_option maxRecDepth 24000

-- One displacement and two charges. The tracking flag is not an argument.
def compare (x y v l r a : H) (s : Space) : H × H × Space × Bool :=
  let u := put l v y
  let z := put r x y
  let w := put z u y
  let t := checkL a w s
  (undo u v y,undo (undo w u y) x y,t)
def ref (x y v : V) := xor (F x y) (F (F v y) y)
theorem translated : ∀ x y : V, x≠0 → y≠0 → x≠y →
    ∀ v : V, ref x y v=xor (F x y) v ∧ ref x y v≠v ∧ ref x y (ref x y v)=v := by
  decide +kernel
theorem clean (x y v l r a : H) (s : Space) (hl : l.1=0) (hr : r.1=0) (hs : Free s) :
    compare x y v l r a s=(l,r,s,mask a.1 (ref x.1 y.1 v.1) != 0) := by
  simp only [compare,leftOK _ _ _ hs,revoke]
  simp only [put,push,hl,hr,Pulse.zero,ref]

def test (s : Seed) (z : Box) (b : Bool) : Kit × Bool :=
  let g := drive s.x s.y z.2.1 (Native.gate b)
  let k := g.2
  let t := compare s.x s.y z.1.v k.c k.ar g.1.1 k.work
  ({k with c:=t.1,ar:=t.2.1,work:=t.2.2.1},t.2.2.2)
def readout (x y : V) (q : Q) (m b : Bool) :=
  let p := picture x y (q,m)
  let a := (SelfRoute.pair x y (Native.gate b)).1
  mask a (ref x y p.v.1) != 0
theorem testLaw (s : Seed) (z : Point) (b : Bool) :
    test s (embed s z) b=(s.k,readout s.x.1 s.y.1 z.1 z.2 b) := by
  have d := driveOK s.x s.y s.k s.lit s.free (Native.gate b)
  have a := (Prod.mk.inj d.2).1
  simp only [test,embed,packAt,pack,d.1,
    clean _ _ _ _ _ _ _ s.free.1 s.free.2.1 s.free.2.2.2.2.2.2,a]
  rfl

theorem successor : ∀ x y : V, x≠0 → y≠0 → x≠y → ∀ q : Q, ∀ m : Bool,
    ref x y (picture x y (q,m)).v.1=(picture x y (Receiver.shift q false,m)).v.1 := by
  decide +kernel

def ok (z : Point) := z.2=true ∨ z.1=0 ∨ z.1=2 ∨ z.1=7
def mark (z : Point) (b : Bool) :=
  z.2 || (Paired.original (Paired.view z.1) != Paired.incoming b)
def pre (z : Point) (b : Bool) : Point := (z.1,mark z b)
def advance (z : Point) (b : Bool) : Point := (Receiver.shift z.1 b,mark z b)
def hit (x y : V) (q : Q) (m b : Bool) : Bool :=
  (picture x y (q,m)).e.1==0 && readout x y q m b
theorem frame : ∀ x y : V, x≠0 → y≠0 → x≠y → ∀ q : Q, ∀ m : Bool, ok (q,m) →
    ∀ b : Bool, let z : Point := (q,m)
    let z' := pre z b
    let p := picture x y z'
    Native.ink x y (hit x y q m b) (picture x y z)=p ∧
    Native.control x y (some b) p=(b,false) ∧
    move first z' b=advance z b ∧ ok (advance z b) ∧
    Native.pause (picture x y z)=true ∧
    (m=false → ref x y (picture x y z).v.1≠0) := by
  unfold ok
  decide +kernel

def load (s : Seed) (b : Bool) (z : Box) : Box :=
  let r := test s z b
  (Native.stamp s.x s.y (z.1.e.1==0 && r.2) z.1,r.1,z.2.2)
def pulse (s : Seed) (req : Option Bool) (z : Box) :=
  if Native.pause z.1 then
    let g := choose s z
    let c := req.getD g.2
    Native.contact s.x s.y (load s c (z.1,g.1,z.2.2)) c
  else Native.muted s none z
def hold (s : Seed) := pulse s none
def sendOne (s : Seed) (z : Box) (b : Bool) :=
  run (hold s) 7 (pulse s (some b) z)
def walk (s : Seed) (w : W) :=
  w.foldl (sendOne s) (Native.startBox s)

theorem loadLaw (s : Seed) (b : Bool) (z : Point) (h : ok z) :
    load s b (embed s z)=embed s (pre z b) := by
  let e := hit s.x.1 s.y.1 z.1 z.2 b
  let p := picture s.x.1 s.y.1 z
  rw [load,testLaw]
  change (Native.stamp s.x s.y e (tint s.dirt p),s.k,
    (color s.x.1 (sense s.x.1 s.y.1 p.v.2),s.j))=_
  rw [Native.printLaw]
  have eq : Native.ink s.x.1 s.y.1 e p=picture s.x.1 s.y.1 (pre z b) :=
    (frame _ _ s.lit.1 s.lit.2.1 s.lit.2.2 z.1 z.2 h b).1
  rw [eq]
  rfl
theorem launch (s : Seed) (b : Bool) (z : Point) (h : ok z) :
    pulse s (some b) (embed s z)=
      Native.tick s.x s.y (some b) (embed s (pre z b)) := by
  have f := frame _ _ s.lit.1 s.lit.2.1 s.lit.2.2 z.1 z.2 h b
  have a : Native.pause (embed s z).1=true := f.2.2.2.2.1
  simp only [pulse,a,ite_true,chooseLaw,Option.getD_some]
  change Native.contact s.x s.y (load s b (embed s z)) b=_
  rw [loadLaw _ _ _ h]
  have e := Native.probeLaw s.x s.y s.k s.lit s.free s.j s.dirt
    (some b) (picture s.x.1 s.y.1 (pre z b))
  rw [f.2.1] at e
  change Native.probes s.x s.y (some b) (embed s (pre z b))=(s.k,b,false) at e
  rw [Native.tick,e]
  rfl
theorem inside (s : Seed) (p : Ports) (h : Native.pause p=false) :
    hold s (packAt s p)=Native.tick s.x s.y none (packAt s p) := by
  rw [← Charge.inside _ true _ h]
  have a : Native.pause (packAt s p).1=false := h
  simp only [hold,pulse,Charge.hold,Charge.pulse,a,Bool.false_eq_true,ite_false]

theorem routing (s : Seed) (z : Point) (h : ok z) (b : Bool) :
    sendOne s (embed s z) b=embed s (advance z b) := by
  let t := pre z b
  have f := (frame _ _ s.lit.1 s.lit.2.1 s.lit.2.2 z.1 z.2 h b).2.2.1
  let p := tracePoint s.x.1 s.y.1 t b
  have e : embed s t=packAt s (p 0) := congrArg (packAt s) (Native.oriented s t b).1.symm
  rw [sendOne,launch _ _ _ h,← f]
  change run (hold s) 7 (Native.tick s.x s.y (some b) (embed s t))=_
  rw [e]
  apply Native.eight (hold s) (Native.tick s.x s.y (some b)) (fun i => packAt s (p i))
  intro i
  have k := Native.stage s t b i
  by_cases hi : i=0
  · rw [ite_eq_left hi] at k ⊢
    exact k
  · rw [ite_eq_right hi] at k ⊢
    have d : Native.pause (p i)=false := (Native.boundary _ _ s.lit.1 s.lit.2.1
      s.lit.2.2 t.1 t.2 b i).trans (by simp [hi])
    rw [inside _ _ d]
    exact k

abbrev snap (w : W) := FirstVisit.State Paired.record w
theorem update (w : W) (b : Bool) : snap (w++[b])=advance (snap w) b := by
  unfold snap FirstVisit.State Paired.record
  rw [Paired.next, Paired.mismatch, Paired.bridge]
  apply Prod.ext
  · change C (w++[b])=Receiver.shift (C w) b
    unfold C
    rw [BoundaryFoundation.join,Receiver.multiplication]
    simp only [BoundaryFoundation.code,(ObeliskV6.Bridges.QuaternionClass.one_mul _).2]
  · rfl
theorem valid (w : W) : ok (snap w) := by
  induction w using List.reverseRecOn with
  | nil => exact Or.inr (Or.inl rfl)
  | append_singleton w c ih =>
    rw [update]
    exact (frame 1 2 (by decide) (by decide) (by decide) _ _ ih c).2.2.2.1
theorem allWords (s : Seed) (w : W) :
    walk s w=embed s (snap w) := by
  induction w using List.reverseRecOn with
  | nil => exact Native.blank s
  | append_singleton w b ih =>
    have eq : walk s (w++[b])=sendOne s (walk s w) b := by
      simp only [walk,List.foldl_append,List.foldl_nil,List.foldl_cons]
    rw [eq,ih,routing _ _ (valid _),update]

theorem physical (s : Seed) (n : Nat) :
    run (hold s) (n*8) (Native.startBox s)=
      embed s (snap (path Paired.record n)) := by
  induction n with
  | zero => exact Native.blank s
  | succ n ih =>
    let z := snap (path Paired.record n)
    have a : hold s (embed s z)=pulse s (some (Native.next z)) (embed s z) := by
      simp only [hold,pulse,chooseLaw,Option.getD_some,Option.getD_none]
    rw [Nat.succ_mul,Encounter.add,ih,show 8=1+7 by decide,Encounter.add]
    change run (hold s) 7 (hold s (embed s z))=_
    rw [a,path,update]
    exact routing s z (valid _) _

def observed (s : Seed) (w : W) := (walk s w).1.e.1 != 0
theorem complete (s : Seed) :
    observed s=Paired.record ∧ Paired.ExactPair (observed s) A BAB ∧
    Doubles (observed s) ∧ (∀ n, Turn4 (observed s) n ↔ n=0) ∧
    path (observed s) 4=[true,false,true,true] := by
  have k : observed s=Paired.record := by
    funext w
    rw [observed,allWords]
    have a : ∀ x y : V, x≠0 → y≠0 → x≠y → ∀ q : Q, ∀ b : Bool,
        ((picture x y (q,b)).e.1 != 0)=b := by decide +kernel
    exact a _ _ s.lit.1 s.lit.2.1 s.lit.2.2 (C w) (Paired.record w)
  rw [k]
  exact ⟨rfl,Paired.exchange.1,Paired.exchange.2.1,Paired.exchange.2.2.2.2.1,
    Paired.exchange.2.2.2.2.2.1⟩
end PairedDevice
