import Incidence
set_option autoImplicit false
noncomputable section
namespace Transport
open Otherness.Return Twisted Px PxKernel Incidence Residual Module
variable {V E R : Type} [AddCommGroup V] [Module F V] [AddCommGroup E] [Module F E]
variable (D : Model V E)

def step (a : E) := T D.altE a
def row (a : E) (b : perp D) := D.Ω a b
def same (g h : E → E) := ∀ u ∈ perp D, g u = h u
def Local (a : E) (g : E → E) :=
  (∀ u ∈ perp D, D.Ω u a = 0 → g u = u) ∧
  ∀ u ∈ perp D, ∀ v ∈ perp D, D.Ω u v = 1 → Tri D (g u) (g v) (g (u+v))

theorem rows {a b : E} (ha : a ∈ perp D) (hb : b ∈ perp D) :
    row D a = row D b ↔ a = b ∨ a = b+D.r := by
  constructor
  · intro e
    have h : central D (a+b) := by
      apply (D.radicalLine _ ((perp D).add_mem ha hb)).mp
      intro w hw
      have q : D.Ω a w = D.Ω b w := congrFun e ⟨w,hw⟩
      rw [map_add,LinearMap.add_apply,q,double]
    rcases h with z|z
    · exact .inl (sum_zero.mp z)
    exact .inr (by rw [← z,add_left_comm,double,add_zero])
  rintro (rfl|rfl)
  · rfl
  funext w
  simp [row,LinearMap.add_apply,symm D.altE D.r w.val,
    show D.Ω w.val D.r = 0 from w.property]

theorem closed {a u : E} (ha : a ∈ perp D) (hu : u ∈ perp D) :
    step D a u ∈ perp D := (perp D).add_mem hu ((perp D).smul_mem _ ha)

theorem invol (a : E) : Function.Involutive (step D a) := by
  intro u
  exact congrArg (fun g : Aut E => g u) (T_sq D.altE a)

theorem automorphism (a u v z : E) :
    Tri D (step D a u) (step D a v) (step D a z) ↔ Tri D u v z := by
  rw [Tri,Tri,← map_add,(step D a).injective.eq_iff]
  exact and_congr (iff_of_eq (congrArg (fun b => b = 1) (T_iso D.altE a u v))) Iff.rfl

/-- Only one implication about triangles, with no inverse or linearity of g. -/
theorem stepLocal (a : E) : Local D a (step D a) := by
  constructor
  · intro u _ h
    rw [step,T_apply,h,zero_smul,add_zero]
  exact fun u _ v _ h => (automorphism D a u v _).mpr ⟨h,rfl⟩

/-- The graph is definable from the exact pointed incidence relation alone. -/
theorem pointed (a u v : E) :
    step D a u = v ↔ Tri D u a v ∨ ((¬ ∃ c, Tri D u a c) ∧ v = u) := by
  rw [step,T_apply]
  rcases binary (D.Ω u a) with q|q
  · simp [Tri,q,eq_comm]
  simp [Tri,q]

theorem natural (g : E → E) (a u : E)
    (pres : ∀ v, Tri D (g u) (g a) (g v) ↔ Tri D u a v)
    (sur : ∀ c, Tri D (g u) (g a) c → ∃ v, c = g v) :
    step D (g a) (g u) = g (step D a u) := by
  rw [pointed]
  rcases (pointed D a u _).mp rfl with h|⟨n,e⟩
  · exact .inl ((pres _).mpr h)
  refine .inr ⟨?_,congrArg g e⟩
  rintro ⟨c,h⟩
  obtain ⟨v,rfl⟩ := sur _ h
  exact n ⟨_,(pres _).mp h⟩

theorem along {a : E} {g : E → E} (h : Local D a g) {p q : E}
    (hp : p ∈ perp D) (hq : q ∈ perp D)
    (pa : D.Ω p a = 1) (qa : D.Ω q a = 1) (pq : D.Ω p q = 1) :
    g p + p = g q + q := by
  have z := (h.2 p hp q hq pq).2
  rw [h.1 _ ((perp D).add_mem hp hq) (by rw [map_add,LinearMap.add_apply,pa,qa,double])] at z
  apply sum_zero.mp
  rw [add_add_add_comm,z,double]

theorem constantJump {a : E} (ha : a ∈ perp D) {g : E → E} (h : Local D a g)
    {p q : E} (hp : p ∈ perp D) (hq : q ∈ perp D)
    (pa : D.Ω p a = 1) (qa : D.Ω q a = 1) : g p+p = g q+q := by
  rcases binary (D.Ω p q) with z|z
  · have hu := (perp D).add_mem hp ha
    have ua : D.Ω (p+a) a = 1 := by rw [map_add,LinearMap.add_apply,D.altE.self_eq_zero,add_zero,pa]
    have pu : D.Ω p (p+a) = 1 := by rw [map_add,D.altE.self_eq_zero,zero_add,pa]
    have qu : D.Ω q (p+a) = 1 := by rw [map_add,symm D.altE q p,z,zero_add,qa]
    exact (along D h hp hu pa ua pu).trans (along D h hq hu qa ua qu).symm
  exact along D h hp hq pa qa z

theorem determined {a : E} (ha : a ∈ perp D) {g : E → E} (h : Local D a g)
    {p : E} (hp : p ∈ perp D) (pa : D.Ω p a = 1) :
    ∀ u ∈ perp D, g u = u + D.Ω u a • (g p+p) := by
  intro u hu
  rcases binary (D.Ω u a) with z|z
  · rw [z,zero_smul,add_zero,h.1 _ hu z]
  rw [z,one_smul,← constantJump D ha h hu hp z pa,add_left_comm,double,add_zero]

theorem two {a : E} (ha : a ∈ perp D) {g : E → E} (h : Local D a g)
    {p : E} (hp : p ∈ perp D) (pa : D.Ω p a = 1)
    (gp : g p ∈ perp D) (lift : row D (g p) = row D (p+a)) :
    same D g (step D a) ∨ same D g (step D (a+D.r)) := by
  have f := determined D ha h hp pa
  rcases (rows D gp ((perp D).add_mem hp ha)).mp lift with z|z
  · left
    intro u hu
    rw [f _ hu,z,add_comm p a,add_assoc a,double,add_zero,step,T_apply]
  right
  intro u hu
  rw [f _ hu,z,add_assoc p,add_comm p (a+D.r),add_assoc (a+D.r),double,add_zero,
    step,T_apply,map_add,show D.Ω u D.r = 0 from hu,add_zero]

theorem matesLocal (a : E) : Local D a (step D (a+D.r)) := by
  refine ⟨?_,(stepLocal D _).2⟩
  intro u hu h
  exact (stepLocal D _).1 _ hu (by rw [map_add,h,show D.Ω u D.r = 0 from hu,add_zero])

theorem projected (a u : E) (ha : a ∈ perp D) (hu : u ∈ perp D) :
    row D (step D (a+D.r) u) = row D (step D a u) := by
  have hr : D.r ∈ perp D := D.altE.self_eq_zero _
  apply (rows D (closed D ((perp D).add_mem ha hr) hu) (closed D ha hu)).mpr
  rw [step,step,T_apply,T_apply,map_add,show D.Ω u D.r = 0 from hu,add_zero]
  rcases binary (D.Ω u a) with z|z
  · left; rw [z,zero_smul,zero_smul]
  right; rw [z,one_smul,one_smul,add_assoc]

def exchange (a u : E) := u + D.Ω u a • D.r

theorem product (a u : E) (ha : a ∈ perp D) (hu : u ∈ perp D) :
    step D (a+D.r) (step D a u) = exchange D a u := by
  have h : D.Ω (step D a u) (a+D.r) = D.Ω u a := by
    have hr : D.Ω a D.r = 0 := ha
    have ur : D.Ω u D.r = 0 := hu
    simp [step,T_apply,LinearMap.add_apply,LinearMap.smul_apply,D.altE.self_eq_zero,hr,ur]
  change step D a u + D.Ω (step D a u) (a+D.r) • (a+D.r) = _
  rw [h,step,T_apply,smul_add,← add_assoc,add_assoc u,double,add_zero]
  rfl

theorem reverse (a u : E) (ha : a ∈ perp D) (hu : u ∈ perp D) :
    step D a (step D (a+D.r) u) = exchange D a u := by
  have h := product D (a+D.r) u ((perp D).add_mem ha (show D.r ∈ perp D from D.altE.self_eq_zero _)) hu
  rwa [add_assoc,double,add_zero,exchange,map_add,show D.Ω u D.r = 0 from hu,add_zero] at h

theorem exchangeLocal (a : E) (ha : a ∈ perp D) : Local D a (exchange D a) := by
  constructor
  · intro u _ q
    rw [exchange,q,zero_smul,add_zero]
  intro u hu v hv p
  rw [← product D a _ ha hu,← product D a _ ha hv,← product D a _ ha ((perp D).add_mem hu hv),
    automorphism,automorphism]
  exact ⟨p,rfl⟩

/-- A local forward map has the same displacement on the active half.
Its displacement is orthogonal to every silent vector. -/
theorem silent {a p : E} (ha : a ∈ perp D) (hp : p ∈ perp D) (pa : D.Ω p a = 1)
    {g : E → E} (h : Local D a g) (v : E) (hv : v ∈ perp D) (va : D.Ω v a = 0) :
    D.Ω (g p+p) v = 0 := by
  have t (u : E) (hu : u ∈ perp D) (ua : D.Ω u a = 0) (pu : D.Ω p u = 1) :
      D.Ω (g p+p) u = 0 := by
    have k := (h.2 _ hp _ hu pu).1
    rw [h.1 u hu ua] at k
    rw [map_add,LinearMap.add_apply,k,pu,double]
  rcases binary (D.Ω p v) with z|z
  · have k := t (v+a) ((perp D).add_mem hv ha)
      (by rw [map_add,LinearMap.add_apply,va,D.altE.self_eq_zero,add_zero])
      (by rw [map_add,z,zero_add,pa])
    rwa [map_add (D.Ω (g p+p)),t a ha (D.altE.self_eq_zero _) pa,add_zero] at k
  exact t _ hv va z

theorem four {a p : E} (ha : a ∈ perp D) (hp : p ∈ perp D) (pa : D.Ω p a = 1)
    {g : E → E} (h : Local D a g) (gp : g p ∈ perp D) :
    same D g id ∨ same D g (exchange D a) ∨ same D g (step D a) ∨ same D g (step D (a+D.r)) := by
  let d := g p + p
  have hd := (perp D).add_mem gp hp
  have rad : central D (d + D.Ω d p • a) := by
    apply (D.radicalLine _ ((perp D).add_mem hd ((perp D).smul_mem _ ha))).mp
    intro v hv
    have k := silent D ha hp pa h (v + D.Ω v a • p)
      ((perp D).add_mem hv ((perp D).smul_mem _ hp))
      (by rw [map_add,LinearMap.add_apply,map_smul,LinearMap.smul_apply,pa,smul_eq_mul,mul_one,double])
    change D.Ω d (v + D.Ω v a • p) = 0 at k
    rw [map_add (D.Ω d),map_smul,smul_eq_mul,mul_comm] at k
    rw [map_add,LinearMap.add_apply,map_smul,LinearMap.smul_apply,smul_eq_mul,symm D.altE a v]
    exact k
  have f := determined D ha h hp pa
  rcases binary (D.Ω d p) with z|z
  · rw [z,zero_smul,add_zero] at rad
    rcases rad with r|r
    · left
      intro u hu
      rw [f _ hu,show g p+p = 0 from r,smul_zero,add_zero]
      rfl
    exact .inr (.inl (fun u hu => by rw [f _ hu,show g p+p = D.r from r]; rfl))
  rw [z,one_smul] at rad
  right; right
  apply two D ha h hp pa gp
  apply (rows D gp ((perp D).add_mem hp ha)).mpr
  rcases rad with k|k
  · left
    rw [← sum_zero]
    rwa [← add_assoc]
  right
  rw [← sum_zero,← add_assoc,← add_assoc,show g p+p+a = D.r from k,double]

theorem axisWitness {a : E} (p : Seed D a) :
    ∃ w, D.Ω a (D.j w) = 1 := by
  have n : ¬ ∀ x, D.Ω a (D.j x) = 0 := fun h => p.2 ((radTest D a p.1).mp h)
  obtain ⟨w,h⟩ := not_forall.mp n
  exact ⟨w,(binary _).resolve_left h⟩

/-- No local constraints on g are needed for the stabilizer obstruction.
The shears act trivially on the visible row space. -/
theorem noNatural {a : E} (p : Seed D a) (g : E → E)
    (projects : ∀ u ∈ perp D, row D (g u) = row D (step D a u)) :
    ¬ ∀ w u, u ∈ perp D → g (shear D w u) = shear D w (g u) := by
  obtain ⟨w,h⟩ := axisWitness D p
  have t : D.Ω (g (D.j w)) (D.j w) = 1 := by
    have q : D.Ω (g (D.j w)) (D.j w) = D.Ω (step D a (D.j w)) (D.j w) :=
      congrFun (projects _ (D.jr w)) ⟨_,D.jr w⟩
    rw [q,step,T_apply,symm D.altE (D.j w) a,h,one_smul,map_add,LinearMap.add_apply,
      D.altE.self_eq_zero,zero_add,h]
  intro nat
  have e := nat w (D.j w) (D.jr w)
  rw [shear,D.altE.self_eq_zero,zero_smul,add_zero,shear,t,one_smul] at e
  exact D.rn (add_eq_left.mp e.symm)

theorem blindAxis (w : V) (a : E) (ha : a ∈ perp D) :
    row D (shear D w a) = row D a := by
  apply (rows D (Incidence.inside D w a ha) ha).mpr
  rcases binary (D.Ω a (D.j w)) with h|h
  · exact .inl (by rw [shear,h,zero_smul,add_zero])
  exact .inr (by rw [shear,h,one_smul])

def choice (a : E) (i : F) (u : perp D) := step D (a+i • D.r) u

theorem diff {a u : E} (hu : u ∈ perp D) (p : D.Ω u a = 1) :
    step D a u ≠ step D (a+D.r) u := by
  rw [step,step,T_apply,T_apply,map_add,p,show D.Ω u D.r = 0 from hu,add_zero,one_smul,one_smul]
  exact fun h => D.rn (add_eq_left.mp (add_left_cancel h).symm)

theorem repair {a : E} (p : Seed D a) (read : F → R) :
    Rec read (choice D a) ↔ read 0 ≠ read 1 := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h e
    obtain ⟨w,k⟩ := axisWitness D p
    have eq := congrFun (h 0 1 e) ⟨_,D.jr w⟩
    simp only [choice,zero_smul,one_smul,add_zero] at eq
    exact diff D (D.jr w) ((symm D.altE _ _).trans k) eq
  intro h i j e
  rcases binary i with u|u <;> rcases binary j with v|v <;> subst i <;> subst j
  · rfl
  · exact (h e).elim
  · exact (h e.symm).elim
  · rfl

theorem collision {a : E} (p : Seed D a) :
    ¬ Rec (fun i : F => row D (a+i • D.r)) (choice D a) := by
  rw [repair D p]
  intro h
  apply h
  simp only [zero_smul,one_smul,add_zero]
  exact ((rows D ((perp D).add_mem p.1 (show D.r ∈ perp D from D.altE.self_eq_zero _)) p.1).mpr
    (.inr rfl)).symm

theorem oneSample {a u : E} (p : Seed D a) (hu : u ∈ perp D) (k : D.Ω u a = 1) :
    Rec (fun i => choice D a i ⟨u,hu⟩) (choice D a) := by
  rw [repair D p]
  simp only [choice,zero_smul,one_smul,add_zero]
  exact diff D hu k

/-- When the axis is an unpointed fibre, its canonical exchange is describable
by a row test and inequality alone. No action or lift occurs on the right. -/
theorem exchangeGraph {u v : E} (a : E) (hu : u ∈ perp D) (hv : v ∈ perp D) :
    exchange D a u = v ↔ (D.Ω u a = 0 ∧ u = v) ∨
      (D.Ω u a = 1 ∧ row D v = row D u ∧ v ≠ u) := by
  rw [rows D hv hu,exchange]
  have k : u+D.r ≠ u := fun e => D.rn (add_eq_left.mp e)
  rcases binary (D.Ω u a) with z|z
  · simp [z]
  rw [z,one_smul]
  constructor
  · rintro rfl
    exact .inr ⟨rfl,.inr rfl,k⟩
  rintro (⟨h,_⟩|⟨_,e,n⟩)
  · exact (one_ne_zero h).elim
  exact (e.resolve_left n).symm

def Equivariant (g : E → E) :=
  ∀ w u, u ∈ perp D → g (shear D w u) = shear D w (g u)

theorem exchangeNatural {a : E} (ha : a ∈ perp D) : Equivariant D (exchange D a) := by
  intro w u _
  have z : D.Ω D.r a = 0 := (symm D.altE _ _).trans ha
  have j : D.Ω D.r (D.j w) = 0 := (symm D.altE _ _).trans (D.jr w)
  simp only [shear,exchange,map_add,LinearMap.add_apply,map_smul,LinearMap.smul_apply,z,j,
    smul_zero,add_zero]
  exact add_right_comm _ _ _

theorem uniqueExchange {a : E} (p : Seed D a) {g : E → E} (h : Local D a g)
    (maps : ∀ u ∈ perp D, g u ∈ perp D) (nat : Equivariant D g) (ne : ¬ same D g id) :
    same D g (exchange D a) := by
  obtain ⟨w,t⟩ := axisWitness D p
  have k := (symm D.altE (D.j w) a).trans t
  have bad := noNatural D p g
  rcases four D p.1 (D.jr w) k h (maps _ (D.jr w)) with e|e|e|e
  · exact (ne e).elim
  · exact e
  · exact (bad (fun u hu => congrArg (row D) (e u hu)) nat).elim
  exact (bad (fun u hu => (congrArg (row D) (e u hu)).trans (projected D a u p.1 hu)) nat).elim

theorem exchangeNontrivial {a : E} (p : Seed D a) :
    ¬ same D (exchange D a) id := by
  obtain ⟨w,t⟩ := axisWitness D p
  intro e
  have h := e _ (D.jr w)
  rw [exchange,symm D.altE (D.j w) a,t,one_smul,id_eq] at h
  exact D.rn (add_eq_left.mp h)

theorem exchangeClosed {a u : E} (hu : u ∈ perp D) : exchange D a u ∈ perp D :=
  (perp D).add_mem hu ((perp D).smul_mem _ (show D.r ∈ perp D from D.altE.self_eq_zero _))

theorem invisible {a u : E} (hu : u ∈ perp D) :
    row D (exchange D a u) = row D u := by
  apply (rows D (exchangeClosed D hu) hu).mpr
  rcases binary (D.Ω u a) with h|h
  · exact .inl (by rw [exchange,h,zero_smul,add_zero])
  exact .inr (by rw [exchange,h,one_smul])

theorem exchangeInvol {a : E} (ha : a ∈ perp D) (u : E) :
    exchange D a (exchange D a u) = u := by
  have z : D.Ω D.r a = 0 := (symm D.altE _ _).trans ha
  simp only [exchange,map_add,LinearMap.add_apply,map_smul,LinearMap.smul_apply,z,smul_zero,
    add_zero,add_assoc,double]

/-- The canonical exchanges recover all visible sums, including silent ones.
The output of composition is an operation, hence determined without choosing
a preferred endpoint in the sum fibre. -/
theorem exchangeSum {a : E} (ha : a ∈ perp D) (b u : E) :
    exchange D a (exchange D b u) = exchange D (a+b) u := by
  have z : D.Ω D.r a = 0 := (symm D.altE _ _).trans ha
  simp only [exchange,map_add,LinearMap.add_apply,map_smul,LinearMap.smul_apply,z,smul_zero,
    add_zero,add_smul,add_assoc]
  rw [add_comm (D.Ω u b • D.r)]

theorem faithful (a b : E) :
    same D (exchange D a) (exchange D b) ↔ row D a = row D b := by
  constructor
  · intro h
    funext u
    have k := add_left_cancel (show u.val + D.Ω u.val a • D.r =
      u.val + D.Ω u.val b • D.r from h _ u.property)
    change D.Ω a u.val = D.Ω b u.val
    rw [symm D.altE a u.val,symm D.altE b u.val]
    rcases binary (D.Ω u.val a) with p|p <;> rcases binary (D.Ω u.val b) with q|q <;>
      rw [p,q] at k ⊢
    · rw [zero_smul,one_smul] at k
      exact (D.rn k.symm).elim
    · rw [one_smul,zero_smul] at k
      exact (D.rn k).elim
  intro h u hu
  have k : D.Ω a u = D.Ω b u := congrFun h ⟨u,hu⟩
  rw [exchange,exchange,symm D.altE u a,symm D.altE u b,k]

theorem completion {a b c : E} (ha : a ∈ perp D) (hb : b ∈ perp D) (hc : c ∈ perp D) :
    same D (exchange D a ∘ exchange D b) (exchange D c) ↔ c = a+b ∨ c = a+b+D.r := by
  have k : exchange D a ∘ exchange D b = exchange D (a+b) := funext (exchangeSum D ha b)
  rw [k,faithful,eq_comm (a := row D (a+b)),rows D hc ((perp D).add_mem ha hb)]

theorem exchangeDecoder :
    Rec (fun a : perp D => fun u : perp D => exchange D a u) (fun a : perp D => row D a) := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  exact fun a b e => (faithful D a b).mp (fun u h => congrFun e ⟨u,h⟩)

end Transport
end
