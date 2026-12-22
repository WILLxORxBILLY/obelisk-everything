import Three

/-! A repeatable instrument with exactly three observable futures.
The three answer bits in each row are in the order X Z Y. -/
namespace ChangeQuestion.Eleven
open Return Record Layer
set_option autoImplicit false
abbrev Q := Fin 3
abbrev S := Fin 11

def row : S → Bool × Bool × Bool
  | 0 => (false,false,true)
  | 1 => (false,true,true)
  | 2 => (true,false,true)
  | 3 => (false,false,true)
  | 4 => (false,true,true)
  | 5 => (false,true,false)
  | 6 => (true,false,true)
  | 7 => (true,false,false)
  | 8 => (false,false,true)
  | 9 => (false,false,false)
  | _ => (true,true,true)

def next : S → S × S × S
  | 0 => (1,2,3)
  | 1 => (4,5,8)
  | 2 => (7,6,8)
  | 3 => (4,6,8)
  | 4 => (9,10,10)
  | 5 => (9,10,9)
  | 6 => (10,9,10)
  | 7 => (10,9,9)
  | 8 => (9,9,10)
  | 9 => (9,9,9)
  | _ => (10,10,10)

def pick {A : Type} (u : A × A × A) (i : Q) : A :=
  if i = 0 then u.1 else if i = 1 then u.2.1 else u.2.2

def machine : Machine Q S where
  answer i p := pick (row p) i
  step i p := pick (next p) i

def history : S → List Q
  | 0 => []
  | 1 => [0]
  | 2 => [1]
  | 3 => [2]
  | 4 => [0,0]
  | 5 => [0,1]
  | 6 => [1,1]
  | 7 => [1,0]
  | 8 => [0,2]
  | 9 => [0,0,0]
  | _ => [0,0,1]

def phase (p : S) : Q := if p = 0 then 0 else if p.val ≤ 3 then 1 else 2

theorem fits : Data machine 0 := by constructor <;> decide +kernel

theorem all_live : ∀ p, go machine 0 (history p) = p := by decide +kernel

theorem repeats : ∀ p i, machine.answer i (machine.step i p) = machine.answer i p := by
  decide +kernel

theorem matrix : ∀ p i j, diff machine p i j = decide (phase p ≠ 2 ∧ i ≠ j) := by
  decide +kernel

theorem advance : ∀ p i, phase (machine.step i p) = (if phase p = 0 then 1 else 2) := by
  decide +kernel

theorem blind {p t : S} (e : phase p = phase t) : Same machine p t := by
  intro _ u i j _ z
  have eq : phase (go machine p u) = phase (go machine t u) := by
    clear z
    induction u generalizing p t with
    | nil => exact e
    | cons q w ih => apply ih; rw [advance,advance,e]
  rw [matrix,matrix,eq]

theorem three : Three.AtMost machine 0 := by
  refine ⟨0,1,4,fun w => ?_⟩
  have cover : ∀ p, phase p = phase 0 ∨ phase p = phase 1 ∨ phase p = phase 4 := by decide
  rcases cover (go machine 0 w) with e|e|e
  · exact Or.inl (blind e)
  · exact Or.inr (Or.inl (blind e))
  · exact Or.inr (Or.inr (blind e))

theorem distinguish : diff machine (go machine 0 [0,0]) 0 1 = false ∧
    diff Sharp.native (go Sharp.native none [0,0]) 0 1 = true := by decide

theorem reset (p t : S) (i j : Q) : Same machine (go machine p [i,j]) (go machine t [i,j]) := by
  have e : ∀ p i j, phase (go machine p [i,j]) = 2 := by decide +kernel
  exact blind ((e p i j).trans (e t i j).symm)
end ChangeQuestion.Eleven
#print axioms ChangeQuestion.Eleven.fits
#print axioms ChangeQuestion.Eleven.all_live
#print axioms ChangeQuestion.Eleven.repeats
#print axioms ChangeQuestion.Eleven.matrix
#print axioms ChangeQuestion.Eleven.advance
#print axioms ChangeQuestion.Eleven.blind
#print axioms ChangeQuestion.Eleven.three
#print axioms ChangeQuestion.Eleven.distinguish
#print axioms ChangeQuestion.Eleven.reset
