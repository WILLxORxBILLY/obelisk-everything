import Bridge
import Ramsey

namespace Passage.Promise.Switch
open Wrap Cap Independent
set_option autoImplicit false
variable {m w : Nat} {A : Family}
abbrev Bit := Domain 0

def patch (a : Fin m) (x : Bit) (y : Fin m → Bit) : Fin m → Bit :=
  fun i => if i = a then x else y i

def sectionPanel (D : (Fin m → Bit) → Word w) (S : Finset Bit) (x : Bit) :=
  fun (a : Fin m) (y : Fin m → S) => D (patch a x (fun i => (y i).val))

variable {D : (Fin m → Bit) → Word w}

def Sections (A : Family) (D : (Fin m → Bit) → Word w) :=
  ∀ S, A 0 _ (sectionPanel D S)

theorem stages (amb : CubeAt A 0) (ok : Sections A D) :
    ∃ X : Nat → Bool → Bit, (∀ i b, Y (X i b) 0 = b) ∧
      ∀ i (a : Fin m) (u v : Bool) (z : Fin m → Nat) (y : Word m),
        (∀ j, z j < i) →
        D (patch a (X i u) (fun j => X (z j) (y j))) =
        D (patch a (X i v) (fun j => X (z j) (y j))) := by
  classical
  have step (S : Finset Bit) :
      ∃ X : Bool → Bit, (∀ b, Y (X b) 0 = b) ∧
        ∀ u v, sectionPanel D S (X u) = sectionPanel D S (X v) := by
    obtain ⟨r,h⟩ := amb _ _ (ok S)
    choose x hx using fun b => h (fun _ => b)
    exact ⟨x,fun b => congrFun (hx b).2 0,fun u v => (hx u).1.trans (hx v).1.symm⟩
  choose g hg using step
  let H : Nat → Finset Bit :=
    Nat.rec ∅ (fun _ S => S ∪ Finset.univ.image (g S))
  have inc : Monotone H := monotone_nat_of_le_succ (fun _ => Finset.subset_union_left)
  refine ⟨fun i => g (H i),fun i => (hg (H i)).1,?_⟩
  intro i a u v z y less
  have mem (j) : g (H (z j)) (y j) ∈ H i :=
    inc (less j) (Finset.mem_union_right _ (Finset.mem_image_of_mem _ (Finset.mem_univ _)))
  exact congrFun (congrFun ((hg (H i)).2 u v) a) (fun j => ⟨_,mem j⟩)

theorem edge {f : Word m → Word w} (non : ¬∀ u v, f u = f v) :
    ∃ (a : Fin m) (u v : Word m), (∀ j, j ≠ a → u j = v j) ∧ f u ≠ f v := by
  by_contra! no
  apply non
  intro u v
  let z (S : Finset (Fin m)) := fun j => if j ∈ S then v j else u j
  have go (S) : f (z S) = f u := by
    induction S using Finset.induction_on with
    | empty => simp [z]
    | @insert i S _ ih =>
      refine Eq.trans (no i _ _ ?_) ih
      intro j h
      simp [z,h]
  simpa [z] using (go Finset.univ).symm

def start (m i : Nat) := m + (m+1)*i
def pos (a : Fin m) (i j : Nat) (k : Fin m) :=
  if k < a then k.val else if k = a then start m i else start m j + 1 + k.val

theorem rising (a : Fin m) {i j : Nat} (h : i ≤ j) : StrictMono (pos a i j) := by
  have le := Nat.mul_le_mul_left (m+1) h
  intro p q lt
  unfold pos start
  split_ifs <;> omega

theorem old (a : Fin m) {i j : Nat} (h : j < i) (k : Fin m) :
    pos a j j k < start m i := by
  have le := Nat.mul_le_mul_left (m+1) (show j+1 ≤ i from h)
  rw [Nat.mul_succ] at le
  unfold pos start
  split_ifs <;> omega

#print axioms stages
#print axioms edge
#print axioms rising
#print axioms old
end Passage.Promise.Switch
