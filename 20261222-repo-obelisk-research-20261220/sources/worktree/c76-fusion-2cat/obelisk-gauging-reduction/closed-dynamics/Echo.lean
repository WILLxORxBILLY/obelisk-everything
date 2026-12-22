import Obelisk.Recovery
import ObeliskV6.Bridges.CosetTransport
namespace Cups
open ObeliskV6.Bridges
open QuaternionClass (Q mul x y)
set_option maxHeartbeats 10000000
set_option maxRecDepth 8000

def X (g : Q) := x g == 1
def Y (g : Q) := y g == 1
def inv (g : Q) := mul (mul g g) g
def phase (t e : Bool) (g a : Q) := t && e && X g && X a
theorem multiplier : ∀ t l p e g a, CosetTransport.B t l (p ^^ e) g a % 4 =
    (CosetTransport.B t l p g a + 2 * (phase t e g a).toNat) % 4 := by
  have h : ∀ t e g a, CosetTransport.factor t e g a =
      2 * (phase t e g a).toNat := by decide +kernel
  intro t l p e g a
  rw [CosetTransport.multiplier,h]
def sign (b : Bool) : Int := if b then -1 else 1

def Recover {Y : Type} (r : Bool → Y) :=
  ∃ f : {y // ∃ x, r x = y} → Bool, ∀ x, f ⟨r x,x,rfl⟩ = x
def sumQ (f : Q → Int) := ((List.finRange 8).map f).sum
end Cups
namespace Moving
open Cups
open ObeliskV6.Bridges.QuaternionClass (Q mul)
set_option maxHeartbeats 18000000
set_option maxRecDepth 12000

-- An R R* block, with the intermediate site retained.
structure Tile where
  a : Q
  b : Q
  m : Bool
  deriving DecidableEq
def rev (u : Tile) : Tile := ⟨u.b,u.a,u.m⟩
def go (g : Q) (u : Tile) : Tile := ⟨mul g u.a,mul g u.b,Y g ^^ u.m⟩
def bit (u : Tile) := Y u.a ^^ Y u.b
def A (u : Tile) := ((Y u.a ^^ u.m) && X u.a) ^^ ((Y u.b ^^ u.m) && X u.b)
theorem yadd : ∀ g a, Y (mul g a) = (Y g ^^ Y a) := by decide +kernel
theorem translated (u : Tile) (g : Q) :
    A (go g u) = (A u ^^ (X g && bit u)) := by
  have k : ∀ a b c : Bool, ((a ^^ b) ^^ (a ^^ c)) = (b ^^ c) := by decide +kernel
  have xa : ∀ g a, X (mul g a) = (X g ^^ X a) := by decide +kernel
  simp only [A,go,yadd,k,xa,bit]
  exact (by decide +kernel : ∀ a b c d e f : Bool,
      (((a ^^ b) && (c ^^ d)) ^^ ((e ^^ b) && (c ^^ f))) =
      ((((a ^^ b) && d) ^^ ((e ^^ b) && f)) ^^ (c && (a ^^ e)))) _ _ _ _ _ _
theorem reverseA (u : Tile) : A (rev u) = A u := by
  unfold A rev; exact Bool.xor_comm _ _
theorem free (g h : Q) (u : Tile) : go g u = go h u ↔ g = h := by
  constructor
  · intro p
    exact (by decide +kernel : ∀ g h a, mul g a = mul h a → g=h) _ _ u.a (congrArg Tile.a p)
  · intro p; rw [p]
theorem undo (g : Q) (u : Tile) : go (inv g) (go g u) = u := by
  have k : ∀ g a, mul (inv g) (mul g a) = a := by decide +kernel
  have y : ∀ g a, (Y (inv g) ^^ (Y g ^^ a)) = a := by decide +kernel
  simp [go,k,y]
theorem cancelGo (g : Q) {u v : Tile} (h : go g u = go g v) : u = v := by
  simpa only [undo] using congrArg (go (inv g)) h
theorem selfRev (u : Tile) : rev (rev u) = u := rfl
theorem revEq (u v : Tile) : rev u = rev v ↔ u = v := by
  exact ⟨fun h => congrArg rev h,congrArg rev⟩
theorem compose (g h : Q) (u : Tile) : go g (go h u) = go (mul g h) u := by
  simp only [go,yadd,ObeliskV6.Bridges.QuaternionClass.mul_assoc,Bool.xor_assoc]
theorem unitGo (u : Tile) : go 0 u = u := by
  have p : ∀ i, mul 0 i = i := by decide +kernel
  simp [go,p,show Y 0 = false from rfl]
end Moving
namespace Echo
open Cups Moving
open ObeliskV6.Bridges.QuaternionClass (Q mul)
set_option maxHeartbeats 3000000
set_option maxRecDepth 6000

-- A seam sees u (the last tile of one cup), v and v* (the next cup).
structure Frame where
  u : Tile
  v : Tile
  r : Tile
  z : Bool
def seam (s : Frame) := bit s.u == bit s.v
def inner (s : Frame) := bit s.v && bit s.r
def left (g : Q) (t l : Bool) (s : Frame) : Frame :=
  if seam s then ⟨go g s.u, go g s.v,s.r,s.z ^^ l ^^ (t && (A s.u ^^ A s.v))⟩ else s
def right (g : Q) (l : Bool) (s : Frame) : Frame :=
  if inner s then ⟨s.u,go g s.r,go g s.v,s.z ^^ l⟩ else s
def circuit (t l k : Bool) (s : Frame) :=
  right 6 k (left 5 t l (right 2 k (left 1 t l s)))
theorem sameBit (g : Q) (u : Tile) : bit (go g u) = bit u := by
  simp only [bit,go,yadd]; cases Y g <;> cases Y u.a <;> cases Y u.b <;> rfl
theorem reverseBit (u : Tile) : bit (Moving.rev u) = bit u := by
  simp [bit,Moving.rev,Bool.xor_comm]
theorem lr (g : Q) (t l : Bool) (s : Frame) :
    left (inv g) t l (left g t l s) = s := by
  rcases s with ⟨u,v,r,z⟩
  by_cases h : bit u = bit v
  · simp only [left,seam,sameBit,h,beq_self_eq_true,ite_true,undo,translated, Frame.mk.injEq,true_and]
    exact (by decide +kernel : ∀ z l t x y a b : Bool,
      (((z ^^ l ^^ (t && (x ^^ y))) ^^ l) ^^
      (t && ((x ^^ (a && b)) ^^ (y ^^ (a && b))))) = z) _ _ _ _ _ _ _
  · simp [left,seam,h]
theorem rr (g : Q) (l : Bool) (s : Frame) :
    right (inv g) l (right g l s) = s := by
  rcases s with ⟨u,v,r,z⟩
  cases x : bit v <;> cases y : bit r <;> simp [right,inner,sameBit,x,y,undo]
def cost (E F : Bool → Int) (u : Tile) :=
  E (Y u.a ^^ u.m) + F (Y u.b ^^ u.m)
def energy (E F : Bool → Int) (s : Frame) :=
  cost E F s.u + cost E F s.v + cost E F s.r
theorem invariant (g : Q) (u : Tile) (E F : Bool → Int) :
    cost E F (go g u) = cost E F u := by
  have h : ∀ a b c : Bool, ((a ^^ b) ^^ (a ^^ c)) = (b ^^ c) := by decide +kernel
  simp [cost,go,yadd,h]
theorem conserved (E F : Bool → Int) (g : Q) (t l : Bool) (s : Frame) :
    energy E F (left g t l s) = energy E F s ∧
    energy E F (right g l s) = energy E F s := by
  constructor
  · unfold left; split <;> simp [energy,invariant]
  · unfold right; split <;> simp [energy,invariant] <;> omega
theorem sharp (E : Bool → Int) (k : Int) (u : Tile) :
    cost E (fun x => k - E x) u + cost E (fun x => k - E x) (Moving.rev u) = 2*k := by
  simp only [cost,Moving.rev]; omega

def cup (u v : Tile) (z : Bool) : Frame := ⟨u,v,Moving.rev v,z⟩
def carry (u v : Tile) := bit u && bit v
def next (u v : Tile) := if carry u v then go 1 v else v
theorem matched (t l k z : Bool) (u v : Tile) :
    circuit t l k (cup u v z) =
    cup u (next u v) (z ^^ (t && carry u v)) := by
  have a (w : Tile) : go 5 (go 1 w) = w := undo 1 w
  have b (w : Tile) : go 6 (go 2 w) = w := undo 2 w
  have d (w : Tile) : go 6 (go 5 (go 2 w)) = go 1 w := by
    rw [compose,compose]; rfl
  have m : go 1 (Moving.rev v) = Moving.rev (go 1 v) := rfl
  cases e : bit u <;> cases f : bit v <;>
    simp [circuit,cup,next,carry,left,right,inner,seam,sameBit,reverseBit,
      a,b,d,translated,reverseA,e,f,show X 1=true from rfl,show X 2=false from rfl]
    <;> (try simp only [m,true_and]) <;> cases A u <;> cases A v <;> cases l <;> cases k <;> cases z <;> cases t <;> rfl

-- Every pattern has the same 32 choices per starting site per tile.
def fibre (p x : Bool) := sumQ fun a => sumQ fun b =>
  if Y a = p ∧ (Y a ^^ Y b) = x then 2 else 0
theorem count : ∀ p x : Bool, fibre p x = 32 := by decide +kernel
theorem stable (u v : Tile) :
    bit (next u v) = bit v ∧ Y (next u v).a = Y v.a ∧ Y (next u v).b = Y v.b := by
  unfold next; split <;> simp [go,yadd,show Y 1=false from rfl,bit]
theorem bijective (u v : Tile) :
    (if carry u (next u v) then go 5 (next u v) else next u v) = v := by
  have a (w : Tile) : go 5 (go 1 w) = w := undo 1 w
  have h : carry u (next u v) = carry u v := by simp only [carry,(stable u v).1]
  rw [h]; unfold next; split <;> simp_all

abbrev Mask := Bool × Bool × Bool
def phase (m : Mask) (a b c : Bool) :=
  (m.1 && a && b) ^^ (m.2.1 && b && c) ^^ (m.2.2 && c && a)
def total (m : Mask) (t : Bool) := [false,true].map (fun a =>
  ([false,true].map fun b => ([false,true].map fun c =>
     sign (t && phase m a b c)).sum).sum)
def click (m : Mask) (t : Bool) := (total m t).sum ^ 2
def all : Mask := (true,true,true)
theorem complement (a b c : Bool) :
    phase all (!a) (!b) (!c) = !(phase all a b c) := by
  cases a <;> cases b <;> cases c <;> decide +kernel
theorem law (m : Mask) (t : Bool) :
    click m t = if !t || m==(false,false,false) then 64 else if m==all then 0 else 16 := by
  rcases m with ⟨i,j,k⟩
  cases t <;> cases i <;> cases j <;> cases k <;> decide +kernel
theorem perfect (m : Mask) :
    (click m false = 64 ∧ click m true = 0) ↔ m=all := by
  rcases m with ⟨i,j,k⟩
  cases i <;> cases j <;> cases k <;> decide +kernel
theorem recover (m : Mask) : Recover (click m) ↔ m ≠ (false,false,false) := by
  constructor
  · intro h e
    subst m
    exact Bool.false_ne_true ((Obelisk.recovery_iff_constant_on_fibres _ id).mp h false true
      (by decide +kernel))
  · intro n
    refine ⟨fun a => decide (a.val ≠ 64),?_⟩
    intro t; change decide (click m t ≠ 64) = t; rw [law]
    rcases m with ⟨i,j,k⟩
    cases t <;> cases i <;> cases j <;> cases k <;> first | exact (n rfl).elim | decide +kernel

def path (s : Frame) := Y s.u.b = Y s.v.a ∧ Y s.v.b = Y s.r.a
theorem endpoints (s : Frame) (h : path s) (t l k : Bool) :
    path (left 1 t l s) ∧ path (right 2 k s) ∧
    Y (left 1 t l s).u.a = Y s.u.a ∧ Y (right 2 k s).r.b = Y s.r.b := by
  obtain ⟨i,j⟩ := h
  have a : path (left 1 t l s) ∧ Y (left 1 t l s).u.a = Y s.u.a := by
    unfold left
    split <;> simp [path,go,yadd,i,j,show Y 1=false from rfl]
  refine ⟨a.1,?_,a.2,?_⟩
  all_goals
    unfold right
    split
    next h =>
      simp only [inner,bit,Bool.and_eq_true] at h
      rw [← j] at h
      simp only [path,go,yadd,show Y 2=true from rfl,i,← j]
      obtain ⟨e,f⟩ := h
      cases u : Y s.v.a <;> cases v : Y s.v.b <;> cases w : Y s.r.b <;> simp_all
    next => simp [path,i,j]

-- Three disjoint cups. On an edge, take the last tile of one and
-- the first two tiles of its neighbour. The first cup is restored.
def edge (t l k : Bool) (u v : Tile) (z : Bool) :=
  circuit t l k (cup (Moving.rev u) v z)
theorem localAction (t l k z : Bool) (u v : Tile) :
    edge t l k u v z = cup (Moving.rev u) (next u v) (z ^^ (t && carry u v)) := by
  rw [edge,matched]
  cases x : bit u <;> cases y : bit v <;> simp [next,carry,reverseBit,x,y]
def triangle (t l k : Bool) (a b c : Tile) :=
  let x := edge t l k a b false
  let y := edge t l k x.v c x.z
  let z := edge t l k y.v a y.z
  (z.v,x.v,y.v,z.z)
theorem composition (t l k : Bool) (a b c : Tile) :
    triangle t l k a b c =
    (next c a,next a b,next b c,t && phase all (bit a) (bit b) (bit c)) := by
  have e (u v w : Tile) : next (next u v) w = next v w := by
    change (if bit (next u v) && bit w then _ else _) = _
    rw [(stable u v).1]; rfl
  simp only [triangle,localAction,cup,e,carry,(stable _ _).1,phase,all]
  cases bit a <;> cases bit b <;> cases bit c <;> cases t <;> rfl
def pattern (a b c : Bool) := (a,b,c)
def mark (a b c : Bool) := (a==b,b==c,c==a)
theorem markSame (a b c : Bool) : mark (!a) (!b) (!c) = mark a b c := by
  cases a <;> cases b <;> cases c <;> decide +kernel
def possible (m : Mask) (t shot : Bool) :=
  if shot then click m t ≠ 0 else click m t ≠ 64
theorem oneShot (m : Mask) :
    (∃ d : Bool → Bool, ∀ t s, possible m t s → d s=t) ↔ m=all := by
  constructor
  · rintro ⟨d,h⟩
    have p := (perfect m).mp
    have k : click m false = 64 := by simp [law]
    apply p
    refine ⟨k,?_⟩
    apply Classical.byContradiction; intro e
    have r := h false true (by simp [possible,k])
    exact Bool.false_ne_true (r.symm.trans (h true true e))
  · rintro rfl
    refine ⟨fun s => !s,?_⟩
    intro t s; cases t <;> cases s <;> simp [possible,law,all]
-- Linear activity logs. A missing bit leaves a translation that changes
-- the sign somewhere in an unchanged log fibre.
def add (x y : Mask) : Mask := (x.1 ^^ y.1,x.2.1 ^^ y.2.1,x.2.2 ^^ y.2.2)
def majority (x : Mask) := phase all x.1 x.2.1 x.2.2
theorem derivative (x y : Mask) (ne : x ≠ y) :
    ∃ z, majority (add x z) ≠ majority (add y z) := by
  have nonzero : add x y ≠ (false,false,false) := by
    intro h
    simp [add] at h
    exact ne (by grind)
  have step (u : Mask) (h : u ≠ (false,false,false)) :
      ∃ z, majority z ≠ majority (add u z) := by
    rcases u with ⟨i,j,k⟩
    cases i <;> cases j <;> cases k <;> first
      | exact (h rfl).elim
      | exact ⟨(false,false,false),by decide +kernel⟩
      | exact ⟨(true,false,false),by decide +kernel⟩
      | exact ⟨(false,true,false),by decide +kernel⟩
  obtain ⟨z,e⟩ := step _ nonzero
  have u (b d : Bool) : (b ^^ (b ^^ d))=d := by cases b <;> cases d <;> rfl
  have v (a b d : Bool) : (b ^^ (a ^^ d))=((a ^^ b) ^^ d) := by
    cases a <;> cases b <;> cases d <;> rfl
  have l : add x (add x z)=z := by simp only [add,u]
  have r : add y (add x z)=add (add x y) z := by
    simp only [add]; rw [v x.1 y.1,v x.2.1 y.2.1,v x.2.2 y.2.2]
  exact ⟨add x z,by rw [l,r]; exact e⟩
theorem erased {α : Type} (f : Mask → α)
    (lin : ∀ x y z, f x = f y → f (add x z)=f (add y z)) :
    (∃ x y, f x=f y ∧ majority x ≠ majority y) ↔
      (∃ x y, f x=f y ∧ x≠y) := by
  constructor
  · rintro ⟨x,y,h,e⟩; exact ⟨x,y,h,fun k => e (congrArg majority k)⟩
  · rintro ⟨x,y,h,e⟩
    obtain ⟨z,w⟩ := derivative x y e
    exact ⟨_,_,lin x y z h,w⟩
end Echo
-- Axiom audit
#print axioms Cups.multiplier
#print axioms Moving.yadd
#print axioms Moving.translated
#print axioms Moving.reverseA
#print axioms Moving.free
#print axioms Moving.undo
#print axioms Moving.cancelGo
#print axioms Moving.selfRev
#print axioms Moving.revEq
#print axioms Moving.compose
#print axioms Moving.unitGo
#print axioms Echo.sameBit
#print axioms Echo.reverseBit
#print axioms Echo.lr
#print axioms Echo.rr
#print axioms Echo.invariant
#print axioms Echo.conserved
#print axioms Echo.sharp
#print axioms Echo.matched
#print axioms Echo.count
#print axioms Echo.stable
#print axioms Echo.bijective
#print axioms Echo.complement
#print axioms Echo.law
#print axioms Echo.perfect
#print axioms Echo.recover
#print axioms Echo.endpoints
#print axioms Echo.localAction
#print axioms Echo.composition
#print axioms Echo.markSame
#print axioms Echo.oneShot
#print axioms Echo.derivative
#print axioms Echo.erased
