import SourceFamily

/-! A closed family with two alternatives at every endpoint and both slots used is equivalent to existence of a run covering all endpoints with predictable emissions. The family itself is ambiguous. No condition here specifies a preferred graph. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Source
open Privilege Joint Circuit.Routes Auxiliary
set_option maxHeartbeats 18000000
set_option maxRecDepth 8000
set_option synthInstance.maxSize 4096

variable {r : Rule} {s : Key} {P : Chart} {k : Bool}
variable {m : Return.Machine} {x : Point} {A : Dec} {c e : Kit}
variable {F : Bulk} {z₀ : G} {a₀ : Fin 4} {l₀ : I}

def BothSlots (r : Rule) := ∃ u v, r u ≠ r v
def PreservesTwo (r : Rule) := ∃ f, closedExcept r f

theorem ambiguous (r : Rule) (f : Choice) (g : G) :
    ∃ i j, i ≠ f g ∧ j ≠ f g ∧ (tick r (g,i)).2 ≠ (tick r (g,j)).2 :=
  (by decide : ∀ b d a, ∃ i j, i ≠ a ∧ j ≠ a ∧ answer i b d ≠ answer j b d)
    (phase g) (r g) (f g)

theorem section_of_run (c : Covers r s) (h : Local r s) : PreservesTwo r := by
  let t g := Classical.choose (c g)
  have visit (g) : point r s (t g) = g := Classical.choose_spec (c g)
  let f g := (orbit r (seed s) (t g)).2
  have e (g) : orbit r (seed s) (t g) = (g,f g) := Prod.ext (visit g) rfl
  refine ⟨f,complement.mpr ?_⟩
  intro g
  rw [← e g]
  let n := t g + 1
  have z := criterion.mp ((current _ _).mp h) _ n (visit (point r s n))
  exact congrArg Prod.snd z.symm

theorem equivalence (r : Rule) : PreservesTwo r ∧ BothSlots r ↔ Complete r := by
  constructor
  · rintro ⟨⟨f,a⟩,u,v,b⟩
    have m := restricts (complement.mp a)
    simp only [allowed,List.mem_cons,List.mem_map] at m
    rcases m with e|e|⟨p,d,e⟩
    · exact False.elim (b (by rw [e]))
    · exact False.elim (b (by rw [e]))
    · exact (classification _).mpr ⟨_,(included _).mp d,p.2,e.symm⟩
  · intro a
    obtain ⟨i,n,d,rfl⟩ := (classification r).mp a
    obtain ⟨s,c,h⟩ := a
    exact ⟨section_of_run c h,0,tt,
      (by decide +kernel : ∀ i d, gate (i,d) 0 ≠ gate (i,d) tt) i d⟩

/-- A fixed replacement preserves two alternatives everywhere and allows
local prediction on its short run. It never explores all endpoints. -/
theorem constant_control :
    let r : Rule := fun _ => false
    PreservesTwo r ∧ ¬ BothSlots r ∧ Local r 0 ∧ ¬ Covers r 0 := by
  let r : Rule := fun _ => false
  let f : Choice := fun g => if phase g then 1 else 0
  have z : orbit r (seed 0) 8 = seed 0 := by decide +kernel
  refine ⟨⟨f,complement.mpr ?_⟩,?_,?_,fun b => (by decide : ¬16 ≤ 8) (lower b (by decide) z)⟩
  · unfold sectionLaw
    decide +kernel
  · rintro ⟨_,_,n⟩
    exact n rfl
  · apply (current _ _).mpr
    apply criterion.mpr
    intro i j e
    obtain ⟨u,l,a⟩ := reduce r _ (by decide) z i
    obtain ⟨v,k,b⟩ := reduce r _ (by decide) z j
    change point r 0 i = point r 0 j at e
    unfold point at e
    rw [a,b] at e ⊢
    have q := (by decide +kernel : ∀ u v : Fin 8, point r 0 u.val = point r 0 v.val →
      u = v) ⟨u,l⟩ ⟨v,k⟩ e
    exact congrArg (orbit r (seed 0)) (congrArg Fin.val q)

theorem no_universal_start (r : Rule) :
    ¬ ∀ s, Covers r s ∧ Local r s := by
  intro a
  obtain ⟨i,n,d,rfl⟩ := (classification r).mp ⟨0,a 0⟩
  obtain ⟨j,e⟩ := (by decide +kernel : ∀ (i : Fin 4) d, i ≠ 0 →
    ∃ j, orbit (gate (i,d)) (seed j) 8 = seed j) i d n
  exact (by decide : ¬16 ≤ 8) (lower (a j).1 (by decide) e)

theorem autonomous (D : Data P k) (c : Covers r s) (h : Local r s) :
    Generates (atTime P r s) (emits r s) := by
  apply (generator _ _).mpr
  intro i j e
  have a := criterion.mp (needs_both D c h).1 i j e
  have y := (D.point _ _).mp e
  rw [reach,reach] at y
  exact ⟨a,(D.point _ _).mpr (by rw [reach,reach,next_point,next_point,a,y])⟩

def ComparisonFamily (P : Chart) :=
  ∃ r, FromComparison P r ∧ PreservesTwo r ∧ BothSlots r

theorem family_iff (P : Chart) : ComparisonFamily P ↔ CanDrive P := by
  simp only [ComparisonFamily,CanDrive,equivalence]

theorem consequence (hf : Blind F) (hz : Central z₀) (a : aa z₀ = 1)
    (ha : Decorates F z₀ a₀ l₀ A) (reuse : Reuse m x) (u : Candidate m x A c e P) :
    m.Regular ∧ Matches F twist ∧ Table A H ∧
    (ComparisonFamily P ↔ TwoAxes P ∧ ¬Shape P 0) ∧
    (ComparisonFamily P ↔ ¬Rectangle P ∧ ¬Shape P 0) := by
  rw [family_iff]
  exact boundary hf hz a ha reuse u

open Return in
theorem realizations (x : Point) :
    Reuse example16 x ∧ ∃ A c e, Decorates twist tt 0 0 A ∧ Table A H ∧
    Quotients c e false ∧
    (∀ i, Candidate example16 x A c e (model i) ∧ (ComparisonFamily (model i) ↔ i ≠ 0)) ∧
    ∀ j b, Candidate example16 x A c e (exampleBand false j b) ∧
      ¬ ComparisonFamily (exampleBand false j b) := by
  obtain ⟨a,_,A,c,e,t,l,q,m,b⟩ := same_machine x
  refine ⟨a,A,c,e,t,l,q,fun i => ⟨(m i).1,(family_iff _).trans (realization i)⟩,?_⟩
  intro j d
  obtain ⟨u,_,_,_,n⟩ := b j d
  refine ⟨u,fun z => n ?_⟩
  obtain ⟨i,_,p⟩ := (alignment (idle_of_feet u.1 (t := true) l u.2.2.1 u.2.2.2.1)).mp
    ((family_iff _).mp z)
  have h := band_model false j d
  exact False.elim ((by unfold Graph band; decide +kernel :
    ∀ i j d, ¬∀ g, Graph i g ↔ band j d g) i j d (fun g => by
      have y := (p (spell g)).symm.trans (h (spell g))
      rwa [reach] at y))

/-- The device acts on all three live pairs over each endpoint. It need only
keep those three alternatives distinct after one step. Nothing here says which
slot it changes, or whether it makes the same choice above a given endpoint. -/
def Replacement (F : State → State) := ∀ x, ∃ d, F x = go x d
def Separates (F : State → State) :=
  ∀ g (i j : Key), F (g,i) = F (g,j) → i = j
def Uses (F : State → State) := ∀ d, ∃ x, F x = go x d
def Preserves (F : State → State) :=
  ∃ f : Choice, ∀ x : State, x.2 ≠ f x.1 → (F x).2 ≠ f (F x).1

theorem unique_rule (r t : Rule) (e : tick r = tick t) : r = t := by
  funext g
  exact unique_side 0 (phase g) _ _ (congrArg Prod.snd (congrFun e (g,0)))

theorem uniform (F : State → State) (a : Replacement F) (h : Separates F) :
    ∃ r, F = tick r := by
  have localRule (g : G) : ∃ d, ∀ i, F (g,i) = go (g,i) d := by
    obtain ⟨l,p⟩ := a (g,0)
    obtain ⟨m,q⟩ := a (g,1)
    obtain ⟨n,w⟩ := a (g,2)
    have law : ∀ (z : G) (l m n : Bool),
        go (z,0) l ≠ go (z,1) m → go (z,1) m ≠ go (z,2) n →
        go (z,0) l ≠ go (z,2) n → m = l ∧ n = l := by decide +kernel
    obtain ⟨e₁,e₂⟩ := law g l m n
      (fun eq => (by decide : (0 : Key) ≠ 1) (h g _ _ (p.trans (eq.trans q.symm))))
      (fun eq => (by decide : (1 : Key) ≠ 2) (h g _ _ (q.trans (eq.trans w.symm))))
      (fun eq => (by decide : (0 : Key) ≠ 2) (h g _ _ (p.trans (eq.trans w.symm))))
    rw [e₁] at q
    rw [e₂] at w
    refine ⟨l,fun i => ?_⟩
    rcases (by decide : ∀ i : Key, i = 0 ∨ i = 1 ∨ i = 2) i with rfl|rfl|rfl
    · exact p
    · exact q
    · exact w
  refine ⟨fun g => Classical.choose (localRule g),?_⟩
  funext x
  exact Classical.choose_spec (localRule x.1) x.2

theorem uses_iff (r : Rule) : Uses (tick r) ↔ BothSlots r := by
  constructor
  · intro h
    obtain ⟨x,l⟩ := h false
    obtain ⟨y,v⟩ := h true
    have a : r x.1 = false := unique_side x.2 (phase x.1) _ _ (congrArg Prod.snd l)
    have b : r y.1 = true := unique_side y.2 (phase y.1) _ _ (congrArg Prod.snd v)
    exact ⟨x.1,y.1,by rw [a,b]; decide⟩
  · rintro ⟨u,v,n⟩ d
    rcases (by decide : ∀ a b d : Bool, a ≠ b → a = d ∨ b = d) _ _ d n with l|l
    · exact ⟨(u,0),congrArg (go (u,0)) l⟩
    · exact ⟨(v,0),congrArg (go (v,0)) l⟩

/-- Neither a Boolean rule nor local prediction, coverage, a reference,
a clock, a group character or a preparation appears on the left. -/
theorem rule_free (F : State → State) :
    Replacement F ∧ Separates F ∧ Preserves F ∧ Uses F ↔
      ∃ i : Fin 4, i ≠ 0 ∧ ∃ d, F = tick (orient d (graphBit i)) := by
  constructor
  · rintro ⟨a,h,p,u⟩
    obtain ⟨r,rfl⟩ := uniform F a h
    obtain ⟨i,n,d,e⟩ := (classification r).mp
      ((equivalence r).mp ⟨p,(uses_iff r).mp u⟩)
    exact ⟨i,n,d,congrArg tick e⟩
  · rintro ⟨i,n,d,rfl⟩
    let r := orient d (graphBit i)
    obtain ⟨p,u⟩ := (equivalence r).mpr ((classification r).mpr ⟨i,n,d,rfl⟩)
    exact ⟨fun x => ⟨r x.1,rfl⟩,fun g a b e => congrArg Prod.snd (cancel r _ _ e),
      p,(uses_iff r).mpr u⟩

def avoid (x : State) :=
  go x (address x.2 (if x.2 = 1 then 2 else 1) (phase x.1))

theorem merging : Replacement avoid ∧ Preserves avoid ∧ Uses avoid ∧ ¬Separates avoid := by
  refine ⟨fun x => ⟨address x.2 (if x.2 = 1 then 2 else 1) (phase x.1),rfl⟩,⟨fun _ => 0,?_⟩,?_,?_⟩
  · intro x
    rcases x with ⟨g,i⟩
    revert g i
    decide +kernel
  · intro d
    have q : ∀ d, ∃ i, avoid (0,i) = go (0,i) d := by decide
    obtain ⟨i,e⟩ := q d
    exact ⟨(0,i),e⟩
  · exact fun h => (by decide : (0 : Key) ≠ 2) (h 0 0 2 (by decide))

theorem each_needed :
    (∃ F, ¬Replacement F ∧ Separates F ∧ Preserves F ∧ Uses F) ∧
    (∃ F, Replacement F ∧ ¬Separates F ∧ Preserves F ∧ Uses F) ∧
    (∃ F, Replacement F ∧ Separates F ∧ ¬Preserves F ∧ Uses F) ∧
    (∃ F, Replacement F ∧ Separates F ∧ Preserves F ∧ ¬Uses F) := by
  have sep (r : Rule) : Separates (tick r) :=
    fun g i j e => congrArg Prod.snd (cancel r _ _ e)
  have legal (r : Rule) : Replacement (tick r) := fun x => ⟨r x.1,rfl⟩
  refine ⟨?_,⟨avoid,merging.1,merging.2.2.2,merging.2.1,merging.2.2.1⟩,?_,?_⟩
  · let r := gate (1,false)
    let F : State → State := fun x => if x.1 = 0 then x else tick r x
    have ok : Complete r := (classification r).mpr ⟨1,by decide,false,rfl⟩
    obtain ⟨⟨f,p⟩,_⟩ := (equivalence r).mpr ok
    refine ⟨F,fun a => ?_,?_,⟨f,?_⟩,?_⟩
    · obtain ⟨d,e⟩ := a (0,0)
      exact (by decide : ∀ d, (0,0) ≠ go (0,0) d) d e
    · intro g i j e
      by_cases h : g = 0
      · exact congrArg Prod.snd (show (g,i) = (g,j) by simpa only [F,h,ite_true] using e)
      · apply sep r g i j
        simpa only [F,h,ite_false] using e
    · intro x n
      dsimp only [F]
      split
      · exact n
      · exact p x n
    · intro d
      have q : ∀ d, ∃ g, F (g,0) = go (g,0) d := by unfold F r; decide +kernel
      obtain ⟨g,e⟩ := q d
      exact ⟨(g,0),e⟩
  · refine ⟨tick bandRule,legal _,sep _,?_,(uses_iff _).mpr ⟨0,tt,by decide⟩⟩
    intro p
    have h := (equivalence bandRule).mp ⟨p,0,tt,by decide⟩
    obtain ⟨i,n,d,e⟩ := (classification _).mp h
    obtain ⟨g,t⟩ := (by decide +kernel : ∀ i d, i ≠ 0 → ∃ g, bandRule g ≠ gate (i,d) g) i d n
    exact t (congrFun e g)
  · exact ⟨tick (fun _ => false),legal _,sep _,constant_control.1,
      fun u => constant_control.2.1 ((uses_iff _).mp u)⟩

#print axioms ambiguous
#print axioms section_of_run
#print axioms equivalence
#print axioms constant_control
#print axioms no_universal_start
#print axioms autonomous
#print axioms family_iff
#print axioms consequence
#print axioms realizations
#print axioms unique_rule
#print axioms uniform
#print axioms uses_iff
#print axioms rule_free
#print axioms merging
#print axioms each_needed
end TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Source
