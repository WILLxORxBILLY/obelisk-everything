import Local
namespace Passage.Promise.Order
open Wrap Cap
set_option autoImplicit false
variable {b c : Nat} {R : Type} {Q : Domain b → Domain b → R}
  {v : Fin c ↪ Alphabet b} {A : Family}

def Tight (v : Fin c ↪ Alphabet b) (Q : Domain b → Domain b → R) :=
  ∀ x x' y' (y : Fin c → Domain b), (∀ j, Y (y j) = v j) →
    (∀ j, Q x (y j) = Q x' y') → Y x = Y x'

def sections (Q : Domain b → Domain b → R) (S : Finset (Domain b)) (x : Domain b) :=
  fun a : S => (Q a.val x,Q x a.val)

def Allows (A : Family) (Q : Domain b → Domain b → R) :=
  ∀ S, A b _ (sections Q S)

/-- All finitely many old rows and columns are kept fixed simultaneously. -/
theorem step [Fintype R] (pr : Prescribed A b c) (ok : Allows A Q)
    (v : Fin c ↪ Alphabet b) (S : Finset (Domain b)) :
    ∃ x : Fin c → Domain b, (∀ j, Y (x j) = v j) ∧
      ∀ a ∈ S, ∀ j k, Q a (x j) = Q a (x k) ∧ Q (x j) a = Q (x k) a := by
  classical
  obtain ⟨d,h⟩ := pr _ (sections Q S) (ok S) v
  choose x hx using h
  refine ⟨x,fun j => (hx j).2,fun a ha j k => ?_⟩
  have e := congrFun ((hx j).1.trans (hx k).1.symm) ⟨a,ha⟩
  exact ⟨congrArg Prod.fst e,congrArg Prod.snd e⟩

def Chain (Q : Domain b → Domain b → R) (v : Fin c ↪ Alphabet b)
    (X : Nat → Fin c → Domain b) :=
  (∀ i j, Y (X i j) = v j) ∧
  ∀ i t, i < t → ∀ j u w,
    Q (X i j) (X t u) = Q (X i j) (X t w) ∧
    Q (X t u) (X i j) = Q (X t w) (X i j)

theorem sequence [Fintype R] (pr : Prescribed A b c) (ok : Allows A Q)
    (v : Fin c ↪ Alphabet b) : ∃ X, Chain Q v X := by
  classical
  choose g hg using step pr ok v
  let grow (S : Finset (Domain b)) := S ∪ Finset.univ.image (g S)
  let H : Nat → Finset (Domain b) := Nat.rec ∅ (fun _ S => grow S)
  have e (i) : H (i+1) = grow (H i) := rfl
  have mono : Monotone H := monotone_nat_of_le_succ (fun i => by
    rw [e]
    exact Finset.subset_union_left)
  refine ⟨fun i => g (H i),fun i => (hg (H i)).1,fun i t less j => ?_⟩
  have mem : g (H i) j ∈ H (i+1) := by
    rw [e]
    exact Finset.mem_union_right _ (Finset.mem_image_of_mem _ (Finset.mem_univ _))
  exact (hg (H t)).2 _ (mono less mem)

variable {X : Nat → Fin c → Domain b}

theorem earlier (ch : Chain Q v X) (bound : Tight v Q)
    {i t : Nat} (lt : i < t) (j k u w : Fin c) :
    Q (X i j) (X t u) = Q (X i k) (X t w) ↔ j = k := by
  constructor
  · intro eq
    have h := bound (X i j) (X i k) (X t w) (X t) (ch.1 t)
      (fun a => (ch.2 i t lt j a u).1.trans eq)
    exact v.injective (((ch.1 i j).symm.trans h).trans (ch.1 i k))
  · rintro rfl
    exact (ch.2 i t lt j u w).1

/-- Alternating levels avoid any claim about within-level readings. -/
theorem triangle [Fintype R] (pr : Prescribed A b c) (ok : Allows A Q)
    (bound : Tight v Q) (a d : Fin c) (ne : a ≠ d) :
    ∃ x x' y : Nat → Domain b, ∀ i j, Q (x i) (y j) ≠ Q (x' i) (y j) ↔ i ≤ j := by
  obtain ⟨Z,h⟩ := sequence pr ok v
  refine ⟨fun i => Z (2*i) a,fun i => Z (2*i) d,fun j => Z (2*j+1) a,?_⟩
  intro i j
  by_cases e : i ≤ j
  · exact iff_of_true ((earlier h bound (show 2*i < 2*j+1 by omega) a d a a).not.mpr ne) e
  · exact iff_of_false (not_not.mpr (h.2 (2*j+1) (2*i) (by omega) a a d).2) e

#print axioms step
#print axioms sequence
#print axioms earlier
#print axioms triangle
end Passage.Promise.Order
