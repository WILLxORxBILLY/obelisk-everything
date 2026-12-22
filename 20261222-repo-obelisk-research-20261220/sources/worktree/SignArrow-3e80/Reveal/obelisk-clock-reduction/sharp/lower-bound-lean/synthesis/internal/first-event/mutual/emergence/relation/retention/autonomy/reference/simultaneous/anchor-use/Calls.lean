namespace Calls
open Build Compass Unique RationalPorts RefFrame Synchrony
noncomputable section
abbrev ListOfCalls := Set (Pt × Pt)
def orders (e : motion) : ListOfCalls :=
  {(e.val none,e.val (some 0)),(e.val (some 0),e.val none)}
def natural (B : motion → ListOfCalls) :=
  ∀ (a e : motion) x y, (a.val x,a.val y) ∈ B (join e a) ↔ (x,y) ∈ B e
def valid (B : motion → ListOfCalls) :=
  ∀ e, (B e).Nonempty ∧ B e ⊆ orders e
theorem distinct (e : motion) :
    (e.val none,e.val (some 0)) ≠ (e.val (some 0),e.val none) :=
  fun h => (canon e).ne (Prod.mk.inj h).1
theorem coordinate (B : motion → ListOfCalls) (h : natural B) (e : motion) (x y : Pt) :
    (e.val x,e.val y) ∈ B e ↔ (x,y) ∈ B base := by
  have k := h e base x y
  rwa [show join base e=e from RefFrame.ext fun _ => rfl] at k
theorem mandatory {t : ℚ} (d : t ≠ 0) (B : motion → ListOfCalls)
    (h : natural B) (k : valid B) (r : Return.solve (fun e => deck e t) B) :
    B=orders := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at r
  obtain ⟨f,i,v,w⟩ := ambiguity base t d
  have g : (none,some 0) ∈ B base ↔ (some 0,none) ∈ B base := by
    have j := (coordinate _ h f none (some 0)).symm
    rw [r _ _ i,v,w] at j
    exact j
  have both : (none,some 0) ∈ B base ∧ (some 0,none) ∈ B base := by
    obtain ⟨p,m⟩ := (k base).1
    rcases (k base).2 m with rfl|rfl
    · exact ⟨m,g.mp m⟩
    · exact ⟨g.mpr m,m⟩
  funext e;apply Set.Subset.antisymm (k e).2
  rintro p (rfl|rfl)
  · exact (coordinate _ h _ _ _).mpr both.1
  · exact (coordinate _ h _ _ _).mpr both.2
theorem attainable (t : ℚ) (d : t ≠ 0) : natural orders ∧ valid orders ∧
    Return.solve (fun e => deck e t) orders := by
  refine ⟨?_,fun e => ⟨⟨_,Or.inl rfl⟩,Set.Subset.rfl⟩,?_⟩
  · intro a e x y
    simp [orders,join,a.val.injective.eq_iff]
  · rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
    intro e f w
    have p : poles e=poles f := by rw [← construct _ _ d,← construct f _ d,w]
    have z (g : motion) :
        orders g={q : Pt × Pt | q.1 ∈ poles g ∧ q.2 ∈ poles g ∧ q.1 ≠ q.2} := by
      ext q
      constructor
      · rintro (rfl|rfl)
        · exact ⟨Or.inl rfl,Or.inr rfl,(canon g).ne⟩
        · exact ⟨Or.inr rfl,Or.inl rfl,(canon g).ne.symm⟩
      · rintro ⟨(u|u),(v|v),n⟩
        · exact (n (u.trans v.symm)).elim
        · exact Or.inl (Prod.ext u v)
        · exact Or.inr (Prod.ext u v)
        · exact (n (u.trans v.symm)).elim
    rw [z,z,p]
theorem pooled : natural (fun e => {key e}) ∧ valid (fun e => {key e}) ∧
    Return.solve data (fun e => ({key e} : ListOfCalls)) := by
  refine ⟨?_,?_,?_⟩
  · intro a e x y
    simp [key,Shadow.key,join,a.val.injective.eq_iff]
  · intro e;exact ⟨⟨_,rfl⟩,Set.singleton_subset_iff.mpr (Or.inl rfl)⟩
  · have k := ordered
    rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at k ⊢
    exact fun e f w => congrArg (fun q => ({q} : ListOfCalls)) (k e f w)
end
end Calls
