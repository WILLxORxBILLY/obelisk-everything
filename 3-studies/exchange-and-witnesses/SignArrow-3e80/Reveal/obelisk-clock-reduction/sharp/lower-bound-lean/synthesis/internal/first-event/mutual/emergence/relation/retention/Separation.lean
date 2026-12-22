open Incidence
def bounded (P : Domain) := ∃ k : ℤ, ∀ i, P i → k ≤ i
def throughout (P : Domain) := ∀ i, P i
def connected (P : Domain) := ∀ a b c, P a → a ≤ b → b ≤ c → P c → P b
def split (P Q : Domain) := ∃ z, ¬sees P Q z
variable (P Q : Domain)
theorem noCross (z : ℤ) (p : ¬sees P Q z) :
    ¬∃ x y a, whole P Q z false true x y a := mt (cross _ _ _).mpr p
theorem swap (z : ℤ) : sees P Q z ↔ sees Q P z := by
  constructor <;> rintro ⟨i,j,u,v,l,h⟩ <;> exact ⟨j,i,v,u,by omega,by omega⟩
theorem anchored (q : hasRay Q) (z : ℤ) (s : ¬sees P Q z) :
    ∀ i, P i → -2*z < i := by
  intro i a
  by_contra! e
  exact s ⟨i,-2*z-i,a,q _ (by omega),by omega,by omega⟩
theorem far (p : bounded P) (q : bounded Q) :
    ∃ k : ℤ, ∀ z, k ≤ z → ¬sees P Q z := by
  obtain ⟨a,u⟩ := p;obtain ⟨b,v⟩ := q
  refine ⟨max 0 (1-a-b),?_⟩
  rintro z t ⟨i,j,l,r,_,g⟩
  have := u i l;have := v j r;omega
theorem equivalent (p : hasRay P) (q : hasRay Q) :
    split P Q ↔ bounded P ∧ bounded Q := by
  constructor
  · rintro ⟨z,e⟩
    exact ⟨⟨-2*z,fun i h => (anchored P Q q z e i h).le⟩,
      ⟨-2*z,fun i h => (anchored Q P p z (mt (swap P Q z).mpr e) i h).le⟩⟩
  · rintro ⟨a,b⟩
    obtain ⟨k,t⟩ := far P Q a b;exact ⟨k,t k le_rfl⟩
theorem infiniteFibre (p : hasRay P) (q : hasRay Q) (s : split P Q) :
    ∃ k : ℤ, ∀ i j : ℕ, whole P Q (k+i) = whole P Q (k+j) := by
  obtain ⟨a,b⟩ := (equivalent P Q p q).mp s
  obtain ⟨k,t⟩ := far P Q a b
  exact ⟨k,fun i j => (fibres _ _ _ _).mpr (Or.inr ⟨t _ (by omega),t _ (by omega)⟩)⟩
theorem recovery (p : hasRay P) (q : hasRay Q) :
    Return.solve (whole P Q) id ↔ ¬split P Q := by
  unfold Return.solve;rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro r a
    obtain ⟨k,e⟩ := infiniteFibre P Q p q a
    have x : k+(0:ℕ) = k+(1:ℕ) := r _ _ (e 0 1)
    omega
  · intro a z w e
    exact pin e (by by_contra n;exact a ⟨z,n⟩)
theorem proper (p : hasRay P) (u : connected P) :
    bounded P ↔ ¬throughout P := by
  constructor
  · rintro ⟨i,h⟩ e;have := h (i-1) (e _);omega
  · intro h
    unfold throughout at h;push Not at h
    obtain ⟨i,b⟩ := h
    refine ⟨i,fun k r => ?_⟩
    by_contra! j
    exact b (u k i (max i 0) r j.le (by omega) (p _ (by omega)))
theorem complete (p : hasRay P) (q : hasRay Q) (u : connected P) (v : connected Q) :
    Return.solve (whole P Q) id ↔ throughout P ∨ throughout Q := by
  rw [recovery P Q p q,equivalent P Q p q,proper P p u,proper Q q v]
  tauto
theorem anyDecoder {Y : Type} (p : hasRay P) (q : hasRay Q) (s : split P Q)
    (r : ℤ → Y) (legit : Return.solve (whole P Q) r) :
    ¬Return.solve r id := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at legit ⊢
  intro f
  apply (recovery P Q p q).mp _ s
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  exact fun _ _ e => f _ _ (legit _ _ e)
theorem repair {Y : Type} (r : ℤ → Y) :
    Return.solve (fun z => (whole P Q z,r z)) id ↔
    ∀ z w, ¬sees P Q z → ¬sees P Q w → r z = r w → z=w := by
  unfold Return.solve;rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun h z w a b e => h _ _ (Prod.ext ((fibres _ _ _ _).mpr (Or.inr ⟨a,b⟩)) e)
  · intro h z w e
    obtain ⟨m,g⟩ := Prod.mk.inj e
    rcases (fibres _ _ _ _).mp m with l|⟨l,t⟩
    · exact l
    · exact h _ _ l t g
theorem noFiniteRepair {Y : Type} [Finite Y] (p : hasRay P) (q : hasRay Q)
    (s : split P Q) (r : ℤ → Y) : ¬Return.solve (fun z => (whole P Q z,r z)) id := by
  intro f
  obtain ⟨k,e⟩ := infiniteFibre P Q p q s
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at f
  have h : Function.Injective (fun i : ℕ => r (k+i)) := by
    intro i j a
    have l : k+i=k+j := f _ _ (Prod.ext (e i j) a)
    omega
  have : Finite ℕ := Finite.of_injective _ h
  exact not_finite ℕ
theorem countableRepair : Return.solve (fun z => (whole P Q z,z)) id :=
  (repair P Q id).mpr fun _ _ _ _ e => e
