import SourceCensus

/-! Exclude exactly one incoming label at each endpoint. The two remaining labels give different next writes there. Forward closure of this ambiguous family nevertheless selects the graph tests whenever both slots are used. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Source
open Privilege Joint Circuit.Routes Auxiliary
set_option maxHeartbeats 18000000
set_option maxRecDepth 8000
set_option synthInstance.maxSize 4096

variable {r : Rule} {f : Choice}

theorem exhaustive_fill (f : Choice) (inj : ∀ x y, dest f x = dest f y → x = y)
    (xs used : List G) (nd : xs.Nodup) (fresh : ∀ x ∈ xs, dest f x ∉ used) :
    ∃ h ∈ fill xs used, ∀ x ∈ xs, h x = f x := by
  induction xs generalizing used with
  | nil => exact ⟨fun _ => 0,by simp [fill],by simp⟩
  | cons x xs ih =>
    obtain ⟨n,v⟩ := List.nodup_cons.mp nd
    have a := fresh x (.head _)
    have k (y : G) (b : y ∈ xs) : dest f y ∉ dest f x :: used := by
      rw [List.mem_cons]
      exact fun t => t.elim (fun eq => n (inj _ _ eq ▸ b)) (fresh _ (.tail _ b))
    obtain ⟨h,m,e⟩ := ih _ v k
    refine ⟨fun g => if g = x then f x else h g,?_,?_⟩
    · rw [fill]
      apply List.mem_flatMap.mpr
      refine ⟨f x,List.mem_finRange _,?_⟩
      dsimp only
      unfold dest at a
      rw [ite_eq_right a]
      exact List.mem_map.mpr ⟨h,m,rfl⟩
    · intro y b
      dsimp only
      split
      · subst y; rfl
      · exact e _ ((List.mem_cons.mp b).resolve_left (by assumption))

theorem listed_policy (inj : ∀ x y, dest f x = dest f y → x = y)
    (strict : ∀ g, f (dest f g) ≠ f g) :
    ∃ t ∈ allowed, ∀ g, t (dest f g) = assigned f g := by
  obtain ⟨a,l,y⟩ := exhaustive_fill f inj low [] (by decide) (by simp)
  obtain ⟨b,w,z⟩ := exhaustive_fill f inj high [] (by decide) (by simp)
  have eq : merge a b = f := by
    funext g
    unfold merge
    split
    · exact y g ((by decide : ∀ g, aa g = 0 → g ∈ low) _ (by assumption))
    · exact z g ((by decide : ∀ g, aa g ≠ 0 → g ∈ high) _ (by assumption))
  have o := List.all_eq_true.mp (List.all_eq_true.mp census.2.2 _ l) _ w
  have t : noRepeat f = true := List.all_eq_true.mpr fun g _ =>
    bne_iff_ne.mpr (strict g).symm
  rw [eq,cert,t] at o
  obtain ⟨r,d,v⟩ := List.any_eq_true.mp (by simpa using o :
    (allowed.any fun r => (List.finRange 16).all fun g =>
      r (dest f g) == assigned f g) = true)
  exact ⟨r,d,fun g => eq_of_beq (List.all_eq_true.mp v _ (List.mem_finRange g))⟩

def closedExcept (r : Rule) (f : Choice) :=
  ∀ x : State, x.2 ≠ f x.1 → (tick r x).2 ≠ f (tick r x).1

def sectionLaw (r : Rule) (f : Choice) :=
  ∀ g, (tick r (g,f g)).2 = f (tick r (g,f g)).1

theorem onto_tick (r : Rule) (y : State) : ∃ x, tick r x = y := by
  obtain ⟨g,d⟩ := y
  obtain ⟨x,e⟩ := (by decide +kernel : ∀ g j, ∃ x, gmul (mark j) x = g) g d
  obtain ⟨i,h⟩ := (by decide : ∀ b t j, ∃ i, answer i b t = j) (phase x) (r x) d
  refine ⟨(x,i),?_⟩
  change (gmul (mark (answer i (phase x) (r x))) x,answer i (phase x) (r x)) = (g,d)
  rw [h,e]

theorem ontoG (a : G → G) (inj : ∀ x y, a x = a y → x = y) (v : G) : ∃ x, a x = v := by
  have nd : ((List.finRange 16).map a).Nodup := List.pairwise_map.mpr
    (List.Pairwise.imp (fun ne e => ne (inj _ _ e)) (List.nodup_finRange 16))
  by_cases e : v ∈ (List.finRange 16).map a
  · obtain ⟨x,_,h⟩ := List.mem_map.mp e
    exact ⟨x,h⟩
  have sub : v :: (List.finRange 16).map a ⊆ List.finRange 16 :=
    fun {_} _ => List.mem_finRange _
  have no := (List.nodup_cons.mpr ⟨e,nd⟩).length_le_of_subset sub
  simp at no

theorem complement : closedExcept r f ↔ sectionLaw r f := by
  let a := fun g => (tick r (g,f g)).1
  constructor
  · intro p
    have onto (g : G) : ∃ v, tick r (v,f v) = (g,f g) := by
      obtain ⟨⟨v,i⟩,e⟩ := onto_tick r (g,f g)
      have y : i = f v := by
        apply Classical.byContradiction
        intro n
        have t := p (v,i) n
        rw [e] at t
        exact t rfl
      exact ⟨v,y ▸ e⟩
    let b g := Classical.choose (onto g)
    have left (g) : tick r (b g,f (b g)) = (g,f g) := Classical.choose_spec (onto g)
    have inj (u v) (h : b u = b v) : u = v := by
      have z := left u
      rw [h,left] at z
      exact congrArg Prod.fst z.symm
    intro g
    obtain ⟨v,rfl⟩ := ontoG b inj g
    rw [left]
  · intro p
    have form (g) : tick r (g,f g) = (a g,f (a g)) := Prod.ext rfl (p g)
    have inj (u v) (d : a u = a v) : u = v := by
      have e := form u
      rw [d,← form] at e
      exact congrArg Prod.fst (cancel r _ _ e)
    intro x n h
    obtain ⟨v,e⟩ := ontoG a inj (tick r x).1
    have k := form v
    rw [e,← h] at k
    have l : (v,f v) = x := cancel r _ _ k
    subst x
    exact n rfl

theorem restricts (p : sectionLaw r f) : r ∈ allowed := by
  let h (g : G) := issue (g,f g) (r g)
  have step (g) : tick r (g,f g) = (dest h g,h g) := rfl
  have link (g) : h g = f (dest h g) := p g
  have inj (x y) (e : dest h x = dest h y) : x = y := by
    have j := step x
    rw [e,link x,e,← link y,← step] at j
    exact congrArg Prod.fst (cancel r _ _ j)
  have n (g) : h (dest h g) ≠ h g := by
    have a : h (dest h g) ≠ f (dest h g) :=
      (options _ _ _).mp ⟨_,rfl⟩
    exact fun e => a (e.trans (link g))
  obtain ⟨t,m,d⟩ := listed_policy inj n
  have eq : t = r := by
    funext x
    obtain ⟨g,rfl⟩ := ontoG _ inj x
    rw [d]
    apply unique_side (h g) (phase (dest h g))
    exact (address_ok _ _ _ (n g)).1.trans
      (congrArg (fun i => answer i (phase (dest h g)) (r (dest h g))) (link g).symm)
  exact eq ▸ m

#print axioms exhaustive_fill
#print axioms listed_policy
#print axioms onto_tick
#print axioms ontoG
#print axioms complement
#print axioms restricts
end TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Source
