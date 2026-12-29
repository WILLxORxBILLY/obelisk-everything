import Composition
import Extension
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry Visibility OwnState Activity Encounter
open Witness
namespace Enact
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable {S : P n → Prop} {x y a b z w : P n}
local notation "B" => pairD D
local infixl:65 " +ₒ " => otherProfile
local notation "T" => turnProfile D
local notation "F" => produceProfile D
local notation "Z" => (fun _ : Fin n => false)

variable {U V : P n → P n} {A : P n → Prop}

-- The original input is held fixed during a suffix.
def FutureEq (A : P n → Prop) (U V : P n → P n) :=
  ∀ (xs : List (P n)), (∀ i ∈ xs, A i) → ∀ w,
    B w (run D (U w) xs) = B w (run D (V w) xs)

theorem propagate (xs : List (P n)) (allowed : ∀ i ∈ xs, A i)
    (e : B w x = B w y) (s : ∀ a, A a → B a x = B a y) :
    B w (run D x xs) = B w (run D y xs) := by
  induction xs generalizing x y with
  | nil => exact e
  | cons i xs ih =>
    have g := s i (allowed i List.mem_cons_self)
    rw [run,run]
    apply ih (fun a h => allowed a (List.mem_cons_of_mem _ h))
    · rw [shift,shift,e,g]
    · intro a m
      rw [shift,shift,s a m,g]

include sym
theorem one_more (i : Keeps D U) (j : Keeps D V) (p : Reads D z U)
    (q : Reads D z V) (a : P n) :
    (∀ w, B w (T a (U w)) = B w (T a (V w))) ↔ Row D (U a) (V a) := by
  have swap (w) : B w (U a) = B a (U w) := by
    rw [← adjoint D sym i p,pairD_symm D sym]
  have swap' (w) : B w (V a) = B a (V w) := by
    rw [← adjoint D sym j q,pairD_symm D sym]
  constructor
  · intro h
    by_cases l : Active D a
    · obtain ⟨v,g⟩ := l
      apply Extension.enough D g
      intro w m
      have k := h w
      rw [shift,shift,p,q,pairD_symm D sym w a,m,Bool.and_true,Bool.and_true] at k
      rw [swap,swap']
      revert k
      cases B z w <;> simp
    · intro w
      rw [swap,swap']
      have f (t) : B a t = false := Bool.eq_false_iff.mpr (fun m => l ⟨t,m⟩)
      rw [f,f (V w)]
  · intro h w
    rw [shift,shift,p,q,← swap,← swap',h w]

theorem exact_futures (i : Keeps D U) (j : Keeps D V) (p : Reads D z U)
    (q : Reads D z V) :
    FutureEq D A U V ↔ ∀ a, A a → Row D (U a) (V a) := by
  constructor
  · intro h a m
    exact (one_more D sym i j p q a).mp (h [a] (by simpa using m))
  · intro h xs good w
    apply propagate D xs good ((p w).trans (q w).symm)
    intro a m
    rw [← adjoint D sym i p,← adjoint D sym j q,Geometry.side D sym (h a m)]

include diag
theorem common_futures (s : B x y = false) :
    FutureEq D A (T (x +ₒ y)) (Witness.two D x y) ↔
    ∀ a, A a → Row D (T (x +ₒ y) a) (Witness.two D x y a) :=
  exact_futures D sym (Turns.invariant D sym diag _) (Witness.keeps D sym diag _ _)
    (single D sym diag _) ((reads_iff D sym diag).mpr s)

theorem silent_menu (s : B x y = false)
    (a : ∀ v, A v → B x v = false ∧ B y v = false) :
    FutureEq D A (T (x +ₒ y)) (Witness.two D x y) := by
  apply (common_futures D sym diag s).mpr
  intro v g i
  simp [Witness.two,turnProfile,Routing.add,(a v g).1,(a v g).2]

theorem parent_separates (s : B x y = false) (l : B a x = true)
    (r : B a y = true) (m : A a) (p : B (x +ₒ y) b = true) :
    ¬ FutureEq D A (T (x +ₒ y)) (Witness.two D x y) := by
  intro h
  have e := (common_futures D sym diag s).mp h a m b
  rw [turnProfile,Routing.add,pairD_symm D sym x a,pairD_symm D sym y a,l,r] at e
  have j : Witness.two D x y a = a +ₒ (x +ₒ y) := by
    simp [Witness.two,turnProfile,Routing.addR,pairD_symm D sym x a,pairD_symm D sym y a,
      pairD_symm D sym y x,s,l,r,xor_pair]
  rw [j,Routing.addR,pairD_symm D sym b (x +ₒ y),p] at e
  cases k : B b a <;> simp [k] at e

end Enact
#print axioms Enact.propagate
#print axioms Enact.one_more
#print axioms Enact.exact_futures
#print axioms Enact.common_futures
#print axioms Enact.silent_menu
#print axioms Enact.parent_separates
