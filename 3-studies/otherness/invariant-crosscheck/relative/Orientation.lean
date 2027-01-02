import Self
open SelfBearing
namespace Orientation
variable {I : Type} (B : I → I → Bool)

-- Cut constancy expresses connectedness without a root or traversal.
def Connected := ∀ f : I → Bool, (∀ x y, B x y = true → f x = f y) →
   ∀ x y, f x = f y

def OddFour (x y a b : I) := ∀ t, (mark B x y t ^^ mark B a b t) = true

theorem sameCut {x y a b : I} (c : Connected B) :
    trace B x y = trace B a b ↔ mark B x y = mark B a b ∨ OddFour B x y a b := by
  constructor
  · intro h
    have g := c (fun t => mark B x y t ^^ mark B a b t) (by
      intro u v p
      have e := congrFun (congrFun h u) v
      rw [four,four,p] at e
      revert e
      cases mark B x y u <;> cases mark B x y v <;>
        cases mark B a b u <;> cases mark B a b v <;> decide)
    cases k : mark B x y x ^^ mark B a b x with
    | true => exact Or.inr (fun t => (g t x).trans k)
    | false =>
      left
      funext t
      have e := (g t x).trans k
      simpa using e
  · intro h
    funext u v
    rw [four,four]
    rcases h with e|e
    · rw [e]
    · have i := e u
      have j := e v
      revert i j
      cases mark B x y u <;> cases mark B x y v <;>
        cases mark B a b u <;> cases mark B a b v <;> simp

theorem obstruction (c : Connected B) :
    Rec (dataOf B) (goalOf B) ↔
    ¬ ∃ x y a b, B x y = true ∧ B a b = true ∧ OddFour B x y a b := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · rintro h ⟨x,y,a,b,p,q,k⟩
    have e : mark B x y = mark B a b :=
      h ⟨(x,y),p⟩ ⟨(a,b),q⟩ ((sameCut B c).mpr (Or.inr k))
    have g := k x
    simp [e] at g
  · intro n i j h
    exact ((sameCut B c).mp h).resolve_right
      (fun k => n ⟨_,_,_,_,i.property,j.property,k⟩)

def parity (f : I → Bool) : List I → Bool
  | [] => false
  | i::l => f i ^^ parity f l

theorem add (f g : I → Bool) (l : List I) :
    parity (fun i => f i ^^ g i) l = (parity f l ^^ parity g l) := by
  induction l with
  | nil => rfl
  | cons i l ih =>
    simp only [parity,ih]
    cases f i <;> cases g i <;> cases parity f l <;> cases parity g l <;> rfl

def Balance (l : List I) := parity (fun _ => true) l = true ∧
    ∀ x, parity (B x) l = false

theorem orient (c : Connected B) {l : List I} (h : Balance B l) :
    Rec (dataOf B) (goalOf B) := by
  rw [obstruction B c]
  rintro ⟨x,y,a,b,_,_,e⟩
  have f : (fun t => mark B x y t ^^ mark B a b t) = fun _ => true := funext e
  have g := congrArg (fun r => parity r l) f
  change parity (fun t => mark B x y t ^^ mark B a b t) l = parity (fun _ => true) l at g
  rw [add,h.1] at g
  unfold mark at g
  rw [add,add,h.2,h.2,h.2,h.2] at g
  contradiction

theorem single (c : Connected B) (s : ∀ x y, B x y = B y x)
    {u v w : I} (h : Bearer.Bears B u v w) : Rec (dataOf B) (goalOf B) := by
  apply orient B c (l := [u,v,w])
  refine ⟨rfl,?_⟩
  intro x
  simp only [parity,s x u,s x v,s x w,h x]
  cases B u x <;> cases B v x <;> rfl

-- A symmetry interchanging the two possible gold sets cannot fix either.
def flip (i : Fin 4) : Fin 4 := if i < 2 then i+2 else i-2
theorem mirror :
    (∀ i, flip (flip i) = i) ∧
    (∀ i j, complete (flip i) (flip j) = complete i j) ∧
    (∀ i j, dataOf complete left (flip i) (flip j) = dataOf complete left i j) ∧
    (∀ i, goalOf complete left (flip i) = !goalOf complete left i) := by decide

theorem noChoice (f : Fin 4 → Bool)
    (inv : ∀ i, f (flip i) = f i)
    (cut : ∀ i j, dataOf complete left i j = (complete i j && (f i ^^ f j))) :
    False := by
  have h := cut 0 (flip 0)
  rw [inv] at h
  have n : dataOf complete left 0 (flip 0) = true := rfl
  simp [n] at h
end Orientation
#print axioms Orientation.obstruction
#print axioms Orientation.orient
#print axioms Orientation.single
#print axioms Orientation.mirror
#print axioms Orientation.noChoice

namespace Orientation
variable {I : Type} (B : I → I → Bool)
def cut (f : I → Bool) (x y : I) := B x y && (f x ^^ f y)
def relative (f : I → Bool) (x y : I) := f x ^^ f y

theorem relativeRecovery (c : Connected B) : Rec (cut B) (relative (I := I)) := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  intro f g eq
  have k := c (fun x => f x ^^ g x) (by
    intro u v p
    have h := congrFun (congrFun eq u) v
    unfold cut at h
    rw [p] at h
    revert h
    cases f u <;> cases f v <;> cases g u <;> cases g v <;> decide)
  funext u v
  have h := k u v
  unfold relative
  revert h
  cases f u <;> cases f v <;> cases g u <;> cases g v <;> decide

theorem invariant {Z : Type} (c : Connected B) (g : (I → Bool) → Z) :
    Rec (cut B) g ↔ ∀ f, g f = g (fun t => !f t) := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h f
    apply h
    funext u v
    simp only [cut]
    cases f u <;> cases f v <;> rfl
  · intro h f k e
    have r := (Obelisk.recovery_iff_constant_on_fibres _ _).mp (relativeRecovery B c) f k e
    by_cases n : ∃ u, f u ≠ k u
    · obtain ⟨u,ne⟩ := n
      rw [h f]
      apply congrArg g
      funext v
      have t := congrFun (congrFun r u) v
      unfold relative at t
      revert t ne
      cases f u <;> cases k u <;> cases f v <;> cases k v <;> decide
    · have a : f = k := funext fun i => Classical.byContradiction fun d => n ⟨i,d⟩
      rw [a]
end Orientation
#print axioms Orientation.relativeRecovery
#print axioms Orientation.invariant

namespace Orientation
open SelfBearing
variable {I : Type} (B : I → I → Bool)
theorem formula (s : ∀ x y, B x y = B y x) {u v w : I}
    (h : Bearer.Bears B u v w) (x y t : I) :
    mark B x y t = (relative (mark B x y) t u ^^ relative (mark B x y) t v ^^
      relative (mark B x y) t w) := by
  have k : mark B x y w = (mark B x y u ^^ mark B x y v) := by
    unfold mark
    rw [s x w,s y w,h x,h y,s x u,s x v,s y u,s y v]
    cases B u x <;> cases B v x <;> cases B u y <;> cases B v y <;> rfl
  unfold relative
  rw [k]
  cases mark B x y t <;> cases mark B x y u <;> cases mark B x y v <;> rfl
end Orientation
#print axioms Orientation.formula
