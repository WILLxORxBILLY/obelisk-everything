import Obelisk.Recovery
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Sum
import Mathlib.Data.Fintype.Sigma
import Mathlib.GroupTheory.OrderOfElement

namespace Relay

def Recovers {X Y Z : Type} (r : X → Y) (t : X → Z) :=
  ∃ d : {y // ∃ x, r x = y} → Z, ∀ x, d ⟨r x, x, rfl⟩ = t x

open Equiv
variable {S X Y T : Type}

-- Holding all inputs possible, any protocol with an injective endpoint
-- in the original finite space keeps the same recoverability of invariants.
theorem unchanged [Finite S] (f : S → S) (r : S → X) (t : S → T)
    (preserve : Recovers f id) (stable : ∀ s, t (f s) = t s) :
    Recovers (fun s => r (f s)) t ↔ Recovers r t := by
  simp only [Recovers,Obelisk.recovery_iff_constant_on_fibres] at *
  have inj : Function.Injective f := fun _ _ h => preserve _ _ h
  have onto := Finite.injective_iff_surjective.mp inj
  constructor
  · intro h x y e
    obtain ⟨u,rfl⟩ := onto x
    obtain ⟨v,rfl⟩ := onto y
    rw [stable,stable]
    exact h _ _ e
  · intro h x y e
    have a := h _ _ e
    rwa [stable,stable] at a

-- No transition can send the full finite domain into a proper preparation
-- region while retaining recoverability of the full input.
theorem noReset [Finite S] (f : S → S) (region : S → Prop)
    (all : ∀ w, region (f w)) (outside : ∃ w, ¬region w) : ¬ Recovers f id := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  intro h
  have inj : Function.Injective f := fun _ _ e => h _ _ e
  obtain ⟨w,no⟩ := outside
  obtain ⟨v,rfl⟩ := Finite.injective_iff_surjective.mp inj w
  exact no (all v)

namespace Moving
abbrev W := Bool × Bool
def other (w : W) := w.1 != w.2
def step (w : W) : W := (w.2,other w)

theorem rotate (w : W) :
    (step w).2 = other w ∧ (step (step w)).1 = other w ∧
    other (step w) = w.1 ∧ step (step (step w)) = w := by
  rcases w with ⟨_|_,_|_⟩ <;> decide
theorem kept : Recovers step id := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  intro x y e
  exact (rotate x).2.2.2.symm.trans
    ((congrArg (fun z => step (step z)) e).trans (rotate y).2.2.2)
end Moving

-- Fields are (display, internal tag). No hidden phase variable.
abbrev Field := Bool × Bool
abbrev W := Field × Field
def left (w : W) := w.1.1
def right (w : W) := w.2.1
def visible (w : W) := (left w,right w)
def q (w : W) := w.1.2 != w.2.2
def ready (w : W) := left w = right w
def B (w : W) := right w = q w
def A (w : W) := left w = q w
instance (w : W) : Decidable (ready w) := inferInstanceAs (Decidable (left w = right w))
instance (w : W) : Decidable (B w) := inferInstanceAs (Decidable (right w = q w))
instance (w : W) : Decidable (A w) := inferInstanceAs (Decidable (left w = q w))

-- Choosing the next display by comparison: equal displays expose q,
-- different displays expose its opposite.
def step (w : W) : W :=
  ((right w, w.1.2), (if ready w then q w else !(q w),w.2.2))

theorem stable (w : W) :
    (step w).1.2 = w.1.2 ∧ (step w).2.2 = w.2.2 ∧ q (step w) = q w := by
  rcases w with ⟨⟨_|_,_|_⟩,⟨_|_,_|_⟩⟩ <;> decide

theorem cycle (w : W) :
    step (step (step w)) = w ∧ (B (step w) ↔ ready w) ∧
    (A (step w) ↔ B w) ∧ (ready (step w) ↔ A w) := by
  rcases w with ⟨⟨_|_,_|_⟩,⟨_|_,_|_⟩⟩ <;> decide

theorem mirror (w : W) : (step w.swap).swap = step (step w) := by
  rcases w with ⟨⟨_|_,_|_⟩,⟨_|_,_|_⟩⟩ <;> decide

theorem kept : Recovers step id := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  intro x y e
  exact (cycle x).1.symm.trans ((congrArg (fun z => step (step z)) e).trans (cycle y).1)

def perm : Perm W := ⟨step,fun w => step (step w),fun w => (cycle w).1,fun w => (cycle w).1⟩
theorem stableN (w : W) (n : ℕ) : q ((perm ^ n) w) = q w := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [pow_succ', Perm.mul_apply]
    exact (stable _).2.2.trans ih

theorem hidden : ¬ Recovers visible q := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  exact fun h => Bool.false_ne_true
    (h ((false,false),(false,false)) ((false,false),(false,true)) rfl)

theorem hiddenN (n : ℕ) : ¬ Recovers (fun w => visible ((perm ^ n) w)) q := by
  apply mt (unchanged (perm ^ n) visible q _ (fun w => stableN w n)).mp hidden
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  exact fun _ _ e => (perm ^ n).injective e

theorem neverWaitLong (w : W) : ready w ∨ ready (step w) ∨ ready (step (step w)) := by
  rcases w with ⟨⟨_|_,_|_⟩,⟨_|_,_|_⟩⟩ <;> decide

theorem fixed (w : W) : step w = w ↔ ready w ∧ B w := by
  rcases w with ⟨⟨_|_,_|_⟩,⟨_|_,_|_⟩⟩ <;> decide

theorem fromReady (w : W) (h : ready w) :
    right (step w) = q w ∧ left (step (step w)) = q w ∧
    step (step (step w)) = w := by
  have hb := (cycle w).2.1.mpr h
  have ha := (cycle (step w)).2.2.1.mpr hb
  exact ⟨hb.trans (stable w).2.2,ha.trans
    ((stable (step w)).2.2.trans (stable w).2.2),(cycle w).1⟩

abbrev Ready := {w : W // ready w}
theorem size : Fintype.card W = 16 ∧ Fintype.card Ready = 8 := by decide

theorem quiet : ¬ Recovers (fun w : Ready => visible w.val) (fun w => q w.val) := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  exact fun h => Bool.false_ne_true
    (h ⟨((false,false),(false,false)),rfl⟩ ⟨((false,false),(false,true)),rfl⟩ rfl)

theorem registered :
    Recovers (fun w : Ready => right (step w.val)) (fun w => q w.val) ∧
    Recovers (fun w : Ready => left (step (step w.val))) (fun w => q w.val) := by
  simp only [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro x y h
    rwa [(fromReady _ x.property).1,(fromReady _ y.property).1] at h
  · intro x y h
    rwa [(fromReady _ x.property).2.1,(fromReady _ y.property).2.1] at h

-- A specified direction is essential: exchange conjugates this step to
-- its inverse. A rule commuting with exchange cannot perform the same
-- first export for every preparation.
theorem symmetricImpossible (f : W → W) (sym : ∀ w, f w.swap = (f w).swap)
    (tags : ∀ w, (f w).1.2 = w.1.2 ∧ (f w).2.2 = w.2.2)
    (keep : Recovers f id) (showB : ∀ w, ready w → right (f w) = q w) : False := by
  let x : W := ((false,false),(false,false))
  let y : W := ((true,false),(true,false))
  have both (w : W) (h : ready w) (fix : w.swap = w) : left (f w) = q w := by
    have e := sym w
    rw [fix] at e
    exact (congrArg left e).trans (showB w h)
  have e : f x = f y := by
    refine Prod.ext (Prod.ext ?_ ?_) (Prod.ext ?_ ?_)
    · exact (both x rfl rfl).trans (both y rfl rfl).symm
    · exact (tags x).1.trans (tags y).1.symm
    · exact (showB x rfl).trans (showB y rfl).symm
    · exact (tags x).2.trans (tags y).2.symm
  have bad : x = y := (Obelisk.recovery_iff_constant_on_fibres _ _).mp keep _ _ e
  exact Bool.false_ne_true (congrArg left bad)

-- Binary indicators specify each display uniquely once the tags are fixed.
theorem specified (u : W → W)
    (tags : ∀ w, (u w).1.2 = w.1.2 ∧ (u w).2.2 = w.2.2)
    (first : ∀ w, B (u w) ↔ ready w)
    (second : ∀ w, A (u w) ↔ B w) : u = step := by
  have unique (a b c : Bool) (e : a = c ↔ b = c) : a = b := by
    revert e
    cases a <;> cases b <;> cases c <;> decide
  funext w
  have same : q (u w) = q (step w) := by
    rw [(stable w).2.2,q,(tags w).1,(tags w).2]
    rfl
  have l := (second w).trans (cycle w).2.2.1.symm
  have r := (first w).trans (cycle w).2.1.symm
  unfold A at l
  unfold B at r
  rw [same] at l r
  exact Prod.ext (Prod.ext (unique _ _ _ l) (tags w).1) (Prod.ext (unique _ _ _ r) (tags w).2)

-- First hitting is a many-to-one map if one discards the stopping delay.
def wait (w : W) : Fin 3 := if ready w then 0 else if ready (step w) then 1 else 2
def align (w : W) := if ready w then w else if ready (step w) then step w else step (step w)
def undo (w : W) (i : Fin 3) := if i = 0 then w else if i = 1 then step (step w) else step w

theorem hit (w : W) :
    ready (align w) ∧ q (align w) = q w ∧ undo (align w) (wait w) = w := by
  rcases w with ⟨⟨_|_,_|_⟩,⟨_|_,_|_⟩⟩ <;> decide

theorem lost : ¬ Recovers align id :=
  noReset align ready (fun w => (hit w).1) ⟨((false,false),(true,false)),by decide⟩

def together : W := ((true,false),(true,false))
def threeStarts (i : Fin 3) := undo together i
theorem three (i : Fin 3) : align (threeStarts i) = together ∧ wait (threeStarts i) = i := by
  have h : ∀ j : Fin 3, align (threeStarts j) = together ∧ wait (threeStarts j) = j := by decide
  exact h i

theorem delayMin {R : Type} [Fintype R] (e : W → R)
    (ok : Recovers (fun w => (align w,e w)) id) : 3 ≤ Fintype.card R := by
  have h := (Obelisk.recovery_iff_constant_on_fibres _ _).mp ok
  have inj : Function.Injective (fun i => e (threeStarts i)) := by
    intro i j eq
    have s : threeStarts i = threeStarts j := h _ _
      (Prod.ext ((three i).1.trans (three j).1.symm) eq)
    exact (three i).2.symm.trans ((congrArg wait s).trans (three j).2)
  simpa using Fintype.card_le_of_injective _ inj

theorem delayEnough : Recovers (fun w => (align w,wait w)) id := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  intro x y h
  have e := (hit x).2.2
  rw [(Prod.mk.inj h).1,(Prod.mk.inj h).2,(hit y).2.2] at e
  exact e.symm

-- Three observations from either side identify q; two do not.
def two (r : W → Bool) (w : W) := (r w,r (step w))
def threeRead (r : W → Bool) (w : W) := (two r w,r (step (step w)))
def decode (v : (Bool × Bool) × Bool) := if v.1.1 = v.1.2 then v.2 else !v.2
theorem temporal (w : W) :
    decode (threeRead left w) = q w ∧ decode (threeRead right w) = q w := by
  rcases w with ⟨⟨_|_,_|_⟩,⟨_|_,_|_⟩⟩ <;> decide

theorem threeEnough : Recovers (threeRead left) q ∧ Recovers (threeRead right) q := by
  simp only [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun x y e => (temporal x).1.symm.trans ((congrArg decode e).trans (temporal y).1),
    fun x y e => (temporal x).2.symm.trans ((congrArg decode e).trans (temporal y).2)⟩
theorem twoFail : ¬ Recovers (two left) q ∧ ¬ Recovers (two right) q := by
  simp only [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  let x : W := ((false,false),(false,false))
  exact ⟨fun h => Bool.false_ne_true (h x ((false,false),(false,true)) rfl),
    fun h => Bool.false_ne_true (h x ((true,true),(false,false)) rfl)⟩
end Relay

namespace Relay

-- Readiness has full projections, including tags, but is not a product.
theorem fullProjection (f : Field) (h : Bool) :
    (∃ w : Ready, w.val.1 = f ∧ q w.val = h) ∧
    (∃ w : Ready, w.val.2 = f ∧ q w.val = h) := by
  constructor
  · refine ⟨⟨(f,(f.1,f.2 != h)),rfl⟩,rfl,?_⟩
    cases f with | mk x y => cases y <;> cases h <;> rfl
  · refine ⟨⟨((f.1,f.2 != h),f),rfl⟩,rfl,?_⟩
    cases f with | mk x y => cases y <;> cases h <;> rfl

theorem noPrivateSignal :
    ¬ Recovers (Prod.fst : W → Field) ready ∧ ¬ Recovers (Prod.snd : W → Field) ready := by
  simp only [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  let z : W := ((false,false),(false,false))
  constructor
  · intro h
    have e := h z ((false,false),(true,false)) rfl
    exact Bool.false_ne_true (show ready ((false,false),(true,false)) from e.mp rfl)
  · intro h
    have e := h z ((true,false),(false,false)) rfl
    exact Bool.false_ne_true (Eq.symm (show ready ((true,false),(false,false)) from e.mp rfl))

-- An initial subset supporting a nondestructive record on B can have
-- at most eight distinct inputs; there are eight ready states.
theorem bound {I : Type} [Fintype I] (start : I → W)
    (f : W → W) (keep : Recovers (fun i => f (start i)) id)
    (stableQ : ∀ i, q (f (start i)) = q (start i))
    (expose : Recovers (fun i => right (f (start i))) (fun i => q (start i))) :
    Fintype.card I ≤ 8 := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres] at keep expose
  let label (w : W) := (left w, right w, w.2.2)
  have sep (w v : W) (a : label w = label v) (b : q w = q v) : w = v := by
    rcases w with ⟨⟨x,i⟩,⟨y,j⟩⟩
    rcases v with ⟨⟨z,k⟩,⟨t,l⟩⟩
    change (x,y,j) = (z,t,l) at a
    simp only [Prod.mk.injEq] at a
    obtain ⟨rfl,rfl,rfl⟩ := a
    cases i <;> cases k <;> cases j <;> simp_all [q]
  have hi : Function.Injective (fun i => label (f (start i))) := by
    intro i j e
    have er : right (f (start i)) = right (f (start j)) := (Prod.mk.inj (Prod.mk.inj e).2).1
    exact keep i j (sep _ _ e (by rw [stableQ,stableQ]; exact expose i j er))
  simpa using Fintype.card_le_of_injective _ hi
end Relay

namespace Relay
-- Waiting extra cycles cannot avoid the three-way collision.
open Equiv
theorem alignInvariant (w : W) : align (step w) = align w := by
  rcases w with ⟨⟨_|_,_|_⟩,⟨_|_,_|_⟩⟩ <;> decide

theorem anyStop (n : W → ℕ) (ends : ∀ w, ready ((perm ^ n w) w)) :
    (fun w => (perm ^ n w) w) = align := by
  have inv (k : ℕ) (w : W) : align ((perm ^ k) w) = align w := by
    induction k with
    | zero => rfl
    | succ k ih =>
      rw [pow_succ',Perm.mul_apply]
      exact (alignInvariant _).trans ih
  funext w
  have e := inv (n w) w
  exact (show (perm ^ n w) w = align ((perm ^ n w) w) by
    simp only [align,ends w,ite_true]).trans e

theorem repeatReady (n : ℕ) (w : W) : (perm ^ (3*n)) w = w := by
  have cube : perm ^ 3 = 1 := by
    apply Perm.ext
    intro x
    exact (cycle x).1
  rw [pow_mul,cube,one_pow,Perm.one_apply]
end Relay
#print axioms Relay.unchanged
#print axioms Relay.noReset
#print axioms Relay.Moving.rotate
#print axioms Relay.Moving.kept
#print axioms Relay.stable
#print axioms Relay.cycle
#print axioms Relay.mirror
#print axioms Relay.kept
#print axioms Relay.stableN
#print axioms Relay.hidden
#print axioms Relay.hiddenN
#print axioms Relay.neverWaitLong
#print axioms Relay.fixed
#print axioms Relay.fromReady
#print axioms Relay.size
#print axioms Relay.quiet
#print axioms Relay.registered
#print axioms Relay.symmetricImpossible
#print axioms Relay.specified
#print axioms Relay.hit
#print axioms Relay.lost
#print axioms Relay.three
#print axioms Relay.delayMin
#print axioms Relay.delayEnough
#print axioms Relay.temporal
#print axioms Relay.threeEnough
#print axioms Relay.twoFail
#print axioms Relay.fullProjection
#print axioms Relay.noPrivateSignal
#print axioms Relay.bound
#print axioms Relay.alignInvariant
#print axioms Relay.anyStop
#print axioms Relay.repeatReady

namespace Relay
open Equiv
abbrev Code := Bool × Bool × Bool
def code (w : W) : Code := (left w,right w,q w)
def update (v : Code) : Code := (v.2.1, if v.1 = v.2.1 then v.2.2 else !v.2.2, v.2.2)
def stream (r : W → Bool) (w : W) (n : ℕ) := r ((perm ^ n) w)

theorem factor (w : W) : code (step w) = update (code w) := by
  rcases w with ⟨⟨_|_,_|_⟩,⟨_|_,_|_⟩⟩ <;> decide

theorem fromCode (r : W → Bool) (side : r = left ∨ r = right) :
    Recovers code (stream r) := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  intro x y h
  funext n
  have e : code ((perm ^ n) x) = code ((perm ^ n) y) := by
    induction n with
    | zero => exact h
    | succ n ih =>
      rw [pow_succ',Perm.mul_apply,Perm.mul_apply]
      exact (factor _).trans ((congrArg update ih).trans (factor _).symm)
  rcases side with rfl|rfl
  · exact congrArg (fun v : Code => v.1) e
  · exact congrArg (fun v : Code => v.2.1) e

def reconstructLeft (v : (Bool × Bool) × Bool) : Code := (v.1.1,v.1.2,decode v)
def reconstructRight (v : (Bool × Bool) × Bool) : Code := (v.2,v.1.1,decode v)
theorem reconstruct (w : W) :
    reconstructLeft (threeRead left w) = code w ∧
    reconstructRight (threeRead right w) = code w := by
  rcases w with ⟨⟨_|_,_|_⟩,⟨_|_,_|_⟩⟩ <;> decide

theorem toCode (r : W → Bool) (side : r = left ∨ r = right) :
    Recovers (stream r) code := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  intro x y h
  have e : threeRead r x = threeRead r y :=
    Prod.ext (Prod.ext (congrFun h 0) (congrFun h 1)) (congrFun h 2)
  rcases side with rfl|rfl
  · exact (reconstruct x).1.symm.trans ((congrArg reconstructLeft e).trans (reconstruct y).1)
  · exact (reconstruct x).2.symm.trans ((congrArg reconstructRight e).trans (reconstruct y).2)

def realize (v : Code) : W := ((v.1,v.2.2),(v.2.1,false))
theorem allCodes (v : Code) : code (realize v) = v := by
  rcases v with ⟨_|_,_|_,_|_⟩ <;> decide

theorem eightMinimum (r : W → Bool) (side : r = left ∨ r = right)
    {R : Type} [Fintype R] (f : W → R) (ok : Recovers f (stream r)) :
    8 ≤ Fintype.card R := by
  have e := (Obelisk.recovery_iff_constant_on_fibres _ _).mp ok
  have h := (Obelisk.recovery_iff_constant_on_fibres _ _).mp (toCode r side)
  have inj : Function.Injective (fun v => f (realize v)) := by
    intro i j eq
    have k := h _ _ (e (realize i) (realize j) eq)
    rwa [allCodes,allCodes] at k
  simpa [Code] using Fintype.card_le_of_injective _ inj

#print axioms factor
#print axioms fromCode
#print axioms reconstruct
#print axioms toCode
#print axioms allCodes
#print axioms eightMinimum
end Relay
