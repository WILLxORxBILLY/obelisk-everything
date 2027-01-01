import Boundary

set_option autoImplicit false
namespace Contact23
open ObeliskFundamental
variable {p q k : ℕ}

abbrev Table (p q : ℕ) := Fin p → Fin q → F

def lo (q : ℕ) (i : Fin p) := (i.castAdd q).succ
def hi (p : ℕ) (j : Fin q) := (Fin.natAdd p j).succ

def graph (A : Table p q) : State (p+q+1) where
  carrier := { x | ∀ j : Fin q, x (hi p j) - x 0 =
    ∑ i : Fin p, (x (lo q i) - x 0) * A i j }
  zero_mem' := by simp
  add_mem' := by
    intro x y hx hy j
    simp only [Pi.add_apply]
    rw [add_sub_add_comm,hx j,hy j,← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun i _ => by rw [add_sub_add_comm,add_mul]
  smul_mem' := by
    intro r x hx j
    simp only [Pi.smul_apply,smul_eq_mul]
    rw [← mul_sub,hx j,Finset.mul_sum]
    exact Finset.sum_congr rfl fun i _ => by rw [← mul_sub,mul_assoc]

theorem graph_unit (A : Table p q) : 1 ∈ graph A := by
  intro j
  simp

def row (A : Table p q) (i : Fin p) : V (p+q+1) :=
  Fin.cases 0 (Fin.addCases (fun t => if i = t then (1 : F) else 0) (A i))

theorem row_iff (A B : Table p q) (i : Fin p) :
    row A i ∈ graph B ↔ A i = B i := by
  change (∀ j : Fin q, row A i (hi p j) - row A i 0 =
    ∑ k : Fin p, (row A i (lo q k) - row A i 0) * B k j) ↔ A i = B i
  simp [row,lo,hi,ite_mul,funext_iff]

theorem graph_injective : Function.Injective (@graph p q) := by
  intro A B h
  funext i
  apply (row_iff A B i).mp
  rw [← h]
  exact (row_iff A A i).mpr rfl

theorem width [NeZero k] (n : p+q ≤ k) {Z : Type} [Fintype Z]
    (r : (Fin k → V (p+q+1)) → Z)
    (sound : Reads r (fun x => gain (boundary x))) :
    2^(p*q) ≤ Fintype.card Z := by
  classical
  have realized (A : Table p q) : ∃ x : Fin k → V (p+q+1), boundary x = graph A :=
    (all_boundaries (show p+q+1 ≤ k+1 by omega) (graph A)).mpr (graph_unit A)
  choose hist he using realized
  have inj : Function.Injective (r ∘ hist) := by
    intro A B h
    have e := (fibre_iff r boundary).mp ((force_iff r).mp sound) (hist A) (hist B) h
    rw [he A,he B] at e
    exact graph_injective e
  have h := Fintype.card_le_of_injective _ inj
  rw [Nat.mul_comm p q,pow_mul]
  simpa [Table,F,Fintype.card_fun,ZMod.card] using h

#print axioms graph_unit
#print axioms row_iff
#print axioms graph_injective
#print axioms width
end Contact23
