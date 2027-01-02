import Std
namespace Assignment

-- Index all attained labelings, including ties for one configuration.
-- A terminal refusal for unattained inputs is allowed.
theorem exact {I V A : Type} (ob : I → V) (act : I → A) :
    (∃ f : V → Option A, ∀ i, f (ob i) = some (act i)) ↔
    ∀ i j, ob i = ob j → act i = act j := by
  classical
  constructor
  · rintro ⟨f,h⟩ i j e
    exact Option.some.inj ((h i).symm.trans ((congrArg f e).trans (h j)))
  · intro h
    refine ⟨fun v => if p : ∃ j, ob j = v then some (act (Classical.choose p)) else none, ?_⟩
    intro i
    have p : ∃ j, ob j = ob i := ⟨i,rfl⟩
    simp only [dif_pos p]
    exact congrArg some (h _ _ (Classical.choose_spec p))

-- Necessity and sufficiency of one central scalar when a bare class splits.
theorem oneBit {I V A : Type} (ob : I → V) (s : I → Bool) (a : I → A)
    (enough : ∀ i j, ob i = ob j → s i = s j → a i = a j)
    (i j : I) (same : ob i = ob j) (apart : a i ≠ a j) :
    (∃ f : V × Bool → Option A, ∀ k, f (ob k,s k) = some (a k)) ∧
    ¬(∃ f : V → Option A, ∀ k, f (ob k) = some (a k)) := by
  constructor
  · apply (exact (fun k => (ob k,s k)) a).mpr
    intro p q e
    exact enough p q (congrArg Prod.fst e) (congrArg Prod.snd e)
  · intro t
    exact apart ((exact ob a).mp t i j same)

abbrev Call := Nat × Nat
def shared := ([20,136,97,290,449,396,404,370,248],false)
theorem conflict (f : List Nat × Bool → Call)
    (e : f shared = (1,7)) (u : f shared = (2,6)) : False := by
  have d := e.symm.trans u
  contradiction

-- Right products on seven charged actors, positive cyclic orientation.
-- Each hit toggles the two neighbors. Six rows never encode a timed state here.
def row : Nat → Nat
| 0 => 66 | 1 => 5 | 2 => 10 | 3 => 20 | 4 => 40 | 5 => 80 | _ => 33
def play : Nat → List Nat → Option Nat
| h,[] => some h
| h,i::w => if h.testBit i then play (h ^^^ row i) w else none
theorem four : play 126 [4,1,6,1] = some 119 ∧
    play 126 [4,6] = some 119 := by decide +kernel
def launch (h : Nat) := h ^^^ 77
theorem entrances :
    (play 89 [6,5] = some 40 ∧ play (launch 40) [2] = some 111) ∧
    play (launch 102) [3] = some 63 := by decide +kernel
-- Signed products of v with 7 actor symbols represented in ascending order.
-- The sign from appending i is the square plus all crossed neighbors.
def append (p : Nat × Bool) (i : Nat) : Nat × Bool :=
  let h := p.1
  let b := (h.testBit i ^^ (if i < 6 then h.testBit (i+1) else false))
  let c := (if i = 0 then h.testBit 6 else false)
  (h ^^^ (1 <<< i), (p.2 ^^ b) ^^ c)
def lap (w : List Nat) : Nat × Bool :=
  ((List.range 7).flatMap fun b => w.map fun i => (i+3*b)%7).foldl append (0,false)
theorem signs : lap [4,1,6,1] = (0,true) ∧ lap [4,6] = (0,false) := by decide +kernel
def openPath : Nat → Nat
| 0 => 2 | 1 => 5 | 2 => 10 | 3 => 20 | 4 => 40 | _ => 16
def path : Nat → List Nat → Option Nat
| h,[] => some h
| h,i::w => if h.testBit i then path (h ^^^ openPath i) w else none
theorem displaced :
    path 44 [2,1,0,5,4,3] = some 13 ∧
    path 13 [0,1,3,2,4,3,5,3] = some 44 := by decide +kernel
#print axioms exact
#print axioms oneBit
#print axioms conflict
#print axioms four
#print axioms entrances
#print axioms signs
#print axioms displaced
end Assignment
