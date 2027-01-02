import Memory
set_option autoImplicit false
noncomputable section
namespace Incidence
open Twisted Otherness.Return Px PxKernel Module Residual
variable {V E R : Type} [AddCommGroup V] [Module F V] [AddCommGroup E] [Module F E]
variable (D : Model V E)

/-- On U, even the exact positive third is available. -/
def Tri (a b c : E) := D.Ω a b = 1 ∧ a+b = c
def shear (w : V) (a : E) := a + D.Ω a (D.j w) • D.r

theorem inside (w : V) (a : E) (ha : a ∈ perp D) : shear D w a ∈ perp D :=
  (perp D).add_mem ha ((perp D).smul_mem _ (show D.r ∈ perp D from D.altE.self_eq_zero _))

theorem shearAdd (w : V) (a b : E) :
    shear D w (a+b) = shear D w a + shear D w b := by
  unfold shear
  rw [map_add,LinearMap.add_apply,add_smul]
  ac_rfl

theorem fixes (w : V) : shear D w 0 = 0 ∧ shear D w D.r = D.r := by
  simp [shear,symm D.altE D.r (D.j w),D.jr]

theorem undo (w : V) (a : E) : shear D w (shear D w a) = a := by
  simp only [shear,map_add,LinearMap.add_apply,map_smul,LinearMap.smul_apply,
    symm D.altE D.r (D.j w),D.jr,smul_zero,add_zero,add_assoc,double]

theorem pair (w : V) {a b : E} (ha : a ∈ perp D) (hb : b ∈ perp D) :
    D.Ω (shear D w a) (shear D w b) = D.Ω a b := by
  have h : D.Ω a D.r = 0 := ha
  have k : D.Ω D.r b = 0 := (symm D.altE _ _).trans hb
  simp [shear,LinearMap.add_apply,LinearMap.smul_apply,h,k,D.altE.self_eq_zero]

theorem preserves (w : V) {a b : E} (ha : a ∈ perp D) (hb : b ∈ perp D) (c : E) :
    Tri D (shear D w a) (shear D w b) (shear D w c) ↔ Tri D a b c := by
  have inj : Function.Injective (shear D w) := Function.LeftInverse.injective (undo D w)
  rw [Tri,Tri,pair D w ha hb,← shearAdd,inj.eq_iff]

theorem secShear (w x : V) : shear D w (D.sec x) = D.sec x + D.B x w • D.r := by
  have h : D.Ω (D.sec x) (D.j w) = D.B x w := by
    simp [Model.sec,LinearMap.add_apply,LinearMap.smul_apply,symm D.altE D.r (D.j w),D.jr,D.jj]
  rw [shear,h]

theorem positive (x y : V) (p : D.B x y = 1) :
    Tri D (D.sec x) (D.sec y) (D.sec (x+y)) := by
  exact ⟨(D.sec_pair x y).trans p,by rw [D.sec_add,p,double,zero_smul,add_zero]⟩

theorem crossed (x : V) (n : x ≠ 0) :
    Population D (D.sec x) ∧ ¬ Population D (D.sec x+D.r) := by
  refine ⟨⟨x,n,rfl⟩,?_⟩
  rintro ⟨y,_,e⟩
  have k := D.qsec y
  rw [← e,D.polar,D.qsec,D.qr,D.sec_r,add_zero,double] at k
  exact zero_ne_one k

/-- Necessary invariance for any unmarked pointed-incidence record. -/
def Natural (read : E → R) :=
  ∀ w a, a ∈ perp D → read (shear D w a) = read a

def point (x : V) (i : F) := D.sec x + i • D.r
theorem noRecognition (x : V) (n : x ≠ 0) (read : E → R) (h : Natural D read) :
    ¬ Rec (read ∘ point D x) (Population D ∘ point D x) := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  obtain ⟨w,p⟩ := D.partner x n
  have e := h w (D.sec x) (D.sec_r x)
  rw [secShear,p,one_smul] at e
  intro k
  have q := k 1 0 (by simpa [Function.comp,point] using e)
  simp only [Function.comp_apply,point,one_smul,zero_smul,add_zero] at q
  exact (crossed D x n).2 (Eq.mp q.symm (crossed D x n).1)

theorem oneBit (x : V) (n : x ≠ 0) (read : F → R) :
    Rec read (Population D ∘ point D x) ↔ read 0 ≠ read 1 := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro k e
    have q := k 0 1 e
    simp only [Function.comp_apply,point,one_smul,zero_smul,add_zero] at q
    exact (crossed D x n).2 (Eq.mp q (crossed D x n).1)
  intro h i j p
  rcases binary i with u|u <;> rcases binary j with v|v <;> subst i <;> subst j
  · rfl
  · exact (h p).elim
  · exact (h p.symm).elim
  · rfl

/-- The visible row is a sufficient statistic for every invariant singleton read
away from the radical. -/
theorem mates (read : E → R) (h : Natural D read) (a : E) (p : Seed D a) :
    read (a+D.r) = read a := by
  have k : ¬ ∀ x, D.Ω a (D.j x) = 0 := fun t => p.2 ((radTest D a p.1).mp t)
  obtain ⟨x,t⟩ := not_forall.mp k
  have e := h x a p.1
  rwa [shear,(binary _).resolve_left t,one_smul] at e

/-- If the graph of actual turns is retained, it identifies the selected thirds. -/
def Move (a b : E) := ∃ x : V, x ≠ 0 ∧ D.L x a = b

theorem recognition (c : E) :
    Population D c ↔ ∃ a ∈ perp D, ∃ b ∈ perp D, Tri D a b c ∧ Move D a b := by
  constructor
  · rintro ⟨x,n,rfl⟩
    obtain ⟨y,p⟩ := D.partner x n
    have q := (symm D.alt _ _).trans p
    have t := (D.sec_pair y x).trans q
    refine ⟨D.sec y,D.sec_r y,D.sec y+D.sec x,(perp D).add_mem (D.sec_r y) (D.sec_r x),
      ⟨?_,?_⟩,x,n,?_⟩
    · rw [map_add,D.altE.self_eq_zero,zero_add,t]
    · rw [← add_assoc,double,zero_add]
    · rw [lin,t,D.sec_r,one_smul,zero_smul,add_zero]
  rintro ⟨a,ha,b,_,⟨q,rfl⟩,x,n,rfl⟩
  have ar : D.Ω a D.r = 0 := ha
  rw [lin,ar,zero_smul,add_zero] at q ⊢
  rcases binary (D.Ω a (D.sec x)) with k|k
  · rw [k,zero_smul,add_zero,D.altE.self_eq_zero] at q
    exact (zero_ne_one q).elim
  exact ⟨x,n,by rw [k,one_smul,← add_assoc,double,zero_add]⟩

/-- Alternative spanning populations obtained by transporting the original
one along a symmetry of all unmarked data. -/
def table (w : V) (a : E) := Population D (shear D w a)

theorem testAxis (w x : V) (nx : x ≠ 0) : table D w (D.sec x) ↔ D.B x w = 0 := by
  rw [table,secShear]
  rcases binary (D.B x w) with e|e
  · rw [e,zero_smul,add_zero]
    exact iff_of_true (crossed D x nx).1 rfl
  rw [e,one_smul]
  exact iff_of_false (crossed D x nx).2 one_ne_zero

theorem tableInjective : Function.Injective (fun w => fun a : perp D => table D w a) := by
  intro w v e
  apply sum_zero.mp
  apply D.nd
  intro x
  by_cases n : x = 0
  · rw [n,map_zero]
  have k : table D w (D.sec x) = table D v (D.sec x) :=
    congrFun e ⟨_,D.sec_r x⟩
  have q := (testAxis D w x n).symm.trans ((iff_of_eq k).trans (testAxis D v x n))
  rw [symm D.alt,map_add]
  rcases binary (D.B x w) with h|h
  · rw [h,q.mp h,double]
  have b := (binary (D.B x v)).resolve_left (fun t => one_ne_zero (h.symm.trans (q.mpr t)))
  rw [h,b,double]

theorem globalRepair (read : V → R) :
    Rec read (fun w => fun a : perp D => table D w a) ↔ Function.Injective read := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h _ _ e => tableInjective D (h _ _ e),fun h _ _ e => congrArg (fun w => fun a : perp D => table D w a) (h e)⟩

theorem globalBits [FiniteDimensional F V] :
    (∃ g : V → Fin (finrank F V) → F, Rec g (fun w => fun a : perp D => table D w a)) ∧
    ∀ k : ℕ, ∀ g : V → Fin k → F, Rec g (fun w => fun a : perp D => table D w a) →
      finrank F V ≤ k := by
  let b := (Module.finBasis F V).equivFun
  refine ⟨⟨b,(globalRepair D b).mpr b.injective⟩,?_⟩
  intro k g h
  have a := Fintype.card_le_of_injective (g ∘ b.symm) (((globalRepair D g).mp h).comp b.symm.injective)
  simp only [Fintype.card_fun,Fintype.card_fin,show Fintype.card F = 2 from ZMod.card 2] at a
  exact (Nat.pow_le_pow_iff_right (by decide : 1 < (2:ℕ))).mp a

open Classical
/-- Incidence alone has no ordering even on the isolated pair. -/
def flip (a : E) := Equiv.swap 0 D.r a

theorem active (a b c : E) (ha : a ∈ perp D) (hb : b ∈ perp D) (p : Tri D a b c) :
    ¬ central D a ∧ ¬ central D b ∧ ¬ central D c := by
  obtain ⟨q,rfl⟩ := p
  have t (u v : E) (hv : v ∈ perp D) (z : D.Ω u v = 1) : ¬ central D u := by
    rintro (rfl|rfl)
    · simp at z
    exact one_ne_zero (z.symm.trans ((symm D.altE _ _).trans hv))
  refine ⟨t a b hb q,t b a ha ((symm D.altE _ _).trans q),t _ b hb ?_⟩
  rw [map_add,LinearMap.add_apply,D.altE.self_eq_zero,add_zero,q]

theorem flipFix (a : E) (h : ¬ central D a) : flip D a = a :=
  Equiv.swap_apply_of_ne_of_ne (fun e => h (.inl e)) (fun e => h (.inr e))

theorem flipInside (a : E) (h : a ∈ perp D) : flip D a ∈ perp D := by
  by_cases k : central D a
  · rcases k with rfl|rfl
    · rw [flip,Equiv.swap_apply_left]
      exact D.altE.self_eq_zero _
    rw [flip,Equiv.swap_apply_right]
    exact (perp D).zero_mem
  rwa [flipFix D a k]

theorem flipLaw {a b c : E} (ha : a ∈ perp D) (hb : b ∈ perp D) :
    Tri D (flip D a) (flip D b) (flip D c) ↔ Tri D a b c := by
  have f {x y z : E} (hx : x ∈ perp D) (hy : y ∈ perp D) (h : Tri D x y z) :
      Tri D (flip D x) (flip D y) (flip D z) := by
    obtain ⟨i,j,k⟩ := active D x y z hx hy h
    rwa [flipFix D _ i,flipFix D _ j,flipFix D _ k]
  exact ⟨fun h => by simpa [flip] using f (flipInside D _ ha) (flipInside D _ hb) h,f ha hb⟩

/-- No radical-sensitive test survives the unpointed triangle symmetries.
Even subsequent contexts in the earlier memory experiment cannot repair it. -/
theorem blindAll (read : E → R) (h : Natural D read) (isolated : read D.r = read 0) :
    ¬ Detect D read := by
  rintro ⟨a,ha,k⟩
  by_cases z : central D a
  · rcases z with rfl|rfl
    · rw [zero_add] at k
      exact k isolated
    rw [double] at k
    exact k isolated.symm
  exact k (mates D read h a ⟨ha,z⟩)

theorem visibleCost [FiniteDimensional F V] (n : 6 ≤ finrank F V)
    (s : E) (p : Seed D s) (read : E → R) (h : Natural D read)
    (isolated : read D.r = read 0) (live : Live D read) :
    Minimum D s read (finrank F V) :=
  middleBits D s read n p live (blindAll D read h isolated)

def Participates (a : E) := ∃ b ∈ perp D, ∃ c ∈ perp D, Tri D a b c

theorem participates (a : E) (ha : a ∈ perp D) :
    Participates D a ↔ ¬ central D a := by
  constructor
  · rintro ⟨b,hb,c,_,k⟩
    exact (active D a b c ha hb k).1
  intro n
  have k : ¬ ∀ x, D.Ω a (D.j x) = 0 := fun h => n ((radTest D a ha).mp h)
  obtain ⟨x,h⟩ := not_forall.mp k
  exact ⟨_,D.jr x,_,(perp D).add_mem ha (D.jr x),(binary _).resolve_left h,rfl⟩

theorem sharp [FiniteDimensional F V] (n : 6 ≤ finrank F V)
    (s : E) (p : Seed D s) : Minimum D s (Participates D) (finrank F V) := by
  have no : ¬ Participates D 0 := fun h => (participates D _ (perp D).zero_mem).mp h (.inl rfl)
  apply visibleCost D n s p
  · intro w a ha
    apply propext
    rw [participates D _ (inside D w a ha),participates D _ ha]
    have inj : Function.Injective (shear D w) := Function.LeftInverse.injective (undo D w)
    rw [central,central,show (shear D w a = 0) = (a = 0) from propext
      ⟨fun h => inj (h.trans (fixes D w).1.symm),fun e => e.symm ▸ (fixes D w).1⟩,
      show (shear D w a = D.r) = (a = D.r) from propext
      ⟨fun h => inj (h.trans (fixes D w).2.symm),fun e => by rw [e,(fixes D w).2]⟩]
  · exact propext (iff_of_false (fun h =>
      (participates D D.r (D.altE.self_eq_zero _)).mp h (.inr rfl)) no)
  exact ⟨s,p.1,fun e => no (Eq.mp e ((participates D _ p.1).mpr p.2))⟩

/-- A restricted input tensor on the composite universe already retains the
embedding of the generator vertices. -/
def SourceTri (a b c : E) :=
  ∃ x y, D.B x y = 1 ∧ a = D.sec x ∧ b = D.sec y ∧ c = D.sec (x+y)

theorem support (a : E) : (∃ b c, SourceTri D a b c) ↔ Population D a := by
  constructor
  · rintro ⟨_,_,x,y,h,e,_,_⟩
    exact ⟨x,(edge_nonzero D.alt h).1,e⟩
  rintro ⟨x,h,rfl⟩
  obtain ⟨y,k⟩ := D.partner x h
  exact ⟨_,_,x,y,k,rfl,rfl,rfl⟩

theorem moveFails (x : V) (n : x ≠ 0) :
    ∃ w a b, a ∈ perp D ∧ b ∈ perp D ∧ Move D a b ∧
      ¬ Move D (shear D w a) (shear D w b) := by
  obtain ⟨w,k⟩ := D.partner x n
  obtain ⟨a,ha,b,hb,t,m⟩ := (recognition D _).mp (crossed D x n).1
  refine ⟨w,a,b,ha,hb,m,fun p => ?_⟩
  have z := (recognition D _).mpr ⟨_,inside D w a ha,_,inside D w b hb,
    (preserves D w ha hb _).mpr t,p⟩
  rw [secShear,k,one_smul] at z
  exact (crossed D x n).2 z

/-- A single relational test repairs the mate collision exactly when its two
responses differ. Here the optional edge relation attains the bound. -/
def hasMove (c : E) := ∃ a ∈ perp D, ∃ b ∈ perp D, Tri D a b c ∧ Move D a b

theorem repaired (x : V) :
    Rec (hasMove D ∘ point D x) (Population D ∘ point D x) := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  intro i j e
  exact (propext (recognition D _)).trans (e.trans (propext (recognition D _)).symm)

end Incidence
end


set_option autoImplicit false
noncomputable section
namespace IncWords
open Twisted Otherness.Return PxKernel Residual
variable {V E : Type} [AddCommGroup V] [Module F V] [AddCommGroup E] [Module F E]
variable (D : Model V E)

/-- Position multiplicities are part of the supplied expression. -/
def liftSum (w : List V) := (w.map D.sec).sum
def row (x : V) (w : List V) := (w.map (D.B x)).sum
def pairs : List V → F
  | [] => 0
  | x :: w => row D x w + pairs w
def bit (w : List V) := (w.length : F) + pairs D w
def test (w : List V) (y : V) := row D y w

theorem rowEval (x : V) (w : List V) :
    row D x w = D.Ω (D.sec x) (liftSum D w) := by
  induction w with
  | nil => simp [row,liftSum]
  | cons y w ih =>
    change D.B x y + row D x w = D.Ω (D.sec x) (D.sec y + liftSum D w)
    rw [map_add,D.sec_pair,ih]

theorem bitEval (w : List V) : bit D w = D.Q (liftSum D w) := by
  induction w with
  | nil => simp [bit,pairs,liftSum,D.qzero]
  | cons x w ih =>
    change bit D (x::w) = D.Q (D.sec x + liftSum D w)
    rw [D.polar,D.qsec,← ih,← rowEval]
    simp only [bit,pairs,List.length_cons,Nat.cast_add,Nat.cast_one]
    ac_rfl

theorem inside (w : List V) : liftSum D w ∈ perp D := by
  induction w with
  | nil => exact (perp D).zero_mem
  | cons x w ih => exact (perp D).add_mem (D.sec_r x) ih

theorem recognition (w : List V) :
    Population D (liftSum D w) ↔ bit D w = 1 ∧ ∃ y, test D w y = 1 := by
  rw [bitEval,axisRead D _ (inside D w)]
  simp only [test,rowEval]
  constructor
  · rintro ⟨x,n,e⟩
    obtain ⟨y,h⟩ := D.partner x n
    exact ⟨⟨x,e⟩,y,by rw [e,D.sec_pair,symm D.alt y x,h]⟩
  rintro ⟨⟨x,e⟩,y,h⟩
  refine ⟨x,?_,e⟩
  intro z
  rw [e,z,D.sec_zero,D.sec_r] at h
  exact zero_ne_one h

def Valid (V : Type) [Zero V] := {w : List V // ∀ x ∈ w, x ≠ 0}

theorem decoder :
    Rec (fun w : Valid V => (test D w.val,bit D w.val))
      (fun w => Population D (liftSum D w.val)) := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  intro a b e
  obtain ⟨p,q⟩ := Prod.mk.inj e
  exact propext (by rw [recognition,recognition,p,q])

theorem silent (x y : V) (h : D.B x y = 0) :
    liftSum D [x,y,x+y] = D.r := by
  simp only [liftSum,List.map_cons,List.map_nil,List.sum_cons,List.sum_nil,add_zero,D.sec_add,h,one_smul]
  rw [← add_assoc,← add_assoc,double,zero_add]

theorem collision (x y : V) (nx : x ≠ 0) (ny : y ≠ 0) (nz : x+y ≠ 0) (h : D.B x y = 0) :
    ¬ Rec (fun w : Valid V => test D w.val) (fun w => Population D (liftSum D w.val)) := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  intro g
  let a : Valid V := ⟨[x],by simp [nx]⟩
  let b : Valid V := ⟨[x,x,y,x+y],by simp [nx,ny,nz]⟩
  have u : liftSum D a.val = D.sec x := by simp [a,liftSum]
  have v : liftSum D b.val = D.sec x + D.r := by
    change D.sec x + liftSum D [x,y,x+y] = _
    rw [silent D x y h]
  have e : test D a.val = test D b.val := by
    funext t
    simp only [test,rowEval,u,v,map_add,D.sec_r,add_zero]
  have z := g a b e
  rw [u,v] at z
  have p : Population D (D.sec x) := ⟨x,nx,rfl⟩
  obtain ⟨t,_,et⟩ := Eq.mp z p
  have q := D.qsec t
  rw [← et,D.polar,D.qsec,D.qr,D.sec_r,add_zero,double] at q
  exact zero_ne_one q

end IncWords
end
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Incidence.inside
#print axioms Incidence.shearAdd
#print axioms Incidence.fixes
#print axioms Incidence.undo
#print axioms Incidence.pair
#print axioms Incidence.preserves
#print axioms Incidence.secShear
#print axioms Incidence.positive
#print axioms Incidence.crossed
#print axioms Incidence.noRecognition
#print axioms Incidence.oneBit
#print axioms Incidence.mates
#print axioms Incidence.recognition
#print axioms Incidence.testAxis
#print axioms Incidence.tableInjective
#print axioms Incidence.globalRepair
#print axioms Incidence.globalBits
#print axioms Incidence.active
#print axioms Incidence.flipFix
#print axioms Incidence.flipInside
#print axioms Incidence.flipLaw
#print axioms Incidence.blindAll
#print axioms Incidence.visibleCost
#print axioms Incidence.participates
#print axioms Incidence.sharp
#print axioms Incidence.support
#print axioms Incidence.moveFails
#print axioms Incidence.repaired
#print axioms IncWords.rowEval
#print axioms IncWords.bitEval
#print axioms IncWords.inside
#print axioms IncWords.recognition
#print axioms IncWords.decoder
#print axioms IncWords.silent
#print axioms IncWords.collision
