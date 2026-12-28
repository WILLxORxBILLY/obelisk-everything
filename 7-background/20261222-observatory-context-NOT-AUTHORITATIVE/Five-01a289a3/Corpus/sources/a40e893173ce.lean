import Obelisk.Readings.ClosureMemory
import ObeliskV6.Bridges.GluingRecovery

/-!
# Endomorphism transport on the two cosets of an order-four axis

**Stated choice.** Use rank-one rational phases in quarter turns modulo
four, a central crossing with odd extra bit, one of the four graph embeddings,
and any of the three order-four axes. The bulk is trivial on both specified
boundaries. The table compares composition modulo changes of local phase
for every rational decoration satisfying the boundary equation.
-/
namespace ObeliskV6.Bridges.CosetTransport
open Obelisk.Readings.ClosureMemory
open ObeliskV6.Bridges.GluingRecovery
open ObeliskV6.Bridges.QuaternionFourClass
open ObeliskV6.Bridges.QuaternionClass (Q mul x y c3 δ2 one)

abbrev I := Fin 3
def masks : List Nat :=
  [12001805968273350656, 16341933829504671744, 4919281871831433216, 7656741950394507264, 13021257601201471488, 16066304633187901440, 14757395255531667456, 6232694844820070400, 11147031660814966784, 11980197591529332736, 2212618497022230528, 13328116058169581568, 0, 18218274741891407872, 18218274741891407872, 11980197591529332736, 16312210021491449856, 4909674194910314496, 57646075216920576, 18194255456558948352, 18208675874954846208, 7656741950394507264, 5215340536865529856, 2459715995909488640, 7678350324856823808, 12978923767932125184, 16037490443346288640]
def maskAt (i j k : I) := masks[9*i.val + 3*j.val + k.val]!
def routeBit (M : Nat) (p q : Q) := (M >>> (8*p.val + q.val)) % 2

set_option maxHeartbeats 50000000
set_option maxRecDepth 12000

def rot (a : I) (g : Q) : Q :=
  if g.val%4 = 0 then g else
    ⟨(4*(g.val/4)+1+(g.val%4-1+a.val)%3)%8,Nat.mod_lt _ (by decide)⟩

theorem axes : (∀ a g h, rot a (mul g h) = mul (rot a g) (rot a h)) ∧
    (∀ a g h, rot a g = rot a h → g = h) ∧
    rot 0 1 = 1 ∧ rot 1 1 = 2 ∧ rot 2 1 = 3 := by decide +kernel

def site (s : Bool) (g : Q) := s ^^ (y g == 1)
def sec (s : Bool) : Q := if s then 2 else 0
def powI (n : Fin 4) : Q := if n = 0 then 0 else if n = 1 then 1 else if n = 2 then 4 else 5
def localI (s : Bool) (g : Q) : Fin 4 :=
  let v := mul (mul (if site s g then 6 else 0) g) (sec s)
  ⟨(2*(v.val/4)+x v)%4,Nat.mod_lt _ (by decide)⟩
theorem cosets : (∀ s g, mul g (sec s) = mul (sec (site s g)) (powI (localI s g))) ∧
    (∀ s a b, site (site s b) a = site s (mul a b)) ∧
    (∀ g, site false g = false ↔ ∃ n, g = powI n) := by decide +kernel

def bulk (t : Bool) := if t then twist else zero
def alpha (t : Bool) (l : I) (a b c : Q) :=
  if t then c3 (rot l a) (rot l b) (rot l c) else 0
theorem wall_input (t : Bool) (l : I) (d : G) (hd : Central d)
    (odd : aa d = 1) (i : Fin 4) (a b c : Q) :
    -4 * slide (bulk t) d i (rot l a) (rot l b) (rot l c) = 2 * (alpha t l a b c : Rat) := by
  cases t
  · simp [bulk,zero,slide,alpha]; grind
  · simp only [bulk,ite_true,response d hd i,odd,alpha,beta]
    unfold ObeliskV6.Bridges.QuaternionClass.half
    grind

-- The second summand changes only the common gauge, on both sites.
def common (l : I) (a b : Q) : Nat :=
  routeBit (if l = 0 then 0 else if l = 1 then maskAt 0 0 2 else maskAt 2 2 1) a b
def B (t : Bool) (l : I) (s : Bool) (a b : Q) : Nat :=
  if t then 2*((s.toNat*x a*x b + common l a b)%2) else 0

-- Groupoid differential dB = 2 alpha modulo four.
theorem decoration : ∀ l s a b c,
    (B true l s b c + B true l s a (mul b c))%4 =
    (B true l s (mul a b) c + B true l (site s c) a b + 2*alpha true l a b c)%4 := by
  decide +kernel

def factor (t e : Bool) (a b : Q) : Nat := 2*t.toNat*e.toNat*x a*x b
theorem multiplier : ∀ t l s e a b,
    B t l (s ^^ e) a b %4 = (B t l s a b + factor t e a b)%4 := by decide +kernel

def phase (t : Bool) (a : E) (s : Bool) (g : Q) : Nat :=
  t.toNat*(shift a).toNat*x g + a.val%4 * (localI s g).val
theorem solves : ∀ t a s g h,
    (phase t a (site s h) g + phase t a s h)%4 =
    (phase t a s (mul g h) + factor t (shift a) g h)%4 := by decide +kernel

theorem loop_product : ∀ t a b,
    shift (prod t a b) = (shift a ^^ shift b) ∧
    (phase t a false 1 + phase t b (shift a) 1)%4 =
      phase t (prod t a b) false 1 %4 := by decide +kernel

set_option maxHeartbeats 9000000
abbrev T := Bool → Q → Rat
def Eq4 (p q : Rat) := ∃ n : Int, p - q = 4*n
def Valid (t e : Bool) (u : T) := ∀ s g h,
  Eq4 (u (site s h) g + u s h) (u s (mul g h) + factor t e g h)
def Gauge (u v : T) := ∃ k : Bool → Rat, ∀ s g,
  Eq4 (u s g - v s g) (k (site s g) - k s)
def canon (t : Bool) (a : E) : T := fun s g => phase t a s g
def composeT (e : Bool) (u v : T) : T := fun s g => u s g + v (s ^^ e) g

theorem fromNat (a b : Nat) (h : a%4 = b%4) : Eq4 a b := by
  have e : (a : Int) - b = 4*((a/4 : Nat) - ((b/4 : Nat) : Int)) := by omega
  refine ⟨(a/4 : Nat) - ((b/4 : Nat) : Int),?_⟩
  have r := congrArg (fun i : Int => (i : Rat)) e
  push_cast at *
  exact r

theorem canonical (t : Bool) (a : E) : Valid t (shift a) (canon t a) := by
  intro s g h
  have r := fromNat _ _ (solves t a s g h)
  push_cast at r
  exact r

theorem diff {t e : Bool} {u v : T} (p : Valid t e u) (q : Valid t e v) :
    Valid false false (fun s g => u s g - v s g) := by
  intro s g h
  obtain ⟨m,hm⟩ := p s g h
  obtain ⟨n,hn⟩ := q s g h
  refine ⟨m-n,?_⟩
  rw [show factor false false g h = 0 by simp [factor]]
  push_cast; grind

theorem loop_zero {w : T} (p : Valid false false w) (g h : Q) :
    Eq4 (w false (mul g h)) (w (site false h) g + w false h) := by
  obtain ⟨n,hn⟩ := p false g h
  rw [show factor false false g h = 0 by simp [factor]] at hn
  refine ⟨-n,?_⟩
  push_cast at *; grind

theorem powers {w : T} (p : Valid false false w) :
    Eq4 (w false 0) 0 ∧ Eq4 (w false 4) (2*w false 1) ∧
    Eq4 (w false 5) (3*w false 1) ∧ ∃ k : Int, w false 1 = k := by
  obtain ⟨m,hm⟩ := loop_zero p 0 0
  obtain ⟨n,hn⟩ := loop_zero p 1 1
  obtain ⟨r,hr⟩ := loop_zero p 1 4
  obtain ⟨s,hs⟩ := loop_zero p 1 5
  change w false 0 - (w false 0 + w false 0) = 4*m at hm
  change w false 4 - (w false 1 + w false 1) = 4*n at hn
  change w false 5 - (w false 1 + w false 4) = 4*r at hr
  change w false 0 - (w false 1 + w false 5) = 4*s at hs
  refine ⟨⟨-m,?_⟩,⟨n,?_⟩,⟨r+n,?_⟩,-m-s-r-n,?_⟩ <;> push_cast <;> grind

theorem gauge_iff {t e : Bool} {u v : T} (p : Valid t e u) (q : Valid t e v) :
    Gauge u v ↔ Eq4 (u false 1) (v false 1) := by
  constructor
  · rintro ⟨k,h⟩
    obtain ⟨m,hm⟩ := h false 1
    rw [show site false 1 = false by rfl] at hm
    exact ⟨m,by grind⟩
  · rintro ⟨n,hn⟩
    let w : T := fun s g => u s g - v s g
    have pw : Valid false false w := diff p q
    change w false 1 = 4*n at hn
    have loops (i : Fin 4) : Eq4 (w false (powI i)) 0 := by
      obtain ⟨h0,⟨b,hb⟩,⟨c,hc⟩,_⟩ := powers pw
      match i with
      | 0 => exact h0
      | 1 => exact ⟨n,by change w false 1 - 0 = 4*n; grind⟩
      | 2 => exact ⟨b+2*n,by rw [show powI 2 = 4 by rfl]; push_cast; grind⟩
      | 3 => exact ⟨c+3*n,by rw [show powI 3 = 5 by rfl]; push_cast; grind⟩
    refine ⟨fun s => w false (sec s),fun s g => ?_⟩
    obtain ⟨a,ha⟩ := loop_zero pw g (sec s)
    obtain ⟨b,hb⟩ := loop_zero pw (sec (site s g)) (powI (localI s g))
    obtain ⟨c,hc⟩ := loops (localI s g)
    rw [cosets.1,show site false (sec s) = s by cases s <;> rfl] at ha
    rw [(cosets.2.2 _).mpr ⟨_,rfl⟩] at hb
    refine ⟨b+c-a,?_⟩
    change w s g - _ = _
    push_cast; grind

set_option maxHeartbeats 9000000

theorem support (p : Bool → Bool) (equiv : ∀ s g, p (site s g) = site (p s) g) :
    ∀ s, p s = (s ^^ p false) := by
  intro s
  have h := equiv false (sec s)
  cases s
  · simp
  · change p true = (p false ^^ true) at h
    simpa only [Bool.xor_comm] using h

theorem mul_valid {t e f : Bool} {u v : T} (p : Valid t e u) (q : Valid t f v) :
    Valid t (e ^^ f) (composeT e u v) := by
  intro s g h
  obtain ⟨m,hm⟩ := p s g h
  obtain ⟨n,hn⟩ := q (s ^^ e) g h
  have k : ∀ t e f a b, (factor t e a b + factor t f a b)%4 = factor t (e ^^ f) a b%4 := by decide
  obtain ⟨r,hr⟩ := fromNat _ _ (k t e f g h)
  refine ⟨m+n+r,?_⟩
  unfold composeT
  rw [show (site s h ^^ e) = site (s ^^ e) h by
    unfold site; simp only [Bool.xor_assoc,Bool.xor_comm (ObeliskV6.Bridges.QuaternionClass.y h == 1) e]]
  push_cast at *; grind

def Represents (t : Bool) (e : Bool) (u : T) (a : E) :=
  shift a = e ∧ Gauge u (canon t a)

theorem complete {t e : Bool} {u : T} (p : Valid t e u) : ∃ a, Represents t e u a := by
  let b : E := if e then 4 else 0
  have hb : shift b = e := by cases e <;> rfl
  have q := canonical t b
  rw [hb] at q
  obtain ⟨k,hk⟩ := (powers (diff p q)).2.2.2
  change u false 1 - canon t b false 1 = (k : Rat) at hk
  let r : Fin 4 := ⟨(k%4).toNat,by omega⟩
  have small : b.val ≤ 4 := by unfold b; split <;> decide
  let a : E := ⟨b.val + r.val,by omega⟩
  have he : shift a = e ∧ phase t a false 1 = phase t b false 1 + r.val := by
    have law : ∀ t e (r : Fin 4), ∀ a b : E, b = (if e then 4 else 0) →
        a.val = b.val + r.val → shift a = e ∧ phase t a false 1 = phase t b false 1 + r.val :=
      by decide +kernel
    exact law t e r a b rfl rfl
  have qa := canonical t a
  rw [he.1] at qa
  refine ⟨a,he.1,(gauge_iff p qa).mpr ⟨k/4,?_⟩⟩
  have ar : k = (r.val : Int) + 4*(k/4) := by unfold r; simp; omega
  have eq := congrArg (fun z : Int => (z : Rat)) ar
  unfold canon at *
  rw [he.2]; push_cast at *; grind

theorem unique {t e : Bool} {u : T} (p : Valid t e u) (a b : E)
    (ha : Represents t e u a) (hb : Represents t e u b) : a = b := by
  have qa := canonical t a
  have qb := canonical t b
  rw [ha.1] at qa; rw [hb.1] at qb
  obtain ⟨m,hm⟩ := (gauge_iff p qa).mp ha.2
  obtain ⟨n,hn⟩ := (gauge_iff p qb).mp hb.2
  have eq : ((phase t a false 1 : Int) : Rat) - ((phase t b false 1 : Int) : Rat) =
      ((4*(n-m) : Int) : Rat) := by unfold canon at *; push_cast; grind
  have k : (phase t a false 1 : Int) - phase t b false 1 = 4*(n-m) := by
    have e : (((phase t a false 1 : Int) - phase t b false 1 : Int) : Rat) = ((4*(n-m) : Int) : Rat) := by push_cast at *; exact eq
    exact congrArg Rat.num e
  have inj : ∀ t a b, shift a = shift b →
      phase t a false 1 %4 = phase t b false 1 %4 → a = b := by decide +kernel
  exact inj t a b (ha.1.trans hb.1.symm) (by omega)

theorem multiply {t : Bool} (a b : E) {u v : T}
    (p : Valid t (shift a) u) (q : Valid t (shift b) v)
    (hu : Gauge u (canon t a)) (hv : Gauge v (canon t b)) :
    Represents t (shift a ^^ shift b) (composeT (shift a) u v) (prod t a b) := by
  obtain ⟨k,hk⟩ := hu
  obtain ⟨l,hl⟩ := hv
  obtain ⟨m,hm⟩ := hk false 1
  obtain ⟨n,hn⟩ := hl (shift a) 1
  have loop : ∀ s, site s 1 = s := by decide
  rw [loop] at hm hn
  obtain ⟨he,h⟩ := loop_product t a b
  obtain ⟨r,hr⟩ := fromNat _ _ h
  have qc := canonical t (prod t a b)
  rw [he] at qc
  refine ⟨he,(gauge_iff (mul_valid p q) qc).mpr ⟨m+n+r,?_⟩⟩
  unfold composeT
  rw [Bool.false_xor]
  unfold canon at hm hn ⊢
  push_cast at *; grind

set_option maxHeartbeats 10000000
set_option maxRecDepth 8000
abbrev Law := E → E → E

-- Normal coordinates r^i m^e. Left and right multiplication by rotations
-- specify inversion and the normal forms. The odd-odd block is unknown.
def Extension (op : Law) :=
  (∀ a b c, op (op a b) c = op a (op b c)) ∧
  (∀ a b : E, a.val < 4 ∨ b.val < 4 → op a b = D a b) ∧ (op 4 4).val < 4

theorem examples (t : Bool) : Extension (prod t) := by
  refine ⟨assoc t,?_⟩
  cases t <;> decide +kernel

theorem rigidity (op : Law) (h : Extension op) : op = D ∨ op = H := by
  obtain ⟨as,known,even⟩ := h
  have mid := as 4 4 4
  rw [known _ _ (Or.inl even),known 4 _ (Or.inr even)] at mid
  have choice : op 4 4 = 0 ∨ op 4 4 = 2 :=
    (by decide : ∀ k : E, k.val < 4 → D k 4 = D 4 k → k = 0 ∨ k = 2) _ even mid
  have force (t : Bool) (sq : op 4 4 = prod t 4 4) : op = prod t := by
    have fixed (a b : E) (e : a.val < 4 ∨ b.val < 4) : op a b = prod t a b :=
      (known a b e).trans ((examples t).2.1 a b e).symm
    have form : ∀ a : E, ¬ a.val < 4 → ∃ i : E, i.val < 4 ∧ D i 4 = a := by decide
    have last (a : E) : op a 4 = prod t a 4 := by
      by_cases e : a.val < 4
      · exact fixed _ _ (.inl e)
      obtain ⟨i,hi,rfl⟩ := form a e
      rw [← known i 4 (.inl hi),as,sq,fixed i _ (.inl hi),fixed i 4 (.inl hi),assoc]
    funext a b
    by_cases e : b.val < 4
    · exact fixed _ _ (.inr e)
    obtain ⟨i,hi,rfl⟩ := form b e
    rw [← known i 4 (.inl hi),← as,last,fixed a i (.inr hi),fixed i 4 (.inl hi),assoc]
  exact choice.imp (force false) (force true)

def toQ (a : E) := mul (powI ⟨a.val%4,by omega⟩) (sec (shift a))
theorem quaternion :
    (∀ a b, toQ (H a b) = mul (toQ a) (toQ b)) ∧
    (∀ a b, toQ a = toQ b → a = b) ∧ (∀ q, ∃ a, toQ a = q) := by decide +kernel

-- Any homomorphism of the original operations into H loses the sign.
theorem sign_lost (f : E → E) (hom : ∀ a b, f (D a b) = H (f a) (f b)) :
    f 2 = f 0 := by
  have unit : f 0 = 0 := (by decide : ∀ a, a = H a a → a = 0) _ (hom 0 0)
  have p : H (f 4) (f 4) = 0 := (hom 4 4).symm.trans unit
  have q : H (f 7) (f 7) = 0 := (hom 7 7).symm.trans unit
  change f (D (D 4 7) (D 4 7)) = f 0
  rw [hom,hom,unit]
  exact (by decide : ∀ a b, H a a = 0 → H b b = 0 → H (H a b) (H a b) = 0) _ _ p q

def Cycles (op : Law) := ∃ f : E → E, (∀ a b, f (op a b) = op (f a) (f b)) ∧
  (∀ a b, f a = f b → a = b) ∧ (∀ a, f (f (f a)) = a) ∧
  ∀ a, a ≠ 0 → a ≠ 2 → f a ≠ a ∧ f a ≠ op 2 a

def cycleMap (a : E) : E := [0,4,2,6,5,1,7,3][a.val]!
theorem cycles_H : Cycles H := by
  exact ⟨cycleMap,by decide +kernel⟩

theorem no_cycles_D : ¬ Cycles D := by
  rintro ⟨f,hom,inj,_,p⟩
  have u : f 0 = 0 := (by decide : ∀ a, a = D a a → a = 0) _ (hom 0 0)
  have ne : D (f 1) (f 1) ≠ 0 := by
    rw [← hom,← u]
    exact fun e => (by decide : D 1 1 ≠ 0) (inj _ _ e)
  obtain ⟨l,r⟩ := p 1 (by decide) (by decide)
  exact ne ((by decide : ∀ a, a ≠ 1 → a ≠ D 2 1 → D a a = 0) _ l r)

theorem selection (op : Law) (h : Extension op) : Cycles op ↔ op = H := by
  constructor
  · intro c; exact (rigidity op h).resolve_left (fun e => no_cycles_D (e ▸ c))
  · rintro rfl; exact cycles_H

set_option maxHeartbeats 12000000
set_option maxRecDepth 8000
abbrev Dec := Bool → Q → Q → Rat
def Closed (C : Dec) := ∀ s a b c,
  Eq4 (C s b c + C s a (mul b c)) (C s (mul a b) c + C (site s c) a b)
def Split (C : Dec) (u : T) := ∀ s g h,
  Eq4 (u (site s h) g + u s h) (u s (mul g h) + C s g h)

theorem cyclic (C : Dec) (hc : Closed C) :
    ∃ l : Fin 4 → Rat, ∀ i j, Eq4 (l i + l j) (l (i+j) + C false (powI i) (powI j)) := by
  let v := (C false 0 1 + C false 1 1 + C false 4 1 + C false 5 1)/4
  let l : Fin 4 → Rat := fun i => if i = 0 then C false 0 1 else if i = 1 then v
    else if i = 2 then 2*v - C false 1 1 else 3*v - C false 1 1 - C false 4 1
  have step (i : Fin 4) : l i + l 1 = l (i+1) + C false (powI i) 1 := by
    match i with
    | 0 => change C false 0 1 + v = v + C false 0 1; grind
    | 1 => change v + v = 2*v - C false 1 1 + C false 1 1; grind
    | 2 => change 2*v - C false 1 1 + v = 3*v - C false 1 1 - C false 4 1 + C false 4 1; grind
    | 3 => change 3*v - C false 1 1 - C false 4 1 + v = C false 0 1 + C false 5 1
           unfold v; grind
  have add : ∀ i j, mul (powI i) (powI j) = powI (i+j) := by decide
  refine ⟨l,fun i => ?_⟩
  let P (j : Fin 4) := Eq4 (l i + l j) (l (i+j) + C false (powI i) (powI j))
  have start : P 1 := ⟨0,by rw [step]; change _ + C false _ 1 - (_ + C false _ 1) = _; grind⟩
  have next (j : Fin 4) (h : P j) : P (j+1) := by
    obtain ⟨n,hn⟩ := h
    obtain ⟨m,hm⟩ := hc false (powI i) (powI j) (powI 1)
    rw [add,add,show site false (powI 1) = false by rfl,show powI 1 = 1 by rfl] at hm
    have r := step j
    have s := step (i+j)
    refine ⟨n-m,?_⟩
    rw [← (by decide : ∀ a b : Fin 4, a+b+1 = a+(b+1)) i j]
    push_cast; grind
  have h2 : P 2 := next 1 start
  have h3 : P 3 := next 2 h2
  intro j
  match j with
  | 0 => exact next 3 h3
  | 1 => exact start
  | 2 => exact h2
  | 3 => exact h3

theorem splitting (C : Dec) (hc : Closed C) : ∃ u, Split C u := by
  obtain ⟨l,hl⟩ := cyclic C hc
  refine ⟨fun s g => C false g (sec s) - C false (sec (site s g)) (powI (localI s g)) +
    l (localI s g),fun s g h => ?_⟩
  let i := localI (site s h) g
  let j := localI s h
  let d := site s (mul g h)
  have add : ∀ i j, mul (powI i) (powI j) = powI (i+j) := by decide
  have loc : ∀ s g h, localI s (mul g h) = localI (site s h) g + localI s h := by decide +kernel
  obtain ⟨a,ha⟩ := hc false g h (sec s)
  obtain ⟨b,hb⟩ := hc false g (sec (site s h)) (powI j)
  obtain ⟨c,hh⟩ := hc false (sec d) (powI i) (powI j)
  obtain ⟨n,hn⟩ := hl i j
  have fs : site false (powI j) = false := (cosets.2.2 _).mpr ⟨_,rfl⟩
  rw [show site false (sec s) = s by cases s <;> rfl,cosets.1] at ha
  rw [fs,cosets.1 (site s h) g,cosets.2.1] at hb
  rw [fs,add] at hh
  refine ⟨a-b+c+n,?_⟩
  simp only [cosets.2.1,loc]
  unfold i j d at *
  push_cast; grind

set_option maxHeartbeats 12000000

def Decorates (f : Bulk) (d : G) (i : Fin 4) (l : I) (A : Dec) := ∀ s a b c,
  Eq4 (A s b c + A s a (mul b c))
    (A s (mul a b) c + A (site s c) a b - 4*slide f d i (rot l a) (rot l b) (rot l c))
def delta (A : Dec) (e : Bool) : Dec := fun s a b => A (s ^^ e) a b - A s a b
def model (t : Bool) (l : I) : Dec := fun s g h => B t l s g h

theorem base (t : Bool) (d : G) (hd : Central d) (odd : aa d = 1) (i : Fin 4) (l : I) :
    Decorates (bulk t) d i l (model t l) := by
  intro s a b c
  have h := wall_input t l d hd odd i a b c
  have hB : (B t l s b c + B t l s a (mul b c))%4 =
      (B t l s (mul a b) c + B t l (site s c) a b + 2*alpha t l a b c)%4 := by
    cases t
    · rfl
    · exact decoration _ _ _ _ _
  obtain ⟨n,hn⟩ := fromNat _ _ hB
  refine ⟨n,?_⟩
  unfold model; push_cast at *; grind

theorem change_bulk {t : Bool} {f : Bulk} (h : Matches f (bulk t)) (d : G)
    (hd : Central d) (odd : aa d = 1) (i : Fin 4) (l : I) :
    ∃ A, Decorates f d i l A ∧ ∀ e, delta A e = delta (model t l) e := by
  obtain ⟨j,hj⟩ := gauge _ _ h d hd i
  refine ⟨fun s a b => model t l s a b - 4*j (rot l a) (rot l b),?_,?_⟩
  · intro s a b c
    obtain ⟨m,hm⟩ := base t d hd odd i l s a b c
    obtain ⟨n,hn⟩ := hj (rot l a) (rot l b) (rot l c)
    unfold δ2 one at hn
    refine ⟨m+n,?_⟩
    simp only [axes.1]
    push_cast at *; grind
  · intro e; funext s a b; unfold delta; grind

def adjust (v : T) (e : Bool) (u : T) : T := fun s g => u s g - (v (s ^^ e) g - v s g)

theorem reduce_all {t : Bool} {f : Bulk} (h : Matches f (bulk t)) (d : G)
    (hd : Central d) (odd : aa d = 1) (i : Fin 4) (l : I)
    (A : Dec) (ha : Decorates f d i l A) :
    ∃ v : T, ∀ e u, Split (delta A e) u ↔ Valid t e (adjust v e u) := by
  obtain ⟨C,hc,k⟩ := change_bulk h d hd odd i l
  have diffC : Closed (fun s a b => A s a b - C s a b) := by
    intro s a b c
    obtain ⟨m,hm⟩ := ha s a b c
    obtain ⟨n,hn⟩ := hc s a b c
    refine ⟨m-n,?_⟩; push_cast; grind
  obtain ⟨v,hv⟩ := splitting _ diffC
  refine ⟨v,fun e u => ?_⟩
  have eq (s : Bool) (g h : Q) : Eq4
      ((v (site s h ^^ e) g - v (site s h) g) + (v (s ^^ e) h - v s h) -
       (v (s ^^ e) (mul g h) - v s (mul g h))) (delta A e s g h - factor t e g h) := by
    obtain ⟨m,hm⟩ := hv (s ^^ e) g h
    obtain ⟨n,hn⟩ := hv s g h
    obtain ⟨r,hr⟩ := fromNat _ _ (multiplier t l s e g h)
    have he := congrFun (congrFun (congrFun (k e) s) g) h
    unfold delta model at he
    rw [show site (s ^^ e) h = (site s h ^^ e) by
      unfold site; simp only [Bool.xor_assoc,Bool.xor_comm e (ObeliskV6.Bridges.QuaternionClass.y h == 1)]] at hm
    refine ⟨m-n-r,?_⟩
    unfold delta; push_cast at *; grind
  constructor <;> intro p s g b <;>
    obtain ⟨m,hm⟩ := p s g b <;> obtain ⟨n,hn⟩ := eq s g b
  · refine ⟨m-n,?_⟩; unfold adjust; push_cast; grind
  · refine ⟨m+n,?_⟩; unfold adjust at hm; push_cast; grind

theorem natural (v : T) (e f : Bool) (u w : T) :
    adjust v (e ^^ f) (composeT e u w) = composeT e (adjust v e u) (adjust v f w) := by
  funext s g
  unfold adjust composeT; simp only [Bool.xor_assoc]; grind

theorem faithful (v : T) (e : Bool) (u w : T) :
    Gauge (adjust v e u) (adjust v e w) ↔ Gauge u w := by
  have eq (s g) : adjust v e u s g - adjust v e w s g = u s g - w s g := by unfold adjust; grind
  simp only [Gauge,eq]

set_option maxHeartbeats 12000000

abbrev Allowed (A : Dec) (e : Bool) := Split (delta A e)
def Table (A : Dec) (op : Law) := ∃ lab : Bool → T → E,
  (∀ a, ∃ e u, Allowed A e u ∧ lab e u = a) ∧
  (∀ e f u w, Allowed A e u → Allowed A f w →
    (lab e u = lab f w ↔ e = f ∧ Gauge u w)) ∧
  (∀ e f u w, Allowed A e u → Allowed A f w →
    Allowed A (e ^^ f) (composeT e u w) ∧
    lab (e ^^ f) (composeT e u w) = op (lab e u) (lab f w))

theorem classes {t e f : Bool} {u w : T} (p : Valid t e u) (q : Valid t f w)
    {a b : E} (hu : Represents t e u a) (hw : Represents t f w b) :
    a = b ↔ e = f ∧ Gauge u w := by
  have ca := canonical t a
  have cb := canonical t b
  rw [hu.1] at ca; rw [hw.1] at cb
  obtain ⟨m,hm⟩ := (gauge_iff p ca).mp hu.2
  obtain ⟨n,hn⟩ := (gauge_iff q cb).mp hw.2
  constructor
  · rintro rfl
    have eq := hu.1.symm.trans hw.1
    subst f
    refine ⟨rfl,(gauge_iff p q).mpr ⟨m-n,?_⟩⟩; push_cast; grind
  · rintro ⟨rfl,h⟩
    obtain ⟨r,hr⟩ := (gauge_iff p q).mp h
    refine unique p a b hu ⟨hw.1,(gauge_iff p cb).mpr ⟨r+n,?_⟩⟩
    push_cast; grind

theorem table_of {t : Bool} {A : Dec} (v : T)
    (red : ∀ e u, Allowed A e u ↔ Valid t e (adjust v e u)) : Table A (prod t) := by
  classical
  let lab := fun e u => if h : Allowed A e u then Classical.choose (complete ((red e u).mp h)) else 0
  have spec (e u) (p : Allowed A e u) : Represents t e (adjust v e u) (lab e u) := by
    simp only [lab,dite_eq_left p]
    exact Classical.choose_spec (complete ((red e u).mp p))
  refine ⟨lab,?_,?_,?_⟩
  · intro a
    let u : T := fun s g => canon t a s g + (v (s ^^ shift a) g - v s g)
    have eq : adjust v (shift a) u = canon t a := by funext s g; unfold adjust u; grind
    have p := (red (shift a) u).mpr (eq.symm ▸ canonical t a)
    refine ⟨shift a,u,p,unique ((red _ _).mp p) _ _ (spec _ _ p) ⟨rfl,?_⟩⟩
    rw [eq]
    exact ⟨fun _ => 0,fun _ _ => ⟨0,by grind⟩⟩
  · intro e f u w p q
    rw [classes ((red _ _).mp p) ((red _ _).mp q) (spec _ _ p) (spec _ _ q)]
    by_cases he : e = f
    · subst f; rw [faithful]
    · simp [he]
  · intro e f u w p q
    have pu := (red _ _).mp p
    have qw := (red _ _).mp q
    have r := (red _ _).mpr ((natural v e f u w).symm ▸ mul_valid pu qw)
    refine ⟨r,unique ((red _ _).mp r) _ _ (spec _ _ r) ?_⟩
    rw [natural]
    have a := spec _ _ p
    have b := spec _ _ q
    generalize lab e u = i at a ⊢
    generalize lab f w = j at b ⊢
    obtain ⟨rfl,ha⟩ := a
    obtain ⟨rfl,hb⟩ := b
    exact multiply i j pu qw ha hb

theorem incompatible (A : Dec) (d : Table A D) (h : Table A H) : False := by
  obtain ⟨p,onP,eqP,mulP⟩ := d
  obtain ⟨q,_,eqQ,mulQ⟩ := h
  let e := fun a => Classical.choose (onP a)
  let u := fun a => Classical.choose (Classical.choose_spec (onP a))
  have s (a) : Allowed A (e a) (u a) ∧ p (e a) (u a) = a :=
    Classical.choose_spec (Classical.choose_spec (onP a))
  let f := fun a => q (e a) (u a)
  have hom (a b) : f (D a b) = H (f a) (f b) := by
    obtain ⟨r,k⟩ := mulP _ _ _ _ (s a).1 (s b).1
    rw [(s a).2,(s b).2] at k
    exact ((eqQ _ _ _ _ (s _).1 r).mpr ((eqP _ _ _ _ (s _).1 r).mp
      ((s _).2.trans k.symm))).trans (mulQ _ _ _ _ (s a).1 (s b).1).2
  have eq := (eqP _ _ _ _ (s 2).1 (s 0).1).mpr
    ((eqQ _ _ _ _ (s 2).1 (s 0).1).mp (sign_lost f hom))
  rw [(s 2).2,(s 0).2] at eq
  exact (by decide : (2:E) ≠ 0) eq

theorem end_iff (f : Bulk) (hf : Blind f) (d : G) (hd : Central d) (odd : aa d = 1)
    (i : Fin 4) (l : I) :
    (∃ A, Decorates f d i l A) ∧ ∀ A, Decorates f d i l A →
      (Table A D ↔ Matches f zero) ∧ (Table A H ↔ Matches f twist) ∧
      (Table A H ↔ Changes f d i) := by
  have branch (t : Bool) (h : Matches f (bulk t)) :
      (∃ A, Decorates f d i l A) ∧ ∀ A, Decorates f d i l A → Table A (prod t) := by
    obtain ⟨C,hc,_⟩ := change_bulk h d hd odd i l
    refine ⟨⟨C,hc⟩,fun A ha => ?_⟩
    obtain ⟨v,hv⟩ := reduce_all h d hd odd i l A ha
    exact table_of v hv
  have ex : ∃ A, Decorates f d i l A := (cases_bulk f hf).elim
    (fun h => (branch false h).1) (fun h => (branch true h).1)
  refine ⟨ex,fun A ha => ?_⟩
  have flat : Table A D ↔ Matches f zero :=
    ⟨fun p => (cases_bulk f hf).resolve_right (fun q => incompatible A p ((branch true q).2 A ha)),
      fun h => (branch false h).2 A ha⟩
  have twistH : Table A H ↔ Matches f twist :=
    ⟨fun p => (cases_bulk f hf).resolve_left (fun q => incompatible A ((branch false q).2 A ha) p),
      fun h => (branch true h).2 A ha⟩
  exact ⟨flat,twistH,by rw [detect f hf d hd i, and_iff_right odd]; exact twistH⟩

theorem transport_witness : ∃ A, Decorates zero tt 0 0 A ∧ Table A D ∧ ¬ Table A H := by
  obtain ⟨⟨A,h⟩,p⟩ := end_iff zero controls.1 tt (by unfold Central; decide) (by decide) 0 0
  have hd := (p A h).1.mpr ((to_zero zero).mpr (flat _))
  exact ⟨A,h,hd,incompatible A hd⟩

end ObeliskV6.Bridges.CosetTransport
