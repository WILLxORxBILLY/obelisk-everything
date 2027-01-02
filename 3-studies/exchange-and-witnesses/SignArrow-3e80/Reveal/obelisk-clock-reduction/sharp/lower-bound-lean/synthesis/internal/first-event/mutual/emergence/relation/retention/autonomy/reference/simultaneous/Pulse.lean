namespace Pulse
open Tandem RefFrame RationalPorts Obelisk.One Synchrony
noncomputable section

def l : motion := exchange sentence none (some 0)
def r : motion := exchange sentence (some 2) (some 3)
def p := delta l r
def menu := Orbit.options p
def permitted := patch l r
theorem il : invol l := swap sentence _ _
theorem ir : invol r := swap sentence _ _
theorem different : l ≠ r := twoPort sentence (by simp) (by simp) (by norm_num) (by norm_num)
theorem nontrivial : p ≠ identity op := fun d => different ((delta_eq l r).mp d)
theorem two : covers permitted ∧ closed l r permitted ∧
    ∀ R : Pair op → Prop, covers R → closed l r R → ∀ x, permitted x → R x := least il ir
theorem actual : Function.Involutive (change l r) := Tandem.twice il ir
theorem active : closed l l (diag op) ∧ Function.Involutive (change l l) ∧
    ∀ e, change l l (e,e) ≠ (e,e) := by
  refine ⟨(stable l l).mpr rfl,Tandem.twice il il,?_⟩
  intro e h
  have d : join l e=e := (Prod.mk.inj h).1
  have u := congrArg (fun g : motion => g.val (some 1)) d
  have g : s op none (some 0) (some 1) = some 1 := e.val.injective u
  rw [affine] at g;norm_num at g

-- Every finite common postcomposition leaves the relative placement unchanged.
def together (g : motion) (z : Pair op) := (join z.1 g,join z.2 g)
def word : List motion → Pair op → Pair op
  | [],z => z
  | g::gs,z => word gs (together g z)
theorem synchronized (gs : List motion) (z : Pair op) : rel (word gs z) = rel z := by
  induction gs generalizing z with
  | nil => rfl
  | cons g gs ih => exact (ih _).trans (Gauge.intrinsic _ _ g)

theorem applyP (x : Pt) : p.val x = s op none (some 0) (s op (some 2) (some 3) x) := rfl

theorem separate (i j : Bool) (h : motion) (k : h ∈ menu) :
    Worlds.avoid (Raw.B j) (Raw.A i) h := by
  rcases k with k|k
  · rw [k];exact (Spectrum.valid i j).1
  · change h=p at k;subst h
    have d : ∀ i j, ∀ x ∈ Raw.B j, Unlabelled.turn none (some 0)
        (Unlabelled.turn (some 2) (some 3) x) ∉ Raw.A i := by decide +kernel
    intro x v
    rw [applyP,Unlabelled.arithmetic,Unlabelled.arithmetic]
    exact d i j x v

theorem realized (e f : motion) : permitted (e,f) ↔
    ∃ h ∈ menu, f=join h e := by
  rw [permitted,alternatives]
  have u : join (identity op) e=e := RefFrame.ext fun _ => rfl
  constructor
  · rintro (d|d)
    · exact ⟨_,Or.inl rfl,d.trans u.symm⟩
    · exact ⟨p,Or.inr rfl,d⟩
  · rintro ⟨h,t,g⟩
    rcases t with rfl|rfl
    · exact Or.inl (g.trans u)
    · exact Or.inr g

theorem apart (e f : motion) (k : permitted (e,f)) (i j : Bool) :
    Disjoint (Raw.L (e,i,j)) (Raw.R (f,i,j)) := by
  obtain ⟨h,t,rfl⟩ := (realized _ _).mp k
  apply Finset.disjoint_left.mpr
  intro z a b
  obtain ⟨x,u,rfl⟩ := Finset.mem_image.mp a
  obtain ⟨y,v,d⟩ := Finset.mem_image.mp b
  have eq : h.val y=x := e.val.injective d
  exact separate i j h t _ v (eq.symm ▸ u)

-- The same single set operation is used by both sides.
def rule (U V : Finset Pt) :=
  ∃ a b c, Unlabelled.shape U a b c ∧ V=U.image (s op a b)
theorem moveSet (U : Finset Pt) (g : motion) (a b : Pt) :
    U.image (join (exchange sentence a b) g).val =
      (U.image g.val).image (s op (g.val a) (g.val b)) := by
  rw [Finset.image_image]
  exact Finset.image_congr fun x _ => g.property _ _ x
theorem leftRule (e : motion) (i j : Bool) (V : Finset Pt) :
    rule (Raw.L (e,i,j)) V ↔ V=Raw.L (join l e,i,j) := by
  constructor
  · rintro ⟨a,b,c,u,rfl⟩
    have d : (a,b,c)=(e.val none,e.val (some 0),e.val (some 1)) :=
      (Raw.selectL _ _ _ _).mp u
    obtain ⟨rfl,w⟩ := Prod.mk.inj d
    obtain ⟨rfl,rfl⟩ := Prod.mk.inj w
    exact (moveSet (Raw.A i) e _ _).symm
  · rintro rfl
    exact ⟨_,_,_,Raw.seen e (Raw.markedL i),moveSet (Raw.A i) e _ _⟩
theorem rightRule (e : motion) (i j : Bool) (V : Finset Pt) :
    rule (Raw.R (e,i,j)) V ↔ V=Raw.R (join r e,i,j) := by
  constructor
  · rintro ⟨a,b,c,u,rfl⟩
    have d : (a,b,c)=(e.val (some 2),e.val (some 3),e.val (some 4)) :=
      (Raw.selectR _ _ _ _).mp u
    obtain ⟨rfl,w⟩ := Prod.mk.inj d
    obtain ⟨rfl,rfl⟩ := Prod.mk.inj w
    exact (moveSet (Raw.B j) e _ _).symm
  · rintro rfl
    exact ⟨_,_,_,Raw.seen e (Raw.markedR j),moveSet (Raw.B j) e _ _⟩

theorem alternative (e : motion) (i j : Bool) :
    ∃ a b c, Unlabelled.shape (Raw.R (e,i,j)) a b c ∧
    Price.cook a b c=(e.val none,e.val (some 0),e.val (some 1)) := by
  exact ⟨_,_,_,Raw.seen e (Raw.markedR j),Price.recipe _⟩

theorem oldFrame : ¬Return.solve (Orbit.cls menu) id := by
  rw [Orbit.exactLoss]
  intro h
  exact nontrivial (h (Or.inr rfl) (Or.inl rfl))
end
end Pulse
