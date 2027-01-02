import Std
set_option autoImplicit false

/-!
Conditional part of Theorem P in AUDIT.md. G is the deck group, X the cover
and E the set of ALL named splits. A predicate on G may also represent a
family of elements. The proofs need no subgroup laws or rank assumption.
Geometry must supply effective ordered charts, fixed-locus connectivity,
smoothing and continuation over open strata. None is inferred from Lean.
-/
namespace Support

variable {G X E : Type} [DecidableEq E]

def unitVector (e : E) : E → Fin 5 := fun f => if f = e then 1 else 0

/-- In a chart centered at x, y is obtained by varying the smooth coordinates
and possibly smoothing nodes. Values of χ away from a stabilizer are unused.
The coordinates of χ are exponents, extended by zero off the tree. -/
structure Atlas (G X E : Type) [DecidableEq E] where
  fix : X → G → Prop
  node : X → E → Prop
  chart : X → X → Prop
  χ : X → G → E → Fin 5
  detected : ∀ x h k, fix x h → fix x k → χ x h = χ x k → h = k
  present : ∀ x h e, fix x h → χ x h e ≠ 0 → node x e
  unitAt : ∀ x e, node x e → ∃ h, fix x h ∧ χ x h = unitVector e
  localFix : ∀ x y h, chart x y →
    (fix y h ↔ fix x h ∧ ∀ e, χ x h e ≠ 0 → node y e)
  localChar : ∀ x y h, chart x y → fix y h → χ y h = χ x h
  move : G → X → X
  conj : G → G → G
  equivFix : ∀ g x h, fix x h → fix (move g x) (conj g h)
  equivChar : ∀ g x h, fix x h → χ (move g x) (conj g h) = χ x h

namespace Atlas
variable (c : Atlas G X E)

/-- Paths are used only through finite chains of overlapping centered charts. -/
inductive Chain (P : X → Prop) (x : X) : X → Prop where
  | start : P x → Chain P x x
  | step {u v : X} : Chain P x u → P v → (c.chart u v ∨ c.chart v u) → Chain P x v

def Fixed (A : G → Prop) (x : X) := ∀ h, A h → c.fix x h

def Connected (A : G → Prop) :=
  ∀ x y, c.Fixed A x → c.Fixed A y → c.Chain (c.Fixed A) x y

def Active (x : X) (A : G → Prop) (e : E) := ∃ h, A h ∧ c.χ x h e ≠ 0

def Code (x : X) (A : G → Prop) (v : E → Fin 5) := ∃ h, A h ∧ c.χ x h = v

def Units (x : X) (A : G → Prop) (h : G) :=
  c.fix x h ∧ ∃ e, c.Active x A e ∧ c.χ x h = unitVector e

def Carries (g : G) (A B : G → Prop) :=
  ∀ k, B k ↔ ∃ h, A h ∧ c.conj g h = k

/-- Connected fixed sets make each individual character intrinsic. -/
theorem intrinsic {A : G → Prop} (conn : c.Connected A) {x y : X}
    (hx : c.Fixed A x) (hy : c.Fixed A y) {h : G} (ha : A h) :
    c.χ x h = c.χ y h := by
  have path := conn x y hx hy
  clear hy
  induction path with
  | start => rfl
  | @step u v path hv edge ih =>
    rcases edge with f | b
    · exact ih.trans (c.localChar u v h f (hv h ha)).symm
    · have hu : c.Fixed A u := by
        cases path with
        | start p => exact p
        | step _ p _ => exact p
      exact ih.trans (c.localChar v u h b (hu h ha))

/-- The other direction of continuation. A deck element still fixes the
endpoint if its nonzero coordinates persist throughout the chain. -/
theorem persist {P : X → Prop} {x y : X} {h : G} (hx : c.fix x h)
    (path : c.Chain P x y)
    (keep : ∀ u, P u → ∀ e, c.χ x h e ≠ 0 → c.node u e) :
    c.fix y h ∧ c.χ y h = c.χ x h := by
  induction path with
  | start => exact ⟨hx, rfl⟩
  | @step u v _ hv edge ih =>
    rcases edge with f | b
    · have fv := (c.localFix u v h f).mpr
        ⟨ih.1, fun e he => keep v hv e (by rw [← ih.2]; exact he)⟩
      exact ⟨fv, (c.localChar u v h f fv).trans ih.2⟩
    · exact ⟨((c.localFix v u h b).mp ih.1).1,
        (c.localChar v u h b ih.1).symm.trans ih.2⟩

/-- Carries preserves the entire collection of exponent vectors. -/
theorem codeInvariant {A B : G → Prop} {x y : X} {g : G}
    (hx : c.Fixed A x) (hy : c.Fixed B y) (cb : c.Connected B)
    (cg : c.Carries g A B) : ∀ v, c.Code x A v ↔ c.Code y B v := by
  have hz : c.Fixed B (c.move g x) := by
    intro k hk
    obtain ⟨h, ha, rfl⟩ := (cg k).mp hk
    exact c.equivFix g x h (hx h ha)
  have matchChar (h : G) (ha : A h) : c.χ y (c.conj g h) = c.χ x h :=
    (c.intrinsic cb hy hz ((cg _).mpr ⟨h,ha,rfl⟩)).trans (c.equivChar g x h (hx h ha))
  intro v
  constructor
  · rintro ⟨h, ha, he⟩
    exact ⟨_, (cg _).mpr ⟨h,ha,rfl⟩, (matchChar h ha).trans he⟩
  · rintro ⟨k, hk, he⟩
    obtain ⟨h, ha, rfl⟩ := (cg k).mp hk
    exact ⟨h, ha, (matchChar h ha).symm.trans he⟩

/-- The normalizer fixes each element of A and all its supporting unit
rotations. These need not themselves be elements of A. -/
theorem normalizer {A : G → Prop} {x : X} {g : G}
    (hx : c.Fixed A x) (conn : c.Connected A) (cg : c.Carries g A A) :
    ∀ h, A h ∨ c.Units x A h → c.conj g h = h := by
  have hy : c.Fixed A (c.move g x) := by
    intro k hk
    obtain ⟨h, ha, rfl⟩ := (cg k).mp hk
    exact c.equivFix g x h (hx h ha)
  intro h hh
  have lift : c.fix x h ∧ ∀ e, c.χ x h e ≠ 0 → c.Active x A e := by
    rcases hh with ha | ⟨hf,e,he,hχ⟩
    · exact ⟨hx h ha, fun _ p => ⟨h,ha,p⟩⟩
    · refine ⟨hf, ?_⟩
      intro f p
      by_cases eq : f = e
      · exact eq.symm ▸ he
      · simp [hχ, unitVector, eq] at p
  have cont := c.persist lift.1 (conn x _ hx hy) (by
    intro u hu e he
    obtain ⟨k,hk,hne⟩ := lift.2 e he
    exact c.present u k e (hu k hk) (by rw [← c.intrinsic conn hx hu hk]; exact hne))
  exact c.detected _ _ _ (c.equivFix g x h lift.1) cont.1
    ((c.equivChar g x h lift.1).trans cont.2.symm)

/-- Conversely it suffices to centralize the unit rotations. Here one
uses connectivity only for their joint fixed set. -/
theorem normalizerIff {A : G → Prop} {x : X} {g : G}
    (hx : c.Fixed A x) (conn : c.Connected A) (cu : c.Connected (c.Units x A)) :
    c.Carries g A A ↔ ∀ h, c.Units x A h → c.conj g h = h := by
  constructor
  · exact fun cg h hh => c.normalizer hx conn cg h (.inr hh)
  intro central
  have fx : c.Fixed (c.Units x A) x := fun _ hr => hr.1
  have fy : c.Fixed (c.Units x A) (c.move g x) := by
    intro r hr
    rw [← central r hr]
    exact c.equivFix g x r hr.1
  have pointwise (h : G) (ha : A h) : c.conj g h = h := by
    have cont := c.persist (hx h ha) (cu x _ fx fy) (by
      intro u hu e he
      obtain ⟨r,hf,hχ⟩ := c.unitAt x e (c.present _ _ _ (hx h ha) he)
      have hr : c.Units x A r := ⟨hf,e,⟨h,ha,he⟩,hχ⟩
      apply c.present u r e (hu r hr)
      rw [← c.intrinsic cu fx hu hr, hχ]
      simp [unitVector])
    exact c.detected _ _ _ (c.equivFix g x h (hx h ha)) cont.1
      ((c.equivChar g x h (hx h ha)).trans cont.2.symm)
  intro k
  constructor
  · exact fun hk => ⟨k,hk,pointwise k hk⟩
  · rintro ⟨h,ha,rfl⟩
    rw [pointwise h ha]
    exact ha

/-- Independent root coordinates allow any chosen subset of nodes to remain. -/
def Smoothing :=
  ∀ x (S : E → Prop), (∀ e, S e → c.node x e) →
    ∃ y, c.chart x y ∧ ∀ e, c.node y e ↔ S e

/-- Downstairs the open stratum is path connected. Lift a path, then
use transitivity on the terminal fiber. This hypothesis specifies no
action on the stabilizers along the path. -/
def Strata :=
  ∀ x y, (∀ e, c.node x e ↔ c.node y e) →
    ∃ g z, c.move g z = y ∧ c.Chain (fun u => ∀ e, c.node u e ↔ c.node x e) x z

/-- The common support determines a single change of frame for every
matched pair of elements, even when one list has repetitions. -/
theorem matchFrames (smooth : c.Smoothing) (link : c.Strata)
    {A B : G → Prop} {x y : X} (hx : c.Fixed A x) (hy : c.Fixed B y)
    (same : ∀ e, c.Active x A e ↔ c.Active y B e) :
    ∃ g, ∀ h k, A h → B k → c.χ x h = c.χ y k → c.conj g h = k := by
  have nodes {D : G → Prop} {z : X} (hz : c.Fixed D z) :
      ∀ e, c.Active z D e → c.node z e := by
    rintro e ⟨h,ha,he⟩
    exact c.present _ _ _ (hz h ha) he
  obtain ⟨u,xu,nu⟩ := smooth x _ (nodes hx)
  obtain ⟨v,yv,nv⟩ := smooth y _ (nodes hy)
  obtain ⟨g,z,hg,path⟩ := link u v (fun e => (nu e).trans ((same e).trans (nv e).symm))
  refine ⟨g, ?_⟩
  intro h k ha hb heq
  have fu := (c.localFix x u h xu).mpr
    ⟨hx h ha, fun e he => (nu e).mpr ⟨h,ha,he⟩⟩
  have fv := (c.localFix y v k yv).mpr
    ⟨hy k hb, fun e he => (nv e).mpr ⟨k,hb,he⟩⟩
  have cont := c.persist fu path (fun t ht e he =>
    (ht e).mpr (c.present _ _ _ fu he))
  have fg := c.equivFix g z h cont.1
  have χg := c.equivChar g z h cont.1
  rw [hg] at fg χg
  apply c.detected v _ _ fg fv
  rw [χg, cont.2, c.localChar x u h xu fu, c.localChar y v k yv fv, heq]

/-- Classification of represented families up to conjugacy. The code uses
the original labels and retains all correlations between coordinates. -/
theorem classification (smooth : c.Smoothing) (link : c.Strata)
    {A B : G → Prop} {x y : X} (hx : c.Fixed A x) (hy : c.Fixed B y)
    (cb : c.Connected B) :
    (∃ g, c.Carries g A B) ↔ ∀ v, c.Code x A v ↔ c.Code y B v := by
  constructor
  · rintro ⟨g,hg⟩
    exact c.codeInvariant hx hy cb hg
  intro codes
  have same (e : E) : c.Active x A e ↔ c.Active y B e := by
    constructor
    · rintro ⟨h,hh,he⟩
      obtain ⟨k,hk,hχ⟩ := (codes _).mp ⟨h,hh,rfl⟩
      exact ⟨k,hk,by rw [hχ]; exact he⟩
    · rintro ⟨k,hk,he⟩
      obtain ⟨h,hh,hχ⟩ := (codes _).mpr ⟨k,hk,rfl⟩
      exact ⟨h,hh,by rw [hχ]; exact he⟩
  obtain ⟨g,hg⟩ := c.matchFrames smooth link hx hy same
  refine ⟨g, ?_⟩
  intro k
  constructor
  · intro hk
    obtain ⟨h,hh,hχ⟩ := (codes _).mpr ⟨k,hk,rfl⟩
    exact ⟨h,hh,hg _ _ hh hk hχ⟩
  · rintro ⟨h,hh,rfl⟩
    obtain ⟨k,hk,hχ⟩ := (codes _).mp ⟨h,hh,rfl⟩
    rw [hg _ _ hh hk hχ.symm]
    exact hk

/-- Unlike setwise conjugacy, this conclusion respects the supplied indexing.
For positively oriented cut meridians the matched vectors are unit vectors. -/
theorem simultaneous (smooth : c.Smoothing) (link : c.Strata)
    {I : Type} (a b : I → G) (x y : X)
    (hx : ∀ i, c.fix x (a i)) (hy : ∀ i, c.fix y (b i))
    (agree : ∀ i, c.χ x (a i) = c.χ y (b i)) :
    ∃ g, ∀ i, c.conj g (a i) = b i := by
  let A := fun h => ∃ i, a i = h
  let B := fun k => ∃ i, b i = k
  have fa : c.Fixed A x := by
    rintro _ ⟨i,rfl⟩
    exact hx i
  have fb : c.Fixed B y := by
    rintro _ ⟨i,rfl⟩
    exact hy i
  have same (e : E) : c.Active x A e ↔ c.Active y B e := by
    constructor
    · rintro ⟨_,⟨i,rfl⟩,he⟩
      exact ⟨b i,⟨i,rfl⟩,by rw [← agree i]; exact he⟩
    · rintro ⟨_,⟨i,rfl⟩,he⟩
      exact ⟨a i,⟨i,rfl⟩,by rw [agree i]; exact he⟩
  obtain ⟨g,hg⟩ := c.matchFrames smooth link fa fb same
  exact ⟨g,fun i => hg _ _ ⟨i,rfl⟩ ⟨i,rfl⟩ (agree i)⟩

#print axioms intrinsic
#print axioms persist
#print axioms codeInvariant
#print axioms normalizer
#print axioms normalizerIff
#print axioms matchFrames
#print axioms classification
#print axioms simultaneous

end Atlas
end Support
