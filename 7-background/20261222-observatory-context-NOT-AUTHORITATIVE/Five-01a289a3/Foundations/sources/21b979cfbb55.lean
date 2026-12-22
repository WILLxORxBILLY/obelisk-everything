import Obelisk.Recovery
import Feedback
namespace Aperture
open Cross (Rec)
variable {X Y Z : Type}
def grows (U : X → X) (r : X → Y) :=
  Rec (r ∘ U) r ∧ ¬Rec r (r ∘ U)
def step (U : X → X) : Nat → X → X
  | 0 => id
  | n+1 => U ∘ step U n

theorem tests (r : X → Y) (q : X → Z) :
    Rec q r ↔ ∀ p : X → Bool, Rec r p → Rec q p := by
  classical
  constructor
  · intro h p hp
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro x y e
    exact (Obelisk.recovery_iff_constant_on_fibres _ _).mp hp x y
      ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h x y e)
  · intro h
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro x y e
    let p := fun t => decide (r x = r t)
    have hp : Rec r p := by
      apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
      intro i j ij
      simp [p,ij]
    have hx := (Obelisk.recovery_iff_constant_on_fibres _ _).mp (h p hp) x y e
    simpa [p] using hx

theorem crossing (U : X → X) (r : X → Y) :
    grows U r ↔ (∀ x y, r (U x) = r (U y) → r x = r y) ∧
      ∃ x y, r x = r y ∧ r (U x) ≠ r (U y) := by
  classical
  simp only [grows,Rec,Obelisk.recovery_iff_constant_on_fibres]
  simp

theorem propagate (U : X → X) (r : X → Y) (onto : ∀ y, ∃ x, U x = y)
    (h : grows U r) (n : Nat) :
    Rec (r ∘ step U (n+1)) (r ∘ step U n) ∧
    ¬Rec (r ∘ step U n) (r ∘ step U (n+1)) := by
  obtain ⟨keep,x,y,e,d⟩ := (crossing U r).mp h
  have sur : ∀ z, ∃ w, step U n w = z := by
    clear x y e d
    induction n with
    | zero => exact fun z => ⟨z,rfl⟩
    | succ n ih =>
      intro z
      obtain ⟨i,hi⟩ := onto z
      obtain ⟨j,hj⟩ := ih i
      exact ⟨j,(congrArg U hj).trans hi⟩
  obtain ⟨i,hi⟩ := sur x
  obtain ⟨j,hj⟩ := sur y
  constructor
  · exact (Obelisk.recovery_iff_constant_on_fibres _ _).mpr fun _ _ => keep _ _
  · intro bad
    apply d
    rw [← hi,← hj]
    exact (Obelisk.recovery_iff_constant_on_fibres _ _).mp bad i j
      ((congrArg r hi).trans (e.trans (congrArg r hj).symm))

theorem noReturn (U : X → X) (r : X → Y) (h : grows U r) :
    ∃ x y, r x = r y ∧ ∀ n, r (step U (n+1) x) ≠ r (step U (n+1) y) := by
  obtain ⟨k,x,y,e,d⟩ := (crossing U r).mp h
  refine ⟨x,y,e,?_⟩
  intro n
  induction n with
  | zero => exact d
  | succ n ih => exact fun eq => ih (k _ _ eq)

theorem noReversal (U J : X → X) (r : X → Y) (h : grows U r)
    (invisible : ∀ x y, r (J x) = r (J y) ↔ r x = r y)
    (rev : ∀ x, U (J (U x)) = J x) : False := by
  obtain ⟨k,x,y,e,d⟩ := (crossing U r).mp h
  apply d
  apply (invisible _ _).mp
  apply k
  rw [rev,rev]
  exact (invisible _ _).mpr e

open Feedback
theorem bare (r : V → Y) : ¬grows F r := by
  intro h
  obtain ⟨x,y,e,d⟩ := noReturn F r h
  apply d 2
  change r (F (F (F x))) = r (F (F (F y)))
  rw [(dynamics x).2.2.2.1,(dynamics y).2.2.2.1,e]

abbrev StreamB := Nat → Bool
abbrev World := V × StreamB × StreamB
def push (b : Bool) (p : StreamB) : StreamB
  | 0 => b
  | n+1 => p n
def tail (p : StreamB) : StreamB := fun n => p (n+1)
@[simp] theorem pop (p : StreamB) : push (p 0) (tail p) = p := by
  funext n
  cases n <;> rfl
@[simp] theorem drop (b : Bool) (p : StreamB) : tail (push b p) = p := rfl
@[simp] theorem top (b : Bool) (p : StreamB) : push b p 0 = b := rfl
@[simp] theorem cancel (i j : Bool) : xor i (xor i j) = j := by revert i j; decide +kernel
def gate (v : V) := xor (a v) (b v)
def U (x : World) : World :=
  let v := F x.1
  if gate v then (v,push (xor (s v) (x.2.2 0)) x.2.1,tail x.2.2)
  else (v,x.2)
def back (x : World) : World :=
  let v := F (F x.1)
  if gate x.1 then (v,tail x.2.1,push (xor (s x.1) (x.2.1 0)) x.2.2)
  else (v,x.2)
def view (x : World) := (x.1,x.2.1)
def undo (y : V × StreamB) :=
  (F (F y.1),if gate y.1 then tail y.2 else y.2)
@[simp] theorem period (v : V) : F (F (F v)) = v := (dynamics v).2.2.2.1
theorem inverse (x : World) : back (U x) = x ∧ U (back x) = x := by
  obtain ⟨v,p,q⟩ := x
  constructor
  · cases e : gate (F v) <;> simp [U,back,e]
  · cases e : gate v <;> simp [U,back,e]
theorem receipt (x : World) : undo (view (U x)) = view x ∧
    gate (U x).1 = xor (s x.1) (s (U x).1) := by
  have k : ∀ v, gate (F v) = xor (s v) (s (F v)) := by
    simp only [Prod.forall]; decide +kernel
  obtain ⟨v,p,q⟩ := x
  cases e : gate (F v) <;> simp [view,U,undo,e,← k]

def seed : V := (false,true,false)
def witness (i : Bool) : World := (seed,fun _ => false,fun _ => i)
theorem expansion : grows U view := by
  apply (crossing U view).mpr
  constructor
  · intro x y h
    exact (receipt x).1.symm.trans ((congrArg undo h).trans (receipt y).1)
  · refine ⟨witness false,witness true,rfl,?_⟩
    intro h
    have d : true = false := congrArg (fun z : V × StreamB => z.2 0) h
    contradiction

theorem forever (n : Nat) :
    Rec (view ∘ step U (n+1)) (view ∘ step U n) ∧
    ¬Rec (view ∘ step U n) (view ∘ step U (n+1)) :=
  propagate U view (fun y => ⟨back y,(inverse y).2⟩) expansion n

def extra (x : World) := gate (F x.1) && x.2.2 0
theorem oneBit : Rec (fun x => (view x,extra x)) (view ∘ U) ∧
    ∀ (z : World → Z), Rec (fun x => (view x,z x)) (view ∘ U) →
    z (witness false) ≠ z (witness true) := by
  constructor
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    rintro ⟨v,p,q⟩ ⟨w,r,t⟩ h
    simp only [view,extra,Prod.mk.injEq] at h
    obtain ⟨⟨rfl,rfl⟩,e⟩ := h
    cases k : gate (F v) <;> simp [k] at e <;> simp [view,U,k,e]
  · intro z ok e
    have h := (Obelisk.recovery_iff_constant_on_fibres _ _).mp ok
      (witness false) (witness true) (Prod.ext rfl e)
    have d : true = false := congrArg (fun y : V × StreamB => y.2 0) h
    contradiction

def active (v : V) := a v || b v
def pair (x : World) := (x.2.2 0,x.2.2 1)
def block (x : World) := (view x,if active x.1 then pair x else (false,false))
def three (x : World) := view (U (U (U x)))
theorem blockExact : Rec three block ∧ Rec block three := by
  have k : ∀ v, (gate (F v),gate (F (F v)),gate v) =
      (false,true,true) ∨ (gate (F v),gate (F (F v)),gate v) = (true,false,true) ∨
      (gate (F v),gate (F (F v)),gate v) = (true,true,false) ∨
      (gate (F v),gate (F (F v)),gate v) = (false,false,false) := by
    simp only [Prod.forall]; decide +kernel
  have save : ∀ x y, three x = three y → view x = view y := by
    intro x y h
    have r := ((crossing U view).mp expansion).1
    exact r x y (r _ _ (r _ _ h))
  have exactFibres : ∀ v p q t, three (v,p,q) = three (v,p,t) ↔
      block (v,p,q) = block (v,p,t) := by
    have inj : ∀ (i j : Bool) (p r : StreamB), push i p = push j r ↔ i = j ∧ p = r := by
      intro i j p r
      constructor
      · intro e
        exact ⟨congrFun e 0,congrArg tail e⟩
      · rintro ⟨rfl,rfl⟩; rfl
    have xinj : ∀ i j k : Bool, xor i j = xor i k ↔ j = k := by decide +kernel
    intro v p q t
    have act : active v = (gate (F v) || gate (F (F v)) || gate v) := by
      revert v; simp only [Prod.forall]; decide +kernel
    specialize k v
    simp only [Prod.mk.injEq] at k
    rcases k with ⟨e,f,g⟩|⟨e,f,g⟩|⟨e,f,g⟩|⟨e,f,g⟩ <;>
      simp [three,block,view,U,act,e,f,g,inj,xinj,pair,tail, and_comm]
  constructor
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    rintro ⟨v,p,q⟩ ⟨w,r,t⟩ h
    obtain ⟨rfl,rfl⟩ := Prod.mk.inj (save _ _ h)
    exact (exactFibres _ _ _ _).mp h
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    rintro ⟨v,p,q⟩ ⟨w,r,t⟩ h
    obtain ⟨rfl,rfl⟩ := Prod.mk.inj (Prod.mk.inj h).1
    exact (exactFibres _ _ _ _).mpr h

theorem fourMinimum (z : World → Z) (ok : Rec (fun x => (view x,z x)) three)
    (v : V) (h : active v = true) (p q : StreamB) :
    Function.Injective (fun i : Bool × Bool => z (v,p,push i.1 (push i.2 q))) := by
  intro i j e
  have k := (Obelisk.recovery_iff_constant_on_fibres _ _).mp ok
    (v,p,push i.1 (push i.2 q)) (v,p,push j.1 (push j.2 q)) (Prod.ext rfl e)
  have d := (Obelisk.recovery_iff_constant_on_fibres _ _).mp blockExact.1 _ _ k
  have b : ∀ x y q, push x (push y q) 1 = y := fun _ _ _ => rfl
  simpa [block,view,h,pair,b,Prod.ext_iff] using d
#print axioms tests
#print axioms crossing
#print axioms propagate
#print axioms noReturn
#print axioms noReversal
#print axioms bare
#print axioms inverse
#print axioms receipt
#print axioms expansion
#print axioms forever
#print axioms oneBit
#print axioms blockExact
#print axioms fourMinimum
end Aperture

namespace Aperture
open Cross (Rec)
variable {X Y : Type}
abbrev Event (E : X → Y → Prop) := {p : X × Y // E p.1 p.2}
def prior {E : X → Y → Prop} (w : Event E) := w.val.1
def result {E : X → Y → Prop} (w : Event E) := w.val.2
theorem branching (E : X → Y → Prop) :
    (Rec (result (E := E)) prior ∧ ¬Rec (prior (E := E)) result) ↔
    (∀ x z y, E x y → E z y → x = z) ∧
    (∃ x y z, E x y ∧ E x z ∧ y ≠ z) := by
  classical
  simp only [Rec,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · rintro ⟨h,k⟩
    refine ⟨fun x z y i j => h ⟨(x,y),i⟩ ⟨(z,y),j⟩ rfl,?_⟩
    apply Classical.byContradiction
    intro no
    apply k
    rintro ⟨⟨x,y⟩,i⟩ ⟨⟨a,b⟩,j⟩ e
    change x = a at e
    subst a
    exact Classical.byContradiction fun n => no ⟨x,y,b,i,j,n⟩
  · rintro ⟨h,x,y,z,i,j,n⟩
    constructor
    · rintro ⟨⟨a,b⟩,p⟩ ⟨⟨c,d⟩,q⟩ e
      change b = d at e
      subst d
      exact h a c b p q
    · intro k
      exact n (k ⟨(x,y),i⟩ ⟨(x,z),j⟩ rfl)
#print axioms branching
end Aperture
