import Constraint
import Relative
open Constraint
namespace Other
variable {I Z : Type} (D : I → I → Prop)

theorem forced (s : ∀ x y, D x y → D y x) (d : ∀ x, ¬ D x x)
    {x y : I} (e : D x y) : Informative D :=
  (information D).mpr (fun f => d x (f x x ⟨y,e⟩ ⟨y,s x y e⟩))

-- A three-corner witness forbids the converse of a nonconstant rule.
theorem strict {X Y : Type} (R : X → Y → Prop) {x a : X} {b y : Y}
    (u : R x b) (v : R a y) (w : R a b) (n : ¬ R x y) :
    Hull R x y ∧ ∃ p q, Rule R p q ∧ p x ∧ ¬ q y ∧ q b ∧ ¬ p a := by
  refine ⟨closed R a b x y (contained R w) (contained R u) (contained R v),
    fun i => ∀ j, R i j → R x j,R x,fun _ j e h => h j e,fun _ h => h,n,u,?_⟩
  exact fun h => n (h y v)

theorem erase (s : ∀ x y, D x y → D y x) (c : Relative.Connected D)
    {x y : I} (e : D x y) :
    (∀ a b, Hull D a b) ↔ ∃ t n, Relative.Walk D (2*n+1) t t := by
  rw [← Relative.odd D s c e]
  constructor
  · intro h a b
    let p := Relative.Together D a
    let q := fun j => ∃ i, D i j ∧ p i
    have k : Test D p q := by
      intro i j u
      constructor
      · exact fun g => ⟨i,u,g⟩
      · rintro ⟨l,v,g⟩
        exact .step g v u
    exact (h b y p q k).mpr ((h a y p q k).mp (.refl _))
  · intro h a b p q k
    have t := Relative.common (D := D) p q (fun i j g => propext (k i j g)) (h a x)
    exact (Iff.of_eq t).trans ((k x y e).trans
      (Iff.of_eq (Relative.common (D := D) q p
        (fun i j g => propext (k j i (s i j g)).symm) (h y b))))

theorem oddFlat (s : ∀ x y, D x y → D y x) (c : Relative.Connected D)
    {x y : I} (e : D x y) (o : ∃ t n, Relative.Walk D (2*n+1) t t)
    {H : Edge D → Z} (l : Rec (L D) H) (r : Rec (T D) H) (i j : Edge D) :
    H i = H j :=
  flat D l r (fun v => (gap D).mp v (fun a b _ _ => (erase D s c e).mpr o a b)) i j

-- A graph with a triangle and one pendant edge.
def tail (a b : Fin 4) : Prop := a ≠ b ∧ (a = 0 ∨ b = 0 ∨ (a ≠ 3 ∧ b ≠ 3))
instance (a b : Fin 4) : Decidable (tail a b) := by unfold tail; infer_instance
def joint (a b : Fin 4) := ∃ z, tail a z ∧ tail b z
instance (a b : Fin 4) : Decidable (joint a b) := by unfold joint; infer_instance

theorem exampleJoint :
    (∀ a b, tail a b → tail b a) ∧ (∀ a, ¬ tail a a) ∧
    (∀ a b, joint a b ↔ joint b a) ∧
    tail 0 1 ∧ tail 0 3 ∧ joint 0 1 ∧ ¬ joint 0 3 := by decide

theorem exampleFlat {H : Edge tail → Z} (l : Rec (L tail) H) (r : Rec (T tail) H)
    (i j : Edge tail) : H i = H j := by
  have s := exampleJoint.1
  have c : Relative.Connected tail := by
    intro P k a b h
    have m : ∀ t, t ≠ 0 → tail t 0 := by decide
    have g : P 0 := by
      by_cases e : a = 0
      · exact e ▸ h
      · exact k a 0 (m a e) h
    by_cases e : b = 0
    · exact e.symm ▸ g
    · exact k 0 b (s b 0 (m b e)) g
  exact oddFlat tail s c (x := 0) (y := 1) (by decide)
    ⟨0,1,.more (.more (.more (.zero 0) (z := 1) (by decide)) (z := 2) (by decide)) (by decide)⟩ l r i j
end Other
#print axioms Other.forced
#print axioms Other.strict
#print axioms Other.erase
#print axioms Other.oddFlat
#print axioms Other.exampleJoint
#print axioms Other.exampleFlat

namespace Other
def swap (a b i : Fin 3) := if i = a then b else if i = b then a else i
theorem perm : ∀ a b i j, swap a b (swap a b i) = i ∧
    (swap a b i ≠ swap a b j ↔ i ≠ j) := by decide
theorem noAnonymous {Z : Type} (H : Fin 3 → Fin 3 → Z)
    (fixed : ∀ a b i j, i ≠ j → H (swap a b i) (swap a b j) = H i j)
    (i j : Fin 3) (n : i ≠ j) : H i j = H 0 1 := by
  let k := swap i 0 j
  have e : swap i 0 i = 0 := by simp [swap]
  have p : 0 ≠ k := e ▸ ((perm i 0 i j).2.mpr n)
  have f := fixed i 0 i j n
  rw [e] at f
  have g := fixed k 1 0 k p
  have r : swap k 1 0 = 0 := by simp [swap,p]
  have s : swap k 1 k = 1 := by simp [swap]
  rw [r,s] at g
  exact f.symm.trans g.symm
end Other
#print axioms Other.noAnonymous
