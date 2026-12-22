import Absence
open Absence
namespace Pattern
variable {A I : Type}

-- The full indexed comparison data, before any question about sizes.
def rel (v : I → Bool) (i j : I) := decide (v i ≠ v j)
theorem original (B : A → A → Bool) (p q t : A) (x : I → A) :
    rel (fun i => required B p q (x i) t) = rel (fun i => B t (x i)) := by
  funext i j
  exact cancel B p q (x i) (x j) t

theorem complete (v w : I → Bool) :
    rel v = rel w ↔ v = w ∨ ∀ i, v i = !(w i) := by
  constructor
  · intro k
    by_cases eq : v = w
    · exact Or.inl eq
    right
    intro i
    by_cases a : v i = w i
    · exfalso
      apply eq
      funext j
      have g := congrFun (congrFun k i) j
      unfold rel at g
      rw [a] at g
      revert g
      cases w i <;> cases v j <;> cases w j <;> decide
    · revert a
      cases v i <;> cases w i <;> decide
  · rintro (rfl|h)
    · rfl
    funext i j
    unfold rel
    rw [h i,h j]
    cases w i <;> cases w j <;> decide

-- Lists only enumerate a finite family. Permutation invariance removes order.
def ones (v : List Bool) := v.count true
def small (n k : Nat) := min k (n-k)
def size (v : List Bool) := small v.length (ones v)
def flip (v : List Bool) := v.map Bool.not
def equivalent (v w : List Bool) := v.Perm w ∨ v.Perm (flip w)
theorem complement (v : List Bool) : ones (flip v) + ones v = v.length := by
  induction v with
  | nil => rfl
  | cons b v ih =>
    unfold ones flip at *
    cases b <;> simp <;> omega

theorem perm_same (v w : List Bool) :
    v.Perm w ↔ v.length = w.length ∧ ones v = ones w := by
  constructor
  · intro h; exact ⟨h.length_eq,h.count_eq true⟩
  rintro ⟨l,k⟩
  apply List.perm_iff_count.mpr
  intro b
  cases b with
  | true => exact k
  | false =>
    have f (z : List Bool) : z.count false + ones z = z.length := by
      unfold ones
      induction z with
      | nil => rfl
      | cons c z ih => cases c <;> simp <;> omega
    have a := f v
    have b := f w
    omega

theorem orbit (v w : List Bool) :
    equivalent v w ↔ (v.length,size v) = (w.length,size w) := by
  have a := complement v
  have b := complement w
  have l : (flip w).length = w.length := by simp [flip]
  simp only [equivalent,perm_same,l,Prod.mk.injEq,size,small]
  omega

theorem universal {Y : Type} (target : List Bool → Y) :
    Rec (fun v => (v.length,size v)) target ↔
    ∀ v w, equivalent v w → target v = target w := by
  rw [Rec, Obelisk.recovery_iff_constant_on_fibres]
  simp only [orbit]
end Pattern
#print axioms Pattern.original
#print axioms Pattern.complete
#print axioms Pattern.orbit
#print axioms Pattern.universal

namespace Pattern
open Absence
variable {I T Y : Type}
-- Probe identity and failure identity are kept consistent across the entire array.
def allPairs (v : T → I → Bool) (t : T) := rel (v t)
theorem whole (goal : (T → I → Bool) → Y) :
    Rec allPairs goal ↔
    ∀ v w, (∀ t, v t = w t ∨ ∀ i, v t i = !(w t i)) → goal v = goal w := by
  rw [Rec, Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro k v w a
    exact k v w (funext fun t => (complete _ _).mpr (a t))
  · intro k v w eq
    exact k v w (fun t => (complete _ _).mp (congrFun eq t))
end Pattern
#print axioms Pattern.whole
