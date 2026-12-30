import Masked
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Fintype.BigOperators

namespace Passage.Promise.Orbit
open Finset
set_option autoImplicit false
variable {d : Nat}

def pair (i : Fin d) (b : Bool) : Clause 0 (d+d) :=
  [(.inr (i.castAdd d),b),(.inr (Fin.natAdd d i),b)]

def source (d : Nat) : CNF 0 (d+d) :=
  [(.inl 0,true)] :: (List.ofFn (fun i : Fin d => pair i true) ++
    List.ofFn (fun i : Fin d => pair i false))

def model (a : Word d) : Word (d+d) := Fin.append a (fun i => !(a i))

theorem spec (d : Nat) (y : Word 1) (z : Word (d+d)) :
    Sat (source d) y z ↔ y 0 = true ∧ ∀ i : Fin d,
      z (i.castAdd d) ≠ z (Fin.natAdd d i) := by
  constructor
  · intro p
    have hy := p [(.inl 0,true)] (by simp [source])
    simp at hy
    refine ⟨hy,?_⟩
    intro i
    have h := p (pair i true) (List.mem_cons_of_mem _ (List.mem_append_left _
      (List.mem_ofFn.mpr ⟨i,rfl⟩)))
    have j := p (pair i false) (List.mem_cons_of_mem _ (List.mem_append_right _
      (List.mem_ofFn.mpr ⟨i,rfl⟩)))
    simp [pair] at h j
    cases a : z (i.castAdd d) <;> cases b : z (Fin.natAdd d i) <;> simp_all
  · rintro ⟨p,q⟩ c hc
    rcases List.mem_cons.mp hc with rfl | h
    · exact ⟨_,List.mem_singleton_self _,p⟩
    have yes (i : Fin d) (b : Bool) :
        ∃ a ∈ pair i b, Sum.elim y z a.1 = a.2 := by
      have ne := q i
      cases l : z (i.castAdd d) <;> cases r : z (Fin.natAdd d i) <;>
        cases b <;> simp_all [pair]
    rcases List.mem_append.mp h with h|h <;>
      obtain ⟨i,rfl⟩ := List.mem_ofFn.mp h <;> exact yes i _

theorem known (a : Word d) : Sat (source d) (fun _ => true) (model a) := by
  rw [spec]
  refine ⟨rfl,fun i => ?_⟩
  rw [model,Fin.append_left,Fin.append_right]
  cases a i <;> decide

theorem promised (d : Nat) : Promised (source d) := by
  refine ⟨fun _ => true,⟨_,known (fun _ : Fin d => false)⟩,?_⟩
  rintro y ⟨z,h⟩
  funext i
  rw [show i = 0 by omega]
  exact ((spec ..).mp h).1

theorem exhaust (z : Word (d+d)) (h : Sat (source d) (fun _ => true) z) :
    ∃! a, model a = z := by
  have q := ((spec ..).mp h).2
  refine ⟨fun i => z (i.castAdd d),?_,?_⟩
  · funext i
    refine Fin.addCases (fun j => ?_) (fun j => ?_) i
    · simp [model]
    · rw [model,Fin.append_right]
      have ne := q j
      cases l : z (j.castAdd d) <;> cases r : z (Fin.natAdd d j) <;>
        simp_all
  · intro a ha
    funext i
    simpa [model] using congrFun ha (i.castAdd d)

/-- Each independent swap acts on the model index by XOR. -/
def act (a h : Word d) : Word d := fun i => a i ^^ h i

theorem transitive (a b : Word d) : act a (act a b) = b := by
  funext i
  simp [act]

theorem entire (S : Finset (Word d)) (ne : S.Nonempty)
    (inv : ∀ a ∈ S, ∀ h, act a h ∈ S) : S.card = 2^d := by
  obtain ⟨a,p⟩ := ne
  have e : S = univ := eq_univ_of_forall fun b => by
    simpa only [transitive] using inv a p (act a b)
  simp [e,Word]

theorem singletons (F : Finset (Finset (Word d))) (a : Word d) (p : {a} ∈ F)
    (inv : ∀ h, ({act a h} : Finset _) ∈ F) : 2^d ≤ F.card := by
  have inc : (univ.image fun b : Word d => ({b} : Finset _)) ⊆ F := by
    intro b hb
    obtain ⟨x,_,rfl⟩ := mem_image.mp hb
    by_cases e : x = a
    · exact e.symm ▸ p
    simpa only [transitive] using inv (act a x)
  have u := card_le_card inc
  rw [card_image_of_injective _ (by intro x y e; simpa using e)] at u
  simpa [Word] using u

/-- Having even one small nonempty trace in a swap-closed family
    forces many distinct traces, regardless of the sizes of the others. -/
theorem trade (F : Finset (Finset (Word d))) (S : Finset (Word d))
    (ne : S.Nonempty) (k : Nat) (small : S.card ≤ k)
    (inv : ∀ h, S.image (fun a => act a h) ∈ F) : 2^d ≤ F.card * k := by
  let U := F.filter fun B => B.card ≤ k
  obtain ⟨a,p⟩ := ne
  have eq : U.biUnion id = univ := by
    apply eq_univ_of_forall
    intro b
    refine mem_biUnion.mpr ⟨_,mem_filter.mpr ⟨inv (act a b),card_image_le.trans small⟩,?_⟩
    exact mem_image.mpr ⟨a,p,transitive a b⟩
  have bound := (card_biUnion_le_card_mul U id k
    (fun _ h => (mem_filter.mp h).2)).trans
    (Nat.mul_le_mul_right k (card_le_card (filter_subset _ F)))
  rw [eq] at bound
  simpa [Word] using bound

#print axioms trade
#print axioms spec
#print axioms known
#print axioms promised
#print axioms exhaust
#print axioms transitive
#print axioms entire
#print axioms singletons
end Passage.Promise.Orbit
