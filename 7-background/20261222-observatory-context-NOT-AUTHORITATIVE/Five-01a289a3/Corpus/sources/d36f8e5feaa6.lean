import Structure
open Finset
namespace QB.Space
open scoped Classical
variable {V : Type} [Fintype V] (A : Space V) (h g : V → ℤ)

theorem ordinaryFlat (m : ℕ) (q : ℤ) (eq : q = 2^m) (hq : 16 ≤ q)
    (size : (Fintype.card V : ℤ) = q^2) (e : V) (c : A.Corrected h g q e) :
    ∀ x, A.contacts (del h g) x = 1 ↔ A.ins h g x = 1 ∧ x ≠ e := by
  let R := del h g
  let S := A.contacts R
  let P := A.ins h g
  have pc : 2*(∑ x, P x) = q+2 := c.added
  have rc : 2*(∑ x, R x) = q := c.removed
  have ex : 4*(∑ x, R x * (1+A.b e x)) = q := c.misses
  have ru (x : V) : R x = 0 ∨ R x = 1 := by unfold R del; split <;> simp
  have pu (x : V) : P x = 0 ∨ P x = 1 := by unfold P ins; split <;> simp
  have su (x : V) : S x = 0 ∨ S x = 1 := by unfold S contacts; split <;> simp
  have f (x : V) (i : P x = 1) (j : x ≠ e) : S x = 1 :=
    (A.contact_iff R x).mpr (fun y v => (A.unit x y).resolve_left
      (fun t => j (c.alone x y i v t)))
  obtain ⟨a,ra,ea⟩ : ∃ a, R a = 1 ∧ A.b e a = 1 := by
    by_contra! no
    have v (a : V) : R a * (1+A.b e a) = 0 := by
      rcases ru a with i|i
      · rw [i,zero_mul]
      rw [(A.unit e a).resolve_left (no a i)]; ring
    simp [v] at ex
    omega
  obtain ⟨b,rb,eb⟩ : ∃ b, R b = 1 ∧ A.b e b = -1 := by
    by_contra! no
    have v (b : V) : R b * (1+A.b e b) = R b * 2 := by
      rcases ru b with i|i
      · rw [i,zero_mul,zero_mul]
      rw [(A.unit e b).resolve_right (no b i)]; ring
    simp only [v,←sum_mul] at ex
    omega
  have cap : 2*(∑ x, S x) ≤ q := by
    by_contra! many
    obtain ⟨p,hp⟩ : ∃ x, S x = 1 := by
      by_contra! no
      have v (x : V) : S x = 0 := (su x).resolve_right (no x)
      simp [v] at many
      omega
    have nz : S A.z = 0 := by
      refine (su _).resolve_right (fun i => ?_)
      have l := (A.contact_iff R _).mp i a ra
      rw [A.sym,A.bz] at l
      contradiction
    have sat := (A.flatSizes R p hp nz m q eq size many rc ru).2.2.2
    have lift (x : V) (i : R x = 1) : A.slice R p x = 1 := by
      have l (y : V) (j : S y = 1) : A.b x y = -1 := by
        rw [A.sym]; exact (A.contact_iff R _).mp j x i
      exact (A.slice_iff R p x).mpr ⟨(A.flat_iff R p x).mpr
        (fun y j => (l y j).trans (l p hp).symm),l p hp⟩
    have t (x : V) : R x = A.slice R p x := by
      rcases ru x with i|i
      · rw [i]; unfold slice; split
        · rename_i u
          have := sat x u.1 u.2
          omega
        · rfl
      rw [i,lift x i]
    let u := A.add a b
    have v (x : V) : R (A.add u x) * (1+A.b e (A.add u x)) = 2*R x - R x * (1+A.b e x) := by
      have d : R (A.add u x) = R x := by rw [t,t x]; exact A.sliceAffine R p a b (lift a ra) (lift b rb) x
      rw [d,A.mul,show A.b e u = -1 by unfold u; rw [A.mul,ea,eb,one_mul]]
      ring
    have s := A.shift (fun x => R x * (1+A.b e x)) u
    simp only [v,sum_sub_distrib,←mul_sum] at s
    omega
  let l := fun x => S x + (if e = x then 1 else 0) - P x
  have nn (x : V) : 0 ≤ l x := by
    have := su x
    unfold l
    split
    · have := pu x; omega
    rename_i y
    rcases pu x with i|i
    · omega
    rw [f x i (Ne.symm y),i]; decide
  have s : ∑ x, l x ≤ 0 := by
    simp only [l,sum_sub_distrib,sum_add_distrib,sum_ite_eq,mem_univ,ite_true]
    omega
  intro x
  refine ⟨fun i => ?_,fun ⟨i,j⟩ => f x i j⟩
  have d := single_le_sum (f := l) (fun t _ => nn t) (mem_univ x)
  change S x = 1 at i
  change P x = 1 ∧ x ≠ e
  have := pu x
  unfold l at d
  unfold l at s
  split at d
  · omega
  · rename_i hne; exact ⟨by omega,Ne.symm hne⟩
end QB.Space
