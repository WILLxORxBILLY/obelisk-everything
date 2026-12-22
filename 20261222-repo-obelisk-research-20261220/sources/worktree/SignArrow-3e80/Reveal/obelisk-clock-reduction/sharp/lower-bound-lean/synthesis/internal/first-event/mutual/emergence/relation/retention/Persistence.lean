open Incidence Separation Interval Factor RelationLine Dihedral
def region (a i : ℤ) := -a ≤ i
def cap (a b : ℤ) := (a+b)/2
def read (a b : ℤ) := whole (region a) (region b)
theorem outward {a : ℤ} (h : 0 ≤ a) : rooted (region a) ∧ up (region a) ∧ ¬down (region a) := by
  refine ⟨⟨by unfold region;omega,fun i j k u l _ _ => le_trans u l⟩,?_,?_⟩
  · exact fun z => ⟨max z (-a),by unfold region;omega,by omega⟩
  · intro t;obtain ⟨i,c,d⟩ := t (-a-1);unfold region at c;omega
theorem aperture (a b z : ℤ) :
    sees (region a) (region b) z ↔ z ≤ cap a b := by
  unfold region cap sees
  constructor
  · rintro ⟨i,j,x,y,_,h⟩;omega
  · intro h;exact ⟨-a,a-2*z,le_rfl,by omega,by omega,by omega⟩
def label (a b z : ℤ) := Boundary.read (z-cap a b)
theorem labels (a b x y : ℤ) : read a b x = read a b y ↔ label a b x = label a b y := by
  rw [read,Incidence.fibres,aperture,aperture];unfold label Boundary.read;omega
theorem lag (a b z : ℤ) : label a b (z+1) = label a b z - 1 := by
  unfold label Boundary.read;omega
theorem forward (a b : ℤ) : descends (read a b) (shift 1) := by
  rw [Factor.fibres];intro x y e;unfold shift
  rw [labels,lag,lag,(labels _ _ _ _).mp e]
theorem clash (a b : ℤ) : broken (read a b) (cap a b) (cap a b + 1) := by
  unfold broken Ne;rw [labels,labels];unfold label Boundary.read;omega
theorem strict (a b : ℤ) : forwardOnly (read a b) :=
  ⟨forward a b,(collision _).mpr ⟨_,_,clash a b⟩⟩
theorem onset (a b z : ℤ) :
    recurrent (read a b) z ↔ ¬sees (region a) (region b) z := by
  rw [start _ (forward a b) (clash a b),aperture];omega
theorem menuLaw (a b : ℤ) (w : List Bool) :
    (descends (read a b) (eval step inv w) ↔
       Direction.safe (fun z => ¬sees (region a) (region b) z) (eval step inv w)) ∧
    (descends (read a b) (eval step inv w) ↔
       ∃ k : ℤ, 0 ≤ k ∧ eval step inv w = rot step inv ^ k) := by
  have same : recurrent (read a b) = fun z => ¬sees (region a) (region b) z :=
    funext fun z => propext (onset a b z)
  rw [← same];exact ⟨zeroReset _ (strict _ _) _,Factor.menu _ (strict _ _) _⟩
theorem atRoot (z w : ℤ) : read 0 0 z = read 0 0 w ↔ Boundary.read z = Boundary.read w := by
  rw [labels];simp [label,cap]
theorem canonical (z w : ℤ) :
    read 0 0 z = read 0 0 w ↔ Boundary.asks z = Boundary.asks w :=
  (atRoot z w).trans (Boundary.profile z w)
theorem minimal {Y : Type} (r : ℤ → Y) (p : Boundary.knows r) (d : descends r (shift 1)) :
    Return.solve r (read 0 0) := by
  have u := Boundary.minimal r p d
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at u ⊢
  exact fun x y e => (atRoot x y).mpr (u _ _ e)
-- No access to any extra datum beyond the full induced table.
theorem squeeze {Y : Type} (r : ℤ → Y) (legit : Return.solve (read 0 0) r)
    (p : Boundary.knows r) (d : descends r (shift 1)) :
    (∀ z w, r z = r w ↔ Boundary.read z = Boundary.read w) ∧
    forwardOnly r ∧ (∀ z, recurrent r z ↔ 0 < z) := by
  have l := minimal r p d
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at legit l
  have g (x y : ℤ) : r x = r y ↔ Boundary.read x = Boundary.read y :=
    ⟨fun a => (atRoot x y).mp (l x y a),fun a => legit x y ((atRoot x y).mpr a)⟩
  have h : broken r 0 1 := by unfold broken Ne;rw [g,g];unfold Boundary.read;omega
  exact ⟨g,⟨d,(collision _).mpr ⟨0,1,h⟩⟩,start r d h⟩
-- Two proper views with opposite extensions can retain the entire displacement.
def inward (i : ℤ) := i ≤ 0
theorem rival :
    ¬throughout (region 0) ∧ ¬throughout inward ∧
      Return.solve (whole (region 0) inward) id := by
  have t := outward (a:=0) (by decide +kernel)
  have s : rooted inward := ⟨le_refl _,fun _ _ _ _ _ a b => le_trans a b⟩
  refine ⟨fun h => ?_,fun h => ?_,(retention t.1 s).mpr ⟨Or.inl t.2.1,Or.inr ?_⟩⟩
  · have := h (-1);unfold region at this;omega
  · have := h 1;unfold inward at this;omega
  · exact fun k => ⟨min k 0,by unfold inward;omega,by omega⟩
theorem orientation {P : Domain} (p : rooted P) (a : ¬throughout P)
    (d : descends (whole P P) (shift 1)) :
    forwardOnly (whole P P) ∧ ∃! z, ¬recurrent (whole P P) z ∧ recurrent (whole P P) (z+1) := by
  have h : forwardOnly (whole P P) :=
    ⟨d,fun r => a ((identical p).mp ((retention p p).mpr
      ⟨(towardsRight p p).mp d,(towardsLeft p p).mp r⟩))⟩
  exact ⟨h,(endogenous _ h).2.2⟩
