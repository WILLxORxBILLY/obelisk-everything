import Obelisk.Recovery
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Sum
import Mathlib.Data.Fintype.Sigma
import Mathlib.GroupTheory.OrderOfElement

namespace Access

def Recovers {X Y Z : Type} (r : X → Y) (t : X → Z) :=
  ∃ d : {y // ∃ x, r x = y} → Z, ∀ x, d ⟨r x, x, rfl⟩ = t x

open Equiv
variable {S X Y T : Type}

theorem stillHidden (read : S → X) (target : S → T) (p : Perm S)
    (stable : ∀ w, target (p w) = target w) :
    Recovers (fun w => read (p w)) target ↔ Recovers read target := by
  simp only [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h x y e
    obtain ⟨u,rfl⟩ := p.surjective x
    obtain ⟨v,rfl⟩ := p.surjective y
    rw [stable,stable]
    exact h _ _ e
  · intro h x y e
    have z := h _ _ e
    rwa [stable,stable] at z

-- A finite reversible update cannot refine a fixed readout partition
-- strictly. If no old distinction goes missing, no new task is acquired.
theorem noFreeGain [Finite S] (r : S → X) (t : S → T) (p : Perm S)
    (keep : Recovers (fun w => r (p w)) r)
    (gain : Recovers (fun w => r (p w)) t) : Recovers r t := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres] at *
  have back (n : ℕ) (x y : S) :
      r ((p ^ n) x) = r ((p ^ n) y) → r x = r y := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [pow_succ',Perm.mul_apply,Perm.mul_apply]
      exact fun h => ih (keep _ _ h)
  intro x y e
  apply gain
  apply back (orderOf p - 1)
  rw [← Perm.mul_apply,← Perm.mul_apply,← pow_succ,Nat.sub_add_cancel (orderOf_pos p),
      pow_orderOf_eq_one]
  exact e

-- A task which two continuations can never separate cannot be accessed
-- by any one continuation. This includes the empty continuation.
def profile {I : Type} (r : S → X) (action : I → S → S) (w : S) (is : List I) :=
  r (is.foldl (fun s i => action i s) w)
theorem futureAccess {I : Type} (r : S → X) (action : I → S → S) (is : List I)
    (t : S → T) (gain : Recovers (fun w => profile r action w is) t) :
    Recovers (profile r action) t := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres] at *
  exact fun x y e => gain _ _ (congrFun e is)

-- Full output rectangle, no prepared blank. A common local answer is constant.
theorem shared (p : Perm (X × Y)) (t : X × Y → T)
    (left : Recovers (fun w => (p w).1) t)
    (right : Recovers (fun w => (p w).2) t) :
    ∀ x y, t x = t y := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres] at *
  intro x y
  obtain ⟨v,h⟩ := p.surjective ((p x).1,(p y).2)
  exact (left x v (by rw [h])).trans (right v y (by rw [h]))

-- Minimal repair for a nonconstant binary target hidden under a given reading.
theorem binaryRepair (r : S → X) (t : S → Bool) (hidden : ¬ Recovers r t)
    {Z : Type} [Fintype Z] (e : S → Z)
    (ok : Recovers (fun w => (r w,e w)) t) : 2 ≤ Fintype.card Z := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres] at *
  by_contra! small
  have ss := Fintype.card_le_one_iff_subsingleton.mp (show Fintype.card Z ≤ 1 by omega)
  exact hidden (fun x y h => ok x y (Prod.ext h (ss.elim _ _)))
theorem bitEnough (r : S → X) (t : S → Bool) : Recovers (fun w => (r w,t w)) t := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  exact fun _ _ e => congrArg Prod.snd e

-- Every label of a transitive local alphabet can occur above each invariant
-- answer, provided a common renaming commutes with the dynamics.
theorem anonymous {L : Type} (r : S → L) (p : Perm S) (t : S → T)
    (act : Perm L → S → S)
    (move : ∀ g w, r (act g w) = g (r w))
    (neutral : ∀ g w, p (act g w) = act g (p w))
    (inv : ∀ g w, t (act g w) = t w)
    (ok : Recovers (fun w => r (p w)) t) : ∀ x y, t x = t y := by
  classical
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres] at ok
  intro x y
  let g := Equiv.swap (r (p x)) (r (p y))
  have e : r (p (act g x)) = r (p y) := by rw [neutral,move]; exact Equiv.swap_apply_left _ _
  exact (inv g x).symm.trans (ok _ _ e)

-- Exact finite criterion for recording a binary target on one side.
section
variable [Fintype X] [Fintype Y] [Nonempty Y]
abbrev On {A : Type} (q : A → Bool) := {x // q x = true}
def localQ (q : X → Bool) (w : X × Y) := q w.1
def rows (q : X → Bool) : On (localQ (Y := Y) q) ≃ On q × Y where
  toFun w := (⟨w.val.1,w.property⟩,w.val.2)
  invFun u := ⟨(u.1.val,u.2),u.1.property⟩
  left_inv _ := rfl
  right_inv _ := rfl

omit [Nonempty Y] in theorem rowCount (q : X → Bool) :
    Fintype.card (On (localQ (Y := Y) q)) = Fintype.card (On q) * Fintype.card Y :=
  (Fintype.card_congr (rows q)).trans (Fintype.card_prod _ _)

theorem localCount (p : Perm (X × Y)) (t : X × Y → Bool)
    (ok : Recovers (fun w => (p w).1) t) :
    Fintype.card Y ∣ Fintype.card (On t) := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres] at ok
  obtain ⟨y⟩ := (inferInstance : Nonempty Y)
  let q := fun x => t (p.symm (x,y))
  have e (w : X × Y) : t w = localQ q (p w) := ok _ _ (by simp)
  let k : On t ≃ On (localQ (Y := Y) q) := Equiv.subtypeEquiv p (by
    intro w
    rw [e])
  rw [Fintype.card_congr k,rowCount]
  exact dvd_mul_left _ _

theorem possible (t : X × Y → Bool) :
    (∃ p : Perm (X × Y), Recovers (fun w => (p w).1) t) ↔
      Fintype.card Y ∣ Fintype.card (On t) := by
  classical
  constructor
  · rintro ⟨p,ok⟩
    exact localCount p t ok
  · rintro ⟨k,hk⟩
    have le := Fintype.card_le_of_injective (fun w : On t => w.val) Subtype.val_injective
    rw [hk,Fintype.card_prod,mul_comm (Fintype.card X)] at le
    have bound := Nat.le_of_mul_le_mul_left le (Fintype.card_pos (α := Y))
    obtain ⟨s,_,hs⟩ := Finset.exists_subset_card_eq
      (show k ≤ (Finset.univ : Finset X).card by simpa using bound)
    let q (x : X) : Bool := decide (x ∈ s)
    have cq : Fintype.card (On q) = k := by
      rw [Fintype.card_subtype]
      simpa [q] using hs
    let u : X × Y → Bool := localQ q
    have eq : Fintype.card (On t) = Fintype.card (On u) := by
      unfold u
      rw [rowCount,cq,hk,mul_comm]
    have compl (f : X × Y → Bool) :
        Fintype.card {w // f w = false} = Fintype.card (X × Y) - Fintype.card (On f) := by
      let e : {w // f w = false} ≃ {w // ¬ f w = true} :=
        Equiv.subtypeEquiv (Equiv.refl _) (by intro w; simp)
      exact (Fintype.card_congr e).trans (Fintype.card_subtype_compl (fun w => f w = true))
    have both (b : Bool) : Fintype.card {w // t w = b} = Fintype.card {w // u w = b} := by
      cases b
      · rw [compl,compl,eq]
      · exact eq
    let e (b : Bool) := Fintype.equivOfCardEq (both b)
    let p := Equiv.ofFiberEquiv (f := t) (g := u) e
    refine ⟨p,?_⟩
    rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
    intro x y same
    have h (w) : q (p w).1 = t w := Equiv.ofFiberEquiv_map e w
    rw [← h x,← h y,same]
end

namespace Bits
abbrev W := Bool × Bool
def diff (w : W) := w.1 != w.2
def mixed (f : W → Bool) : Prop :=
  (∃ x, f (x,false) ≠ f (x,true)) ∧ (∃ y, f (false,y) ≠ f (true,y))

theorem incomplete : ¬ Recovers Prod.fst diff ∧ ¬ Recovers Prod.snd diff := by
  simp only [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h => Bool.false_ne_true (h (false,false) (false,true) rfl),
    fun h => Bool.false_ne_true (h (false,false) (true,false) rfl)⟩

def transfer : Perm W where
  toFun w := (diff w,w.2)
  invFun w := (diff w,w.2)
  left_inv := by rintro ⟨_|_,_|_⟩ <;> rfl
  right_inv := by rintro ⟨_|_,_|_⟩ <;> rfl

theorem exposed : Recovers (fun w => (transfer w).1) diff ∧ Recovers transfer id := by
  simp only [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun _ _ h => h,fun _ _ h => transfer.injective h⟩

theorem independent (p : Perm W) (ok : Recovers (fun w => (p w).1) diff) :
    ¬ Recovers (fun w => (p w).2) diff := by
  intro h
  exact Bool.false_ne_true (shared p diff ok h (false,false) (true,false))

-- On four states three distinct inputs cannot all produce the same left bit.
theorem notThree (p : Perm W) (x y z : W) (h₁ : x ≠ y) (h₂ : x ≠ z) (h₃ : y ≠ z)
    (e : (p x).1 = (p y).1) (f : (p x).1 = (p z).1) : False := by
  have a : (p x).2 ≠ (p y).2 := fun h => h₁ (p.injective (Prod.ext e h))
  have b : (p x).2 ≠ (p z).2 := fun h => h₂ (p.injective (Prod.ext f h))
  have c : (p y).2 ≠ (p z).2 := fun h => h₃ (p.injective (Prod.ext (e.symm.trans f) h))
  revert a b c
  generalize (p x).2 = i, (p y).2 = j, (p z).2 = k
  cases i <;> cases j <;> cases k <;> decide

def table (a b c d : Bool) (w : W) :=
  if w.1 then (if w.2 then d else c) else (if w.2 then b else a)

theorem binaryTable (a b c d : Bool)
    (h₁ : a = b → a = c → False) (h₂ : a = b → a = d → False)
    (h₃ : a = c → a = d → False) (h₄ : b = c → b = d → False) :
    mixed (table a b c d) ↔ Recovers (table a b c d) diff := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  unfold mixed
  revert h₁ h₂ h₃ h₄
  simp only [Prod.forall, Bool.forall_bool, Bool.exists_bool]
  cases a <;> cases b <;> cases c <;> cases d <;> simp [table,diff]

theorem force (p : Perm W) :
    mixed (fun w => (p w).1) ↔ Recovers (fun w => (p w).1) diff := by
  let f := fun w => (p w).1
  have eq : f = table (f (false,false)) (f (false,true)) (f (true,false)) (f (true,true)) := by
    funext w
    rcases w with ⟨_|_,_|_⟩ <;> rfl
  change mixed f ↔ Recovers f diff
  rw [eq]
  exact binaryTable _ _ _ _
    (notThree p (false,false) (false,true) (true,false) (by decide) (by decide) (by decide))
    (notThree p (false,false) (false,true) (true,true) (by decide) (by decide) (by decide))
    (notThree p (false,false) (true,false) (true,true) (by decide) (by decide) (by decide))
    (notThree p (false,true) (true,false) (true,true) (by decide) (by decide) (by decide))

theorem noDoubleMix (p : Perm W) (h : mixed (fun w => (p w).1)) :
    ¬ mixed (fun w => (p w).2) :=
  fun e => independent p ((force p).mp h) ((force (p.trans (Equiv.prodComm _ _))).mp e)

end Bits

-- Three labels per field. When equal, rotate both forward. When different,
-- rotate both backward. The choice of cycle is part of this example.
namespace Three
inductive L where | a | b | c
  deriving DecidableEq
open L
def up : L → L | a => b | b => c | c => a
def down : L → L | a => c | b => a | c => b
abbrev W := L × L
def d (w : W) := decide (w.1 ≠ w.2)
def step (w : W) := if d w then (down w.1, down w.2) else (up w.1,up w.2)
theorem dynamic (w : W) :
    d (step w) = d w ∧ step (step (step w)) = w ∧ step w.swap = (step w).swap ∧
    (step w).1 ≠ w.1 ∧ (step w).2 ≠ w.2 := by
  rcases w with ⟨_|_|_,_|_|_⟩ <;> decide
def move : Perm W := ⟨step,fun w => step (step w),
  fun w => (dynamic w).2.1,fun w => (dynamic w).2.1⟩
theorem coupled :
    (move (a,a)).1 ≠ (move (a,b)).1 ∧ (move (a,a)).1 ≠ (move (b,a)).1 ∧
    (move (a,a)).2 ≠ (move (a,b)).2 ∧ (move (a,a)).2 ≠ (move (b,a)).2 := by decide

theorem hidden (n : ℕ) :
    ¬ Recovers (fun w => ((move ^ n) w).1) d ∧
    ¬ Recovers (fun w => ((move ^ n) w).2) d := by
  have e (w : W) : d ((move ^ n) w) = d w := by
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [pow_succ',Perm.mul_apply]
      exact (dynamic _).1.trans ih
  rw [stillHidden Prod.fst d _ e,stillHidden Prod.snd d _ e]
  simp only [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h => Bool.false_ne_true (h (a,a) (a,b) rfl),
    fun h => Bool.false_ne_true (h (a,a) (b,a) rfl)⟩
end Three

-- Two fields, each with one displayed bit and one internal tag.
-- The target is relative tag disagreement and is hidden even jointly.
namespace Tags
abbrev Field := Bool × Bool
abbrev W := Field × Field
def visible (w : W) := (w.1.1,w.2.1)
def q (w : W) := w.1.2 != w.2.2
theorem hidden : ¬ Recovers visible q := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  exact fun h => Bool.false_ne_true
    (h ((false,false),(false,false)) ((false,false),(false,true)) rfl)

-- A reciprocal interaction sensitive to q that fails to reveal it.
def mask (w : W) : W :=
  ((w.2.1 != q w,w.1.2),(w.1.1 != q w,w.2.2))
theorem masked (w : W) :
    mask (mask w) = w ∧ q (mask w) = q w ∧ mask w.swap = (mask w).swap := by
  rcases w with ⟨⟨_|_,_|_⟩,⟨_|_,_|_⟩⟩ <;> decide
def maskPerm : Perm W := ⟨mask,mask,fun w => (masked w).1,fun w => (masked w).1⟩
theorem dark (n : ℕ) : ¬ Recovers (fun w => visible ((maskPerm ^ n) w)) q := by
  have h (w : W) : q ((maskPerm ^ n) w) = q w := by
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [pow_succ',Perm.mul_apply]
      exact (masked _).2.1.trans ih
  exact fun e => hidden ((stillHidden visible q _ h).mp e)

-- Exchange the first display with the relative tag distinction.
def exchange (w : W) : W := ((q w, w.1.1 != w.2.2),w.2)
theorem trade (w : W) :
    exchange (exchange w) = w ∧ (exchange w).1.1 = q w ∧
    q (exchange w) = w.1.1 ∧ (exchange w).2 = w.2 := by
  rcases w with ⟨⟨_|_,_|_⟩,⟨_|_,_|_⟩⟩ <;> decide
def exchangePerm : Perm W := ⟨exchange,exchange,fun w => (trade w).1,fun w => (trade w).1⟩
theorem accessible : Recovers (fun w => (exchange w).1.1) q ∧ Recovers exchange id := by
  simp only [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun _ _ h => h,fun _ _ e => exchangePerm.injective e⟩
theorem displaced : ¬ Recovers (fun w => visible (exchange w)) visible := by
  apply fun keep => hidden (noFreeGain visible q exchangePerm keep ?_)
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  exact fun _ _ e => congrArg Prod.fst e

-- Tag renaming changes neither displayed response nor the exchange recipe.
def rename (w : W) : W := ((w.1.1,!w.1.2),(w.2.1,!w.2.2))
theorem neutral (w : W) :
    exchange (rename w) = rename (exchange w) ∧ mask (rename w) = rename (mask w) := by
  rcases w with ⟨⟨_|_,_|_⟩,⟨_|_,_|_⟩⟩ <;> decide
end Tags
end Access

namespace Access.Tags
open Equiv

-- The initial full product has sixteen cases. A source-preserving export
-- to the two displays can succeed on at most eight possible starting worlds.
-- The condition is imposed only on admitted starts.
theorem maxEight {I : Type} [Fintype I] (start : I → W)
    (distinct : Function.Injective start) (u : W → W) (reversible : Function.Injective u)
    (fixed : ∀ i, q (u (start i)) = q (start i))
    (ok : Recovers (fun i => visible (u (start i))) (fun i => q (start i))) :
    Fintype.card I ≤ 8 := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres] at ok
  let f := fun i => (visible (u (start i)), (u (start i)).2.2)
  have identify (w v : W) (d : visible w = visible v)
      (t : w.2.2 = v.2.2) (same : q w = q v) : w = v := by
    rcases w with ⟨⟨x,a⟩,⟨y,b⟩⟩
    rcases v with ⟨⟨z,c⟩,⟨l,k⟩⟩
    change b = k at t
    subst k
    obtain ⟨rfl,rfl⟩ := Prod.mk.inj d
    cases a <;> cases c <;> cases b <;> simp_all [q]
  have inj : Function.Injective f := by
    intro i j e
    have v : visible (u (start i)) = visible (u (start j)) := congrArg Prod.fst e
    apply distinct
    apply reversible
    have last := congrArg Prod.snd e
    exact identify _ _ v last (by rw [fixed,fixed]; exact ok _ _ v)
  simpa using Fintype.card_le_of_injective f inj

-- A prepared display, still within the original two fields, attains eight.
abbrev Prepared := Bool × Field
def clean (i : Prepared) : W := ((false,i.1),i.2)
def write (w : W) : W := ((w.1.1 != q w,w.1.2),w.2)
theorem writeSpec (w : W) :
    write (write w) = w ∧ q (write w) = q w ∧
    (write w).1.2 = w.1.2 ∧ (write w).2 = w.2 := by
  rcases w with ⟨⟨_|_,_|_⟩,⟨_|_,_|_⟩⟩ <;> decide

theorem eightAttained : Fintype.card Prepared = 8 ∧ Function.Injective clean ∧
    Function.Injective write ∧
    Recovers (fun i => (write (clean i)).1.1) (fun i => q (clean i)) := by
  refine ⟨by decide, ?_, ?_, ?_⟩
  · rintro ⟨a,b⟩ ⟨c,d⟩ h
    simpa [clean] using h
  · exact Function.LeftInverse.injective (g := write) (fun w => (writeSpec w).1)
  · rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
    have e (i : Prepared) : (write (clean i)).1.1 = q (clean i) := by simp [write,clean]
    intro x y h
    rwa [e,e] at h

theorem stillLatent : ¬ Recovers (fun i => visible (clean i)) (fun i => q (clean i)) := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  exact fun h => Bool.false_ne_true (h (false,(false,false)) (true,(false,false)) rfl)

theorem oldBitEnough :
    Recovers (fun w => (visible (exchange w), q (exchange w))) visible := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  intro x y h
  obtain ⟨v,e⟩ := Prod.mk.inj h
  rw [(trade x).2.2.1,(trade y).2.2.1] at e
  have second := congrArg Prod.snd v
  exact Prod.ext e second

theorem oldBitMinimum {R : Type} [Fintype R] (e : W → R)
    (ok : Recovers (fun w => (visible (exchange w), e w)) visible) :
    2 ≤ Fintype.card R := by
  by_contra! small
  have ss := Fintype.card_le_one_iff_subsingleton.mp (show Fintype.card R ≤ 1 by omega)
  apply displaced
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres] at *
  exact fun x y h => ok x y (Prod.ext h (ss.elim _ _))
end Access.Tags

namespace Access
open Equiv
-- An indefinitely stable record under repetitions of a finite reversible
-- encounter would have to survive a full return of the physical state.
theorem permanent {S X T : Type} [Finite S] (r : S → X) (t : S → T)
    (p : Perm S) (N : ℕ)
    (all : ∀ n ≥ N, Recovers (fun w => r ((p ^ n) w)) t) : Recovers r t := by
  have le := Nat.le_mul_of_pos_right N (orderOf_pos p)
  have h := all _ le
  rw [Nat.mul_comm] at h
  simpa only [pow_mul,pow_orderOf_eq_one,one_pow,Perm.one_apply] using h

namespace Tags
-- Even an entire one-party sequence fails for this reciprocal interaction.
def seq (w : W) (n : ℕ) := (maskPerm ^ n) w
theorem sequenceMatch (x y : W) (r : W → Bool)
    (same : r x = r y) (next : r (mask x) = r (mask y)) :
    (fun n => r (seq x n)) = (fun n => r (seq y n)) := by
  funext n
  induction n using Nat.twoStepInduction with
  | zero => exact same
  | one => exact next
  | more n ih _ =>
    have back (w : W) : seq w (n+2) = seq w n := by
      rw [seq,pow_add,Perm.mul_apply,pow_two,Perm.mul_apply]
      exact congrArg (maskPerm ^ n) (masked w).1
    rw [back,back y]
    exact ih

theorem localTrajectories :
    (¬ Recovers (fun w n => (seq w n).1.1) q) ∧
    (¬ Recovers (fun w n => (seq w n).2.1) q) := by
  simp only [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  let o : W := ((false,false),(false,false))
  constructor
  · intro h
    let x : W := ((false,false),(true,true))
    exact Bool.false_ne_true (h o x (sequenceMatch o x (fun w => w.1.1) rfl rfl))
  · intro h
    let x : W := ((true,true),(false,false))
    exact Bool.false_ne_true (h o x (sequenceMatch o x (fun w => w.2.1) rfl rfl))

-- Joint temporal comparison would work, if retained.
theorem twoTimes : Recovers (fun w => (w.2.1,(mask w).1.1)) q := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  intro x y e
  obtain ⟨h,k⟩ := Prod.mk.inj e
  change (x.2.1 != q x) = (y.2.1 != q y) at k
  rw [h] at k
  revert k
  generalize q x = i, q y = j, y.2.1 = b
  cases i <;> cases j <;> cases b <;> decide

end Tags
end Access
#print axioms Access.stillHidden
#print axioms Access.noFreeGain
#print axioms Access.futureAccess
#print axioms Access.shared
#print axioms Access.binaryRepair
#print axioms Access.bitEnough
#print axioms Access.anonymous
#print axioms Access.rowCount
#print axioms Access.localCount
#print axioms Access.possible
#print axioms Access.Bits.incomplete
#print axioms Access.Bits.exposed
#print axioms Access.Bits.independent
#print axioms Access.Bits.notThree
#print axioms Access.Bits.binaryTable
#print axioms Access.Bits.force
#print axioms Access.Bits.noDoubleMix
#print axioms Access.Three.dynamic
#print axioms Access.Three.coupled
#print axioms Access.Three.hidden
#print axioms Access.Tags.hidden
#print axioms Access.Tags.masked
#print axioms Access.Tags.dark
#print axioms Access.Tags.trade
#print axioms Access.Tags.accessible
#print axioms Access.Tags.displaced
#print axioms Access.Tags.neutral
#print axioms Access.Tags.maxEight
#print axioms Access.Tags.writeSpec
#print axioms Access.Tags.eightAttained
#print axioms Access.Tags.stillLatent
#print axioms Access.Tags.oldBitEnough
#print axioms Access.Tags.oldBitMinimum
#print axioms Access.permanent
#print axioms Access.Tags.sequenceMatch
#print axioms Access.Tags.localTrajectories
#print axioms Access.Tags.twoTimes
