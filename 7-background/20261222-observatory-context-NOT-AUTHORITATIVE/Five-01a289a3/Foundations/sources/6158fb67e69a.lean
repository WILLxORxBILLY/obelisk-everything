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
end MuBound
end
set_option autoImplicit false
noncomputable section
namespace MuCases
open MuBound Otherness.Return Twisted Module Residual
variable {V W : Type} [AddCommGroup V] [Module F V] (D : Base V)

/-- The singleton realization already satisfies all positive equations. -/
theorem ordinary {x y : V} (p : Flat D x y) :
    Law D (id : V → V) ∧ Generated (id : V → V) ∧
    ∀ a : V, ¬ ∃ b, Mate id a b := by
  refine ⟨fun _ _ _ => rfl,?_,fun _ ⟨_,h,n⟩ => n h⟩
  intro P h k a
  by_cases z : a = 0
  · rw [z,← double x]
    exact k _ _ (h x p.1) (h x p.1)
  exact h a z

def sectionOf (q : V → F) (x : V) := (x,1+q x)
def Polar (q : V → F) := ∀ x y, q (x+y) = q x + q y + D.B x y
variable {q : V → F} (pol : Polar D q)
include pol
theorem sectionLaw : Law D (sectionOf q) := by
  intro x y h
  apply Prod.ext
  · rfl
  change 1+q (x+y) = 1+q x + (1+q y)
  rw [pol,h]
  ac_rfl

theorem sectionDefect {x y : V} (p : Flat D x y) :
    sectionOf q x + sectionOf q y + sectionOf q (x+y) = (0,1) := by
  apply Prod.ext
  · exact double (x+y)
  change 1+q x + (1+q y) + (1+q (x+y)) = 1
  rw [pol,p.2.2.2,add_zero,add_add_add_comm (1:F) (q x),double,zero_add,
    add_left_comm,double,add_zero]

theorem doubled {x y : V} (p : Flat D x y) :
    Generated (sectionOf q) ∧ ∀ a : V × F, ∃! b, Mate Prod.fst a b := by
  have gen : Generated (sectionOf q) := by
    intro P h k
    have r : P (0,1) := by
      rw [← sectionDefect D pol p]
      exact k _ _ (k _ _ (h x p.1) (h y p.2.1)) (h _ p.2.2.1)
    have z : P (0,0) := by
      have t := k _ _ r r
      rwa [double] at t
    rintro ⟨u,s⟩
    by_cases n : u = 0
    · subst u
      rcases binary s with a|a
      · rwa [a]
      rwa [a]
    have either : s = 1+q u ∨ s = 1+q u+1 :=
      (by decide +kernel : ∀ i j : F, i = 1+j ∨ i = 1+j+1) _ _
    rcases either with e|e
    · rw [e]; exact h u n
    rw [e]
    have t := k _ _ (h u n) r
    simpa [sectionOf] using t
  refine ⟨gen,fun a => (uniqueMate D _ Prod.fst (sectionLaw D pol) gen
    (fun _ _ => rfl) (fun _ _ => rfl) p a).mpr ?_⟩
  rw [sectionDefect D pol p,double]
  exact fun e => one_ne_zero (congrArg Prod.snd e)

omit pol in
theorem bothModels [FiniteDimensional F V] {x y : V} (p : Flat D x y) :
    (Law D (id : V → V) ∧ Generated (id : V → V) ∧ ∀ a : V, ¬ ∃ b, Mate id a b) ∧
    ∃ g : V → V × F, Law D g ∧ Generated g ∧ (∀ v, (g v).1 = v) ∧
      (∀ a : V × F, ∃! b, Mate Prod.fst a b) ∧ g x+g y+g (x+y) ≠ g x+g x := by
  obtain ⟨q,b⟩ := refinement_exists D.B D.alt
  have l : Polar D q := b
  obtain ⟨h,k⟩ := doubled D l p
  refine ⟨ordinary D p,sectionOf q,sectionLaw D l,h,fun _ => rfl,k,?_⟩
  rw [sectionDefect D l p,double]
  exact fun e => one_ne_zero (congrArg Prod.snd e)

omit pol in
theorem conservative [FiniteDimensional F V] [AddSemigroup W] (f : V → W) (π : W → V)
    (law : Law D f) (gen : Generated f) (proj : ∀ x, x ≠ 0 → π (f x)=x)
    (add : ∀ a b, π (a+b)=π a+π b) {x y : V} (p : Flat D x y)
    (reflects : ∀ g : V → V × F, Law D g →
      f x+f y+f (x+y) = f x+f x → g x+g y+g (x+y) = g x+g x) :
    ∀ a, ∃! b, Mate π a b := by
  obtain ⟨g,h,_,_,_,n⟩ := (bothModels D p).2
  exact fun a => (uniqueMate D f π law gen proj add p a).mpr (fun e => n (reflects g h e))

omit pol in
theorem modelRepair {R : Type} (read : Bool → R) : Rec read id ↔ read true ≠ read false := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun h k => (by decide : true ≠ false) (h true false k)
  intro n a b k
  cases a <;> cases b
  · rfl
  · exact (n k.symm).elim
  · exact (n k).elim
  · rfl

omit pol in
theorem binaryCost (k : ℕ) :
    (∃ read : (Fin k → F) → Fin k → F, Rec read id) ∧
    ∀ n : ℕ, ∀ read : (Fin k → F) → Fin n → F, Rec read id → k ≤ n := by
  constructor
  · refine ⟨id,?_⟩
    rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
    exact fun _ _ h => h
  intro n read h
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres] at h
  have a := Fintype.card_le_of_injective read (fun _ _ e => h _ _ e)
  simp only [Fintype.card_fun,Fintype.card_fin,show Fintype.card F = 2 from ZMod.card 2] at a
  exact (Nat.pow_le_pow_iff_right (by decide : 1 < (2:ℕ))).mp a

end MuCases
end
set_option autoImplicit false
noncomputable section
namespace MuModels
open Otherness.Return Twisted Residual
variable {V : Type} [AddCommGroup V] [Module F V]
variable (B : V →ₗ[F] V →ₗ[F] F)
variable {n : ℕ}

abbrev Pt (V : Type) [Zero V] (n : ℕ) := {x : V // x ≠ 0} × ZMod n

def Tri (a b c : Pt V n) :=
  B a.1 b.1 = 1 ∧ a.1.val+b.1.val = c.1.val ∧ a.2+b.2+c.2 = 0

def see (a : Pt V n) (b : Pt V n) := ∃ c, Tri B a b c
def Mate (a b : Pt V n) := see B a = see B b ∧ a ≠ b

theorem source (x y z : {x : V // x ≠ 0}) :
    Tri B (x,(0 : ZMod n)) (y,0) (z,0) ↔ B x y = 1 ∧ x.val+y.val = z.val := by
  simp [Tri]

theorem swap (sym : ∀ a b, B a b = B b a) {a b c : Pt V n} (p : Tri B a b c) :
    Tri B b a c := by
  obtain ⟨h,e,k⟩ := p
  exact ⟨(sym _ _).trans h,(add_comm _ _).trans e,by rw [add_comm b.2 a.2,k]⟩

theorem swapLast (alt : ∀ a, B a a = 0) {a b c : Pt V n} (p : Tri B a b c) :
    Tri B a c b := by
  obtain ⟨h,e,k⟩ := p
  refine ⟨?_,?_,?_⟩
  · rw [← e,map_add,alt,zero_add,h]
  · rw [← e,← add_assoc,double,zero_add]
  · rw [add_right_comm,k]

theorem exactThird (alt : ∀ a, B a a = 0) (a b : Pt V n) (p : B a.1 b.1 = 1) :
    ∃! c, Tri B a b c := by
  have nz : a.1.val+b.1.val ≠ 0 := by
    intro h
    rw [sum_zero.mp h,alt] at p
    exact zero_ne_one p
  refine ⟨(⟨_,nz⟩,-(a.2+b.2)),⟨p,rfl,add_neg_cancel _⟩,?_⟩
  intro c k
  exact Prod.ext (Subtype.ext k.2.1.symm) (eq_neg_of_add_eq_zero_right k.2.2)

theorem visible (alt : ∀ a, B a a = 0) (a b : Pt V n) :
    see B a b ↔ B a.1 b.1 = 1 :=
  ⟨fun ⟨_,h⟩ => h.1,fun p => (exactThird B alt a b p).exists⟩

variable (alt : ∀ a, B a a = 0) (nd : ∀ x, (∀ y, B x y = 0) → x = 0)
include alt nd in
theorem rows (a b : Pt V n) : see B a = see B b ↔ a.1 = b.1 := by
  constructor
  · intro e
    apply Subtype.ext
    apply sum_zero.mp
    apply nd
    intro y
    by_cases z : y = 0
    · rw [z,map_zero]
    let c : Pt V n := (⟨y,z⟩,0)
    have k : B a.1 y = 1 ↔ B b.1 y = 1 :=
      (visible B alt a c).symm.trans ((iff_of_eq (congrFun e c)).trans (visible B alt b c))
    rw [map_add,LinearMap.add_apply]
    rcases binary (B a.1 y) with h|h
    · have f := (binary (B b.1 y)).resolve_right (fun u => zero_ne_one (h.symm.trans (k.mpr u)))
      rw [h,f,double]
    rw [h,k.mp h,double]
  intro h
  funext c
  exact propext ((visible B alt a c).trans (by rw [h]; exact (visible B alt b c).symm))

include alt nd in
theorem mateIff (a b : Pt V n) :
    Mate B a b ↔ a.1 = b.1 ∧ a.2 ≠ b.2 := by
  rw [Mate,rows B alt nd]
  exact ⟨fun h => ⟨h.1,fun e => h.2 (Prod.ext h.1 e)⟩,
    fun h => ⟨h.1,fun e => h.2 (congrArg Prod.snd e)⟩⟩

include alt nd in
theorem fibreCard [NeZero n] (a : Pt V n) :
    Fintype.card (ZMod n) = n ∧ Nonempty ({b : Pt V n // see B b = see B a} ≃ ZMod n) := by
  refine ⟨ZMod.card n,⟨⟨fun b => b.val.2,fun i => ⟨(a.1,i),(rows B alt nd _ _).mpr rfl⟩,?_,?_⟩⟩⟩
  · intro b
    exact Subtype.ext (Prod.ext ((rows B alt nd _ _).mp b.property).symm rfl)
  intro i
  rfl

theorem twoMate : ∀ i : ZMod 2, i ≠ i+1 ∧ ∀ j, i ≠ j → j = i+1 := by decide +kernel

include alt nd in
theorem exactlyOne [NeZero n] (a : Pt V n) : (∃! b, Mate B a b) ↔ n = 2 := by
  constructor
  · rintro ⟨b,h,u⟩
    obtain ⟨e,k⟩ := (mateIff B alt nd a b).mp h
    let f : Bool → ZMod n := fun i => if i then b.2 else a.2
    have inj : Function.Injective f := by
      intro i j
      cases i <;> cases j <;> simp [f,k,Ne.symm k]
    have sur : Function.Surjective f := by
      intro t
      by_cases z : a.2 = t
      · exact ⟨false,z⟩
      have eq := u (a.1,t) ((mateIff B alt nd _ _).mpr ⟨rfl,z⟩)
      exact ⟨true,congrArg Prod.snd eq.symm⟩
    have sz := Fintype.card_congr (Equiv.ofBijective f ⟨inj,sur⟩)
    rw [ZMod.card,Fintype.card_bool] at sz
    exact sz.symm
  intro h
  subst n
  have k := twoMate a.2
  refine ⟨(a.1,a.2+1),(mateIff B alt nd _ _).mpr ⟨rfl,k.1⟩,?_⟩
  intro b p
  obtain ⟨e,f⟩ := (mateIff B alt nd _ _).mp p
  exact Prod.ext e.symm (k.2 _ f)

def rev (a : Pt V n) : Pt V n := (a.1,-a.2)

omit [Module F V] in
theorem reverseInvolution : Function.Involutive (rev (V := V) (n := n)) := by
  intro a
  simp [rev]

theorem reverseTri (a b c : Pt V n) : Tri B (rev a) (rev b) (rev c) ↔ Tri B a b c := by
  simp only [Tri,rev,← neg_add,neg_eq_zero]

include alt nd in
theorem noNatural (x : {x : V // x ≠ 0}) (g : Pt V 3 → Pt V 3)
    (equiv : ∀ a, g (rev a) = rev (g a)) : ¬ Mate B (x,0) (g (x,0)) := by
  intro p
  have k := equiv (x,0)
  rw [show rev (x,(0 : ZMod 3)) = (x,0) by simp [rev]] at k
  have t : (g (x,0)).2 = -(g (x,0)).2 := congrArg Prod.snd k
  have z := (by decide +kernel : ∀ i : ZMod 3, i = -i → i = 0) _ t
  exact ((mateIff B alt nd _ _).mp p).2 z.symm

include alt nd in
theorem decoder {R : Type} (read : Pt V n → R) :
    Rec (fun a => (see B a, read a)) id ↔
      ∀ x : {x : V // x ≠ 0}, Function.Injective (fun i : ZMod n => read (x,i)) := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h x i j e
    exact congrArg Prod.snd (h (x,i) (x,j) (Prod.ext ((rows B alt nd _ _).mpr rfl) e))
  rintro h ⟨x,i⟩ ⟨y,j⟩ e
  have p : x = y := (rows B alt nd _ _).mp (congrArg Prod.fst e)
  subst y
  exact Prod.ext rfl (h x (congrArg Prod.snd e))

/-- Preservation of positive triples by the point rule is an extra law. -/
def Acts (a : Pt V n) (g : Pt V n → Pt V n) :=
  (∀ b, B a.1 b.1 = 0 → g b = b) ∧
  (∀ b, B a.1 b.1 = 1 → Tri B a b (g b)) ∧
  ∀ b c d, Tri B b c d → Tri B (g b) (g c) (g d)

theorem exponent (ax : ∀ a, B a a = 0) (x y : {x : V // x ≠ 0}) (p : B x y = 1)
    (t : ZMod n) (g : Pt V n → Pt V n) (h : Acts B (x,t) g) : t+t = 0 := by
  let a : Pt V n := (x,0)
  let b : Pt V n := (y,0)
  obtain ⟨c,q,_⟩ := exactThird B ax a b p
  have e : c.2 = 0 := by
    have z : (0:ZMod n)+0+c.2 = 0 := q.2.2
    simpa using z
  have r : B x c.1 = 1 := (swapLast B ax q).1
  have u : t+0+(g b).2 = 0 := (h.2.1 b p).2.2
  have v : t+c.2+(g c).2 = 0 := (h.2.1 c r).2.2
  rw [add_zero] at u
  rw [e,add_zero] at v
  have d := (h.2.2 a b c q).2.2
  rw [h.1 a (ax x),eq_neg_of_add_eq_zero_right u,eq_neg_of_add_eq_zero_right v] at d
  change 0 + -t + -t = 0 at d
  rwa [zero_add,← neg_add,neg_eq_zero] at d


variable {H : Type} [AddCommGroup H] [Module F H]
def BinTri (a b c : V × H) := B a.1 b.1 = 1 ∧ a+b = c

theorem productTurn (ax : ∀ v, B v v = 0) (a : V × H) :
    ∃ f : Aut (V × H), Function.Involutive f ∧
      (∀ u, f u = u + B u.1 a.1 • a) ∧
      (∀ u v z, BinTri B (f u) (f v) (f z) ↔ BinTri B u v z) ∧
      (∀ u, u.1 ≠ 0 → (f u).1 ≠ 0) := by
  let M : Form (V × H) := B.compl₁₂ (LinearMap.fst F V H) (LinearMap.fst F V H)
  have h : M.IsAlt := fun v => ax v.1
  refine ⟨T h a,fun u => congrArg (fun g : Aut (V × H) => g u) (T_sq h a),
    fun _ => rfl,?_,?_⟩
  · intro u v z
    have iso : B (T h a u).1 (T h a v).1 = B u.1 v.1 := T_iso h a u v
    rw [BinTri,BinTri,iso,← map_add,(T h a).injective.eq_iff]
  intro u n
  have q : (T h a u).1 = u.1 + B u.1 a.1 • a.1 := rfl
  rw [q]
  rcases binary (B u.1 a.1) with k|k
  · rwa [k,zero_smul,add_zero]
  rw [k,one_smul]
  intro z
  rw [sum_zero.mp z,ax] at k
  exact zero_ne_one k

def cycleFour (a : V × (F × F)) := (a.1,(a.2.2,a.2.1+a.2.2))

theorem cycleLaw (u v z : V × (F × F)) :
    BinTri B (cycleFour u) (cycleFour v) (cycleFour z) ↔ BinTri B u v z := by
  have inv (a : V × (F × F)) : cycleFour (cycleFour (cycleFour a)) = a := by
    simp only [cycleFour,add_left_comm a.2.2 a.2.1,double,add_zero]
    rw [add_assoc,add_left_comm a.2.1 a.2.2,double,add_zero]
  have inj : Function.Injective (cycleFour (V := V)) :=
    Function.LeftInverse.injective (g := fun t => cycleFour (cycleFour t)) inv
  have add : cycleFour (u+v) = cycleFour u + cycleFour v := by
    simp [cycleFour,add_add_add_comm]
  rw [BinTri,BinTri,← add,inj.eq_iff]
  rfl

omit [AddCommGroup V] [Module F V] in
theorem cycleFixed (a : V × (F × F)) : cycleFour a = a ↔ a.2 = 0 := by
  rcases a with ⟨x,i,j⟩
  change (x,(j,i+j)) = (x,(i,j)) ↔ (i,j) = 0
  simp only [Prod.mk.injEq,true_and]
  exact (by decide +kernel : ∀ s t : F, (t = s ∧ s+t = t) ↔ (s,t) = 0) i j

end MuModels
end
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms MuBound.partner
#print axioms MuBound.both
#print axioms MuBound.separate
#print axioms MuBound.bridge
#print axioms MuBound.reverse
#print axioms MuBound.edgeComm
#print axioms MuBound.edgeUnit
#print axioms MuBound.edgeSquare
#print axioms MuBound.commonSquare
#print axioms MuBound.genComm
#print axioms MuBound.comm
#print axioms MuBound.identity
#print axioms MuBound.square
#print axioms MuBound.cancel
#print axioms MuBound.edgeEqual
#print axioms MuBound.commonEnd
#print axioms MuBound.through
#print axioms MuBound.uniform
#print axioms MuBound.reducePair
#print axioms MuBound.combine
#print axioms MuBound.bound
#print axioms MuBound.fibres
#print axioms MuBound.uniqueMate
#print axioms MuBound.repair
#print axioms MuBound.noRepair
#print axioms MuBound.oneBit
#print axioms MuCases.ordinary
#print axioms MuCases.sectionLaw
#print axioms MuCases.sectionDefect
#print axioms MuCases.doubled
#print axioms MuCases.bothModels
#print axioms MuCases.conservative
#print axioms MuCases.modelRepair
#print axioms MuCases.binaryCost
#print axioms MuModels.source
#print axioms MuModels.swap
#print axioms MuModels.swapLast
#print axioms MuModels.exactThird
#print axioms MuModels.visible
#print axioms MuModels.rows
#print axioms MuModels.mateIff
#print axioms MuModels.fibreCard
#print axioms MuModels.twoMate
#print axioms MuModels.exactlyOne
#print axioms MuModels.reverseInvolution
#print axioms MuModels.reverseTri
#print axioms MuModels.noNatural
#print axioms MuModels.decoder
#print axioms MuModels.exponent
#print axioms MuModels.productTurn
#print axioms MuModels.cycleLaw
#print axioms MuModels.cycleFixed
