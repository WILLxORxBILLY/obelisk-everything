import Obelisk.Pairs

/-!
Standalone study. The signed action uses integer test functions. The inventory
uses one unit. For the signed recurrence the extra inputs are sharp involutions,
a central sign, crossings of the first question with later questions, and
invariance of the ordered product under a shift by one. Neither a clock nor an
operator update is part of the geometry.
-/
namespace SetpointFlow
open Obelisk
abbrev Site := Pt Rat Unit
abbrev Record := Site → Int

def defect (f : Record) (p : Site) : Int :=
  f (verticalSetpoint p) - f (radialSetpoint p)

theorem signal (p : Site) :
    (∀ f : Record, defect f p = 0) ↔ pairX p = pairY p := by
  classical
  rw [← setpoints_coincide_iff]
  constructor
  · intro h
    by_cases e : radialSetpoint p = verticalSetpoint p
    · exact e
    · have a := h (fun x => if x = verticalSetpoint p then 1 else 0)
      simp [defect, e] at a
  · intro h f
    simp [defect, h]

theorem nil (f : Record) (p : Site) : defect (defect f) p = 0 := by
  rw [← ofPair_pair p]
  simp only [defect,(setpoints_ofPair _ _ _).1,(setpoints_ofPair _ _ _).2]
  omega

theorem opposite (f : Record) (a b : Rat) :
    defect f (ofPair a b ()) + defect f (ofPair b a ()) = 0 := by
  simp only [defect,(setpoints_ofPair _ _ _).1,(setpoints_ofPair _ _ _).2]
  omega

def advance (f : Record) (p : Site) : Int := f p + defect f p

theorem invariant (f : Record) (p : Site) :
    defect (advance f) p = defect f p := by
  have h := nil f p
  unfold defect at h
  simp only [defect,advance]
  omega

def trajectory (f : Record) : Nat → Record
  | 0 => f
  | k+1 => advance (trajectory f k)

theorem iterate (n : Nat) (f : Record) (p : Site) :
    trajectory f n p = f p + n * defect f p := by
  induction n generalizing p with
  | zero => simp [trajectory]
  | succ n ih =>
    change advance (trajectory f n) p = _
    have h : ∀ k : Nat, defect (trajectory f k) p = defect f p := by
      intro k
      induction k with
      | zero => rfl
      | succ k hk => exact (invariant _ p).trans hk
    rw [advance,ih,h]
    simp [Int.add_mul,Int.add_assoc]

theorem cut (left start right cap forward back : Int)
    (balance : right = start + forward - back)
    (h0 : left ≤ start) (h1 : start ≤ cap)
    (h2 : left ≤ right) (h3 : right ≤ cap) :
    forward - back ≤ cap - left ∧ back - forward ≤ cap - left := by omega

theorem spend (x y : Nat) (forward : Bool)
    (hx : x+y=1) (legal : if forward then 0 < x else 0 < y) :
    (forward = true ∧ x = 1 ∧ y = 0) ∨ (forward = false ∧ y = 1 ∧ x = 0) := by
  cases forward <;> simp at * <;> omega

theorem next (a b : Bool) (x y u v : Int)
    (start : x+y=1) (hx : 0 ≤ x) (hy : 0 ≤ y)
    (move : u=x+(if a then -1 else 1))
    (mass : u+v=1) (hu : 0 ≤ u) (hv : 0 ≤ v)
    (legal : if b then 0 < u else 0 < v) : b = !a := by
  cases a <;> cases b <;> simp at * <;> omega

section Sign
variable {A : Type} (q : Nat → A → A) (z : A → A)

def tailWord (q : Nat → A → A) : Nat → A → A
  | 0 => id
  | n+1 => fun x => tailWord q n (q (n+1) x)

theorem inject (sharp : ∀ i x, q i (q i x) = x) (n : Nat) :
    Function.Injective (tailWord q n) := by
  induction n with
  | zero => exact fun _ _ h => h
  | succ n ih =>
    intro x y h
    have a : q (n+1) x = q (n+1) y := ih h
    exact (sharp (n+1) x).symm.trans ((congrArg (q (n+1)) a).trans (sharp (n+1) y))

theorem slide (k : Nat) (zz : ∀ x, z (z x) = x)
    (central : ∀ i x, z (q i x) = q i (z x))
    (cross : ∀ i, 0 < i → i ≤ k → ∀ x, q 0 (q i x) = q i (z (q 0 x))) :
    ∀ x, q 0 (tailWord q k x) =
      tailWord q k (if k%2 = 0 then q 0 x else z (q 0 x)) := by
  induction k with
  | zero => intro x; rfl
  | succ k ih =>
    intro x
    have h := ih (fun i hi h => cross i hi (by omega)) (q (k+1) x)
    rw [tailWord, h,cross (k+1) (by omega) (by omega)]
    by_cases e : k%2 = 0
    · rw [ite_eq_left e,ite_eq_right (show ¬(k+1)%2=0 by omega)]
    · rw [ite_eq_right e,ite_eq_left (show (k+1)%2=0 by omega),central,zz]

theorem signForced (k : Nat) (odd : k%2 = 1)
    (zz : ∀ x, z (z x) = x) (central : ∀ i x, z (q i x) = q i (z x))
    (sharp : ∀ i x, q i (q i x) = x)
    (cross : ∀ i, 0 < i → i ≤ k → ∀ x, q 0 (q i x) = q i (z (q 0 x)))
    (preserved : ∀ x, q 0 (tailWord q k x) = tailWord q k (q (k+1) x)) :
    ∀ x, q (k+1) x = z (q 0 x) := by
  intro x
  apply inject q sharp k
  rw [← preserved, slide q z k zz central cross, ite_eq_right (show ¬ k%2=0 by omega)]

theorem twice (L : Nat) (zz : ∀ x, z (z x) = x)
    (step : ∀ n x, q (n+L) x = z (q n x)) :
    ∀ n x, q (n+L+L) x = q n x := by
  intro n x
  rw [step,step,zz]

end Sign
#print axioms signal
#print axioms nil
#print axioms opposite
#print axioms invariant
#print axioms iterate
#print axioms cut
#print axioms spend
#print axioms next
#print axioms inject
#print axioms slide
#print axioms signForced
#print axioms twice
end SetpointFlow
