import Transport
set_option autoImplicit false
noncomputable section
namespace MuBound
open Otherness.Return Twisted Module
variable {V W : Type} [AddCommGroup V] [Module F V]

structure Base (V : Type) [AddCommGroup V] [Module F V] where
  B : Form V
  alt : B.IsAlt
  nd : ∀ x, (∀ y, B x y = 0) → x = 0

variable (D : Base V)
theorem partner (x : V) (nx : x ≠ 0) : ∃ y, D.B x y = 1 := by
  by_contra h
  exact nx (D.nd x (fun y => (binary _).resolve_right (fun e => h ⟨y,e⟩)))

theorem both (x y : V) (nx : x ≠ 0) (ny : y ≠ 0) :
    ∃ u, D.B x u = 1 ∧ D.B y u = 1 := by
  obtain ⟨a,ha⟩ := partner D x nx
  obtain ⟨b,hb⟩ := partner D y ny
  rcases binary (D.B y a) with u|u
  · rcases binary (D.B x b) with v|v
    · exact ⟨a+b,by rw [map_add,ha,v,add_zero],by rw [map_add,u,hb,zero_add]⟩
    exact ⟨b,v,hb⟩
  exact ⟨a,ha,u⟩

def Flat (x y : V) := x ≠ 0 ∧ y ≠ 0 ∧ x+y ≠ 0 ∧ D.B x y = 0

theorem separate (x y : V) (h : Flat D x y) :
    ∃ u, D.B x u = 0 ∧ D.B y u = 1 := by
  obtain ⟨u,p,q⟩ := both D y (x+y) h.2.1 h.2.2.1
  rw [map_add,LinearMap.add_apply,p] at q
  exact ⟨u,add_eq_right.mp q,p⟩

theorem bridge {x y z : V} (p : Flat D x y) (q : Flat D x z) :
    ∃ w, D.B x w = 0 ∧ D.B y w = 1 ∧ D.B z w = 1 := by
  obtain ⟨u,xu,yu⟩ := separate D x y p
  obtain ⟨v,xv,zv⟩ := separate D x z q
  rcases binary (D.B z u) with h|h
  · rcases binary (D.B y v) with e|e
    · exact ⟨u+v,by rw [map_add,xu,xv,zero_add],by rw [map_add,yu,e,add_zero],
        by rw [map_add,h,zv,zero_add]⟩
    exact ⟨v,xv,e,zv⟩
  exact ⟨u,xu,yu,h⟩

theorem reverse {x y : V} (h : Flat D x y) : Flat D y x :=
  ⟨h.2.1,h.1,by rw [add_comm]; exact h.2.2.1,(symm D.alt _ _).trans h.2.2.2⟩

/-- All points are obtained from nonzero generator images by the supplied operation. -/
def Generated [Add W] (f : V → W) :=
  ∀ P : W → Prop, (∀ x, x ≠ 0 → P (f x)) → (∀ a b, P a → P b → P (a+b)) → ∀ a, P a

def Law [Add W] (f : V → W) := ∀ x y, D.B x y = 1 → f (x+y) = f x + f y

section Semigroup
variable [AddSemigroup W] (f : V → W) (law : Law D f)
include law

theorem edgeComm {x y : V} (p : D.B x y = 1) : f x + f y = f y + f x := by
  rw [← law x y p,← law y x ((symm D.alt _ _).trans p),add_comm x y]

theorem edgeUnit {x y : V} (p : D.B x y = 1) : f x + f x + f y = f y := by
  rw [add_assoc,← law x y p,← law x (x+y) (by rw [map_add,D.alt.self_eq_zero,zero_add,p]),
    ← add_assoc x,double,zero_add]

theorem edgeSquare {x y : V} (p : D.B x y = 1) : f x + f x = f y + f y := by
  have q := (symm D.alt _ _).trans p
  calc
    _ = f x + (f y + f y + f x) := by rw [edgeUnit D f law q]
    _ = f x + (f y + (f y + f x)) := by rw [add_assoc (f y)]
    _ = f x + (f y + (f x + f y)) := by rw [edgeComm D f law q]
    _ = f x + (f x + f y + f y) := by rw [← add_assoc (f y),edgeComm D f law q]
    _ = f y + f y := by rw [← add_assoc,← add_assoc,edgeUnit D f law p]

theorem commonSquare {x y : V} (nx : x ≠ 0) (ny : y ≠ 0) : f x + f x = f y + f y := by
  obtain ⟨u,p,q⟩ := both D x y nx ny
  exact (edgeSquare D f law p).trans (edgeSquare D f law q).symm

theorem genComm {x y : V} (nx : x ≠ 0) (ny : y ≠ 0) : f x + f y = f y + f x := by
  rcases binary (D.B x y) with h|h
  · obtain ⟨z,p,q⟩ := both D x y nx ny
    have k : f y = f z + f (y+z) := by
      rw [← law z (y+z) (by rw [map_add,D.alt.self_eq_zero,add_zero,symm D.alt z y,q]),
        add_left_comm z,double,add_zero]
    have j : D.B x (y+z) = 1 := by rw [map_add,h,zero_add,p]
    rw [k,← add_assoc,edgeComm D f law p,add_assoc,edgeComm D f law j,← add_assoc]
  exact edgeComm D f law h

theorem comm (gen : Generated f) (a b : W) : a+b = b+a := by
  have k (u v w : W) (p : u+w=w+u) (q : v+w=w+v) : u+v+w=w+(u+v) := by
    rw [add_assoc,q,← add_assoc,p,add_assoc]
  refine gen (fun t => t+b=b+t) ?_ (fun u v p q => k u v b p q) a
  intro x nx
  exact (gen (fun t => t+f x=f x+t) (fun y ny => genComm D f law ny nx)
    (fun u v p q => k u v _ p q) b).symm

theorem identity (gen : Generated f) (o : V) (no : o ≠ 0) (a : W) :
    f o + f o + a = a := by
  refine gen (fun t => f o+f o+t=t) ?_ ?_ a
  · intro x nx
    obtain ⟨z,p⟩ := partner D x nx
    have nz := (edge_nonzero D.alt p).2.1
    rw [commonSquare D f law no nz,edgeUnit D f law ((symm D.alt z x).trans p)]
  intro u v p _
  rw [← add_assoc,p]

theorem square (gen : Generated f) (o : V) (no : o ≠ 0) (a : W) :
    a+a = f o+f o := by
  refine gen (fun t => t+t=f o+f o) (fun _ n => commonSquare D f law n no) ?_ a
  intro u v p q
  rw [add_assoc,← add_assoc v u v,comm D f law gen v u,add_assoc u v v,← add_assoc u u,p,
    identity D f law gen o no,q]
end Semigroup

section Uniform
variable [AddCommSemigroup W] (f : V → W)
def defect (x y : V) := f x + f y + f (x+y)
variable (law : Law D f) (e : W) (unit : ∀ w, e+w = w) (sq : ∀ w, w+w=e)

theorem cancel (a b : W) (h : a+b=e) (u : ∀ w, e+w=w) (k : ∀ w, w+w=e) : a=b := by
  calc
    a = (a+b)+b := by rw [add_assoc,k,add_comm a e,u]
    _ = b := by rw [h,u]

include law unit sq
theorem edgeEqual {x y z : V} (p : D.B x y = 0) (q : D.B x z = 0)
    (k : D.B y z = 1) : defect f x y = defect f x z := by
  have g : D.B (x+y) (x+z) = 1 := by
    rw [map_add D.B,LinearMap.add_apply,map_add,map_add,D.alt.self_eq_zero,q,
      symm D.alt y x,p,k,zero_add,zero_add,zero_add]
  have h := law (x+y) (x+z) g
  rw [add_add_add_comm x y x z,double,zero_add,law y z k] at h
  apply cancel e _ _ _ unit sq
  calc
    _ = (f x+f x)+((f y+f z)+(f (x+y)+f (x+z))) := by unfold defect; ac_rfl
    _ = e := by rw [← h,sq,sq,sq]

theorem commonEnd {x y z : V} (p : Flat D x y) (q : Flat D x z) :
    defect f x y = defect f x z := by
  obtain ⟨w,a,b,c⟩ := bridge D p q
  exact (edgeEqual D f law e unit sq p.2.2.2 a b).trans (edgeEqual D f law e unit sq q.2.2.2 a c).symm

theorem through {x y z w : V} (p : Flat D x y) (q : Flat D z w) (h : D.B x z = 0) :
    defect f x y = defect f z w := by
  by_cases t : x+z = 0
  · have := sum_zero.mp t
    subst z
    exact commonEnd D f law e unit sq p q
  have k : Flat D x z := ⟨p.1,q.1,t,h⟩
  refine (commonEnd D f law e unit sq p k).trans (Eq.trans ?_
    (commonEnd D f law e unit sq (reverse D k) q))
  rw [defect,defect,add_comm x z,add_comm (f x)]

theorem uniform {x y z w : V} (p : Flat D x y) (q : Flat D z w) :
    defect f x y = defect f z w := by
  rcases binary (D.B x z) with t|t
  · exact through D f law e unit sq p q t
  have a : ∃ v, Flat D x v ∧ D.B v z = 0 := by
    rcases binary (D.B y z) with h|h
    · exact ⟨y,p,h⟩
    refine ⟨x+y,⟨p.1,p.2.2.1,?_,?_⟩,?_⟩
    · rw [← add_assoc,double,zero_add]; exact p.2.1
    · rw [map_add,D.alt.self_eq_zero,p.2.2.2,zero_add]
    rw [map_add,LinearMap.add_apply,t,h,double]
  obtain ⟨v,k,b⟩ := a
  exact (through D f law e unit sq p (reverse D k) k.2.2.2).trans
    (through D f law e unit sq (reverse D k) q b)

theorem reducePair (zero : f 0 = e) {o t : V} (p : Flat D o t) (x y : V) :
    f x+f y=f (x+y) ∨ f x+f y=f (x+y)+defect f o t := by
  by_cases a : x=0
  · left; rw [a,zero,unit,zero_add]
  by_cases b : y=0
  · left; rw [b,zero,add_comm,unit,add_zero]
  by_cases c : x+y=0
  · left; rw [c,zero,sum_zero.mp c,sq]
  rcases binary (D.B x y) with h|h
  · right
    rw [uniform D f law e unit sq p (show Flat D x y from ⟨a,b,c,h⟩),
      defect,add_comm (f (x+y)),add_assoc,sq,add_comm _ e,unit]
  exact .inl (law x y h).symm

def Covers (r a u : W) := a=u ∨ a=u+r

omit law in
theorem combine (r a b u v w : W) (p : Covers r a u) (q : Covers r b v)
    (k : Covers r (u+v) w) : Covers r (a+b) w := by
  have flip (c : W) (h : Covers r c w) : Covers r (c+r) w := by
    rcases h with h|h
    · exact .inr (by rw [h])
    exact .inl (by rw [h,add_assoc,sq,add_comm,unit])
  rcases p with p|p <;> rcases q with q|q <;> rw [p,q]
  · exact k
  · rw [← add_assoc]; exact flip _ k
  · rw [add_right_comm]; exact flip _ k
  rw [add_add_add_comm,sq,add_comm,unit]; exact k

theorem bound (zero : f 0=e) (gen : Generated f) (π : W → V)
    (proj : ∀ x, π (f x)=x) (add : ∀ a b, π (a+b)=π a+π b)
    {o t : V} (p : Flat D o t) (a : W) :
    Covers (defect f o t) a (f (π a)) := by
  refine gen (fun w => Covers (defect f o t) w (f (π w))) ?_ ?_ a
  · intro x _
    exact .inl (by rw [proj])
  intro u v hu hv
  rw [add]
  exact combine e unit sq _ _ _ _ _ _ hu hv (reducePair D f law e unit sq zero p _ _)
end Uniform

section Result
variable [AddSemigroup W] (f : V → W) (π : W → V)

def Mate (w u : W) := π w = π u ∧ w ≠ u

/-- No identity or inverse in W, no value prescribed at the unused zero label. -/
theorem fibres (law : Law D f) (gen : Generated f)
    (proj : ∀ x, x ≠ 0 → π (f x)=x) (add : ∀ a b, π (a+b)=π a+π b)
    {o t : V} (p : Flat D o t) (a b : W) :
    π a = π b ↔ a=b ∨ a=b+(f o+f t+f (o+t)) := by
  classical
  let _ : AddCommSemigroup W := { ‹AddSemigroup W› with add_comm := comm D f law gen }
  let e := f o+f o
  let r := f o+f t+f (o+t)
  let g := fun x => if x = 0 then e else f x
  have gx (x : V) (h : x ≠ 0) : g x = f x := ite_eq_right h
  have gz : g 0 = e := ite_eq_left rfl
  have gg : Generated g := by
    intro P h k
    exact gen P (fun x n => by rw [← gx x n]; exact h x n) k
  have gl : Law D g := by
    intro x y z
    obtain ⟨nx,ny,nxy⟩ := edge_nonzero D.alt z
    rw [gx x nx,gx y ny,gx _ (fun k => nxy (sum_zero.mp k)),law x y z]
  have gp (x : V) : π (g x)=x := by
    by_cases n : x = 0
    · rw [n,gz,show e=f o+f o from rfl,add,double]
    rw [gx x n,proj x n]
  have ge := identity D f law gen o p.1
  have gs := square D f law gen o p.1
  have k (w : W) : Covers r w (g (π w)) := by
    have h := bound D g gl e ge gs gz gg π gp add p w
    rw [defect,gx _ p.1,gx _ p.2.1,gx _ p.2.2.1] at h
    exact h
  have pr : π r = 0 := by
    unfold r
    rw [add,add,proj o p.1,proj t p.2.1,proj _ p.2.2.1,double]
  change π a = π b ↔ a=b ∨ a=b+r
  constructor
  · intro q
    have h := k a
    rw [q] at h
    rcases h with u|u <;> rcases k b with v|v <;> rw [v,u]
    · exact .inl rfl
    · right; rw [add_assoc,gs,add_comm _ (f o+f o),ge]
    · exact .inr rfl
    exact .inl rfl
  rintro (h|h)
  · rw [h]
  rw [h,add,pr,add_zero]

variable (law : Law D f) (gen : Generated f)
    (proj : ∀ x, x ≠ 0 → π (f x)=x) (add : ∀ a b, π (a+b)=π a+π b)
    {o t : V} (p : Flat D o t)
include law gen proj add p

theorem uniqueMate (w : W) :
    (∃! u, Mate π w u) ↔ f o+f t+f (o+t) ≠ f o+f o := by
  let r := f o+f t+f (o+t)
  have k (a b : W) : π a = π b ↔ a=b ∨ a=b+r := fibres D f π law gen proj add p a b
  have z : w+(f o+f o) = w := by rw [comm D f law gen,identity D f law gen o p.1]
  constructor
  · rintro ⟨a,⟨q,n⟩,_⟩ h
    have d := ((k a w).mp q.symm).resolve_left (Ne.symm n)
    exact n (d.trans ((congrArg (w+·) h).trans z)).symm
  intro h
  have nz : w ≠ w+r := by
    intro e
    have j := congrArg (w+·) e
    change w+w = w+(w+r) at j
    rw [← add_assoc,square D f law gen o p.1,identity D f law gen o p.1] at j
    exact h j.symm
  refine ⟨w+r,⟨((k _ _).mpr (.inr rfl)).symm,nz⟩,?_⟩
  exact fun u m => ((k u w).mp m.1.symm).resolve_left (Ne.symm m.2)

theorem repair {R : Type} (read : W → R) :
    Residual.Rec (fun w => (π w,read w)) id ↔
      ∀ b, read (b+(f o+f t+f (o+t))) = read b → b+(f o+f t+f (o+t)) = b := by
  rw [Residual.Rec,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun h b z => h _ b (Prod.ext ((fibres D f π law gen proj add p _ b).mpr (.inr rfl)) z)
  intro h a b k
  rcases (fibres D f π law gen proj add p a b).mp (congrArg Prod.fst k) with u|u
  · exact u
  rw [u] at k ⊢
  exact h b (congrArg Prod.snd k)

theorem noRepair :
    Residual.Rec π id ↔ f o+f t+f (o+t) = f o+f o := by
  rw [Residual.Rec,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h
    by_contra n
    obtain ⟨u,⟨q,k⟩,_⟩ := (uniqueMate D f π law gen proj add p (f o)).mpr n
    exact k (h _ _ q)
  intro h a b q
  rcases (fibres D f π law gen proj add p a b).mp q with u|u
  · exact u
  rw [h,comm D f law gen b,identity D f law gen o p.1] at u
  exact u

theorem oneBit : ∃ read : W → Bool, Residual.Rec (fun w => (π w,read w)) id := by
  classical
  let s := fun x => if x=0 then f o+f o else f x
  have sec (x : V) : π (s x) = x := by
    by_cases h : x=0
    · simp only [s,h,ite_eq_left,add,double]
    simp only [s,ite_eq_right h,proj x h]
  let read := fun w => decide (w = s (π w))
  refine ⟨read,?_⟩
  rw [Residual.Rec,Obelisk.recovery_iff_constant_on_fibres]
  intro a b eq
  have u : π a = π b := congrArg Prod.fst eq
  have v : decide (a = s (π a)) = decide (b = s (π b)) := congrArg Prod.snd eq
  rw [u] at v
  have k := fibres D f π law gen proj add p
  rcases (k a (s (π b))).mp (u.trans (sec _).symm) with x|x
  · exact x.trans (of_decide_eq_true (v.symm.trans (decide_eq_true x))).symm
  rcases (k b (s (π b))).mp (sec _).symm with y|y
  · exact (of_decide_eq_true (v.trans (decide_eq_true y))).trans y.symm
  exact x.trans y.symm
end Result
