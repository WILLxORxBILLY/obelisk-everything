import Mathlib.Tactic.Ring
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

-- false is nested N, true is the disjoint pairing D.
structure Four where
  w : Tile
  x : Tile
  y : Tile
  z : Tile
def prep (p : Bool) (u v : Tile) : Four :=
  if p then ⟨u,rev u,v,rev v⟩ else ⟨u,v,rev v,rev u⟩
def cap (p : Bool) (f : Four) :=
  if p then f.w = rev f.x ∧ f.y = rev f.z else f.w = rev f.z ∧ f.x = rev f.y
-- Code 0001 on any two blocks. The cap contracts four labels per bit.
def zz (a b : Bool) := a && b
def meter (want e : Bool) :=
  4 * sign ((zz false e) ^^ (want && zz false false)) +
  4 * sign ((zz true e) ^^ (want && zz true true))
theorem filterMeter : ∀ w e, meter w e = if w=e then 8 else 0 := by decide +kernel
-- Applying the gate to the interval 2..4 and again to 2..3 isolates 1,4.
def tag (a b c d : Bool) :=
  zz a (b ^^ c ^^ d) ^^ zz a (b ^^ c) ^^ zz b c
theorem oddTag : ∀ a c, tag a (!a) c (!c) = (a ^^ c) := by decide +kernel
def first (u : Tile) := Y u.a ^^ u.m
def last (u : Tile) := Y u.b ^^ u.m
def mask (s : Four) := tag (first s.w) (last s.w) (first s.x) (last s.x)
def z (p : Bool) (a : Q) := if p then mul 4 a else a
def J (u : Tile) : Tile := ⟨z (last u) u.a,z (first u) u.b,u.m⟩
theorem zpres : ∀ p a, Y (z p a) = Y a ∧ X (z p a) = X a := by decide +kernel
theorem zcomm : ∀ p a g, z p (mul g a) = mul g (z p a) := by decide +kernel
theorem keep (u : Tile) : A (J u) = A u := by
  simp [A,J,(zpres _ _).1,(zpres _ _).2]
theorem Jrev (u : Tile) : J (rev u) = rev (J u) := rfl
theorem goRev (g : Q) (u : Tile) : go g (rev u) = rev (go g u) := rfl
theorem goJ (g : Q) (u : Tile) : J (go g u) = go g (J u) := by
  have k : ∀ a b c : Bool, (a ^^ b ^^ (a ^^ c)) = (b ^^ c) := by decide +kernel
  simp only [J,first,last,go,yadd,k,zcomm]
theorem JJ (u : Tile) : J (J u) = u := by
  have k : ∀ p i, z p (z p i) = i := by decide +kernel
  simp [J,first,last,(zpres _ _).1,k]
theorem Jfree (v : Tile) (o : bit v=true) (g : Q) : J v ≠ go g v := by
  have q : ∀ p r a b g, z p a=mul g a → z r b=mul g b → p=r := by decide +kernel
  intro h
  have t := q (last v) (first v) v.a v.b g (congrArg Tile.a h) (congrArg Tile.b h)
  exact (by decide +kernel : ∀ a b c : Bool, (a ^^ b)=true → (b ^^ c)=(a ^^ c) → False)
    (Y v.a) (Y v.b) v.m o t
def move (g h : Q) (s : Four) : Four :=
  ⟨go h (J s.y),go h (go g s.x),J s.z,go g s.w⟩
def twist (g h : Q) (s : Four) :=
  (X g && (A s.w ^^ A s.x)) ^^ (X h && (A (go g s.x) ^^ A s.y))
def partner (p : Bool) (g h : Q) (u : Tile) :=
  if p then J (go g u) else J (go (inv h) (go g u))
theorem eqJ (u v : Tile) : J u=v ↔ u=J v := by
  constructor
  · intro e; rw [← e,JJ]
  · intro e; rw [e,JJ]
theorem closeForm (p q : Bool) (g h : Q) (a : Y g=false) (b : Y h=true)
    (u v : Tile) (o : bit v=true) :
    cap q (move g h (prep p u v)) ↔ p=q ∧ v=partner p g h u := by
  have k : ∀ g h : Q, Y g=false → Y h=true → mul (mul (mul h g) (inv h)) g=0 := by decide +kernel
  have hh : ∀ h g : Q, Y h=true → mul (mul h h) g ≠ g := by decide +kernel
  simp only [prep,cap,move,partner]
  cases p <;> cases q <;> simp only [Bool.false_eq_true,Bool.true_eq_false,ite_false,ite_true,
    true_and,false_and,iff_false,Jrev,goRev,selfRev,revEq]
  · constructor
    · intro e
      exact (eqJ _ _).mp (by rw [← e.1,undo])
    · rintro rfl
      constructor
      · rw [JJ,compose,compose]
        exact congrArg (fun i => go i u)
          ((by decide +kernel : ∀ h g, mul (mul h (inv h)) g=g) h g)
      · rw [← goJ,← goJ,compose,compose,compose,k g h a b,unitGo]
  · intro e; exact Jfree v o g (cancelGo h e.1)
  · intro e
    have j := e.2
    have l := e.1
    rw [← j,goRev,revEq,compose,compose] at l
    exact hh h g b ((free _ _ _).mp l)
  · constructor
    · intro e; exact (eqJ _ _).mp (cancelGo h e.1)
    · rintro rfl; simp [JJ]

-- The two diagonal terms and their signs.
theorem firstGo (u : Tile) (g : Q) : first (go g u)=first u := by
  simp only [first,go,yadd]
  exact (by decide +kernel : ∀ a b c : Bool, (a ^^ b ^^ (a ^^ c))=(b ^^ c)) _ _ _
theorem lastGo (u : Tile) (g : Q) : last (go g u)=last u := by
  exact firstGo (rev u) g
theorem signs (p : Bool) (u : Tile) (g h : Q) (o : bit u=true) :
    let s := prep p u (partner p g h u)
    mask s = p ∧ twist g h s = (X g && !p) := by
  have m : last u = !(first u) := by
    exact (by decide +kernel : ∀ a b c : Bool, (a ^^ b)=true → (b ^^ c)= !(a ^^ c))
      _ _ _ o
  have xh : X (inv h) = X h := (by decide +kernel : ∀ a, X (inv a)=X a) h
  have t : ∀ i v, bit (go i v) = bit v := by
    intro i v; simp only [bit,go,yadd]
    exact (by decide +kernel : ∀ a b c : Bool, (a ^^ b ^^ (a ^^ c))=(b ^^ c)) _ _ _
  have j : ∀ v, first (J v)=first v ∧ last (J v)=last v := by
    intro v; simp [J,first,last,(zpres _ _).1]
  have jt (v : Tile) : bit (J v)=bit v := by simp [bit,J,(zpres _ _).1]
  have r : bit (rev u) = true := (Bool.xor_comm _ _).trans o
  cases p <;> simp only [prep,partner,ite_true,Bool.false_eq_true,ite_false,mask,twist,
    reverseA,keep,translated,jt,t,o,r,xh,(j _).1,(j _).2,firstGo,lastGo,
    show first (rev u)=last u from rfl,show last (rev u)=first u from rfl,m] <;>
    cases X g <;> cases X h <;> cases A u <;> cases first u <;> decide +kernel

-- R -> D: fixing the first endpoint and the first free opposite
-- endpoint leaves exactly one fourth tag d. The first equality
-- also fixes the middle site. N -> R has the same free count.
theorem freeZ : ∀ (p : Bool) (g a : Q), z p a=mul g a ↔ g=if p then 4 else 0 := by
  decide +kernel
theorem ringD : ∀ (p : Bool) (g b d : Q), g=(if !p then 4 else 0) →
   (z p d = mul g b ↔ d=mul 4 b) := by decide +kernel
theorem nRing : ∀ (p : Bool) (g h b d : Q), g=(if !p then 4 else 0) →
   (mul h (mul g d) = z p b ∧ mul g b = mul h (z p d) ↔ b=mul 4 (mul h d)) := by
  decide +kernel
theorem ringSites : ∀ g : Q, Y g=false →
    ((if g=0 then 1 else 0) + (if g=4 then 1 else 0) : Int) =
       if X g then 0 else 1 := by decide +kernel
theorem sectorCounts :
    (∀ p, sumQ (fun a => if Y a=p then 1 else 0)=4) ∧
    (8*4*2:Nat)=64 ∧ (8*4*4:Nat)=128 := by decide +kernel

-- Reflection layers on odd words. D,N are the two alternating masks.
-- R consists of all four three-bond terms plus the full four-bond term.
def altWeight : Int := (-2)^2*8^2
def ringWeight : Int := 4*(-2)^3*8+8*(-2)^4
theorem layerWeights : altWeight=256 ∧ ringWeight= -128 := by decide +kernel
def ringCount (g : Q) : Int := if X g then 0 else 128
def row (g : Q) (t s : Bool) : Int :=
    64 * altWeight^2 * (sign s + sign (t && X g)) +
    ringCount g * altWeight * ringWeight * (sign s + 1)
theorem rowLaw : ∀ g t s, row g t s =
    if X g && (t==s) then sign t * 2^23 else 0 := by decide +kernel
def probNum (t s : Bool) :=
    4 * (row 0 t s ^2 + row 1 t s ^2 + row 4 t s ^2 + row 5 t s ^2)
theorem cert : ∀ t s, probNum t s = if t=s then 2^49 else 0 := by decide +kernel
theorem normalized : (4*8192*8^8:Nat)^2 = 2^49*2^29 ∧
    (2:Nat)*2^29=1073741824 := by decide +kernel
abbrev Hit := {p : Bool × Bool // 0 < probNum p.1 p.2}
def read (p : Hit) := p.val.2
def target (p : Hit) := p.val.1
theorem decode :
    ∃ f : {b // ∃ p, read p=b} → Bool, ∀ p, f ⟨read p,p,rfl⟩ = target p := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  have same (p : Hit) : target p=read p := by
    obtain ⟨⟨t,s⟩,h⟩ := p
    change 0 < probNum t s at h
    change t=s
    rw [cert] at h
    split at h
    · assumption
    · contradiction
  intro u v h
  rw [same u,same v,h]
end Moving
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
#print axioms Moving.filterMeter
#print axioms Moving.oddTag
#print axioms Moving.zpres
#print axioms Moving.zcomm
#print axioms Moving.keep
#print axioms Moving.Jrev
#print axioms Moving.goRev
#print axioms Moving.goJ
#print axioms Moving.JJ
#print axioms Moving.Jfree
#print axioms Moving.eqJ
#print axioms Moving.closeForm
#print axioms Moving.firstGo
#print axioms Moving.lastGo
#print axioms Moving.signs
#print axioms Moving.freeZ
#print axioms Moving.ringD
#print axioms Moving.nRing
#print axioms Moving.ringSites
#print axioms Moving.sectorCounts
#print axioms Moving.layerWeights
#print axioms Moving.rowLaw
#print axioms Moving.cert
#print axioms Moving.normalized
#print axioms Moving.decode
