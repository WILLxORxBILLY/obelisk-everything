import Mathlib.Tactic.FieldSimp
import Obelisk.Recovery
import ObeliskV6.Bridges.CosetTransport
import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases

/-! The two-site model. Everything used as a gate is linear over the complex numbers.
No group law on the simple lines, kernel character or vacuum outcome is an input. -/
noncomputable section
namespace Closed
open ObeliskV6.Bridges
open QuaternionFourClass (G pq aa gmul tt om)
open QuaternionClass (Q x y)
open CosetTransport (site factor)
set_option maxHeartbeats 6000000
set_option maxRecDepth 8000

def move (p : Bool) (g : G) := site p (pq g)
def X (g : G) := x (pq g) == 1
def neg (t : Bool) : ℂ := if t then -1 else 1
def twist (t : Bool) (g h : G) := neg (t && X g && X h)

theorem slant (g h k : G) :
    om tt g h k = 0 ∧ om g tt h k = 0 ∧ om g h tt k = 0 ∧
    om g h k tt = x (pq g) * x (pq h) * y (pq k) := by
  simp [om,QuaternionClass.c3,show x (pq tt) = 0 by rfl,show y (pq tt) = 0 by rfl,
    show aa tt = 1 by rfl]

theorem comparison (t p : Bool) (g h : G) :
    CosetTransport.B t 0 (!p) (pq g) (pq h) % 4 =
      (CosetTransport.B t 0 p (pq g) (pq h) + factor t true (pq g) (pq h)) % 4 ∧
    factor t true (pq g) (pq h) = if t && X g && X h then 2 else 0 := by
  constructor
  · simpa using CosetTransport.multiplier t 0 p true (pq g) (pq h)
  · exact (by decide +kernel : ∀ t g h, factor t true (pq g) (pq h) =
      if t && X g && X h then 2 else 0) t g h

theorem multiplication : ∀ g h : G, X (gmul g h) = (X g ^^ X h) ∧
    ∀ p, move p (gmul g h) = move (move p h) g := by decide +kernel

-- Invertible equivariance entries of a line with support the exchange of the two sites.
abbrev Entries := Bool → G → ℂ
structure Line (t : Bool) (f : Entries) : Prop where
  nz : ∀ p g, f p g ≠ 0
  comp : ∀ p g h, f (move p h) g * f p h = twist t g h * f p (gmul g h)

def sample (t : Bool) : Entries := fun _ g => if t && X g then Complex.I else 1
theorem exists_line (t : Bool) : Line t (sample t) := by
  constructor
  · intro p g
    unfold sample
    split <;> simp
  · intro p g h
    simp only [sample,twist,neg,(multiplication g h).1]
    cases t <;> cases X g <;> cases X h <;> simp [Complex.I_mul_I]

-- Compose the two module functors before projecting. Swapped sites contribute opposite legs.
def sq (f : Entries) (g : G) := f true g * f false g
theorem paired (f : Entries) (p : Bool) (g : G) :
    f (!p) g * f p g = sq f g := by cases p <;> simp [sq,mul_comm]

variable {f : Entries} {t : Bool}
theorem character (h : Line t f) (a b : G) : sq f (gmul a b) = sq f a * sq f b := by
  have e : twist t a b * twist t a b = 1 := by unfold twist neg; split <;> simp
  have m : move true b = !(move false b) := by
    unfold move site
    cases y (pq b) == 1 <;> rfl
  calc
    _ = (twist t a b * f true (gmul a b)) * (twist t a b * f false (gmul a b)) := by
      unfold sq
      rw [mul_mul_mul_comm,e,one_mul]
    _ = _ := by
      rw [← h.comp,← h.comp,m,mul_mul_mul_comm,paired]
      rfl

theorem unit (h : Line t f) (p) : f p 0 = 1 := by
  apply mul_right_cancel₀ (h.nz p 0)
  have a := h.comp p 0 0
  rw [show move p 0 = p by cases p <;> rfl,show twist t 0 0 = 1 by cases t <;> rfl,
    show gmul 0 0 = 0 by rfl] at a
  exact a

-- The sign is forced by i j = j i⁻¹ and i⁻¹ i = 1. Only three coherence equations enter.
theorem forced (h : Line t f) : sq f 1 = neg t := by
  have a := h.comp false 1 2
  have b := h.comp false 2 5
  have c := h.comp false 5 1
  change f true 1 * f false 2 = twist t 1 2 * f false 3 at a
  change f false 2 * f false 5 = twist t 2 5 * f false 3 at b
  change f false 5 * f false 1 = twist t 5 1 * f false 0 at c
  rw [show twist t 1 2 = 1 by cases t <;> rfl] at a
  rw [show twist t 2 5 = 1 by cases t <;> rfl,mul_comm] at b
  rw [show twist t 5 1 = neg t by cases t <;> rfl, unit h,mul_one] at c
  unfold sq
  rw [mul_right_cancel₀ (h.nz false 2) (a.trans b.symm),c]

theorem extra (h : Line t f) : sq f tt = 1 := by
  have a := h.comp false tt 2
  have b := h.comp false 2 tt
  have c := h.comp false tt tt
  change f true tt * f false 2 = twist t tt 2 * f false 10 at a
  change f false 2 * f false tt = twist t 2 tt * f false 10 at b
  change f false tt * f false tt = twist t tt tt * f false 0 at c
  rw [show twist t tt 2 = 1 by cases t <;> rfl] at a
  rw [show twist t 2 tt = 1 by cases t <;> rfl,mul_comm] at b
  rw [show twist t tt tt = 1 by cases t <;> rfl,unit h,mul_one] at c
  unfold sq
  rw [mul_right_cancel₀ (h.nz false 2) (a.trans b.symm),c]

theorem involutive (h : Line t f) : sq f 2 * sq f 2 = 1 := by
  rw [← character h,show gmul 2 2 = gmul 1 1 by rfl,character h,forced h]
  cases t <;> simp [neg]

-- A candidate 2-cell Id ⇒ F² has two scalar components. Module naturality is this equalizer.
abbrev Vec := Bool → ℂ
def atArrow (f : Entries) (v : Vec) (g : G) :=
  ∀ p, v (move p g) = sq f g * v p
def Natural (f : Entries) (v : Vec) := ∀ g, atArrow f v g
def OnQ (f : Entries) (v : Vec) := ∀ g : G, g.val < 8 → atArrow f v g

theorem generated (P : G → Prop) (i : P 1) (j : P 2) (u : P tt)
    (mul : ∀ a b, P a → P b → P (gmul a b)) : ∀ g, P g := by
  have e : P 0 := mul _ _ u u
  have k : P 3 := mul _ _ i j
  have z : P 4 := mul _ _ i i
  have a : P 5 := mul _ _ z i
  have b : P 6 := mul _ _ z j
  have c : P 7 := mul _ _ z k
  have q : ∀ l : Fin 8, P ⟨l.val,by omega⟩ := by
    intro l; match l with
    | 0 => exact e
    | 1 => exact i
    | 2 => exact j
    | 3 => exact k
    | 4 => exact z
    | 5 => exact a
    | 6 => exact b
    | 7 => exact c
  intro g
  let low : G := ⟨(pq g).val,by omega⟩
  have w : P low := q (pq g)
  rcases (by decide +kernel : ∀ g : G, g = (⟨(pq g).val,by omega⟩ : G) ∨
      g = gmul tt ⟨(pq g).val,by omega⟩) g with h|h
  · exact h.symm ▸ w
  · exact h.symm ▸ mul _ _ u w

theorem all_arrows (h : Line t f) (v : Vec) :
    Natural f v ↔ atArrow f v 1 ∧ atArrow f v 2 := by
  constructor
  · exact fun k => ⟨k _,k _⟩
  · rintro ⟨i,j⟩
    apply generated _ i j
    · intro p
      rw [extra h,one_mul,show move p tt = p by cases p <;> rfl]
    · intro a b ha hb p
      rw [(multiplication a b).2,ha,hb,character h,mul_assoc]

theorem base_or_extended (h : Line t f) (v : Vec) : OnQ f v ↔ Natural f v := by
  exact ⟨fun z => (all_arrows h v).mpr ⟨z 1 (by decide +kernel),z 2 (by decide +kernel)⟩,
    fun z g _ => z g⟩

-- Two binary averages, then close the input to the output. No lookup of a product object.
def avg (f : Entries) (g : G) (v : Vec) (p : Bool) :=
  (v p + sq f g * v (move p g))/2
def project (f : Entries) (v : Vec) := avg f 1 (avg f 2 v)
def leg (p : Bool) : Vec := fun r => if r = p then 1 else 0
def closed (f : Entries) := project f (leg false) false + project f (leg true) true

theorem linear (f : Entries) (a : ℂ) (v w : Vec) :
    project f (a • v + w) = a • project f v + project f w := by
  funext p
  simp only [project,avg,Pi.add_apply,Pi.smul_apply,smul_eq_mul]
  ring

theorem formula (h : Line t f) (v : Vec) (p) :
    project f v p = (1 + neg t) * (v p + sq f 2 * v (!p))/4 := by
  unfold project avg
  rw [forced h,show move p 1 = p by cases p <;> rfl,
    show move p 2 = !p by cases p <;> rfl]
  ring

theorem image (h : Line t f) (v : Vec) : Natural f (project f v) := by
  apply (all_arrows h _).mpr
  constructor
  · intro p
    rw [show move p 1 = p by cases p <;> rfl,forced h,formula h]
    cases t <;> simp [neg]
  · intro p
    rw [show move p 2 = !p by cases p <;> rfl,formula h,formula h,Bool.not_not]
    have e := involutive h
    linear_combination - ((1 + neg t) * v (!p) / 4) * e

theorem fixed (h : Line t f) (v : Vec) : project f v = v ↔ Natural f v := by
  constructor
  · intro e; exact e ▸ image h v
  · intro z
    obtain ⟨i,j⟩ := (all_arrows h v).mp z
    have a : avg f 2 v = v := by
      funext p
      unfold avg
      rw [j,← mul_assoc,involutive h]
      ring
    unfold project
    rw [a]
    funext p
    have b := i p
    rw [show move p 1 = p by cases p <;> rfl] at b
    unfold avg
    rw [show move p 1 = p by cases p <;> rfl,← b]
    ring

theorem idempotent (h : Line t f) (v : Vec) :
    project f (project f v) = project f v := (fixed h _).mpr (image h v)

theorem closure (h : Line t f) : closed f = if t then 0 else 1 := by
  unfold closed
  rw [formula h,formula h]
  cases t <;> norm_num [leg,neg]

theorem vacuum (h : Line t f) : (∃ v : Vec, Natural f v ∧ v ≠ 0) ↔ t = false := by
  constructor
  · rintro ⟨v,hv,vn⟩
    by_contra ht
    apply vn
    rw [← (fixed h v).mpr hv]
    funext p
    rw [formula h]
    have et : t = true := by cases t <;> simp_all
    simp [neg,et]
  · intro ht
    refine ⟨project f (leg false),image h _,?_⟩
    intro eq
    have k := congrFun eq false
    rw [formula h] at k
    norm_num [ht,neg,leg] at k

-- The trace equals the dimension in this model. Describe the entire natural subspace.
theorem vacuum_basis (h : Line false f) (v : Vec) :
    Natural f v ↔ ∃ c : ℂ, v = c • (fun p : Bool => if p then sq f 2 else 1) := by
  constructor
  · intro r
    refine ⟨v false,?_⟩
    funext p
    have b := r 2 false
    change v true = sq f 2 * v false at b
    cases p <;> simp [b,mul_comm]
  · rintro ⟨c,rfl⟩
    apply (all_arrows h _).mpr
    constructor
    · intro p; rw [forced h,show move p 1 = p by cases p <;> rfl]; simp [neg]
    · intro p
      rw [show move p 2 = !p by cases p <;> rfl]
      cases p <;> simp [mul_comm,mul_left_comm, involutive h]

-- Arbitrary changes of the presentation of the module multiply each leg by a ratio.
def redress (f a : Entries) : Entries := fun p g => f p g * a (!p) g / a p g
theorem presentation (f a : Entries) (nz : ∀ p g, a p g ≠ 0) :
    sq (redress f a) = sq f := by
  funext g
  simp only [sq,redress,Bool.not_true,Bool.not_false]
  field_simp [nz]

theorem redressed (f a : Entries) (nz : ∀ p g, a p g ≠ 0) :
    closed (redress f a) = closed f := by
  simp only [closed,project,avg,presentation f a nz]

-- Ordinary changes of bases in the two nonzero entries preserve the line equation.
def basis (f : Entries) (r : Bool → ℂ) : Entries :=
  fun p g => f p g * r (move p g) / r p

theorem rebase (h : Line t f) (r : Bool → ℂ) (nz : ∀ p, r p ≠ 0) :
    Line t (basis f r) := by
  constructor
  · intro p g
    exact div_ne_zero (mul_ne_zero (h.nz _ _) (nz _)) (nz _)
  · intro p g k
    unfold basis
    rw [(multiplication g k).2]
    field_simp [nz]
    linear_combination h.comp p g k

theorem invariant (h : Line t f) (r : Bool → ℂ) (nz : ∀ p, r p ≠ 0) :
    closed (basis f r) = closed f := (closure (rebase h r nz)).trans (closure h).symm

-- The comparison on visible coordinates alone is an inequivalent observation menu.
abbrev V := Bool × Bool × Bool
def add (x y : V) : V := (x.1 ^^ y.1,x.2.1 ^^ y.2.1,x.2.2 ^^ y.2.2)
def scalar (t : Bool) (x y : V) : ℂ :=
  neg (((x.1 ^^ x.2.1) && y.1) ^^ (t && x.2.1 && y.2.1))
def root (x : V) : ℂ := if x.2.1 then Complex.I else 1
abbrev Phases := V → V → ℂ
def Equivalent (a b : Phases) :=
  ∃ r : V → ℂ, r (false,false,false) = 1 ∧ (∀ x, r x ≠ 0) ∧
    ∀ x y, a x y * r x * r y = b x y * r (add x y)

theorem quarter : Equivalent (scalar false) (scalar true) := by
  refine ⟨root,rfl,fun x => ?_,?_⟩
  · unfold root; split <;> simp
  · rintro ⟨a,b,c⟩ ⟨i,j,k⟩
    cases a <;> cases b <;> cases i <;> cases j <;>
      simp [scalar,neg,root,add,Complex.I_mul_I]

def Rec {A B C : Type} (r : A → B) (u : A → C) :=
  ∃ d : {y // ∃ x, r x = y} → C, ∀ x, d ⟨r x,x,rfl⟩ = u x

theorem no_factor {Y : Type} (r : Phases → Y)
    (stable : ∀ a b, Equivalent a b → r a = r b) :
    ¬ Rec (fun t => r (scalar t)) (fun t => closed (sample t)) := by
  intro ok
  have a := (Obelisk.recovery_iff_constant_on_fibres _ _).mp ok false true (stable _ _ quarter)
  rw [closure (exists_line false),closure (exists_line true)] at a
  simp at a

abbrev Run := {p : Bool × Entries // Line p.1 p.2}
def bit (p : Run) : Prop := closed p.val.2 = 0
theorem decode (p : Run) : bit p ↔ p.val.1 = true := by
  unfold bit
  rw [closure p.property]
  cases p.val.1 <;> simp
theorem minimum :
    Rec bit (fun p : Run => p.val.1) ∧ ¬ Rec (fun _ : Run => ()) (fun p => p.val.1) := by
  constructor
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro p q e
    have k := (decode p).symm.trans ((iff_of_eq e).trans (decode q))
    exact Bool.eq_iff_iff.mpr k
  · intro h
    have a := (Obelisk.recovery_iff_constant_on_fibres _ _).mp h
      ⟨(false,sample false),exists_line false⟩ ⟨(true,sample true),exists_line true⟩ rfl
    exact Bool.false_ne_true a

-- No extension hypothesis on the smaller block. Pull any Q8 transport back by pq.
abbrev SmallEntries := Bool → Q → ℂ
def lift (f : SmallEntries) : Entries := fun p g => f p (pq g)
def put (g : Q) : G := ⟨g.val,by omega⟩
structure SmallLine (t : Bool) (u : SmallEntries) : Prop where
  nz : ∀ p g, u p g ≠ 0
  comp : ∀ p g h, u (site p h) g * u p h =
      twist t (put g) (put h) * u p (QuaternionClass.mul g h)

theorem pull {u : SmallEntries} (h : SmallLine t u) : Line t (lift u) := by
  refine ⟨fun p g => h.nz p (pq g),?_⟩
  intro p g l
  have e : ∀ g h, pq (gmul g h) = QuaternionClass.mul (pq g) (pq h) := by decide +kernel
  have w : ∀ g, pq (put (pq g)) = pq g := by decide +kernel
  simpa only [lift,move,e,twist,X,w] using
    (show u (site p (pq l)) (pq g) * u p (pq l) =
      twist t (put (pq g)) (put (pq l)) * u p (QuaternionClass.mul (pq g) (pq l))
     from h.comp p _ _)

theorem restrict (h : Line t f) : SmallLine t (fun p g => f p (put g)) := by
  refine ⟨fun p g => h.nz p (put g),?_⟩
  intro p a b
  have w : ∀ g, pq (put g) = g := by decide +kernel
  have e : ∀ g h, gmul (put g) (put h) = put (QuaternionClass.mul g h) := by decide +kernel
  simpa only [move,w,e] using h.comp p (put a) (put b)

theorem gauged {u : SmallEntries} (h : SmallLine t u) :
    closed (lift u) = (if t then 0 else 1) ∧
    ((∃ v, OnQ (lift u) v ∧ v ≠ 0) ↔ t = false) :=
  ⟨closure (pull h), by simp only [base_or_extended (pull h)]; exact vacuum (pull h)⟩

-- A basis-free presentation of the same operation. Average over every group element.
def slide (f : Entries) (g : G) (v : Vec) (p : Bool) := sq f g * v (move p g)
def twirl (f : Entries) (big : Bool) (v : Vec) (p : Bool) :=
  let low := (List.finRange 8).map put
  let arrows := if big then List.finRange 16 else low
  (arrows.map (fun g => slide f g v p)).sum / (if big then 16 else 8)

theorem slide_eq (h : Line t f) (v : Vec) (p : Bool) (g : G) :
    slide f g v p = slide f (⟨g.val%4,by omega⟩ : G) v p := by
  have z : sq f 4 = 1 := by
    rw [show (4:G) = gmul 2 2 by rfl,character h,involutive h]
  have e : ∀ g : G, ∃ a : G, (a = 0 ∨ a = 4 ∨ a = tt ∨ a = 12) ∧
      g = gmul a ⟨g.val%4,by omega⟩ := by decide +kernel
  obtain ⟨a,ha,hg⟩ := e g
  have sa : sq f a = 1 := by
    rcases ha with rfl|rfl|rfl|rfl
    · simp [sq,unit h]
    · exact z
    · exact extra h
    · rw [show (12:G) = gmul tt 4 by rfl,character h,extra h,z,mul_one]
  have m : ∀ p g, move p g = move p ⟨g.val%4,by omega⟩ := by decide +kernel
  unfold slide
  rw [m p g,show sq f g = sq f ⟨g.val%4,by omega⟩ from
    (congrArg (sq f) hg).trans (by rw [character h,sa,one_mul])]

theorem averaged (h : Line t f) (big : Bool) (v : Vec) :
    twirl f big v = project f v := by
  funext p
  have l (g : G) := slide_eq h v p g
  let s := fun g => slide f g v p
  have a : twirl f big v p = (s 0+s 1+s 2+s 3)/4 := by
    unfold twirl
    have r : (fun g => slide f g v p) = (fun g : G => s ⟨g.val%4,by omega⟩) := funext l
    rw [r]
    cases big
    · change (s 0+(s 1+(s 2+(s 3+(s 0+(s 1+(s 2+(s 3+0))))))))/8 = _
      ring
    · change (s 0+(s 1+(s 2+(s 3+(s 0+(s 1+(s 2+(s 3+
        (s 0+(s 1+(s 2+(s 3+(s 0+(s 1+(s 2+(s 3+0))))))))))))))))/16 = _
      ring
  have u : sq f 0 = 1 := by simp [sq,unit h]
  rw [a,formula h]
  have m : ∀ p, move p 0 = p ∧ move p 1 = p ∧ move p 2 = !p ∧ move p 3 = !p :=
    by decide +kernel
  obtain ⟨a0,a1,a2,a3⟩ := m p
  have s3 : sq f 3 = sq f 1 * sq f 2 := character h 1 2
  simp only [s,slide,s3,u,a0,a1,a2,a3,forced h]
  ring

-- Relate the scalar rival to actual transported products. Bit order is rotation parity,
-- exchange support and the extra central C2. The fourth bit is internal to the proof.
open Obelisk.Readings.ClosureMemory (E shift prod)
def label (x : V) (k : Bool) : E :=
  ⟨(x.1.toNat + 2*k.toNat + 4*x.2.1.toNat)%8, Nat.mod_lt _ (by decide +kernel)⟩
def carry (t : Bool) (x y : V) :=
  ((x.1 ^^ x.2.1) && y.1) ^^ (t && x.2.1 && y.2.1)
def total (t : Bool) (a b : E × Bool) : E × Bool :=
  (prod t a.1 b.1, a.2 ^^ b.2)
def tagged (x : V) (k : Bool) := (label x k,x.2.2)
theorem carries :
    ∀ t x y i j, total t (tagged x i) (tagged y j) =
      tagged (add x y) (i ^^ j ^^ carry t x y) := by simp only [Prod.forall]; decide +kernel

theorem scalar_from_product (t : Bool) (x y : V) :
    ∃ k, total t (tagged x false) (tagged y false) = tagged (add x y) k ∧
      scalar t x y = neg k := ⟨carry t x y,by simp [carries],rfl⟩

def angle (t : Bool) (a : E × Bool) (p : Bool) (g : G) :=
  CosetTransport.phase t a.1 p (pq g) + 2*a.2.toNat*aa g

theorem solves_angle (t : Bool) (a : E × Bool) (p : Bool) (g h : G) :
    (angle t a (move p h) g + angle t a p h)%4 =
    (angle t a p (gmul g h) + factor t (shift a.1) (pq g) (pq h))%4 := by
  have pqmul : ∀ g h, pq (gmul g h) = QuaternionClass.mul (pq g) (pq h) := by decide +kernel
  have e : ∀ (b : Bool) (g h : G),
      (2*b.toNat*aa g + 2*b.toNat*aa h)%4 = (2*b.toNat*aa (gmul g h))%4 := by decide +kernel
  have tiny := e a.2 g h
  have r := CosetTransport.solves t a.1 p (pq g) (pq h)
  unfold angle move
  rw [pqmul]
  omega

theorem loop_data (t : Bool) (a b : E × Bool) :
    shift (total t a b).1 = (shift a.1 ^^ shift b.1) ∧
    ∀ g : G, g = 1 ∨ g = tt →
    (angle t a false g + angle t b (shift a.1) g)%4 = angle t (total t a b) false g %4 := by
  refine ⟨(CosetTransport.loop_product t a.1 b.1).1,?_⟩
  rintro g (rfl|rfl)
  · simpa [angle,total,show aa 1 = 0 by rfl,show pq 1 = 1 by rfl] using
      (CosetTransport.loop_product t a.1 b.1).2
  · exact (by simp only [Prod.forall]; decide +kernel : ∀ t a b,
      (angle t a false tt + angle t b (shift a.1) tt)%4 =
        angle t (total t a b) false tt %4) t a b

theorem loop_unique : ∀ t a b, shift a.1 = shift b.1 →
    angle t a false 1 % 4 = angle t b false 1 % 4 →
    angle t a false tt % 4 = angle t b false tt % 4 → a = b := by simp only [Prod.forall]; decide +kernel

theorem site_two (t : Bool) (p : Bool) (g : G) :
    sample t p g = Complex.I ^ angle t (tagged (false,true,false) false) p g := by
  have a : ∀ t p g, angle t (tagged (false,true,false) false) p g =
      if t && X g then 1 else 0 := by decide +kernel
  rw [a]
  unfold sample
  split <;> simp

-- Trace as a fully contracted average. This expression has no supplied sign input.
def experiment (big : Bool) (f : Entries) :=
  twirl f big (leg false) false + twirl f big (leg true) true

theorem outcome (big : Bool) (h : Line t f) :
    experiment big f = (if t then 0 else 1) ∧
    (experiment big f = 1 ↔ ∃ v, Natural f v ∧ v ≠ 0) := by
  unfold experiment
  rw [averaged h,averaged h,← show closed f =
    project f (leg false) false + project f (leg true) true from rfl,closure h,vacuum h]
  cases t <;> simp

theorem nonfactor (big : Bool) {Y : Type} (r : Phases → Y)
    (stable : ∀ a b, Equivalent a b → r a = r b) :
    ¬ Rec (fun t => r (scalar t)) (fun t => experiment big (sample t)) := by
  intro ok
  have a := (Obelisk.recovery_iff_constant_on_fibres _ _).mp ok false true (stable _ _ quarter)
  rw [(outcome _ (exists_line false)).1,(outcome _ (exists_line true)).1] at a
  simp at a

-- All continuations formed by repeating this same line and closing to the identity.
def dest : ℕ → Bool → Bool
  | 0,p => p
  | k+1,p => dest k (!p)
def chain (f : Entries) : ℕ → Entries
  | 0,_,_ => 1
  | k+1,p,g => f p g * chain f k (!p) g

def ReturnsAt (f : Entries) (n : ℕ) :=
  ∃ v : Vec, v ≠ 0 ∧ (∀ p, v p ≠ 0 → dest n p = p) ∧
    ∀ p g, v (move p g) = chain f n p g * v p

theorem squares (h : Line t f) : ∀ g, sq f g * sq f g = 1 := by
  apply generated
  · rw [forced h]; cases t <;> simp [neg]
  · exact involutive h
  · rw [extra h,one_mul]
  · intro a b i j
    rw [character h,mul_mul_mul_comm,i,j,one_mul]

theorem period (h : Line t f) (n : ℕ) :
    ReturnsAt f (n+4) ↔ ReturnsAt f n := by
  have a : dest (n+4) = dest n := by
    funext p; simp [dest]
  have b : chain f (n+4) = chain f n := by
    funext p g
    simp only [chain,Bool.not_not]
    have z : f p g * f (!p) g = sq f g := (mul_comm _ _).trans (paired f p g)
    calc
      _ = (f p g * f (!p) g) * (f p g * f (!p) g) * chain f n p g := by ring
      _ = _ := by rw [z,squares h,one_mul]
  unfold ReturnsAt
  rw [a,b]

theorem misses (f : Entries) {n : ℕ} (skip : ∀ p, dest n p ≠ p) : ¬ ReturnsAt f n := by
  rintro ⟨v,h,e,_⟩
  apply h
  funext p
  exact Classical.byContradiction (fun n => skip p (e p n))

theorem profile (h : Line t f) (n : ℕ) :
    ReturnsAt f n ↔ n % 4 = 0 ∨ (n % 4 = 2 ∧ t = false) := by
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    by_cases big : 4 ≤ n
    · obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le big
      rw [Nat.add_comm 4 k,period h,ih k (by omega),Nat.add_mod_right]
    have cases4 : n = 0 ∨ n = 1 ∨ n = 2 ∨ n = 3 := by omega
    rcases cases4 with rfl|rfl|rfl|rfl
    · have a : ReturnsAt f 0 := by
        refine ⟨fun _ => 1,?_,fun _ _ => rfl,fun p g => by simp [chain]⟩
        intro b
        exact one_ne_zero (congrFun b false)
      simp [a]
    · have a : ¬ ReturnsAt f 1 := misses f (by intro p; cases p <;> decide +kernel)
      simp [a]
    · have eq : ReturnsAt f 2 ↔ ∃ v, Natural f v ∧ v ≠ 0 := by
        have r (p : Bool) (g : G) : chain f 2 p g = sq f g := by
          simp only [chain,mul_one]
          exact (mul_comm _ _).trans (paired f p g)
        constructor
        · rintro ⟨v,hv,_,a⟩
          exact ⟨v,fun g p => by rw [a,r],hv⟩
        · rintro ⟨v,hv,e⟩
          exact ⟨v,e,fun p _ => by cases p <;> rfl,fun p g => by rw [r]; exact hv g p⟩
      rw [eq,vacuum h]; simp
    · have a : ¬ ReturnsAt f 3 := misses f (by intro p; cases p <;> decide +kernel)
      simp [a]

theorem first_and_all {u : Entries} (a : Line false f) (b : Line true u) (n : ℕ) :
    (¬ (ReturnsAt f n ↔ ReturnsAt u n)) ↔ n % 4 = 2 := by
  rw [profile a,profile b]
  simp only [Bool.true_eq_false, and_false,or_false,and_true]
  omega
end Closed
-- Axiom audit
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Closed.slant
#print axioms Closed.comparison
#print axioms Closed.multiplication
#print axioms Closed.exists_line
#print axioms Closed.paired
#print axioms Closed.character
#print axioms Closed.unit
#print axioms Closed.forced
#print axioms Closed.extra
#print axioms Closed.involutive
#print axioms Closed.generated
#print axioms Closed.all_arrows
#print axioms Closed.base_or_extended
#print axioms Closed.linear
#print axioms Closed.formula
#print axioms Closed.image
#print axioms Closed.fixed
#print axioms Closed.idempotent
#print axioms Closed.closure
#print axioms Closed.vacuum
#print axioms Closed.vacuum_basis
#print axioms Closed.presentation
#print axioms Closed.redressed
#print axioms Closed.rebase
#print axioms Closed.invariant
#print axioms Closed.quarter
#print axioms Closed.no_factor
#print axioms Closed.decode
#print axioms Closed.minimum
#print axioms Closed.pull
#print axioms Closed.restrict
#print axioms Closed.gauged
#print axioms Closed.slide_eq
#print axioms Closed.averaged
#print axioms Closed.carries
#print axioms Closed.scalar_from_product
#print axioms Closed.solves_angle
#print axioms Closed.loop_data
#print axioms Closed.loop_unique
#print axioms Closed.site_two
#print axioms Closed.outcome
#print axioms Closed.nonfactor
#print axioms Closed.squares
#print axioms Closed.period
#print axioms Closed.misses
#print axioms Closed.profile
#print axioms Closed.first_and_all
