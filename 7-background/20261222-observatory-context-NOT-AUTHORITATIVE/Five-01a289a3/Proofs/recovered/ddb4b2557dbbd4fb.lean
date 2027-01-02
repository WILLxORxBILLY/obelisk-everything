import CoreFrame
open Finset
namespace QB.Space
open scoped Classical
variable {V : Type} [Fintype V] (A : Space V) (h g : V → ℤ)

theorem frDense (q : ℤ) (hq : 16 ≤ q) (e : V) (c : A.Corrected h g q e)
    (n : (∑ x, A.contacts (A.contacts (del h g)) x) = q) :
    let R := del h g
    let F := A.contacts R
    let E := A.contacts F
    let C := fun x => if E x = 1 ∧ A.b e x = -1 then (1:ℤ) else 0
    let G := fun x => if R x = 1 ∧ A.b e x = -1 then (1:ℤ) else 0
    2*(∑ x, C x) = q ∧ 8*(∑ x, G x) = 3*q ∧
    (∀ x, G x = 1 → C x = 1) ∧
    (∀ u, (∀ p, F p = 1 → A.b u p = 1) → A.b e u = 1 →
      ∃ x, R x = 1 ∧ A.b e x = -1 ∧ R (A.add u x) = 1) := by
  intro R F E C G
  have ru (x : V) : R x = 0 ∨ R x = 1 := by unfold R del; split <;> simp
  have eu (x : V) : E x = 0 ∨ E x = 1 := by unfold E contacts; split <;> simp
  have cu (x : V) : C x = 0 ∨ C x = 1 := by unfold C; split <;> simp
  have gu (x : V) : G x = 0 ∨ G x = 1 := by unfold G; split <;> simp
  have sub (x : V) (i : R x = 1) : E x = 1 :=
    (A.contact_iff F x).mpr (fun y fy => (A.sym _ _).trans ((A.contact_iff R y).mp fy x i))
  have subs (x : V) (i : G x = 1) : C x = 1 := by
    simp only [G,ite_eq_left_iff,zero_ne_one,imp_false,not_not] at i
    simp [C,sub x i.1,i.2]
  have gc : 8*(∑ x, G x) = 3*q := by
    have g' (x : V) : 2*G x = 2*R x - R x * (1 + A.b e x) := by
      unfold G
      rcases ru x with i|i <;> rcases A.unit e x with j|j <;> rw [i,j] <;> decide
    have l := sum_congr (s₁ := univ) rfl (fun x _ => g' x)
    rw [←mul_sum,sum_sub_distrib,←mul_sum] at l
    have m : 4*(∑ x, R x*(1+A.b e x)) = q := c.misses
    have r : 2*(∑ x, R x) = q := c.removed
    omega
  obtain ⟨a,ra,ea⟩ : ∃ a, R a = 1 ∧ A.b e a = 1 := by
    by_contra! no
    have l (x : V) : R x * (1 + A.b e x) = 0 := by
      rcases ru x with i|i
      · rw [i,zero_mul]
      rw [(A.unit e x).resolve_left (no x i)]; ring
    have m : 4*(∑ x, R x*(1+A.b e x)) = q := c.misses
    simp [l] at m; omega
  obtain ⟨b,rb,eb⟩ : ∃ b, R b = 1 ∧ A.b e b = -1 := by
    by_contra! no
    have l (x : V) : G x = 0 := by unfold G; split <;> grind
    simp [l] at gc; omega
  have cc : 2*(∑ x, C x) = q := by
    have k (y : V) (fy : F y = 1) : A.b (A.add a b) y = 1 := by
      rw [A.frLeft,(A.contact_iff F a).mp (sub a ra) y fy,(A.contact_iff F b).mp (sub b rb) y fy]
      decide
    have d (x : V) : C (A.add (A.add a b) x) = E x - C x := by
      have s : E (A.add (A.add a b) x) = E x := A.frShift F _ k x
      unfold C
      rw [s,A.mul,A.mul,ea,eb]
      rcases eu x with i|i <;> rcases A.unit e x with j|j <;> rw [i,j] <;> decide
    have z := A.shift C (A.add a b)
    simp only [d,sum_sub_distrib] at z
    change (∑ x, E x) = q at n
    omega
  refine ⟨cc,gc,subs,?_⟩
  intro u ku eu'
  have stable (x : V) : C (A.add u x) = C x := by
    have s : E (A.add u x) = E x := A.frShift F _ ku x
    unfold C; rw [s,A.mul,eu',one_mul]
  have l := A.manyPairs G C gu cu subs u stable
  by_contra! no
  have z (x : V) : G x * G (A.add u x) = 0 := by
    unfold G; split_ifs <;> first | rfl | grind
  simp [z] at l; omega

theorem frThree (R : V → ℤ) (x y z : V) (hx : A.contacts R x = 1)
    (hy : A.contacts R y = 1) (hz : A.contacts R z = 1) :
    A.contacts R (A.add x (A.add y z)) = 1 := by
  apply (A.contact_iff _ _).mpr
  intro w hw
  rw [A.frLeft,A.frLeft,(A.contact_iff R x).mp hx w hw,
    (A.contact_iff R y).mp hy w hw,(A.contact_iff R z).mp hz w hw]
  decide

theorem frParity (R : V → ℤ) (q : ℤ) (bg : A.Base g q)
    (neg : ∀ x, A.contacts R x = 1 → g x = -1) (x y z : V)
    (hx : A.contacts R x = 1) (hy : A.contacts R y = 1) (hz : A.contacts R z = 1) :
    A.b x (A.add y z) = A.b y z := by
  have w := neg _ (A.frThree R x y z hx hy hz)
  rw [bg.2.2.1 _ _,bg.2.2.1 _ _,neg _ hx,neg _ hy,neg _ hz] at w
  rcases A.unit x (A.add y z) with i|i <;>
    rcases A.unit y z with j|j <;> rw [i,j] at w ⊢ <;> omega
end QB.Space
