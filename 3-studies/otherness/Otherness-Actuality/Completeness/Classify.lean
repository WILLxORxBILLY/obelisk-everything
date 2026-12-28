import Closure
set_option autoImplicit false
noncomputable section
namespace Otherness.Completeness
open Otherness.Return
variable {V : Type} [AddCommGroup V] [Module F V]
variable {B : LinearMap.BilinForm F V} {S : Set V} {x y z : V}
def Closed (B : LinearMap.BilinForm F V) (S : Set V) :=
  ∀ ⦃x y⦄, x ∈ S → y ∈ S → B x y = 1 → x+y ∈ S

/-- Only the originally supplied axes label edges. -/
inductive Path (B : LinearMap.BilinForm F V) (S : Set V) (x : V) : V → Prop
 | start : Path B S x x
 | step {q u} : q ∈ S → Path B S x u → Path B S x (turn B q u)

def Generated (B : LinearMap.BilinForm F V) (S : Set V) : Set V :=
  {y | ∃ x ∈ S, Path B S x y}

theorem chain (k : Path B S x y) (h : Path B S y z) : Path B S x z := by
  induction h with
  | start => exact k
  | step n _ ih => exact .step n ih

theorem conjugate (a : B.IsAlt) (r q u : V) :
    turn B (turn B r q) u = turn B r (turn B q (turn B r u)) := by
  have linear (i j : V) : turn B r (i+j) = turn B r i + turn B r j := by
    simp only [turn,map_add,LinearMap.add_apply,add_smul]
    ac_rfl
  have e : B u (turn B r q) = B (turn B r u) q := by
    simpa only [involutive a r u] using isometry a r (turn B r u) q
  rcases binary (B (turn B r u) q) with k|k
  · rw [miss (e.trans k),miss k,involutive a]
  rw [hit (e.trans k),hit k,linear,involutive a]

theorem derivedAxis (a : B.IsAlt) (h : y ∈ Generated B S) (u : V) :
    Path B S u (turn B y u) := by
  obtain ⟨x,k,l⟩ := h
  induction l generalizing u with
  | start => exact .step k .start
  | @step q v n _ ih =>
    rw [conjugate a]
    exact .step n (chain (.step n .start) (ih (turn B q u)))

theorem generatedClosed (a : B.IsAlt) : Closed B (Generated B S) := by
  intro x y hx hy e
  obtain ⟨u,h,p⟩ := hx
  exact ⟨u,h,by rw [← hit e]; exact chain p (derivedAxis a hy x)⟩

theorem stays (k : Closed B S) (xS : x ∈ S) (h : Path B S x y) : y ∈ S := by
  induction h with
  | start => exact xS
  | @step q u n _ ih =>
    rcases binary (B u q) with l|l
    · rw [miss l]; exact ih
    rw [hit l]; exact k ih n l

theorem generatedLeast (a : B.IsAlt) (y : V) :
    y ∈ Generated B S ↔ ∀ T : Set V, S ⊆ T → Closed B T → y ∈ T := by
  constructor
  · rintro ⟨x,k,l⟩ T sub h
    apply stays h (sub k)
    induction l with
    | start => exact .start
    | step n _ ih => exact .step (sub n) ih
  intro h
  exact h _ (fun x k => ⟨x,k,.start⟩) (generatedClosed a)

theorem zeroTest (a : B.IsAlt) : 0 ∈ Generated B S ↔ (0 : V) ∈ S := by
  constructor
  · intro k
    have t := (generatedLeast a _).mp k {u | u ≠ 0 ∨ (0 : V) ∈ S}
    apply Or.resolve_left (t ?_ ?_) (not_not.mpr rfl)
    · intro x h
      by_cases e : x = 0
      · subst x; exact Or.inr h
      exact Or.inl e
    intro x y _ _ e
    exact Or.inl fun n => (edge_nonzero a e).2.2 (sum_zero.mp n)
  exact fun k => ⟨0,k,.start⟩

theorem orbitCriterion (a : B.IsAlt) (nd : B.Nondegenerate) (seed : ∃ x ∈ S, x ≠ 0) :
    (∀ x : V, x ≠ 0 → x ∈ Generated B S) ↔
    ∀ x y : V, x ≠ 0 → y ≠ 0 → Path B S x y := by
  constructor
  · intro all x y nx ny
    have edge (u v : V) (e : B u v = 1) : Path B S u v := by
      have z := derivedAxis a (all (u+v) (fun n => (edge_nonzero a e).2.2 (sum_zero.mp n))) u
      rwa [hit (show B u (u+v) = 1 by rw [map_add,a.self_eq_zero,e,zero_add]),
        ← add_assoc,double,zero_add] at z
    obtain ⟨q,k,l⟩ := Otherness.Closure.common nd nx ny
    exact chain (edge x q k) (edge q y ((Otherness.Return.symm a q y).trans l))
  obtain ⟨u,h,n⟩ := seed
  exact fun k x nx => ⟨u,h,k u x n nx⟩

theorem classify (a : B.IsAlt) :
    Closed B S ↔ ∀ x y : V, Path B S x y → (x ∈ S ↔ y ∈ S) := by
  constructor
  · intro k x y h
    induction h with
    | start => rfl
    | @step q u n _ ih =>
      rw [ih]
      exact ⟨fun l => stays k l (.step n .start),
        fun l => by simpa only [involutive a q u] using stays k l (.step n .start)⟩
  intro h x y l r e
  rw [← hit e]
  exact (h _ _ (.step r .start)).mp l

theorem trapped (a : B.IsAlt) (k : Closed B S) (n : x ∉ S) :
    x ∉ Generated B S := by
  exact fun l => n ((generatedLeast a _).mp l S (fun _ u => u) k)

theorem seedTest (a : B.IsAlt) (nd : B.Nondegenerate)
    (seed : ∃ x ∈ S, x ≠ 0) (w : V) :
    (∀ y, y ∈ Generated B (insert w S)) ↔
      ((0 : V) ∈ S ∨ w = 0) ∧
      ∀ x y : V, x ≠ 0 → y ≠ 0 → Path B (insert w S) x y := by
  obtain ⟨x,k,n⟩ := seed
  rw [← orbitCriterion a nd ⟨x,Set.mem_insert_of_mem _ k,n⟩]
  have z : 0 ∈ Generated B (insert w S) ↔ ((0 : V) ∈ S ∨ w = 0) := by
    rw [zeroTest a,Set.mem_insert_iff,or_comm,eq_comm (a := w)]
  constructor
  · exact fun h => ⟨z.mp (h 0),fun y _ => h y⟩
  rintro ⟨l,r⟩ y
  by_cases e : y = 0
  · subst y; exact z.mpr l
  exact r y e
end Otherness.Completeness
