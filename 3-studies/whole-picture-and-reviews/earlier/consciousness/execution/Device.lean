import Mathlib.FieldTheory.Finiteness

/- A six-coordinate replay. D is never a control. Operations are in
execution order, starting from the left. The blocked extra controls
include j+d, j+e and j+d+e, which can record the outside bit. -/
namespace Device
set_option autoImplicit false
abbrev X := Bool × Bool × Bool × Bool × Bool × Bool
def A : X := (true,false,false,false,false,false)
def B : X := (false,true,false,false,false,false)
def C : X := (false,false,true,false,false,false)
def d : X := (false,false,false,false,true,false)
def e : X := (false,false,false,false,false,true)
def plus : X → X → X
 | (a,b,c,f,g,h),(u,v,w,r,s,t) => (xor a u,xor b v,xor c w,xor f r,xor g s,xor h t)
def j := plus A (plus B C)
def ad := plus A d
def pair : X → X → Bool
 | (a,b,c,f,g,h),(u,v,w,r,s,t) =>
    (a && (v ^^ w ^^ r)) ^^ (b && (u ^^ w ^^ r)) ^^ (c && (u ^^ v ^^ r)) ^^
    (f && (u ^^ v ^^ w)) ^^ (g && t) ^^ (h && s)
def turn (q x : X) := if pair x q then plus x q else x
def run (w : List X) (x : X) := w.foldl (fun z q => turn q z) x
def flag (x : X) := plus (if pair x j then plus x d else x) (if pair x d then j else plus j j)
def Q : X → Bool
 | (a,b,c,f,g,h) => (c && f) ^^ ((a ^^ c ^^ f) || (b ^^ c ^^ f)) ^^ (g || h)
def step := [A,C,d,ad,C,e,ad,B]
def half := [A,B,ad,C]
def six := [A,plus B C,d,ad,plus (plus B C) d,plus j d]
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000

theorem hidden : ∀ x : X, pair x j = x.2.2.2.1 := by decide +kernel
theorem eight : ∀ x : X, run half (run half x) = flag x := by decide +kernel
theorem twenty_four : ∀ x : X, run step (run step (run step x)) = turn j x := by
  decide +kernel
theorem short : ∀ x : X, run six x = turn j x := by decide +kernel
theorem obstruct : ∀ q x : X, Q q = true → Q (turn q x) = Q x := by decide +kernel
theorem words (w : List X) (h : ∀ q ∈ w, Q q = true) (x : X) : Q (run w x) = Q x := by
  induction w generalizing x with
  | nil => rfl
  | cons q w ih =>
    change Q (run w (turn q x)) = Q x
    rw [ih (fun a ha => h a (List.mem_cons_of_mem q ha)),obstruct q x (h q (by simp))]
def outside : X := (false,false,false,true,false,false)

theorem impossible (w : List X) (h : ∀ q ∈ w, Q q = true) :
    run w outside ≠ turn j outside ∧ run w outside ≠ flag outside := by
  have eq := words w h outside
  constructor <;> intro bad <;> rw [bad] at eq <;> revert eq <;> decide +kernel

theorem imperfect : ∀ x : X, run [d,plus j d] x = turn j (flag x) := by decide +kernel
theorem invisible : ∀ x : X, ∀ q ∈ [A,B,C,d,e], pair q (turn j x) = pair q x := by
  decide +kernel

#print axioms hidden
#print axioms eight
#print axioms twenty_four
#print axioms short
#print axioms obstruct
#print axioms words
#print axioms impossible
#print axioms imperfect
#print axioms invisible
end Device
