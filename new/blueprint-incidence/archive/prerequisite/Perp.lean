import Cohen

/-! Questions pair with signed contrasts of two realizations. -/
namespace Perp
open Forcing
variable {X Y Z : Type}

abbrev Question (X : Type) := X → Bool
def hidden (S : Set (Question X)) : Set (X × X) :=
  {d | ∀ b ∈ S, b d.1 = b d.2}
def silent (D : Set (X × X)) : Set (Question X) :=
  {b | ∀ d ∈ D, b d.1 = b d.2}
def close (S : Set (Question X)) := silent (hidden S)
def answers (S : Set (Question X)) (x : X) : S → Bool := fun b => b.val x

theorem polar (S : Set (Question X)) (D : Set (X × X)) :
    D ⊆ hidden S ↔ S ⊆ silent D :=
  ⟨fun h b hb _ hd => h hd b hb, fun h d hd _ hb => h hb d hd⟩

theorem extens (S : Set (Question X)) : S ⊆ close S :=
  (polar S (hidden S)).mp (fun _ h => h)

theorem invisible (S : Set (Question X)) : hidden (close S) = hidden S := by
  apply Set.Subset.antisymm
  · exact fun _ h b hb => h b (extens S hb)
  · exact fun d hd b hb => hb d hd

theorem idempotent (S : Set (Question X)) : close (close S) = close S :=
  congrArg silent (invisible S)

theorem same (S : Set (Question X)) (x y : X) :
    answers S x = answers S y ↔ (x,y) ∈ hidden S := by
  constructor
  · exact fun e b hb => congrFun e ⟨b,hb⟩
  · exact fun h => funext (fun b => h b.val b.property)

theorem exact_recovery (S : Set (Question X)) (t : X → Z) :
    Recovers (answers S) t ↔ ∀ d ∈ hidden S, t d.1 = t d.2 := by
  unfold Recovers
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h d hd => h _ _ ((same S _ _).mpr hd),
    fun h x y e => h (x,y) ((same S _ _).mp e)⟩

theorem double_perp (S : Set (Question X)) (b : Question X) :
    Recovers (answers S) b ↔ b ∈ close S := exact_recovery S b

theorem all_questions (S : Set (Question X)) (t : X → Z) :
    Recovers (answers S) t ↔ ∀ b : Question Z, (b ∘ t) ∈ close S := by
  classical
  rw [exact_recovery]
  constructor
  · exact fun h b d hd => congrArg b (h d hd)
  · intro h d hd
    have e := h (fun z => decide (t d.1 = z)) d hd
    simpa using e

theorem complete (S : Set (Question X)) :
    close S = Set.univ ↔ Function.Injective (answers S) := by
  classical
  constructor
  · intro h x y e
    have hb : (fun z => decide (x = z)) ∈ close S := h.symm ▸ Set.mem_univ _
    have k := hb (x,y) ((same S x y).mp e)
    simpa using k
  · intro h
    exact Set.eq_univ_of_forall (fun b d hd => congrArg b (h ((same S _ _).mpr hd)))

theorem cohen (S : Set (Question X)) (b : Question X) :
    b ∉ close S ↔ Function.Surjective (differs (r := answers S) b) := by
  rw [split_iff, double_perp]

/-- Minimality for this target. Every single deletion must expose a witness. -/
theorem essential (S : Set (Question X)) (b : Question X) (t : X → Z)
    (h : Recovers (answers S) t) :
    ¬Recovers (answers (S \ {b})) t ↔
    ∃ d ∈ hidden (S \ {b}), b d.1 ≠ b d.2 ∧ t d.1 ≠ t d.2 := by
  classical
  rw [exact_recovery] at h ⊢
  constructor
  · intro bad
    obtain ⟨d,hd⟩ := not_forall.mp bad
    obtain ⟨mem,ne⟩ := not_imp.mp hd
    refine ⟨d,mem,fun e => ne (h d ?_),ne⟩
    intro a ha
    by_cases k : a = b
    · exact k.symm ▸ e
    · exact mem a ⟨ha,k⟩
  · rintro ⟨d,hd,_,ne⟩ r
    exact ne (r d hd)

def sign (b : Question X) (x : X) : ℤ := if b x then 1 else -1

theorem paired (b : Question X) (x y : X) :
    sign b x - sign b y = 0 ↔ b x = b y := by
  unfold sign
  cases b x <;> cases b y <;> decide

theorem record_perp (r : X → Y) (t : X → Z) :
    Recovers r t ↔ Disjoint {d : X × X | r d.1 = r d.2} {d | t d.1 ≠ t d.2} := by
  classical
  unfold Recovers
  rw [Obelisk.recovery_iff_constant_on_fibres, Set.disjoint_left]
  exact ⟨fun h d hd ht => ht (h _ _ hd),
    fun h x y e => Classical.byContradiction (fun ne => h (a := (x,y)) e ne)⟩

theorem mono {S T : Set (Question X)} (h : S ⊆ T) : close S ⊆ close T :=
  fun _ hb d hd => hb d (fun a ha => hd a (h ha))

/-- Least closed upper bound of an arbitrary family of question sets. -/
theorem join {I : Type} (S : I → Set (Question X)) (A : Set (Question X))
    (ha : close A = A) : close (⋃ i, S i) ⊆ A ↔ ∀ i, S i ⊆ A := by
  constructor
  · exact fun h i => Set.Subset.trans (Set.subset_iUnion S i) (Set.Subset.trans (extens _) h)
  · intro h
    exact (mono (Set.iUnion_subset h)).trans ha.subset

theorem meet {I : Type} (S : I → Set (Question X)) (hc : ∀ i, close (S i) = S i) :
    close (⋂ i, S i) = ⋂ i, S i := by
  apply Set.Subset.antisymm _ (extens _)
  exact Set.subset_iInter (fun i => (mono (Set.iInter_subset S i)).trans (hc i).subset)
end Perp
#print axioms Perp.double_perp
#print axioms Perp.idempotent
#print axioms Perp.all_questions
#print axioms Perp.complete
#print axioms Perp.cohen
#print axioms Perp.essential
#print axioms Perp.paired
#print axioms Perp.record_perp
#print axioms Perp.join
#print axioms Perp.meet
