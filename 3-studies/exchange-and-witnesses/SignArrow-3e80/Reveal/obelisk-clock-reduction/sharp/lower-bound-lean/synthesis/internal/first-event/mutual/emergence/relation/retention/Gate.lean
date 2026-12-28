open Domino Persistence Incidence Factor
abbrev View := Site → Prop
-- Only the two involutions, a root and a set of internally available endpoints.
inductive Walk (L : View) : Site → Prop
  | start : L leftRoot → Walk L leftRoot
  | hop {x : Site} (b : Bool) : Walk L x → L (pair b x) → Walk L (pair b x)
def internal (L : View) := L leftRoot ∧ ∀ x, L x → Walk L x
def separate (L : View) := ¬L (pair false leftRoot)
def outer (x : Site) := 0 ≤ x.1
theorem crossing {x : Site} (h : outer x) (b : Bool) :
    outer (pair b x) ∨ pair b x = pair false leftRoot := by
  rcases x with ⟨i,s⟩
  cases s <;> cases b <;> simp [outer,pair,leftRoot] at h ⊢ <;> omega
theorem bound {L : View} (s : separate L) {x : Site} (w : Walk L x) : outer x := by
  induction w with
  | start _ => exact le_rfl
  | hop b _ e ih =>
    rcases crossing ih b with a|a
    · exact a
    · rw [a] at e;exact (s e).elim
theorem largest : internal outer ∧ separate outer ∧
    ∀ L : View, internal L → separate L → ∀ x, L x → outer x := by
  refine ⟨⟨le_rfl,?_⟩,by simp [separate,outer,pair,leftRoot],
    fun _ l s x e => bound s (l.2 x e)⟩
  have k (n : ℕ) : Walk outer (n,false) := by
    induction n with
    | zero => exact Walk.start le_rfl
    | succ n ih =>
      rw [Nat.cast_succ]
      exact Walk.hop false (Walk.hop true ih (by simp [outer,pair])) (by simp [outer,pair];omega)
  rintro ⟨i,s⟩ h
  have t := k i.toNat
  rw [Int.toNat_of_nonneg (show 0 ≤ i from h)] at t
  cases s
  · exact t
  · exact Walk.hop true t h
def apart (L R : View) := ∀ x y, L x → R y → x ≠ mirror 0 y
theorem exclusion {L R : View} (l : internal L) (r : internal R) :
    apart L R ↔ separate L ∧ separate R := by
  have k : mirror 0 leftRoot = pair false leftRoot := by simp [mirror,leftRoot,pair]
  constructor
  · intro d
    refine ⟨fun a => d _ _ a r.1 k.symm,fun a => d _ _ l.1 a ?_⟩
    rw [← k,refl 0 leftRoot]
  · rintro ⟨u,v⟩ x y i j e
    have a := bound u (l.2 _ i)
    have b := bound v (r.2 _ j)
    rw [e] at a;unfold outer at a b;simp only [mirror] at a;omega
def active (L R : View) (b : Bool) (x : Site) := if b then R x else L x
def atSide (z : ℤ) (b : Bool) (x : Site) := if b then mirror z x else x
def joint (L R : View) (z : ℤ) (s t : Bool) (x y : Site) (a : Option Bool) :=
  active L R s x ∧ active L R t y ∧ test a (atSide z s x) = atSide z t y
theorem ceiling {L R : View} (l : internal L) (r : internal R) (d : apart L R) :
    Return.solve (read 0 0) (joint L R) := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  obtain ⟨u,v⟩ := (exclusion l r).mp d
  have k (b : Bool) (x : Site) (a : active L R b x) (z : ℤ) :
      (chart (region 0) (region 0) z b x).1 := by
    cases b
    · simpa [chart,region] using (show 0 ≤ x.1 from bound u (l.2 x a))
    · simpa [chart,region] using (show 0 ≤ x.1 from bound v (r.2 x a))
  have m (z : ℤ) (s t : Bool) (x y : Site) (a : Option Bool) :
      joint L R z s t x y a ↔ active L R s x ∧ active L R t y ∧ read 0 0 z s t x y a := by
    have f (b : Bool) (w : Site) : (chart (region 0) (region 0) z b w).2 = atSide z b w := by
      cases b <;> rfl
    unfold joint Persistence.read whole;rw [f,f]
    exact ⟨fun ⟨i,j,e⟩ => ⟨i,j,k _ _ i _,k _ _ j _,e⟩,fun ⟨i,j,_,_,e⟩ => ⟨i,j,e⟩⟩
  intro z w e;funext s t x y a;apply propext;rw [m,m,e]
theorem contact {L R : View} (l : internal L) (r : internal R) :
    Boundary.knows (joint L R) := by
  have k (z : ℤ) : joint L R z false true leftRoot leftRoot (some false) ↔ z=0 := by
    change L leftRoot ∧ R leftRoot ∧ pair false leftRoot = mirror z leftRoot ↔ z=0
    simp only [l.1,r.1,true_and];simp [pair,leftRoot,mirror];omega
  rw [Boundary.knows,Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro z w e;rw [← k,← k,e]
theorem collapse {L R : View} (l : internal L) (r : internal R) (d : apart L R) :
    (∀ z w : ℤ, 0 < z → 0 < w → joint L R z = joint L R w) ∧
    joint L R 0 ≠ joint L R 1 ∧ ¬descends (joint L R) (shift (-1)) := by
  have a := ceiling l r d
  have c := contact l r
  rw [Boundary.knows] at c
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at a c
  have t (z w : ℤ) (i : 0 < z) (j : 0 < w) : joint L R z = joint L R w := by
    apply a;rw [atRoot];unfold Boundary.read;omega
  have h : joint L R 0 ≠ joint L R 1 := fun e => by have := c _ _ e;simp at this
  refine ⟨t,h,?_⟩
  rw [Factor.fibres]
  intro u
  have y := u 1 2 (t 1 2 (by omega) (by omega))
  rw [shift,shift,show (1:ℤ)+ -1=0 by omega,show (2:ℤ)+ -1=1 by omega] at y
  exact h y
theorem exactRecord {L R : View} (l : internal L) (r : internal R) (d : apart L R)
    (u : descends (joint L R) (shift 1)) :
    (∀ z w, joint L R z = joint L R w ↔ Boundary.read z = Boundary.read w) ∧
    forwardOnly (joint L R) ∧ (∀ z, recurrent (joint L R) z ↔ 0 < z) :=
  squeeze _ (ceiling l r d) (contact l r) u
theorem tight : apart outer outer ∧ joint outer outer = read 0 0 := by
  refine ⟨(exclusion largest.1 largest.1).mpr ⟨largest.2.1,largest.2.1⟩,?_⟩
  funext z s t x y a
  cases s <;> cases t <;> simp [joint,active,outer,atSide,Persistence.read,whole,chart,region]
theorem noFinite {L R : View} (l : internal L) (r : internal R) (d : apart L R)
    {Y : Type} [Finite Y] (tag : ℤ → Y) :
    ¬Return.solve (fun z => (joint L R z,tag z)) id := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro h
  have j : Function.Injective (fun n : ℕ => tag (n+1)) := by
    intro a b e
    have k : (a:ℤ)+1=(b:ℤ)+1 := h _ _ (Prod.ext ((collapse l r d).1 _ _ (by omega) (by omega)) e)
    omega
  have : Finite ℕ := Finite.of_injective _ j
  exact not_finite ℕ
-- Express both charts independently using their own actual roots.
variable {X : Type} (F : Bool → X → X) (h : Return.involutions F) (x : X)
def pointAt (z : ℤ) (s : Bool) (u : Site) :=
  Universal.place F h (if s then Endpoint.mate F h x false z else x) u
theorem align (z : ℤ) (s : Bool) (u : Site) :
    pointAt F h x z s u = Universal.place F h x (atSide z s u) := by
  cases s
  · rfl
  · simp only [pointAt,atSide,ite_true,Universal.rightChart,(Universal.rooted F h x z).2]
def actual (L R : View) (z : ℤ) (s t : Bool) (u v : Site) (a : Option Bool) :=
  active L R s u ∧ active L R t v ∧
  (match a with
   | none => pointAt F h x z s u
   | some b => F b (pointAt F h x z s u)) = pointAt F h x z t v
def independent (L R : View) :=
  ∀ u v, L u → R v → pointAt F h x 0 false u ≠ pointAt F h x 0 true v
theorem actualTable (f : ∀ b v, F b v ≠ v) (p : Endpoint.infiniteTrack F h) (L R : View) :
    actual F h x L R = joint L R := by
  funext z s t u v a
  have j := Universal.embedded F h x f p
  cases a <;> simp only [actual,joint,align,test,← Universal.edge F h x,j.eq_iff]
theorem consequence (f : ∀ b v, F b v ≠ v) (p : Endpoint.infiniteTrack F h)
    {L R : View} (l : internal L) (r : internal R) (d : independent F h x L R) :
    let T := actual F h x L R
    (∀ z w : ℤ, 0 < z → 0 < w → T z = T w) ∧
    T 0 ≠ T 1 ∧ ¬descends T (shift (-1)) ∧
    (∀ (Y : Type) [Finite Y] (tag : ℤ → Y), ¬Return.solve (fun z => (T z,tag z)) id) ∧
    (descends T (shift 1) → ∀ z w, T z = T w ↔ Boundary.asks z = Boundary.asks w) := by
  dsimp only
  rw [actualTable F h x f p]
  have a : apart L R := by
    intro u v i j e
    apply d u v i j
    simp only [align,atSide,ite_true,Bool.false_eq_true,ite_false,e]
  have c := collapse l r a
  exact ⟨c.1,c.2.1,c.2.2,fun _ _ tag => noFinite l r a tag,
    fun k z w => ((exactRecord l r a k).1 z w).trans (Boundary.profile z w)⟩
