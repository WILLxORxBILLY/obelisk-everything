import Commute
namespace Second
open PortPairs PortChoice Blind Classical
noncomputable section
variable {V : Type} {G : Graph V}

theorem successive (r : View G) (u : ℕ → V)
    (h : ∀ i, spin r (u (i+1)) (u i) = u (i+2)) :
    ∀ i, reflect r (u (i+1)) * reflect r (u i) = reflect r (u 1) * reflect r (u 0) := by
  intro i
  induction i with
  | zero => rfl
  | succ i ih =>
    change reflect r (u (i+2)) * reflect r (u (i+1)) = _
    rw [← h,bounce,mul_assoc _ (reflect r (u (i+1))),cancel,mul_one]
    exact ih

theorem orbit (r : View G) (u : ℕ → V)
    (h : ∀ i, spin r (u (i+1)) (u i) = u (i+2)) (i : ℕ) :
    reflect r (u i) = (reflect r (u 1) * reflect r (u 0)) ^ i * reflect r (u 0) := by
  induction i with
  | zero => rw [pow_zero,one_mul]
  | succ i ih =>
    rw [pow_succ',mul_assoc,← ih,← successive r u h i,mul_assoc,cancel,mul_one]

theorem repeated {A : Type} (p : Equiv.Perm A) (a : A) {i j n : ℕ}
    (ij : i < j) (jn : j ≤ n) (eq : (p^i) a = (p^j) a) :
    (p ^ n.factorial) a = a := by
  have e : (p ^ (j-i)) a = a := by
    apply (p^i).injective
    rw [← Equiv.Perm.mul_apply,← pow_add,Nat.add_sub_of_le ij.le,eq]
  obtain ⟨k,hk⟩ := Nat.dvd_factorial (show 0 < j-i by omega) (show j-i ≤ n by omega)
  rw [hk,pow_mul]
  clear hk
  induction k with
  | zero => rfl
  | succ k ih => rw [pow_succ,Equiv.Perm.mul_apply,e,ih]

theorem many_on_segment (r s : View G) {x y : V} (xy : r.val x y)
    (d : reflect r x s ≠ reflect r y s) (n : ℕ) :
    ∃ u : ℕ → V, u 0 = x ∧ u n.factorial = y ∧
      (∀ i, spin r (u (i+1)) (u i) = u (i+2)) ∧
      Function.Injective (fun i : Fin (n+1) => reflect r (u i) s) := by
  obtain ⟨u,a,b,h⟩ := chain r xy n.factorial (Nat.factorial_pos n)
  refine ⟨u,a,b,h,?_⟩
  have out (i j : Fin (n+1)) (ij : i < j) (eq : reflect r (u i) s = reflect r (u j) s) : False := by
    rw [orbit r u h i,orbit r u h j,Equiv.Perm.mul_apply,Equiv.Perm.mul_apply] at eq
    have t := repeated _ _ (show i.val < j.val from ij) (show j.val ≤ n by omega) eq
    apply d
    rw [← a,← b,orbit r u h n.factorial,Equiv.Perm.mul_apply,t]
  intro i j e
  exact le_antisymm (le_of_not_gt (fun g => out j i g e.symm))
    (le_of_not_gt (fun g => out i j g e))

def images (r s : View G) := Set.range (fun x => reflect r x s)

theorem all_or_infinite (r s : View G) :
    uniform r s ↔ (images r s).Finite := by
  constructor
  · intro k
    by_cases e : Nonempty V
    · obtain ⟨x⟩ := e
      apply (Set.finite_singleton (reflect r x s)).subset
      rintro _ ⟨y,rfl⟩
      exact k _ _
    apply Set.finite_empty.subset
    rintro _ ⟨y,_⟩
    exact (e ⟨y⟩).elim
  intro f
  apply meet_coloring r (fun x => reflect r x s)
  intro x y xy
  by_contra d
  let _ := f.fintype
  let n := Fintype.card (images r s)
  obtain ⟨u,_,_,_,inj⟩ := many_on_segment r s xy d n
  let lift (i : Fin (n+1)) : images r s := ⟨reflect r (u i) s,u i,rfl⟩
  have bound := Fintype.card_le_of_injective lift
    (fun _ _ t => inj (congrArg Subtype.val t))
  rw [Fintype.card_fin] at bound
  exact Nat.not_succ_le_self n bound

theorem dichotomy (r s : View G) :
    (images r s).Finite ∧ (images s r).Finite ↔ r = s := by
  rw [← all_or_infinite,← all_or_infinite,uniform_iff]

theorem infinite_views {r s : View G} (ne : r ≠ s) : Infinite (View G) := by
  by_contra! f
  exact ne ((dichotomy r s).mp ⟨Set.toFinite _,Set.toFinite _⟩)

end
end Second
-- AUDIT
#print axioms Second.successive
#print axioms Second.orbit
#print axioms Second.repeated
#print axioms Second.many_on_segment
#print axioms Second.all_or_infinite
#print axioms Second.dichotomy
#print axioms Second.infinite_views
