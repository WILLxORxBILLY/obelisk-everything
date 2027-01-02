import Std
namespace Splice
set_option autoImplicit false
-- States act on the right. Both the full and the projected action use involutions.
variable {X A Y : Type} (step : X → A → X) (move : Y → A → Y)
def run (s : X → A → X) (x : X) (l : List A) := l.foldl s x
theorem cat (x : X) (a b : List A) :
    run step x (a ++ b) = run step (run step x a) b := List.foldl_append
theorem reverse (inv : ∀ x a, step (step x a) a = x) (x : X) (a : List A) :
    run step (run step x a) a.reverse = x := by
  induction a generalizing x with
  | nil => rfl
  | cons i l ih =>
    rw [List.reverse_cons,cat]
    change step (run step (run step (step x i) l) l.reverse) i = x
    rw [ih,inv]
theorem equivariant (t : X → Y) (h : ∀ x a, t (step x a) = move (t x) a)
    (x : X) (a : List A) :
    t (run step x a) = run move (t x) a := by
  induction a generalizing x with
  | nil => rfl
  | cons i l ih =>
    change t (run step (step x i) l) = run move (move (t x) i) l
    rw [ih,h]
theorem meet (inv : ∀ x a, step (step x a) a = x)
    (t : X → Y) (h : ∀ x a, t (step x a) = move (t x) a)
    (origin target : X) (p q s : List A)
    (finish : run step origin ((p ++ q.reverse) ++ s) = target)
    (silent : t (run step target s.reverse) = t target) :
    run move (t origin) p = run move (t target) q := by
  have h1 : run step target s.reverse = run step origin (p ++ q.reverse) := by
    rw [← finish,cat step origin (p ++ q.reverse),reverse step inv]
  have h2 : run step (run step target s.reverse) q = run step origin p := by
    rw [h1,cat]
    exact (by simpa using reverse step inv (run step origin p) q.reverse)
  rw [← equivariant step move t h,← h2,equivariant step move t h,silent]
-- Discharge the arithmetic of the exclusive search bound.
theorem gap (m u v s bound price : Nat)
    (short : m < 16 + bound + 1)
    (cost : m = u + v + s) (gather : 16 ≤ s)
    (search : u + v ≤ bound → price ≤ u + v + s)
    (reject : 16 + bound < price) : False := by
  have hs := search (by omega)
  omega
#print axioms reverse
#print axioms equivariant
#print axioms meet
#print axioms gap
-- Pricing the length-18 factor. L counts just the ones and fours.
theorem noSix (x y L six : Nat) (mx : x ≤ 4)
    (z : 2 ≤ y) (missing : 6 + (4-x) ≤ L)
    (cap : 5 + L + six + x + y + 1 ≤ 18) :
    six = 0 ∧ 5 + L + x + y + 1 = 18 := by omega
theorem isolated (a b c d : Nat) (ha : 0 < a) (hb : 0 < b)
    (hc : 0 < c) (hd : 0 < d) (cap : 4 + a + b + c + d ≤ 8) :
    a = 1 ∧ b = 1 ∧ c = 1 ∧ d = 1 := by omega
-- Actions of 1, 4, 6 on their hits. The returned toggle mask also controls outside guards.
def fire (y x i : Nat) :=
  let guard := if i = 0 then (x >>> 2) % 2 else if i = 2 then x%2 else 0
  if guard = (y >>> i) % 2 then x else x ^^^ (1 <<< i)
def four := [2,0,1,2]
theorem slide :
    ((List.range 8).all fun y =>
       ([[1,0,2,0],[0,1,2,0],[0,2,1,0],[0,2,0,1],
         [1,2,0,2],[2,1,0,2],[2,0,1,2],[2,0,2,1]] : List (List Nat)).all
         fun w => w.foldl (fire y) 0 == four.foldl (fire y) 0) = true := by decide +kernel
#print axioms noSix
#print axioms isolated
#print axioms slide
end Splice
