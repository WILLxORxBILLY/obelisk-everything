import Mediation
namespace Circular
open Obelisk Reality Mediation
set_option autoImplicit false
variable {X M : Type}
def step (B R : Rel X) : Rel X := fun x y => B x y ∧ common R x y
def emptyR : Rel X := fun _ _ => False
def solution (B R : Rel X) := step B R = R
theorem off_fixed (B : Rel X) : solution B emptyR := by
  unfold solution
  funext x y
  simp [step,common,emptyR]

theorem inside (B R : Rel X) (h : solution B R) : ∀ x y, R x y → B x y := by
  intro x y e
  exact (show step B R x y from h.symm ▸ e).1

theorem greatest (B R : Rel X) (h : solution B R) :
    ∀ x y, R x y → ordinary B x y := by
  intro x y e
  have k : step B R x y := by rw [h];exact e
  obtain ⟨ab,z,l,r⟩ := k
  exact ⟨ab,z,inside B R h x z l,inside B R h y z r⟩

theorem on_fixed (B : Rel X) (sym : ∀ x y, B x y → B y x) :
    solution B (ordinary B) := by
  unfold solution
  funext x y
  apply propext
  constructor
  · rintro ⟨ab,z,l,r⟩
    exact ⟨ab,z,l.1,r.1⟩
  · rintro ⟨ab,z,l,r⟩
    exact ⟨ab,z,legs B sym ab l r⟩

theorem unique_iff (B : Rel X) (sym : ∀ x y, B x y → B y x) :
    (∀ R, solution B R → R = emptyR) ↔ ¬ ∃ x y, ordinary B x y := by
  constructor
  · rintro all ⟨x,y,e⟩
    have h := all _ (on_fixed B sym)
    rw [h] at e
    exact e
  · intro n R h
    funext x y
    exact propext ⟨fun e => n ⟨x,y,greatest B R h x y e⟩, fun no => False.elim no⟩

theorem live_unique (B R : Rel X) (h : solution B R) (hom : homogeneous B R)
    (live : ∃ x y, R x y) : R = ordinary B := by
  obtain ⟨a,b,e⟩ := live
  have core := greatest B R h a b e
  funext x y
  apply propext
  refine ⟨greatest B R h x y,fun l => ?_⟩
  exact (hom a b x y core.1 l.1 (iff_of_true core.2 l.2)).mp e

-- A pointwise minimal active edge rank cannot have even one strictly prior parent.
theorem no_rank (B R : Rel X) (live : ∃ x y, R x y)
    (rank : X → X → Nat)
    (prior : ∀ x y, R x y → B x y ∧ ∃ z, R x z ∧ R y z ∧ rank x z < rank x y) :
    False := by
  have bound : ∀ n x y, rank x y = n → R x y → False := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro x y eq e
      obtain ⟨_,z,l,_,lt⟩ := prior x y e
      exact ih (rank x z) (eq ▸ lt) x z rfl l
  obtain ⟨x,y,e⟩ := live
  exact bound _ x y rfl e

def iterate (B R : Rel X) : Nat → Rel X
  | 0 => R
  | n+1 => step B (iterate B R n)

theorem stays (B R : Rel X) (h : solution B R) (n : Nat) :
    iterate B R n = R := by
  induction n with
  | zero => rfl
  | succ n ih => rw [iterate,ih]; exact h

-- All first-round links are inside the two color classes of a bipartite start.
theorem bipartite (B R : Rel X) (c : X → Bool)
    (proper : ∀ x y, R x y → c x ≠ c y) (n : Nat) :
    ∀ x y, iterate B R (n+1) x y → c x = c y := by
  induction n with
  | zero =>
    rintro x y ⟨_,z,l,r⟩
    have a := proper x z l
    have b := proper y z r
    cases k : c x <;> cases j : c y <;> cases u : c z <;> simp_all
  | succ n ih =>
    rintro x y ⟨_,z,l,r⟩
    exact (ih x z l).trans (ih y z r).symm

theorem cuts_preserved (B R : Rel X) (c : X → M)
    (same : ∀ x y, R x y → c x = c y) (n : Nat) :
    ∀ x y, iterate B R n x y → c x = c y := by
  induction n with
  | zero => exact same
  | succ n ih =>
    rintro x y ⟨_,z,l,r⟩
    exact (ih x z l).trans (ih y z r).symm

def world (B : Rel X) (i : Bool) : Rel X := if i then ordinary B else emptyR
theorem cost (B : Rel X) (e : ∃ x y, ordinary B x y) (m : Bool → M) :
    Recovers (fun i => (B,m i)) (world B) ↔ m false ≠ m true := by
  rw [Recovers,recovery_iff_constant_on_fibres]
  constructor
  · intro same eq
    obtain ⟨x,y,p⟩ := e
    have h : emptyR = ordinary B := same false true (Prod.ext rfl eq)
    rw [← h] at p
    exact p
  · intro sep i j eq
    have h := (recovery_iff_constant_on_fibres _ _).mp ((Reality.static B m).mpr sep) i j eq
    change i = j at h
    rw [h]
end Circular
#print axioms Circular.off_fixed
#print axioms Circular.on_fixed
#print axioms Circular.greatest
#print axioms Circular.unique_iff
#print axioms Circular.live_unique
#print axioms Circular.no_rank
#print axioms Circular.stays
#print axioms Circular.bipartite
#print axioms Circular.cuts_preserved
#print axioms Circular.cost
