import Std

/-!
The three perfect pairings of the four two-bit words act by translation by
the three nonzero words. All definitions use ordinary Boolean addition mod 2.
The row criterion lifts to arbitrary relations of triples.
-/
set_option autoImplicit false
namespace Pairs

abbrev Word := Bool × Bool
abbrev C := Fin 3
def act (w : Word) (x : Word) : Word := (xor w.1 x.1, xor w.2 x.2)
def nz (x y : Bool) : Prop := x = true ∨ y = true
def add3 (a b c : Bool) := xor (xor a b) c
def code (i : C) : Word := if i = 0 then (true,false)
  else if i = 1 then (false,true) else (true,true)
def color (x y : Bool) : C := if !y then 0 else if !x then 1 else 2

theorem fixedFree : ∀ i : C, ∀ x y : Bool,
    act (code i) (act (code i) (x,y)) = (x,y) ∧ act (code i) (x,y) ≠ (x,y) := by
  decide

theorem threePairings : ∀ a b c : C, ∀ x y : Bool,
    act (code a) (act (code b) (act (code c) (x,y))) = (x,y) ↔
      (a ≠ b ∧ b ≠ c ∧ c ≠ a) := by
  decide

theorem nonzero : ∀ a : C, nz (code a).1 (code a).2 := by
  unfold nz
  decide

theorem row : ∀ a b c : C, (a ≠ b ∧ b ≠ c ∧ c ≠ a) ↔
    (add3 (code a).1 (code b).1 (code c).1 = false ∧
     add3 (code a).2 (code b).2 (code c).2 = false) := by decide

theorem back : ∀ x y : Bool, nz x y → code (color x y) = (x,y) := by
  unfold nz
  decide

universe u
variable {X : Type u}
def even (H : X → X → X → Prop) (u : X → Bool) :=
  ∀ i j k, H i j k → add3 (u i) (u j) (u k) = false

theorem cover (H : X → X → X → Prop) :
    (∃ f : X → C, ∀ i j k, H i j k → f i ≠ f j ∧ f j ≠ f k ∧ f k ≠ f i) ↔
    (∃ u v : X → Bool, even H u ∧ even H v ∧ ∀ i, nz (u i) (v i)) := by
  constructor
  · rintro ⟨f,hf⟩
    refine ⟨fun i => (code (f i)).1,fun i => (code (f i)).2,?_,?_,fun i => nonzero _⟩
    · exact fun i j k h => ((row _ _ _).mp (hf i j k h)).1
    · exact fun i j k h => ((row _ _ _).mp (hf i j k h)).2
  · rintro ⟨u,v,hu,hv,h⟩
    refine ⟨fun i => color (u i) (v i), ?_⟩
    intro i j k t
    apply (row _ _ _).mpr
    simp only [back _ _ (h i),back _ _ (h j),back _ _ (h k)]
    exact ⟨hu i j k t,hv i j k t⟩

#print axioms fixedFree
#print axioms threePairings
#print axioms cover
end Pairs
