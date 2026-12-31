import Lower

namespace Three
open Live Live.Atom
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 10000
def blank : Op → List Atom
  | .xorOne => [x,f,g,x,g,x]
  | .xor2 => [f,g,x,h,g,y,x,g,x,h,g,y,x,f]
  | .and2 => [f,x,g,y,g,h,g,x,g,y,f,h,g]
  | .or2 => [x,y,x,g,x,f,h,g,x,g,y,f,h,g]
  | .copy => [x,f,g,x,g,x,f]
  | .neg => [f]

def applyOne (p q : Bool) (z : Nat) (a : Atom) :=
  turn (name (rail p) (rail q) a) z

def eval (p q : Bool) (z : Nat) (w : List Atom) := w.foldl (applyOne p q) z

theorem blank_correct (o : Op) (p q : Bool) :
    eval p q 1 (blank o) = rail (o.eval p q) ∧
    eval p q (rail (o.eval p q)) (blank o).reverse = 1 := by
  cases o <;> cases p <;> cases q <;> decide

def run4 (w : List Atom) (t : List Nat) : Bool :=
  match w with
  | [] => t.eraseDups.length ≤ 3
  | a::r =>
    let u := [applyOne false false t[0]! a, applyOne true false t[1]! a,
              applyOne false true t[2]! a, applyOne true true t[3]! a]
    decide (t.eraseDups.length ≤ 3) && run4 r u

theorem peak (o : Op) : run4 (blank o) [1,1,1,1] = true := by
  cases o <;> decide

/-- A two-symbol conditional action is a translation on its actual domain.
Each completed row is a permutation of two symbols. -/
theorem two (f : Bool → Bool → Bool)
    (p : ∀ a, f a false ≠ f a true) (a t : Bool) :
    f a t = (t ^^ f false false ^^ (a && (f false false ^^ f true false))) := by
  have u := p false
  have v := p true
  cases a <;> cases t <;> cases e : f false false <;> cases g : f true false <;>
    cases m : f false true <;> cases n : f true true <;> simp_all

def even4 (a b c d : Bool) := (a ^^ b) = (c ^^ d)
theorem preserve (a b c d i j k l u v : Bool)
    (ht : even4 a b c d) (hs : even4 i j k l) :
    even4 (a ^^ u ^^ (i && v)) (b ^^ u ^^ (j && v))
      (c ^^ u ^^ (k && v)) (d ^^ u ^^ (l && v)) := by
  unfold even4 at *
  cases v <;> cases u <;> simp_all [Bool.xor_left_comm, Bool.xor_comm]
  all_goals rw [← Bool.xor_assoc, ht, Bool.xor_assoc]

theorem collision (a b c : Bool) (h : a ≠ b) : ¬even4 a b c c := by
  unfold even4
  cases a <;> cases b <;> cases c <;> simp_all

#print axioms blank_correct
#print axioms peak
#print axioms two
#print axioms preserve
#print axioms collision
end Three
