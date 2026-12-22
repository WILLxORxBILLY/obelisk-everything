import Charge
namespace Charge
open Obelisk.Readings.MixedWrites.Persistent
open Encounter Pulse SelfRoute Receiver BoundaryFoundation
open Native (Seed packAt embed picture tracePoint)
open ObeliskV6.Bridges.QuaternionClass (Q)
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 30000

def load (s : Seed) (alt b : Bool) (z : Box) : Box :=
  let r := sensePair s z b
  let hit := z.1.e.1==0 && ((alt && !b) || r.2)
  (Native.stamp s.x s.y hit z.1,r.1,z.2.2)

-- Same tick for every phase. The other seven ticks only need the old routing pins.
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
def raised (alt : Bool) (z : Point) (b : Bool) : Point := (z.1,response (rule alt) z b)
def hit (x y : V) (q : Q) (m alt b : Bool) : Bool :=
  (picture x y (q,m)).e.1==0 && ((alt && !b) || raw x y q m b)

theorem frame : ∀ x y : V, x≠0 → y≠0 → x≠y → ∀ q : Q, ∀ m : Bool, allowed (q,m) →
    ∀ alt b : Bool, let z : Point := (q,m)
    let z' := raised alt z b
    let p := picture x y z'
    Native.ink x y (hit x y q m alt b) (picture x y z)=p ∧
    Native.control x y (some b) p=(b,false) ∧
    move first z' b=move (rule alt) z b ∧ allowed (move (rule alt) z b) ∧
    Native.pause (picture x y z)=true := by
  unfold allowed
  decide +kernel
theorem loadLaw (s : Seed) (alt b : Bool) (z : Point) (h : allowed z) :
    load s alt b (embed s z)=embed s (raised alt z b) := by
  let e := hit s.x.1 s.y.1 z.1 z.2 alt b
  let p := picture s.x.1 s.y.1 z
  rw [load,compareLaw]
  change (Native.stamp s.x s.y e (tint s.dirt p),s.k,
    (color s.x.1 (sense s.x.1 s.y.1 p.v.2),s.j))=_
  rw [Native.printLaw]
  have eq : Native.ink s.x.1 s.y.1 e p=picture s.x.1 s.y.1 (raised alt z b) :=
    (frame _ _ s.lit.1 s.lit.2.1 s.lit.2.2 z.1 z.2 h alt b).1
  rw [eq]
  rfl
theorem launch (s : Seed) (alt b : Bool) (z : Point) (h : allowed z) :
    pulse s alt (some b) (embed s z)=
      Native.tick s.x s.y (some b) (embed s (raised alt z b)) := by
  have f := frame _ _ s.lit.1 s.lit.2.1 s.lit.2.2 z.1 z.2 h alt b
  have a : Native.pause (embed s z).1=true := f.2.2.2.2
  simp only [pulse,a,ite_true,chooseLaw,Option.getD_some]
  change Native.contact s.x s.y (load s alt b (embed s z)) b=_
  rw [loadLaw _ _ _ _ h]
  have e := Native.probeLaw s.x s.y s.k s.lit s.free s.j s.dirt
    (some b) (picture s.x.1 s.y.1 (raised alt z b))
  rw [f.2.1] at e
  change Native.probes s.x s.y (some b) (embed s (raised alt z b))=(s.k,b,false) at e
  rw [Native.tick,e]
  rfl
theorem inside (s : Seed) (alt : Bool) (p : Ports) (h : Native.pause p=false) :
    hold s alt (packAt s p)=Native.tick s.x s.y none (packAt s p) := by
  have a : Native.pause (packAt s p).1=false := h
  have nodraw : (Native.control s.x.1 s.y.1 none p).2=false := by
    simp only [Native.pause] at h
    simp only [Native.control,Native.logic]
    split
    · rfl
    split
    · rfl
    split
    · rfl
    rename_i r d u
    simp only [bne_iff_ne,not_not] at r d u
    simp [r,d,u] at h
  simp only [hold,pulse,a,Bool.false_eq_true,ite_false]
  rw [Native.muting,Native.commutes]
  simp only [Native.model,nodraw,Native.ink,Bool.false_eq_true,ite_false]

theorem routing (s : Seed) (alt : Bool) (z : Point) (h : allowed z) (b : Bool) :
    sendOne s alt (embed s z) b=embed s (move (rule alt) z b) := by
  let t := raised alt z b
  have f := (frame _ _ s.lit.1 s.lit.2.1 s.lit.2.2 z.1 z.2 h alt b).2.2.1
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
theorem valid (alt : Bool) (w : W) : allowed (atWord (rule alt) w) := by
  induction w using List.reverseRecOn with
  | nil => exact Or.inr (Or.inl rfl)
  | append_singleton w c ih =>
    rw [snoc]
    exact (frame 1 2 (by decide) (by decide) (by decide) _ _ ih alt c).2.2.2.1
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
end Charge
