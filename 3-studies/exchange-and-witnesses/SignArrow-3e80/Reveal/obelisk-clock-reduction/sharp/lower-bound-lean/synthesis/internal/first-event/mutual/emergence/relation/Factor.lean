open Dihedral Direction RelationLine
variable {Y : Type} (R : ℤ → Y)
def descends (u : ℤ → ℤ) := Return.solve R (R ∘ u)
theorem fibres (u : ℤ → ℤ) :
    descends R u ↔ ∀ x y, R x = R y → R (u x) = R (u y) :=
  Obelisk.recovery_iff_constant_on_fibres _ _
def shift (i : ℤ) (x : ℤ) := x+i
def forwardOnly := descends R (shift 1) ∧ ¬descends R (shift (-1))
def broken (a b : ℤ) := a < b ∧ R a ≠ R b ∧ R (a+1) = R (b+1)
theorem collision :
    ¬descends R (shift (-1)) ↔ ∃ a b, broken R a b := by
  rw [fibres]
  constructor
  · intro t
    push Not at t
    obtain ⟨x,y,e,f⟩ := t
    by_cases h : x<y
    · exact ⟨x+ -1,y+ -1,by omega,f,by simp [e]⟩
    · have k : x ≠ y := fun l => f (congrArg _ (congrArg _ l))
      exact ⟨y+ -1,x+ -1,by omega,Ne.symm f,by simp [e]⟩
  · rintro ⟨a,b,_,ne,e⟩ h
    apply ne;simpa [shift] using h _ _ e
theorem carry (h : descends R (shift 1)) {x y : ℤ} (e : R x = R y)
    (t : ℤ) (p : 0 ≤ t) : R (x+t) = R (y+t) := by
  have go (n : ℕ) : R (x+n) = R (y+n) := by
    induction n with
    | zero => simpa using e
    | succ n ih =>
      rw [Nat.cast_succ,← add_assoc,← add_assoc]
      exact (fibres _ _).mp h _ _ ih
  simpa [Int.toNat_of_nonneg p] using go t.toNat
theorem moves (h : forwardOnly R) (k : ℤ) : descends R (shift k) ↔ 0 ≤ k := by
  constructor
  · intro d;by_contra! neg
    apply h.2;rw [fibres]
    intro x y e
    have a := carry R h.1 ((fibres _ _).mp d x y e) (-1-k) (by omega)
    change R (x+k+(-1-k)) = R (y+k+(-1-k)) at a
    rwa [show x+k+(-1-k)=shift (-1) x by unfold shift;omega,
      show y+k+(-1-k)=shift (-1) y by unfold shift;omega] at a
  · exact fun a => (fibres _ _).mpr fun _ _ e => carry R h.1 e k a
theorem menu (h : forwardOnly R) (w : List Bool) :
    descends R (eval step inv w) ↔ ∃ k : ℤ, 0 ≤ k ∧ eval step inv w = rot step inv ^ k := by
  have p (k : ℤ) : ⇑(rot step inv ^ k) = shift k := funext (power k)
  constructor
  · intro d
    rcases normal step inv w with ⟨k,e⟩|⟨k,e⟩
    · rw [e,p] at d;exact ⟨k,(moves R h k).mp d,e⟩
    · rw [e,fibres] at d
      exfalso;apply h.2;rw [fibres]
      intro x y a
      have u := d _ _ ((fibres _ _).mp h.1 _ _ (d _ _ a))
      simp only [shift,reflectionAction] at u ⊢
      rwa [show k-1-(k-1-x+1)=x+ -1 by omega,
           show k-1-(k-1-y+1)=y+ -1 by omega] at u
  · rintro ⟨k,a,e⟩;rw [e,p];exact (moves R h k).mpr a
-- A collision repeats forever to its right. Earlier collisions with different predecessors are impossible.
theorem tail (h : descends R (shift 1)) {a b : ℤ} (j : broken R a b)
    {s t : ℤ} (u : a < s) (v : a < t) (e : R (s+1) = R (t+1)) : R s = R t := by
  have r (x : ℤ) (l : a < x) : R x = R (x+1+(b-a-1)) := by
    have q := carry R h j.2.2 (x-a-1) (by omega)
    rwa [show a+1+(x-a-1)=x by omega,show b+1+(x-a-1)=x+1+(b-a-1) by omega] at q
  rw [r s u,r t v]
  exact carry R h e _ (by have := j.1;omega)
theorem oneMerge (h : descends R (shift 1)) {a b s t : ℤ}
    (j : broken R a b) (k : broken R s t) : a=s ∧ R b = R t := by
  have n : ¬a<s := fun f => k.2.1 (tail R h j f (lt_trans f k.1) k.2.2)
  have m : ¬s<a := fun f => j.2.1 (tail R h k f (lt_trans f j.1) j.2.2)
  have eq : a=s := by omega
  subst s
  exact ⟨rfl,tail R h j j.1 k.1 (j.2.2.symm.trans k.2.2)⟩
theorem split (h : descends R (shift 1)) {a b : ℤ} (j : broken R a b)
    (x y : ℤ) (e : R (x+1) = R (y+1)) (ne : R x ≠ R y) :
    (x=a ∧ R y = R b) ∨ (y=a ∧ R x = R b) := by
  rcases lt_trichotomy x y with p|p|p
  · exact Or.inl (oneMerge R h ⟨p,ne,e⟩ j)
  · exact (ne (congrArg R p)).elim
  · exact Or.inr (oneMerge R h ⟨p,Ne.symm ne,e.symm⟩ j)
theorem repairIff (h : descends R (shift 1)) {a b : ℤ} (j : broken R a b)
    {L : Type} (tag : Y → L) :
    Return.solve (fun x => (R (x+1),tag (R x))) R ↔ tag (R a) ≠ tag (R b) := by
  unfold Return.solve;rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun f e => j.2.1 (f a b (Prod.ext j.2.2 e))
  · intro n x y eq
    obtain ⟨p,q⟩ := Prod.mk.inj eq
    by_contra ne
    rcases split R h j x y p ne with ⟨rfl,g⟩|⟨rfl,g⟩
    · exact n (q.trans (congrArg _ g))
    · exact n (q.symm.trans (congrArg _ g))
theorem oneBit (h : forwardOnly R) :
    (¬Return.solve (fun x => R (x+1)) R) ∧
      ∃ tag : Y → Bool, Return.solve (fun x => (R (x+1),tag (R x))) R := by
  classical
  obtain ⟨a,b,j⟩ := (collision R).mp h.2
  constructor
  · unfold Return.solve;rw [Obelisk.recovery_iff_constant_on_fibres]
    exact fun e => j.2.1 (e a b j.2.2)
  · refine ⟨fun y => decide (y=R b), (repairIff R h.1 j (fun y => decide (y=R b))).mpr ?_⟩
    simp [j.2.1]
-- Recurrence is stated using only equality of the record along future completions.
def recurrent (x : ℤ) := ∃ d : ℤ, 0 < d ∧ R x = R (x+d)
theorem start (h : descends R (shift 1)) {a b : ℤ} (j : broken R a b)
    (x : ℤ) : recurrent R x ↔ a < x := by
  constructor
  · rintro ⟨d,p,e⟩
    by_contra! v
    have u (s : ℤ) (l : x ≤ s) : R s = R (s+d) := by
      have g := carry R h e (s-x) (by omega)
      rwa [show x+(s-x)=s by omega,show x+d+(s-x)=s+d by omega] at g
    have r := carry R h j.2.2 (d-1) (by omega)
    rw [show a+1+(d-1)=a+d by omega,show b+1+(d-1)=b+d by omega] at r
    exact j.2.1 ((u a v).trans (r.trans (u b (le_trans v j.1.le)).symm))
  · intro l
    refine ⟨b-a,by have := j.1;omega,?_⟩
    have e := carry R h j.2.2 (x-a-1) (by omega)
    rwa [show a+1+(x-a-1)=x by omega,show b+1+(x-a-1)=x+(b-a) by omega] at e
theorem readable (h : descends R (shift 1)) : Return.solve R (recurrent R) := by
  unfold Return.solve;rw [Obelisk.recovery_iff_constant_on_fibres]
  intro x y e
  exact propext ⟨fun ⟨d,p,u⟩ => ⟨d,p,e.symm.trans (u.trans (carry R h e d p.le))⟩,
    fun ⟨d,p,u⟩ => ⟨d,p,e.trans (u.trans (carry R h e.symm d p.le))⟩⟩
theorem endogenous (h : forwardOnly R) :
    Return.solve R (recurrent R) ∧ arrow (recurrent R) (shift 1) ∧
    ∃! a, ¬recurrent R a ∧ recurrent R (a+1) := by
  obtain ⟨a,b,j⟩ := (collision R).mp h.2
  have t := start R h.1 j
  refine ⟨readable R h.1,⟨fun x => ?_,a,?_,?_⟩,a,?_,?_⟩
  · rw [t,t];unfold shift;omega
  · rw [t];omega
  · rw [t];unfold shift;omega
  · change ¬recurrent R a ∧ recurrent R (a+1);rw [t,t];omega
  · intro x e;change ¬recurrent R x ∧ recurrent R (x+1) at e;rw [t,t] at e;omega
theorem zeroReset (h : forwardOnly R) (w : List Bool) :
    descends R (eval step inv w) ↔ safe (recurrent R) (eval step inv w) := by
  have q : arrow (recurrent R) (rot step inv) := by
    rw [show ⇑(rot step inv) = shift 1 from funext forward]
    exact (endogenous R h).2.1
  rw [menu R h,exactMenu step inv _ q]
theorem unbounded (h : forwardOnly R) :
    ∃ f : ℕ → ℤ, Function.Injective (R ∘ f) := by
  obtain ⟨a,b,j⟩ := (collision R).mp h.2
  refine ⟨fun n => a-(n:ℤ),?_⟩
  have sep (s t : ℤ) (u : s ≤ a) (v : s < t) (e : R s = R t) : False := by
    apply (not_lt.mpr u) ((start R h.1 j s).mp _)
    exact ⟨t-s,by omega,by rwa [show s+(t-s)=t by omega]⟩
  intro m n e
  change R (a-(m:ℤ)) = R (a-(n:ℤ)) at e
  rcases lt_trichotomy m n with p|p|p
  · exact (sep _ _ (by omega) (by omega) e.symm).elim
  · exact p
  · exact (sep _ _ (by omega) (by omega) e).elim
theorem finiteImpossible [Finite Y] : ¬forwardOnly R := by
  intro h;obtain ⟨f,t⟩ := unbounded R h
  have : Finite ℕ := Finite.of_injective _ t
  exact not_finite ℕ
-- A refinement allowing both directions must retain the full relation.
def orbitProfile (x : ℤ) (i : ℤ) := R (x+i)
theorem separates (h : forwardOnly R) : Function.Injective (orbitProfile R) := by
  obtain ⟨a,b,j⟩ := (collision R).mp h.2
  have p (x y : ℤ) (e : orbitProfile R x = orbitProfile R y) : y ≤ x := by
    by_contra! l
    have s : R (x+(a-x)) = R (y+(a-x)) := congrFun e (a-x)
    rw [show x+(a-x)=a by omega,show y+(a-x)=a+(y-x) by omega] at s
    exact lt_irrefl a ((start R h.1 j a).mp ⟨y-x,by omega,s⟩)
  exact fun _ _ e => le_antisymm (p _ _ e.symm) (p _ _ e)
theorem complete (h : forwardOnly R) {L : Type} (read : ℤ → L) :
    Return.solve read (orbitProfile R) ↔ Function.Injective read := by
  unfold Return.solve;rw [Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun t _ _ e => separates R h (t _ _ e),fun t _ _ e => congrArg _ (t e)⟩
