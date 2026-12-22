import FirstEvent
namespace Extension
open Twin Sensor Coupled
abbrev blank : Registers := (0,0)
variable {H : Type}
def baseMap (R : H × Registers → H × Registers) (z : H) := (R (z,blank)).1
def marked (R : H × Registers → H × Registers) (z : H) := (R (z,blank)).2 ≠ blank
theorem origin (R : H × Registers → H × Registers) (L D : H × Registers → S)
    (lawful : ∀ p, (R p).2 = (advance (L p) p.2.1,advance (D p) p.2.2))
    (p : H × Registers) (h : (R p).2 = blank) : p.2 = blank := by
  rw [lawful] at h
  exact Prod.ext (blankPreimage _ _ (Prod.mk.inj h).1).1 (blankPreimage _ _ (Prod.mk.inj h).2).1
theorem oneBlank (R : H × Registers → H × Registers) (rev : Function.Bijective R)
    (back : ∀ p, (R p).2 = blank → p.2 = blank) (y : H) :
    ∃! z, baseMap R z = y ∧ ¬ marked R z := by
  obtain ⟨⟨z,p⟩,e⟩ := rev.2 (y,blank)
  have a : p = blank := back _ (congrArg Prod.snd e)
  subst p
  refine ⟨z,⟨by simp [baseMap,e],by simp [marked,e]⟩,?_⟩
  rintro w ⟨u,v⟩
  have b : R (w,blank) = (y,blank) := Prod.ext u (not_not.mp v)
  exact Prod.mk.inj (rev.1 (b.trans e.symm)) |>.1
theorem feedback (R : H × Registers → H × Registers) (rev : Function.Bijective R)
    (back : ∀ p, (R p).2 = blank → p.2 = blank) :
    (∃ z, marked R z) ↔ ¬Function.Injective (baseMap R) := by
  constructor
  · rintro ⟨z,h⟩ inj
    obtain ⟨w,⟨e,c⟩,_⟩ := oneBlank R rev back (baseMap R z)
    exact c ((inj e).symm ▸ h)
  · intro bad
    by_contra! a
    apply bad
    intro z w e
    exact (oneBlank R rev back (baseMap R w)).unique ⟨e,a _⟩ ⟨rfl,a _⟩
theorem finite {K : Type} [Finite K] (R : K × Registers → K × Registers)
    (rev : Function.Bijective R) (back : ∀ p, (R p).2 = blank → p.2 = blank) :
    ¬∃ z, marked R z := by
  have onto : Function.Surjective (baseMap R) := by
    intro y
    obtain ⟨w,⟨e,_⟩,_⟩ := oneBlank R rev back y
    exact ⟨_,e⟩
  exact fun e => ((feedback R rev back).mp e) ((Finite.injective_iff_surjective).mpr onto)
-- On the graph the two perfect matchings lift the two coupled pairings.
-- On its complement they use the same fixed-point-free involution.
def allied (x : State) := x.2 = (loaded x.1).2
instance : DecidablePred allied := fun x => inferInstanceAs (Decidable (x.2 = (loaded x.1).2))
def other (x : State) : State := ((Line.flip x.1.1,Line.flip x.1.2),x.2)
lemma otherTwice (x : State) : other (other x) = x := by simp [other,Line.flip]
lemma disjoint (x : State) : allied (other x) ↔ allied x := by
  have a := (Hex.intrinsic Line.flip Line.reflects x.1).2.2
  simp only [allied,other,loaded,a]
def lift (b : Bool) (x : State) : State :=
  if allied x then loaded (joint b x.1) else other x
lemma liftOn (b : Bool) (z : Z) : lift b (loaded z) = loaded (joint b z) :=
  ite_eq_left (show allied (loaded z) from rfl)
theorem pairing (b : Bool) : Function.Involutive (lift b) ∧ ∀ x, lift b x ≠ x := by
  constructor
  · intro x
    by_cases h : allied x
    · have a : x = loaded x.1 := Prod.ext rfl h
      have e (z : Z) : lift b (lift b (loaded z)) = loaded z := by
        rw [liftOn,liftOn,(perfectJoint b).1 _]
      exact (congrArg (fun y => lift b (lift b y)) a).trans ((e _).trans a.symm)
    · have j : lift b x = other x := ite_eq_right h
      rw [j,lift,ite_eq_right (mt (disjoint x).mp h),otherTwice]
  · intro x e
    unfold lift at e
    split at e
    · have a := congrArg Prod.fst e;exact (perfectJoint b).2 x.1 a
    · have a := congrArg (fun w : State => w.1.1.2) e
      simp [other,Line.flip] at a
def system (x : State) := lift true (lift false x)
def send (x : State) := if allied x then pulse x.1 else none
theorem reversible : Function.Bijective system :=
  (pairing true).1.bijective.comp (pairing false).1.bijective
theorem acts (z : Z) : system (loaded z) = loaded (go z) := by
  rw [system,liftOn,liftOn];rfl
theorem fixed (x : State) (h : ¬allied x) : system x = x := by
  have j : lift false x = other x := ite_eq_right h
  rw [system,j,lift,ite_eq_right (mt (disjoint x).mp h),otherTwice]
theorem lawful (x : State) : (system x).2 = gate (send x) x.2 := by
  by_cases h : allied x
  · have a : x = loaded x.1 := Prod.ext rfl h
    have e (z : Z) : (system (loaded z)).2 = gate (send (loaded z)) (loaded z).2 := by
      rw [acts,← simulate,send,ite_eq_left (show allied (loaded z) from rfl)];rfl
    rw [a];exact e _
  · rw [fixed _ h,send,ite_eq_right h];rfl
theorem onGraph (z : Z) (i : ℕ) : system^[i] (loaded z) = loaded (go^[i] z) := by
  induction i with
  | zero => rfl
  | succ i ih => rw [Function.iterate_succ_apply',Function.iterate_succ_apply',ih,acts]
theorem follows (k i : ℕ) (b : Bool) :
    let p := (system^[i] (loaded (start k b))).2
    Cost.corner p.1 = (if i < k+1 then Centers.full else Centers.update Centers.full b) ∧
    Cost.corner p.2 = Cost.corner p.1 := by
  have a := readout (start k b) i
  rw [onGraph,← trajectory]
  simp only [(parallelView _ _).1,history] at a
  exact ⟨a.1,a.2.trans a.1.symm⟩
theorem concrete : marked system (start 0 false) ∧
    baseMap system (start 0 false) = baseMap system (go (start 0 false)) ∧
    ¬marked system (go (start 0 false)) := by
  unfold marked baseMap
  decide +kernel
theorem lostProjection {Y : Type} (tag : Z → Y) :
    Return.solve (fun z => (baseMap system z,tag z)) id ↔
      Function.Injective (fun z => (baseMap system z,tag z)) := by
  unfold Return.solve;rw [Obelisk.recovery_iff_constant_on_fibres];rfl
theorem oneBit : Return.solve (fun z => (baseMap system z,(send (z,blank)).isSome)) id ∧
    ¬ Return.solve (fun z => (baseMap system z,())) id := by
  rw [lostProjection,lostProjection]
  constructor
  · rintro z w e
    obtain ⟨a,h⟩ := Prod.mk.inj e
    have tr (u : Z) (g : (send (u,blank)).isSome = true) : baseMap system u = go u := by
      by_cases b : allied (u,blank)
      · have j : (u,blank) = loaded u := Prod.ext rfl b
        unfold baseMap;rw [j,acts];rfl
      · simp [send,b] at g
    have fl (u : Z) (g : (send (u,blank)).isSome = false) :
        (system (u,blank)).2 = blank := by
      have j : send (u,blank) = none := by
        cases e : send (u,blank) <;> simp [e] at g ⊢
      rw [lawful,j];rfl
    cases j : (send (z,blank)).isSome with
    | true => rw [tr z j,tr w (h.symm.trans j)] at a;exact reversibleGo.1 a
    | false =>
      have e' : system (z,blank) = system (w,blank) :=
        Prod.ext a ((fl z j).trans (fl w (h.symm.trans j)).symm)
      exact (Prod.mk.inj (reversible.1 e')).1
  · intro inj
    have j : start 0 false = go (start 0 false) := inj (Prod.ext concrete.2.1 rfl)
    exact neverStops _ j.symm
def flag (z : Z) := decide ((system (z,blank)).2.1 ≠ 0)
theorem readable (z : Z) : flag z = (send (z,blank)).isSome := by
  unfold flag
  rw [lawful]
  exact (by decide +kernel : ∀ s, decide ((gate s blank).1 ≠ 0) = s.isSome) _
theorem minimum :
    Return.solve (fun z => (baseMap system z,flag z)) id ∧
      ¬ Return.solve (fun z => (baseMap system z,())) id := by
  simp only [readable];exact oneBit
theorem loss (z : Z) : marked system z ↔ flag z = true := by
  unfold marked flag
  rw [lawful]
  exact (by decide +kernel : ∀ s, gate s blank ≠ blank ↔ decide ((gate s blank).1 ≠ 0) = true) _
-- audit lines
#print axioms origin
#print axioms oneBlank
#print axioms feedback
#print axioms finite
#print axioms otherTwice
#print axioms disjoint
#print axioms liftOn
#print axioms pairing
#print axioms reversible
#print axioms acts
#print axioms fixed
#print axioms lawful
#print axioms onGraph
#print axioms follows
#print axioms concrete
#print axioms lostProjection
#print axioms oneBit
#print axioms readable
#print axioms minimum
#print axioms loss
