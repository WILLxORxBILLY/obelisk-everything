namespace Shared
open Build Compass Pulse Axis RefFrame Synchrony RationalPorts Resolution
noncomputable section
variable {B Y I : Type}
def common (C : motion → B) :=
  Return.solve (fun e => deck e 1) C ∧ Return.solve (fun e => deck e 2) C
def paired (e : motion) := (key e,edge e 1)
def step (e : motion) :=
  join (mirror 1 one_ne_zero) (join (mirror 2 (by norm_num)) e)
def walk (e : motion) : ℕ → motion
  | 0 => e
  | n+1 => step (walk e n)
theorem invisible {C : motion → B} (k : common C) (e : motion) : C (step e)=C e := by
  simp only [common,Return.solve,Obelisk.recovery_iff_constant_on_fibres] at k
  exact (k.1 _ _ (reflect _ _ one_ne_zero)).trans (k.2 _ _ (reflect _ _ (by norm_num)))
theorem unchanged (e : motion) : key (step e)=key e := by
  have a : (3:ℚ)*1*1 ≠ 0 := by norm_num
  have b : (3:ℚ)*2*2 ≠ 0 := by norm_num
  let g := inv _ a
  let f := inv _ b
  change (e.val (f.val (g.val none)),e.val (f.val (g.val (some 0))))=_
  rw [show g.val none=some 0 from (Compass.swap a).1,show g.val (some 0)=none from (Compass.swap a).2,
      show f.val none=some 0 from (Compass.swap b).1,show f.val (some 0)=none from (Compass.swap b).2]
  rfl
theorem commonMissesOrder {C : motion → B} (k : common C) :
    ¬Return.solve C key := by
  have u := k.1
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at u ⊢
  intro h
  apply alone _ one_ne_zero
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  exact fun _ _ w => h _ _ (u _ _ w)
theorem scale (e : motion) (x : ℚ) (d : x ≠ 0) :
    (step e).val (some x)=e.val (some (4*x)) := by
  have a : (3:ℚ)*1*1 ≠ 0 := by norm_num
  have b : (3:ℚ)*2*2 ≠ 0 := by norm_num
  change e.val ((inv _ b).val ((inv _ a).val (some x)))=_
  rw [flips a d,flips b (div_ne_zero a d)]
  congr 2;field_simp;ring
theorem power (e : motion) (n : ℕ) (x : ℚ) (d : x ≠ 0) :
    (walk e n).val (some x)=e.val (some (4^n*x)) := by
  induction n generalizing x with
  | zero => simp [walk]
  | succ n ih =>
    rw [walk,scale _ x d,ih _ (mul_ne_zero (by norm_num) d),pow_succ,mul_assoc]
theorem positive (n : ℕ) : (0:ℚ)<4^n := pow_pos (by norm_num) _
theorem different (e : motion) : Function.Injective (fun n => data (walk e n)) := by
  have inc : StrictMono (fun n : ℕ => (4:ℚ)^n) := by
    apply strictMono_nat_of_lt_succ
    intro n;rw [pow_succ];linarith [positive n]
  intro n m h
  change data (walk e n)=data (walk e m) at h
  rw [classify,Axis.eq il] at h
  rcases h with h|h
  · have w := congrArg (fun f : motion => f.val (some 1)) h
    simp only [power _ _ _ one_ne_zero,mul_one,e.val.injective.eq_iff,Option.some.injEq] at w
    exact inc.injective w.symm
  · have a : l.val (some 1)=some (-1) := by
      change Obelisk.One.s op none (some 0) (some 1)=_;simp [affine]
    have d : (walk e m).val (some 1)=(walk e n).val (l.val (some 1)) :=
      congrArg (fun f : motion => f.val (some 1)) h
    rw [a,power _ _ _ one_ne_zero,power _ _ _ (by norm_num)] at d
    have w := Option.some.inj (e.val.injective d)
    exfalso;linarith [positive m,positive n]

theorem pointCollapse (F : motion → I → Pt)
    (a : ∀ h e i, F (join e h) i=h.val (F e i)) (k : Return.solve data F) :
    Return.solve key F := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at k ⊢
  intro e f t
  funext i
  have d : Return.solve data (fun e => F e i) := by
    rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
    exact fun _ _ w => congrFun (k _ _ w) i
  have w (g : motion) : F g i=g.val (F (identity op) i) := by
    have u := a g (identity op) i
    rwa [show join (identity op) g=g from RefFrame.ext fun _ => rfl] at u
  rw [w e,w f]
  rcases (OrbitLaw.point _ (fun h e => a h e i)).mp d with p|p
  · rw [p];exact (Prod.mk.inj t).1
  · rw [p];exact (Prod.mk.inj t).2

theorem retained {C : motion → B} (k : common C) (e : motion) (n : ℕ) :
    (C (walk e n),key (walk e n))=(C e,key e) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [walk,invisible k,unchanged,ih]
theorem lower {C : motion → B} (k : common C) [Finite Y] (tag : motion → Y) :
    ¬Return.solve (fun e => ((C e,key e),tag e)) data := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro h
  let e := identity op
  have i : Function.Injective (tag ∘ walk e) :=
    fun n m t => different e (h _ _ (Prod.ext ((retained k e n).trans (retained k e m).symm) t))
  have : Finite ℕ := Finite.of_injective _ i
  exact not_finite ℕ

theorem enough : Return.solve data paired ∧ Return.solve paired data := by
  have k := ordered
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at k
  simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro e f h
    refine Prod.ext (k _ _ h) ?_
    rw [classify,Axis.eq il] at h
    rcases h with rfl|rfl
    · rfl
    · have a (x : ℚ) : l.val (some x)=some (-x) := by
        change Obelisk.One.s op none (some 0) (some x)=_;simp [affine]
      change edge e 1=({e.val (l.val (some 1)),e.val (l.val (some (-1)))} : Set Pt)
      rw [a,a,neg_neg,Set.pair_comm];rfl
  · intro e f h
    obtain ⟨u,v⟩ := Prod.mk.inj h
    obtain ⟨a,b⟩ := Prod.mk.inj u
    have z : f.val (some 1) ∈ edge e 1 := by rw [v];exact Or.inl rfl
    rw [classify,Axis.eq il]
    rcases z with z|z
    · exact Or.inl (mark f e a.symm b.symm z)
    · right
      obtain ⟨c,d⟩ := Prod.mk.inj (Shadow.keySame e)
      have w : (join l e).val (some 1)=e.val (some (-1)) := by
        change e.val (Obelisk.One.s op none (some 0) (some 1))=_
        rw [affine];simp
      exact mark _ _ (a.symm.trans c.symm) (b.symm.trans d.symm) (z.trans w.symm)
theorem upper (C : motion → B) :
    ∃ tag : motion → ℕ, Return.solve data tag ∧
      Return.solve (fun e => ((C e,key e),tag e)) data := by
  obtain ⟨code,i⟩ := Countable.exists_injective_nat (Pt × Pt)
  let tag := fun e : motion => min (code (e.val (some 1),e.val (some (-1))))
      (code (e.val (some (-1)),e.val (some 1)))
  refine ⟨tag,?_⟩
  have q := enough.2
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at q
  simp only [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro e f h
    rw [classify,Axis.eq il] at h
    rcases h with rfl|rfl
    · rfl
    · have a (x : ℚ) : l.val (some x)=some (-x) := by
        change Obelisk.One.s op none (some 0) (some x)=_;simp [affine]
      unfold tag
      change _ = min (code (e.val (l.val (some 1)),e.val (l.val (some (-1)))))
        (code (e.val (l.val (some (-1))),e.val (l.val (some 1))))
      rw [a,a,neg_neg,min_comm]
  · intro e f h
    obtain ⟨d,t⟩ := Prod.mk.inj h
    refine q e f (Prod.ext (Prod.mk.inj d).2 ?_)
    unfold tag at t
    rcases min_choice (code (e.val (some 1),e.val (some (-1))))
      (code (e.val (some (-1)),e.val (some 1))) with z|z <;>
      rw [z] at t
    all_goals
      rcases min_choice (code (f.val (some 1),f.val (some (-1))))
        (code (f.val (some (-1)),f.val (some 1))) with w|w <;>
        rw [w] at t
    all_goals
      obtain ⟨j,k⟩ := Prod.mk.inj (i t)
      change edge e 1=edge f 1
      unfold edge
      rw [j,k]
    all_goals exact Set.pair_comm _ _
end
end Shared
