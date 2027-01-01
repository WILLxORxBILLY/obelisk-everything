import Defect

namespace ForkBeal.Slice
open Defect
set_option autoImplicit false
set_option maxHeartbeats 1200000
variable {X I : Type} {A : Bank X} {T : (X → Int) → Int}
variable {F l p q u v : Wire X} {k n : Nat}

def bx (u v : Wire X) : Wire X := fun x => u x ^^ v x
local infixl:65 " +₂ " => bx

def part (T : (X → Int) → Int) (l : Wire X) : (X → Int) → Int :=
  fun f => T (fun x => if l x then 0 else f x)

theorem additive (lin : Additive T) : Additive (part T l) := by
  intro h g
  unfold part
  rw [← lin]
  apply congrArg T
  funext x
  cases l x <;> simp

theorem twice (lin : Additive T) (l z : Wire X) :
    2 * score (part T l) z = score T z + score T (z +₂ l) := by
  unfold score part
  rw [Int.two_mul, ← lin, ← lin]
  apply congrArg T
  funext x; dsimp [bx]
  cases l x <;> cases z x <;> decide

/-- All signs in the initial affine bank carry at least two powers per site. -/
def Base (T : (X → Int) → Int) (A : Bank X) (k : Nat) : Prop :=
  ∀ f, Free A f → (2:Int)^(k+k) ∣ score T f

/-- The two whole-domain scores have the same odd normalized residue mod 4. -/
def Match (T : (X → Int) → Int) (A : Bank X) (k : Nat) (l F : Wire X) : Prop :=
  ∃ z, Free A z ∧ ∃ j : Int,
    score T (F +₂ z) + score T (F +₂ z +₂ l) = 2 * (2^k * (2*j+1))

theorem matchZero (j : Int) (h : score T F = 2^k * (2*j+1)) :
    Match T A k (fun _ => false) F := by
  refine ⟨_,.bit false,j,?_⟩
  have e : F +₂ (fun _ => false) = F := by funext x; simp [bx]
  rw [e,e,h,Int.two_mul (2^k * (2*j+1))]

private theorem shiftPair {a b n : Int} (h : a + b = 2 * (2*n+1)) :
    (2:Int)^k * a + (2:Int)^k * b = 2 * (2^k * (2*n+1)) := by
  rw [← Int.mul_add,h,Int.mul_left_comm]

theorem matchPolar {z : Wire X} (Z : Free A z) {a b c d : Int}
    (s0 : score T F = 2^k * a)
    (s1 : score T (F +₂ l) = 2^k * b)
    (s2 : score T (F +₂ z) = 2^k * c)
    (s3 : score T (F +₂ z +₂ l) = 2^k * d)
    (o : a % 2 = 1) (o' : b % 2 = 1)
    (polar : (a+b+c+d)%4 = 2) :
    Match T A k l F := by
  by_cases e : (a+b)%4 = 2
  · refine ⟨_,.bit false,(a+b)/4,?_⟩
    have y : F +₂ (fun _ => false) = F := by funext x; simp [bx]
    rw [y,s0,s1]
    apply shiftPair
    omega
  · refine ⟨z,Z,(c+d)/4,?_⟩
    rw [s2,s3]
    apply shiftPair
    omega

theorem shift {O : I → Wire X} (prog : Can A n O) (hu : Free A u) :
    Can A n (fun i => O i +₂ u) := by
  induction prog with
  | done h => exact .done (fun i => (h i).other hu)
  | pay hp hq _ ih => exact .pay hp hq (ih hu.extend)

/-- One occupied zero-slice can lower the bill by at most one. -/
theorem lower {O : I → Wire X} (lin : Additive T) (base : Base T A k)
    (L : Free A l) (m : Match T A k l F)
    (prog : Can A n O) (i : I) (eq : ∀ x, l x = false → O i x = F x) :
    k ≤ n + 1 := by
  obtain ⟨z,hz,j,s⟩ := m
  have init : Control (part T l) (2^(k+k)) 2 A := by
    intro f hf
    rw [twice lin]
    exact Int.dvd_add (base _ hf) (base _ (hf.other L))
  have e : score (part T l) (O i +₂ z) = score (part T l) (F +₂ z) := by
    unfold score part
    apply congrArg T
    funext x
    cases t : l x with
    | true => rfl
    | false => simp only [bx,eq x t]
  have le := scaled (additive lin) (shift prog hz) init i
  rw [e, Int.mul_comm 2 _,Int.mul_assoc,twice lin,s,
      ← Int.mul_assoc, ← Int.mul_assoc, ← Int.pow_succ, ← Int.pow_add] at le
  apply Nat.le_of_not_gt
  intro small
  have h : k+k = (n+1+k) + (k-n-2+1) := by omega
  rw [h,Int.pow_add,Int.mul_dvd_mul_iff_left (Int.pow_ne_zero (by decide))] at le
  obtain ⟨a,r⟩ := le
  rw [Int.pow_succ,Int.mul_comm _ 2,Int.mul_assoc] at r
  omega

/- A concrete free-operand gate list, with Boolean labels representing a mask. -/
structure Gate (X : Type) where
  tag : Bool
  a : Wire X
  b : Wire X

def Valid (A : Bank X) (gs : List (Gate X)) : Prop :=
  ∀ g ∈ gs, Free A g.a ∧ Free A g.b
def count (t : Bool) (gs : List (Gate X)) : Nat :=
  match gs with
  | [] => 0
  | g::xs => if g.tag = t then count t xs + 1 else count t xs

def read (t : Bool) (gs : List (Gate X)) : Wire X :=
  match gs with
  | [] => fun _ => false
  | g::xs => if g.tag = t then change g.a g.b +₂ read t xs else read t xs
def sole (z : Wire X) : Unit → Wire X := fun _ => z

theorem card (gs : List (Gate X)) : count true gs + count false gs = gs.length := by
  induction gs with
  | nil => rfl
  | cons g xs ih =>
    cases h : g.tag <;> simp [count,h] <;> omega

theorem build (t : Bool) (gs : List (Gate X)) (h : Valid A gs) (P : Free A p) :
    Can A (count t gs) (sole (p +₂ read t gs)) := by
  induction gs generalizing A p with
  | nil => exact .done (fun _ => P.other (.bit false))
  | cons g xs ih =>
    obtain ⟨ga,gb⟩ := h g (by simp)
    have rest : Valid A xs := fun j hj => h j (by simp [hj])
    by_cases e : g.tag = t
    · simp only [count,read,e,ite_true]
      have eq : p +₂ (change g.a g.b +₂ read t xs) =
          (p +₂ change g.a g.b) +₂ read t xs := by
        funext x; simp [bx]
      rw [eq]
      exact .pay ga gb (ih
        (fun j hj => ⟨(rest j hj).1.extend,(rest j hj).2.extend⟩)
        (P.extend.other (.raw (.inr rfl))))
    · simp only [count,read,e,ite_false];exact ih rest P

theorem selected (lin : Additive T) (base : Base T A k)
    (L : Free A l) (m : Match T A k l F)
    {gs : List (Gate X)} (h : Valid A gs) (P : Free A p)
    (eq : ∀ x, l x = false → F x = (p x ^^ read true gs x)) :
    k ≤ count true gs + 1 :=
  lower lin base L m (build true gs h P) () (fun x ex => (eq x ex).symm)

theorem atMostOne (lin : Additive T) (base : Base T A k)
    (L : Free A l) (m : Match T A k l F)
    {gs : List (Gate X)} (h : Valid A gs) (P : Free A p) (R : Free A q)
    (len : gs.length = k)
    (allG : ∀ x, F x = ((p x ^^ read true gs x) ^^ read false gs x))
    (hidden : ∀ x, l x = false → read true gs x = q x) :
    count true gs ≤ 1 := by
  have t := lower lin base L m (build false gs h (P.other R)) ()
    (by
      intro x ex
      change ((p x ^^ q x) ^^ read false gs x) = F x
      rw [allG,hidden x ex])
  have d := card gs
  omega

theorem clash {Y : Type} {A' : Bank Y} {T' : (Y → Int) → Int}
    {j : Nat} {l' F' p' : Wire Y}
    (lin : Additive T) (base : Base T A k) (L : Free A l) (m : Match T A k l F)
    {gs : List (Gate X)} (h : Valid A gs) (P : Free A p) (R : Free A q)
    (len : gs.length = k)
    (allG : ∀ x, F x = ((p x ^^ read true gs x) ^^ read false gs x))
    (hidden : ∀ x, l x = false → read true gs x = q x)
    (lin' : Additive T') (base' : Base T' A' j) (L' : Free A' l')
    (m' : Match T' A' j l' F')
    {gs' : List (Gate Y)} (h' : Valid A' gs') (P' : Free A' p')
    (eq : ∀ x, l' x = false → F' x = (p' x ^^ read true gs' x))
    (same : count true gs = count true gs') (big : 3 ≤ j) : False := by
  have lo := selected lin' base' L' m' h' P' eq
  have hi := atMostOne lin base L m h P R len allG hidden
  omega

/- Concrete local polar witness. Name a toggled and an untoggled point first. -/
def half (a b c d e : Bool) : Int :=
  4 - (Int.ofNat a.toNat + b.toNat + c.toNat + d.toNat + e.toNat)

theorem localPolar (a b c d e i j u : Bool) (evenL : (i ^^ j ^^ u) = true) :
    (half a b c d e + half (!a) b (c ^^ i) (d ^^ j) (e ^^ u) +
     half (!a) (!b) c d e + half a (!b) (c ^^ i) (d ^^ j) (e ^^ u)) % 4 = 2 := by
  decide +kernel +revert

private theorem evenMult {v w : Int} (h : v % 2 = 0) (g : w % 2 = 1) :
    (v*w)%4 = v%4 := by
  rw [Int.mul_emod]
  have a : v % 4 = 0 ∨ v % 4 = 2 := by omega
  have b : w % 4 = 1 ∨ w % 4 = 3 := by omega
  rcases a with e|e <;> rcases b with t|t <;> rw [e,t] <;> decide

theorem tensorMatch {z : Wire X} (Z : Free A z)
    {a b c d r s : Int}
    (s0 : score T F = 2^k * (a*r))
    (s1 : score T (F +₂ l) = 2^k * (b*s))
    (s2 : score T (F +₂ z) = 2^k * (c*r))
    (s3 : score T (F +₂ z +₂ l) = 2^k * (d*s))
    (o₁ : a%2=1) (o₂ : b%2=1) (o₃ : c%2=1) (o₄ : d%2=1)
    (o₅ : r%2=1) (o₆ : s%2=1)
    (polar : (a+b+c+d)%4=2) : Match T A k l F := by
  apply matchPolar Z s0 s1 s2 s3
  · rw [Int.mul_emod,o₁,o₅];decide
  · rw [Int.mul_emod,o₂,o₆];decide
  · have hi := evenMult (v:=a+c) (by omega) o₅
    have hj := evenMult (v:=b+d) (by omega) o₆
    rw [Int.add_mul] at hi hj
    omega

#print axioms additive
#print axioms twice
#print axioms matchZero
#print axioms matchPolar
#print axioms localPolar
#print axioms tensorMatch
#print axioms lower
#print axioms card
#print axioms build
#print axioms selected
#print axioms atMostOne
#print axioms clash
end ForkBeal.Slice
