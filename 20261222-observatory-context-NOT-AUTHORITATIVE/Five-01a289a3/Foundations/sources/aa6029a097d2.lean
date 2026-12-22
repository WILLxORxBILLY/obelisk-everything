import AxisAny

/-! The extension theorem for order-sensitive fields needs no invariance, optimisation, product law or foot closure. With product and foot closure the existing classification applies, and a product-closed extension can always be chosen. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian
open Privilege Joint Circuit.Routes Auxiliary
set_option maxHeartbeats 12000000
set_option maxRecDepth 6000
variable {m : Return.Machine} {x : Point} {c e : Kit} {k : Bool} {A : Dec}
variable {P : Chart} {i : Fin 4} {j : Key} {b : Bool}
variable {F : Bulk} {z₀ : G} {a₀ : Fin 4} {l₀ : I}

theorem extension_iff (reg : m.Regular) (q : Quotients c e k) (tab : Table A H)
    (J : Join m x A P c e) (p : FaithfulPoint m x P) (f : Pattern) :
    Compatible P f ↔ ∃ Q, Join m x A Q c e ∧ FaithfulPoint m x Q ∧ Feet Q ∧
      ExtendsPoints P Q ∧ TotalPattern Q f ∧ Runs Q := by
  constructor
  · intro h
    obtain ⟨K,g,_⟩ := adjusted_join reg q J p f
    have inc (w : Path) (d : EqualFeet (changeReading P f) w) : Graph 0 (home w) := by
      have e := (adjusted_graph f (adjusted f w)).mpr (h _ d)
      rwa [adjusted,reach,adjusted,reach,twice_adjust] at e
    obtain ⟨R,cand,old,shape,_⟩ := extend_to reg q tab K g inc
    obtain ⟨L,t,d⟩ := adjusted_join reg q cand.1 cand.2.1 f
    have full : TotalPattern (changeReading R f) f := by
      intro w
      change EqualFeet R (adjusted f w) ↔ _
      rw [together,shape,adjusted_graph]
    have lift (w : Path) (a : EqualFeet P w) : EqualFeet (changeReading P f) (adjusted f w) := by
      unfold EqualFeet; rw [twice_read reg J]; exact a
    have row (w : Path) : left (changeReading P f) (adjusted f w) = left P w := by
      unfold left; rw [twice_read reg J]
    have col (w : Path) : right (changeReading P f) (adjusted f w) = right P w := by
      unfold right; rw [twice_read reg J]
    refine ⟨_,L,t,d cand.2.2.1,⟨?_,?_,?_⟩,full,any_run full⟩
    · exact fun w a => (old.1 _ (lift w a)).trans (twice_read reg J f w)
    · intro u v a
      exact (row u).symm.trans ((old.2.1 (adjusted f u) (adjusted f v) a).trans (row v))
    · intro u v a
      exact (col u).symm.trans ((old.2.2 (adjusted f u) (adjusted f v) a).trans (col v))
  · rintro ⟨Q,_,_,_,o,y,_⟩ w d
    apply (y w).mp
    unfold EqualFeet; rw [o.1 _ d]; exact d

theorem without_closure (hf : Blind F) (hz : Central z₀) (a : aa z₀ = 1)
    (ha : Decorates F z₀ a₀ l₀ A) (r : Reuse m x) (J : Join m x A P c e)
    (p : FaithfulPoint m x P) (l : OrderTest (left P)) (y : OrderTest (right P)) :
    ∃ Q, Join m x A Q c e ∧ FaithfulPoint m x Q ∧ Feet Q ∧
      ExtendsPoints P Q ∧ TwoAxes Q ∧ (∀ j, Arrives Q j) ∧ Runs Q := by
  obtain ⟨reg,_,tab,k,q⟩ := responsive_data hf hz a ha r J p l y
  obtain ⟨f,h⟩ := partial_pattern reg q J p
  obtain ⟨Q,K,b,d,t,_,run⟩ := (extension_iff reg q tab J p f).mp h
  exact ⟨Q,K,b,d,t,run_two run,fun j => seen_arrives ((run 0 false).2 j),run⟩

theorem candidate_from_regular (reg : m.Regular) (tab : Table A H)
    (r : Reuse m x) (J : Join m x A P c e) (p : FaithfulPoint m x P)
    (d : Feet P) (cl : FlatProduct P) : Candidate m x A c e P := by
  have seam : ∃ w, SameSeam P w := by
    by_cases g : Rectangle P
    · obtain ⟨_,_,b⟩ := full_band reg r J tab p d cl g
      exact (band_port b).2
    · obtain ⟨_,_,z⟩ := exact_gap r J tab p d cl g
      obtain ⟨_,s⟩ := graph_eq z d cl (has_off (t := true) r J tab p)
      exact ⟨_,shape_seam s⟩
  obtain ⟨w,seamEq⟩ := seam
  have cut := seam_cut seamEq
  have mr := (marked_iff (t := true) J tab).mpr ⟨(relation seamEq _).mpr rfl,cl⟩
  have um := (unmarked_iff (t := true) J tab mr).mpr cut
  obtain ⟨u,v,f,g,n⟩ := motion (t := true) r J tab p cut
    (fun x => fewer_sixteen x d (wide_faithful r p))
  refine ⟨J,p,d,cl,⟨u,v,fun eq => n ?_⟩,⟨u,v,fun eq => n ?_⟩,um,w,seamEq⟩
  · exact (ext _ _ _).mpr ⟨eq,(Eq.symm f).trans (eq.trans g)⟩
  · exact (ext _ _ _).mpr ⟨(Eq.trans f eq).trans (Eq.symm g),eq⟩

theorem closed_ability (hf : Blind F) (hz : Central z₀) (a : aa z₀ = 1)
    (ha : Decorates F z₀ a₀ l₀ A) (r : Reuse m x) (J : Join m x A P c e)
    (p : FaithfulPoint m x P) (d : Feet P) (cl : FlatProduct P) :
    (OrderTest (left P) ∧ OrderTest (right P) ↔
      ∃ Q, Candidate m x A c e Q ∧ ExtendsPoints P Q ∧ TwoAxes Q ∧
        (∀ j, Arrives Q j) ∧ Runs Q ∧ OneReference Q c e) ∧
    (Cut P ↔ OrderTest (left P) ∧ OrderTest (right P)) := by
  have ok (g : m.Regular) (T : Table A H) := candidate_from_regular g T r J p d cl
  have build (u : OrderTest (left P) ∧ OrderTest (right P)) : Candidate m x A c e P := by
    obtain ⟨reg,_,T,_⟩ := responsive_data hf hz a ha r J p u.1 u.2
    exact ok reg T
  have read (h : Candidate m x A c e P) : OrderTest (left P) ∧ OrderTest (right P) :=
    ⟨h.2.2.2.2.1,h.2.2.2.2.2.1⟩
  refine ⟨⟨fun u => fields_can hf hz a ha r (build u),?_⟩,⟨?_,fun u =>
    recut (build u).2.2.2.2.2.2.1⟩⟩
  · rintro ⟨Q,v,_⟩
    obtain ⟨reg,_,T,_⟩ := axis_criterion hf hz a ha r v
    exact read (ok reg T)
  · intro cut
    obtain ⟨_,tab⟩ := available F hf z₀ hz a a₀ l₀ ha
    have g := ((options_iff F hf z₀ hz a a₀ l₀ ha r).mp
      (by_cut r J tab p cut (.inl d))).1
    exact read (ok g (projected_class hf hz a ha r J cl p d).2.1)

-- A single equation can implement any choice of the four bits. The square
-- contributes one exactly off zero, the reference contributes a character.
def comparator (i : Fin 4) (b c : Bool) : Experiment :=
  .seq (.fixed (if b then 2 else 0))
    (.seq (if c then .seq .first .first else .fixed 0) (slideE (probeAt i)))

def prediction (i : Fin 4) (b c : Bool) (v : Fin 4) :=
  b ^^ (c && (v != 0)) ^^ character i v

theorem catalogue (f : Pattern) : ∃ a : Experiment, ∀ k g,
    signal k a g = 0 ↔ f (Context.visible g) = decide (aa g = 1) := by
  have basis : ∀ p q r s : Bool, ∃ i b c, prediction i b c 0 = p ∧ prediction i b c 1 = q ∧
      prediction i b c 2 = r ∧ prediction i b c 3 = s := by decide +kernel
  have eq : ∀ i b c k g, signal k (comparator i b c) g = 0 ↔
      prediction i b c (Context.visible g) = decide (aa g = 1) := by decide +kernel
  obtain ⟨i,b,c,z,l,m,n⟩ := basis (f 0) (f 1) (f 2) (f 3)
  have same (v : Fin 4) : prediction i b c v = f v := by
    rcases (by decide : ∀ t : Fin 4, t = 0 ∨ t = 1 ∨ t = 2 ∨ t = 3) v with rfl|rfl|rfl|rfl
    · exact z
    · exact l
    · exact m
    · exact n
  exact ⟨comparator i b c,fun k g => by rw [eq,same]⟩

theorem pattern_test {f : Pattern} (h : TotalPattern P f) (k : Bool) : Certificate P k := by
  obtain ⟨a,t⟩ := catalogue f
  have y (w : Path) : EqualFeet P w ↔ signal k a (home w) = 0 := by
    rw [h,t,parity_home]; rfl
  have hit : ∃ g, f (Context.visible g) = decide (aa g = 1) := by
    cases v : f 0
    · exact ⟨0,v⟩
    · exact ⟨tt,v⟩
  obtain ⟨g,v⟩ := hit
  exact ⟨a,fun w => (y w).mpr,spell g,by rw [reach,t]; exact v⟩

theorem single_iff_total (reg : m.Regular) (q : Quotients c e k)
    (J : Join m x A P c e) (p : FaithfulPoint m x P) :
    Certificate P k ↔ ∃ f, TotalPattern P f := by
  refine ⟨?_,fun ⟨_,h⟩ => pattern_test h k⟩
  rintro ⟨a,d,w,y⟩
  obtain ⟨f,h⟩ := partial_pattern reg q J p
  have s := contact_signs J reg q p d y
  refine ⟨f,fun v => ⟨h v,fun eq => ?_⟩⟩
  apply Classical.byContradiction
  intro n
  have a' : signal k a (gmul tt (home v)) = 0 :=
    (contact_toggle k s y _).mpr (fun z => n (d v z))
  have e := h (spell (gmul tt (home v))) (d _ (by rwa [reach]))
  have diff : ∀ g, Context.visible (gmul tt g) = Context.visible g ∧
      decide (aa (gmul tt g) = 1) ≠ decide (aa g = 1) := by decide +kernel
  unfold visibleAt at e eq
  rw [parity_home,reach,(diff _).1,eq,parity_home] at e
  exact (diff _).2 e.symm

theorem realized_comparison (hf : Blind F) (hz : Central z₀) (a : aa z₀ = 1)
    (ha : Decorates F z₀ a₀ l₀ A) (r : Reuse m x) (J : Join m x A P c e)
    (p : FaithfulPoint m x P) (l : OrderTest (left P)) (y : OrderTest (right P)) :
    ∃ k, Quotients c e k ∧ ∃ Q, Join m x A Q c e ∧ FaithfulPoint m x Q ∧ Feet Q ∧
      ExtendsPoints P Q ∧ TwoAxes Q ∧ Runs Q ∧ ∃ a, Detects Q k a := by
  obtain ⟨reg,_,tab,k,q⟩ := responsive_data hf hz a ha r J p l y
  obtain ⟨f,h⟩ := partial_pattern reg q J p
  obtain ⟨Q,K,b,d,t,full,run⟩ := (extension_iff reg q tab J p f).mp h
  obtain ⟨z,u,_,g⟩ := pattern_test full k
  exact ⟨k,q,Q,K,b,d,t,run_two run,run,z,complete_test K reg q b u g⟩

#print axioms extension_iff
#print axioms catalogue
#print axioms pattern_test
#print axioms single_iff_total
#print axioms realized_comparison
#print axioms without_closure
#print axioms candidate_from_regular
theorem old_readings {Q : Chart} (v : ExtendsPoints P Q) :
    Recovers (left Q) (left P) ∧ Recovers (right Q) (right P) :=
  ⟨criterion.mpr v.2.1,criterion.mpr v.2.2⟩

theorem total_closed {f : Pattern} (full : TotalPattern P f) :
    FlatProduct P ↔ ∃ i, f = character i := by
  have witness (x : Fin 4) : ∃ w, visibleAt w = x ∧ EqualFeet P w := by
    obtain ⟨g,u,v⟩ := (by decide : ∀ x b, ∃ g, Context.visible g = x ∧
      b = decide (aa g = 1)) x (f x)
    refine ⟨spell g,by rwa [visibleAt,reach],(full _).mpr ?_⟩
    rwa [visibleAt,parity_home,reach,u]
  have test (i : Fin 4) (w : Path) : Graph i (home w) ↔ character i (visibleAt w) = parity w := by
    rw [visibleAt,parity_home]
    exact (by unfold Graph; decide +kernel : ∀ i g, Graph i g ↔
      character i (Context.visible g) = decide (aa g = 1)) _ _
  constructor
  · intro cl
    have add (x y : Fin 4) : f (Circuit.xor x y) = (f x ^^ f y) := by
      obtain ⟨u,a,g⟩ := witness x
      obtain ⟨v,b,h⟩ := witness y
      have uv := (full _).mp ((together P _).mpr
        (cl _ _ ((together _ _).mp g) ((together _ _).mp h)))
      have eq : visibleAt (u++v) = Circuit.xor (visibleAt u) (visibleAt v) ∧
          parity (u++v) = (parity u ^^ parity v) := by
        unfold visibleAt
        rw [parity_home,parity_home,parity_home,(Joint.append true (wired false) _ _).1]
        exact (by decide +kernel : ∀ g l, Context.visible (gmul g l) =
          Circuit.xor (Context.visible g) (Context.visible l) ∧
          decide (aa (gmul g l) = 1) = (decide (aa g = 1) ^^ decide (aa l = 1))) _ _
      rw [eq.1,eq.2,← (full u).mp g,← (full v).mp h,a,b] at uv
      exact uv
    obtain ⟨i,y,z,t⟩ := (by decide : ∀ b c, ∃ i, character i 1 = b ∧
      character i 2 = c ∧ character i 3 = (b ^^ c)) (f 1) (f 2)
    refine ⟨i,funext fun j => ?_⟩
    rcases (by decide : ∀ j : Fin 4, j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3) j with rfl|rfl|rfl|rfl
    · exact (add 1 1).trans ((by decide : ∀ b i, (b ^^ b) = character i 0) _ _)
    · exact y.symm
    · exact z.symm
    · exact (add 1 2).trans t.symm
  · rintro ⟨i,rfl⟩
    exact of_graph (i := i) (fun w => (together _ _).symm.trans ((full w).trans (test i w).symm))

#print axioms closed_ability
#print axioms old_readings
#print axioms total_closed
end TwistStudy.Memory.React.Formation.Handoff.Meridian
