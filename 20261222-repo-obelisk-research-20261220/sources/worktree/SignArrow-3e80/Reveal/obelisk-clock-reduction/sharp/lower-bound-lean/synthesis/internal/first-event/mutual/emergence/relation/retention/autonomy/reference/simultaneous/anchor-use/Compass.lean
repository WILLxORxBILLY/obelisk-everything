namespace Compass
open Build Equalizer RationalPorts RefFrame Pulse Synchrony Axis
noncomputable section
def data (e : motion) := (deck e 1,deck e 2)
def key (e : motion) := Shadow.key e

-- Neither side alone orders its two derived anchors.
def inv (a : ℚ) (h : a ≠ 0) : motion :=
  ⟨inversion.trans (TripleLoss.dilate a⁻¹ (inv_ne_zero h)),
    natural (compose inverted (TripleLoss.dilation _ _))⟩
theorem swap {a : ℚ} (h : a ≠ 0) :
    (inv a h).val none = some 0 ∧ (inv a h).val (some 0)=none := by
  simp [inv,inversion,RationalPorts.flip,TripleLoss.dilate]
theorem flips {a x : ℚ} (h : a ≠ 0) (d : x ≠ 0) :
    (inv a h).val (some x)=some (a/x) := by
  simp [inv,inversion,RationalPorts.flip,TripleLoss.dilate,d,div_eq_mul_inv,mul_comm]
def mirror (t : ℚ) (d : t ≠ 0) := inv (3*t*t) (mul_ne_zero (mul_ne_zero (by norm_num) d) d)
theorem reflect (e : motion) (t : ℚ) (d : t ≠ 0) :
    deck (join (mirror t d) e) t = deck e t := by
  have n : 3*t*t ≠ 0 := by exact mul_ne_zero (mul_ne_zero (by norm_num) d) d
  let g := inv (3*t*t) n
  change deck (join g e) t=_
  have k (x y : ℚ) (h : x ≠ 0) (z : 3*t*t/x=y) : edge (join g e) x=edge e y := by
    change ({e.val ((inv _ n).val (some x)),e.val ((inv _ n).val (some (-x)))} : Set Pt)=_
    rw [flips n h,flips n (neg_ne_zero.mpr h),div_neg_eq_neg_div,z];rfl
  rw [deck,deck,k t (3*t) d (by field_simp),
    k (3*t) t (mul_ne_zero (by norm_num) d) (by field_simp),Set.pair_comm]
theorem ambiguity (e : motion) (t : ℚ) (d : t ≠ 0) :
    ∃ f, deck f t=deck e t ∧ f.val none=e.val (some 0) ∧ f.val (some 0)=e.val none := by
  have n : 3*t*t ≠ 0 := by exact mul_ne_zero (mul_ne_zero (by norm_num) d) d
  let g := inv (3*t*t) n
  exact ⟨join g e,reflect e _ d,congrArg e.val (swap n).1,congrArg e.val (swap n).2⟩
theorem alone (t : ℚ) (d : t ≠ 0) :
    ¬Return.solve (fun e => deck e t) key := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  obtain ⟨f,k,h,_⟩ := ambiguity (identity op) _ d
  intro r
  have g : f.val none=none := (Prod.mk.inj (r _ _ k)).1
  rw [g] at h;change none = some (0:ℚ) at h;cases h

-- A single finite relation orders the jointly constructed roots.
def points (U V : Equalizer.Input) (a b : Pt) :=
  ∃ x ∈ support U, Obelisk.One.s op a x b ∈ support V
def orient (U V : Equalizer.Input) :=
  {q : Pt × Pt | q.1 ∈ roots U ∧ q.2 ∈ roots U ∧ q.1 ≠ q.2 ∧ points U V q.1 q.2}
theorem forward (e : motion) : points (deck e 1) (deck e 2) (e.val none) (e.val (some 0)) := by
  refine ⟨e.val (some 1),(member _ _ _).mpr (Or.inl rfl),?_⟩
  rw [← e.property,affine,member]
  norm_num
theorem backward (e : motion) :
    ¬points (deck e 1) (deck e 2) (e.val (some 0)) (e.val none) := by
  rintro ⟨x,u,v⟩
  rw [member] at u
  rcases u with rfl|rfl|rfl|rfl <;>
    rw [← e.property,RationalPorts.midpoint _ (by norm_num),member] at v <;>
    norm_num [e.val.injective.eq_iff] at v
theorem jointKey (e : motion) :
    orient (deck e 1) (deck e 2)={key e} := by
  unfold orient
  rw [construct _ _ one_ne_zero]
  ext q
  rcases q with ⟨a,b⟩
  constructor
  · rintro ⟨(u|u),(v|v),d,g⟩
    · exact (d (u.trans v.symm)).elim
    · exact Prod.ext u v
    · exact (backward e (u ▸ v ▸ g)).elim
    · exact (d (u.trans v.symm)).elim
  · intro w
    change (a,b)=(e.val none,e.val (some 0)) at w
    obtain ⟨rfl,rfl⟩ := Prod.mk.inj w
    exact ⟨Or.inl rfl,Or.inr rfl,(canon e).ne,forward _⟩

theorem ordered : Return.solve data key := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro e f g
  have k := congrArg (fun d : Equalizer.Input × Equalizer.Input => orient d.1 d.2) g
  change orient (deck e 1) (deck e 2)=orient (deck f 1) (deck f 2) at k
  rw [jointKey,jointKey] at k;simpa using k

theorem oneMark (t : ℚ) (d : t ≠ 0) :
    ∃ tag : motion → Bool, Return.solve (fun e => (deck e t,tag e)) key := by
  classical
  let pick (D : Equalizer.Input) : Pt := if v : (roots D).Nonempty then v.choose else none
  have mem (e : motion) : pick (deck e t) ∈ poles e := by
    rw [← construct _ _ d]
    have h : (roots (deck e t)).Nonempty := by
      rw [construct _ _ d];exact ⟨_,Or.inl rfl⟩
    simp only [pick,dite_eq_left h];exact h.choose_spec
  refine ⟨fun e => decide (pick (deck e t)=e.val none),?_⟩
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro e f g
  obtain ⟨i,k⟩ := Prod.mk.inj g
  have c : poles e=poles f := by rw [← construct _ _ d,← construct f _ d,i]
  have z : e.val none ∈ poles f := c ▸ (show e.val none ∈ poles e from Or.inl rfl)
  have w : e.val (some 0) ∈ poles f := c ▸ (show e.val (some 0) ∈ poles e from Or.inr rfl)
  rcases z with a|a <;> rcases w with b|b
  · exact ((canon e).ne (a.trans b.symm)).elim
  · exact Prod.ext a b
  · change e.val none=f.val (some 0) at a
    change decide (pick (deck e t)=e.val none) = decide (pick (deck f t)=f.val none) at k
    rw [i,a] at k
    have h : f.val none ≠ f.val (some 0) := (canon f).ne
    rcases mem f with v|v
    · simp [v,h] at k
    · change pick (deck f t)=f.val (some 0) at v
      simp [v,h.symm] at k
  · exact ((canon e).ne (a.trans b.symm)).elim
end
end Compass
