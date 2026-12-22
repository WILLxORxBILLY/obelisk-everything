import Intermediate

namespace Closure
open Obelisk Obelisk.One Intermediate
variable {P I Y R : Type} {H : Op P} {u b y : P}

/-- Every role is both an input and an output, including both shared roles. -/
def Closed (H : Op P) (u b y x : P) : Prop :=
  s H u b y = x ∧ s H u b x = y ∧ s H y x u = b ∧ s H y x b = u ∧
  x ≠ y ∧ b ≠ u

theorem feedback (h : Axiom H) (room : Room P) (ub : u ≠ b) (uy : u ≠ y)
    (by' : b ≠ y) : Closed H u b y (s H u b y) := by
  have k := (axiom_iff H).mp h
  have move := (active h room u b y).mpr ⟨ub,uy,by'⟩
  have back : s H y (s H u b y) u = b :=
    (k.exchange room).reciprocal ub move.symm rfl
  refine ⟨rfl,k.twice _ _ _,back,?_,move,ub.symm⟩
  exact (congrArg (s H y (s H u b y)) back.symm).trans (k.twice _ _ _)

theorem reflect (h : Axiom H) (room : Room P) (ub : u ≠ b) (uy : u ≠ y)
    (by' : b ≠ y) :
    let c := s H u y b
    c ≠ b ∧ Closed H u c y (s H u c y) ∧
    diagram H (cell H u c y) = diagram H (cell H u b y) := by
  have k := (axiom_iff H).mp h
  have fu := k.anchor room u y uy
  have fy := (k.sym u y y).trans (k.anchor room y u uy.symm)
  have inj : Function.Injective (s H u y) :=
    Function.LeftInverse.injective (show Function.LeftInverse (s H u y) (s H u y)
      from k.twice u y)
  have uc : u ≠ s H u y b := fun e => ub (inj (fu.trans e))
  have cy : s H u y b ≠ y := fun e => by' (inj (e.trans fy.symm))
  have eq : cell H u (s H u y b) y = s H u y ∘ cell H u b y := by
    funext i
    fin_cases i
    · exact fu.symm
    · rfl
    · exact fy.symm
    · change s H u (s H u y b) y = s H u y (s H u b y)
      rw [k.carry u y u b y,fu,fy]
  exact ⟨(active h room _ _ _).mpr ⟨uy,ub,by'.symm⟩,
    feedback h room uc uy cy, by rw [eq,invariant h]⟩

theorem third (h : Axiom H) (room : Room P) (uy : u ≠ y) (r : P)
    (ur : u ≠ r) (yr : y ≠ r) : s H u y r ≠ r :=
  (active h room u y r).mpr ⟨uy,ur,yr⟩

def relative (root : I) (f : I → Bool) (i : I) := f i ^^ f root
def pairs (E : I → I → Prop) (f : I → Bool) (i j : I) (_ : E i j) := f i ^^ f j

/-- No nonconstant binary cut avoids the instrumented pairs. -/
def spans (root : I) (E : I → I → Prop) :=
  ∀ f : I → Bool, (∀ i j, E i j → f i = f j) → ∀ i, f i = f root

theorem xor_swap (a b c d : Bool) : ((a ^^ b) = (c ^^ d)) ↔ ((a ^^ c) = (b ^^ d)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem crossing (root : I) (E : I → I → Prop) (localData : (I → Bool) → Y)
    (constant : ∀ f g, localData f = localData g) :
    Visibility.Rec (fun f => (localData f, pairs E f)) (relative root) ↔ spans root E := by
  rw [Visibility.Rec, Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro ok f hf i
    have same : pairs E f = pairs E (fun _ => false) := by
      funext j k e
      simp [pairs, hf j k e]
    have t := congrFun (ok f (fun _ => false) (Prod.ext (constant _ _) same)) i
    change (f i ^^ f root) = (false ^^ false) at t
    simpa using (xor_swap _ _ _ _).mp t
  · intro cover f g eq
    have e : pairs E f = pairs E g := congrArg Prod.snd eq
    have flat : ∀ i j, E i j → (f i ^^ g i) = (f j ^^ g j) := by
      intro i j hij
      exact (xor_swap _ _ _ _).mp (congrFun (congrFun (congrFun e i) j) hij)
    funext i
    exact (xor_swap _ _ _ _).mpr (cover (fun j => f j ^^ g j) flat i)

theorem lower (root : I) (localData : (I → Bool) → Y)
    (constant : ∀ f g, localData f = localData g) (repair : (I → Bool) → R)
    (ok : Visibility.Rec (fun f => (localData f, repair f)) (relative root)) :
    Function.Injective (fun f : {g : I → Bool // g root = false} => repair f.val) := by
  rw [Visibility.Rec, Obelisk.recovery_iff_constant_on_fibres] at ok
  intro f g same
  apply Subtype.ext
  funext i
  have t := congrFun (ok f.val g.val (Prod.ext (constant _ _) same)) i
  simpa [relative,f.property,g.property] using t

theorem upper (root : I) (localData : (I → Bool) → Y) :
    Visibility.Rec (fun f => (localData f, relative root f)) (relative root) := by
  rw [Visibility.Rec, Obelisk.recovery_iff_constant_on_fibres]
  exact fun _ _ eq => congrArg Prod.snd eq

#print axioms feedback
#print axioms reflect
#print axioms third
#print axioms crossing
#print axioms lower
#print axioms upper
end Closure

namespace Closure
open Obelisk.One
variable {P : Type} {H : Op P} {u y : P}

/-- Includes arbitrary equivariant selections, even beyond finite terms. -/
theorem noThird (h : Axiom H) (room : Room P) (uy : u ≠ y)
    (choose : P → P → P)
    (natural : ∀ a b x z, s H a b (choose x z) = choose (s H a b x) (s H a b z)) :
    choose u y = u ∨ choose u y = y := by
  have k := (axiom_iff H).mp h
  apply (k.fixed room u y uy _).mp
  have fy := (k.sym u y y).trans (k.anchor room y u uy.symm)
  rw [natural,k.anchor room u y uy,fy]

#print axioms noThird
end Closure
