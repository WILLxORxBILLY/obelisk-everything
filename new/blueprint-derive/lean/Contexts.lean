import Descent

/- The action list includes each slot of a supplied binary interaction, separately. -/
namespace Derive
variable {X A R O : Type} (act : A → X → X) (mul : X → X → X)

def context : A ⊕ X ⊕ X → X → X
  | .inl a => act a
  | .inr (.inl y) => fun x => mul x y
  | .inr (.inr x) => fun y => mul x y

theorem slots (rel : X → X → Prop)
    (self : ∀ x, rel x x)
    (chain : ∀ a b c, rel a b → rel b c → rel a c) :
    (∀ x y, rel x y → ∀ f, rel (context act mul f x) (context act mul f y)) ↔
    (∀ x y, rel x y → ∀ a, rel (act a x) (act a y)) ∧
    (∀ x y u v, rel x y → rel u v → rel (mul x u) (mul y v)) := by
  constructor
  · intro h
    exact ⟨fun x y eq a => h x y eq (.inl a),fun x y u v xy uv =>
      chain _ (mul y u) _ (h x y xy (.inr (.inl u))) (h u v uv (.inr (.inr y)))⟩
  · rintro ⟨h,m⟩ x y eq (a | (z | z))
    · exact h x y eq a
    · exact m x y z z eq (self z)
    · exact m z z x y (self z) eq

theorem joint (v : X → O) :
    let F := future v (context act mul)
    ∀ x y u w, F x y → F u w → F (mul x u) (mul y w) := by
  let F := future v (context act mul)
  have self : ∀ x, F x x := fun _ _ => rfl
  have chain : ∀ x y z, F x y → F y z → F x z :=
    fun _ _ _ h k t => (h t).trans (k t)
  exact ((slots act mul F self chain).mp
    (fun x y e => ((derivative _ _ x y).mp e).2)).2

-- Even associativity cannot replace one of the slots. The three-case example has
-- an idempotent right map f = [0,2,2]. With fewer cases, every observation is
-- either constant or injective and is therefore preserved by every context.
def blind (x : Fin 3) := decide (x.val = 2)
def product (_ y : Fin 3) : Fin 3 := if y.val = 0 then 0 else 2

theorem missingSlot :
    (∀ x y z, product (product x y) z = product x (product y z)) ∧
    (∀ x y z, blind x = blind y → blind (product x z) = blind (product y z)) ∧
    blind 0 = blind 1 ∧ blind (product 0 0) ≠ blind (product 0 1) := by decide

theorem smallest (small : ∀ x y z : X, x = y ∨ y = z ∨ x = z)
    (v : X → O) (f : X → X) (x y : X) (eq : v x = v y) : v (f x) = v (f y) := by
  by_cases e : x = y
  · rw [e]
  · have const : ∀ z, v z = v y := by
      intro z
      rcases small x y z with h|h|h
      · exact False.elim (e h)
      · rw [h]
      · rw [← h,eq]
    exact (const _).trans (const _).symm

end Derive
#print axioms Derive.slots
#print axioms Derive.joint
#print axioms Derive.missingSlot
#print axioms Derive.smallest

/- Ordered complete cases are represented by the partial output of the bank.
   Histories in this file are oldest-first. A prefix is legal if some completion
   exists. Extending an illegal prefix remains illegal. -/
namespace Derive
variable {A O G : Type} (answer : List A → Option O) (grade : List A → G)
  (live : List A → Bool)

def add (a : A) (h : List A) := h ++ [a]

def seen (h : List A) := (if live h then some (grade h) else none, answer h)

theorem extension (h t : List A) : run add h t = h ++ t := by
  induction t generalizing h with
  | nil => simp [run]
  | cons a t ih => simp [run,ih,add]

-- Deterministic transport needs only the equality of projected grades, not a stored
-- actor table in the proof. Finite programs specialize the hypothesis to a guard.
theorem residual
    (admissible : ∀ h, live h = true ↔ ∃ t o, answer (h ++ t) = some o)
    (transport : ∀ x y a, grade x = grade y → grade (add a x) = grade (add a y))
    (x y : List A) (lx : live x = true) (ly : live y = true) :
    future (seen answer grade live) add x y ↔
    grade x = grade y ∧ ∀ t, answer (x ++ t) = answer (y ++ t) := by
  constructor
  · intro h
    have first := congrArg Prod.fst (h [])
    simp [seen,lx,ly,run] at first
    exact ⟨first,fun t => by simpa [seen,extension] using congrArg Prod.snd (h t)⟩
  · rintro ⟨g,h⟩ t
    have grades : ∀ u v, grade u = grade v → grade (run add u t) = grade (run add v t) := by
      intro u v eq
      induction t generalizing u v with
      | nil => exact eq
      | cons a s ih => exact ih _ _ (transport u v a eq)
    have eq : live (x ++ t) = live (y ++ t) := by
      apply Bool.eq_iff_iff.mpr
      simp only [admissible,List.append_assoc,h]
    have b := grades x y g
    simp only [extension] at b
    simp only [seen,extension,eq,b,h]

end Derive
#print axioms Derive.extension
#print axioms Derive.residual
