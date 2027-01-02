import PairFrame
open Finset
namespace QB.Space
open scoped Classical
variable {V : Type} [Fintype V] (A : Space V) (h g : V → ℤ)

theorem frHit (q : ℤ) (hq : 16 ≤ q) (size : (Fintype.card V : ℤ) = q^2)
    (e : V) (c : A.Corrected h g q e)
    (n : 2*(∑ x, A.contacts (del h g) x) = q)
    (ordinary : ∀ x, A.contacts (del h g) x = 1 ↔ A.ins h g x = 1 ∧ x ≠ e) :
    let F := A.contacts (del h g)
    ∃ a b, F a = 1 ∧ F b = 1 ∧ A.b a b = -1 := by
  intro F
  let R := del h g
  let E := A.contacts F
  have fu (x : V) : F x = 0 ∨ F x = 1 := by unfold F contacts; split <;> simp
  have eu (x : V) : E x = 0 ∨ E x = 1 := by unfold E contacts; split <;> simp
  have neg (x : V) (fx : F x = 1) : g x = -1 := by
    have t := ((ordinary x).mp fx).1; unfold ins at t; split at t <;> grind
  have ge : g e = -1 := by
    have t := c.inserted; unfold ins at t; split at t <;> grind
  change 2*(∑ x, F x) = q at n
  obtain ⟨a,fa⟩ : ∃ a, F a = 1 := by
    by_contra! no
    have z (x : V) : F x = 0 := (fu x).resolve_right (no x)
    simp [z] at n; omega
  have nz : F A.z = 0 := (fu _).resolve_right (fun i => by
    have t := neg _ i; rw [c.base.1] at t; contradiction)
  let D := A.flat R a
  let K := fun x => D x - E x
  obtain ⟨en,ts⟩ := A.frGauss g R a fa q hq size c.base n nz neg
  obtain ⟨_,_,_,dense⟩ := A.frDense h g q hq e c en
  by_contra! no
  have iso (x : V) (fx : F x = 1) (y : V) (fy : F y = 1) :
      A.b x y = 1 := (A.unit x y).resolve_right (no x y fx fy)
  have ee : E e = 1 := by
    apply (A.contact_iff F _).mpr
    intro y fy
    apply (A.unit e y).resolve_left
    intro t
    obtain ⟨w,rw',_,r'⟩ := dense y (iso y fy) t
    exact c.noRepeat y w ((ordinary y).mp fy).1 ((A.contact_iff R _).mp fy w rw') ⟨rw',r'⟩
  have kz : (∑ x, K x * g x) = 0 := by
    have st (x : V) : D (A.add a x) = D x := by
      have k (y : V) (fy : F y = 1) : A.b (A.add a x) y = A.b x y :=
        by rw [A.frLeft,iso a fa y fy,one_mul]
      unfold D flat
      rw [k a fa]
      split_ifs <;> first | rfl | grind
    have l (x : V) : K (A.add a x) * g (A.add a x) = -(K x * g x) := by
      have s : E (A.add a x) = E x := A.frShift F a (iso a fa) x
      unfold K
      rw [st,s,c.base.2.2.1 _ _,neg a fa]
      rcases A.unit a x with i|i
      · rw [i]; ring
      have d : D x = E x := by
        have h' : D x = 1 ↔ E x = 1 := by
          rw [show D x = 1 ↔ ∀ y, F y = 1 → A.b x y = A.b x a from A.flat_iff R a x]
          rw [show E x = 1 ↔ ∀ y, F y = 1 → A.b x y = -1 from A.contact_iff F x]
          rw [A.sym x a,i]
        have du : D x = 0 ∨ D x = 1 := by unfold D flat; split <;> simp
        have := eu x; omega
      rw [d]; ring
    have v := A.shift (fun x => K x*g x) a
    simp only [l,sum_neg_distrib] at v
    omega
  change (∑ x, E x*g x) - (∑ x, K x*g x) = q at ts
  change (∑ x, E x) = q at en
  have nn (x : V) : 0 ≤ E x - E x * g x := by
    rcases eu x with i|i <;> rcases c.base.2.1 x with j|j <;> rw [i,j] <;> decide
  have v := single_le_sum (f := fun x => E x-E x*g x) (fun t _ => nn t) (mem_univ e)
  rw [ee,ge,sum_sub_distrib] at v
  omega
end QB.Space
