import Axial
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Fin
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.SimpRw


/-!
An edge-transitive lifted table forces cyclic return on every triangle.
Count failed squares on ordered triples, then on unordered triangles in
the link of one vertex. The two counts have incompatible parity unless
every active square flips the reading.
-/
namespace Balance
open Paths Axial
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 20000

def Lift (d : Rule) (f : Site ≃ Site) (s : Names) :=
  (∀ i j, s i j = s j i) ∧
  ∀ i j k, Tri i j k →
    (d i j k ^^ s i k) = (s i j ^^ s j k ^^ d (f i) (f j) (f k))

def Transitive (d : Rule) := ∀ u v j k : Site, u ≠ v → j ≠ k →
  ∃ (f : Site ≃ Site) (s : Names), Lift d f s ∧
    ((f u = j ∧ f v = k) ∨ (f u = k ∧ f v = j))

abbrev Count := Site → Site → Site → Nat
def E (d : Rule) (i j k : Site) : Nat :=
  if Tri i j k then (err d i j k).toNat else 0
def W (d : Rule) (i j k : Site) := E d i j k + E d j k i + E d k i j

def Sym (a : Count) := ∀ i j k, a i j k = a i k j
def Rows (a : Count) (n : Nat) := ∀ j k, (∑ i, a i j k) = if j = k then 0 else n

variable {d : Rule} {f : Site ≃ Site} {s : Names}

theorem e_sym : Sym (E d) := by
  intro i j k
  simp only [E,Tri,err,Bool.xor_comm (d i k j) (d i j k)]
  have e : (i ≠ j ∧ i ≠ k ∧ j ≠ k) ↔ (i ≠ k ∧ i ≠ j ∧ k ≠ j) := by
    exact ⟨fun h => ⟨h.2.1,h.1,h.2.2.symm⟩,fun h => ⟨h.2.1,h.1,h.2.2.symm⟩⟩
  simp only [e]

theorem w_sym : Sym (W d) := by
  intro i j k
  unfold W
  rw [e_sym i j k,e_sym j k i,e_sym k i j]
  omega

theorem e_lift (h : Lift d f s) (i j k : Site) :
    E d i j k = E d (f i) (f j) (f k) := by
  by_cases a : Tri i j k
  · have p := h.2 i j k a
    have q := h.2 i k j ⟨a.2.1,a.1,a.2.2.symm⟩
    rw [h.1 k j] at q
    have e : err d i j k = err d (f i) (f j) (f k) :=
      (show ∀ x y z w a b c : Bool, (x ^^ c) = (a ^^ b ^^ z) →
       (y ^^ a) = (c ^^ b ^^ w) → (x ^^ y) = (z ^^ w) by decide) _ _ _ _ _ _ _ p q
    simp [E,Tri,a.1,a.2.1,a.2.2,e]
  have e : ¬Tri (f i) (f j) (f k) := by simpa [Tri] using a
  unfold E
  rw [ite_eq_right a,ite_eq_right e]

theorem w_lift (h : Lift d f s) (i j k : Site) :
    W d i j k = W d (f i) (f j) (f k) := by
  unfold W
  rw [e_lift h i j k,e_lift h j k i,e_lift h k i j]

theorem rows (t : Transitive d) (a : Count) (sym : Sym a)
    (diag : ∀ i j, a i j j = 0)
    (inv : ∀ f s, Lift d f s → ∀ i j k, a i j k = a (f i) (f j) (f k)) :
    Rows a (∑ i, a i 0 1) := by
  intro j k
  split
  next eq => simp [eq,diag]
  next ne =>
    obtain ⟨g,m,h,p⟩ := t j k 0 1 ne (by decide)
    apply Fintype.sum_equiv g
    intro i
    rw [inv g m h i j k]
    rcases p with ⟨x,y⟩|⟨x,y⟩
    · rw [x,y]
    · rw [x,y,sym]

theorem rotate (a : Count) :
    (∑ j, ∑ k, ∑ i, a j k i) = ∑ j, ∑ k, ∑ i, a i j k := by
  have move (j : Site) : (∑ k, ∑ i, a i j k) = (∑ i, ∑ k, a i j k) := Finset.sum_comm
  simp_rw [move]
  exact Finset.sum_comm

theorem single {a : Count} {n : Nat} (h : Rows a n) (j : Site) :
    (∑ k, ∑ i, a i j k) = 5 * n := by
    simp_rw [show ∀ k, (∑ i, a i j k) = if j = k then 0 else n from h j]
    have z : (∑ k : Site, if j = k then 0 else n) + (∑ k : Site, if j = k then n else 0) =
        ∑ _k : Site, n := by
      rw [← Finset.sum_add_distrib]
      apply Finset.sum_congr rfl
      intro k _
      split <;> simp
    simp only [Finset.sum_ite_eq,Finset.mem_univ,↓reduceIte,Finset.sum_const,Finset.card_univ,
      show Fintype.card Site = 6 from Fintype.card_fin 6,nsmul_eq_mul] at z
    omega
theorem totals {a : Count} {n : Nat} (h : Rows a n) :
    (∑ j, ∑ k, ∑ i, a i j k) = 30 * n := by
  simp_rw [single h]
  simp [Site]
  omega

theorem triple_count {m n : Nat} (u : Rows (E d) m) (v : Rows (W d) n) :
    n = 3 * m := by
  have a := totals v
  unfold W at a
  simp only [Finset.sum_add_distrib] at a
  have b := rotate (E d)
  have c := rotate (fun i j k => E d j k i)
  rw [c,b,totals u] at a
  omega

theorem even_weight (o : Reverse d) (i j k : Site) :
    W d i j k = 0 ∨ W d i j k = 2 := by
  by_cases a : Tri i j k
  · obtain ⟨ij,ik,jk⟩ := a
    unfold W E err
    rw [ite_eq_left (show Tri i j k from ⟨ij,ik,jk⟩),ite_eq_left (show Tri j k i from ⟨jk,ij.symm,ik.symm⟩),
      ite_eq_left (show Tri k i j from ⟨ik.symm,jk.symm,ij⟩)]
    rw [o i k j ⟨ik,ij,jk.symm⟩,o j i k ⟨ij.symm,jk,ik⟩,o k j i ⟨jk.symm,ik.symm,ij.symm⟩]
    generalize d i j k = x
    generalize d j k i = y
    generalize d k i j = z
    cases x <;> cases y <;> cases z <;> decide
  simp only [Tri,not_and_or,ne_eq,not_not] at a
  rcases a with e|e|e <;> simp [W,E,Tri,e]

theorem link {n : Nat} (o : Reverse d) (h : Rows (W d) n) :
    ∃ r, 5 * n = 4 * r := by
  let p (i k : Site) := if i < k then W d i 0 k / 2 else 0
  have key (i k : Site) : W d i 0 k = (p i k + p i k) + (p k i + p k i) := by
    have swapW : W d k 0 i = W d i 0 k := by
      rw [w_sym k 0 i]
      unfold W
      omega
    have e := even_weight o i 0 k
    unfold p
    rw [swapW]
    by_cases ik : i = k
    · simp [ik,W,E,Tri]
    rcases lt_or_gt_of_ne ik with lt | gt
    · rw [ite_eq_left lt,ite_eq_right (not_lt_of_ge lt.le)]
      omega
    · rw [ite_eq_right (not_lt_of_ge gt.le),ite_eq_left gt]
      omega
  have eq := single h 0
  simp_rw [key] at eq
  simp only [Finset.sum_add_distrib] at eq
  have flip : (∑ k, ∑ i, p k i) = ∑ k, ∑ i, p i k := Finset.sum_comm
  rw [flip] at eq
  exact ⟨∑ k, ∑ i, p i k,by omega⟩

theorem bound (o : Reverse d) : (∑ i, W d i 0 1) ≤ 8 := by
  have eq : (∑ i, W d i 0 1) + (∑ i : Site, if i = 0 then 2 else 0 : Nat) +
      (∑ i : Site, if i = 1 then 2 else 0 : Nat) ≤ ∑ _ : Site, (2 : Nat) := by
    rw [← Finset.sum_add_distrib,← Finset.sum_add_distrib]
    apply Finset.sum_le_sum
    intro i _
    by_cases a : i = 0
    · subst i; simp [W,E,Tri]
    by_cases b : i = 1
    · subst i; simp [W,E,Tri]
    have e := even_weight o i 0 1
    simp [a,b]
    omega
  simp only [Finset.sum_ite_eq',Finset.mem_univ,↓reduceIte,Finset.sum_const,Finset.card_univ,
      show Fintype.card Site = 6 from Fintype.card_fin 6,nsmul_eq_mul] at eq
  omega

theorem cyclic (o : Reverse d) (t : Transitive d) (i j k : Site) (a : Tri i j k) :
    d i j k = d i k j := by
  have u := rows t (E d) e_sym (fun i j => by simp [E,Tri]) (fun _ _ => e_lift)
  have v := rows t (W d) w_sym (fun i j => by simp [W,E,Tri]) (fun _ _ => w_lift)
  have eq := triple_count u v
  obtain ⟨r,p⟩ := link o v
  have b := bound o
  have ij := u j k
  rw [ite_eq_right a.2.2] at ij
  have le : E d i j k ≤ ∑ x, E d x j k :=
    Finset.single_le_sum (f := fun x => E d x j k) (fun _ _ => Nat.zero_le _) (Finset.mem_univ i)
  have zero : E d i j k = 0 := by omega
  unfold E err at zero
  rw [ite_eq_left a] at zero
  exact (show ∀ x y : Bool, (x ^^ y).toNat = 0 → x = y by decide) _ _ zero

#print axioms e_sym
#print axioms w_sym
#print axioms e_lift
#print axioms w_lift
#print axioms rows
#print axioms rotate
#print axioms single
#print axioms totals
#print axioms triple_count
#print axioms even_weight
#print axioms link
#print axioms bound
#print axioms cyclic
end Balance
