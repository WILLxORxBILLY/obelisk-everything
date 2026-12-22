import Obelisk
import EighthCorrection

/-!
# Positive-third incidence determines the symplectic orbit

Orbit.orbitFromTriples starts from the original comparison tables.
Orbit.completeInvariant proves both implications.
Orbit.zeroBit decodes the entire orbit from attained records.
-/


/-! ## BasisFrame -/
section
open Finset
namespace QB.Space
variable {V : Type} [Fintype V] (A : Space V) (h g : V → ℤ)
structure Frame (q : ℤ) (e a b j : V) (S : Finset V) : Prop where
  ga : g a = -1
  gb : g b = -1
  ge : g e = -1
  gj : g j = 1
  ab : A.b a b = -1
  ea : A.b e a = 1
  eb : A.b e b = 1
  ej : A.b e j = -1
  aj : A.b a j = 1
  bj : A.b b j = 1
  zero : A.z ∈ S
  add : ∀ x y, x ∈ S → y ∈ S → A.add x y ∈ S
  gs : ∀ x, x ∈ S → g x = 1
  sa : ∀ x, x ∈ S → A.b x a = 1
  sb : ∀ x, x ∈ S → A.b x b = 1
  se : ∀ x, x ∈ S → A.b x e = 1
  sj : ∀ x, x ∈ S → A.b x j = 1
  ss : ∀ x y, x ∈ S → y ∈ S → A.b x y = 1
  card : 8*(S.card : ℤ) = q
  flat : ∀ x, A.ins h g x = 1 ∧ x ≠ e ↔
    ∃ s ∈ S, x = A.add a s ∨ x = A.add b s ∨
      x = A.add a (A.add j s) ∨ x = A.add b (A.add j s)
end QB.Space
end

/-! ## CoreFrame -/
section
open Finset
namespace QB.Space
open scoped Classical
variable {V : Type} [Fintype V] (A : Space V) (h g : V → ℤ)

omit [Fintype V] in
theorem frLeft (x y z : V) : A.b (A.add x y) z = A.b x z * A.b y z := by
  rw [A.sym,A.mul,A.sym z x,A.sym z y]

theorem frOrdinary (m : ℕ) (q : ℤ) (eq : q = 2^m) (hq : 16 ≤ q)
    (size : (Fintype.card V : ℤ) = q^2) (e : V) (c : A.Corrected h g q e) :
    2*(∑ x, A.contacts (del h g) x) = q := by
  have v (x : V) : A.ins h g x = A.contacts (del h g) x + (if e = x then 1 else 0) := by
    have f := A.ordinaryFlat h g m q eq hq size e c x
    have ins : A.ins h g x = 0 ∨ A.ins h g x = 1 := by unfold ins; split <;> simp
    have con : A.contacts (del h g) x = 0 ∨ A.contacts (del h g) x = 1 :=
      by unfold contacts; split <;> simp
    by_cases d : e = x
    · subst x; rw [c.inserted,ite_eq_left rfl]; grind
    rw [ite_eq_right d]; grind
  have t := c.added
  simp only [v,sum_add_distrib,sum_ite_eq,mem_univ,ite_true] at t
  omega

theorem frShift (F : V → ℤ) (u : V) (hu : ∀ x, F x = 1 → A.b u x = 1)
    (x : V) : A.contacts F (A.add u x) = A.contacts F x := by
  have t (y : V) (fy : F y = 1) : A.b (A.add u x) y = A.b x y :=
    by rw [A.frLeft,hu y fy,one_mul]
  unfold contacts; split_ifs <;> first | rfl | grind

theorem frGauss (R : V → ℤ) (p : V) (hp : A.contacts R p = 1)
    (q : ℤ) (hq : 16 ≤ q) (size : (Fintype.card V : ℤ) = q^2)
    (bg : A.Base g q) (n : 2*(∑ x, A.contacts R x) = q)
    (nz : A.contacts R A.z = 0)
    (neg : ∀ x, A.contacts R x = 1 → g x = -1) :
    (∑ x, A.contacts (A.contacts R) x) = q ∧
    (∑ x, A.contacts (A.contacts R) x * g x) -
    (∑ x, (A.flat R p x - A.contacts (A.contacts R) x) * g x) = q := by
  let F := A.contacts R
  let E := A.contacts F
  let D := A.flat R p
  have ew (x : V) : A.W F x = (∑ y, F y) * (D x * A.b x p) := A.contactWalsh R p hp x
  change 2*(∑ x, F x) = q at n
  have prod := A.inv F p
  have val (x : V) : A.W F x * A.b p x = (∑ y, F y)*D x := by
    rw [ew,A.sym p x]
    rcases A.unit x p with t|t <;> rw [t] <;> ring
  change (∑ x, A.W F x * A.b p x) = _ at prod
  change F p = 1 at hp
  simp only [val,←mul_sum,size,hp,mul_one] at prod
  have cd : (∑ x, D x) = 2*q := by
    apply mul_left_cancel₀ (show (∑ x, F x) ≠ 0 by omega)
    rw [prod,←n]; ring
  have t := A.inv F A.z
  change (∑ x, A.W F x * A.b A.z x) = _ at t
  have bz (x : V) : A.b A.z x = 1 := by rw [A.sym,A.bz]
  change F A.z = 0 at nz
  simp only [bz,mul_one,nz,mul_zero,ew,←mul_sum] at t
  have z : (∑ x, D x * A.b x p) = 0 := (mul_eq_zero.mp t).resolve_left (by omega)
  have eig (x : V) : A.W g x = q*g x := by
    have t' (y : V) : g y*A.b x y = g x*g (A.add x y) := by
      rw [bg.2.2.1 x y]; rcases bg.2.1 x with l|l <;> rw [l] <;> ring
    simp only [W,t',←mul_sum,A.shift,bg.2.2.2,mul_comm q]
  have k (x : V) : 2*E x = D x - D x*A.b x p := by
    have iff : E x = 1 ↔ D x = 1 ∧ A.b x p = -1 := by
      rw [show E x = 1 ↔ ∀ y, F y = 1 → A.b x y = -1 from A.contact_iff F x]
      rw [show D x = 1 ↔ ∀ y, F y = 1 → A.b x y = A.b x p from A.flat_iff R p x]
      exact ⟨fun i => ⟨fun y hy => (i y hy).trans (i p hp).symm,i p hp⟩,
        fun ⟨i,j⟩ y hy => (i y hy).trans j⟩
    have du : D x = 0 ∨ D x = 1 := by unfold D flat; split <;> simp
    have eu : E x = 0 ∨ E x = 1 := by unfold E contacts; split <;> simp
    rcases du with i|i <;> rcases A.unit x p with j|j <;> rw [i,j] <;> grind
  have cc := sum_congr (s₁ := univ) rfl (fun x _ => k x)
  rw [←mul_sum,sum_sub_distrib,cd,z] at cc
  refine ⟨show (∑ x, E x) = q by omega,?_⟩
  change (∑ x, E x*g x) - (∑ x, (D x - E x)*g x) = q
  have s (x : V) : F x * A.W g x = -q*F x := by
    rw [eig]
    rcases show F x = 0 ∨ F x = 1 by unfold F contacts; split <;> simp with i|i
    · rw [i,zero_mul,mul_zero]
    rw [neg x i,i]; ring
  have l (x : V) : g x * A.W F x = (-(∑ y, F y))*(E x*g x-(D x-E x)*g x) := by
    rw [ew]
    rw [show D x * A.b x p = D x-2*E x by have := k x; omega]; ring
  have bal := A.adj F g
  simp only [s,l,←mul_sum,sum_sub_distrib] at bal
  apply mul_left_cancel₀ (show -(∑ x, F x) ≠ 0 by omega)
  rw [←bal]; ring
end QB.Space
end

/-! ## PairFrame -/
section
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
end

/-! ## HitFrame -/
section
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
end

/-! ## FlipFrame -/
section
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
end

/-! ## Frame -/
section
open Finset
namespace QB.Space
open scoped Classical
variable {V : Type} [Fintype V] (A : Space V) (h g : V → ℤ)
theorem frCard (R : V → ℤ) (q : ℤ) (e a b j : V) (S : Finset V)
    (n : 2*(∑ x, A.contacts R x) = q)
    (fa : A.contacts R a = 1) (fb : A.contacts R b = 1)
    (ab : A.b a b = -1) (aj : A.b a j = 1) (ej : A.b e j = -1)
    (jR : ∀ w, R w = 1 → A.b j w = 1)
    (ms : ∀ x, x ∈ S ↔ A.contacts R (A.add b x) = 1 ∧ A.b a (A.add b x) = -1 ∧
      A.b e (A.add b x) = 1) : 8*(S.card : ℤ) = q := by
  let F := A.contacts R
  let H := fun x => if F x = 1 ∧ A.b a x = -1 then (1:ℤ) else 0
  let J := fun x => if F x = 1 ∧ A.b a x = -1 ∧ A.b e x = 1 then (1:ℤ) else 0
  have hc : 2*(∑ x, H x) = ∑ x, F x := A.frHalf R a b fa fb ab
  have l (x : V) : J (A.add j x) = H x - J x := by
    have t : F (A.add j x) = F x := A.frShift R _ jR x
    unfold J H; rw [t,A.mul,A.mul,aj,ej,one_mul,neg_one_mul]
    rcases A.unit e x with i|i <;> rw [i] <;> split_ifs <;> grind
  have s := A.shift J j
  simp only [l,sum_sub_distrib] at s
  have t (x : V) : J (A.add b x) = if x ∈ S then (1:ℤ) else 0 := by
    unfold J F; simp only [ms]
  have w := A.shift J b
  have eq : univ.filter (fun x => x ∈ S) = S := by ext; simp
  simp only [t,sum_boole,eq] at w
  change 2*(∑ x, F x) = q at n
  omega

theorem makeFrame (m : ℕ) (q : ℤ) (eq : q = 2^m) (hq : 16 ≤ q)
    (size : (Fintype.card V : ℤ) = q^2) (e : V) (c : A.Corrected h g q e) :
    ∃ a b j S, A.Frame h g q e a b j S := by
  let R := del h g
  let F := A.contacts R
  let L := fun x => ∀ w, R w = 1 → A.b x w = 1
  have n := A.frOrdinary h g m q eq hq size e c
  have o := A.ordinaryFlat h g m q eq hq size e c
  have neg (x : V) (fx : F x = 1) : g x = -1 := by
    have t := ((o x).mp fx).1; unfold ins at t; split at t <;> grind
  have ge : g e = -1 := by
    have t := c.inserted; unfold ins at t; split at t <;> grind
  obtain ⟨u,v,fu,fv,uv⟩ := A.frHit h g q hq size e c n o
  obtain ⟨j,gj,ej,perp,jR⟩ := A.frFlip h g q hq size e c n o u v fu fv uv
  have shift (x t : V) (lt' : L t) : F (A.add x t) = F x := by
    rw [A.comm]; exact A.frShift R _ lt' _
  have adjust (x : V) (fx : F x = 1) :
      ∃ y, F y = 1 ∧ A.b e y = 1 ∧ ∀ z, F z = 1 → A.b y z = A.b x z := by
    rcases A.unit e x with i|i
    · exact ⟨x,fx,i,fun _ _ => rfl⟩
    refine ⟨A.add x j,(shift x j jR).trans fx,by rw [A.mul,i,ej]; decide,?_⟩
    intro z fz
    rw [A.frLeft,A.sym j z,perp z fz,mul_one]
  obtain ⟨a,fa,ea,ha⟩ := adjust u fu
  obtain ⟨b,fb,eb,hb⟩ := adjust v fv
  have ab : A.b a b = -1 := by rw [ha b fb,A.sym,hb u fu,A.sym]; exact uv
  have aj := perp a fa
  have bj := perp b fb
  have gl (x t : V) (fx : F x = 1) (lt' : L t) : g t = A.b x t := by
    have k := neg _ ((shift x t lt').trans fx)
    rw [c.base.2.2.1 _ _,neg _ fx] at k
    rcases A.unit x t with i|i <;> rw [i] at k ⊢ <;> omega
  have lp (x y : V) (fx : F x = 1) (fy : F y = 1) : L (A.add x y) := by
    intro w rw'
    rw [A.frLeft,(A.contact_iff R x).mp fx _ rw',(A.contact_iff R y).mp fy _ rw']
    decide
  have la (x y : V) (lx : L x) (ly : L y) : L (A.add x y) := by
    intro w rw'
    rw [A.frLeft,lx w rw',ly w rw',one_mul]
  have li (x y : V) (lx : L x) (ly : L y) : A.b x y = 1 := by
    have k := gl (A.add a x) y ((shift a x lx).trans fa) ly
    rw [A.frLeft,←gl a y fa ly] at k
    rcases c.base.2.1 y with i|i <;> rw [i] at k <;> omega
  let S := univ.filter fun x => L x ∧ g x = 1 ∧ A.b e x = 1
  have ms (x : V) : x ∈ S ↔ L x ∧ g x = 1 ∧ A.b e x = 1 := by simp [S]
  refine ⟨a,b,j,S,neg _ fa,neg _ fb,ge,gj,ab,ea,eb,ej,aj,bj,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩
  · exact (ms _).mpr ⟨fun w _ => (A.sym _ _).trans (A.bz _),c.base.1,A.bz _⟩
  · intro x y hx hy
    obtain ⟨lx,gx,ex⟩ := (ms x).mp hx
    obtain ⟨ly,gy,ey⟩ := (ms y).mp hy
    refine (ms _).mpr ⟨la _ _ lx ly,?_,?_⟩
    · rw [c.base.2.2.1 _ _,gx,gy,li x y lx ly]; decide
    · rw [A.mul,ex,ey,one_mul]
  · exact fun x hx => ((ms x).mp hx).2.1
  · intro x hx
    obtain ⟨lx,gx,_⟩ := (ms x).mp hx
    rw [A.sym,←gl a x fa lx,gx]
  · intro x hx
    obtain ⟨lx,gx,_⟩ := (ms x).mp hx
    rw [A.sym,←gl b x fb lx,gx]
  · intro x hx; rw [A.sym,((ms x).mp hx).2.2]
  · exact fun x hx => li x j ((ms x).mp hx).1 jR
  · exact fun x y hx hy => li x y ((ms x).mp hx).1 ((ms y).mp hy).1
  · apply A.frCard R q e a b j S n fa fb ab aj ej jR
    intro x
    rw [ms,A.mul,A.mul,ab,eb]
    change _ ↔ F _ = 1 ∧ _
    constructor
    · rintro ⟨lx,gx,ex⟩
      rw [shift b x lx,fb,←gl a x fa lx,gx,ex]
      decide
    · rintro ⟨t,w,r⟩
      have lx := lp b (A.add b x) fb t
      rw [A.cancel] at lx
      rw [←gl a x fa lx] at w
      exact ⟨lx,by omega,by omega⟩
  · intro x
    rw [←o x]
    change F x = 1 ↔ _
    constructor
    · intro fx
      obtain ⟨w,fw,wx,what⟩ : ∃ w, F w = 1 ∧ A.b w x = 1 ∧ (w = a ∨ w = b) := by
        rcases A.unit a x with i|i
        · exact ⟨a,fa,i,Or.inl rfl⟩
        have t := A.frParity g R q c.base neg x a b fx fa fb
        rw [A.mul,A.sym x a,A.sym x b,i,ab] at t
        exact ⟨b,fb,by omega,Or.inr rfl⟩
      let t := A.add w x
      have lt' : L t := lp _ _ fw fx
      have gt : g t = 1 := by rw [gl w t fw lt']; unfold t; rw [A.radd,wx]
      have xt : x = A.add w t := (A.cancel w _).symm
      rcases A.unit e t with u'|u'
      · refine ⟨t,(ms _).mpr ⟨lt',gt,u'⟩,?_⟩
        rcases what with rfl|rfl
        · exact Or.inl xt
        · exact Or.inr (Or.inl xt)
      have s : A.add j t ∈ S := by
        refine (ms _).mpr ⟨la j t jR lt',?_,?_⟩
        · rw [c.base.2.2.1 _ _,gj,gt,li j t jR lt']; decide
        · rw [A.mul,ej,u']; decide
      refine ⟨_,s,Or.inr (Or.inr ?_)⟩
      rw [A.cancel]
      rcases what with rfl|rfl
      · exact Or.inl xt
      · exact Or.inr xt
    · rintro ⟨s,hs,k⟩
      have ls := ((ms s).mp hs).1
      have ljs := la j s jR ls
      rcases k with k|k|k|k
      · rw [k,shift a s ls,fa]
      · rw [k,shift b s ls,fb]
      · rw [k,shift a _ ljs,fa]
      · rw [k,shift b _ ljs,fb]
end QB.Space
end

/-! ## Plane -/
section

/-! Orthogonal residual plane at the first corrected threshold.
The base has positive sign sum. Passing to S-perp preserves that sum,
and removing an anisotropic and a split plane changes it to -q/4. -/

namespace QB.Space
open Finset
open scoped Classical
variable {V : Type} (A : Space V) (g : V → ℤ)

def planeX (a b e j : V) (S : Finset V) (x : V) : Prop :=
  A.b a x = 1 ∧ A.b b x = 1 ∧ A.b e x = 1 ∧ A.b j x = 1 ∧ ∀ s ∈ S, A.b s x = 1

theorem restrictedTwist {P : Finset V} (cl : A.Closed P) (pol : ∀ x, A.Good g x)
    (x : V) (hx : x ∈ P) :
    g x * (∑ t ∈ P, g t * A.b t x) = ∑ t ∈ P, g t := by
  rw [mul_sum,← A.slide cl hx g]
  apply sum_congr rfl
  intro t _
  rw [pol x t,A.sym t x,mul_assoc]

theorem pairRestriction {P : Finset V} (cl : A.Closed P) (pol : ∀ x, A.Good g x)
    (x y : V) (i : x ∈ P) (j : y ∈ P) (gx : g x = -1) (xy : A.b x y = -1) :
    (g y = 1 ∨ g y = -1) → 2 * (∑ t ∈ A.perp P x y, g t) = g y * (∑ t ∈ P, g t) := by
  have k := A.quarter P x y g
  have u := A.restrictedTwist g cl pol x i
  have v := A.restrictedTwist g cl pol y j
  have w := A.restrictedTwist g cl pol _ (cl.2 x i y j)
  rw [gx] at u
  rw [pol x y,gx,xy] at w
  rintro (hy|hy) <;> rw [hy] at v w ⊢ <;> omega

variable [Fintype V]

noncomputable def signalPerp (S : Finset V) := univ.filter (fun x => ∀ s ∈ S, A.b s x = 1)

theorem signalClosed (S : Finset V) : A.Closed (A.signalPerp S) := by
  simp only [Closed,signalPerp,mem_filter,mem_univ,true_and]
  refine ⟨fun s _ => A.bz s, ?_⟩
  intro x hx y hy s hs
  rw [A.mul,hx s hs,hy s hs,one_mul]

theorem signalProject (S : Finset V) (cl : A.Closed S) (f : V → ℤ) :
    (S.card : ℤ) * (∑ x ∈ A.signalPerp S, f x) =
      ∑ s ∈ S, ∑ x, f x * A.b s x := by
  rw [signalPerp,sum_filter,mul_sum,sum_comm]
  apply sum_congr rfl
  intro x _
  rw [← mul_sum]
  split
  · rename_i h
    have k : ∑ s ∈ S, A.b s x = ∑ _s ∈ S, (1:ℤ) := sum_congr rfl h
    rw [k,sum_const,nsmul_eq_mul,mul_one,mul_comm]
  · rename_i h
    push Not at h
    obtain ⟨s,hs,k⟩ := h
    rw [A.avg cl x s hs ((A.unit s x).resolve_left k),mul_zero,mul_zero]

theorem signalCount (q : ℤ) (hq : 16 ≤ q) (size : (Fintype.card V : ℤ) = q^2)
    (bg : A.Base g q) (S : Finset V) (card : 8*(S.card : ℤ) = q)
    (cl : A.Closed S) (gs : ∀ s ∈ S, g s = 1) :
    ((A.signalPerp S).card : ℤ) = 8*q ∧ (∑ t ∈ A.signalPerp S, g t) = q := by
  have pos : 0 < (S.card : ℤ) := by omega
  constructor
  · have k := A.signalProject S cl (fun _ => 1)
    have diag (s : V) : ∑ x, A.b s x = if s = A.z then (Fintype.card V : ℤ) else 0 := by
      split
      · subst s
        simp [show ∀ x, A.b A.z x = 1 from fun x => (A.sym _ _).trans (A.bz x)]
      · exact A.orth s (by assumption)
    simp only [one_mul,sum_const,nsmul_eq_mul,mul_one,diag,sum_ite_eq',cl.1,ite_true] at k
    apply mul_left_cancel₀ pos.ne'
    rw [k,size]
    linear_combination -q*card
  · have k := A.signalProject S cl g
    have full : A.Closed univ := ⟨mem_univ _,fun _ _ _ _ => mem_univ _⟩
    have row (s : V) (hs : s ∈ S) : ∑ x, g x * A.b s x = q := by
      have w := A.restrictedTwist g full bg.2.2.1 s (mem_univ _)
      rw [gs s hs,one_mul,bg.2.2.2] at w
      simpa only [A.sym s] using w
    rw [sum_congr (s₁ := S) rfl row,sum_const,nsmul_eq_mul] at k
    exact mul_left_cancel₀ pos.ne' k

omit [Fintype V] in
theorem signalResidual (q : ℤ) (hq : 16 ≤ q) (S X : Finset V)
    (card : 8*(S.card : ℤ) = q) (size : 2*(X.card : ℤ) = q)
    (sum : 4*(∑ t ∈ X, g t) = -q) (cl : A.Closed X)
    (gs : ∀ x ∈ S, g x = 1) (sub : S ⊆ X)
    (orthog : ∀ s ∈ S, ∀ x ∈ X, A.b s x = 1)
    (hu : ∀ x, g x = 1 ∨ g x = -1) (pol : ∀ x, A.Good g x) :
    ∃ u v, u ∈ X ∧ v ∈ X ∧ g u = -1 ∧ g v = -1 ∧ A.b u v = -1 ∧
      ∀ x ∈ X, x ∈ S ∨ A.add u x ∈ S ∨ A.add v x ∈ S ∨ A.add (A.add u v) x ∈ S := by
  have eq : X.filter (fun x => g x = 1) = S := by
    apply Eq.symm
    apply eq_of_subset_of_card_le (fun x hx => mem_filter.mpr ⟨sub hx,gs _ hx⟩)
    have step (x : V) : 2 * (if g x = 1 then (1 : ℤ) else 0) = g x + 1 := by
      rcases hu x with i|i <;> rw [i] <;> decide
    have k := sum_congr (s₁ := X) rfl (fun x _ => step x)
    rw [← mul_sum,sum_boole,sum_add_distrib,sum_const,nsmul_eq_mul,mul_one] at k
    omega
  have ex : ∃ u ∈ X, g u = -1 := by
    by_contra! neg
    have k : (∑ t ∈ X, g t) = ∑ _t ∈ X, (1:ℤ) :=
      sum_congr rfl (fun x hx => (hu x).resolve_right (neg x hx))
    simp at k
    omega
  obtain ⟨u,hux,gu⟩ := ex
  have ev : ∃ v ∈ X, A.b v u = -1 := by
    by_contra! no
    have k := A.restrictedTwist g cl pol u hux
    have h (v : V) (hv : v ∈ X) : g v * A.b v u = g v := by
      rw [(A.unit _ _).resolve_right (no v hv),mul_one]
    rw [sum_congr (s₁ := X) rfl h,gu] at k
    linarith only [k, sum, hq]
  obtain ⟨v,hvx,vu⟩ := ev
  have uv := (A.sym u v).trans vu
  have gv : g v = -1 := by
    apply (hu v).resolve_left
    intro gv
    have hv : v ∈ S := eq ▸ (mem_filter.mpr ⟨hvx,gv⟩ : v ∈ X.filter (fun x => g x = 1))
    have := orthog v hv u hux
    omega
  have resid : S = A.perp X u v := by
    have d := A.dimDrop (fun _ => 1) cl (x:=u) (y:=v) ⟨hux,hvx,rfl,rfl,uv⟩
    apply eq_of_subset_of_card_le _ (by omega)
    intro s hs
    exact mem_filter.mpr ⟨sub hs,orthog _ hs _ hux,orthog _ hs _ hvx⟩
  refine ⟨u,v,hux,hvx,gu,gv,uv,?_⟩
  intro x hx
  have go (t : V) (ht : t ∈ X) (tu : A.b u t = 1) (tv : A.b v t = 1) : t ∈ S := by
    rw [resid]
    exact mem_filter.mpr ⟨ht,(A.sym _ _).trans tu,(A.sym _ _).trans tv⟩
  rcases A.unit u x with ux|ux <;> rcases A.unit v x with vx|vx
  · exact Or.inl (go x hx ux vx)
  · exact Or.inr (Or.inl (go _ (cl.2 u hux x hx)
      (by rw [A.radd,ux]) (by rw [A.mul,vu,vx]; decide)))
  · exact Or.inr (Or.inr (Or.inl (go _ (cl.2 v hvx x hx)
      (by rw [A.mul,uv,ux]; decide) (by rw [A.radd,vx]))))
  · exact Or.inr (Or.inr (Or.inr (go _ (cl.2 _ (cl.2 u hux v hvx) x hx)
      (by rw [A.mul,A.radd,uv,ux]; decide)
      (by rw [A.mul,A.mul,A.alt,vu,vx]; decide))))

theorem plane (q : ℤ) (hq : 16 ≤ q) (size : (Fintype.card V : ℤ) = q^2)
    (bg : A.Base g q) (a b e j : V) (ga : g a = -1) (gb : g b = -1)
    (ge : g e = -1) (gj : g j = 1) (ab : A.b a b = -1) (ej : A.b e j = -1)
    (ae : A.b a e = 1) (aj : A.b a j = 1) (be : A.b b e = 1) (bj : A.b b j = 1)
    (S : Finset V) (card : 8*(S.card : ℤ) = q) (sz : A.z ∈ S)
    (sc : ∀ x ∈ S, ∀ y ∈ S, A.add x y ∈ S) (gs : ∀ x ∈ S, g x = 1)
    (ort : ∀ x ∈ S, A.planeX a b e j S x) :
    ∃ u v, A.planeX a b e j S u ∧ A.planeX a b e j S v ∧
      g u = -1 ∧ g v = -1 ∧ A.b u v = -1 ∧ ∀ x, A.planeX a b e j S x →
        x ∈ S ∨ A.add u x ∈ S ∨ A.add v x ∈ S ∨ A.add (A.add u v) x ∈ S := by
  let P := A.signalPerp S
  let R := A.perp P a b
  let X := A.perp R e j
  have h (x : V) : x ∈ X ↔ A.planeX a b e j S x := by
    simp only [X,R,P,perp,signalPerp,mem_filter,mem_univ,true_and,planeX,
      A.sym x a,A.sym x b,A.sym x e,A.sym x j]
    tauto
  have cl : A.Closed P := A.signalClosed S
  have rc : A.Closed R := A.closedPerp cl a b
  have xc : A.Closed X := A.closedPerp rc e j
  have pa : a ∈ P := mem_filter.mpr ⟨mem_univ _,fun s hs => (A.sym _ _).trans (ort s hs).1⟩
  have pb : b ∈ P := mem_filter.mpr ⟨mem_univ _,fun s hs => (A.sym _ _).trans (ort s hs).2.1⟩
  have re : e ∈ R := mem_filter.mpr ⟨mem_filter.mpr
    ⟨mem_univ _,fun s hs => (A.sym _ _).trans (ort s hs).2.2.1⟩,
    (A.sym _ _).trans ae,(A.sym _ _).trans be⟩
  have rj : j ∈ R := mem_filter.mpr ⟨mem_filter.mpr
    ⟨mem_univ _,fun s hs => (A.sym _ _).trans (ort s hs).2.2.2.1⟩,
    (A.sym _ _).trans aj,(A.sym _ _).trans bj⟩
  have p : (P.card : ℤ) = 8*q ∧ (∑ t ∈ P, g t) = q :=
    A.signalCount g q hq size bg S card ⟨sz,sc⟩ gs
  have rs : 4*(R.card : ℤ) = P.card :=
    A.dimDrop (fun _ => 1) cl (x:=a) (y:=b) ⟨pa,pb,rfl,rfl,ab⟩
  have xs : 4*(X.card : ℤ) = R.card :=
    A.dimDrop (fun _ => 1) rc (x:=e) (y:=j) ⟨re,rj,rfl,rfl,ej⟩
  have rg : 2*(∑ x ∈ R, g x) = g b * ∑ x ∈ P, g x :=
    A.pairRestriction g cl bg.2.2.1 a b pa pb ga ab (Or.inr gb)
  have xg : 2*(∑ x ∈ X, g x) = g j * ∑ x ∈ R, g x :=
    A.pairRestriction g rc bg.2.2.1 e j re rj ge ej (Or.inl gj)
  rw [gb] at rg
  rw [gj] at xg
  have sub : S ⊆ X := fun s hs => (h _).mpr (ort s hs)
  have occ : ∀ s ∈ S, ∀ x ∈ X, A.b s x = 1 :=
    fun s hs x hx => ((h _).mp hx).2.2.2.2 s hs
  have result := A.signalResidual g q hq S X card (by omega) (by omega) xc gs sub occ bg.2.1 bg.2.2.1
  simpa only [h] using result

end QB.Space
end

/-! ## ChartDef -/
section
open Finset QB QB.Space
namespace Orbit
structure Chart (V : Type) [Fintype V] (q : ℤ) where
  A : Space V
  h : V → ℤ
  g : V → ℤ
  e : V
  a : V
  b : V
  j : V
  S : Finset V
  r : Fin 3 → V
  big : 16 ≤ q
  size : (Fintype.card V : ℤ) = q^2
  hu : UnitS h
  c : A.Corrected h g q e
  f : A.Frame h g q e a b j S
  rg : ∀ i, g (r i) = 1
  ra : ∀ i, A.b a (r i) = -1
  rb : ∀ i, A.b b (r i) = -1
  re : ∀ i, A.b e (r i) = 1
  rj : ∀ i, A.b j (r i) = 1
  rs : ∀ i s, s ∈ S → A.b s (r i) = 1
  rr : ∀ i k, i ≠ k → A.b (r i) (r k) = -1
  sum : A.add a b = A.add (r 0) (A.add (r 1) (r 2))
  cover : ∀ x, g x = 1 → A.b a x = -1 → A.b b x = -1 →
    A.b e x = 1 → A.b j x = 1 → (∀ s ∈ S, A.b s x = 1) →
    ∃ i, A.add (r i) x ∈ S
end Orbit
end

/-! ## MakeChart -/
section

/-! The three affine layers arise from the three nonzero vectors
of the residual anisotropic plane. No layer origins enter the record. -/

open Finset QB QB.Space
namespace Orbit
variable {V : Type} [Fintype V]

theorem makeChart (A : Space V) (h g : V → ℤ) (q : ℤ) (hq : 16 ≤ q)
    (size : (Fintype.card V : ℤ) = q^2) (hu : UnitS h) (e : V)
    (c : A.Corrected h g q e) (a b j : V) (S : Finset V)
    (f : A.Frame h g q e a b j S) : ∃ C : Chart V q, C.A = A ∧ C.h = h := by
  have ort (x : V) (hx : x ∈ S) : A.planeX a b e j S x :=
    ⟨(A.sym _ _).trans (f.sa _ hx), (A.sym _ _).trans (f.sb _ hx),
    (A.sym _ _).trans (f.se _ hx), (A.sym _ _).trans (f.sj _ hx),
    fun s hs => f.ss s x hs hx⟩
  obtain ⟨u,v,xu,xv,gu,gv,uv,cosets⟩ := A.plane g q hq size c.base a b e j
    f.ga f.gb f.ge f.gj f.ab f.ej ((A.sym _ _).trans f.ea) f.aj ((A.sym _ _).trans f.eb)
    f.bj S f.card f.zero (fun x hx y hy => f.add x y hx hy) f.gs ort
  let t := A.add a b
  let d := fun i : Fin 3 => if i = 0 then u else if i = 1 then v else A.add u v
  let r := fun i : Fin 3 => A.add t (d i)
  have cases3 (i : Fin 3) : i = 0 ∨ i = 1 ∨ i = 2 := by omega
  have dx (i : Fin 3) : A.planeX a b e j S (d i) := by
    rcases cases3 i with rfl|rfl|rfl
    · exact xu
    · exact xv
    change A.planeX a b e j S (A.add u v)
    refine ⟨?_,?_,?_,?_,?_⟩
    · rw [A.mul,xu.1,xv.1,one_mul]
    · rw [A.mul,xu.2.1,xv.2.1,one_mul]
    · rw [A.mul,xu.2.2.1,xv.2.2.1,one_mul]
    · rw [A.mul,xu.2.2.2.1,xv.2.2.2.1,one_mul]
    · intro s hs
      rw [A.mul,xu.2.2.2.2 _ hs,xv.2.2.2.2 _ hs,one_mul]
  have pol := c.base.2.2.1
  have gd (i : Fin 3) : g (d i) = -1 := by
    rcases cases3 i with rfl|rfl|rfl
    · exact gu
    · exact gv
    change g (A.add u v) = -1
    rw [pol,gu,gv,uv]
    decide
  have dd (i k : Fin 3) (ne : i ≠ k) : A.b (d i) (d k) = -1 := by
    have l : A.b u (A.add u v) = -1 := (A.radd u v).trans uv
    have m : A.b v (A.add u v) = -1 := by rw [A.mul,A.alt,mul_one,A.sym v u,uv]
    rcases cases3 i with rfl|rfl|rfl <;> rcases cases3 k with rfl|rfl|rfl
    · exact (ne rfl).elim
    · exact uv
    · exact l
    · exact (A.sym _ _).trans uv
    · exact (ne rfl).elim
    · exact m
    · exact (A.sym _ _).trans l
    · exact (A.sym _ _).trans m
    · exact (ne rfl).elim
  have gt : g t = -1 := by unfold t; rw [pol,f.ga,f.gb,f.ab]; decide
  have at' : A.b a t = -1 := (A.radd a b).trans f.ab
  have bt : A.b b t = -1 := by unfold t; rw [A.mul,A.alt,mul_one,A.sym b a,f.ab]
  have et : A.b e t = 1 := by unfold t; rw [A.mul,f.ea,f.eb,one_mul]
  have jt : A.b j t = 1 := by unfold t; rw [A.mul,A.sym j a,A.sym j b,f.aj,f.bj,one_mul]
  have st (s : V) (hs : s ∈ S) : A.b s t = 1 := by unfold t; rw [A.mul,f.sa s hs,f.sb s hs,one_mul]
  have td (i : Fin 3) : A.b t (d i) = 1 := by
    unfold t
    rw [A.sym,A.mul,A.sym _ a,A.sym _ b,(dx i).1,(dx i).2.1,one_mul]
  have rg (i : Fin 3) : g (r i) = 1 := by unfold r; rw [pol,gt,gd,td]; decide
  have ra (i : Fin 3) : A.b a (r i) = -1 := by unfold r; rw [A.mul,at',(dx i).1,mul_one]
  have rb (i : Fin 3) : A.b b (r i) = -1 := by unfold r; rw [A.mul,bt,(dx i).2.1,mul_one]
  have re (i : Fin 3) : A.b e (r i) = 1 := by unfold r; rw [A.mul,et,(dx i).2.2.1,mul_one]
  have rj (i : Fin 3) : A.b j (r i) = 1 := by unfold r; rw [A.mul,jt,(dx i).2.2.2.1,mul_one]
  have rs (i : Fin 3) (s : V) (hs : s ∈ S) : A.b s (r i) = 1 := by
    unfold r
    rw [A.mul,st _ hs,(dx i).2.2.2.2 _ hs,one_mul]
  have rr (i k : Fin 3) (ne : i ≠ k) : A.b (r i) (r k) = -1 := by
    unfold r
    rw [A.mul,A.sym _ t,A.radd,td,A.sym _ (d k),A.mul,A.sym _ t,td,A.sym (d k),dd i k ne,
      one_mul,one_mul]
  have shift (x y : V) : A.add (A.add t x) y = A.add x (A.add t y) := by
    rw [A.comm t x,A.assoc]
  have sum : A.add a b = A.add (r 0) (A.add (r 1) (r 2)) := by
    change t = A.add (A.add t u) (A.add (A.add t v) (A.add t (A.add u v)))
    rw [shift v,A.cancel,A.comm u v,A.cancel,A.assoc,A.double,A.zero]
  have cover (x : V) (gx : g x = 1) (ax : A.b a x = -1) (bx : A.b b x = -1)
      (ex : A.b e x = 1) (jx : A.b j x = 1) (sx : ∀ s ∈ S, A.b s x = 1) :
      ∃ i, A.add (r i) x ∈ S := by
    have xt : A.planeX a b e j S (A.add t x) := by
      refine ⟨?_,?_,?_,?_,?_⟩
      · rw [A.mul,at',ax]; decide
      · rw [A.mul,bt,bx]; decide
      · rw [A.mul,et,ex,one_mul]
      · rw [A.mul,jt,jx,one_mul]
      · intro s hs; rw [A.mul,st _ hs,sx _ hs,one_mul]
    rcases cosets _ xt with h0|h1|h2|h3
    · have tx : A.b t x = 1 := by
        unfold t; rw [A.sym,A.mul,A.sym _ a,A.sym _ b,ax,bx]; decide
      have bad := f.gs _ h0
      rw [pol,gt,gx,tx] at bad
      contradiction
    · exact ⟨0,by unfold r; rw [shift]; exact h1⟩
    · exact ⟨1,by unfold r; rw [shift]; exact h2⟩
    · exact ⟨2,by unfold r; rw [shift]; exact h3⟩
  exact ⟨⟨A,h,g,e,a,b,j,S,r,hq,size,hu,c,f,rg,ra,rb,re,rj,rs,rr,sum,cover⟩,rfl,rfl⟩
end Orbit
end

/-! ## Sheets -/
section
open Finset QB QB.Space
open scoped Classical
noncomputable section
namespace Orbit
variable {V W : Type} {q : ℤ}
theorem leftB (A : Space V) (x y z : V) : A.b (A.add x y) z = A.b x z * A.b y z := by
  rw [A.sym,A.mul,A.sym z x,A.sym z y]
theorem interchange (A : Space V) (x y z : V) : A.add x (A.add y z) = A.add y (A.add x z) := by
  rw [← A.assoc,A.comm x y,A.assoc]
theorem inject (A : Space V) (x : V) : Function.Injective (A.add x) := by
  intro y z h
  simpa only [A.cancel] using congrArg (A.add x) h
theorem mix (A : Space V) (x y z t : V) :
    A.add (A.add x y) (A.add z t) = A.add (A.add x z) (A.add y t) := by
  rw [A.assoc,interchange A y z,A.assoc]
theorem join (A : Space V) (x y z : V) :
    A.add (A.add x y) (A.add y z) = A.add x z := by rw [A.assoc,A.cancel]

namespace Chart
variable [Fintype V]
variable (C : Chart V q)
def O (x : V) := C.A.ins C.h C.g x = 1 ∧ x ≠ C.e
def E (x : V) := C.g x = 1 ∧ ∀ p, C.O p → C.A.b p x = -1
def base (x : V) := C.E x ∧ C.A.b C.e x = 1
def U (x : V) := C.base x ∧ C.h x = 1
def tri (x y z : V) := C.A.b x y = -1 ∧ C.h x = 1 ∧ C.h y = 1 ∧ C.h z = 1 ∧ C.A.add x y = z
def all (x : V) := ∀ p, C.O p → ∃ z, C.tri p x z
theorem oa : C.O C.a := (C.f.flat _).mpr ⟨_,C.f.zero,.inl (C.A.zero _).symm⟩
theorem ob : C.O C.b := (C.f.flat _).mpr ⟨_,C.f.zero,.inr (.inl (C.A.zero _).symm)⟩
theorem bitsO {p : V} (hp : C.O p) : C.h p = 1 ∧ C.g p = -1 := by
  have w := hp.1
  simp [ins] at w
  exact w.2
theorem step {p s : V} (hp : C.O p) (hs : s ∈ C.S) : C.O (C.A.add p s) := by
  obtain ⟨t,ht,k⟩ := (C.f.flat _).mp hp
  refine (C.f.flat _).mpr ⟨_,C.f.add _ _ ht hs,?_⟩
  rcases k with rfl|rfl|rfl|rfl <;> simp only [C.A.assoc] <;> tauto
theorem diff {p p' : V} (hp : C.O p) (hp' : C.O p')
    (a : C.A.b C.a p = C.A.b C.a p') (e : C.A.b C.e p = C.A.b C.e p') :
    C.A.add p p' ∈ C.S := by
  obtain ⟨s,hs,i⟩ := (C.f.flat _).mp hp
  obtain ⟨t,ht,k⟩ := (C.f.flat _).mp hp'
  have l (u : V) (hu : u ∈ C.S) : C.A.b C.a u = 1 ∧ C.A.b C.e u = 1 :=
    ⟨(C.A.sym _ _).trans (C.f.sa u hu),(C.A.sym _ _).trans (C.f.se u hu)⟩
  have m (x y z : V) : C.A.add (C.A.add x y) (C.A.add x z) = C.A.add y z := by
    rw [C.A.comm x y,join]
  rcases i with rfl|rfl|rfl|rfl <;> rcases k with rfl|rfl|rfl|rfl <;>
    simp [C.A.mul,C.f.ab,C.f.ea,C.f.eb,C.f.aj,C.f.ej,C.A.alt,
      (l _ hs).1,(l _ hs).2,(l _ ht).1,(l _ ht).2,m,C.f.add _ _ hs ht] at a e ⊢
theorem sheet (x : V) : C.base x ↔ ∃ i, C.A.add (C.r i) x ∈ C.S := by
  constructor
  · rintro ⟨⟨gx,k⟩,ex⟩
    have a := k _ C.oa
    apply C.cover _ gx a (k _ C.ob) ex
    · have v := k (C.A.add C.a (C.A.add C.j C.A.z)) ((C.f.flat _).mpr
        ⟨_,C.f.zero,.inr (.inr (.inl rfl))⟩)
      rw [C.A.zero,leftB,a] at v
      omega
    · intro s hs
      have v := k _ (C.step C.oa hs)
      rw [leftB,a] at v
      omega
  · rintro ⟨i,hi⟩
    generalize hy : C.A.add (C.r i) x = y at hi
    have xy : x = C.A.add (C.r i) y := by rw [←hy,C.A.cancel]
    rw [xy]
    have sr := C.rs i y hi
    refine ⟨⟨?_,?_⟩,?_⟩
    · rw [C.c.base.2.2.1,C.rg,C.f.gs _ hi,C.A.sym,sr]; decide
    · intro p hp
      obtain ⟨t,ht,k⟩ := (C.f.flat _).mp hp
      have l := (C.A.sym _ _).trans (C.f.sa y hi)
      have u := (C.A.sym _ _).trans (C.f.sb y hi)
      have v := (C.A.sym _ _).trans (C.f.sj y hi)
      rcases k with rfl|rfl|rfl|rfl <;>
        simp [leftB,C.A.mul,l,u,v,C.ra,C.rb,C.rj,C.rs _ _ ht,C.f.ss _ _ ht hi]
    · rw [C.A.mul,C.re,C.A.sym,C.f.se _ hi,one_mul]
theorem root (i : Fin 3) : C.base (C.r i) :=
  (C.sheet _).mpr ⟨i,by rw [C.A.double]; exact C.f.zero⟩
theorem slide {x s : V} (hx : C.base x) (hs : s ∈ C.S) : C.base (C.A.add x s) := by
  obtain ⟨i,hi⟩ := (C.sheet _).mp hx
  exact (C.sheet _).mpr ⟨i,by rw [←C.A.assoc]; exact C.f.add _ _ hi hs⟩
theorem separate {i k : Fin 3} (h : C.A.add (C.r i) (C.r k) ∈ C.S) : i = k := by
  by_contra ne
  have v := C.rs i _ h
  rw [leftB,C.A.alt,C.A.sym,C.rr _ _ ne] at v
  contradiction
theorem baseCard : (univ.filter C.base).card = 3*C.S.card := by
  rw [← card_fin 3,← card_product]
  symm
  apply card_bij (fun t _ => C.A.add (C.r t.1) t.2)
  · exact fun t ht => mem_filter.mpr ⟨mem_univ _,C.slide (C.root _) (mem_product.mp ht).2⟩
  · rintro ⟨i,s⟩ h ⟨j,t⟩ k l
    change C.A.add (C.r i) s = C.A.add (C.r j) t at l
    have u : i = j := by
      apply C.separate
      have v := congrArg (C.A.add (C.r i)) l
      rw [C.A.cancel,←C.A.assoc] at v
      have w := C.f.add s t (mem_product.mp h).2 (mem_product.mp k).2
      rwa [v,C.A.comm _ t,C.A.rcan] at w
    subst j
    rw [inject _ _ l]
  · intro x hx
    obtain ⟨i,hi⟩ := (C.sheet _).mp (mem_filter.mp hx).2
    exact ⟨(i,_),mem_product.mpr ⟨mem_univ _,hi⟩,C.A.cancel _ _⟩
end Orbit.Chart
end
end

/-! ## Counts -/
section
open Finset QB QB.Space
open scoped Classical
noncomputable section
namespace Orbit
variable {V W : Type} [Fintype V] [Fintype W] {q : ℤ}
namespace Chart
variable (C : Chart V q)
theorem deleted {x : V} (d : del C.h C.g x = 1) : C.E x := by
  have k := d
  simp [del] at k
  exact ⟨k.2,fun p hp => (C.A.unit p x).resolve_left
    (fun l => hp.2 (C.c.alone _ _ hp.1 d l))⟩
theorem jstep (x : V) : C.E (C.A.add C.j x) ↔ C.E x := by
  have go (y : V) (h : C.E y) : C.E (C.A.add C.j y) := by
    have k := h.2 _ ((C.f.flat _).mpr
      ⟨_,C.f.zero,.inr (.inr (.inl (rfl : C.A.add C.a (C.A.add C.j C.A.z) = _)))⟩)
    rw [C.A.zero,leftB,h.2 _ C.oa] at k
    have j : C.A.b C.j y = 1 := by omega
    refine ⟨by rw [C.c.base.2.2.1,C.f.gj,h.1,j]; decide,?_⟩
    intro p hp
    rw [C.A.mul,h.2 _ hp]
    obtain ⟨s,hs,l⟩ := (C.f.flat _).mp hp
    rcases l with rfl|rfl|rfl|rfl <;> simp [leftB,C.f.aj,C.f.bj,C.f.sj s hs,C.A.alt]
  exact ⟨fun h => by simpa only [C.A.cancel] using go _ h,go x⟩
theorem opp (x : V) : C.base (C.A.add C.j x) ↔ C.E x ∧ C.A.b C.e x = -1 := by
  simp [base,C.jstep,C.A.mul,C.f.ej]
  omega
theorem mass : 8*(∑ x, if C.base x then (1:ℤ) else 0) = 3*q := by
  rw [sum_boole,C.baseCard]
  push_cast
  linarith [C.f.card]
theorem saturation {x : V} (hx : C.E x) (ex : C.A.b C.e x = -1) : C.h x = -1 := by
  let u (x : V) : ℤ := if C.base x then 1 else 0
  let t (x : V) := 2*u (C.A.add C.j x) - del C.h C.g x * (1-C.A.b C.e x)
  have n (y : V) : 0 ≤ t y := by
    by_cases l : del C.h C.g y = 1
    · rcases C.A.unit C.e y with k|k
      · simp [t,l,k,u]; split <;> decide
      · simp [t,l,k,u,(C.opp y).mpr ⟨C.deleted l,k⟩]
    · have z : del C.h C.g y = 0 := by unfold del at *; split_ifs at * <;> omega
      simp [t,z,u]; split <;> decide
  have z : (∑ y, t y) = 0 := by
    have r := C.c.removed
    have m := C.c.misses
    simp only [mul_add,mul_one,sum_add_distrib] at m
    simp only [t,sum_sub_distrib,←mul_sum,C.A.shift,mul_sub,mul_one]
    have mass : 8*(∑ x, u x) = 3*q := C.mass
    omega
  have v := (sum_eq_zero_iff_of_nonneg (fun y _ => n y)).mp z x (mem_univ x)
  simp [t,u,(C.opp x).mpr ⟨hx,ex⟩,ex,del,hx.1] at v
  split at v <;> first | assumption | omega
theorem survivors : 4*(∑ x, if C.U x then (1:ℤ) else 0) = q := by
  have pt (x : V) : 2*(if C.U x then (1:ℤ) else 0) =
      2*(if C.base x then 1 else 0) - del C.h C.g x*(1+C.A.b C.e x) := by
    by_cases l : del C.h C.g x = 1
    · have k := l
      simp [del] at k
      rcases C.A.unit C.e x with i|i <;> simp [U,base,C.deleted l,l,k.1,i]
    · have z : del C.h C.g x = 0 := by unfold del at *; split_ifs at * <;> omega
      by_cases b : C.base x
      · have w := (C.hu x).resolve_right (fun i => l (by simp [del,i,b.1.1]))
        simp [U,z,b,w]
      simp [U,z,b]
  have v := sum_congr (s₁ := univ) rfl (fun x _ => pt x)
  rw [sum_sub_distrib,←mul_sum,←mul_sum] at v
  linarith [C.mass,C.c.misses]
theorem dense {s : V} (hs : s ∈ C.S) : ∃ x, C.U x ∧ C.U (C.A.add x s) := by
  by_contra! no
  let u (x : V) : ℤ := if C.U x then 1 else 0
  have k (x : V) : u x + u (C.A.add s x) ≤ if C.base x then 1 else 0 := by
    by_cases a : C.U x
    · simp [u,a,a.1,C.A.comm s x,no _ a]
    by_cases b : C.U (C.A.add s x)
    · have c := C.slide b.1 hs
      rw [C.A.comm _ s,C.A.cancel] at c
      simp [u,a,b,c]
    simp [u,a,b]; split <;> decide
  have v := sum_le_sum (s := univ) (fun x _ => k x)
  rw [sum_add_distrib,C.A.shift] at v
  unfold u at v
  linarith [C.survivors,C.mass,C.big]
theorem partner {x p : V} (hx : C.U x) (hp : C.O p) : C.tri p x (C.A.add p x) := by
  have b := hx.1.1.2 _ hp
  refine ⟨b,(C.bitsO hp).1,hx.2,?_,rfl⟩
  have gp := (C.bitsO hp).2
  have z : C.g (C.A.add p x) = 1 := by
    rw [C.c.base.2.2.1,gp,hx.1.1.1,b]; decide
  refine (C.hu _).resolve_right (fun d => ?_)
  have v := C.deleted (x := C.A.add p x) (by simp [del,d,z])
  have y (t : V) (ht : C.O t) : C.A.b t p = 1 := by
    have r := v.2 t ht
    rw [C.A.mul,hx.1.1.2 _ ht] at r
    omega
  have a := y _ C.oa
  have l := y _ C.ob
  obtain ⟨s,hs,k⟩ := (C.f.flat p).mp hp
  have u := (C.A.sym _ _).trans (C.f.sa _ hs)
  have w := (C.A.sym _ _).trans (C.f.sb _ hs)
  have r := (C.A.sym _ _).trans C.f.ab
  rcases k with rfl|rfl|rfl|rfl <;> simp [C.A.mul,u,w,C.f.ab,r,C.f.aj,C.f.bj] at l a
theorem visible (x : V) : C.U x ↔ C.all x := by
  refine ⟨fun h p hp => ⟨_,C.partner h hp⟩,fun k => ?_⟩
  obtain ⟨z,az⟩ := k _ C.oa
  have h := az.2.2.1
  have E : C.E x := by
    refine ⟨(C.c.base.2.1 x).resolve_right (fun ng => ?_),fun p hp => (k _ hp).choose_spec.1⟩
    have b := az.1
    have n := C.A.distinct b
    have nz : C.g (C.A.add C.a x) = -1 := by
      rw [C.c.base.2.2.1,C.f.ga,ng,b]; decide
    exact C.c.noInternal _ _ C.oa.1 b
      ⟨by simp [ins,n.2.2.2.2.1,h,ng],by
        have w := az.2.2.2
        rw [←w.2] at w
        simp [ins,n.2.2.2.2.2,w.1,nz]⟩
  exact ⟨⟨E,(C.A.unit _ _).resolve_right (fun v => by
    have := C.saturation E v
    omega)⟩,h⟩
theorem parallel {x y p t : V} (hx : C.U x) (hy : C.U y) (hp : C.O p) (ht : C.O t)
    (k : C.A.add p x = C.A.add t y) :
    C.A.add x y ∈ C.S ∧ C.A.add p (C.A.add x y) = t := by
  have v : C.A.add p (C.A.add x y) = t := by
    rw [←C.A.assoc,k,C.A.comm _ y,C.A.rcan]
  have d : C.A.add p t ∈ C.S := by
    apply C.diff hp ht
    · rw [←v,C.A.mul,C.A.mul,hx.1.1.2 _ C.oa,hy.1.1.2 _ C.oa]; ring
    · rw [←v,C.A.mul,C.A.mul,hx.1.2,hy.1.2]; ring
  rw [←v,C.A.cancel] at d
  exact ⟨d,v⟩
end Orbit.Chart
end
end

/-! ## Transport -/
section
open Finset QB QB.Space
open scoped Classical
noncomputable section
namespace Orbit
variable {V W : Type} [Fintype V] [Fintype W] {q : ℤ}
structure Link (C : Chart V q) (D : Chart W q) where
  F : V ≃ W
  tri : ∀ x y z, C.tri x y z ↔ D.tri (F x) (F y) (F z)
namespace Link
variable {C : Chart V q} {D : Chart W q} (L : Link C D)
def inv : Link D C := ⟨L.F.symm,fun x y z => by
  simpa only [Equiv.apply_symm_apply] using (L.tri (L.F.symm x) (L.F.symm y) (L.F.symm z)).symm⟩
theorem degree (x : V) : deg (C.A.Full C.h) x = deg (D.A.Full D.h) (L.F x) := by
  have tr {X : Type} [Fintype X] (H : Chart X q) (a b : X) :
      H.A.Full H.h a b = 1 ↔ ∃ z, H.tri a b z := by
    simp [Full,line,allBit,Chart.tri]
  have v (y : V) : C.A.Full C.h x y = D.A.Full D.h (L.F x) (L.F y) := by
    have r : C.A.Full C.h x y = 1 ↔ D.A.Full D.h (L.F x) (L.F y) = 1 := by
      rw [tr,tr]
      exact ⟨fun ⟨z,k⟩ => ⟨_,(L.tri _ _ _).mp k⟩,fun ⟨z,k⟩ =>
        ⟨_,(L.tri _ _ (L.F.symm z)).mpr (by simpa using k)⟩⟩
    rcases (C.A.reg C.h).2.2.2 x y with i | ⟨i,_⟩ <;>
      rcases (D.A.reg D.h).2.2.2 (L.F x) (L.F y) with j | ⟨j,_⟩ <;> omega
  simp only [deg,v]
  exact L.F.sum_comp _
theorem exceptional : L.F C.e = D.e := by
  by_contra ne
  have a := (C.A.exceptional C.h C.g q C.big C.size C.hu C.e C.c).2
    (L.F.symm D.e) (fun t => ne (by rw [←t]; simp))
  have b := (D.A.exceptional D.h D.g q D.big D.size D.hu D.e D.c).2 _ ne
  rw [L.degree,L.degree,L.F.apply_symm_apply] at a
  omega
theorem ordinary (p : V) : C.O p ↔ D.O (L.F p) := by
  have v {X : Type} [Fintype X] (H : Chart X q) (x : X) :=
    H.A.insertionFromDegree H.h H.g q H.big H.size H.hu H.c.base H.c.added H.c.removed
      H.c.noRepeat H.c.noInternal x
  rw [Chart.O,Chart.O,v,v,L.degree,←L.exceptional,L.F.injective.ne_iff]
theorem send {x : V} (hx : C.U x) : D.U (L.F x) := by
  apply (D.visible _).mpr
  intro y hy
  obtain ⟨p,rfl⟩ := L.F.surjective y
  exact ⟨_,(L.tri _ _ _).mp (C.partner hx ((L.ordinary p).mpr hy))⟩
theorem matchPair {x y : V} (hx : C.U x) (hy : C.U y) (s : C.A.add x y ∈ C.S)
    {p : V} (hp : C.O p) :
    D.A.add (L.F x) (L.F y) ∈ D.S ∧
    D.A.add (L.F p) (D.A.add (L.F x) (L.F y)) = L.F (C.A.add p (C.A.add x y)) := by
  have t := C.step hp s
  have a := ((L.tri _ _ _).mp (C.partner hx hp)).2.2.2.2
  have b := ((L.tri _ _ _).mp (C.partner hy t)).2.2.2.2
  apply D.parallel (L.send hx) (L.send hy) ((L.ordinary _).mp hp) ((L.ordinary _).mp t)
  rw [a,b,C.A.assoc,C.A.comm (C.A.add x y) y,C.A.rcan]
def M (s : V) := D.A.add (L.F C.a) (L.F (C.A.add C.a s))
theorem coherent {x y : V} (hx : C.U x) (hy : C.U y) (s : C.A.add x y ∈ C.S) :
    L.M (C.A.add x y) = D.A.add (L.F x) (L.F y) := by
  rw [M,←(L.matchPair hx hy s C.oa).2,D.A.cancel]
theorem action {s : V} (hs : s ∈ C.S) : L.M s ∈ D.S ∧
    ∀ p, C.O p → L.F (C.A.add p s) = D.A.add (L.F p) (L.M s) := by
  obtain ⟨x,hx,hy⟩ := C.dense hs
  have a : C.A.add x (C.A.add x s) ∈ C.S := by rwa [C.A.cancel]
  have b := L.coherent hx hy a
  rw [C.A.cancel] at b
  rw [b]
  refine ⟨(L.matchPair hx hy a C.oa).1,fun p hp => ?_⟩
  simpa only [C.A.cancel] using (L.matchPair hx hy a hp).2.symm
theorem linear {x y : V} (i : x ∈ C.S) (j : y ∈ C.S) :
    L.M (C.A.add x y) = D.A.add (L.M x) (L.M y) := by
  apply inject D.A (L.F C.a)
  rw [←(L.action (C.f.add _ _ i j)).2 _ C.oa,←C.A.assoc,
    (L.action j).2 _ (C.step C.oa i),(L.action i).2 _ C.oa,D.A.assoc]
theorem one : Function.Injective L.M :=
  (inject D.A _).comp (L.F.injective.comp (inject C.A C.a))
end Orbit.Link
end
end

/-! ## Compression -/
section
open Finset QB QB.Space
open scoped Classical
noncomputable section
namespace Orbit
variable {V W : Type} [Fintype V] [Fintype W] {q : ℤ}

namespace Chart
variable (C : Chart V q)
/-- At density exactly 2/3, the union bound has no slack. Equality
would force each translated triangle to have two marked vertices. -/
theorem corner {s t : V} (hs : s ∈ C.S) (ht : t ∈ C.S) :
    ∃ x, C.U x ∧ C.U (C.A.add x s) ∧ C.U (C.A.add x t) := by
  by_contra! no
  let u (x : V) : ℤ := if C.U x then 1 else 0
  let b (x : V) : ℤ := if C.base x then 1 else 0
  let cost (x : V) := 2*b x - (u x + u (C.A.add s x) + u (C.A.add t x))
  have n (x : V) : 0 ≤ cost x := by
    by_cases h : C.base x
    · have v := no x
      unfold cost b u
      rw [C.A.comm s x,C.A.comm t x,ite_eq_left h]
      split_ifs <;> first | omega | exact (v (by assumption) (by assumption) (by assumption)).elim
    have l (y : V) (hy : y ∈ C.S) : ¬ C.U (C.A.add y x) := by
      intro w
      have a := C.slide w.1 hy
      rw [C.A.comm _ y,C.A.cancel] at a
      exact h a
    simp [cost,b,u,h,l _ hs,l _ ht,show ¬ C.U x from fun v => h v.1]
  have total : (∑ x, cost x) = 0 := by
    simp only [cost,sum_sub_distrib,←mul_sum,sum_add_distrib,C.A.shift]
    unfold u b
    linarith [C.survivors,C.mass]
  have k (x : V) (hx : C.base x) : u x + u (C.A.add s x) + u (C.A.add t x) = 2 := by
    have w := (sum_eq_zero_iff_of_nonneg (fun x _ => n x)).mp total x (mem_univ x)
    simp only [cost,b,ite_eq_left hx] at w
    omega
  let x := C.r 0
  have a := k x (C.root _)
  have b1 := k (C.A.add x s) (C.slide (C.root _) hs)
  have b2 := k (C.A.add x t) (C.slide (C.root _) ht)
  have d := k (C.A.add (C.A.add x s) t) (C.slide (C.slide (C.root _) hs) ht)
  rw [C.A.comm x s,C.A.cancel,interchange C.A t s] at b1
  rw [C.A.comm x t,C.A.cancel] at b2
  rw [C.A.comm _ t,C.A.comm x s,interchange C.A t s,C.A.cancel,interchange C.A s t,
    C.A.cancel] at d
  rw [interchange C.A t s] at d
  have z : 3*u x = 2 := by linear_combination a + b1 + b2 - 2*d
  omega

/-- A conjunction of four observed triples, quantified over their
ordinary labels and their shared partners. -/
def repeatPair (x y z w : V) := ∃ p r a b, C.O p ∧ C.O r ∧
  C.tri p x a ∧ C.tri r y a ∧ C.tri p z b ∧ C.tri r w b

theorem readPair {x y z w : V} (hx : C.U x) (hy : C.U y) (hz : C.U z) (hw : C.U w) :
    C.repeatPair x y z w ↔ C.A.add x y ∈ C.S ∧ C.A.add x y = C.A.add z w := by
  constructor
  · rintro ⟨p,r,a,b,hp,hr,v,t,i,j⟩
    obtain ⟨s,h⟩ := C.parallel hx hy hp hr (v.2.2.2.2.trans t.2.2.2.2.symm)
    exact ⟨s,inject _ p (h.trans (C.parallel hz hw hp hr
      (i.2.2.2.2.trans j.2.2.2.2.symm)).2.symm)⟩
  · rintro ⟨s,h⟩
    have l := C.step C.oa s
    refine ⟨_,_,_,_,C.oa,l,C.partner hx C.oa,?_,C.partner hz C.oa,?_⟩
    · have v := C.partner hy l
      rwa [C.A.assoc,C.A.comm (C.A.add x y) y,C.A.rcan] at v
    · have v := C.partner hw l
      rwa [show C.A.add (C.A.add C.a (C.A.add x y)) w = C.A.add C.a z by
        rw [h,C.A.assoc,C.A.comm (C.A.add z w) w,C.A.rcan]] at v
end Chart

structure Sketch (C : Chart V q) (D : Chart W q) where
  F : V ≃ W
  marks : ∀ x, C.U x ↔ D.U (F x)
  same : ∀ x y z w, C.U x → C.U y → C.U z → C.U w →
    (C.repeatPair x y z w ↔ D.repeatPair (F x) (F y) (F z) (F w))
variable {C : Chart V q} {D : Chart W q}
theorem Link.repeatSend (L : Link C D) {x y z w : V} (h : C.repeatPair x y z w) :
    D.repeatPair (L.F x) (L.F y) (L.F z) (L.F w) := by
  obtain ⟨p,r,a,b,hp,hr,j,k,n,m⟩ := h
  exact ⟨_,_,_,_,(L.ordinary p).mp hp,(L.ordinary r).mp hr,
    (L.tri _ _ _).mp j,(L.tri _ _ _).mp k,(L.tri _ _ _).mp n,(L.tri _ _ _).mp m⟩
def Link.compress (L : Link C D) : Sketch C D :=
  ⟨L.F,fun x => ⟨fun h => L.send h,fun h => by
    simpa only [Link.inv,Equiv.symm_apply_apply] using L.inv.send h⟩,
    fun _ _ _ _ _ _ _ _ => ⟨fun h => L.repeatSend h,fun h => by
      simpa only [Link.inv,Equiv.symm_apply_apply] using L.inv.repeatSend h⟩⟩

namespace Sketch
variable (L : Sketch C D)
theorem send {x : V} (h : C.U x) : D.U (L.F x) := (L.marks _).mp h
theorem law {x y z w : V} (hx : C.U x) (hy : C.U y) (hz : C.U z) (hw : C.U w) :
    C.A.add x y ∈ C.S ∧ C.A.add x y = C.A.add z w ↔
    D.A.add (L.F x) (L.F y) ∈ D.S ∧ D.A.add (L.F x) (L.F y) = D.A.add (L.F z) (L.F w) := by
  rw [←C.readPair hx hy hz hw,←D.readPair (L.send hx) (L.send hy) (L.send hz) (L.send hw)]
  exact L.same _ _ _ _ hx hy hz hw
theorem sheets {x y : V} (hx : C.U x) (hy : C.U y) :
    C.A.add x y ∈ C.S ↔ D.A.add (L.F x) (L.F y) ∈ D.S := by
  simpa using L.law hx hy hx hy
def pivot (C : Chart V q) (s : V) (hs : s ∈ C.S) := (C.dense hs).choose
def M (s : V) : W :=
  if hs : s ∈ C.S then
    let x := pivot C s hs
    D.A.add (L.F x) (L.F (C.A.add x s))
  else D.A.z
theorem coherent {x y : V} (hx : C.U x) (hy : C.U y) (s : C.A.add x y ∈ C.S) :
    L.M (C.A.add x y) = D.A.add (L.F x) (L.F y) := by
  unfold M
  rw [dite_eq_left s]
  obtain ⟨u,v⟩ := (C.dense s).choose_spec
  exact ((L.law u v hx hy).mp (by rw [C.A.cancel]; exact ⟨s,rfl⟩)).2
theorem witness {s : V} (hs : s ∈ C.S) :
    ∃ x y, C.U x ∧ C.U y ∧ C.A.add x y = s ∧ D.A.add (L.F x) (L.F y) = L.M s := by
  obtain ⟨x,a,b⟩ := C.dense hs
  have v := L.coherent a b (by rwa [C.A.cancel])
  rw [C.A.cancel] at v
  exact ⟨_,_,a,b,C.A.cancel _ _,v.symm⟩
theorem image {s : V} (hs : s ∈ C.S) : L.M s ∈ D.S := by
  obtain ⟨x,y,a,b,u,v⟩ := L.witness hs
  rw [←v,←L.sheets a b,u]
  exact hs
theorem zero : L.M C.A.z = D.A.z := by
  obtain ⟨x,a,_⟩ := C.dense C.f.zero
  have v := L.coherent a a (by rw [C.A.double]; exact C.f.zero)
  rwa [C.A.double,D.A.double] at v
theorem one : Set.InjOn L.M ↑C.S := by
  intro s hs t ht eq
  obtain ⟨x,y,a,b,u,v⟩ := L.witness hs
  obtain ⟨z,w,c,d,j,k⟩ := L.witness ht
  rw [←u,←j]
  exact ((L.law a b c d).mpr ⟨by rw [v]; exact L.image hs,v.trans (eq.trans k.symm)⟩).2
theorem linear {s t : V} (hs : s ∈ C.S) (ht : t ∈ C.S) :
    L.M (C.A.add s t) = D.A.add (L.M s) (L.M t) := by
  obtain ⟨x,a,b,c⟩ := C.corner hs ht
  have i := L.coherent a b (by rwa [C.A.cancel])
  have j := L.coherent a c (by rwa [C.A.cancel])
  have u : C.A.add (C.A.add x s) (C.A.add x t) = C.A.add s t := by rw [C.A.comm x s,join]
  have k := L.coherent b c (by rw [u]; exact C.f.add _ _ hs ht)
  rw [C.A.cancel] at i j
  rw [u] at k
  rw [k,i,j,D.A.comm (L.F x) (L.F (C.A.add x s)),join]
end Orbit.Sketch
end
end

/-! ## Enlarge -/
section

namespace Orbit

/-- A partial one-to-one correspondence between equipotent finite sets extends
to a bijection. No labels are required for the two complements. -/
theorem enlarge {V W : Type} [Fintype V] [Fintype W] (size : Fintype.card V = Fintype.card W)
    (R : V → W → Prop) (left : ∀ x y z, R x z → R y z → x = y)
    (right : ∀ x y z, R x y → R x z → y = z) :
    ∃ F : V ≃ W, ∀ x y, R x y → F x = y := by
  classical
  let P (x : V) := ∃ y, R x y
  let Q (y : W) := ∃ x, R x y
  choose f hf using (show ∀ x : {x // P x}, ∃ y, R x.val y from fun x => x.property)
  choose g hg using (show ∀ y : {y // Q y}, ∃ x, R x y.val from fun y => y.property)
  let e : {x // P x} ≃ {y // Q y} :=
    { toFun := fun x => ⟨f x, x.val, hf x⟩
      invFun := fun y => ⟨g y, y.val, hg y⟩
      left_inv := fun x => Subtype.ext (left _ _ _ (hg ⟨f x,x.val,hf x⟩) (hf x))
      right_inv := fun y => Subtype.ext (right _ _ _ (hf ⟨g y,y.val,hg y⟩) (hg y)) }
  have h : Fintype.card {x // ¬P x} = Fintype.card {y // ¬Q y} := by
    rw [Fintype.card_subtype_compl, Fintype.card_subtype_compl, size, Fintype.card_congr e]
  let d := Equiv.sumCongr e (Fintype.equivOfCardEq h)
  refine ⟨(Equiv.sumCompl P).symm.trans (d.trans (Equiv.sumCompl Q)), ?_⟩
  intro x y xy
  let a : {x // P x} := ⟨x,y,xy⟩
  change (Equiv.sumCompl Q) (d ((Equiv.sumCompl P).symm ((Equiv.sumCompl P) (Sum.inl a)))) = y
  rw [Equiv.symm_apply_apply]
  exact right _ _ _ (hf a) xy

end Orbit
end

/-! ## WittExtension -/
section

/-!
Finite Witt extension over a binary quadratic space via character counts.

The input subspace is represented by two jointly additive, injective enumerations.
No basis, nondegeneracy of the subspace or choice of a polarization is needed.
-/
open Finset
namespace QB.Space
namespace Witt
variable {V W I : Type} (A : Space V) (B : Space W)

theorem pair {g : V → ℤ} {k : W → ℤ}
    (ag : ∀ x, A.Good g x) (bk : ∀ x, B.Good k x) (ug : UnitS g)
    {f : I → V} {j : I → W}
    (add : ∀ i u, ∃ v, f v = A.add (f i) (f u) ∧ j v = B.add (j i) (j u))
    (quad : ∀ i, g (f i) = k (j i)) (i u : I) :
    A.b (f i) (f u) = B.b (j i) (j u) := by
  obtain ⟨v, fv, jv⟩ := add i u
  have e := quad v
  rw [fv, jv, ag _ _, bk _ _, ← quad i, ← quad u] at e
  apply mul_left_cancel₀ _ e
  rcases ug (f i) with a|a <;> rcases ug (f u) with d|d <;> simp [a, d]

variable [Fintype I]

/-- The sum tests agreement of all pairings with the indexed subspace. -/
theorem filterSum {f : I → V} {j : I → W}
    (inj : Function.Injective f)
    (add : ∀ i u, ∃ v, f v = A.add (f i) (f u) ∧ j v = B.add (j i) (j u))
    (x : V) (y : W) :
    let P := fun i => A.b x (f i) * B.b y (j i)
    ((∀ i, A.b x (f i) = B.b y (j i)) ∧ ∑ i, P i = (Fintype.card I : ℤ)) ∨
      ∑ i, P i = 0 := by
  intro P
  by_cases yes : ∀ i, A.b x (f i) = B.b y (j i)
  · have one (i : I) : P i = 1 := by
      unfold P
      rw [yes i]
      rcases B.unit y (j i) with h | h <;> rw [h] <;> decide
    exact .inl ⟨yes, by simp [one]⟩
  push Not at yes
  obtain ⟨a, ne⟩ := yes
  have minus : P a = -1 := by
    unfold P
    rcases A.unit x (f a) with c|c <;> rcases B.unit y (j a) with d|d <;> rw [c,d] at ne ⊢ <;> first | contradiction | decide
  choose t ht using add a
  have it : Function.Injective t := by
    intro i u h
    have e := congrArg f h
    rw [(ht i).1, (ht u).1] at e
    apply inj
    simpa only [A.cancel] using congrArg (A.add (f a)) e
  let e := Equiv.ofBijective t (Finite.injective_iff_bijective.mp it)
  have move (i : I) : P (e i) = - P i := by
    change A.b x (f (t i)) * B.b y (j (t i)) = _
    rw [(ht i).1, (ht i).2, A.mul, B.mul, mul_mul_mul_comm]
    change P a * P i = _
    rw [minus, neg_one_mul]
  have s := Equiv.sum_comp e P
  simp only [move, sum_neg_distrib] at s
  exact .inr (by omega)

def test (g : V → ℤ) (k : W → ℤ) (f : I → V) (j : I → W) (x : V) (y : W) :=
  (1 + g x * k y) * ∑ i, A.b x (f i) * B.b y (j i)

theorem testSupport {g : V → ℤ} {k : W → ℤ} (ug : UnitS g) (uk : UnitS k)
    {f : I → V} {j : I → W}
    (inj : Function.Injective f)
    (add : ∀ i u, ∃ v, f v = A.add (f i) (f u) ∧ j v = B.add (j i) (j u))
    (x : V) (y : W) :
    test A B g k f j x y = 0 ∨
    (g x = k y ∧ (∀ i, A.b x (f i) = B.b y (j i)) ∧
     test A B g k f j x y = 2 * (Fintype.card I : ℤ)) := by
  unfold test
  rcases filterSum A B inj add x y with ⟨h, v⟩|v
  · rw [v]
    rcases ug x with a|a <;> rcases uk y with b|b <;> simp [a,b,h]
  rw [v, mul_zero]
  exact .inl rfl

variable [Fintype V] [Fintype W]

/-- A weighted sum of each character, using translation of the quadratic form. -/
theorem moment {g : V → ℤ} {q : ℤ} (bg : A.Base g q) (v : V) (t u : ℤ)
    [DecidableEq V] :
    (∑ y, (1 + t * g y) * (u * A.b y v)) =
      u * ((if v = A.z then (Fintype.card V : ℤ) else 0) + t * g v * q) := by
  have p (y : V) : (1 + t * g y) * (u * A.b y v) =
      u * (A.b v y + t * g v * g (A.add v y)) := by
    rw [bg.2.2.1 v y, A.sym y v]
    rcases bg.2.1 v with a|a <;> rw [a] <;> ring
  have s : ∑ y, A.b v y = if v = A.z then (Fintype.card V : ℤ) else 0 := by
    split
    · subst v; simp [A.sym A.z _, A.bz]
    · exact A.orth _ (by assumption)
  simp only [p, ← mul_sum, sum_add_distrib, s, A.shift, bg.2.2.2]

/-- Match one prescribed outside point by comparing both the total and internal masses. -/
theorem matchOutside (g : V → ℤ) (k : W → ℤ) (q : ℤ)
    (bg : A.Base g q) (bk : B.Base k q) (size : Fintype.card V = Fintype.card W)
    (f : I → V) (j : I → W) (inj : Function.Injective f) (jnj : Function.Injective j)
    (zero : ∃ i, f i = A.z ∧ j i = B.z)
    (add : ∀ i u, ∃ v, f v = A.add (f i) (f u) ∧ j v = B.add (j i) (j u))
    (quad : ∀ i, g (f i) = k (j i)) (x : V) (out : x ∉ Set.range f) :
    ∃ y, y ∉ Set.range j ∧ g x = k y ∧ ∀ i, A.b x (f i) = B.b y (j i) := by
  classical
  obtain ⟨o, of', oj⟩ := zero
  let L := test A A g g f f x
  let R := test A B g k f j x
  have inner (i : I) : L (f i) = R (j i) := by
    unfold L R test
    simp only [quad, pair A B bg.2.2.1 bk.2.2.1 bg.2.1 add quad i]
  have total : ∑ y, L y = ∑ y, R y := by
    unfold L R test
    simp only [mul_sum]
    rw [sum_comm]
    symm
    rw [sum_comm]
    symm
    apply sum_congr rfl
    intro i _
    have io : f i = A.z ↔ j i = B.z := by
      rw [← of', ← oj, inj.eq_iff, jnj.eq_iff]
    rw [moment A bg, moment B bk, size, quad i]
    simp only [io]
  have pos : 0 < L x := by
    have one (i : I) : A.b x (f i) * A.b x (f i) = 1 := by
      rcases A.unit x (f i) with a|a <;> rw [a] <;> decide
    have ip : 0 < Fintype.card I := Fintype.card_pos_iff.mpr ⟨o⟩
    unfold L test
    rcases bg.2.1 x with a|a <;> simp [a, one, ip]
  have verts : x ∉ univ.image f := by simpa [Set.mem_range] using out
  have le : ∑ y ∈ insert x (univ.image f), L y ≤ ∑ y, L y := by
    apply sum_le_sum_of_subset_of_nonneg (subset_univ _)
    intro y _ _
    have same (i u : I) : ∃ v, f v = A.add (f i) (f u) ∧ f v = A.add (f i) (f u) := by
      obtain ⟨v,a,_⟩ := add i u
      exact ⟨v,a,a⟩
    rcases testSupport A A bg.2.1 bg.2.1 inj same x y with a|⟨_,_,a⟩ <;>
      unfold L <;> rw [a]; omega
  rw [sum_insert verts, sum_image (inj.injOn), total] at le
  by_contra none
  have outside (y : W) (_ : y ∈ univ) (ne : y ∉ univ.image j) : R y = 0 := by
    rcases testSupport A B bg.2.1 bk.2.1 inj add x y with a|⟨a,b,_⟩
    · exact a
    exact (none ⟨y,by simpa [Set.mem_range] using ne,a,b⟩).elim
  have r := sum_subset (subset_univ _) outside
  rw [sum_image jnj.injOn] at r
  simp only [inner, r] at le
  omega

def extend (f : I → V) (x : V) (i : I × Bool) :=
  if i.2 then A.add x (f i.1) else f i.1

omit [Fintype I] [Fintype V] in
theorem extendInj {f : I → V} (inj : Function.Injective f)
    (closed : ∀ i u, ∃ v, f v = A.add (f i) (f u)) (x : V) (out : x ∉ Set.range f) :
    Function.Injective (extend A f x) := by
  have no (i u : I) (e : A.add x (f i) = f u) : False := by
    obtain ⟨v,h⟩ := closed i u
    rw [←e, A.rcan] at h
    exact out ⟨v,h⟩
  rintro ⟨i,b⟩ ⟨u,c⟩ h
  cases b <;> cases c <;> simp [extend] at h ⊢
  · exact inj h
  · exact (no u i h.symm).elim
  · exact (no i u h).elim
  · exact inj (by simpa only [A.cancel] using congrArg (A.add x) h)

omit [Fintype I] [Fintype V] in
theorem extendSum {f : I → V} {x : V} {i u v : I} (h : f v = A.add (f i) (f u))
    (b c : Bool) : extend A f x (v, b != c) =
      A.add (extend A f x (i,b)) (extend A f x (u,c)) := by
  have swap (y z : V) : A.add y (A.add x z) = A.add x (A.add y z) := by
    rw [←A.assoc, A.comm y x, A.assoc]
  cases b <;> cases c <;> simp [extend, h, A.assoc, swap, A.cancel]

theorem full {g : V → ℤ} {k : W → ℤ} {f : I → V} {j : I → W}
    (size : Fintype.card V = Fintype.card W)
    (inj : Function.Injective f) (jnj : Function.Injective j)
    (add : ∀ i u, ∃ v, f v = A.add (f i) (f u) ∧ j v = B.add (j i) (j u))
    (quad : ∀ i, g (f i) = k (j i)) (onto : Function.Surjective f) :
    ∃ F : V ≃ W, (∀ x y, F (A.add x y) = B.add (F x) (F y)) ∧
      (∀ x, g x = k (F x)) ∧ ∀ i, F (f i) = j i := by
  let s := Equiv.ofBijective f ⟨inj,onto⟩
  let t := Equiv.ofBijective j ((Fintype.bijective_iff_injective_and_card j).mpr
    ⟨jnj, (Fintype.card_congr s).trans size⟩)
  let F := s.symm.trans t
  have ext (i : I) : F (f i) = j i := by
    change t (s.symm (s i)) = t i
    rw [s.symm_apply_apply]
  refine ⟨F, ?_, ?_, ext⟩
  · intro x y
    obtain ⟨i,rfl⟩ := onto x
    obtain ⟨u,rfl⟩ := onto y
    obtain ⟨v,a,b⟩ := add i u
    rw [←a, ext, ext, ext, b]
  · intro x
    obtain ⟨i,rfl⟩ := onto x
    rw [ext, quad]

end Witt

open Witt
variable {V W I : Type} [Fintype V] [Fintype W] [Fintype I]

/-- Any isometry of (possibly degenerate) binary quadratic subspaces extends
to a global isometry when cardinalities and ambient sign sums coincide. -/
theorem witt (A : Space V) (B : Space W) (g : V → ℤ) (k : W → ℤ) (q : ℤ)
    (bg : A.Base g q) (bk : B.Base k q) (size : Fintype.card V = Fintype.card W)
    (f : I → V) (j : I → W) (inj : Function.Injective f) (jnj : Function.Injective j)
    (zero : ∃ i, f i = A.z ∧ j i = B.z)
    (add : ∀ i u, ∃ v, f v = A.add (f i) (f u) ∧ j v = B.add (j i) (j u))
    (quad : ∀ i, g (f i) = k (j i)) :
    ∃ F : V ≃ W, (∀ x y, F (A.add x y) = B.add (F x) (F y)) ∧
      (∀ x, g x = k (F x)) ∧ ∀ i, F (f i) = j i := by
  classical
  generalize deficit : Fintype.card V - Fintype.card I = n
  induction n using Nat.strong_induction_on generalizing I with
  | ind n ih =>
    by_cases onto : Function.Surjective f
    · exact Witt.full A B size inj jnj add quad onto
    obtain ⟨x,out⟩ : ∃ x, x ∉ Set.range f := by
      by_contra! all
      exact onto (fun x => all x)
    obtain ⟨y,avoid,same,rel⟩ := matchOutside A B g k q bg bk size f j inj jnj zero add quad x out
    obtain ⟨o,a,b⟩ := zero
    have small : Fintype.card V - Fintype.card (I × Bool) < n := by
      have t := Fintype.card_lt_of_injective_of_notMem f inj out
      have p : 0 < Fintype.card I := Fintype.card_pos_iff.mpr ⟨o⟩
      rw [Fintype.card_prod, Fintype.card_bool]
      omega
    have ef := extendInj A inj (fun i u => (add i u).imp (fun _ h => h.1)) x out
    have ej := extendInj B jnj (fun i u => (add i u).imp (fun _ h => h.2)) y avoid
    have e0 : ∃ i, Witt.extend A f x i = A.z ∧ Witt.extend B j y i = B.z := ⟨(o,false), a,b⟩
    have ea (i u : I × Bool) : ∃ v,
        Witt.extend A f x v = A.add (Witt.extend A f x i) (Witt.extend A f x u) ∧
        Witt.extend B j y v = B.add (Witt.extend B j y i) (Witt.extend B j y u) := by
      obtain ⟨v,va,vb⟩ := add i.1 u.1
      exact ⟨(v, i.2 != u.2), extendSum A va i.2 u.2, extendSum B vb i.2 u.2⟩
    have eq (i : I × Bool) : g (Witt.extend A f x i) = k (Witt.extend B j y i) := by
      rcases i with ⟨i,b'⟩
      cases b' <;> simp [Witt.extend, bg.2.2.1 x (f i), bk.2.2.1 y (j i), same, rel, quad]
    obtain ⟨F,r,s,e⟩ := ih _ small _ _ ef ej e0 ea eq rfl
    exact ⟨F,r,s,fun i => e (i,false)⟩
end QB.Space

end

/-! ## Extend -/
section
open Finset
namespace QB.Space
variable {V W : Type} [Fintype V] [Fintype W]

def frameSign (i j : Fin 6) : ℤ :=
  if i = j then 1 else if (i.val < 2 ↔ j.val < 2) then -1 else 1

namespace Witt
variable {I L : Type} [Fintype I] [Fintype L]

/-- Adjoin two lists of vectors to a subspace isometry. Dual witnesses test the
independence of each adjoining step, even when a vector has many neighbours. -/
theorem basis (A : Space V) (B : Space W) (g : V → ℤ) (k : W → ℤ)
    (q : ℤ) (bg : A.Base g q) (bk : B.Base k q) (size : Fintype.card V = Fintype.card W)
    (f : I → V) (j : I → W) (inj : Function.Injective f) (jnj : Function.Injective j)
    (zero : ∃ i, f i = A.z ∧ j i = B.z)
    (add : ∀ i u, ∃ v, f v = A.add (f i) (f u) ∧ j v = B.add (j i) (j u))
    (quad : ∀ i, g (f i) = k (j i))
    (x : L → V) (y : L → W) (same : ∀ t, g (x t) = k (y t))
    (gram : ∀ t r, A.b (x t) (x r) = B.b (y t) (y r))
    (orth : ∀ t i, A.b (x t) (f i) = 1 ∧ B.b (y t) (j i) = 1)
    (da : ∀ t, ∃ p, (∀ i, A.b p (f i) = 1) ∧ A.b p (x t) = -1 ∧ ∀ u, u ≠ t → A.b p (x u) = 1)
    (db : ∀ t, ∃ p, (∀ i, B.b p (j i) = 1) ∧ B.b p (y t) = -1 ∧ ∀ u, u ≠ t → B.b p (y u) = 1) :
    ∃ F : V ≃ W, (∀ a b, F (A.add a b) = B.add (F a) (F b)) ∧
      (∀ a, g a = k (F a)) ∧ (∀ i, F (f i) = j i) ∧ ∀ t, F (x t) = y t := by
  classical
  have aux (U : Finset L) : ∃ (J : Type) (_ : Fintype J) (l : J → V) (m : J → W),
      Function.Injective l ∧ Function.Injective m ∧
      (∃ i, l i = A.z ∧ m i = B.z) ∧
      (∀ i u, ∃ v, l v = A.add (l i) (l u) ∧ m v = B.add (m i) (m u)) ∧
      (∀ i, g (l i) = k (m i)) ∧
      (∀ t i, A.b (x t) (l i) = B.b (y t) (m i)) ∧
      (∀ p, (∀ i, A.b p (f i) = 1) → (∀ u ∈ U, A.b p (x u) = 1) → ∀ i, A.b p (l i) = 1) ∧
      (∀ p, (∀ i, B.b p (j i) = 1) → (∀ u ∈ U, B.b p (y u) = 1) → ∀ i, B.b p (m i) = 1) ∧
      (∀ i, ∃ v, l v = f i ∧ m v = j i) ∧ (∀ t ∈ U, ∃ v, l v = x t ∧ m v = y t) := by
    induction U using Finset.induction_on with
    | empty =>
      exact ⟨I, inferInstance, f, j, inj, jnj, zero, add, quad,
        fun t i => (orth t i).1.trans (orth t i).2.symm, fun _ h _ => h, fun _ h _ => h,
        fun i => ⟨i,rfl,rfl⟩, by simp⟩
    | @insert a U ha ih =>
      obtain ⟨J, _, l, m, li, mi, ⟨o, lo, mo⟩, ad, qu, re, ort, ort', prev, old⟩ := ih
      have out : x a ∉ Set.range l := by
        rintro ⟨i, hi⟩
        obtain ⟨r,fo,ma,other⟩ := da a
        have prior := ort r fo (fun u hu => other u (by rintro rfl; contradiction))
        rw [← hi, prior i] at ma
        contradiction
      have out' : y a ∉ Set.range m := by
        rintro ⟨i, hi⟩
        obtain ⟨r,fo,ma,other⟩ := db a
        have prior := ort' r fo (fun u hu => other u (by rintro rfl; contradiction))
        rw [← hi, prior i] at ma
        contradiction
      refine ⟨J × Bool,inferInstance,extend A l (x a),extend B m (y a),
        extendInj A li (fun i u => (ad i u).imp (fun _ h => h.1)) _ out,
        extendInj B mi (fun i u => (ad i u).imp (fun _ h => h.2)) _ out',
        ⟨(o,false),lo,mo⟩, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
      · intro i u
        obtain ⟨v,va,vb⟩ := ad i.1 u.1
        exact ⟨(v, i.2 != u.2), extendSum A va i.2 u.2, extendSum B vb i.2 u.2⟩
      · rintro ⟨i,b⟩
        cases b <;> simp [extend, bg.2.2.1 (x a) (l i), bk.2.2.1 (y a) (m i), same, re, qu]
      · rintro t ⟨i,b⟩
        cases b <;> simp [extend, A.mul, B.mul, gram, re]
      · rintro p po ht ⟨i,b⟩
        have ot := ort p po (fun u hu => ht u (mem_insert_of_mem hu))
        have oa := ht a (mem_insert_self a U)
        cases b <;> simp [extend, A.mul, ot, oa]
      · rintro p po ht ⟨i,b⟩
        have ot := ort' p po (fun u hu => ht u (mem_insert_of_mem hu))
        have oa := ht a (mem_insert_self a U)
        cases b <;> simp [extend, B.mul, ot, oa]
      · intro i
        obtain ⟨v,u,w⟩ := prev i
        exact ⟨(v,false),u,w⟩
      · intro t ht
        rcases mem_insert.mp ht with rfl | h
        · exact ⟨(o,true),by simp [extend,lo,A.zero],by simp [extend,mo,B.zero]⟩
        obtain ⟨v,u,w⟩ := old t h
        exact ⟨(v,false),u,w⟩
  obtain ⟨J, _, l, m, li, mi, z, ad, qu, _, _, _, prev, old⟩ := aux univ
  obtain ⟨F, ap, qp, keep⟩ := A.witt B g k q bg bk size l m li mi z ad qu
  refine ⟨F, ap, qp, ?_, ?_⟩
  · intro i
    obtain ⟨v,u,w⟩ := prev i
    rw [←u, keep, w]
  · intro t
    obtain ⟨v,u,w⟩ := old t (mem_univ _)
    rw [←u, keep, w]

/-- The inverse of the sign Gram matrix uses the opposite member of the first
pair and the other three members of the four-vertex clique. -/
theorem dualIndices : ∀ i : Fin 6, ∃ a b c : Fin 6, ∀ t : Fin 6,
    frameSign a t * (frameSign b t * frameSign c t) = if t = i then -1 else 1 := by
  let a := fun i : Fin 6 => (if i = 0 then 1 else if i = 1 then 0 else if i = 2 then 3 else 2 : Fin 6)
  let b := fun i : Fin 6 => (if i.val < 2 then 0 else if i.val < 4 then 4 else 3 : Fin 6)
  let c := fun i : Fin 6 => (if i.val < 2 then 0 else if i = 5 then 4 else 5 : Fin 6)
  have h : ∀ i t : Fin 6,
      frameSign (a i) t * (frameSign (b i) t * frameSign (c i) t) =
        if t = i then -1 else 1 := by
    unfold a b c
    decide
  exact fun i => ⟨a i, b i, c i, h i⟩

omit [Fintype I] [Fintype V] in
theorem dual (A : Space V) (f : I → V) (x : Fin 6 → V)
    (ax : ∀ i j, A.b (x i) (x j) = frameSign i j)
    (ox : ∀ t i, A.b (x t) (f i) = 1) (t : Fin 6) :
    ∃ p, (∀ i, A.b p (f i) = 1) ∧ A.b p (x t) = -1 ∧ ∀ u, u ≠ t → A.b p (x u) = 1 := by
  obtain ⟨a,b,c,h⟩ := dualIndices t
  let p := A.add (x a) (A.add (x b) (x c))
  have rule (v : V) : A.b p v = A.b (x a) v * (A.b (x b) v * A.b (x c) v) := by
    unfold p
    rw [A.sym, A.mul, A.mul, A.sym v (x a), A.sym v (x b), A.sym v (x c)]
  refine ⟨p, fun i => ?_, ?_, fun u ne => ?_⟩
  · rw [rule, ox, ox, ox, one_mul, one_mul]
  · rw [rule, ax, ax, ax, h, ite_eq_left rfl]
  · rw [rule, ax, ax, ax, h, ite_eq_right ne]
end Witt

/-- Extend an isomorphism on S and any pair of matched six-vector frames
with the prescribed Gram matrix to the full ambient space. -/
theorem extendFrame (A : Space V) (B : Space W) (g : V → ℤ) (k : W → ℤ) (q : ℤ)
    (bg : A.Base g q) (bk : B.Base k q) (size : Fintype.card V = Fintype.card W)
    (S : Finset V) (T : Finset W) (sz : A.z ∈ S)
    (sc : ∀ a b, a ∈ S → b ∈ S → A.add a b ∈ S)
    (gs : ∀ a, a ∈ S → g a = 1) (kt : ∀ b, b ∈ T → k b = 1)
    (f : V → W) (fz : f A.z = B.z) (fi : Set.InjOn f ↑S) (ft : ∀ a, a ∈ S → f a ∈ T)
    (fa : ∀ a b, a ∈ S → b ∈ S → f (A.add a b) = B.add (f a) (f b))
    (x : Fin 6 → V) (y : Fin 6 → W) (same : ∀ i, g (x i) = k (y i))
    (ax : ∀ i j, A.b (x i) (x j) = frameSign i j)
    (by' : ∀ i j, B.b (y i) (y j) = frameSign i j)
    (ox : ∀ i a, a ∈ S → A.b (x i) a = 1) (oy : ∀ i b, b ∈ T → B.b (y i) b = 1) :
    ∃ F : V ≃ W, (∀ a b, F (A.add a b) = B.add (F a) (F b)) ∧
      (∀ a, g a = k (F a)) ∧ (∀ a, a ∈ S → F a = f a) ∧ ∀ i, F (x i) = y i := by
  classical
  let l : ↥S → V := fun s => s.1
  let m : ↥S → W := fun s => f s.1
  have li : Function.Injective l := fun _ _ h => Subtype.ext h
  have mi : Function.Injective m := fun s t h => Subtype.ext (fi s.2 t.2 h)
  have z : ∃ i, l i = A.z ∧ m i = B.z := ⟨⟨A.z,sz⟩,rfl,fz⟩
  have ad (s t : ↥S) : ∃ u, l u = A.add (l s) (l t) ∧ m u = B.add (m s) (m t) :=
    ⟨⟨_,sc _ _ s.2 t.2⟩,rfl,fa _ _ s.2 t.2⟩
  have qu (s : ↥S) : g (l s) = k (m s) := (gs _ s.2).trans (kt _ (ft _ s.2)).symm
  have gram (i j : Fin 6) := (ax i j).trans (by' i j).symm
  have ort (i : Fin 6) (s : ↥S) : A.b (x i) (l s) = 1 ∧ B.b (y i) (m s) = 1 :=
    ⟨ox _ _ s.2,oy _ _ (ft _ s.2)⟩
  obtain ⟨F,ap,qp,old,h⟩ := Witt.basis A B g k q bg bk size l m li mi z ad qu x y same gram ort
    (Witt.dual A l x ax (fun i s => (ort i s).1)) (Witt.dual B m y by' (fun i s => (ort i s).2))
  exact ⟨F,ap,qp,fun a ha => old ⟨a,ha⟩,h⟩
end QB.Space

end

/-! ## Match -/
section

/-! Recovering the ambient symplectic map from the common map on S
and independent choices of translated layer roots. -/
open Finset QB QB.Space
namespace Orbit.Chart
variable {V W : Type} [Fintype V] [Fintype W] {q : ℤ}

def rootFrame (C : Chart V q) (r : Fin 3 → V) (i : Fin 6) : V :=
  if i = 0 then C.e else if i = 1 then C.j else if i = 2 then C.b else
  if i = 3 then r 0 else if i = 4 then r 1 else r 2

theorem rootSix (i : Fin 6) :
    i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 := by omega

theorem rootFrameData (C : Chart V q) (r : Fin 3 → V) (π : Fin 3 ≃ Fin 3)
    (hr : ∀ i, C.A.add (C.r (π i)) (r i) ∈ C.S) :
    (∀ i, C.g (C.rootFrame r i) = (if i = 0 ∨ i = 2 then -1 else 1)) ∧
    (∀ i k, C.A.b (C.rootFrame r i) (C.rootFrame r k) = frameSign i k) ∧
    (∀ i s, s ∈ C.S → C.A.b (C.rootFrame r i) s = 1) := by
  have baseR (i : Fin 3) := (C.sheet _).mpr ⟨π i,hr i⟩
  have rg (i : Fin 3) : C.g (r i) = 1 := (baseR i).1.1
  have re (i : Fin 3) : C.A.b C.e (r i) = 1 := (baseR i).2
  have rb (i : Fin 3) : C.A.b C.b (r i) = -1 := (baseR i).1.2 _ C.ob
  have rj (i : Fin 3) : C.A.b C.j (r i) = 1 := by
    have w := C.f.sj _ (hr i)
    rw [C.A.sym,C.A.mul,C.rj,one_mul] at w
    exact w
  have rs (i : Fin 3) (s : V) (hs : s ∈ C.S) : C.A.b s (r i) = 1 := by
    have w := C.f.ss s _ hs (hr i)
    rw [C.A.mul,C.rs _ _ hs,one_mul] at w
    exact w
  have rr (i k : Fin 3) (ne : i ≠ k) : C.A.b (r i) (r k) = -1 := by
    have v := C.rs (π i) _ (hr k)
    rw [C.A.sym,C.A.mul,C.rr _ _ (π.injective.ne ne)] at v
    have u := rs k _ (hr i)
    rw [leftB,show C.A.b (C.r (π i)) (r k) = -1 by omega] at u
    omega
  have rev (x y : V) {z : ℤ} (h : C.A.b x y = z) : C.A.b y x = z :=
    (C.A.sym _ _).trans h
  refine ⟨?_,?_,?_⟩
  · intro i
    rcases rootSix i with rfl|rfl|rfl|rfl|rfl|rfl <;>
      simp [rootFrame,C.f.ge,C.f.gj,C.f.gb,rg]
  · intro i k
    have p := rev _ _ C.f.ej
    have u := rev _ _ C.f.eb
    have v := rev _ _ C.f.bj
    have a (i : Fin 3) := rev _ _ (re i)
    have b (i : Fin 3) := rev _ _ (rj i)
    have d (i : Fin 3) := rev _ _ (rb i)
    rcases rootSix i with rfl|rfl|rfl|rfl|rfl|rfl <;>
      rcases rootSix k with rfl|rfl|rfl|rfl|rfl|rfl <;>
      simp [rootFrame,frameSign,C.f.ej,C.f.eb,C.f.bj,C.A.alt,re,rb,rj,
        p,u,v,a,b,d,rr _ _ (by decide : (0:Fin 3) ≠ 1),
        rr _ _ (by decide : (0:Fin 3) ≠ 2),rr _ _ (by decide : (1:Fin 3) ≠ 2),
        rr _ _ (by decide : (1:Fin 3) ≠ 0),rr _ _ (by decide : (2:Fin 3) ≠ 0),
        rr _ _ (by decide : (2:Fin 3) ≠ 1)]
  · intro i s hs
    rw [C.A.sym]
    rcases rootSix i with rfl|rfl|rfl|rfl|rfl|rfl <;>
      simp [rootFrame,C.f.se _ hs,C.f.sj _ hs,C.f.sb _ hs,rs _ _ hs]

theorem permRoots (C : Chart V q) (π : Fin 3 ≃ Fin 3) :
    C.A.add (C.r (π 0)) (C.A.add (C.r (π 1)) (C.r (π 2))) = C.A.add C.a C.b := by
  rw [C.sum]
  have cases3 (i : Fin 3) : i = 0 ∨ i = 1 ∨ i = 2 := by omega
  have u := π.injective.ne (by decide : (0:Fin 3) ≠ 1)
  have v := π.injective.ne (by decide : (0:Fin 3) ≠ 2)
  have w := π.injective.ne (by decide : (1:Fin 3) ≠ 2)
  rcases cases3 (π 0) with p|p|p <;> rcases cases3 (π 1) with t|t|t <;>
    rcases cases3 (π 2) with k|k|k <;> simp only [p,t,k] at u v w ⊢ <;> try contradiction
  · rw [C.A.comm (C.r 2) (C.r 1)]
  · rw [interchange]
  · rw [C.A.comm (C.r 2) (C.r 0),interchange]
  · rw [interchange,C.A.comm (C.r 2) (C.r 1)]
  · rw [C.A.comm (C.r 1) (C.r 0),interchange,C.A.comm (C.r 2) (C.r 1)]

theorem matchRoots (C : Chart V q) (D : Chart W q) (f : V → W)
    (fz : f C.A.z = D.A.z) (fi : Set.InjOn f ↑C.S) (ft : ∀ a, a ∈ C.S → f a ∈ D.S)
    (fa : ∀ a b, a ∈ C.S → b ∈ C.S → f (C.A.add a b) = D.A.add (f a) (f b))
    (r : Fin 3 → W) (π : Fin 3 ≃ Fin 3) (hr : ∀ i, D.A.add (D.r (π i)) (r i) ∈ D.S) :
    ∃ F : V ≃ W, (∀ a b, F (C.A.add a b) = D.A.add (F a) (F b)) ∧
      (∀ a, C.g a = D.g (F a)) ∧ (∀ a, a ∈ C.S → F a = f a) ∧
      (∀ i, F (C.r i) = r i) ∧ F C.e = D.e ∧ F C.j = D.j ∧ F C.b = D.b ∧
      D.A.add D.a (F C.a) ∈ D.S := by
  have card : Fintype.card V = Fintype.card W := by
    have := C.size.trans D.size.symm
    omega
  obtain ⟨g₁,ax,ox⟩ := C.rootFrameData C.r (Equiv.refl _)
    (fun i => by change C.A.add (C.r i) (C.r i) ∈ C.S; rw [C.A.double]; exact C.f.zero)
  obtain ⟨g₂,ay,oy⟩ := D.rootFrameData r π hr
  obtain ⟨F,add,quad,old,p⟩ := C.A.extendFrame D.A C.g D.g q C.c.base D.c.base card
    C.S D.S C.f.zero C.f.add C.f.gs D.f.gs f fz fi ft fa (C.rootFrame C.r) (D.rootFrame r)
    (fun i => (g₁ i).trans (g₂ i).symm) ax ay ox oy
  have roots (i : Fin 3) : F (C.r i) = r i := by
    have u : i = 0 ∨ i = 1 ∨ i = 2 := by omega
    rcases u with rfl|rfl|rfl
    · exact p 3
    · exact p 4
    · exact p 5
  have b : F C.b = D.b := p 2
  refine ⟨F,add,quad,old,roots,p 0,p 1,b,?_⟩
  have u := congrArg F C.sum
  simp only [add,b,roots] at u
  have v := D.f.add _ _ (hr 0) (D.f.add _ _ (hr 1) (hr 2))
  rw [mix D.A (D.r (π 1)),mix D.A (D.r (π 0)),D.permRoots,←u,
      D.A.comm (F C.a) D.b,join] at v
  exact v
end Orbit.Chart
end

/-! ## Record -/
section

/-! Common records on an arbitrary naming type.
Only endpoints of actual positive triples must have names. -/
open QB QB.Space
namespace Orbit.Chart
variable {V W I : Type} [Fintype V] [Fintype W] {q : ℤ}

theorem namedTriple (C : Chart V q) (f : I → V)
    (complete : ∀ x y, C.A.Full C.h x y = 1 → ∃ i, f i = y)
    {x y z : V} (h : C.tri x y z) : ∃ i j k, f i = x ∧ f j = y ∧ f k = z := by
  obtain ⟨b,u,v,w,rfl⟩ := h
  have a : C.A.Full C.h x y = 1 := by simp [Full,line,allBit,b,u,v,w]
  have regC := (C.A.reg C.h).2
  obtain ⟨i,hi⟩ := complete y x ((regC.1 y x).trans a)
  obtain ⟨j,hj⟩ := complete x y a
  obtain ⟨k,hk⟩ := complete _ _ ((regC.2.1 x y).trans a)
  exact ⟨i,j,k,hi,hj,hk⟩

/-- A common complete record produces an ambient permutation preserving incidence.
The extension only fills in unnamed points. It need not itself preserve the form. -/
theorem record (C : Chart V q) (D : Chart W q) (L : I → I → I → Prop)
    (f : I → V) (inj : Function.Injective f)
    (complete : ∀ x y, C.A.Full C.h x y = 1 → ∃ i, f i = y)
    (lines : ∀ i j k, L i j k ↔ C.tri (f i) (f j) (f k))
    (g : I → W) (inj' : Function.Injective g)
    (complete' : ∀ x y, D.A.Full D.h x y = 1 → ∃ i, g i = y)
    (lines' : ∀ i j k, L i j k ↔ D.tri (g i) (g j) (g k)) :
    ∃ F : V ≃ W, ∀ x y z, C.tri x y z ↔ D.tri (F x) (F y) (F z) := by
  let R := fun x y => ∃ i, f i = x ∧ g i = y
  have left (x y : V) (z : W) (a : R x z) (b : R y z) : x = y := by
    obtain ⟨i,rfl,hi⟩ := a
    obtain ⟨j,rfl,hj⟩ := b
    exact congrArg f (inj' (hi.trans hj.symm))
  have right (x : V) (y z : W) (a : R x y) (b : R x z) : y = z := by
    obtain ⟨i,hi,rfl⟩ := a
    obtain ⟨j,hj,rfl⟩ := b
    exact congrArg g (inj (hi.trans hj.symm))
  have size : Fintype.card V = Fintype.card W := by
    have := C.size.trans D.size.symm
    omega
  obtain ⟨F,ext⟩ := Orbit.enlarge size R left right
  have matched (i : I) : F (f i) = g i := ext _ _ ⟨i,rfl,rfl⟩
  refine ⟨F,?_⟩
  intro x y z
  constructor
  · intro h
    obtain ⟨i,j,k,rfl,rfl,rfl⟩ := C.namedTriple f complete h
    rw [matched,matched,matched]
    exact (lines' i j k).mp ((lines i j k).mpr h)
  · intro h
    obtain ⟨i,j,k,hi,hj,hk⟩ := D.namedTriple g complete' h
    rw [← F.injective ((matched i).trans hi),← F.injective ((matched j).trans hj),
      ← F.injective ((matched k).trans hk)]
    exact (lines i j k).mp ((lines' i j k).mpr (by rwa [hi,hj,hk]))

end Orbit.Chart
end

/-! ## Align -/
section
open Finset QB QB.Space
open scoped Classical
noncomputable section
namespace Orbit
variable {V W : Type} [Fintype V] [Fintype W] {q : ℤ}
namespace Chart
variable (C : Chart V q)
theorem path {x y z : V} (a : C.A.add x y ∈ C.S) (b : C.A.add y z ∈ C.S) :
    C.A.add x z ∈ C.S := by simpa only [join] using C.f.add _ _ a b
theorem rev {x y : V} (k : C.A.add x y ∈ C.S) : C.A.add y x ∈ C.S := by rwa [C.A.comm]
end Chart
namespace Sketch
variable {C : Chart V q} {D : Chart W q} (L : Sketch C D)
theorem perm : ∃ π : Fin 3 ≃ Fin 3, ∀ i x, C.U x → C.A.add (C.r i) x ∈ C.S →
    D.A.add (D.r (π i)) (L.F x) ∈ D.S := by
  let R := fun i j => ∃ x, C.U x ∧ C.A.add (C.r i) x ∈ C.S ∧
    D.A.add (D.r j) (L.F x) ∈ D.S
  have l (i j k : Fin 3) (a : R i k) (b : R j k) : i = j := by
    obtain ⟨x,hx,s,u⟩ := a
    obtain ⟨y,hy,t,v⟩ := b
    exact C.separate (C.path s (C.path ((L.sheets hx hy).mpr (D.path (D.rev u) v)) (C.rev t)))
  have r (i j k : Fin 3) (a : R i j) (b : R i k) : j = k := by
    obtain ⟨x,hx,s,u⟩ := a
    obtain ⟨y,hy,t,v⟩ := b
    exact D.separate (D.path u (D.path ((L.sheets hx hy).mp (C.path (C.rev s) t)) (D.rev v)))
  obtain ⟨π,w⟩ := enlarge rfl R l r
  refine ⟨π,fun i x hx s => ?_⟩
  obtain ⟨j,v⟩ := (D.sheet _).mp (L.send hx).1
  rwa [w i j ⟨x,hx,s,v⟩]
theorem origins :
    ∃ (r : Fin 3 → W) (π : Fin 3 ≃ Fin 3), (∀ i, D.A.add (D.r (π i)) (r i) ∈ D.S) ∧
      ∀ i x, C.U x → C.A.add (C.r i) x ∈ C.S →
      D.A.add (r i) (L.M (C.A.add (C.r i) x)) = L.F x := by
  obtain ⟨π,w⟩ := L.perm
  have k (i : Fin 3) : ∃ y, D.A.add (D.r (π i)) y ∈ D.S ∧
      ∀ x, C.U x → C.A.add (C.r i) x ∈ C.S →
      D.A.add y (L.M (C.A.add (C.r i) x)) = L.F x := by
    by_cases v : ∃ t, C.U t ∧ C.A.add (C.r i) t ∈ C.S
    · obtain ⟨t,ht,s⟩ := v
      refine ⟨D.A.add (L.F t) (L.M (C.A.add (C.r i) t)),?_,?_⟩
      · rw [←D.A.assoc]
        exact D.f.add _ _ (w _ _ ht s) (L.image s)
      intro x hx u
      have a := L.coherent ht hx (C.path (C.rev s) u)
      have b := L.linear s u
      rw [C.A.comm _ t,join,a] at b
      rw [D.A.assoc,C.A.comm (C.r i) t,←b,D.A.cancel]
    refine ⟨D.r (π i),by rw [D.A.double]; exact D.f.zero,?_⟩
    exact fun x hx u => (v ⟨x,hx,u⟩).elim
  choose r hr using k
  exact ⟨r,π,fun i => (hr i).1,fun i => (hr i).2⟩
theorem realize :
    ∃ F : V ≃ W, (∀ x y, F (C.A.add x y) = D.A.add (F x) (F y)) ∧
    (∀ x, C.g x = D.g (F x)) ∧ F C.e = D.e ∧
    (∀ x, C.O x → D.O (F x)) ∧ (∀ x, C.U x → F x = L.F x) := by
  obtain ⟨r,π,hr,y⟩ := L.origins
  obtain ⟨F,add,g,old,roots,e,j,b,a⟩ := C.matchRoots D L.M
    L.zero L.one (fun _ s => L.image s)
    (fun _ _ s t => L.linear s t) r π hr
  refine ⟨F,add,g,e,?_,?_⟩
  · intro x hx
    obtain ⟨s,hs,k⟩ := (C.f.flat _).mp hx
    have s' : F s ∈ D.S := by rw [old _ hs]; exact L.image hs
    have p : D.O (F C.a) := by simpa only [D.A.cancel] using D.step D.oa a
    have l : D.O (D.A.add (F C.a) D.j) := by
      have v : D.O (D.A.add D.a D.j) :=
        (D.f.flat _).mpr ⟨_,D.f.zero,.inr (.inr (.inl (by rw [D.A.zero])))⟩
      have z := D.step v a
      rwa [D.A.comm D.a D.j,join,D.A.comm] at z
    have u : D.O (D.A.add D.b D.j) :=
      (D.f.flat _).mpr ⟨_,D.f.zero,.inr (.inr (.inr (by rw [D.A.zero])))⟩
    rcases k with rfl|rfl|rfl|rfl
    · rw [add]; exact D.step p s'
    · rw [add,b]; exact D.step D.ob s'
    · rw [add,add,j,←D.A.assoc]; exact D.step l s'
    · rw [add,add,b,j,←D.A.assoc]; exact D.step u s'
  · intro x hx
    obtain ⟨i,t⟩ := (C.sheet _).mp hx.1
    have z := y i x hx t
    rwa [←old _ t,←roots i,←add,C.A.cancel] at z
end Orbit.Sketch
end
end

/-! ## Rigidity -/
section
open Finset QB QB.Space
open scoped Classical
noncomputable section
namespace Orbit
variable {V W : Type} [Fintype V] [Fintype W] {q : ℤ}
def Same (A : Space V) (h : V → ℤ) (B : Space W) (k : W → ℤ) :=
  ∃ F : V ≃ W, (∀ x y, F (A.add x y) = B.add (F x) (F y)) ∧
    (∀ x y, A.b x y = B.b (F x) (F y)) ∧ ∀ x, h x = k (F x)

namespace Chart
variable (C : Chart V q)
theorem selected (x : V) : C.h x = 1 ↔
    C.O x ∨ x = C.e ∨ C.U x ∨ (C.g x = 1 ∧ ¬ C.E x) := by
  constructor
  · intro v
    rcases C.c.base.2.1 x with l|l
    · by_cases t : C.E x
      · have e := (C.A.unit C.e x).resolve_right (fun d => by
          have := C.saturation t d
          omega)
        exact .inr (.inr (.inl ⟨⟨t,e⟩,v⟩))
      exact .inr (.inr (.inr ⟨l,t⟩))
    by_cases t : x = C.e
    · exact .inr (.inl t)
    have w : x ≠ C.A.z := by intro a; rw [a,C.c.base.1] at l; contradiction
    exact .inl ⟨by simp [ins,w,v,l],t⟩
  · rintro (i|rfl|i|⟨g,n⟩)
    · exact (C.bitsO i).1
    · have v := C.c.inserted
      simp [ins] at v
      exact v.2.1
    · exact i.2
    exact (C.hu x).resolve_right (fun h => n (C.deleted (by simp [del,h,g])))
end Chart


theorem Chart.countO (C : Chart V q) : 2*((univ.filter C.O).card : ℤ) = q := by
  have v (x : V) : C.A.ins C.h C.g x = (if C.O x then (1:ℤ) else 0) +
      (if C.e = x then 1 else 0) := by
    by_cases h : C.e = x
    · subst x; simp [Chart.O,C.c.inserted]
    have a : C.A.ins C.h C.g x = 0 ∨ C.A.ins C.h C.g x = 1 := by
      unfold ins; split <;> simp
    rcases a with i|i <;> simp [Chart.O,i,h,Ne.symm h]
  have k := C.c.added
  simp only [v,sum_add_distrib,sum_ite_eq,mem_univ,ite_true,sum_boole] at k
  change 2*((↑(univ.filter C.O).card : ℤ) + 1) = q+2 at k
  omega

theorem ontoPredicate (F : V ≃ W) (P : V → Prop) (Q : W → Prop)
    (incl : ∀ x, P x → Q (F x)) (eq : (univ.filter P).card = (univ.filter Q).card) :
    ∀ x, P x ↔ Q (F x) := by
  have subset : (univ.filter P).image F ⊆ univ.filter Q := by
    intro y h
    obtain ⟨x,hx,rfl⟩ := mem_image.mp h
    exact mem_filter.mpr ⟨mem_univ _,incl _ (mem_filter.mp hx).2⟩
  have a := eq_of_subset_of_card_le subset (by rw [card_image_of_injective _ F.injective,eq])
  intro x
  have k := Finset.ext_iff.mp a (F x)
  simpa using k
theorem sketchRigid {C : Chart V q} {D : Chart W q} (L : Sketch C D) : Same C.A C.h D.A D.h := by
  obtain ⟨F,a,g,e,o,u⟩ := L.realize
  have b (x y : V) : C.A.b x y = D.A.b (F x) (F y) :=
    QB.Space.Witt.pair C.A D.A C.c.base.2.2.1 D.c.base.2.2.1 C.c.base.2.1
      (f := id) (j := F) (fun i j => ⟨_,rfl,a i j⟩) g x y
  refine ⟨F,a,b,?_⟩
  have ord := ontoPredicate F C.O D.O o (by have := C.countO; have := D.countO; omega)
  have sur := ontoPredicate F C.U D.U (fun x h => by rw [u x h]; exact L.send h) (by
    have r := C.survivors
    have t := D.survivors
    rw [sum_boole] at r t
    change 4*((univ.filter C.U).card : ℤ) = q at r
    change 4*((univ.filter D.U).card : ℤ) = q at t
    omega)
  intro x
  have k : C.E x ↔ D.E (F x) := by
    rw [Chart.E,Chart.E,g]
    apply and_congr_right
    intro _
    constructor
    · intro h w hw
      obtain ⟨p,rfl⟩ := F.surjective w
      rw [← b]
      exact h _ ((ord _).mpr hw)
    exact fun h p hp => (b _ _).trans (h _ ((ord _).mp hp))
  have v : C.h x = 1 ↔ D.h (F x) = 1 := by
    rw [C.selected,D.selected,ord,sur,k,g,←e,F.injective.eq_iff]
  rcases C.hu x with i|i <;> rcases D.hu (F x) with j|j <;> omega


theorem rigid {C : Chart V q} {D : Chart W q} (L : Link C D) : Same C.A C.h D.A D.h :=
  sketchRigid L.compress
end Orbit
end
end

/-! ## FromRecord -/
section
open Finset QB QB.Space
open scoped Classical
noncomputable section
namespace Orbit
variable {V W : Type} [Fintype V] [Fintype W] {q : ℤ}

variable {I J N : Type} [Fintype I] [Fintype J] [Fintype N]

def Gives (A : Space V) (h : V → ℤ) (L : N → N → N → Prop) :=
  ∃ f : N → V, Function.Injective f ∧
    (∀ x y, A.Full h x y = 1 → ∃ j, f j = y) ∧
    ∀ i j k, L i j k ↔ A.b (f i) (f j) = -1 ∧ h (f i) = 1 ∧
      h (f j) = 1 ∧ h (f k) = 1 ∧ A.add (f i) (f j) = f k

theorem readCount (A : Space V) (h : V → ℤ) (L : N → N → N → Prop)
    (rec : Gives A h L) : triples (projected L) = triples (A.Full h) := by
  obtain ⟨f,inj,complete,lines⟩ := rec
  have r := (A.reg h).2
  have yes (x y : V) (ne : A.Full h x y ≠ 0) : A.Full h x y = 1 :=
    ((r.2.2 x y).resolve_left ne).1
  have l (i j : N) : projected L i j = A.Full h (f i) (f j) := by
    have eq : (∃ k, L i j k) ↔ A.Full h (f i) (f j) = 1 := by
      constructor
      · rintro ⟨k,hk⟩
        obtain ⟨b,s,t,u,v⟩ := (lines i j k).mp hk
        simp [Full,line,allBit,b,s,t,u,v]
      · intro a
        obtain ⟨k,hk⟩ := complete _ _ ((r.2.1 _ _).trans a)
        refine ⟨k,(lines i j k).mpr ?_⟩
        rw [hk]
        simpa [Full,line,allBit] using a
    unfold projected
    rw [eq]
    rcases r.2.2 (f i) (f j) with v|⟨v,_⟩ <;> simp [v]
  have row (x : V) : (∑ j, A.Full h x (f j)) = ∑ y, A.Full h x y := by
    calc
      _ = ∑ y ∈ univ.image f, A.Full h x y := (sum_image (fun _ _ _ _ t => inj t)).symm
      _ = _ := by
        apply sum_subset (subset_univ _)
        intro y _ absent
        by_contra! ne
        obtain ⟨j,hj⟩ := complete _ _ (yes _ _ ne)
        exact absent (mem_image.mpr ⟨j,mem_univ _,hj⟩)
  have mass : tot (projected L) = tot (A.Full h) := by
    unfold tot
    simp only [l,row]
    rw [sum_comm]
    conv => rhs; rw [sum_comm]
    apply sum_congr rfl
    intro y _
    simpa only [r.1 y] using row y
  rw [triples,triples,mass]

structure Minimum (T : Table I) (m k : ℕ) : Prop where
  big : 16 ≤ (2:ℤ)^m
  step : 2*(k:ℤ) = 2^m+2
  rank : T.Rank (2*m)
  pop : T.profiles.card = Table.limit m + 1
  out : T.space.Beyond T.H ((2:ℤ)^m) k
  equality : 16*triples (T.space.Full T.H) = ((2:ℤ)^m)^3-2*2^m

theorem chartOf (T : Table I) (m k : ℕ) (h : Minimum T m k) :
    ∃ C : Chart T.V ((2:ℤ)^m), C.A = T.space ∧ C.h = T.H := by
  obtain ⟨⟨g,e⟩,c,_⟩ := (T.correction m k h.big h.step h.rank h.pop h.out).2.1.mp h.equality
  obtain ⟨a,b,j,S,f⟩ := T.space.makeFrame T.H g m _ rfl h.big (T.size h.rank) e c
  exact makeChart _ _ _ _ h.big (T.size h.rank) T.hu _ c a b j S f

theorem sameSize (q t : ℤ) (a : 16 ≤ q) (b : 16 ≤ t)
    (w : q^3 - 2*q = t^3 - 2*t) : q = t := by
  have p : 0 < q^2 + q*t + t^2 - 2 := by
    nlinarith [mul_nonneg (show 0 ≤ q by omega) (show 0 ≤ t by omega)]
  have z : (q-t)*(q^2+q*t+t^2-2) = 0 := by linear_combination w
  exact sub_eq_zero.mp ((mul_eq_zero.mp z).resolve_right p.ne')

theorem orbitFromTriples (T : Table I) (U : Table J) (m k n l : ℕ)
    (a : Minimum T m k) (b : Minimum U n l) (L : N → N → N → Prop)
    (t : Gives T.space T.H L) (u : Gives U.space U.H L) :
    (2:ℤ)^m = 2^n ∧ Same T.space T.H U.space U.H := by
  have size := sameSize _ _ a.big b.big (by
    rw [←a.equality,←b.equality,←readCount _ _ L t,←readCount _ _ L u])
  obtain ⟨C,x,y⟩ := chartOf T m k a
  have v := chartOf U n l b
  rw [←size] at v
  obtain ⟨D,x',y'⟩ := v
  refine ⟨size,?_⟩
  rw [←x,←y] at t ⊢
  rw [←x',←y'] at u ⊢
  obtain ⟨f,i,c,r⟩ := t
  obtain ⟨g,j,d,s⟩ := u
  obtain ⟨F,h⟩ := C.record D L f i c r g j d s
  exact rigid (C := C) (D := D) ⟨F,h⟩
end Orbit
end
end

/-! ## Probe -/
section
open QB QB.Space
noncomputable section
namespace Orbit
variable {V W X : Type} {A : Space V} {B : Space W} {D : Space X}
  {h : V → ℤ} {k : W → ℤ} {d : X → ℤ}

theorem Same.refl (A : Space V) (h : V → ℤ) : Same A h A h :=
  ⟨Equiv.refl _,fun _ _ => rfl,fun _ _ => rfl,fun _ => rfl⟩

theorem Same.symm (a : Same A h B k) : Same B k A h := by
  obtain ⟨F,f,g,t⟩ := a
  refine ⟨F.symm,?_,?_,?_⟩
  · intro x y
    apply F.injective
    rw [f]; simp
  · intro x y
    simpa using (g (F.symm x) (F.symm y)).symm
  · intro x
    simpa using (t (F.symm x)).symm

theorem Same.trans (ab : Same A h B k) (bc : Same B k D d) : Same A h D d := by
  obtain ⟨F,f,g,t⟩ := ab
  obtain ⟨G,i,j,l⟩ := bc
  exact ⟨F.trans G,fun x y => (congrArg G (f x y)).trans (i _ _),
    fun x y => (g x y).trans (j _ _),fun x => (t x).trans (l _)⟩

theorem Same.transport {N : Type} {L : N → N → N → Prop}
    (a : Same A h B k) (r : Gives A h L) : Gives B k L := by
  obtain ⟨F,f,g,t⟩ := a
  obtain ⟨p,i,c,l⟩ := r
  refine ⟨F ∘ p,F.injective.comp i,?_,?_⟩
  · intro x y
    obtain ⟨u,rfl⟩ := F.surjective x
    obtain ⟨v,rfl⟩ := F.surjective y
    intro edge
    have v' : A.Full h u v = 1 := by
      unfold Full line at *
      rwa [g,t,t,t,f]
    obtain ⟨j,s⟩ := c _ _ v'
    exact ⟨j,congrArg F s⟩
  · intro x y z
    simp only [Function.comp_apply,l,g,t,←f,F.injective.eq_iff]

def Catalogue := (n : ℕ) → Space (Fin n) → (Fin n → ℤ) → Prop
def orbit (A : Space V) (h : V → ℤ) : Catalogue := fun _ D d => Same A h D d

theorem orbit_eq [Fintype V] : orbit A h = orbit B k ↔ Same A h B k := by
  constructor
  · intro v
    let n := Fintype.card V
    let f := Fintype.equivFin V
    let C : Space (Fin n) :=
      { z := f A.z
        add := fun x y => f (A.add (f.symm x) (f.symm y))
        comm := fun x y => congrArg f (A.comm _ _)
        assoc := fun x y t => by simp [A.assoc]
        zero := fun x => by simp [A.zero]
        cancel := fun x y => by simp [A.cancel]
        b := fun x y => A.b (f.symm x) (f.symm y)
        sym := fun x y => A.sym _ _
        mul := fun x y t => by simp [A.mul]
        alt := fun x => A.alt _
        unit := fun x y => A.unit _ _
        nondeg := fun x hx => by
          obtain ⟨y,p⟩ := A.nondeg (f.symm x) (fun s => hx (by rw [←s]; simp))
          exact ⟨f y,by simpa using p⟩ }
    have w : orbit A h n C (h ∘ f.symm) :=
      ⟨f,by simp [C],by simp [C],by simp⟩
    have u := w
    rw [v] at w
    exact Same.trans u (Same.symm w)
  · intro v
    funext n D d
    exact propext ⟨fun a => v.symm.trans a,fun a => v.trans a⟩

variable {I J N : Type} [Fintype I] [Fintype J] [Fintype N]

theorem completeInvariant (T : Table I) (U : Table J) (m k n l : ℕ)
    (a : Minimum T m k) (b : Minimum U n l) (L : N → N → N → Prop)
    (r : Gives T.space T.H L) :
    Gives U.space U.H L ↔ Same T.space T.H U.space U.H :=
  ⟨fun t => (orbitFromTriples T U m k n l a b L r t).2,fun s => s.transport r⟩

/-- A state may use any table size, rank, or naming. The observation is only a
ternary relation. The target lists all symplectically equivalent presentations. -/
theorem zeroBit {X : Type} (I : X → Type) [∀ x, Fintype (I x)]
    (T : ∀ x, Table (I x)) (m k : X → ℕ) (a : ∀ x, Minimum (T x) (m x) (k x))
    (read : X → N → N → N → Prop) (r : ∀ x, Gives (T x).space (T x).H (read x)) :
    ∃ decode : {l // ∃ x, read x = l} → Catalogue,
      ∀ x, decode ⟨read x,x,rfl⟩ = orbit (T x).space (T x).H := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro x y v
  exact orbit_eq.mpr ((completeInvariant _ _ _ _ _ _ (a x) (a y) _ (r x)).mp (by rw [v]; exact r y))

theorem inhabitedEveryRank (m k : ℕ) (hq : 16 ≤ (2:ℤ)^m) (step : 2*(k:ℤ) = 2^m+2) :
    ∃ I : Type, ∃ _ : Fintype I, ∃ T : Table I, Minimum T m k ∧
    ∃ L : T.V → T.V → T.V → Prop, Gives T.space T.H L := by
  obtain ⟨I,f,T,s,p,o,e⟩ := QB.correctedWitness m k hq step
  exact ⟨I,f,T,⟨hq,step,s,p,o,e⟩,_,id,Function.injective_id,fun _ y _ => ⟨y,rfl⟩,fun _ _ _ => Iff.rfl⟩
end Orbit
end
end

/-! ## Quartet -/
section
open Finset QB QB.Space
open scoped Classical
noncomputable section
namespace Orbit
variable {V W : Type} [Fintype V] [Fintype W] {q : ℤ}
variable {N : Type} [Fintype N]
def Chart.quartets (C : Chart V q) (R : N → N → N → N → Prop) :=
  ∃ f : N → V, Function.Injective f ∧ (∀ x, C.U x ↔ ∃ i, f i = x) ∧
    ∀ i j k l, R i j k l ↔ C.repeatPair (f i) (f j) (f k) (f l)

theorem Chart.quartetSize (C : Chart V q) (R : N → N → N → N → Prop) (r : C.quartets R) :
    4*(Fintype.card N : ℤ) = q := by
  obtain ⟨f,inj,hit,_⟩ := r
  have v := C.survivors
  rw [sum_boole] at v
  change 4*((univ.filter C.U).card : ℤ) = q at v
  have c : univ.filter C.U = univ.image f := by ext; simp [hit]
  rwa [c,card_image_of_injective _ inj,card_univ] at v

theorem quartetRigid {t : ℤ} (C : Chart V q) (D : Chart W t) (R : N → N → N → N → Prop)
    (r : C.quartets R) (s : D.quartets R) : Same C.A C.h D.A D.h := by
  have eq := (C.quartetSize R r).symm.trans (D.quartetSize R s)
  subst t
  obtain ⟨f,i,v,l⟩ := r
  obtain ⟨g,j,w,k⟩ := s
  have card : Fintype.card V = Fintype.card W := by have := C.size.trans D.size.symm; omega
  let P := fun x y => ∃ u, f u = x ∧ g u = y
  have a (x y : V) (z : W) (p : P x z) (h : P y z) : x = y := by
    obtain ⟨u,rfl,b⟩ := p
    obtain ⟨t,rfl,c⟩ := h
    exact congrArg f (j (b.trans c.symm))
  have b (x : V) (y z : W) (p : P x y) (h : P x z) : y = z := by
    obtain ⟨u,b,rfl⟩ := p
    obtain ⟨t,c,rfl⟩ := h
    exact congrArg g (i (b.trans c.symm))
  obtain ⟨F,e⟩ := enlarge card P a b
  have m : ∀ u, F (f u) = g u := fun u => e _ _ ⟨u,rfl,rfl⟩
  apply sketchRigid (C := C) (D := D)
  refine ⟨F,?_,?_⟩
  · intro x
    simp only [v,w,←m,F.injective.eq_iff]
  · intro x y z t hx hy hz ht
    obtain ⟨u,rfl⟩ := (v x).mp hx
    obtain ⟨o,rfl⟩ := (v y).mp hy
    obtain ⟨p,rfl⟩ := (v z).mp hz
    obtain ⟨d,rfl⟩ := (v t).mp ht
    rw [m,m,m,m,←l,←k]

theorem quartetZero {X : Type} (V : X → Type) [∀ x, Fintype (V x)] (q : X → ℤ)
    (C : ∀ x, Chart (V x) (q x)) (read : X → N → N → N → N → Prop)
    (r : ∀ x, (C x).quartets (read x)) :
    ∃ decode : {l // ∃ x, read x = l} → Catalogue,
      ∀ x, decode ⟨read x,x,rfl⟩ = orbit (C x).A (C x).h := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro x y v
  exact orbit_eq.mpr (quartetRigid _ _ _ (r x) (by rw [v]; exact r y))

def Chart.high (C : Chart V q) (p : V) :=
  q+2 < deg (C.A.Full C.h) p ∧ ∃ x, deg (C.A.Full C.h) p < deg (C.A.Full C.h) x

theorem Chart.high_iff (C : Chart V q) (p : V) : C.high p ↔ C.O p := by
  have h := (C.A.exceptional C.h C.g q C.big C.size C.hu C.e C.c).2
  rw [Chart.high,Chart.O,C.A.insertionFromDegree C.h C.g q C.big C.size C.hu C.c.base
    C.c.added C.c.removed C.c.noRepeat C.c.noInternal]
  apply and_congr_right
  intro _
  refine ⟨?_,fun n => ⟨C.e,h p n⟩⟩
  rintro ⟨x,v⟩ rfl
  exact lt_asymm v (h x (fun e => by rw [e] at v; omega))

def Chart.seen (C : Chart V q) (x : V) := ∀ p, C.high p → ∃ z, C.tri p x z

theorem Chart.extract (C : Chart V q) :
    C.quartets (fun (x y z w : {x // C.seen x}) => ∃ p r a b, C.high p ∧ C.high r ∧
      C.tri p x a ∧ C.tri r y a ∧ C.tri p z b ∧ C.tri r w b) := by
  refine ⟨Subtype.val,Subtype.val_injective,?_,?_⟩
  · intro x
    rw [C.visible]
    simp [Chart.seen,C.high_iff,Chart.all]
  · intro i j k l
    simp only [C.high_iff,Chart.repeatPair]
end Orbit
end
end

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms QB.Space.frLeft
#print axioms QB.Space.frOrdinary
#print axioms QB.Space.frShift
#print axioms QB.Space.frGauss
#print axioms QB.Space.frDense
#print axioms QB.Space.frThree
#print axioms QB.Space.frParity
#print axioms QB.Space.frHit
#print axioms QB.Space.frHalf
#print axioms QB.Space.frFlip
#print axioms QB.Space.frCard
#print axioms QB.Space.makeFrame
#print axioms QB.Space.restrictedTwist
#print axioms QB.Space.pairRestriction
#print axioms QB.Space.signalClosed
#print axioms QB.Space.signalProject
#print axioms QB.Space.signalCount
#print axioms QB.Space.signalResidual
#print axioms QB.Space.plane
#print axioms Orbit.makeChart
#print axioms Orbit.leftB
#print axioms Orbit.interchange
#print axioms Orbit.inject
#print axioms Orbit.mix
#print axioms Orbit.join
#print axioms Orbit.Chart.oa
#print axioms Orbit.Chart.ob
#print axioms Orbit.Chart.bitsO
#print axioms Orbit.Chart.step
#print axioms Orbit.Chart.diff
#print axioms Orbit.Chart.sheet
#print axioms Orbit.Chart.root
#print axioms Orbit.Chart.slide
#print axioms Orbit.Chart.separate
#print axioms Orbit.Chart.baseCard
#print axioms Orbit.Chart.deleted
#print axioms Orbit.Chart.jstep
#print axioms Orbit.Chart.opp
#print axioms Orbit.Chart.mass
#print axioms Orbit.Chart.saturation
#print axioms Orbit.Chart.survivors
#print axioms Orbit.Chart.dense
#print axioms Orbit.Chart.partner
#print axioms Orbit.Chart.visible
#print axioms Orbit.Chart.parallel
#print axioms Orbit.Link.degree
#print axioms Orbit.Link.exceptional
#print axioms Orbit.Link.ordinary
#print axioms Orbit.Link.send
#print axioms Orbit.Link.matchPair
#print axioms Orbit.Link.coherent
#print axioms Orbit.Link.action
#print axioms Orbit.Link.linear
#print axioms Orbit.Link.one
#print axioms Orbit.Chart.corner
#print axioms Orbit.Chart.readPair
#print axioms Orbit.Link.repeatSend
#print axioms Orbit.Sketch.send
#print axioms Orbit.Sketch.law
#print axioms Orbit.Sketch.sheets
#print axioms Orbit.Sketch.coherent
#print axioms Orbit.Sketch.witness
#print axioms Orbit.Sketch.image
#print axioms Orbit.Sketch.zero
#print axioms Orbit.Sketch.one
#print axioms Orbit.Sketch.linear
#print axioms Orbit.enlarge
#print axioms QB.Space.Witt.pair
#print axioms QB.Space.Witt.filterSum
#print axioms QB.Space.Witt.testSupport
#print axioms QB.Space.Witt.moment
#print axioms QB.Space.Witt.matchOutside
#print axioms QB.Space.Witt.extendInj
#print axioms QB.Space.Witt.extendSum
#print axioms QB.Space.Witt.full
#print axioms QB.Space.witt
#print axioms QB.Space.Witt.basis
#print axioms QB.Space.Witt.dualIndices
#print axioms QB.Space.Witt.dual
#print axioms QB.Space.extendFrame
#print axioms Orbit.Chart.rootSix
#print axioms Orbit.Chart.rootFrameData
#print axioms Orbit.Chart.permRoots
#print axioms Orbit.Chart.matchRoots
#print axioms Orbit.Chart.namedTriple
#print axioms Orbit.Chart.record
#print axioms Orbit.Chart.path
#print axioms Orbit.Chart.rev
#print axioms Orbit.Sketch.perm
#print axioms Orbit.Sketch.origins
#print axioms Orbit.Sketch.realize
#print axioms Orbit.Chart.selected
#print axioms Orbit.Chart.countO
#print axioms Orbit.ontoPredicate
#print axioms Orbit.sketchRigid
#print axioms Orbit.rigid
#print axioms Orbit.readCount
#print axioms Orbit.chartOf
#print axioms Orbit.sameSize
#print axioms Orbit.orbitFromTriples
#print axioms Orbit.Same.refl
#print axioms Orbit.Same.symm
#print axioms Orbit.Same.trans
#print axioms Orbit.Same.transport
#print axioms Orbit.orbit_eq
#print axioms Orbit.completeInvariant
#print axioms Orbit.zeroBit
#print axioms Orbit.inhabitedEveryRank
#print axioms Orbit.Chart.quartetSize
#print axioms Orbit.quartetRigid
#print axioms Orbit.quartetZero
#print axioms Orbit.Chart.high_iff
#print axioms Orbit.Chart.extract
