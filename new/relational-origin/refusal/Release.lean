import Std
namespace Release

-- F8 and F18 in the form used by the proof. The shear law follows
-- from bilinearity applied to x + B(a,x) a.
structure Plane (V : Type) where
  b : V → V → Bool
  turn : V → V → V
  sym : ∀ x y, b x y = b y x
  alt : ∀ x, b x x = false
  shear : ∀ a x y, b (turn a x) y = (b x y ^^ (b a x && b a y))

variable {V : Type} (p : Plane V)

def atSide (a x : V) (s : Bool) := if s then p.turn a x else x

theorem cut (a x y : V) (s t : Bool) :
    p.b (atSide p a x s) (atSide p a y t) =
    (p.b x y ^^ ((p.b a x && p.b a y) && (s ^^ t))) := by
  have r : p.b x (p.turn a y) = (p.b x y ^^ (p.b a x && p.b a y)) := by
    rw [p.sym x, p.shear, p.sym y, Bool.and_comm (p.b a y)]
  have u : p.b a (p.turn a y) = p.b a y := by
    rw [p.sym a, p.shear, p.alt, p.sym y]
    simp
  cases s <;> cases t <;> simp [atSide, p.shear, r, u]

theorem obligation {a x y : V} (sil : p.b x y = false) (s t : Bool) :
    p.b (atSide p a x s) (atSide p a y t) = false ↔
    (p.b a x = true → p.b a y = true → s = t) := by
  rw [cut,sil]
  cases p.b a x <;> cases p.b a y <;> cases s <;> cases t <;> decide

theorem restored {x y : V} (hit : p.b x y = true) :
    p.b y (p.turn x y) = true ∧ p.b x (p.turn x y) = true := by
  constructor
  · rw [p.sym,p.shear,p.alt,hit]; rfl
  · rw [p.sym,p.shear,p.alt,hit,p.sym y x,hit]; rfl

-- For a common hot neighbor, silence cannot persist through a unilateral turn.
theorem wedge {a x y : V} (sil : p.b x y = false)
    (hx : p.b a x = true) (hy : p.b a y = true) :
    p.b x (p.turn a y) = true ∧ p.b (p.turn a x) (p.turn a y) = false := by
  constructor
  · rw [p.sym,p.shear,p.sym y x,sil,hx,hy]; rfl
  · simpa [atSide] using (obligation p (a:=a) sil true true).2 (fun _ _ => rfl)

-- Component closure of the mandatory moves in an undirected adjacency relation.
variable {I : Type} (edge : I → I → Prop) (root : I → Prop)
inductive Reach : I → Prop where
  | start {i : I} : root i → Reach i
  | add {i j : I} : Reach i → edge i j → Reach j

def Safe (moves : I → Prop) := ∀ i j, edge i j → (moves i ↔ moves j)

theorem least (m : I → Prop) (seeds : ∀ i, root i → m i)
    (ok : Safe edge m) : ∀ i, Reach edge root i → m i := by
  intro i hi
  induction hi with
  | start h => exact seeds _ h
  | add _ e ih => exact (ok _ _ e).mp ih

theorem possible (sym : ∀ i j, edge i j → edge j i) (fixed : I → Prop) :
    (∃ m : I → Prop, (∀ i, root i → m i) ∧ Safe edge m ∧ (∀ i, fixed i → ¬ m i)) ↔
    ∀ i, fixed i → ¬ Reach edge root i := by
  constructor
  · rintro ⟨m,seeds,safe,h⟩ i fi ri
    exact h i fi (least edge root m seeds safe i ri)
  · intro h
    exact ⟨Reach edge root,fun _ z => .start z,
      fun i j ij => ⟨fun z => .add z ij,fun z => .add z (sym i j ij)⟩,h⟩

-- Singleton r and hot-pair fusion r XOR 1 carry opposite replies.
def persists (old new : Bool) := old = false → new = false

theorem rigidity (x y : Bool) :
    (persists x y ∧ persists (x ^^ true) (y ^^ true)) ↔ x = y := by
  cases x <;> cases y <;> simp [persists]

-- On an unreleased transition graph, silence persists on arbitrary continuations
-- exactly when the responding predicate is closed under one step.
theorem forever (reply : I → Bool) :
    (∀ i j, edge i j → persists (reply i) (reply j)) ↔
    ∀ i j, Reach edge (fun v => v = i) j → persists (reply i) (reply j) := by
  constructor
  · intro h i j path
    induction path with
    | start eq => subst_vars; exact fun u => u
    | add _ e ih => exact fun z => h _ _ e (ih z)
  · intro h i j e
    exact h i j (.add (.start rfl) e)

#print axioms cut
#print axioms obligation
#print axioms wedge
#print axioms restored
#print axioms possible
#print axioms rigidity
#print axioms forever
end Release
