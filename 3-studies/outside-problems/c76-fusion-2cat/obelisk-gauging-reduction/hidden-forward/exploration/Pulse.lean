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
instance (p : Bool) (f : Four) : Decidable (cap p f) := by unfold cap; split <;> infer_instance
-- g=i on WX without a turn. h=j on XY, exchanging its two blocks.
-- The last rotation places the returned four blocks in Y X Z W order.
def out (f : Four) : Four := ⟨go 2 f.y,go 2 (go 1 f.x),f.z,go 1 f.w⟩
def phaseBit (f : Four) := (X 1 && (A f.w ^^ A f.x)) ^^
    (X 2 && (A (go 1 f.x) ^^ A f.y))
def allowed (p : Bool) (u v : Tile) :=
  bit u = true ∧ bit v = true ∧ Y v.a = (if p then Y u.a else Y u.b)
instance (p : Bool) (u v : Tile) : Decidable (allowed p u v) := by unfold allowed; infer_instance
theorem closedForm (p q : Bool) (u v : Tile) :
    cap q (out (prep p u v)) ↔ p=q ∧ v=go (if p then 1 else 3) u := by
  have eq (g : Q) (w : Tile) : go g (rev w) = rev (go g w) := rfl
  have k : go 2 (go 3 u) = go 1 u := compose 2 3 u
  have m : go 2 (go 1 (go 3 u)) = u := by
    rw [compose,compose]; exact unitGo u
  cases p <;> cases q <;> simp only [cap,out,prep,eq,revEq,selfRev,Bool.false_eq_true,
    Bool.true_eq_false,ite_true,ite_false,true_and,false_and,iff_false]
  · constructor
    · intro z; exact cancelGo 2 (z.1.trans k.symm)
    · rintro rfl; exact ⟨k,m⟩
  · intro z
    exact (by decide +kernel : (2 : Q) ≠ mul 2 1) ((free _ _ v).mp (z.1.trans (compose 2 1 v)))
  · intro z
    have r := z.2
    have c := z.1
    rw [← r,eq,revEq,compose,compose] at c
    exact (by decide +kernel : mul 2 (mul 2 1) ≠ (1 : Q)) ((free _ _ u).mp c)
  · constructor
    · intro z; exact cancelGo 2 z.1
    · rintro rfl; exact ⟨rfl,rfl⟩

theorem rowPhase (p : Bool) (u : Tile) (e : bit u = true) :
    phaseBit (prep p u (go (if p then 1 else 3) u)) = !p := by
  cases p <;> simp [phaseBit,prep,reverseA,(translated u 3),e,
    show X 1 = true from rfl, show X 2 = false from rfl,show X 3 = true from rfl]
theorem admissible (p : Bool) (u : Tile) :
    allowed p u (go (if p then 1 else 3) u) ↔ bit u = true := by
  cases p <;> simp [allowed,bit,go,yadd,show Y 1 = false from rfl,show Y 3 = true from rfl];
  cases Y u.a <;> cases Y u.b <;> decide +kernel
def sumT (f : Tile → Int) :=
  sumQ fun a => sumQ fun b => f ⟨a,b,false⟩ + f ⟨a,b,true⟩
theorem sumPoint (u : Tile) (z : Int) :
    sumT (fun v => if v = u then z else 0) = z := by
  have point (i : Q) (k : Int) : sumQ (fun j => if j=i then k else 0) = k := by
    have h : ∀ i : Q, sumQ (fun j => if j=i then (1:Int) else 0) = 1 := by decide +kernel
    conv => rhs;  rw [← Int.one_mul k,← h i]
    unfold sumQ
    generalize List.finRange 8 = l
    induction l with
    | nil => simp
    | cons j l ih => simp only [List.map_cons,List.sum_cons,Int.add_mul,ih]; split <;> simp
  have eq : (fun a => sumQ fun b =>
      (if (⟨a,b,false⟩ : Tile) = u then z else 0) +
      (if (⟨a,b,true⟩ : Tile) = u then z else 0)) =
      (fun a => if a=u.a then z else 0) := by
    funext a
    rw [← point u.b (if a=u.a then z else 0)]
    apply congrArg sumQ
    funext b
    rcases u with ⟨i,j,r⟩
    by_cases h : a=i <;> by_cases g : b=j <;> cases r <;> simp [h,g]
  unfold sumT
  rw [eq,point]

def term (t p q : Bool) (u v : Tile) : Int :=
  if allowed p u v ∧ cap q (out (prep p u v)) then sign (t && phaseBit (prep p u v)) else 0
def block (t p q : Bool) := sumT fun u => sumT (term t p q u)
theorem slice (t p q : Bool) (u : Tile) :
    sumT (term t p q u) =
      if p=q ∧ bit u = true then sign (t && !p) else 0 := by
  have r : term t p q u = (fun v =>
      if v=go (if p then 1 else 3) u then
        (if p=q ∧ bit u = true then sign (t && !p) else 0) else 0) := by
    funext v
    rw [term]
    simp only [closedForm]
    by_cases k : v=go (if p then 1 else 3) u
    · subst v
      cases e : bit u
      · simp [admissible,e]
      · simp [admissible,e,rowPhase p u e]
    · simp [k]
  rw [r,sumPoint]
theorem components (t p q : Bool) :
    block t p q = if p=q then 64 * sign (t && !p) else 0 := by
  have r : (fun u => sumT (term t p q u)) =
      (fun u => if p=q ∧ bit u = true then sign (t && !p) else 0) := funext (slice t p q)
  rw [block,r]
  cases t <;> cases p <;> cases q <;> decide +kernel
def fits (s : Four) : Prop :=
  Y s.w.b = Y s.x.a ∧ Y s.x.b = Y s.y.a ∧
  Y s.y.b = Y s.z.a ∧ Y s.z.b = Y s.w.a
def accepts (s : Four) : Prop :=
  fits s ∧ bit s.w = bit s.x ∧ bit s.x = bit s.y ∧ bit s.x = true
theorem seams (p : Bool) (u v : Tile) :
    accepts (prep p u v) ↔ allowed p u v := by
  cases p <;> simp only [accepts,prep,fits,bit,rev,allowed,Bool.false_eq_true,ite_false,ite_true] <;>
    cases Y u.a <;> cases Y u.b <;> cases Y v.a <;> cases Y v.b <;> decide +kernel
end Moving
namespace Bonds
open Moving Cups
open ObeliskV6.Bridges.QuaternionClass (Q mul)
set_option maxHeartbeats 1600000
set_option maxRecDepth 5000

-- Product input (a,a,m) for each U. A hit exchanges the old common
-- label at an R* R bond for a new common label, with weight 1/8.
abbrev Mask := Bool × Bool × Bool × Bool
abbrev Tags := Q × Q × Q × Q
def edge (hit : Bool) (u v : Tile) (a b : Q) : Prop :=
  if hit then a=b ∧ u.b=v.a ∧ u.m=v.m else u.b=a ∧ v.a=b
def history (s : Four) (m : Mask) (a : Tags) : Prop :=
  edge m.1 s.w s.x a.1 a.2.1 ∧ edge m.2.1 s.x s.y a.2.1 a.2.2.1 ∧
  edge m.2.2.1 s.y s.z a.2.2.1 a.2.2.2 ∧ edge m.2.2.2 s.z s.w a.2.2.2 a.1
def alt (p : Bool) : Mask := (p,!p,p,!p)
def odd4 (s : Four) : Prop :=
  s.w.a ≠ s.w.b ∧ s.x.a ≠ s.x.b ∧ s.y.a ≠ s.y.b ∧ s.z.a ≠ s.z.b
def ringState (s : Four) : Prop :=
  s.w.m=s.x.m ∧ s.x.m=s.y.m ∧ s.y.m=s.z.m ∧ s.x.b=s.y.a ∧ s.w.b=s.x.a
def oldTags (s : Four) (p : Bool) : Tags :=
  if p then (s.w.a,s.w.a,s.y.a,s.y.a) else (s.w.b,s.x.a,s.x.a,s.w.b)
theorem alternate (s : Four) (p : Bool) (a : Tags) :
    history s (alt p) a ↔ cap p s ∧ a=oldTags s p := by
  rcases s with ⟨⟨_,_,_⟩,⟨_,_,_⟩,⟨_,_,_⟩,⟨_,_,_⟩⟩
  rcases a with ⟨_,_,_,_⟩
  cases p <;> simp [history,edge,alt,cap,oldTags,Moving.rev] <;> grind
theorem only (s : Four) (m : Mask) (a : Tags) (o : odd4 s) (h : history s m a) :
    m=alt false ∨ m=alt true ∨ ringState s := by
  rcases m with ⟨i,j,k,l⟩
  unfold odd4 at o
  cases i <;> cases j <;> cases k <;> cases l <;>
    simp [history,edge,alt,ringState] at h ⊢ <;> grind
theorem allOdd (s : Four) (h : accepts s) : odd4 s ∧ odd4 (out s) := by
  obtain ⟨⟨i,j,k,l⟩,e,f,r⟩ := h
  have aux (a b : Q) (w : (Y a ^^ Y b) = true) : a ≠ b := by
    rintro rfl; simp at w
  have p : bit s.z = true := by
    simp only [bit] at e f r ⊢
    rw [← k,l]
    rw [i] at e
    rw [j] at r e f
    exact (by decide +kernel : ∀ a b c d : Bool,
       (a ^^ b) = (b ^^ c) → (b ^^ c) = (c ^^ d) → (b ^^ c)=true →
         (d ^^ a)=true) _ _ _ _ e f r
  have tr (g : Q) (u : Tile) : bit (go g u) = bit u := by
    simp only [bit,go,yadd]; cases Y g <;> cases Y u.a <;> cases Y u.b <;> rfl
  have nz (u : Tile) (z : bit u = true) := aux _ _ z
  exact ⟨⟨nz _ (e.trans r),nz _ r,nz _ (f.symm.trans r),nz _ p⟩,
    nz (go 2 s.y) ((tr 2 s.y).trans (f.symm.trans r)),
    nz (go 2 (go 1 s.x)) ((tr 2 (go 1 s.x)).trans ((tr 1 s.x).trans r)),
    nz _ p,nz (go 1 s.w) ((tr 1 s.w).trans (e.trans r))⟩

theorem fault (s : Four) :
    (ringState s → ¬ (ringState (out s) ∨ cap false (out s) ∨ cap true (out s))) ∧
    (ringState (out s) → ¬ (cap false s ∨ cap true s)) := by
  have ne (u v : Q) (e : v=u) (l : mul 2 v = mul 2 (mul 1 u)) : False := by
    subst v
    exact (by decide +kernel : ∀ u : Q, mul 2 u ≠ mul 2 (mul 1 u)) u l
  have nt : ∀ b : Bool, (!b) ≠ b := by decide +kernel
  simp only [ringState,out,cap,go,Moving.rev,Bool.false_eq_true,ite_true,
    ite_false,show Y 1=false from rfl,show Y 2=true from rfl,Bool.false_xor,Bool.true_xor]
  constructor
  · rintro ⟨a,b,c,d,_⟩ (h|h|h)
    · exact nt _ (h.2.1.trans (b.trans c).symm)
    · exact nt _ ((congrArg Tile.m h.1).trans (a.trans b))
    · exact ne s.x.b s.y.a d.symm (congrArg Tile.a h.1)
  · rintro ⟨_,b,c,_,d⟩ (h|h)
    · exact ne s.x.a s.y.b (congrArg Tile.a h.2).symm d
    · have j := congrArg Tile.m h.1
      exact nt _ (b.trans (c.trans j))
theorem filter (s : Four) (h : accepts s) (m n : Mask) (u v : Tags) :
    history s m u ∧ history (out s) n v ↔
    ∃ p q, m=alt p ∧ n=alt q ∧ cap p s ∧ cap q (out s) ∧
        u=oldTags s p ∧ v=oldTags (out s) q := by
  constructor
  · rintro ⟨i,j⟩
    have a := only _ _ _ (allOdd s h).1 i
    have b := only _ _ _ (allOdd s h).2 j
    have f (r : Four) (l : Mask) (z : Tags) (k : history r l z)
        (e : l=alt false ∨ l=alt true ∨ ringState r) :
        (∃ p, l=alt p ∧ cap p r ∧ z=oldTags r p) ∨ ringState r := by
      rcases e with rfl|rfl|g
      · exact Or.inl ⟨false,rfl,(alternate _ _ _).mp k⟩
      · exact Or.inl ⟨true,rfl,(alternate _ _ _).mp k⟩
      · exact Or.inr g
    rcases f _ _ _ i a with ⟨p,l,x,r⟩|e <;> rcases f _ _ _ j b with ⟨q,k,y,t⟩|d
    · exact ⟨p,q,l,k,x,y,r,t⟩
    · cases p
      · exact ((fault s).2 d (Or.inl x)).elim
      · exact ((fault s).2 d (Or.inr x)).elim
    · cases q
      · exact ((fault s).1 e (Or.inr (Or.inl y))).elim
      · exact ((fault s).1 e (Or.inr (Or.inr y))).elim
    · exact ((fault s).1 e (Or.inl d)).elim
  · rintro ⟨p,q,rfl,rfl,a,b,rfl,rfl⟩
    exact ⟨(alternate _ _ _).mpr ⟨a,rfl⟩,(alternate _ _ _).mpr ⟨b,rfl⟩⟩
end Bonds
namespace Pulse
open Moving Cups
set_option maxHeartbeats 10000000
set_option maxRecDepth 10000
abbrev G := Int × Int
def gm (u v : G) : G := (u.1*v.1-u.2*v.2,u.1*v.2+u.2*v.1)
def step (u : G) : G := (-u.2,u.1)
def pulse (n : Nat) : G := Nat.rec (motive := fun _ => G) (1,0) (fun _ v => step v) n
def delta (k : Fin 4) : G := ((pulse k.val).1 - 1,(pulse k.val).2)
theorem period (k : Nat) : pulse (k+4) = pulse k := by
  change step (step (step (step (pulse k)))) = pulse k
  simp [step]
abbrev Bank := Fin 4 × Fin 4 × Fin 4 × Fin 4
abbrev Row := Nat × G
def bank (v : Bank) : Row :=
  (v.1.val+v.2.1.val+v.2.2.1.val+v.2.2.2.val,
   gm (gm (delta v.1) (delta v.2.1)) (gm (delta v.2.2.1) (delta v.2.2.2)))
def rows : List Row :=
  [(0,0,0),(1,0,0),(2,0,0),(3,0,0),(4,0,0),(5,0,0),(6,0,0),(7,0,0),(8,0,0),(9,0,0),
   (4,-4,0),(5,-4,-4),(6,0,-8),(6,0,-4),(7,4,-4),(7,8,-8),(8,4,0),(8,8,0),
   (8,16,0),(9,4,4),(9,8,8),(10,0,4),(10,0,8),(11,-4,4),(12,-4,0)]
theorem covers (v : Bank) : bank v ∈ rows := by
  exact (by decide +kernel : ∀ a b c d : Fin 4, bank (a,b,c,d) ∈ rows) v.1 v.2.1 v.2.2.1 v.2.2.2
def norm (u : G) : Int := u.1*u.1 + u.2*u.2
def score (t : Bool) (d n : Row) : Int :=
  norm (d.2.1 + sign t * n.2.1,d.2.2 + sign t * n.2.2)
-- Signed amplitudes from the two surviving masks. p=true is D.
def raw (t : Bool) (d n : Row) : Int :=
  norm (block t true true * d.2.1 + block t false false * n.2.1,
        block t true true * d.2.2 + block t false false * n.2.2)
theorem contraction (t : Bool) (d n : Row) :
    raw t d n = 4096 * score t d n := by
  simp only [raw,components,score,norm]
  cases t <;> simp [sign] <;> ring
def bounds (d n : Row) : Prop :=
  (score false d n = 0 → 0 < score true d n →
    12 ≤ d.1+n.1 ∧ score true d n ≤ 256) ∧
  (score true d n = 0 → 0 < score false d n →
    8 ≤ d.1+n.1 ∧ score false d n ≤ 1024)
instance (d n : Row) : Decidable (bounds d n) := by unfold bounds; infer_instance
theorem minimum (d n : Bank) : bounds (bank d) (bank n) := by
  have h : ∀ u ∈ rows, ∀ v ∈ rows, bounds u v := by decide +kernel
  exact h _ (covers d) _ (covers n)
def plans (s : Bool) : Bank × Bank :=
  if s then ((1,1,2,2),(3,3,2,2)) else ((2,2,2,2),(2,2,2,2))
def click (t s : Bool) := score t (bank (plans s).1) (bank (plans s).2)
theorem witnesses :
  (let a := bank (1,1,1,1)
   let b := bank (3,3,1,1)
   a.1+b.1=12 ∧ score false a b = 0 ∧ score true a b = 64 ∧
   a.1+a.1=8 ∧ score false a a = 64 ∧ score true a a = 0) ∧
  (∀ t s, click t s = if t=s then (if t then 256 else 1024) else 0) ∧
  ((4*8192*8^4:Nat)^2 = 4096*2^42) := by decide +kernel
abbrev Cert := {p : Bool × Bool // 0 < click p.1 p.2}
def record (p : Cert) := p.val.2
def world (p : Cert) := p.val.1
theorem sound (p : Cert) : record p = world p := by
  obtain ⟨⟨t,s⟩,h⟩ := p
  change s=t
  change 0 < click t s at h
  cases t <;> cases s <;> rw [witnesses.2.1] at h <;> simp_all
theorem recover :
    ∃ f : {b // ∃ p, record p=b} → Bool, ∀ p, f ⟨record p,p,rfl⟩ = world p := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro u v h
  exact (sound u).symm.trans (h.trans (sound v))
end Pulse

namespace Erased
-- S is a public setting, including any classical random seed and past data.
-- A finite observed word lists settings and their click bits.
variable {S : Type}
def live (ok : Bool → S → Bool → Prop) (t : Bool) (w : List (S × Bool)) :=
  ∀ a ∈ w, ok t a.1 a.2
theorem shared (ok : Bool → S → Bool → Prop)
    (same : ∀ s b, ok false s b ↔ ok true s b) (w : List (S × Bool)) :
    live ok false w ↔ live ok true w := by
  constructor
  · intro h a ha; exact (same _ _).mp (h a ha)
  · intro h a ha; exact (same _ _).mpr (h a ha)
-- An adaptive stopping policy can mark any subset of transcripts as terminal.
-- Soundness on positive-probability words forces every terminal word to be unreachable.
theorem noStop (ok : Bool → S → Bool → Prop)
    (same : ∀ s b, ok false s b ↔ ok true s b)
    (answer : List (S × Bool) → Option Bool)
    (correct : ∀ w t r, live ok t w → answer w = some r → r=t)
    (w : List (S × Bool)) (t r : Bool) (h : live ok t w) :
    answer w ≠ some r := by
  intro e
  have k : live ok false w ∧ live ok true w := by
    cases t
    · exact ⟨h,(shared ok same w).mp h⟩
    · exact ⟨(shared ok same w).mpr h,h⟩
  exact Bool.false_ne_true ((correct w false r k.1 e).symm.trans (correct w true r k.2 e))
end Erased
namespace Hidden
open Moving Cups
open ObeliskV6.Bridges.QuaternionClass (Q mul)
set_option maxHeartbeats 5000000
set_option maxRecDepth 8000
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
theorem branchTag (p : Bool) (u : Tile) (e : bit u=true) :
    mask (prep p u (go (if p then 1 else 3) u)) = p := by
  cases p <;> simp [mask,tag,zz,first,last,prep,rev,go,yadd,
    show Y 1 = false from rfl,show Y 3 = true from rfl] <;>
    unfold bit at e <;> cases ha : Y u.a <;> cases hb : Y u.b <;> cases hm : u.m <;> simp_all
-- Marker basis |a,ga> on the even wire sector. On a normalized
-- even maximally entangled state the reflection sends the matched
-- component entirely to the odd sector. Column check on both sites.
def inSite (s : Bool) (a : Q) := if Y a = s then (1:Int) else 0
def equal (u v : Q) := if u=v then (1:Int) else 0
def contracted (s : Bool) (g : Q) :=
  sumQ fun a => inSite s a * equal (mul g a) a
theorem traceMarker : ∀ s g, contracted s g = if g=0 then 4 else 0 := by decide +kernel
theorem evenColumn (s : Bool) (g a b : Q) :
    4 * equal (mul g a) b - contracted s g * equal a b =
      if g=0 then 0 else 4 * equal (mul g a) b := by
  rw [traceMarker]
  by_cases h : g=0
  · subst g
    rw [show mul 0 a=a from (by decide +kernel : ∀ x : Q, mul 0 x=x) a]
    simp
  · simp [h]
-- The invariant mixed gate acts as a central translation on the
-- marker leg when its offset is 0 and the adjacent W is odd.
def mixed (e f : Bool) (a b : Q) :=
  (if f then mul 4 a else a, if e then mul 4 b else b)
theorem central (a b : Q) : mixed false true a b = (mul 4 a,b) := rfl
def survive (g : Q) : Bool := !(g==0) && !(mul 4 g == 0)
theorem selection : ∀ g : Q, Y g=false → survive g = X g := by decide +kernel
def close (g k : Q) := survive g && (mul k (mul 4 g) == 0)
theorem reset : ∀ g k : Q, Y g=false →
    close g k = (X g && (k==g)) := by decide +kernel
theorem noLabel : ∀ g k : Q, Y g=false → Y k=false →
    close g k = true → X g=true ∧ g=k := by decide +kernel
-- The new elementary column has no twist even at a charged draw.
theorem noSign (t : Bool) (g a : Q) : phase t false g a = false := by simp [phase]
-- Signed component from the checked four-tile (i,j) branch.
def combined (t setting : Bool) :=
    sign setting * block t true true + block t false false
theorem cancellation (t setting : Bool) :
    combined t setting = if t=setting then 128 * sign t else 0 := by
  simp only [combined,components]
  cases t <;> cases setting <;> decide +kernel

-- Grouped raw amplitudes. The independent integer contraction checks all
-- 16 input rows below, in units of 2^22 before 2^39 normalization.
def base (g : Q) : Int := if g=0 then 15 else 1
def amp (t s : Bool) (g : Q) :=
    base g * (sign s + sign (t && X g))
def score (t s : Bool) (g : Q) := (amp t s g)^2
def four (f : Q → Int) := f 0 + f 1 + f 4 + f 5
def three (t : Bool) (g k : Q) :=
    if close g k then score t false g else 0
def weighted (t s : Bool) :=
    if s then 16 * 4 * four (score t true)
    else 4 * four (fun g => four (three t g))
theorem weights : ∀ t s, weighted t s =
    if t=s then (if t then 512 else 32) else 0 := by decide +kernel
theorem units :
    (4*8192*8^8:Nat) = 2^39 ∧
    (16*2^34:Nat) = 32*2^33 ∧
    (16*2^34:Nat) = 512*2^29 ∧
    (9126805504:Nat) = 2^29+2^33 := by decide +kernel
abbrev Hit := {p : Bool × Bool // 0 < weighted p.1 p.2}
def bitRead (p : Hit) := p.val.2
def bulk (p : Hit) := p.val.1
theorem decodes :
    ∃ f : {b // ∃ p, bitRead p=b} → Bool, ∀ p, f ⟨bitRead p,p,rfl⟩ = bulk p := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  have same (p : Hit) : bulk p=bitRead p := by
    obtain ⟨⟨t,s⟩,h⟩ := p
    change 0 < weighted t s at h
    change t=s
    rw [weights] at h
    split at h
    · assumption
    · contradiction
  intro u v h
  rw [same u,same v,h]
end Hidden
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
#print axioms Moving.closedForm
#print axioms Moving.rowPhase
#print axioms Moving.admissible
#print axioms Moving.sumPoint
#print axioms Moving.slice
#print axioms Moving.components
#print axioms Moving.seams
#print axioms Bonds.alternate
#print axioms Bonds.only
#print axioms Bonds.allOdd
#print axioms Bonds.fault
#print axioms Bonds.filter
#print axioms Pulse.period
#print axioms Pulse.covers
#print axioms Pulse.contraction
#print axioms Pulse.minimum
#print axioms Pulse.witnesses
#print axioms Pulse.sound
#print axioms Pulse.recover
#print axioms Erased.shared
#print axioms Erased.noStop
#print axioms Hidden.filterMeter
#print axioms Hidden.oddTag
#print axioms Hidden.branchTag
#print axioms Hidden.traceMarker
#print axioms Hidden.evenColumn
#print axioms Hidden.central
#print axioms Hidden.selection
#print axioms Hidden.reset
#print axioms Hidden.noLabel
#print axioms Hidden.noSign
#print axioms Hidden.cancellation
#print axioms Hidden.weights
#print axioms Hidden.units
#print axioms Hidden.decodes
