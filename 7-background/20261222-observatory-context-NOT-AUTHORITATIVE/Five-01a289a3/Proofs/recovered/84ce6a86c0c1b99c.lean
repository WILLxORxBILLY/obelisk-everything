import FlipFrame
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
#print axioms Obelisk.recovery_iff_constant_on_fibres
