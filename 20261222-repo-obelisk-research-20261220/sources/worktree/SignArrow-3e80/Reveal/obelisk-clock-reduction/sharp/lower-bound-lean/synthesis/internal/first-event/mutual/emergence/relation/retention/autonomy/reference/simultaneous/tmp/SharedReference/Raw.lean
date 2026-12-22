namespace Raw
open Unlabelled Price RefFrame RationalPorts
noncomputable section

def A (i : Bool) : Finset Pt := {none,some 0,some 1,some (-1),some (3/2),some (if i then 11 else 12)}
def B (i : Bool) : Finset Pt := {some 2,some 3,some 4,some (8/3),some 6,some 13,some (if i then 17 else 19)}
def L (x : Lab) := (A x.2.1).image x.1.val
def R (x : Lab) := (B x.2.2).image x.1.val
theorem sizes (x : Lab) : (L x).card = 6 ∧ (R x).card = 7 := by
  unfold L R
  rw [Finset.card_image_of_injective _ x.1.val.injective,Finset.card_image_of_injective _ x.1.val.injective]
  cases x.2.1 <;> cases x.2.2 <;> decide +kernel
theorem disjoint (x : Lab) : Disjoint (L x) (R x) := by
  apply Finset.disjoint_left.mpr
  intro z p q
  obtain ⟨t,h,rfl⟩ := Finset.mem_image.mp p
  obtain ⟨y,k,m⟩ := Finset.mem_image.mp q
  have d : ∀ i j, Disjoint (A i) (B j) := by decide +kernel
  exact Finset.disjoint_left.mp (d _ _) h (x.1.val.injective m ▸ k)
theorem markedL (i : Bool) : shape (A i) none (some 0) (some 1) := by
  unfold shape;simp only [arithmetic]
  cases i <;> decide +kernel
theorem markedR (i : Bool) : shape (B i) (some 2) (some 3) (some 4) := by
  unfold shape;simp only [arithmetic]
  cases i <;> decide +kernel

theorem seen {U : Finset Pt} (g : Aut op) {a b c : Pt}
    (h : shape U a b c) : shape (U.image g.val) (g.val a) (g.val b) (g.val c) :=
  transport g (fun _ k => Finset.mem_image_of_mem _ k) h
theorem back {U : Finset Pt} (g : Aut op) {a b c : Pt}
    (h : shape (U.image g.val) a b c) : shape U (g.val.symm a) (g.val.symm b) (g.val.symm c) := by
  apply transport (inverse g) _ h
  intro x e
  obtain ⟨y,k,rfl⟩ := Finset.mem_image.mp e
  change g.val.symm (g.val y) ∈ U
  rwa [Equiv.symm_apply_apply]

theorem selectL (x : Lab) (a b c : Pt) :
    shape (L x) a b c ↔ (a,b,c) = (left x).1 := by
  constructor
  · intro h
    have sub (z : Pt) (k : z ∈ A x.2.1) : z ∈ LA := by
      have t : ∀ i, A i ⊆ LA.toFinset := by decide +kernel
      exact List.mem_toFinset.mp (t _ k)
    obtain ⟨u,v,w⟩ := recognizes first sub (back x.1 h)
    exact Prod.ext (x.1.val.symm_apply_eq.mp u) (Prod.ext
      (x.1.val.symm_apply_eq.mp v) (x.1.val.symm_apply_eq.mp w))
  · intro e
    obtain ⟨rfl,g⟩ := Prod.mk.inj e
    obtain ⟨rfl,rfl⟩ := Prod.mk.inj g
    exact seen x.1 (markedL _)
theorem selectR (x : Lab) (a b c : Pt) :
    shape (R x) a b c ↔ (a,b,c) = (right x).1 := by
  constructor
  · intro h
    have sub (z : Pt) (k : z ∈ B x.2.2) : z ∈ RA := by
      have t : ∀ i, B i ⊆ RA.toFinset := by decide +kernel
      exact List.mem_toFinset.mp (t _ k)
    obtain ⟨u,v,w⟩ := recognizes second sub (back x.1 h)
    exact Prod.ext (x.1.val.symm_apply_eq.mp u) (Prod.ext
      (x.1.val.symm_apply_eq.mp v) (x.1.val.symm_apply_eq.mp w))
  · intro e
    obtain ⟨rfl,g⟩ := Prod.mk.inj e
    obtain ⟨rfl,rfl⟩ := Prod.mk.inj g
    exact seen x.1 (markedR _)

theorem Lfib (x y : Lab) : L x = L y ↔ left x = left y := by
  rw [equalLeft]
  constructor
  · intro h
    have e : shape (L y) (x.1.val none) (x.1.val (some 0)) (x.1.val (some 1)) := by
      rw [← h];exact seen x.1 (markedL _)
    have j := frameEq (x:=x) (y:=y) ((selectL y _ _ _).mp e)
    refine ⟨j,?_⟩
    unfold L at h;rw [j] at h
    have u : (y.1.val (some 11) ∈ (A x.2.1).image y.1.val) ↔
        (y.1.val (some 11) ∈ (A y.2.1).image y.1.val) := by rw [h]
    revert u;cases x.2.1 <;> cases y.2.1 <;> simp [A,y.1.val.injective.eq_iff] <;> norm_num
  · rintro ⟨l,r⟩;unfold L;rw [l,r]
theorem Rfib (x y : Lab) : R x = R y ↔ right x = right y := by
  rw [equalRight]
  constructor
  · intro h
    have e : shape (R y) (x.1.val (some 2)) (x.1.val (some 3)) (x.1.val (some 4)) := by
      rw [← h];exact seen x.1 (markedR _)
    have w := congrArg (fun t : Pt × Pt × Pt => cook t.1 t.2.1 t.2.2) ((selectR y _ _ _).mp e)
    simp only [right,recipe] at w
    have j := frameEq (x:=x) (y:=y) w
    refine ⟨j,?_⟩
    unfold R at h;rw [j] at h
    have u : (y.1.val (some 17) ∈ (B x.2.2).image y.1.val) ↔
        (y.1.val (some 17) ∈ (B y.2.2).image y.1.val) := by rw [h]
    revert u;cases x.2.2 <;> cases y.2.2 <;> simp [B,y.1.val.injective.eq_iff] <;> norm_num
  · rintro ⟨l,r⟩;unfold R;rw [l,r]

theorem fullCommon {Y : Type} (target : Lab → Y) :
    Return.solve L target ∧ Return.solve R target ↔ Return.solve Prod.fst target := by
  rw [← intersection]
  simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres,Lfib,Rfib]
theorem survives :
    (∀ x, (L x).card = 6 ∧ (R x).card = 7 ∧ Disjoint (L x) (R x)) ∧
    (¬Return.solve L R ∧ ¬Return.solve R L) ∧
    (Return.solve L Prod.fst ∧ Return.solve R Prod.fst) ∧
    Return.solve (fun x => (L x,R x)) id := by
  refine ⟨fun x => ⟨(sizes x).1,(sizes x).2,disjoint x⟩,?_,?_,?_⟩
  · have k := privateFacts
    simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres,Lfib,Rfib] at k ⊢
    exact k
  · exact (fullCommon _).mpr (by rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres];exact fun _ _ e => e)
  · have k := Price.joint
    simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres,Prod.mk.injEq,Lfib,Rfib] at k ⊢
    exact k
end
end Raw
