import RefControl

/-! The operational conclusion uses a faithful join, actual projections, product closure and a response to order on each arm. Calibration, recognition, and the extra bit in the adverse case are derived. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference
open Privilege Joint Circuit.Routes Auxiliary
set_option maxHeartbeats 12000000
set_option maxRecDepth 6000
set_option synthInstance.maxSize 4096
variable {m : Return.Machine} {x : Point} {c e : Kit} {k : Bool} {A : Dec}
variable {P : Chart} {i : Fin 4} {j l : Key} {b : Bool} {u v w r : Path} {f : Depth}
variable {L R : Path → Path}
variable {F : Bulk} {z₀ : G} {a₀ : Fin 4} {l₀ : I}
theorem fix_both (D : Data P k) (q : Quotients c e k) (B : Band P j b)
    (rect : Rectangle P) (h : FeetAt P L R) (fit : Fits c e L r) :
    Common c e (sideBit j) ∧ Patch P c e r (sideBit j) ∧
    ¬Recovers (SharedEven c e r) (EqualFeet P) ∧
    (∀ u v, addBit (left P) (sideBit j) u = addBit (left P) (sideBit j) v ↔ Equivalent c u v) ∧
    (∀ u v, addBit (right P) (sideBit j) u = addBit (right P) (sideBit j) v ↔ Equivalent e u v) ∧
    ∀ {Y : Type} (z : Path → Y), Common c e z →
      (Patch P c e r z ↔ Recovers z (sideBit j)) ∧
      (Patch P c e r z → ¬Recovers (left P) z ∧ ¬Recovers (right P) z) := by
  obtain ⟨s,t,n,m,_,fold⟩ := grid_rank D h B rect
  obtain ⟨l,y⟩ := legs h
  have leftF w := (fold w).1
  have rightF w := (fold w).2
  have hit := (recognize_band q B l n leftF).2 r fit
  obtain ⟨com,p,bad⟩ := compulsory q fit.1 hit
  refine ⟨com,p,bad,fun u v => (restore D l D.first n leftF u v).trans (q.1 u v).symm,
    fun u v => (restore D y D.second m rightF u v).trans (q.2 u v).symm,?_⟩
  intro Y z c
  have need := minimum q fit.1 hit c
  refine ⟨need,fun g => ⟨?_,?_⟩⟩
  · obtain ⟨v,e,d,_⟩ := everywhere D l D.first B n leftF []
    exact fun u => d (criterion.mp (need.mp g) v [] (criterion.mp u v [] e))
  · obtain ⟨v,e,d,_⟩ := everywhere D y D.second B m rightF []
    exact fun u => d (criterion.mp (need.mp g) v [] (criterion.mp u v [] e))

def SoundFits (P : Chart) (c e : Kit) (L : Path → Path) :=
  (∃ r, Fits c e L r) ∧ ∀ r, Fits c e L r → ∀ w, EqualFeet P w ↔ SharedEven c e r w

theorem one_fitted (hf : Blind F) (hz : Central z₀) (a : aa z₀ = 1)
    (ha : Decorates F z₀ a₀ l₀ A) (r : Reuse m x) (u : Candidate m x A c e P)
    (h : FeetAt P L R) :
    (OneReference P c e ↔ SoundFits P c e L) ∧
    (OneReference P c e ↔ SoundFits P c e R) := by
  obtain ⟨_,_,T,_,_,_,eq,_,shape,grid⟩ := axis_criterion hf hz a ha r u
  have more (z : OneReference P c e) : SoundFits P c e L ∧ SoundFits P c e R := by
    obtain ⟨_,g⟩ := shape.mp (eq.mpr z)
    obtain ⟨J,p,d,cl,_⟩ := u
    obtain ⟨_,v,C⟩ := exact_gap r J T p d cl (grid.mp (eq.mpr z))
    obtain ⟨l,x⟩ := recognize_graph v g (legs h).1 C
    obtain ⟨y,t⟩ := recognize_graph v g (legs h).2 C
    exact ⟨⟨l.1,x⟩,⟨y.1,t⟩⟩
  have less {T} (v : SoundFits P c e T) : OneReference P c e := by
    obtain ⟨w,q⟩ := v.1
    exact ⟨w,q.1,fun i => (v.2 w q i).mpr⟩
  exact ⟨⟨fun z => (more z).1,less⟩,⟨fun z => (more z).2,less⟩⟩

theorem result (hf : Blind F) (hz : Central z₀) (a : aa z₀ = 1)
    (ha : Decorates F z₀ a₀ l₀ A) (r : Reuse m x) (J : Join m x A P c e)
    (p : FaithfulPoint m x P) (d : Feet P) (cl : FlatProduct P)
    (l : OrderTest (left P)) (y : OrderTest (right P)) :
    (∃ L R, FeetAt P L R) ∧
    (∀ L R, FeetAt P L R → Recognizes P c e L ∧ Recognizes P c e R ∧
      (SoundFits P c e L ↔ OneOrder P) ∧ (SoundFits P c e R ↔ OneDepth P)) ∧
    ¬∀ r, parity r = false → ∀ w, SharedEven c e r w → EqualFeet P w := by
  obtain ⟨reg,_,T,k,q⟩ := responsive_data hf hz a ha r J p l y
  have u := candidate_from_regular reg T r J p d cl
  obtain ⟨o,i⟩ := local_iff hf hz a ha r u
  refine ⟨selections d,fun L R h => ?_,not_every reg q J p⟩
  obtain ⟨g,t⟩ := recognition hf hz a ha r u h
  obtain ⟨v,w⟩ := one_fitted hf hz a ha r u h
  exact ⟨g,t,v.symm.trans o,w.symm.trans i⟩

open Return in
theorem sharp (x : Point) (w : Path) :
    Reuse example16 x ∧ ∃ A c e, Decorates twist tt 0 0 A ∧ Table A H ∧
      (∃ P Q, Candidate example16 x A c e P ∧ Candidate example16 x A c e Q ∧
        SameSample P Q w ∧ ∃ j, EqualFeet P [j] ∧ ¬EqualFeet Q [j]) ∧
      ∀ j b, ∃ P, Candidate example16 x A c e P ∧ Band P j b ∧
        ¬OneReference P c e ∧ ¬OneOrder P ∧ ¬OneDepth P := by
  obtain ⟨r,_,A,c,e,h,T,q,g,y⟩ := same_machine x
  obtain ⟨i,t,v,d⟩ := one_insufficient w
  refine ⟨r,A,c,e,h,T,⟨_,_,(g i).1,(g t).1,v,d⟩,fun j b => ?_⟩
  obtain ⟨u,_,_,n,_⟩ := y j b
  have l := local_iff TwistStudy.controls.2.1 (z₀ := tt) (by unfold Central; decide) (by decide) h r u
  exact ⟨_,u,band_model false j b,n,mt l.1.mpr n,mt l.2.mpr n⟩

variable {Y : Type} {z : Path → Y} {o : Bool} {s : Fin 4}

/-- The same side information is supplied separately to each depth. -/
def Ready (f : Depth) (z : Path → Y) :=
  Recovers (fun w => (f w,z w)) (nextRecord f)

theorem future_iff (h : Reads o f) :
    Ready f z ↔ ∀ t : Path, Recovers (fun w => (f w,z w)) (fun w => f (t++w)) := by
  constructor
  · intro a t
    exact criterion.mpr fun u v e => (context_exact h u v).mpr
      ((step_equiv h u v).mp (criterion.mp a u v e)) t
  · intro a
    exact criterion.mpr fun u v e => (step_equiv h u v).mpr
      ((context_exact h u v).mp (fun t => criterion.mp (a t) u v e))

theorem blocks_equal (D : Data P k) (B : Band P j b) (d : Leg P f L) (a : Reads o f)
    (fold : ∀ w, visibleAt (L w) = foldTo j s (visibleAt w))
    (read : Recovers visibleAt z) (ok : Ready f z) (y : z u = z v)
    (same : foldTo j s (visibleAt u) = foldTo j s (visibleAt v)) :
    visibleAt u = visibleAt v := by
  obtain ⟨w,m,g⟩ := twin_sign D d B fold a u _ same
  have e : z w = z u := (criterion.mp read _ _ m).trans y.symm
  have l := (step_equiv a w u).mp (criterion.mp ok w u (Prod.ext g e))
  exact (vis_of_output l).symm.trans m

theorem patch_iff_ready (D : Data P k) (q : Quotients c e k) (B : Band P j b)
    (rect : Rectangle P) (h : FeetAt P L R) (fit : Fits c e L r) (com : Common c e z) :
    Patch P c e r z ↔ Ready (left P) z ∧ Ready (right P) z := by
  obtain ⟨s,t,n,m,ne,fold⟩ := grid_rank D h B rect
  obtain ⟨l,y⟩ := legs h
  obtain ⟨_,_,_,a,g,all⟩ := fix_both D q B rect h fit
  rw [(all z com).1]
  constructor
  · intro read
    constructor
    · apply criterion.mpr
      intro u v e
      apply (step_equiv D.first _ _).mpr
      apply (q.1 _ _).mp
      exact (a u v).mp (Prod.ext (congrArg (@Prod.fst Rat Y) e)
        (criterion.mp read _ _ (congrArg Prod.snd e)))
    · apply criterion.mpr
      intro u v e
      apply (step_equiv D.second _ _).mpr
      apply (q.2 _ _).mp
      exact (g u v).mp (Prod.ext (congrArg (@Prod.fst Rat Y) e)
        (criterion.mp read _ _ (congrArg Prod.snd e)))
  · rintro ⟨good,other⟩
    apply criterion.mpr
    intro u v e
    have byV := (common_data q).mp com
    have table : ∀ j s t x y, ¬onLine j s → ¬onLine j t → s ≠ t →
        Two.chi x (axis j) ≠ Two.chi y (axis j) →
        foldTo j s x = foldTo j s y ∨ foldTo j t x = foldTo j t y := by
      unfold onLine; decide +kernel
    apply Classical.byContradiction
    intro bad
    apply bad
    have eq : visibleAt u = visibleAt v := by
      rcases table j s t (visibleAt u) (visibleAt v) n m ne bad with i|i
      · exact blocks_equal D B l D.first (fun w => (fold w).1) byV good e i
      · exact blocks_equal D B y D.second (fun w => (fold w).2) byV other e i
    unfold sideBit; rw [eq]

theorem unique_bit {z : Path → Bool} (recov : Recovers z (sideBit j)) :
    z = sideBit j ∨ z = fun w => !(sideBit j w) := by
  have split (w) : z w = z [] ∨ z w = z [j+1] := by
    have d : z [] ≠ z [j+1] := fun h =>
      (by decide : ∀ j : Key, sideBit j [] ≠ sideBit j [j+1]) _ (criterion.mp recov _ _ h)
    exact (by decide : ∀ a b c : Bool, b ≠ c → a = b ∨ a = c) _ _ _ d
  have y (w) : z w = (z [] ^^ sideBit j w) := by
    rcases split w with e|e
    · rw [e,criterion.mp recov _ _ e]
      exact (by decide : ∀ j b, b = (b ^^ sideBit j [])) _ _
    · have d : z [] ≠ z [j+1] := fun h =>
        (by decide : ∀ j : Key, sideBit j [] ≠ sideBit j [j+1]) _ (criterion.mp recov _ _ h)
      rw [e,criterion.mp recov _ _ e]
      exact (by decide : ∀ j : Key, ∀ a b, a ≠ b → b = (a ^^ sideBit j [j+1])) j _ _ d
  cases a : z [] with
  | false => exact .inl (funext fun w => by simpa [a] using y w)
  | true => exact .inr (funext fun w => by simpa [a] using y w)

/-- The native recovery problem on every qualifying chart, without a case
assumption. On a graph the three conditions hold even with constant z. -/
theorem recovery_bridge (hf : Blind F) (hz : Central z₀) (a : aa z₀ = 1)
    (ha : Decorates F z₀ a₀ l₀ A) (reuse : Reuse m x) (u : Candidate m x A c e P)
    (h : FeetAt P L R) (fit : Fits c e L r) (com : Common c e z) :
    (Patch P c e r z ↔ Ready (left P) z ∧ Ready (right P) z) ∧
    (Patch P c e r z ↔ ∀ t : Path,
      Recovers (fun w => (left P w,z w)) (fun w => left P (t++w)) ∧
      Recovers (fun w => (right P w,z w)) (fun w => right P (t++w))) := by
  obtain ⟨reg,_,T,k,q,_⟩ := axis_criterion hf hz a ha reuse u
  obtain ⟨J,p,d,cl,_,_,um,_⟩ := u
  have D := observed reg J q p
  have one : Patch P c e r z ↔ Ready (left P) z ∧ Ready (right P) z := by
    rcases six_or_four hf hz a ha reuse J p d cl (recut um) with
      ⟨rect,_,_,_,B,_⟩|⟨gap,_,_,_,g⟩
    · exact patch_iff_ready D q B rect h fit com
    · obtain ⟨_,v,C⟩ := exact_gap reuse J T p d cl gap
      have testEq := (recognize_graph v g (legs h).1 C).2 r fit
      have M := observed reg J v p
      have good : Patch P c e r z := by
        apply criterion.mpr
        intro a b eq
        exact (propext (testEq a)).trans ((congrArg Prod.fst eq).trans (propext (testEq b)).symm)
      exact iff_of_true good ⟨criterion.mpr fun a b e =>
        (step_equiv M.first a b).mpr ((C.1 a b).mp (congrArg Prod.fst e)),
        criterion.mpr fun a b e =>
        (step_equiv M.second a b).mpr ((C.2 a b).mp (congrArg Prod.fst e))⟩
  exact ⟨one,one.trans (by rw [future_iff D.first,future_iff D.second]; exact ⟨fun a t => ⟨a.1 t,a.2 t⟩,fun a => ⟨fun t => (a t).1,fun t => (a t).2⟩⟩)⟩

#print axioms fix_both
#print axioms one_fitted
#print axioms result
#print axioms sharp
#print axioms future_iff
#print axioms blocks_equal
#print axioms patch_iff_ready
#print axioms unique_bit
#print axioms recovery_bridge
end TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference
