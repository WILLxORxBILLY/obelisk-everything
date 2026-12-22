import Receiver
import ClosedLoop

namespace Native
open Obelisk.Readings.MixedWrites.Persistent
open Encounter Encounter.OrderSensor Pulse SelfRoute
set_option autoImplicit false
set_option maxHeartbeats 240000
set_option maxRecDepth 13000

-- Nothing in this section refers to a word, a group element, or a clock.
-- A request is an optional intervention at a vacant interface.
-- Without intervention the next source is selected by the fields.
def gate (b : Bool) : Gate := if b then .C else .A
def logic (request : Option Bool) (r d u v e flag : V)
    (ry dx ux vx : Bool) : Bool × Bool :=
  if r != 0 then (!ry,false)
  else if d != 0 then (!dx,false)
  else if u != 0 then (ux,false)
  else
    let minus := (v == 0 && flag != 0)
    let natural := if e == 0 then !vx else vx
    let c := request.getD natural
    (c, e == 0 && (minus || c == vx))

def probes (x y : H) (request : Option Bool) (z : Box) : Kit × (Bool × Bool) :=
  let k := z.2.1
  let c := put k.c x y
  let xr := put k.p c y
  let r := checkL z.1.r y k.work
  let d := checkR z.1.d x r.1
  let u := checkL z.1.u xr d.1
  let v := checkL z.1.v xr u.1
  ({k with c:=undo c x y,p:=undo xr c y,work:=v.1},
    logic request z.1.r.1 z.1.d.1 z.1.u.1 z.1.v.1 z.1.e.1 z.2.2.1 r.2 d.2 u.2 v.2)

def stamp (x y : H) (b : Bool) (p : Ports) : Ports :=
  if b then {p with e:=put p.e x y} else p
def contact (x y : H) (z : Box) (b : Bool) : Box :=
  let m := drive x y z.2.1 (gate b)
  let t := Track.tick x y (attach m.1.1 m.1.2 z.1,m.2,z.2.2)
  (detach t.1,t.2)

def tick (x y : H) (request : Option Bool) (z : Box) : Box :=
  let g := probes x y request z
  contact x y (stamp x y g.2.2 z.1,g.1,z.2.2) g.2.1

def autonomous (x y : H) := tick x y none
def panel (z : Box) := (z.1.v.1,z.2.2.1,z.1.e.1)

-- The rest is proof-only.
def control (x y : V) (req : Option Bool) (p : Ports) : Bool × Bool :=
  logic req p.r.1 p.d.1 p.u.1 p.v.1 p.e.1 (color x (sense x y p.v.2))
    (mask p.r.1 y != 0) (mask p.d.1 x != 0)
    (mask p.u.1 x != 0) (mask p.v.1 x != 0)
def fixed (x y : V) (b : Bool) (p : Ports) :=
  let g := SelfRoute.pair x y (gate b)
  SelfRoute.advance g.1 g.2 p
def ink (x y : V) (b : Bool) (p : Ports) :=
  if b then {p with e:=push p.e (F x y)} else p
def model (x y : V) (req : Option Bool) (p : Ports) :=
  let g := control x y req p
  fixed x y g.1 (ink x y g.2 p)

theorem probeLaw (x y : H) (k : Kit) (lit : Lit x.1 y.1) (hk : Blank k)
    (j : V) (h : Dirt) (req : Option Bool) (p : Ports) :
    probes x y req (pack x y k j h p)=(k,control x.1 y.1 req p) := by
  have f := hk.2.2.2.2.2.2
  have id : F (F x.1 y.1) y.1=x.1 :=
    (by decide +kernel : ∀ i j : V, i≠0 → j≠0 → F (F i j) j=i) _ _ lit.1 lit.2.1
  simp only [probes,pack,revoke,leftOK _ _ _ f,rightOK _ _ _ f]
  simp only [put,push,hk.1,hk.2.2.1,Pulse.zero,id]
  rfl

theorem printLaw (x y : H) (h : Dirt) (b : Bool) (p : Ports) :
    stamp x y b (tint h p)=tint h (ink x.1 y.1 b p) := by
  have j : ∀ i t u : V, xor (xor i t) u=xor (xor i u) t := by decide +kernel
  have t (z : H) (c m : V) : push (shift c z) m=shift c (push z m) :=
    Prod.ext rfl (j z.2 c (delta z.1 m))
  cases b
  · rfl
  · simp only [stamp,ink,tint,put,t,ite_true]

-- Lift the unchanged eight-tick engine for either actual source choice.
theorem fired (x y : H) (k : Kit) (lit : Lit x.1 y.1) (hk : Blank k)
    (j : V) (h : Dirt) (b : Bool) (p : Ports) :
    contact x y (pack x y k j h p) b=pack x y k j h (fixed x.1 y.1 b p) := by
  let m := drive x y k (gate b)
  let z := attach m.1.1 m.1.2 (tint h p)
  let off := sense x.1 y.1 h.2.2.2.2
  have q (w : Ports) : Track.code x y off j ((tint h w).u,(tint h w).v)=
      (color x.1 (sense x.1 y.1 w.v.2),j) := by
    have e : ∀ i t : Bool, (i ^^ (t ^^ i))=t := by decide
    simp only [Track.code,tint,shift,linear,off,e]
  have a : (Export.advance z).2=((tint h (fixed x.1 y.1 b p)).u,(tint h (fixed x.1 y.1 b p)).v) ∧
      detach (Export.advance z)=tint h (fixed x.1 y.1 b p) := by
    have e : detach (Export.advance z)=tint h (fixed x.1 y.1 b p) := by
      have fields : (m.1.1.1,m.1.2.1)=SelfRoute.pair x.1 y.1 (gate b) := (driveOK _ _ _ lit hk _).2
      change detach (Export.advance (attach m.1.1 m.1.2 (tint h p)))=_
      rw [SelfRoute.same,tinted]
      exact congrArg (fun w : V × V => tint h (SelfRoute.advance w.1 w.2 p)) fields
    exact ⟨congrArg (fun t => (t.u,t.v)) e,e⟩
  have mk : m.2=k := (driveOK _ _ _ lit hk _).1
  have eq := Track.tickOK x y k lit hk off j z
  have init : Track.code x y off j z.2=(color x.1 (sense x.1 y.1 p.v.2),j) := q p
  rw [init,a.1,q] at eq
  change (let t := Track.tick x y (z,m.2,(color x.1 (sense x.1 y.1 p.v.2),j))
          (detach t.1,t.2))=_
  rw [mk,eq]
  exact Prod.ext a.2 rfl

theorem tickLaw (x y : H) (k : Kit) (lit : Lit x.1 y.1) (hk : Blank k)
    (j : V) (h : Dirt) (req : Option Bool) (p : Ports) :
    tick x y req (pack x y k j h p)=pack x y k j h (model x.1 y.1 req p) := by
  simp only [tick,probeLaw _ _ _ lit hk]
  change contact x y (stamp x y (control x.1 y.1 req p).2 (tint h p),k,(color x.1 (sense x.1 y.1 p.v.2),j)) (control x.1 y.1 req p).1=_
  rw [printLaw]
  have h₁ (b : Bool) : (ink x.1 y.1 b p).v=p.v := by cases b <;> rfl
  have t := fired x y k lit hk j h (control x.1 y.1 req p).1 (ink x.1 y.1 (control x.1 y.1 req p).2 p)
  simp only [pack,h₁] at t
  exact t
end Native
