namespace Synchrony
open RefFrame Worlds RationalPorts Alignment
noncomputable section

-- T consists of the admitted changes of coordinates from the right to the left.
abbrev motion := Aut op
def localRule (r : motion → Pt) := ∀ e g, r (join e g) = g.val (r e)
def shared (T : Set motion) (x : Pt) :=
  ∃ r t : motion → Pt, localRule r ∧ localRule t ∧ t (identity op) = x ∧
    ∀ e : motion, ∀ h ∈ T, r e = t (join h e)

theorem readAt (r : motion → Pt) (k : localRule r) (e : motion) :
    r e = e.val (r (identity op)) := by
  have t : join (identity op) e = e := RefFrame.ext (fun _ => rfl)
  simpa only [t] using k (identity op) e

theorem equalizer (T : Set motion) (x : Pt) :
    shared T x ↔ ∃ y, ∀ h ∈ T, h.val x=y := by
  constructor
  · rintro ⟨r,t,_,k,u,s⟩
    refine ⟨r (identity op),fun h v => ?_⟩
    have j := s (identity op) h v
    rw [readAt t k,u] at j
    exact j.symm
  · rintro ⟨y,l⟩
    exact ⟨fun e => e.val y,fun e => e.val x,fun _ _ => rfl,fun _ _ => rfl,rfl,
      fun e h u => congrArg e.val (l h u).symm⟩

theorem locks {T : Set motion} {a b c : Pt} (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c)
    (l : shared T a) (m : shared T b) (n : shared T c) : T.Subsingleton := by
  obtain ⟨_,p⟩ := (equalizer _ _).mp l
  obtain ⟨_,q⟩ := (equalizer _ _).mp m
  obtain ⟨_,r⟩ := (equalizer _ _).mp n
  intro g h u v
  apply RefFrame.ext;intro z
  apply Generators.unique g.property u.property _ (Generators.triple ab ac bc z)
  intro x j
  simp only [Set.mem_insert_iff,Set.mem_singleton_iff] at j
  rcases j with rfl|rfl|rfl
  · exact (p g h).trans (p u v).symm
  · exact (q g h).trans (q u v).symm
  · exact (r g h).trans (r u v).symm
theorem full (T : Set motion) : (∀ x, shared T x) ↔ T.Subsingleton := by
  constructor
  · intro j;exact locks TripleLoss.pre.1 TripleLoss.pre.2.1 TripleLoss.pre.2.2 (j _) (j _) (j _)
  · intro k x
    apply (equalizer T x).mpr
    by_cases b : T.Nonempty
    · obtain ⟨u,m⟩ := b
      exact ⟨u.val x,fun g e => congrArg (fun f : motion => f.val x) (k e m)⟩
    · exact ⟨x,fun _ h => (b ⟨_,h⟩).elim⟩
theorem twoSharp {a b : Pt} (ab : a ≠ b) (x : Pt) :
    shared {identity op,exchange sentence a b} x ↔ x=a ∨ x=b := by
  rw [equalizer]
  have f := ((Obelisk.One.axiom_iff op).mp sentence).fixed Concrete.roomPt _ _ ab x
  constructor
  · rintro ⟨_,p⟩
    exact f.mp ((p _ (Or.inr rfl)).trans (p _ (Or.inl rfl)).symm)
  · intro d
    refine ⟨x,fun h u => ?_⟩
    rcases u with rfl|rfl
    · rfl
    · exact f.mpr d

theorem empty {A B : Set Pt} (l : A.Finite) (r : B.Finite) (x : Pt) :
    ¬shared {h : motion | avoid A B h} x := by
  rw [equalizer]
  rintro ⟨y,k⟩
  have j := (Coordinates.infinite sentence TripleLoss.pre.1 TripleLoss.pre.2.1 TripleLoss.pre.2.2).1
  obtain ⟨g,t⟩ := move sentence _ j (l.insert x) (r.insert y)
  have v : avoid A B g := fun _ f e => t _ (Or.inr f) (Or.inr e)
  exact t x (Or.inl rfl) (Or.inl (k g v))

-- Independent placements of the very same unlabelled systems.
abbrev Possible (i j : Bool) := State (Raw.B j) (Raw.A i)
def initial (i j : Bool) : Possible i j :=
  ⟨identity op,fun x k h => by
    have p := Raw.disjoint (identity op,i,j)
    exact Finset.disjoint_left.mp p
      (Finset.mem_image_of_mem (identity op).val (show x ∈ Raw.A i from h))
      (Finset.mem_image_of_mem (identity op).val (show x ∈ Raw.B j from k))⟩
theorem noneShared (i j : Bool) (x : Pt) :
    ¬shared {h : motion | avoid (Raw.B j) (Raw.A i) h} x :=
  empty (Raw.B j).finite_toSet (Raw.A i).finite_toSet x

def scalar {Y : Type} (r : motion → Y) := ∀ g h, r (join g h)=r g
def isolated {Y Z : Type} (r : motion → Y) (t : motion → Z) {i j : Bool}
    (v : Possible i j) := (r (identity op),t v.val)
theorem price {i j : Bool} {Y Z U : Type} (r : motion → Y) (t : motion → Z)
    (s : scalar t) (tag : Possible i j → U) :
    Return.solve (fun v => (isolated r t v,tag v)) answers ↔ Function.Injective tag := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  have e (h : motion) : t h = t (identity op) := by
    have f : join (identity op) h = h := RefFrame.ext (fun _ => rfl)
    simpa only [f] using s (identity op) h
  exact ⟨fun k a b u => identifies (k a b (Prod.ext (Prod.ext rfl ((e _).trans (e _).symm)) u)),
    fun k _ _ u => congrArg answers (k (Prod.mk.inj u).2)⟩
theorem impossible {i j : Bool} {Y Z U : Type} [Finite U] (r : motion → Y) (t : motion → Z)
    (s : scalar t) (tag : Possible i j → U) :
    ¬Return.solve (fun v => (isolated r t v,tag v)) answers := by
  rw [price r t s]
  obtain ⟨f,d,_⟩ := abundant (Raw.B j).finite_toSet (Raw.A i).finite_toSet (initial i j) TripleLoss.pre.1
  intro z
  have : Finite ℕ := Finite.of_injective (tag ∘ f) (z.comp d)
  exact not_finite ℕ
theorem rawCost (i j : Bool) (n : ℕ) :
    Nonempty (Binary.Family (Raw.B j) (Raw.A i) n) :=
  Binary.existsFamily (Raw.B j).finite_toSet (Raw.A i).finite_toSet (initial i j) TripleLoss.pre.1 n
end
end Synchrony
