import Obelisk.Recovery
import Mathlib.Tactic.Abel

namespace Boundary
set_option maxHeartbeats 3000000
abbrev Model := Fin 5
abbrev A := Fin 8
abbrev Turn := Fin 4
def ringId (m : Model) : Nat := [0,1,2,0,2].getD m.val 0
def shear (m : Model) := decide (ringId m = 2)
def q (m : Model) : A := [2,2,2,0,1].getD m.val 0
def enc (i j : Nat) : A := ⟨(i%4+4*(j%2))%8, Nat.mod_lt _ (by decide +kernel)⟩
def add (x y : A) := enc (x.val+y.val) (x.val/4+y.val/4)
def rho (s : Bool) (a : A) :=
  enc (if s then a.val+2*(a.val/4) else 4-a.val%4) (a.val/4)
def act (s : Bool) (c : A) :=
  if s then enc c.val (c.val/4+c.val) else rho false c
def ev (c a : A) : Turn :=
  ⟨(c.val*a.val+2*(c.val/4)*(a.val/4))%4,Nat.mod_lt _ (by decide +kernel)⟩

theorem characters : (∀ s c a, ev (act s c) a = ev c (rho s a)) ∧
    (∀ c a b, ev c (add a b) = ev c a + ev c b) ∧
    (∀ s c, act s (act s c) = c) := by decide +kernel

-- Only use boundary fusion and charge transport in this predicate.
def Pick (s : Bool) (c : A) : Prop :=
  add c (act s c) = 0 ∧
  (if s then (∀ d, add c d ≠ act s d) else add c c ≠ 0)

theorem picks : ∀ s, ∃ c, Pick s c := by unfold Pick; decide +kernel

theorem intrinsic : ∀ s c, Pick s c ↔
    (add c (act s c) = 0 ∧ (∀ d, add c d ≠ act s d) ∧
      (∀ d, add d (act s d) = 0 → add c c = 0 → add d d = 0)) := by
  unfold Pick
  decide +kernel

-- Moving the chosen outside point by a changes the squared point by a norm.
def returned (m : Model) (a : A) :=
  add (q m) (add a (rho (shear m) a))
def bit (m : Model) := decide (m = 0 ∨ m = 4)
def value (m : Model) : Turn := if bit m then 2 else 0

theorem norm : ∀ s c, Pick s c → ∀ a, ev c a + ev c (rho s a) = 0 := by
  unfold Pick
  decide +kernel

theorem response (m : Model) (hm : ringId m ≠ 1) (c a : A) (hc : Pick (shear m) c) :
    ev c (returned m a) = value m := by
  have h : ∀ i : Model, ringId i ≠ 1 → ∀ d, Pick (shear i) d → ev d (q i) = value i := by
    unfold Pick
    decide +kernel
  unfold returned
  rw [characters.2.1,characters.2.1,norm _ _ hc,h m hm c hc]
  exact (by decide +kernel : ∀ x : Turn, x + 0 = x) _

-- Phases written additively. The two parallel maps have identical source and target.
structure Gauge (P : Type) where
  slide : A → P
  unitSlide : P
  cap : P
  oppositeCap : P
  source : P
  target : P

variable {P : Type} [AddCommGroup P]
def common (g : Gauge P) := g.target - g.source
def viaTensor (g : Gauge P) (s : Bool) (c : A) :=
  (g.slide c + g.slide (act s c) - g.unitSlide) +
    (g.unitSlide + g.cap) + common g
def viaSquare (g : Gauge P) (s : Bool) (c : A) (r : P) :=
  (g.slide c + g.slide (act s c) + r) +
    (g.cap - g.oppositeCap) + g.oppositeCap + common g

theorem cancel (g : Gauge P) (s : Bool) (c : A) (r : P) :
    viaSquare g s c r - viaTensor g s c = r := by
  unfold viaSquare viaTensor
  abel

-- The normalized scalar slide on the left A-torsor is forced by equivariance.
theorem slide_forced (c : A) (u : A → P) (phase : Turn → P)
    (eqv : ∀ a b, u (add a b) = phase (ev c a) + u b) (a : A) :
    u a - u 0 = phase (ev c a) := by
  have h := eqv a 0
  rw [show add a 0 = a from (by decide +kernel : ∀ x, add x 0 = x) a] at h
  rw [h,add_sub_cancel_right]

-- Inputs for the proof of correctness, never arguments of the decoder.
structure Trial (phase : Turn → P) where
  model : Model
  point : A
  charge : A
  valid : ringId model ≠ 1 → Pick (shear model) charge
  gauge : Gauge P
  unit : A → P
  equivariant : ∀ a b, unit (add a b) = phase (ev charge a) + unit b

def readBit (phase : Turn → P) (t : Trial phase) : Prop :=
  ringId t.model ≠ 1 ∧
    viaSquare t.gauge (shear t.model) t.charge
      (t.unit (returned t.model t.point) - t.unit 0) -
    viaTensor t.gauge (shear t.model) t.charge = phase 2

theorem measured (phase : Turn → P) (h : phase 0 ≠ phase 2) (t : Trial phase) :
    readBit phase t ↔ bit t.model = true := by
  unfold readBit
  rw [cancel,slide_forced _ _ _ t.equivariant]
  have aux : ∀ m, bit m = true → ringId m ≠ 1 := by decide +kernel
  constructor
  · rintro ⟨hm,e⟩
    rw [response _ hm _ _ (t.valid hm),value] at e
    split at e
    next he => exact he
    next => exact (h e).elim
  · intro hb
    have hm := aux _ hb
    refine ⟨hm,?_⟩
    rw [response _ hm _ _ (t.valid hm),value,hb,ite_eq_left rfl]

def Rec {X Y Z : Type} (r : X → Y) (target : X → Z) :=
  ∃ d : {y // ∃ x, r x = y} → Z, ∀ x, d ⟨r x,x,rfl⟩ = target x

theorem necessary {Y : Type} (r : Model → Y) :
    Rec (fun m => (ringId m,r m)) id ↔ r 0 ≠ r 3 ∧ r 2 ≠ r 4 := by
  unfold Rec
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro f
    exact ⟨fun h => (by decide +kernel : (0:Model) ≠ 3) (f 0 3 (Prod.ext rfl h)),
      fun h => (by decide +kernel : (2:Model) ≠ 4) (f 2 4 (Prod.ext rfl h))⟩
  · rintro ⟨h,k⟩ a b e
    have cases : ∀ i j, ringId i = ringId j → i = j ∨ (i = 0 ∧ j = 3) ∨
        (i = 3 ∧ j = 0) ∨ (i = 2 ∧ j = 4) ∨ (i = 4 ∧ j = 2) := by decide +kernel
    have he : r a = r b := congrArg Prod.snd e
    rcases cases a b (congrArg Prod.fst e) with eq|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩
    · exact eq
    · exact (h he).elim
    · exact (h he.symm).elim
    · exact (k he).elim
    · exact (k he.symm).elim

theorem minimum (phase : Turn → P) (h : phase 0 ≠ phase 2) :
    ¬ Rec ringId id ∧ Rec (fun t : Trial phase => (ringId t.model,readBit phase t)) Trial.model := by
  constructor
  · unfold Rec
    rw [Obelisk.recovery_iff_constant_on_fibres]
    decide +kernel
  · have f := (necessary bit).mpr (by decide +kernel)
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro t u e
    have he : readBit phase t = readBit phase u := congrArg Prod.snd e
    have hb := (measured phase h t).symm.trans ((Iff.of_eq he).trans (measured phase h u))
    have eq : bit t.model = bit u.model := Bool.eq_iff_iff.mpr hb
    exact (Obelisk.recovery_iff_constant_on_fibres _ id).mp f t.model u.model
      (Prod.ext (congrArg (fun p : Nat × Prop => p.1) e) eq)

-- Explicit decoder. No group coordinate or charge label is used.
def decode (k : Nat) (negative : Bool) : Model :=
  if k = 1 then 1 else if k = 0 then (if negative then 0 else 3)
  else (if negative then 4 else 2)

theorem decode_correct (phase : Turn → P) (h : phase 0 ≠ phase 2) (t : Trial phase)
    (b : Bool) (hb : b = true ↔ readBit phase t) :
    decode (ringId t.model) b = t.model := by
  have he := Bool.eq_iff_iff.mpr (hb.trans (measured phase h t))
  rw [he]
  exact (by decide +kernel : ∀ m, decode (ringId m) (bit m) = m) _

end Boundary
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Boundary.characters
#print axioms Boundary.picks
#print axioms Boundary.intrinsic
#print axioms Boundary.norm
#print axioms Boundary.response
#print axioms Boundary.cancel
#print axioms Boundary.slide_forced
#print axioms Boundary.measured
#print axioms Boundary.necessary
#print axioms Boundary.minimum
#print axioms Boundary.decode_correct

namespace Boundary
variable {P : Type} [AddCommGroup P]

-- Two support points a x, b x project to a + rho b + x² in the balanced product.
-- The line crossing each factor is an arbitrary solution of the equivariance law.
def Equivariant (phase : Turn → P) (c : A) (u : A → P) :=
  ∀ a b, u (add a b) = phase (ev c a) + u b

theorem right_slide (phase : Turn → P) (s : Bool) (c : A) (u : A → P)
    (h : Equivariant phase c u) (a b : A) :
    u (add (rho s b) a) = phase (ev (act s c) b) + u a := by
  rw [h,characters.1]

theorem balanced (phase : Turn → P) (s : Bool) (c a b r : A)
    (unit u v : A → P) (hi : Equivariant phase c unit)
    (hu : Equivariant phase c u) (hv : Equivariant phase (act s c) v) :
    unit (add a (add (rho s b) r)) - unit 0 -
      ((u a - u 0) + (v b - v 0)) = phase (ev c r) := by
  rw [hi a,hi (rho s b),← characters.1 s c b,
      slide_forced _ _ _ hu,slide_forced _ _ _ hv,← slide_forced c unit phase hi r]
  abel

-- The formal square comparison in the decoder is the balanced two-slide ratio.
theorem boundary_evaluation (phase : Turn → P) (t : Trial phase) (a b : A)
    (u v : A → P) (hu : Equivariant phase t.charge u)
    (hv : Equivariant phase (act (shear t.model) t.charge) v) :
    let r := returned t.model t.point
    let s := shear t.model
    viaSquare t.gauge s t.charge (t.unit r - t.unit 0) -
        viaTensor t.gauge s t.charge =
      t.unit (add a (add (rho s b) r)) - t.unit 0 - ((u a - u 0) + (v b - v 0)) := by
  dsimp only
  rw [cancel,slide_forced _ _ _ t.equivariant,
      balanced phase _ _ _ _ _ _ _ _ t.equivariant hu hv]

theorem below :
    ¬ Rec (fun m => (ringId m,act (shear m))) id := by
  rw [necessary]
  exact fun h => h.1 rfl

-- In the quarter-turn model every state and choice of point can be realized.
theorem inhabited (m : Model) (a : A) :
    ∃ c, Pick (shear m) c ∧ ∀ d : A, ev c (add a d) = ev c a + ev c d := by
  obtain ⟨c,h⟩ := picks (shear m)
  exact ⟨c,h,characters.2.1 c a⟩
end Boundary
#print axioms Boundary.right_slide
#print axioms Boundary.balanced
#print axioms Boundary.boundary_evaluation
#print axioms Boundary.below
#print axioms Boundary.inhabited

namespace Boundary
variable {P : Type} [AddCommGroup P]

theorem realize (phase : Turn → P) (hom : ∀ i j, phase (i+j) = phase i + phase j)
    (m : Model) (p : A) (g : Gauge P) :
    ∃ t : Trial phase, t.model = m ∧ t.point = p ∧ t.gauge = g := by
  obtain ⟨c,h⟩ := picks (shear m)
  refine ⟨⟨m,p,c,fun _ => h,g,fun a => phase (ev c a),?_⟩,rfl,rfl,rfl⟩
  intro a b
  rw [characters.2.1,hom]

-- In the same domain as the sufficiency theorem, forgetting the comparison fails.
theorem deletion (phase : Turn → P) (hom : ∀ i j, phase (i+j) = phase i + phase j) :
    ¬ Rec (fun t : Trial phase => (ringId t.model,act (shear t.model))) Trial.model := by
  let g : Gauge P := ⟨fun _ => 0,0,0,0,0,0⟩
  intro f
  apply below
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro a b e
  obtain ⟨x,hx,_⟩ := realize phase hom a 0 g
  obtain ⟨y,hy,_⟩ := realize phase hom b 0 g
  change a = b
  rw [← hx,← hy]
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mp f x y
  simp only [hx,hy]
  exact e
end Boundary
#print axioms Boundary.realize
#print axioms Boundary.deletion
