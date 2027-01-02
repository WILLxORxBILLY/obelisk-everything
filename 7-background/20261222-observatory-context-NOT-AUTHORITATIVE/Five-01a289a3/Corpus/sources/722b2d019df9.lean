import Obelisk.Recovery
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Data.Fintype.EquivFin

namespace Reuse
open Equiv

def Recovers {X Y Z : Type} (r : X → Y) (t : X → Z) :=
  ∃ d : {y // ∃ x, r x = y} → Z, ∀ x, d ⟨r x, x, rfl⟩ = t x

-- S consists of future-answer profiles. A distinction is preserved iff
-- the old profile is recoverable from the updated profile.
variable {S : Type}
theorem preserved [Finite S] (f : S → S) :
    Recovers f id ↔ Function.Bijective f := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres,
    ← Finite.injective_iff_bijective]
  exact ⟨fun h _ _ e => h _ _ e, fun h _ _ e => h e⟩

-- P and M commute because these are pooled inputs. Reach from one blank.
structure Device (S : Type) where
  b : S
  p : Perm S
  m : Perm S
  comm : Commute p m
  reach : ∀ x, ∃ i j : ℕ, (p ^ i * m ^ j) b = x

namespace Device
variable (a : Device S)
def d := a.p * a.m
noncomputable def r := orderOf a.d

theorem returns (x : S) : (a.d ^ a.r) x = x := by
  rw [r, pow_orderOf_eq_one, Perm.one_apply]

-- Equality at the blank propagates through all pooled histories.
theorem atBlank {f g : Perm S} (fp : Commute f a.p) (fm : Commute f a.m)
    (gp : Commute g a.p) (gm : Commute g a.m) (h : f a.b = g a.b) : f = g := by
  apply Perm.ext
  intro x
  obtain ⟨i,j,rfl⟩ := a.reach x
  rw [← Perm.mul_apply, ((fp.pow_right i).mul_right (fm.pow_right j)).eq,
      ← Perm.mul_apply g, ((gp.pow_right i).mul_right (gm.pow_right j)).eq,
      Perm.mul_apply _ f, Perm.mul_apply _ g, h]

theorem dp : Commute a.d a.p := (Commute.refl a.p).mul_left a.comm.symm
theorem dm : Commute a.d a.m := a.comm.mul_left (Commute.refl a.m)

theorem free (x : S) : Function.Injective (fun i : Fin a.r => (a.d ^ i.val) x) := by
  intro i j e
  obtain ⟨k,l,rfl⟩ := a.reach x
  have slide (n : ℕ) : (a.d ^ n) ((a.p ^ k * a.m ^ l) a.b) =
      (a.p ^ k * a.m ^ l) ((a.d ^ n) a.b) := by
    rw [← Perm.mul_apply,
      (((a.dp.pow_right k).mul_right (a.dm.pow_right l)).pow_left n).eq, Perm.mul_apply]
  change (a.d ^ i.val) _ = (a.d ^ j.val) _ at e
  rw [slide,slide] at e
  have h := a.atBlank (a.dp.pow_left i.val) (a.dm.pow_left i.val)
    (a.dp.pow_left j.val) (a.dm.pow_left j.val) ((a.p ^ k * a.m ^ l).injective e)
  exact Fin.ext (pow_injOn_Iio_orderOf (x := a.d) i.isLt j.isLt h)

def orbit (x : S) : Set S := Set.range fun n : ℕ => (a.d ^ n) x
theorem mem (x : S) : x ∈ a.orbit x := ⟨0, by simp⟩
theorem erase [Finite S] (x : S) : a.orbit (a.d x) = a.orbit x := by
  ext y
  constructor
  · rintro ⟨n,rfl⟩
    exact ⟨n+1, by dsimp only; rw [pow_succ, Perm.mul_apply]⟩
  · rintro ⟨n,rfl⟩
    refine ⟨n+a.r-1, ?_⟩
    have pos : 0 < a.r := orderOf_pos _
    dsimp only
    rw [← Perm.mul_apply, ← pow_succ, Nat.sub_add_cancel (by omega), pow_add,
      Perm.mul_apply, a.returns]

theorem invariant {Y : Type} (f : S → Y) (h : ∀ x, f (a.d x) = f x)
    (n : ℕ) (x : S) : f ((a.d ^ n) x) = f x := by
  induction n with
  | zero => simp
  | succ n ih => rw [pow_succ', Perm.mul_apply, h, ih]

variable [Finite S]
theorem finest {Y : Type} (f : S → Y) :
    Recovers a.orbit f ↔ ∀ x, f (a.d x) = f x := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun h x => h _ _ (a.erase x)
  · intro h x y eq
    have hx := a.mem x
    rw [eq] at hx
    obtain ⟨n,rfl⟩ := hx
    exact a.invariant f h n y

omit [Finite S] in
theorem lower {Y R : Type} [Fintype R] (f : S → Y) (h : ∀ x, f (a.d x) = f x)
    (extra : S → R) (ok : Recovers (fun x => (f x, extra x)) id) :
    a.r ≤ Fintype.card R := by
  have he := (Obelisk.recovery_iff_constant_on_fibres _ _).mp ok
  have inj : Function.Injective (fun i : Fin a.r => extra ((a.d ^ i.val) a.b)) := by
    intro i j e
    apply a.free a.b
    exact he _ _ (Prod.ext ((a.invariant f h i.val a.b).trans
      (a.invariant f h j.val a.b).symm) e)
  simpa using Fintype.card_le_of_injective _ inj

open scoped Classical
noncomputable def base (o : Set S) : S :=
  if h : o.Nonempty then Classical.choose h else a.b

theorem indexExists (x : S) :
    ∃ i : Fin a.r, (a.d ^ i.val) x = a.base (a.orbit x) := by
  have ne : (a.orbit x).Nonempty := ⟨x,a.mem x⟩
  have h : a.base (a.orbit x) ∈ a.orbit x := by
    rw [base, dite_eq_left ne]
    exact Classical.choose_spec ne
  obtain ⟨n,hn⟩ := h
  exact ⟨⟨n % a.r, Nat.mod_lt _ (orderOf_pos _)⟩, (by
    change (a.d ^ (n % orderOf a.d)) x = _
    rw [pow_mod_orderOf]
    exact hn)⟩

noncomputable def index (x : S) := Classical.choose (a.indexExists x)

theorem attained : Recovers (fun x => (a.orbit x, a.index x)) id := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  intro x y e
  obtain ⟨ho,hi⟩ := Prod.mk.inj e
  have h : (a.d ^ (a.index x).val) x = a.base (a.orbit x) :=
    Classical.choose_spec (a.indexExists x)
  rw [ho,hi] at h
  exact (a.d ^ (a.index y).val).injective (h.trans (Classical.choose_spec (a.indexExists y)).symm)
end Device
end Reuse

namespace Reuse.Device
open Equiv
variable {S : Type} (a : Device S)

-- A mirror exchanges channel names and fixes the empty history.
structure Mirror where
  flip : Perm S
  blank : flip a.b = a.b
  plus : ∀ x, flip (a.p x) = a.m (flip x)
  minus : ∀ x, flip (a.m x) = a.p (flip x)
  invol : ∀ x, flip (flip x) = x

variable {a} (j : Mirror a)
theorem Mirror.central : Commute j.flip a.d := by
  apply Perm.ext
  intro x
  change j.flip (a.p (a.m x)) = a.d (j.flip x)
  rw [j.plus,j.minus,← Perm.mul_apply,← a.comm.eq]
  rfl

theorem Mirror.fixed (i : ℕ) : j.flip ((a.d ^ i) a.b) = (a.d ^ i) a.b := by
  rw [← Perm.mul_apply, (j.central.pow_right i).eq, Perm.mul_apply, j.blank]

theorem Mirror.uniqueFixed (h : ∀ x, j.flip x = x → x = a.b) : a.d = 1 := by
  apply a.atBlank a.dp a.dm (Commute.one_left _) (Commute.one_left _)
  exact h _ (by simpa using j.fixed 1)

include j
theorem Mirror.split (distinct : a.p a.b ≠ a.m a.b) (i k : ℕ) :
    (a.d ^ i) a.b ≠ (a.d ^ k) (a.p a.b) := by
  intro e
  have hf := j.fixed i
  rw [e, ← Perm.mul_apply, (j.central.pow_right k).eq, Perm.mul_apply, j.plus, j.blank] at hf
  exact distinct ((a.d ^ k).injective hf).symm

theorem Mirror.capacity [Fintype S] (distinct : a.p a.b ≠ a.m a.b) :
    2 * a.r ≤ Fintype.card S := by
  let f := fun t : Bool × Fin a.r => (a.d ^ t.2.val) (if t.1 then a.p a.b else a.b)
  have hi : Function.Injective f := by
    rintro ⟨u,i⟩ ⟨v,k⟩ e
    cases u <;> cases v
    · exact Prod.ext rfl (a.free a.b e)
    · exact False.elim (j.split distinct i.val k.val e)
    · exact False.elim (j.split distinct k.val i.val e.symm)
    · exact Prod.ext rfl (a.free (a.p a.b) e)
  simpa using Fintype.card_le_of_injective f hi

theorem Mirror.small [Fintype S] (distinct : a.p a.b ≠ a.m a.b)
    (small : Fintype.card S < 4) : a.d = 1 := by
  have c := j.capacity distinct
  have pos : 0 < a.r := orderOf_pos _
  have h : a.r = 1 := by omega
  have z := pow_orderOf_eq_one a.d
  change a.d ^ a.r = 1 at z
  rwa [h,pow_one] at z
end Reuse.Device

namespace Reuse.Device
open Equiv
variable {S : Type} {a : Device S} (j : Mirror a)

theorem Mirror.fixedTest (x : S) : j.flip (a.d x) = a.d x ↔ j.flip x = x := by
  rw [← Perm.mul_apply, j.central.eq, Perm.mul_apply]
  exact a.d.injective.eq_iff

-- Every permitted continuation commuting with the pair preserves invisibility.
theorem Mirror.future (x : S) (g : Perm S) (hg : Commute g a.d) :
    j.flip (g (a.d x)) = g (a.d x) ↔ j.flip (g x) = g x := by
  rw [← Perm.mul_apply g a.d, hg.eq, Perm.mul_apply, j.fixedTest]

theorem Mirror.allPooled (x : S) (i k : ℕ) :
    let g := a.p ^ i * a.m ^ k
    j.flip (g (a.d x)) = g (a.d x) ↔ j.flip (g x) = g x :=
  j.future x _ (((a.dp.pow_right i).mul_right (a.dm.pow_right k)).symm)

-- Even with arbitrary field values, swapping the two fixes precisely equality.
theorem inequality {L : Type} {b : Device (L × L)} (m : Mirror b)
    (swap : ∀ w, m.flip w = w.swap) (x : L × L) (i k : ℕ) :
    let g := b.p ^ i * b.m ^ k
    (g (b.d x)).1 ≠ (g (b.d x)).2 ↔ (g x).1 ≠ (g x).2 := by
  have e (w : L × L) : m.flip w = w ↔ w.1 = w.2 := by
    rw [swap]
    exact ⟨fun h => congrArg Prod.snd h, fun h => Prod.ext h.symm h⟩
  exact not_congr ((e _).symm.trans ((m.allPooled x i k).trans (e _)))

-- If profiles are already separated by these questions the pair is identity.
theorem Mirror.complete
    (sep : ∀ x y, (∀ i k : ℕ, let g := a.p ^ i * a.m ^ k
      j.flip (g x) = g x ↔ j.flip (g y) = g y) → x = y) : a.d = 1 := by
  exact Perm.ext fun x => sep _ _ (j.allPooled x)

end Reuse.Device

namespace Reuse
open Equiv
-- No reachability or finiteness is necessary for the fixed-point argument.
theorem pureTest {L : Type} (d g : L × L → L × L) (inj : Function.Injective d)
    (sym : ∀ x, (d x).swap = d x.swap) (h : ∀ x, g (d x) = d (g x)) (w : L × L) :
    (g (d w)).1 ≠ (g (d w)).2 ↔ (g w).1 ≠ (g w).2 := by
  have e (x : L × L) : x.swap = x ↔ x.1 = x.2 :=
    ⟨fun eq => congrArg Prod.snd eq, fun eq => Prod.ext eq.symm eq⟩
  rw [h, ne_eq, ne_eq, ← e, ← e (g w), sym, inj.eq_iff]

namespace Four
abbrev S := Bool × Bool
def p : Perm S := ⟨fun w => (!w.1,w.2),fun w => (!w.1,w.2),
  fun w => by simp,fun w => by simp⟩
def m : Perm S := ⟨fun w => (w.1,!w.2),fun w => (w.1,!w.2),
  fun w => by simp,fun w => by simp⟩
def dev : Device S where
  b := (false,false)
  p := p
  m := m
  comm := by apply Perm.ext; intro; rfl
  reach := by
    rintro ⟨_|_,_|_⟩
    · exact ⟨0,0,rfl⟩
    · exact ⟨0,1,rfl⟩
    · exact ⟨1,0,rfl⟩
    · exact ⟨1,1,rfl⟩

def mirror : dev.Mirror where
  flip := Equiv.prodComm _ _
  blank := rfl
  plus _ := rfl
  minus _ := rfl
  invol _ := rfl

def out (w : S) := w.1 || w.2
def answer (w : S) := (out w,out (p w),out (m w))

theorem faithful : Recovers answer id := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  rintro ⟨_|_,_|_⟩ ⟨_|_,_|_⟩ <;> decide

theorem noncancel : out (dev.d dev.b) ≠ out dev.b := by decide

theorem forcedMinimum {R : Type} [Fintype R] (f : S → R)
    (h : Recovers f answer) : 4 ≤ Fintype.card R := by
  have hf := (Obelisk.recovery_iff_constant_on_fibres _ _).mp h
  have ha := (Obelisk.recovery_iff_constant_on_fibres _ _).mp faithful
  have inj : Function.Injective f := fun x y eq => ha x y (hf x y eq)
  simpa [S] using Fintype.card_le_of_injective f inj

theorem repair {Y : Type} : ∀ f : S → Y, (∀ x, f (dev.d x) = f x) →
    ¬ Recovers f answer := by
  intro f h ok
  have e := (Obelisk.recovery_iff_constant_on_fibres _ _).mp ok _ _ (h dev.b)
  exact noncancel (congrArg Prod.fst e)

theorem recoverByBit : Recovers (fun w : S => (w.1 != w.2,w.1)) answer := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  rintro ⟨_|_,_|_⟩ ⟨_|_,_|_⟩ <;> decide
end Four
end Reuse

namespace Reuse.Three
open Equiv
inductive L where
  | a | b | c
  deriving DecidableEq
open L
instance : Fintype L := ⟨{a,b,c}, by intro x; cases x <;> simp⟩
def next : L → L | a => b | b => c | c => a
def prev : L → L | a => c | b => a | c => b
def step : Perm L := ⟨next,prev,by intro x; cases x <;> rfl,by intro x; cases x <;> rfl⟩
abbrev S := L × L
def p : Perm S := Equiv.prodCongr step (Equiv.refl _)
def m : Perm S := Equiv.prodCongr (Equiv.refl _) step

def dev : Device S where
  b := (a,a)
  p := p
  m := m
  comm := by apply Perm.ext; intro; rfl
  reach := by
    rintro ⟨_|_|_,_|_|_⟩
    · exact ⟨0,0,rfl⟩
    · exact ⟨0,1,rfl⟩
    · exact ⟨0,2,rfl⟩
    · exact ⟨1,0,rfl⟩
    · exact ⟨1,1,rfl⟩
    · exact ⟨1,2,rfl⟩
    · exact ⟨2,0,rfl⟩
    · exact ⟨2,1,rfl⟩
    · exact ⟨2,2,rfl⟩

def mirror : dev.Mirror where
  flip := Equiv.prodComm _ _
  blank := rfl
  plus _ := rfl
  minus _ := rfl
  invol _ := rfl

-- Only a relational question. The path a--b--c has no loops.
def other (w : S) : Bool := (decide (w.1 = b)) != (decide (w.2 = b))
theorem relation (x y : L) : other (x,x) = false ∧ other (x,y) = other (y,x) := by
  cases x <;> cases y <;> decide
def answers (q : S → Bool) (w : S) :=
  (q w, q (p w), q (p (p w)), q (m w), q (m (m w)))
theorem separated : Recovers (answers other) id := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  rintro ⟨_|_|_,_|_|_⟩ ⟨_|_|_,_|_|_⟩ <;> decide
theorem failure :
    other (dev.d (a,c)) ≠ other (a,c) := by decide
theorem threeReturns (w : S) : dev.d (dev.d (dev.d w)) = w ∧
    dev.d w ≠ w ∧ dev.d (dev.d w) ≠ w := by
  rcases w with ⟨_|_|_,_|_|_⟩ <;> decide
def unequal (w : S) := decide (w.1 ≠ w.2)
def code (w : S) := if w.1 = w.2 then a else if next w.1 = w.2 then b else c
theorem codeRead : Recovers (answers unequal) code := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  rintro ⟨_|_|_,_|_|_⟩ ⟨_|_|_,_|_|_⟩ <;> decide

theorem codeErase (w : S) : code (dev.d w) = code w := by
  rcases w with ⟨_|_|_,_|_|_⟩ <;> decide

theorem codeComplete : Recovers code dev.orbit := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  have h (x y : S) : code x = code y → x = y ∨ x = dev.d y ∨ x = dev.d (dev.d y) := by
    rcases x with ⟨_|_|_,_|_|_⟩ <;> rcases y with ⟨_|_|_,_|_|_⟩ <;> decide
  intro x y eq
  rcases h x y eq with rfl | rfl | rfl
  · rfl
  · exact dev.erase _
  · exact (dev.erase _).trans (dev.erase _)

theorem exactRepair {R : Type} [Fintype R] (f : S → R)
    (h : Recovers (fun w => (code w, f w)) id) : 3 ≤ Fintype.card R := by
  have he := (Obelisk.recovery_iff_constant_on_fibres _ _).mp h
  have inj : Function.Injective (fun x : L => f (x,x)) := by
    intro x y eq
    have hc : code (x,x) = code (y,y) := by simp [code]
    exact congrArg Prod.fst (show (x,x) = (y,y) from he _ _ (Prod.ext hc eq))
  have card : Fintype.card L = 3 := by decide
  rw [← card]
  exact Fintype.card_le_of_injective _ inj

theorem enough : Recovers (fun w : S => (code w,w.1)) id := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  rintro ⟨_|_|_,_|_|_⟩ ⟨_|_|_,_|_|_⟩ <;> decide

end Reuse.Three

namespace Reuse
open Equiv

-- Which symmetric irreflexive relations hide every common relabeling?
-- The nonempty case. Symmetry is not even needed.
theorem allRelabels {L : Type} (D : L → L → Prop) (none : ∀ x, ¬ D x x)
    (live : ∃ x y, D x y) :
    (∀ (u : Perm L) x y, D (u x) (u y) ↔ D x y) ↔
    (∀ x y, D x y ↔ x ≠ y) := by
  classical
  constructor
  · intro h x y
    constructor
    · intro pos eq
      exact none y (eq ▸ pos)
    · intro ne
      obtain ⟨a,b,ab⟩ := live
      have hn : a ≠ b := by intro e; exact none b (e ▸ ab)
      let u := Equiv.swap a x
      have ux : u a = x := Equiv.swap_apply_left _ _
      have bx : x ≠ u b := ux ▸ u.injective.ne hn
      let v := Equiv.swap (u b) y
      have vx : v x = x := Equiv.swap_apply_of_ne_of_ne bx ne
      have vb : v (u b) = y := Equiv.swap_apply_left _ _
      have e := (h v (u a) (u b)).mpr ((h u a b).mpr ab)
      rwa [ux,vx,vb] at e
  · intro h u x y
    rw [h,h,ne_eq,ne_eq,u.injective.eq_iff]

-- Positive repetitions also return, obstructing unbounded exact signed counts.
theorem noExactCount {S : Type} [Finite S] (p : Perm S) (b : S) :
    ¬ Recovers (fun n : ℕ => (p ^ n) b) id := by
  intro ok
  have h := (Obelisk.recovery_iff_constant_on_fibres _ _).mp ok (orderOf p) 0
  exact (Nat.ne_of_gt (orderOf_pos p)) (h (by simp [pow_orderOf_eq_one]))

end Reuse

namespace Reuse.Three

open L
def profile (q : S → Bool) (w : S) (i k : ℕ) : Bool := q ((p ^ i * m ^ k) w)

theorem access (q : S → Bool) (x y : S) (h : profile q x = profile q y) :
    answers q x = answers q y := by
  have e (i k : ℕ) := congrFun (congrFun h i) k
  exact Prod.ext (e 0 0) (Prod.ext (e 1 0) (Prod.ext (e 2 0)
    (Prod.ext (e 0 1) (e 0 2))))

theorem allNine : Recovers (profile other) id := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  exact fun x y h => (Obelisk.recovery_iff_constant_on_fibres _ _).mp separated x y
    (access _ x y h)

theorem fullCode : Recovers (profile unequal) code := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  exact fun x y h => (Obelisk.recovery_iff_constant_on_fibres _ _).mp codeRead x y
    (access _ x y h)

theorem fullCancellation (x : S) : profile unequal (dev.d x) = profile unequal x := by
  funext i k
  exact decide_eq_decide.mpr (Device.inequality mirror (fun _ => rfl) x i k)

theorem completeCode : Recovers code (profile unequal) := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  intro x y e
  have h := (Obelisk.recovery_iff_constant_on_fibres _ _).mp codeComplete x y e
  exact (Obelisk.recovery_iff_constant_on_fibres _ _).mp
    ((dev.finest _).mpr fullCancellation) x y h

theorem threeCodes : Function.Surjective code := by
  rintro (_|_|_)
  · exact ⟨(a,a),rfl⟩
  · exact ⟨(a,b),rfl⟩
  · exact ⟨(a,c),rfl⟩

theorem nineMinimum {R : Type} [Fintype R] (read : S → R)
    (h : Recovers read (profile other)) : 9 ≤ Fintype.card R := by
  have he := (Obelisk.recovery_iff_constant_on_fibres _ _).mp h
  have ha := (Obelisk.recovery_iff_constant_on_fibres _ _).mp allNine
  have inj : Function.Injective read := fun x y eq => ha x y (he x y eq)
  have count : Fintype.card S = 9 := by decide
  rw [← count]
  exact Fintype.card_le_of_injective _ inj

theorem threeMinimum {R : Type} [Fintype R] (read : S → R)
    (h : Recovers read (profile unequal)) : 3 ≤ Fintype.card R := by
  have he := (Obelisk.recovery_iff_constant_on_fibres _ _).mp h
  have ha := (Obelisk.recovery_iff_constant_on_fibres _ _).mp fullCode
  have e (x : L) : code (a,x) = x := by cases x <;> rfl
  have inj : Function.Injective (fun x => read (a,x)) := by
    intro x y eq
    exact (e x).symm.trans ((ha _ _ (he _ _ eq)).trans (e y))
  have card : Fintype.card L = 3 := by decide
  rw [← card]
  exact Fintype.card_le_of_injective _ inj

theorem blankFuture :
    other dev.b = other (dev.d dev.b) ∧
    other (m (m dev.b)) ≠ other (m (m (dev.d dev.b))) := by decide

end Reuse.Three
#print axioms Reuse.preserved
#print axioms Reuse.Device.returns
#print axioms Reuse.Device.atBlank
#print axioms Reuse.Device.dp
#print axioms Reuse.Device.dm
#print axioms Reuse.Device.free
#print axioms Reuse.Device.mem
#print axioms Reuse.Device.erase
#print axioms Reuse.Device.invariant
#print axioms Reuse.Device.finest
#print axioms Reuse.Device.lower
#print axioms Reuse.Device.indexExists
#print axioms Reuse.Device.attained
#print axioms Reuse.Device.Mirror.central
#print axioms Reuse.Device.Mirror.fixed
#print axioms Reuse.Device.Mirror.uniqueFixed
#print axioms Reuse.Device.Mirror.split
#print axioms Reuse.Device.Mirror.capacity
#print axioms Reuse.Device.Mirror.small
#print axioms Reuse.Device.Mirror.fixedTest
#print axioms Reuse.Device.Mirror.future
#print axioms Reuse.Device.Mirror.allPooled
#print axioms Reuse.Device.inequality
#print axioms Reuse.Device.Mirror.complete
#print axioms Reuse.pureTest
#print axioms Reuse.Four.faithful
#print axioms Reuse.Four.noncancel
#print axioms Reuse.Four.forcedMinimum
#print axioms Reuse.Four.repair
#print axioms Reuse.Four.recoverByBit
#print axioms Reuse.Three.relation
#print axioms Reuse.Three.separated
#print axioms Reuse.Three.failure
#print axioms Reuse.Three.threeReturns
#print axioms Reuse.Three.codeRead
#print axioms Reuse.Three.codeErase
#print axioms Reuse.Three.codeComplete
#print axioms Reuse.Three.exactRepair
#print axioms Reuse.Three.enough
#print axioms Reuse.allRelabels
#print axioms Reuse.noExactCount
#print axioms Reuse.Three.access
#print axioms Reuse.Three.allNine
#print axioms Reuse.Three.fullCode
#print axioms Reuse.Three.fullCancellation
#print axioms Reuse.Three.completeCode
#print axioms Reuse.Three.threeCodes
#print axioms Reuse.Three.nineMinimum
#print axioms Reuse.Three.threeMinimum
#print axioms Reuse.Three.blankFuture
