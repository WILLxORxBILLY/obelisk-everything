import Selector
namespace Exterior
set_option autoImplicit false
open Launch
variable {P X I K Y E : Type}

/-- Each row is one actual operation occurrence. Duplicate a unary argument.
Include two projection rows per required physical split. -/
structure Diagram (P X I K Y : Type) where
  start : X → P
  read : X → Nat → Bool
  key : I → K
  left : I → P
  right : I → P
  target : I → P
  tie : P → P → Prop
  want : P → Y

variable (D : Diagram P X I K Y)

def transfer (R : P → P → Prop) : Prop :=
  ∀ i j, D.key i = D.key j → R (D.left i) (D.left j) →
    R (D.right i) (D.right j) → R (D.target i) (D.target j)

def kernel (c : P → E) (p q : P) := c p = c q

def OK (permit : X → E → Prop) (hardware : (K → E → E → E) → (E → Y) → Prop)
    (load : Plan E) (op : K → E → E → E) (emit : E → Y) (c : P → E) :=
  hardware op emit ∧
  (∀ x, permit x (run (D.read x) load) ∧ c (D.start x) = run (D.read x) load) ∧
  (∀ p q, D.tie p q → c p = c q) ∧
  (∀ i, op (D.key i) (c (D.left i)) (c (D.right i)) = c (D.target i)) ∧
  ∀ p, emit (c p) = D.want p

/-- Several occurrences of one semantic history may use different codes. -/
structure Law (R : P → E → Prop) (op : K → E → E → E) (emit : E → Y) : Prop where
  live : ∀ p, ∃ e, R p e
  single : ∀ p e f, R p e → R p f → e = f
  aliases : ∀ p q, D.tie p q → ∀ e, R p e → R q e
  row : ∀ i e f, R (D.left i) e → R (D.right i) f → R (D.target i) (op (D.key i) e f)
  answer : ∀ p e, R p e → emit e = D.want p

theorem joint (permit : X → E → Prop) (hardware : (K → E → E → E) → (E → Y) → Prop) :
    (∃ t op out c, OK D permit hardware t op out c) ↔
    ∃ op out R, hardware op out ∧ Law D R op out ∧
      ¬ Obstruction D.read (fun x e => permit x e ∧ R (D.start x) e) := by
  constructor
  · rintro ⟨t,op,out,c,h,i,l,s,g⟩
    refine ⟨op,out,fun p e => c p = e,h,⟨fun p => ⟨_,rfl⟩,
      fun _ _ _ a b => a.symm.trans b,fun p q a e b => (l p q a).symm.trans b,?_,?_⟩,
      (finite_selector ..).mp ⟨t,fun x _ => i x⟩⟩
    · rintro j _ _ rfl rfl
      exact (s j).symm
    · rintro p _ rfl
      exact g p
  · rintro ⟨op,out,R,h,b,n⟩
    obtain ⟨t,init⟩ := (finite_selector ..).mpr n
    let c (p : P) := Classical.choose (b.live p)
    have hc (p : P) : R p (c p) := Classical.choose_spec (b.live p)
    exact ⟨t,op,out,c,h,
      fun x => ⟨(init x trivial).1,b.single _ _ _ (hc _) (init x trivial).2⟩,
      fun p q k => b.single _ _ _ (b.aliases _ _ k _ (hc p)) (hc q),
      fun j => b.single _ _ _ (b.row j _ _ (hc _) (hc _)) (hc _),
      fun p => b.answer _ _ (hc p)⟩

structure Closed (J : Nat) (R : P → P → Prop) : Prop where
  eq : Equivalence R
  initial : ∀ x y, (∀ i, i < J → D.read x i = D.read y i) → R (D.start x) (D.start y)
  ties : ∀ x y, D.tie x y → R x y
  rows : transfer D R

def forced (J : Nat) (p q : P) := ∀ R, Closed D J R → R p q

theorem least (J : Nat) : Closed D J (forced D J) := by
  refine ⟨⟨fun p R h => h.eq.refl p,?_,?_⟩,?_,?_,?_⟩
  · intro p q a R h
    exact h.eq.symm (a R h)
  · intro p q t a b R h
    exact h.eq.trans (a R h) (b R h)
  · exact fun x y e R h => h.initial x y e
  · exact fun x y e R h => h.ties x y e
  · exact fun i j k a b R h => h.rows i j k (a R h) (b R h)

theorem necessary {permit : X → E → Prop} {hardware : (K → E → E → E) → (E → Y) → Prop}
    {t : Plan E} {op : K → E → E → E} {out : E → Y} {c : P → E}
    (h : OK D permit hardware t op out c) : Closed D (bound t) (kernel c) := by
  obtain ⟨_,s,a,o,_⟩ := h
  refine ⟨⟨fun _ => rfl,fun e => Eq.symm e,fun e f => Eq.trans e f⟩,?_,a,?_⟩
  · intro x y i
    exact (s x).2.trans ((finiteUse _ _ t i).trans (s y).2.symm)
  · intro i j k e f
    unfold kernel at *
    rw [←o i, ←o j,k,e,f]

theorem factor {A B C : Type} [Nonempty C] (f : A → B) (g : A → C)
    (h : ∀ x y, f x = f y → g x = g y) : ∃ t : B → C, ∀ x, t (f x) = g x := by
  classical
  have z (b : B) : ∃ c, ∀ x, f x = b → c = g x := by
    by_cases a : ∃ x, f x = b
    · obtain ⟨x,e⟩ := a
      exact ⟨g x, fun y i => h x y (e.trans i.symm)⟩
    · exact ⟨Classical.choice inferInstance,fun x e => False.elim (a ⟨x,e⟩)⟩
  exact ⟨fun b => Classical.choose (z b),fun x => Classical.choose_spec (z (f x)) x rfl⟩

def free (c : P → E) := ∃ t op out, OK D (fun _ _ => True) (fun _ _ => True) t op out c

theorem capacity [Nonempty Y] [Nonempty E] (c : P → E) :
    free D c ↔ (∃ J, Closed D J (kernel c)) ∧ ∀ p q, c p = c q → D.want p = D.want q := by
  constructor
  · rintro ⟨t,op,out,h⟩
    exact ⟨⟨bound t,necessary D h⟩,fun p q k =>
      (h.2.2.2.2 p).symm.trans ((congrArg out k).trans (h.2.2.2.2 q))⟩
  · rintro ⟨⟨J,H⟩,ans⟩
    obtain ⟨out,obs⟩ := factor c D.want ans
    obtain ⟨op,hop⟩ := factor (fun i => (D.key i,c (D.left i),c (D.right i)))
      (fun i => c (D.target i)) (by
        intro i j e
        simp only [Prod.mk.injEq] at e
        exact H.rows _ _ e.1 e.2.1 e.2.2)
    have fit : Fits D.read (fun x e => c (D.start x) = e) (fun _ => True) := by
      rw [finite_selector]
      rintro ⟨p,bad⟩
      obtain ⟨x,hx,_⟩ := bad (Classical.choice inferInstance) J
      obtain ⟨y,hy,n⟩ := bad (c (D.start x)) J
      exact n (H.initial y x fun i b => (hy i b).trans (hx i b).symm)
    obtain ⟨t,init⟩ := fit
    exact ⟨t,fun k e f => op (k,e,f),out,trivial,fun x => ⟨trivial,init x trivial⟩,
      H.ties,hop,obs⟩

theorem saturation [Nonempty Y] :
    (∃ (E : Type) (c : P → E), free D c) ↔
      ∃ J, ∀ p q, forced D J p q → D.want p = D.want q := by
  constructor
  · rintro ⟨E,c,t,op,out,h⟩
    refine ⟨bound t,fun p q e => ?_⟩
    have k : c p = c q := e _ (necessary D h)
    exact (h.2.2.2.2 p).symm.trans ((congrArg out k).trans (h.2.2.2.2 q))
  · rintro ⟨J,g⟩
    have e := (least D J).eq
    have same : kernel (forced D J) = forced D J := by
      funext p q
      apply propext
      constructor
      · intro h
        change forced D J p = forced D J q at h
        rw [h]; exact e.refl q
      · intro h
        funext z
        exact propext ⟨e.trans (e.symm h),e.trans h⟩
    refine ⟨P → Prop,forced D J,(capacity D _).mpr ⟨⟨J,by rw [same]; exact least D J⟩,?_⟩⟩
    change ∀ p q, kernel (forced D J) p q → _
    rw [same]
    exact g
end Exterior
#print axioms Exterior.joint
#print axioms Exterior.least
#print axioms Exterior.necessary
#print axioms Exterior.factor
#print axioms Exterior.capacity
#print axioms Exterior.saturation
