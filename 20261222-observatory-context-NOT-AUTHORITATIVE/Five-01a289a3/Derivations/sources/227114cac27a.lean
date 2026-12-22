import OrbitBlocks

/-! After forgetting the external grading, the rational matrix units
act on four diagonal summands. This argument needs only addition.
It checks reconstruction, equivariance of the projections on matrix
units, and the descent of intertwiners to one value per block. -/
namespace Resolve.Representations
open Junction Lean.Grind
variable {X V W : Type} [AddCommMonoid V] [AddCommMonoid W] {f : K4 → X}

structure Action (f : K4 → X) (V : Type) [AddCommMonoid V] where
  E : K4 → K4 → V → V
  add : ∀ i j x y, E i j (x+y) = E i j x + E i j y
  zero : ∀ i j, E i j 0 = 0
  off : ∀ i j, f i ≠ f j → ∀ x, E i j x = 0
  miss : ∀ i j k l, j ≠ k → ∀ x, E i j (E k l x) = 0
  hit : ∀ i j l, f i = f j → f j = f l → ∀ x, E i j (E j l x) = E i l x
  complete : ∀ x, E 0 0 x + E 1 1 x + E 2 2 x + E 3 3 x = x

variable (A : Action f V) (B : Action f W)
def Fiber (i : K4) := {v : V // A.E i i v = v}
def proj (i : K4) (x : V) : Fiber A i := ⟨_,A.hit i i i rfl rfl x⟩
def collect (v : ∀ i, Fiber A i) := (v 0).val + (v 1).val + (v 2).val + (v 3).val

theorem reconstruct (x : V) : collect A (fun i => proj A i x) = x := A.complete x

theorem read (i j : K4) (x : Fiber A j) :
    A.E i i x.val = if i = j then x.val else 0 := by
  split
  · subst j; exact x.property
  · rename_i h
    have k := A.miss i i j j h x.val
    rwa [x.property] at k

theorem components (v : ∀ i, Fiber A i) (i : K4) : proj A i (collect A v) = v i := by
  apply Subtype.ext
  simp only [proj,collect,A.add,read]
  have k : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 :=
    (by decide : ∀ i : K4, i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3) i
  rcases k with z|z|z|z <;> subst i <;> simp [AddCommMonoid.add_zero,AddCommMonoid.zero_add]

def along {i j : K4} (h : f i = f j) (x : Fiber A j) : Fiber A i :=
  ⟨_,A.hit i i j rfl h x.val⟩

theorem inverse {i j : K4} (h : f i = f j) (x : Fiber A i) :
    along A h (along A h.symm x) = x :=
  Subtype.ext ((A.hit i j i h h.symm x.val).trans x.property)

theorem compose {i j k : K4} (h : f i = f j) (g : f j = f k) (x : Fiber A k) :
    along A h (along A g x) = along A (h.trans g) x :=
  Subtype.ext (A.hit i j k h g x.val)

def Intertwines (p : V → W) := ∀ i j x, p (A.E i j x) = B.E i j (p x)

theorem determine (p q : V → W) (a : Intertwines A B p) (b : Intertwines A B q)
    (h : ∀ i, ∃ j, f i = f j ∧ ∀ x : Fiber A j, p x.val = q x.val) : p = q := by
  funext x
  have eq (i : K4) : B.E i i (p x) = B.E i i (q x) := by
    obtain ⟨j,g,k⟩ := h i
    have l := k (along A g.symm (proj A i x))
    change p (A.E j i (A.E i i x)) = q (A.E j i (A.E i i x)) at l
    rw [A.hit j i i g.symm rfl] at l
    rw [← a,← b,← A.hit i j i g g.symm,a i j,b i j,l]
  exact (B.complete (p x)).symm.trans (by rw [eq,eq,eq,eq,B.complete])

local instance vec : AddCommMonoid (K4 → Rat) where
  zero := fun _ => 0
  add x y i := x i + y i
  add_zero := by intro x; funext i; exact Rat.add_zero _
  add_assoc := by intro x y z; funext i; exact Rat.add_assoc _ _ _
  add_comm := by intro x y; funext i; exact Rat.add_comm _ _

private theorem plusAt (x y : K4 → Rat) (i : K4) : (x+y) i = x i + y i := rfl
private theorem nilAt (i : K4) : (0 : K4 → Rat) i = 0 := rfl

/- A concrete module for every partition, including both extremes. -/
open Classical in
noncomputable def standard (g : K4 → X) : Action g (K4 → Rat) where
  E i j x u := if g i = g j ∧ u = i then x j else 0
  add := by intro i j x y; funext u; simp only [plusAt]; split <;> grind
  zero := by intro i j; funext u; simp [nilAt]
  off := by intro i j k x; funext u; simp [k,nilAt]
  miss := by intro i j k l h x; funext u; simp [h,nilAt]
  hit := by
    intro i j l a b x
    funext u
    simp only [a,b,true_and,ite_true]
  complete := by
    intro x
    funext u
    have k : u = 0 ∨ u = 1 ∨ u = 2 ∨ u = 3 :=
      (by decide : ∀ i : K4, i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3) u
    rcases k with z|z|z|z <;> subst u <;> simp [plusAt] <;> grind

end Resolve.Representations
#print axioms Resolve.Representations.reconstruct
#print axioms Resolve.Representations.read
#print axioms Resolve.Representations.components
#print axioms Resolve.Representations.inverse
#print axioms Resolve.Representations.compose
#print axioms Resolve.Representations.determine
#print axioms Resolve.Representations.plusAt
#print axioms Resolve.Representations.nilAt
#print axioms Resolve.Representations.standard
