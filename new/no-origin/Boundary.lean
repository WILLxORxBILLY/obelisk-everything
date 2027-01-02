import Std
namespace Boundary

-- A static structure and arbitrary permission relation always admit empty performance.
theorem frozen {S A : Type} (base : S) (static : S → Prop)
    (admit : S → A → Prop) (given : static base) :
    ∃ performed : A → Prop, static base ∧ (∀ a, performed a → admit base a) ∧
        ¬ ∃ a, performed a := by
  exact ⟨fun _ => False, given, fun _ h => h.elim, fun ⟨_,h⟩ => h⟩

theorem triangle (a b c : Bool) (x : xor a b = true) (y : xor b c = true) :
    xor a c = false := by
  cases a <;> cases b <;> cases c <;> simp_all

-- At a departure from a leaf, the only possible earlier cut has shape b.
theorem seam {V : Type} (R : V → V → Prop) (c b : V)
    (only : ∀ x, R x c → x = b) (p : Option V)
    (legal : ∀ x, p = some x → R x c) : p = none ↔ p ≠ some b := by
  constructor
  · intro h
    simp [h]
  · intro h
    cases p with
    | none => rfl
    | some x => exact False.elim (h (congrArg some (only x (legal x rfl))))

-- An executable predecessor choice keeps an earlier cut available at every depth.
def back {V : Type} (prev : V → V) (s : V) : Nat → V
  | 0 => s
  | n+1 => prev (back prev s n)

theorem infinitePast {V : Type} (R : V → V → Prop) (prev : V → V) (s : V)
    (ok : ∀ x, R (prev x) x) : ∀ n, R (back prev s (n+1)) (back prev s n) := by
  intro n
  exact ok _

theorem pastBound {V : Type} (R : V → V → Prop) (rank : V → Nat)
    (strict : ∀ x y, R x y → rank x < rank y)
    (cut : Nat → V) (n : Nat) (hist : ∀ i, i < n → R (cut (i+1)) (cut i)) :
    rank (cut n) + n ≤ rank (cut 0) := by
  induction n with
  | zero => simp
  | succ k ih =>
    have h := ih (fun i hi => hist i (by omega))
    have s := strict _ _ (hist k (by omega))
    omega

theorem noInfinitePast {V : Type} (R : V → V → Prop) (rank : V → Nat)
    (strict : ∀ x y, R x y → rank x < rank y) :
    ¬ ∃ cut : Nat → V, ∀ i, R (cut (i+1)) (cut i) := by
  rintro ⟨c,h⟩
  have z := pastBound R rank strict c (rank (c 0)+1) (fun i _ => h i)
  omega

-- Dual condition. A finite path of length zero is maximal at neither
-- endpoint unless there is no extension in either direction.
def closed {V : Type} (R : V → V → Prop) (x y : V) :=
  (∀ z, ¬ R z x) ∧ (∀ z, ¬ R y z)

theorem mustBegin {V : Type} (R : V → V → Prop)
    (live : ∀ x, (∃ y, R x y) ∨ ∃ y, R y x)
    (path : Nat → V) (n : Nat) (legal : ∀ i, i < n → R (path i) (path (i+1)))
    (maximal : closed R (path 0) (path n)) :
    0 < n ∧ R (path 0) (path 1) := by
  have pos : 0 < n := by
    apply Nat.pos_of_ne_zero
    intro h
    have hn : n = 0 := h
    subst n
    rcases live (path 0) with ⟨y,hy⟩|⟨y,hy⟩
    · exact maximal.2 y hy
    · exact maximal.1 y hy
  exact ⟨pos, legal 0 pos⟩

-- A repeated complete context can be unrolled backwards indefinitely.
theorem pump {V : Type} (R : V → V → Prop)
    (path : Nat → V) (i j : Nat) (lt : i < j)
    (legal : ∀ t, i ≤ t → t < j → R (path t) (path (t+1)))
    (same : path i = path j) : ∃ cut : Nat → V, ∀ k, R (cut (k+1)) (cut k) := by
  let next := fun t : Nat => if t = i then j-1 else t-1
  have range : ∀ k, i ≤ back next i k ∧ back next i k < j := by
    intro k
    induction k with
    | zero => simp [back, lt]
    | succ k ih => rw [back]; generalize back next i k = t at ih ⊢; unfold next; split <;> omega
  refine ⟨fun k => path (back next i k), ?_⟩
  intro k
  have h := range k
  change R (path (next (back next i k))) (path (back next i k))
  generalize back next i k = t at h ⊢
  unfold next
  split
  · rename_i e
    rw [e,same]
    have r := legal (j-1) (by omega) (by omega)
    rwa [show j-1+1=j by omega] at r
  · have z := legal (t - 1) (by omega) (by omega)
    rwa [show t - 1 + 1 = t by omega] at z

#print axioms frozen
#print axioms triangle
#print axioms seam
#print axioms infinitePast
#print axioms pastBound
#print axioms noInfinitePast
#print axioms mustBegin
#print axioms pump
end Boundary
