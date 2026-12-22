import HitFrame
open Finset
namespace QB.Space
open scoped Classical
variable {V : Type} [Fintype V] (A : Space V) (h g : V → ℤ)
theorem frHalf (R : V → ℤ) (a b : V) (fa : A.contacts R a = 1) (fb : A.contacts R b = 1)
    (ab : A.b a b = -1) :
    let F := A.contacts R
    let H := fun x => if F x = 1 ∧ A.b a x = -1 then (1:ℤ) else 0
    2*(∑ x, H x) = ∑ x, F x := by
  intro F H
  have u (w : V) (rw' : R w = 1) : A.b (A.add a b) w = 1 := by
    rw [A.frLeft,(A.contact_iff R a).mp fa w rw',(A.contact_iff R b).mp fb w rw']
    decide
  have d (x : V) : H (A.add (A.add a b) x) = F x - H x := by
    have v : F (A.add (A.add a b) x) = F x := A.frShift R _ u x
    unfold H; rw [v,A.mul,A.radd,ab]
    have fu : F x = 0 ∨ F x = 1 := by unfold F contacts; split <;> simp
    rcases fu with i|i <;> rcases A.unit a x with j|j <;> rw [i,j] <;> decide
  have l := A.shift H (A.add a b)
  simp only [d,sum_sub_distrib] at l
  omega

theorem frFlip (q : ℤ) (hq : 16 ≤ q) (size : (Fintype.card V : ℤ) = q^2)
    (e : V) (c : A.Corrected h g q e)
    (n : 2*(∑ x, A.contacts (del h g) x) = q)
    (ordinary : ∀ x, A.contacts (del h g) x = 1 ↔ A.ins h g x = 1 ∧ x ≠ e)
    (a b : V) (fa : A.contacts (del h g) a = 1)
    (fb : A.contacts (del h g) b = 1) (ab : A.b a b = -1) :
    let F := A.contacts (del h g)
    ∃ j, g j = 1 ∧ A.b e j = -1 ∧ (∀ p, F p = 1 → A.b p j = 1) ∧
      ∀ w, del h g w = 1 → A.b j w = 1 := by
  intro F
  let R := del h g
  let E := A.contacts F
  let C := fun x => if E x = 1 ∧ A.b e x = -1 then (1:ℤ) else 0
  let G := fun x => if R x = 1 ∧ A.b e x = -1 then (1:ℤ) else 0
  have neg (x : V) (fx : F x = 1) : g x = -1 := by
    have t := ((ordinary x).mp fx).1; unfold ins at t; split at t <;> grind
  have ge : g e = -1 := by
    have t := c.inserted; unfold ins at t; split at t <;> grind
  have nz : F A.z = 0 := by
    have fu : F A.z = 0 ∨ F A.z = 1 := by unfold F contacts; split <;> simp
    exact fu.resolve_right (fun i => by have t := neg _ i; rw [c.base.1] at t; contradiction)
  have en := (A.frGauss g R a fa q hq size c.base n nz neg).1
  obtain ⟨cc,gc,sub,dense⟩ := A.frDense h g q hq e c en
  change 2*(∑ x, C x) = q at cc
  change 8*(∑ x, G x) = 3*q at gc
  change ∀ x, G x = 1 → C x = 1 at sub
  have par := A.frParity g R q c.base neg
  change F a = 1 at fa
  change F b = 1 at fb
  change 2*(∑ x, F x) = q at n
  by_contra! no
  have const (x y : V) (fx : F x = 1) (fy : F y = 1)
      (xy : A.b x y = 1) : A.b e x = A.b e y := by
    by_contra d
    have gl : g (A.add x y) = 1 := by
      rw [c.base.2.2.1 x y,neg x fx,neg y fy,xy]; decide
    have el : A.b e (A.add x y) = -1 := by
      rw [A.mul]; rcases A.unit e x with i|i <;> rcases A.unit e y with j|j <;> grind
    have k (p : V) (fp : F p = 1) : A.b p (A.add x y) = 1 :=
      (par p x y fp fx fy).trans xy
    obtain ⟨w,rw',bad⟩ := no (A.add x y) gl el k
    rw [A.frLeft,(A.contact_iff R x).mp fx w rw',(A.contact_iff R y).mp fy w rw'] at bad
    contradiction
  have same : A.b e a = A.b e b := by
    by_contra d
    let H := fun x => if F x = 1 ∧ A.b a x = -1 then (1:ℤ) else 0
    have hc : 2*(∑ x, H x) = ∑ x, F x := A.frHalf R a b fa fb ab
    have l (x : V) : H x + G (A.add a x) ≤ C (A.add a x) := by
      have gu : G (A.add a x) = 0 ∨ G (A.add a x) = 1 := by unfold G; split <;> simp
      have cu : C (A.add a x) = 0 ∨ C (A.add a x) = 1 := by unfold C; split <;> simp
      unfold H; split
      · rename_i i
        have bx : A.b b x = 1 := by
          have v := par x a b i.1 fa fb
          rw [A.mul,A.sym x a,i.2,ab,A.sym x b] at v
          omega
        have ex := const x b i.1 fb ((A.sym _ _).trans bx)
        have ey : A.b e (A.add a x) = -1 := by
          rw [A.mul,ex]; rcases A.unit e a with u|u <;> rcases A.unit e b with v|v <;> grind
        have gy : g (A.add a x) = -1 := by
          rw [c.base.2.2.1 _ _,neg _ fa,neg _ i.1,i.2]; decide
        have ky : E (A.add a x) = 1 :=
          (A.contact_iff F _).mpr (fun y fy => (A.sym _ _).trans ((par y a x fy fa i.1).trans i.2))
        have ng : G (A.add a x) = 0 := by unfold G R del; split_ifs <;> grind
        simp [ng,C,ky,ey]
      · have := sub (A.add a x); omega
    have t := sum_le_sum (s := univ) (fun x _ => l x)
    rw [sum_add_distrib,A.shift,A.shift] at t
    omega
  have uniform (x : V) (fx : F x = 1) : A.b e x = A.b e a := by
    rcases A.unit x a with u|u
    · exact const x a fx fa u
    have xb : A.b x b = 1 := by
      have v := par x a b fx fa fb
      rw [A.mul,u,ab] at v; omega
    exact (const x b fx fb xb).trans same.symm
  rcases A.unit e a with ea|ea
  · obtain ⟨w,rw',ew,r'⟩ := dense e (fun p fp => (uniform p fp).trans ea) (A.alt _)
    exact c.noRepeat e w c.inserted ew ⟨rw',r'⟩
  let u := A.add e (A.add a b)
  have ku (p : V) (fp : F p = 1) : A.b u p = 1 := by
    unfold u
    rw [A.frLeft,uniform p fp,ea,A.sym (A.add a b),par p a b fp fa fb,ab]
    decide
  have eu : A.b e u = 1 := by unfold u; rw [A.radd,A.mul,←same,ea]; decide
  obtain ⟨w,rw',ew,r'⟩ := dense u ku eu
  have rg (x : V) (rx : R x = 1) : g x = 1 := by unfold R del at rx; split at rx <;> grind
  have g' := rg _ r'
  unfold u at g'
  rw [c.base.2.2.1 _ _,c.base.2.2.1 _ _,c.base.2.2.1 a b,ge,neg a fa,neg b fb,
    rg w rw',ab,A.mul,←same,ea,A.frLeft,ew,A.frLeft,(A.contact_iff R a).mp fa w rw',
    (A.contact_iff R b).mp fb w rw'] at g'
  contradiction
end QB.Space
