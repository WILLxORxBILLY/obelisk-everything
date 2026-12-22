import Twin
namespace Veil
open Obelisk.Readings.MixedWrites.Persistent
open Encounter Encounter.OrderSensor Pulse SelfRoute Receiver BoundaryFoundation FirstVisit
open Native (Seed packAt embed picture tracePoint)
open Charge (choose chooseLaw early)
open EncounterOrigin (Reads)
open ObeliskV6.Bridges.QuaternionClass (Q)
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 18000

def compare (x y v f l r a : H) (s : Space) : H × H × Space × Bool :=
  let r₁ := put r v y
  let r₂ := put r₁ f y
  let l₁ := put l x r₂
  let r₃ := put r₂ l₁ y
  let l₂ := put l₁ v r₃
  let l₃ := put l₂ f r₃
  let r₄ := put r₃ x y
  let r₅ := put r₄ l₃ y
  let t := checkL a r₅ s
  let rb := undo (undo r₅ l₃ y) x y
  let lb := undo (undo l₃ f rb) v rb
  let rc := undo rb lb y
  (undo lb x rc,undo (undo rc f y) v y,t)
def ref (x y v f : V) :=
  let r := xor (F v y) (F f y)
  let l := F x r
  let b := xor r (F l y)
  xor (xor b (F x y)) (F (xor (xor l (F v b)) (F f b)) y)
theorem clean (x y v f l r a : H) (s : Space) (hl : l.1=0) (hr : r.1=0) (hs : Free s) :
    compare x y v f l r a s=(l,r,s,mask a.1 (ref x.1 y.1 v.1 f.1) != 0) := by
  simp only [compare,leftOK _ _ _ hs,revoke]
  simp only [put,push,hl,hr,Pulse.zero,ref]

def test (s : Seed) (z : Box) (b : Bool) : Kit × Bool :=
  let g := drive s.x s.y z.2.1 (Native.gate b)
  let k := g.2
  let t := compare s.x s.y z.1.v z.2.2 k.c k.ar g.1.1 k.work
  ({k with c:=t.1,ar:=t.2.1,work:=t.2.2.1},t.2.2.2)
def readout (x y : V) (q : Q) (m b : Bool) :=
  let p := picture x y (q,m)
  let a := (SelfRoute.pair x y (Native.gate b)).1
  mask a (ref x y p.v.1 (color x (sense x y p.v.2))) != 0
theorem testLaw (s : Seed) (z : Point) (b : Bool) :
    test s (embed s z) b=(s.k,readout s.x.1 s.y.1 z.1 z.2 b) := by
  have d := driveOK s.x s.y s.k s.lit s.free (Native.gate b)
  have a := (Prod.mk.inj d.2).1
  simp only [test,embed,packAt,pack,d.1,
    clean _ _ _ _ _ _ _ _ s.free.1 s.free.2.1 s.free.2.2.2.2.2.2,a]
  rfl
theorem blind : ∀ x y : V, x≠0 → y≠0 → x≠y → ∀ m : Bool,
    (∀ q : Q, readout x y q m true=odd q) ∧
    readout x y 2 m false≠readout x y 6 m false ∧
    Twin.readout x y 0 m true true≠Twin.readout x y 4 m true true := by
  decide +kernel
def small (z : Point) := z.2=true ∨ z.1=0 ∨ z.1=2
theorem within (z : Point) (h : small z) : Charge.allowed z := by
  rcases h with h|h|h
  · exact Or.inl h
  · exact Or.inr (Or.inl h)
  · exact Or.inr (Or.inr (Or.inr (Or.inl h)))
theorem valid (w : W) : small (atWord early w) := by
  induction w using List.reverseRecOn with
  | nil => exact Or.inr (Or.inl rfl)
  | append_singleton w c ih =>
    rw [snoc]
    exact (by unfold small; decide +kernel :
      ∀ q : Q, ∀ m b : Bool, small (q,m) → small (move early (q,m) b)) _ _ _ ih
def load (s : Seed) (b : Bool) (z : Box) : Box :=
  let r := test s z b
  (Native.stamp s.x s.y (z.1.e.1==0 && r.2) z.1,r.1,z.2.2)
theorem equalLoad (s : Seed) (b : Bool) (z : Point) (h : small z) :
    load s b (embed s z)=Charge.load s true b (embed s z) := by
  have k : ∀ x y : V, x≠0 → y≠0 → x≠y → ∀ q : Q, ∀ m c : Bool, small (q,m) →
      ((picture x y (q,m)).e.1==0 && readout x y q m c)=Charge.hit x y q m true c := by
    unfold small
    decide +kernel
  rw [load,Charge.load,testLaw,Charge.compareLaw]
  have e : (embed s z).1.e.1=(picture s.x.1 s.y.1 (z.1,z.2)).e.1 := rfl
  rw [e]
  dsimp only
  rw [k _ _ s.lit.1 s.lit.2.1 s.lit.2.2 z.1 z.2 b h]
  rfl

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

theorem launch (s : Seed) (b : Bool) (z : Point) (h : small z) :
    pulse s (some b) (embed s z)=
      Native.tick s.x s.y (some b) (embed s (Charge.raised true z b)) := by
  rw [← Charge.launch s true b z (within z h)]
  simp only [pulse,Charge.pulse,chooseLaw,Option.getD_some]
  rw [show ((embed s z).1,s.k,(embed s z).2.2)=embed s z from rfl,equalLoad _ _ _ h]
theorem inside (s : Seed) (p : Ports) (h : Native.pause p=false) :
    hold s (packAt s p)=Native.tick s.x s.y none (packAt s p) := by
  rw [← Charge.inside _ true _ h]
  have a : Native.pause (packAt s p).1=false := h
  simp only [hold,pulse,Charge.hold,Charge.pulse,a,Bool.false_eq_true,ite_false]
theorem routing (s : Seed) (z : Point) (h : small z) (b : Bool) :
    sendOne s (embed s z) b=embed s (move (Charge.rule true) z b) := by
  let t := Charge.raised true z b
  have f := (Charge.frame _ _ s.lit.1 s.lit.2.1 s.lit.2.2 z.1 z.2 (within z h) true b).2.2.1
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
theorem allWords (s : Seed) (w : W) :
    walk s w=embed s (atWord early w) := by
  induction w using List.reverseRecOn with
  | nil => exact Native.blank s
  | append_singleton w b ih =>
    have eq : walk s (w++[b])=sendOne s (walk s w) b := by
      simp only [walk,List.foldl_append,List.foldl_nil,List.foldl_cons]
    rw [eq,ih,routing _ _ (valid _),snoc]
    rfl
theorem physical (s : Seed) (n : Nat) :
    run (hold s) (n*8) (Native.startBox s)=
      embed s (atWord early (path Charge.mark n)) := by
  induction n with
  | zero => exact Native.blank s
  | succ n ih =>
    let z := atWord early (path Charge.mark n)
    have a : hold s (embed s z)=pulse s (some (Native.next z)) (embed s z) := by
      simp only [hold,pulse,chooseLaw,Option.getD_some,Option.getD_none]
    rw [Nat.succ_mul,Encounter.add,ih,show 8=1+7 by decide,Encounter.add]
    change run (hold s) 7 (hold s (embed s z))=_
    rw [a,path,snoc,Charge.pair]
    exact routing s z (valid _) _
def histories (s : Seed) (t : Bool) : W → Box :=
  if t then Twin.walk s true else walk s
def inserted (s : Seed) (t : Bool) :=
  let z := embed s (4,false)
  if t then (Twin.test s true z true).2 else (test s z true).2
def central (s : Seed) (t : Bool) :=
  let z := embed s (0,false)
  let v := if t then (Twin.test s true z true).2 else (test s z true).2
  v != inserted s t
theorem silence (s : Seed) :
    histories s false=histories s true ∧ central s false=false ∧ central s true=true ∧
    inserted s false=false ∧ inserted s true=true := by
  have a : ∀ x y : V, x≠0 → y≠0 → x≠y →
      readout x y 0 false true=false ∧ readout x y 4 false true=false ∧
      Twin.readout x y 0 false true true=false ∧ Twin.readout x y 4 false true true=true :=
    by decide +kernel
  obtain ⟨b,c,d,e⟩ := a _ _ s.lit.1 s.lit.2.1 s.lit.2.2
  constructor
  · funext w
    change walk s w=Twin.walk s true w
    rw [allWords,Twin.allWords]
    rfl
  · simp only [central,inserted,Bool.false_eq_true,ite_false,ite_true,testLaw,Twin.testLaw,b,c,d,e]
    decide
theorem price (s : Seed) {Y : Type} (tag : Bool → Y) :
    (Reads (fun t => (histories s t,tag t)) (central s) ↔ tag false≠tag true) ∧
    Reads (fun t => (histories s t,inserted s t)) (central s) ∧
    ¬Reads (histories s) (central s) := by
  obtain ⟨a,b,c,d,e⟩ := silence s
  have h : central s false≠central s true := by rw [b,c]; decide
  refine ⟨Charge.tagPrice _ _ a h tag,(Charge.tagPrice _ _ a h _).mpr ?_,?_⟩
  · rw [d,e]; decide
  · rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
    exact fun k => h (k false true a)
end Veil
#print axioms Veil.clean
#print axioms Veil.testLaw
#print axioms Veil.blind
#print axioms Veil.within
#print axioms Veil.valid
#print axioms Veil.equalLoad
#print axioms Veil.launch
#print axioms Veil.inside
#print axioms Veil.routing
#print axioms Veil.allWords
#print axioms Veil.physical
#print axioms Veil.silence
#print axioms Veil.price
