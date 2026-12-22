import AxisResult

/-! Two senses of capability. The fixed chart has an exact criterion and six counterexamples. Extension on the unchanged machine and kits always works. A one-direction chart admits exactly two extensions at the level of coincidence predicates. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian
open Privilege Joint Circuit.Routes Auxiliary
set_option maxHeartbeats 12000000
set_option maxRecDepth 6000
variable {m : Return.Machine} {x : Point} {c e : Kit} {k : Bool} {A : Dec}
variable {P : Chart} {i : Fin 4} {j : Key} {b : Bool}
variable {F : Bulk} {z₀ : G} {a₀ : Fin 4} {l₀ : I}

theorem axis_criterion (hf : Blind F) (hz : Central z₀) (a : aa z₀ = 1)
    (ha : Decorates F z₀ a₀ l₀ A) (r : Reuse m x) (u : Candidate m x A c e P) :
    m.Regular ∧ Matches F twist ∧ Table A H ∧ ∃ k, Quotients c e k ∧
    (TwoAxes P ↔ Certificate P k) ∧ (TwoAxes P ↔ OneReference P c e) ∧
    (TwoAxes P ↔ Runs P) ∧ (TwoAxes P ↔ ∃ i, Shape P i) ∧ (TwoAxes P ↔ ¬Rectangle P) := by
  obtain ⟨J,p,d,cl,l,y,um,_⟩ := u
  obtain ⟨reg,w,T,k,q⟩ := responsive_data hf hz a ha r J p l y
  have grid : TwoAxes P ↔ ¬Rectangle P := (two_directions hf hz a ha r J p d cl (recut um)).symm
  have shapes : TwoAxes P → ∃ i, Shape P i := by
    intro h
    rcases six_or_four hf hz a ha r J p d cl (recut um) with ⟨g,_⟩|⟨_,_,_,s⟩
    · exact False.elim (grid.mp h g)
    · exact s
  have ref : (∃ i, Shape P i) → OneReference P c e := by
    rintro ⟨_,g⟩; exact shape_reference q g
  have cert := reference_sound (P := P) q
  have run := run_of_sound J reg q p
  have go := fun v => ref (shapes v)
  exact ⟨reg,w,T,k,q,⟨fun v => cert (go v),fun z => run_two (run z)⟩,
    ⟨go,fun z => run_two (run (cert z))⟩,⟨fun v => run (cert (go v)),run_two⟩,
    ⟨shapes,fun z => run_two (run (cert (ref z)))⟩,grid⟩

def Possible (m : Return.Machine) (x : Point) (A : Dec) (c e : Kit) (P : Chart) (i : Fin 4) :=
  ∃ Q, Candidate m x A c e Q ∧ ExtendsPoints P Q ∧ Shape Q i ∧ Runs Q

theorem possible_iff (reg : m.Regular) (q : Quotients c e k) (tab : Table A H)
    (J : Join m x A P c e) (p : FaithfulPoint m x P) (i : Fin 4) :
    Possible m x A c e P i ↔ ∀ w, EqualFeet P w → Graph i (home w) := by
  refine ⟨?_,extend_to reg q tab J p⟩
  rintro ⟨Q,_,v,g,_⟩ w h
  apply (g w).mp
  apply (together _ _).mp
  unfold EqualFeet
  rw [v.1 _ h]
  exact h

theorem just_two (reg : m.Regular) (q : Quotients c e k) (tab : Table A H)
    (J : Join m x A P c e) (p : FaithfulPoint m x P) (h : Band P j b) :
    ∃ i l : Fin 4, i ≠ l ∧ (∀ t, Possible m x A c e P t ↔ t = i ∨ t = l) ∧
      (∀ w, EqualFeet P w ↔ Graph i (home w) ∧ Graph l (home w)) ∧
      (∃ w, Graph i (home w) ∧ ¬Graph l (home w)) ∧ (∃ w, Graph l (home w) ∧ ¬Graph i (home w)) := by
  have opts : ∀ j b, ∃ i l : Fin 4, i ≠ l ∧
      (∀ t, (∀ g, band j b g → Graph t g) ↔ t = i ∨ t = l) ∧
      ∀ g, band j b g ↔ Graph i g ∧ Graph l g := by unfold band Graph; decide +kernel
  have diff (i l : Fin 4) (n : i ≠ l) : ∃ w, Graph i (home w) ∧ ¬Graph l (home w) := by
    obtain ⟨g,f⟩ := (by unfold Graph; decide +kernel : ∀ i l, i ≠ l →
      ∃ g, Graph i g ∧ ¬Graph l g) i l n
    exact ⟨spell g,by rwa [reach]⟩
  obtain ⟨i,l,n,o,z⟩ := opts j b
  refine ⟨i,l,n,fun t => ?_,fun w => (together P w).trans ((h w).trans (z _)),
    diff _ _ n,diff _ _ n.symm⟩
  rw [possible_iff reg q tab J p,← o]
  unfold Band at h
  simp only [together,h]
  exact ⟨fun f g => by simpa only [reach] using f (spell g),fun f w => f _⟩

theorem always_possible (hf : Blind F) (hz : Central z₀) (a : aa z₀ = 1)
    (ha : Decorates F z₀ a₀ l₀ A) (r : Reuse m x) (u : Candidate m x A c e P) :
    ∃ i, Possible m x A c e P i ∧
      (TwoAxes P ↔ ∀ t, Possible m x A c e P t → t = i) := by
  obtain ⟨reg,_,T,k,q,_,_,_,_,grid⟩ := axis_criterion hf hz a ha r u
  obtain ⟨J,p,d,cl,_,_,um,_⟩ := u
  rcases six_or_four hf hz a ha r J p d cl (recut um) with
    ⟨rect,_,_,_,h,_⟩|⟨gap,_,_,i,h⟩
  · obtain ⟨i,l,n,opts,_⟩ := just_two reg q T J p h
    exact ⟨i,(opts i).mpr (.inl rfl),
      ⟨fun f => False.elim (grid.mp f rect),fun f =>
        False.elim (n (f l ((opts l).mpr (.inr rfl))).symm)⟩⟩
  · have eq (t) (f : Possible m x A c e P t) : t = i := by
      have all (g : G) : Graph i g → Graph t g := by
        have v := (possible_iff reg q T J p _).mp f (spell g)
        rwa [together,h,reach] at v
      exact (by unfold Graph; decide +kernel : ∀ i t, (∀ g, Graph i g → Graph t g) →
        t = i) i t all
    exact ⟨i,(possible_iff reg q T J p i).mpr (fun w y => (h _).mp ((together _ _).mp y)),
      ⟨fun _ => eq,fun _ => grid.mpr gap⟩⟩

theorem model_candidate (reg : m.Regular) (x : Point) (tab : Table A H)
    (q : Quotients c e false) (l : Joint.Legal A c) (y : Joint.Legal A e) (i : Fin 4) :
    Candidate m x A c e (model i) :=
  (painted reg x q tab l y i depth bounds (fun a b => (depth_eq a b).mp)).1

open Return in
theorem same_machine (x : Point) :
    Reuse example16 x ∧ Excludes example16 ∧
    ∃ A c e, Decorates twist tt 0 0 A ∧ Table A H ∧ Quotients c e false ∧
    (∀ i, Candidate example16 x A c e (model i) ∧ Runs (model i)) ∧
    ∀ j b, Candidate example16 x A c e (exampleBand false j b) ∧
      (∀ l, Arrives (exampleBand false j b) l ↔ l = j) ∧
      ¬Certificate (exampleBand false j b) false ∧
      ¬OneReference (exampleBand false j b) c e ∧ ¬TwoAxes (exampleBand false j b) := by
  obtain ⟨_,A,_,_,_,ha,_,T,_⟩ := wired_kits
  have reg := example16.regular_iff.mp realized
  have r := reuse_test realized x
  obtain ⟨c,e,j,l,h⟩ := model_join reg x T 0
  have q : Quotients c e false := ⟨fun u v => (l u v).symm.trans ((coord_model 0).1 u v),
    fun u v => (h u v).symm.trans ((coord_model 0).2 u v)⟩
  refine ⟨r,(excludes_iff r).mpr reg,A,c,e,ha,T,q,fun i => ?_,fun t b => ?_⟩
  · have u := model_candidate reg x T q j.first j.second i
    exact ⟨u,run_of_sound u.1 reg q u.2.1 (cert_probe (model_shape i) false)⟩
  · obtain ⟨cand,_,band⟩ := six_attained reg x T q j.first j.second t b
    have n := no_single reg cand.1 q cand.2.1 band
    refine ⟨cand,band_axis band,n,fun g => n (reference_sound q g),?_⟩
    rintro ⟨a,b,d,s,v⟩
    exact d (((band_axis band a).mp s).trans ((band_axis band b).mp v).symm)

theorem fields_can (hf : Blind F) (hz : Central z₀) (a : aa z₀ = 1)
    (ha : Decorates F z₀ a₀ l₀ A) (r : Reuse m x) (u : Candidate m x A c e P) :
    ∃ Q, Candidate m x A c e Q ∧ ExtendsPoints P Q ∧ TwoAxes Q ∧
      (∀ j, Arrives Q j) ∧ Runs Q ∧ OneReference Q c e := by
  obtain ⟨i,⟨Q,v,e,g,h⟩,_⟩ := always_possible hf hz a ha r u
  obtain ⟨_,_,_,_,q,_⟩ := axis_criterion hf hz a ha r u
  exact ⟨Q,v,e,run_two h,all_axes g,h,shape_reference q g⟩

theorem every_reference_fails (q : Quotients c e k) (h : Band P j b)
    {r : Path} (d : parity r = false) (s : Label) (o : Bool) :
    ∃ n, n ≤ 5 ∧ SharedEven c e r (atStep s o n) ∧ ¬EqualFeet P (atStep s o n) := by
  obtain ⟨n,u,g,v⟩ := shared_all q d s o (j+1)
  exact ⟨n,u,g,fun z => (by decide : ∀ i : Key, i+1 ≠ i) j
    ((band_axis h (j+1)).mp ⟨_,z,v⟩)⟩

#print axioms axis_criterion
#print axioms possible_iff
#print axioms just_two
#print axioms always_possible
#print axioms model_candidate
#print axioms same_machine
#print axioms fields_can
#print axioms every_reference_fails
end TwistStudy.Memory.React.Formation.Handoff.Meridian
