open Incidence Separation Factor
def rooted (P : Domain) := P 0 ∧ connected P
def up (P : Domain) := ∀ k, ∃ i, P i ∧ k ≤ i
def down (P : Domain) := ∀ k, ∃ i, P i ∧ i ≤ k
variable {P Q : Domain}
theorem towards (p : rooted P) {i t : ℤ} (x : P i)
    (a : min 0 i ≤ t) (b : t ≤ max 0 i) : P t := by
  by_cases h : i ≤ 0
  · exact p.2 i t 0 x (by omega) (by omega) p.1
  · exact p.2 0 t i p.1 (by omega) (by omega) x
theorem interpolate (p : rooted P) (q : rooted Q) {i j t : ℤ} (x : P i) (y : Q j)
    (a : min 0 (i+j) ≤ t) (b : t ≤ max 0 (i+j)) : ∃ u v, P u ∧ Q v ∧ u+v=t := by
  let u := max (min 0 i) (t-max 0 j)
  exact ⟨u,t-u,towards p x (by unfold u;omega) (by unfold u;omega),
    towards q y (by unfold u;omega) (by unfold u;omega),by omega⟩
theorem above (p : rooted P) (q : rooted Q) (z : ℤ) (h : 0 ≤ z) :
    sees P Q z ↔ ∃ i j, P i ∧ Q j ∧ i+j ≤ -2*z := by
  constructor
  · rintro ⟨i,j,x,y,_,t⟩;exact ⟨i,j,x,y,by omega⟩
  · rintro ⟨i,j,x,y,t⟩
    obtain ⟨u,v,w,d,e⟩ := interpolate (t:= -2*z) p q x y (by omega) (by omega)
    exact ⟨u,v,w,d,by omega,by omega⟩
theorem below (p : rooted P) (q : rooted Q) (z : ℤ) (h : z < 0) :
    sees P Q z ↔ ∃ i j, P i ∧ Q j ∧ -2*z-2 ≤ i+j := by
  constructor
  · rintro ⟨i,j,x,y,t,_⟩;exact ⟨i,j,x,y,by omega⟩
  · rintro ⟨i,j,x,y,t⟩
    obtain ⟨u,v,w,d,e⟩ := interpolate (t:= -2*z-2) p q x y (by omega) (by omega)
    exact ⟨u,v,w,d,by omega,by omega⟩
theorem rightAll (p : rooted P) (q : rooted Q) (h : down P ∨ down Q)
    (z : ℤ) (t : 0 ≤ z) : sees P Q z := by
  rw [above p q z t]
  rcases h with a|b
  · obtain ⟨i,l,e⟩ := a (-2*z);exact ⟨i,0,l,q.1,by omega⟩
  · obtain ⟨i,l,e⟩ := b (-2*z);exact ⟨0,i,p.1,l,by omega⟩
theorem leftAll (p : rooted P) (q : rooted Q) (h : up P ∨ up Q)
    (z : ℤ) (t : z < 0) : sees P Q z := by
  rw [below p q z t]
  rcases h with a|b
  · obtain ⟨i,l,e⟩ := a (-2*z);exact ⟨i,0,l,q.1,by omega⟩
  · obtain ⟨i,l,e⟩ := b (-2*z);exact ⟨0,i,p.1,l,by omega⟩
theorem lowerFail (h : ¬(down P ∨ down Q)) :
    ∃ k : ℤ, 0 ≤ k ∧ ∀ z, k ≤ z → ¬sees P Q z := by
  unfold down at h;push Not at h
  obtain ⟨⟨a,u⟩,⟨b,v⟩⟩ := h
  refine ⟨max 0 (1-a-b),by omega,?_⟩
  rintro z e ⟨i,j,x,y,_,r⟩
  have := u i x;have := v j y;omega
theorem upperFail (h : ¬(up P ∨ up Q)) :
    ∃ k : ℤ, 0 ≤ k ∧ ∀ z, z ≤ -k → ¬sees P Q z := by
  unfold up at h;push Not at h
  obtain ⟨⟨a,u⟩,⟨b,v⟩⟩ := h
  refine ⟨max 0 (3+a+b),by omega,?_⟩
  rintro z e ⟨i,j,x,y,r,_⟩
  have := u i x;have := v j y;omega
theorem knows (p : rooted P) (q : rooted Q) : Boundary.knows (whole P Q) := by
  have t : sees P Q 0 := ⟨0,0,p.1,q.1,by decide +kernel,by decide +kernel⟩
  unfold Boundary.knows Return.solve;rw [Obelisk.recovery_iff_constant_on_fibres]
  intro x y e;apply propext
  constructor
  · rintro rfl;exact (pin e t).symm
  · rintro rfl;exact (pin e.symm t).symm
theorem towardsRight (p : rooted P) (q : rooted Q) :
    descends (whole P Q) (shift 1) ↔ up P ∨ up Q := by
  constructor
  · intro d;by_contra n
    obtain ⟨k,h,t⟩ := upperFail n
    have e := (Incidence.fibres P Q (-k) (-k-1)).mpr (Or.inr ⟨t _ le_rfl,t _ (by omega)⟩)
    have u := carry _ d e k h
    rw [neg_add_cancel,show -k-1+k= -1 by omega] at u
    have g := pin u ⟨0,0,p.1,q.1,by decide +kernel,by decide +kernel⟩
    omega
  · intro d;rw [Factor.fibres]
    have m (z : ℤ) (b : ¬sees P Q z) : ¬sees P Q (shift 1 z) := by
      have k : 0 ≤ z := le_of_not_gt (fun t => b (leftAll p q d z t))
      unfold shift;rw [above p q _ (by omega)];rw [above p q _ k] at b
      rintro ⟨i,j,x,y,e⟩;exact b ⟨i,j,x,y,by omega⟩
    intro x y e
    rcases (Incidence.fibres _ _ _ _).mp e with rfl|⟨a,b⟩
    · rfl
    · exact (Incidence.fibres _ _ _ _).mpr (Or.inr ⟨m _ a,m _ b⟩)
theorem towardsLeft (p : rooted P) (q : rooted Q) :
    descends (whole P Q) (shift (-1)) ↔ down P ∨ down Q := by
  constructor
  · intro d;by_contra n
    obtain ⟨k,h,t⟩ := lowerFail n
    have e := (Incidence.fibres P Q k (k+1)).mpr (Or.inr ⟨t _ le_rfl,t _ (by omega)⟩)
    have l (n : ℕ) : whole P Q (k-n) = whole P Q (k+1-n) := by
      induction n with
      | zero => simpa using e
      | succ n ih =>
        rw [Nat.cast_succ,← sub_sub,← sub_sub]
        simpa [shift,sub_eq_add_neg] using (Factor.fibres _ _).mp d _ _ ih
    have u := l k.toNat
    rw [Int.toNat_of_nonneg h,sub_self,show k+1-k=1 by omega] at u
    have g := pin u ⟨0,0,p.1,q.1,by decide +kernel,by decide +kernel⟩
    omega
  · intro d;rw [Factor.fibres]
    have m (z : ℤ) (b : ¬sees P Q z) : ¬sees P Q (shift (-1) z) := by
      have k : z < 0 := lt_of_not_ge (fun t => b (rightAll p q d z t))
      unfold shift;rw [below p q _ (by omega)];rw [below p q _ k] at b
      rintro ⟨i,j,x,y,e⟩;exact b ⟨i,j,x,y,by omega⟩
    intro x y e
    rcases (Incidence.fibres _ _ _ _).mp e with rfl|⟨a,b⟩
    · rfl
    · exact (Incidence.fibres _ _ _ _).mpr (Or.inr ⟨m _ a,m _ b⟩)
theorem retention (p : rooted P) (q : rooted Q) :
    Return.solve (whole P Q) id ↔ (up P ∨ up Q) ∧ (down P ∨ down Q) := by
  unfold Return.solve;rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro d
    have i : Function.Injective (whole P Q) := d
    have g (k : ℤ) : descends (whole P Q) (shift k) :=
      (Factor.fibres _ _).mpr fun _ _ e => congrArg (fun z => whole P Q (shift k z)) (i e)
    exact ⟨(towardsRight p q).mp (g 1),(towardsLeft p q).mp (g (-1))⟩
  · rintro ⟨r,l⟩ z w e
    rcases le_or_gt 0 z with h|h
    · exact pin e (rightAll p q l _ h)
    · exact pin e (leftAll p q r _ h)
theorem full (p : rooted P) : throughout P ↔ up P ∧ down P := by
  constructor
  · exact fun g => ⟨fun z => ⟨z,g _,le_rfl⟩,fun z => ⟨z,g _,le_rfl⟩⟩
  · rintro ⟨r,l⟩ z
    obtain ⟨i,a,b⟩ := l z;obtain ⟨j,c,d⟩ := r z
    exact p.2 i z j a b d c
theorem identical (p : rooted P) : Return.solve (whole P P) id ↔ throughout P := by
  rw [retention p p,full p];simp
theorem distinctViews (p : rooted P) (q : rooted Q)
    (a : ¬throughout P) (b : ¬throughout Q) :
    Return.solve (whole P Q) id ↔ (up P ∧ down Q) ∨ (up Q ∧ down P) := by
  rw [retention p q];rw [full p] at a;rw [full q] at b;tauto
theorem twins (p : rooted P) (a : ¬throughout P) :
    ∃ g : ℕ → ℤ, Function.Injective g ∧ ∀ i j, whole P P (g i) = whole P P (g j) := by
  by_cases h : down P
  · have fail : ¬(up P ∨ up P) := fun d => a ((full p).mpr ⟨d.elim id id,h⟩)
    obtain ⟨k,_,t⟩ := upperFail fail
    refine ⟨fun i => -k-(i:ℤ),?_,?_⟩
    · intro i j e;dsimp at e;omega
    · exact fun i j => (Incidence.fibres _ _ _ _).mpr (Or.inr ⟨t _ (by dsimp;omega),t _ (by dsimp;omega)⟩)
  · obtain ⟨k,_,t⟩ := lowerFail (show ¬(down P ∨ down P) from fun d => d.elim h h)
    refine ⟨fun i => k+(i:ℤ),?_,?_⟩
    · intro i j e;dsimp at e;omega
    · exact fun i j => (Incidence.fibres _ _ _ _).mpr (Or.inr ⟨t _ (by dsimp;omega),t _ (by dsimp;omega)⟩)
theorem unlimited {Y : Type} [Finite Y] (p : rooted P) (a : ¬throughout P)
    (tag : ℤ → Y) : ¬Return.solve (fun z => (whole P P z,tag z)) id := by
  intro s;rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at s
  obtain ⟨g,b,e⟩ := twins p a
  have j : Function.Injective (tag ∘ g) := fun i k h => b (s _ _ (Prod.ext (e i k) h))
  have : Finite ℕ := Finite.of_injective _ j
  exact not_finite ℕ
