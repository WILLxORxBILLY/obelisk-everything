import Std
namespace Projection
set_option autoImplicit false
abbrev V (ι : Type) := ι → Bool
variable {ι : Type} [DecidableEq ι]
def add (x y : V ι) : V ι := fun i => x i ^^ y i
def drop (r : V ι) (g : ι) (x : V ι) := if x g then add x r else x
def step (A : ι → V ι → Bool) (y x : V ι) (i : ι) : V ι :=
  fun j => if i = j then x j ^^ (y i ^^ A i x) else x j

def Linear (A : ι → V ι → Bool) := ∀ i x y, A i (add x y) = (A i x ^^ A i y)
variable (A : ι → V ι → Bool) (lin : Linear A) (r : V ι) (rad : ∀ i, A i r = false)
include lin in
theorem combine (x y a b : V ι) (i : ι) :
    step A (add a b) (add x y) i = add (step A a x i) (step A b y i) := by
  funext j
  simp only [step,lin i x y,add]
  split <;> cases x j <;> cases y j <;> cases a i <;> cases b i <;> cases A i x <;> cases A i y <;> rfl

include lin rad in
theorem translate (x a : V ι) (i : ι) :
    step A a (add x r) i = add (step A a x i) r := by
  funext j
  simp only [step,lin i x r,rad,add]
  split <;> cases x j <;> cases r j <;> cases a i <;> cases A i x <;> rfl

omit [DecidableEq ι] in
theorem same (x : V ι) (g : ι) (hg : r g = true) :
    drop r g (add x r) = drop r g x := by
  funext j
  cases t : x g <;> simp [drop,add,t,hg]

include lin rad in
theorem project (x a : V ι) (i g : ι) (hg : r g = true) :
    drop r g (step A a (drop r g x) i) = drop r g (step A a x i) := by
  cases t : x g
  · rw [show drop r g x = x by simp [drop,t]]
  · rw [show drop r g x = add x r by simp [drop,t], translate A lin r rad, same r _ g hg]

include lin rad in
theorem commuteWord (x a : V ι) (w : List ι) :
    w.foldl (step A a) (add x r) = add (w.foldl (step A a) x) r := by
  induction w generalizing x with
  | nil => rfl
  | cons i t ih => rw [List.foldl_cons,translate A lin r rad,ih,List.foldl_cons]

#print axioms combine
#print axioms project
#print axioms commuteWord
end Projection
