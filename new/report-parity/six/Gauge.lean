import SixLift

/-!
For a fixed four-bit label space, fixed B and fixed squares, there is no
further choice of an extension group up to a change of section. This does
not choose the sign of any individual lift.
-/
namespace SixLift.Gauge
set_option maxHeartbeats 4000000
set_option maxRecDepth 10000

local instance forallProd {α β : Type} (p : α × β → Prop) [Decidable (∀ a b, p (a,b))] :
    Decidable (∀ t, p t) :=
  decidable_of_iff (∀ a b, p (a,b)) ⟨fun h t => h t.1 t.2, fun h a b => h (a,b)⟩

abbrev Coc := V → V → Bool
def prod (b : Coc) (g h : E) : E := (g.1 ^^ h.1 ^^ b g.2 h.2, add g.2 h.2)
def diff (b c : Coc) (x y : V) := b x y ^^ c x y
def tilt (t : V → Bool) (g : E) : E := (g.1 ^^ t g.2, g.2)

theorem tilt_twice (t : V → Bool) (g : E) : tilt t (tilt t g) = g := by
  simp [tilt]
theorem tilt_fixed (t : V → Bool) (h : t zero = false) (s : Bool) :
    tilt t (central s) = central s := by simp [tilt,central,h]

private theorem regroup : ∀ a b c d e f g : Bool,
    (d ^^ e) = (f ^^ g) → (a ^^ b ^^ d ^^ c ^^ e) = (a ^^ (b ^^ c ^^ f) ^^ g) := by decide

theorem assoc {b c : Coc} (hb : SignLaw b) (hc : SignLaw c) (g h k : E) :
    prod (diff b c) (prod (diff b c) g h) k = prod (diff b c) g (prod (diff b c) h k) := by
  have swap : ∀ a b c d : Bool, ((a ^^ b) ^^ (c ^^ d)) = ((a ^^ c) ^^ (b ^^ d)) := by decide
  have coc : ∀ x y z, (diff b c x y ^^ diff b c (add x y) z) =
      (diff b c y z ^^ diff b c x (add y z)) := by
    intro x y z
    unfold diff
    rw [swap, hb.coc, hc.coc, swap]
  have addA := congrArg Prod.snd (mul_assoc zero g h k)
  exact Prod.ext (regroup _ _ _ _ _ _ _ (coc g.2 h.2 k.2))
    addA

theorem commute {b c : Coc} (hb : SignLaw b) (hc : SignLaw c) (g h : E) :
    prod (diff b c) g h = prod (diff b c) h g := by
  have bits : ∀ p q u v : Bool, (p ^^ q) = (u ^^ v) → (p ^^ u) = (q ^^ v) := by decide
  have symm : diff b c g.2 h.2 = diff b c h.2 g.2 :=
    bits _ _ _ _ ((hb.comm _ _).trans (hc.comm _ _).symm)
  unfold prod
  rw [Bool.xor_comm g.1 h.1, symm, show ∀ x y, add x y = add y x by decide]

def axis (u : V) (s : Bool) : E := (false,if s then u else zero)

theorem axis_add {b c : Coc} (hb : SignLaw b) (hc : SignLaw c)
    (sq : ∀ x, b x x = c x x) (u : V) (s t : Bool) :
    axis u (s ^^ t) = prod (diff b c) (axis u s) (axis u t) := by
  have a : ∀ x, add x x = zero ∧ add x zero = x ∧ add zero x = x := by decide
  cases s <;> cases t <;>
    simp [prod,axis,diff,hb.normL,hb.normR,hc.normL,hc.normR,sq,
      (a _).1,(a _).2.1,(a _).2.2]

def join (d : Coc) (f g : V → E) (x : V) := prod d (f x) (g x)
def additive (d : Coc) (f : V → E) : Prop := ∀ x y, f (add x y) = prod d (f x) (f y)
theorem join_add {b c : Coc} (hb : SignLaw b) (hc : SignLaw c) {f g : V → E}
    (hf : additive (diff b c) f) (hg : additive (diff b c) g) :
    additive (diff b c) (join (diff b c) f g) := by
  intro x y
  unfold join
  rw [hf,hg,assoc hb hc, ← assoc hb hc (f y), commute hb hc (f y) (g x),
    assoc hb hc (g x), ← assoc hb hc (f x)]

def s (d : Coc) : V → E :=
  join d (join d (fun x => axis (Z,O) x.1.1) (fun x => axis (X,O) x.1.2))
    (join d (fun x => axis (O,Z) x.2.1) (fun x => axis (O,X) x.2.2))

theorem section_projection (d : Coc) (x : V) : (s d x).2 = x := by
  simp only [s, join, prod, axis]
  revert x
  decide

theorem s_add {b c : Coc} (hb : SignLaw b) (hc : SignLaw c) (sq : ∀ x, b x x = c x x) :
    additive (diff b c) (s (diff b c)) := by
  unfold s
  apply join_add hb hc <;> apply join_add hb hc <;> intro x y
  · exact axis_add hb hc sq (Z,O) x.1.1 y.1.1
  · exact axis_add hb hc sq (X,O) x.1.2 y.1.2
  · exact axis_add hb hc sq (O,Z) x.2.1 y.2.1
  · exact axis_add hb hc sq (O,X) x.2.2 y.2.2

-- Tilting by t(x) changes no square if t(0)=0. Conversely, the product in
-- the difference extension of the four coordinate lifts supplies such a t.
theorem section_equivalence {b c : Coc} (hb : SignLaw b) (hc : SignLaw c) :
    (∀ x, b x x = c x x) ↔
      ∃ t, t zero = false ∧ ∀ g h, tilt t (prod b g h) = prod c (tilt t g) (tilt t h) := by
  constructor
  · intro sq
    let t := fun x => (s (diff b c) x).1
    have key (x y : V) : t (add x y) = (t x ^^ t y ^^ (b x y ^^ c x y)) := by
      unfold t
      rw [s_add hb hc sq x y]
      simp only [prod, section_projection, diff]
    refine ⟨t, ?_, ?_⟩
    · have e := key zero zero
      simpa [hb.normL,hc.normL,show add zero zero = zero by decide] using e
    · intro g h
      refine Prod.ext ?_ rfl
      simp only [tilt, prod, key]
      exact (show ∀ a b c d e f : Bool,
        (a ^^ b ^^ c ^^ (d ^^ e ^^ (c ^^ f))) = (a ^^ d ^^ (b ^^ e) ^^ f) by decide)
        _ _ _ _ _ _
  · rintro ⟨t,ht,hom⟩ x
    have e := congrArg Prod.fst (hom (false,x) (false,x))
    simpa [tilt,prod,show ∀ y, add y y = zero by decide,ht] using e

theorem conditional_uniqueness {b : Coc} (hb : SignLaw b)
    (hL : movable (fun u => b (u,O) (u,O))) (hR : movable (fun v => b (O,v) (O,v))) :
    ∃ t, t zero = false ∧ ∀ g h, tilt t (prod b g h) = mul bothQ (tilt t g) (tilt t h) := by
  have e := (square_selection hb).mp ⟨hL,hR⟩
  exact (section_equivalence hb (models bothQ)).mp fun x =>
    (congrFun e x).trans (diagonal bothQ x).symm

def gauge (b c : Coc) (t : V → Bool) : Prop :=
  t zero = false ∧ ∀ x y, b x y = (c x y ^^ t x ^^ t y ^^ t (add x y))

theorem gauge_iff (b c : Coc) (t : V → Bool) :
    gauge b c t ↔
      t zero = false ∧ ∀ g h, tilt t (prod b g h) = prod c (tilt t g) (tilt t h) := by
  constructor
  · rintro ⟨ht,eq⟩
    refine ⟨ht, ?_⟩
    intro g h
    refine Prod.ext ?_ rfl
    simp only [tilt,prod,eq]
    exact (show ∀ a b c d e f : Bool,
      (a ^^ b ^^ (c ^^ d ^^ e ^^ f) ^^ f) = (a ^^ d ^^ (b ^^ e) ^^ c) by decide)
      _ _ _ _ _ _
  · rintro ⟨ht,hom⟩
    refine ⟨ht, ?_⟩
    intro x y
    have e := congrArg Prod.fst (hom (false,x) (false,y))
    simp only [tilt,prod,Bool.false_xor] at e
    exact (show ∀ a b c d e : Bool,
      (a ^^ e) = (c ^^ d ^^ b) → a = (b ^^ c ^^ d ^^ e) by decide) _ _ _ _ _ e

theorem same_square_iff_gauge {b c : Coc} (hb : SignLaw b) (hc : SignLaw c) :
    (∀ x, b x x = c x x) ↔ ∃ t, gauge b c t := by
  rw [section_equivalence hb hc]
  exact exists_congr fun t => (gauge_iff b c t).symm

theorem canonical_iff {b : Coc} (hb : SignLaw b) (r : V) :
    (∀ x, b x x = Q r x) ↔
    ∃ f : V → Bool, f zero = false ∧
      ∀ x y, b x y = (C r x y ^^ f x ^^ f y ^^ f (add x y)) := by
  have eq := same_square_iff_gauge hb (models r)
  simp only [diagonal] at eq
  exact eq

theorem canonical {b : Coc} (hb : SignLaw b) :
    ∃ f, gauge b (C (readSquares (fun x => b x x))) f :=
  (canonical_iff hb _).mp (classify _ (forced_polar hb))

-- The complete remaining freedom in f is addition of a linear character.
theorem gauge_freedom {b c : Coc} {f : V → Bool} (h : gauge b c f) (g : V → Bool) :
    gauge b c g ↔
      ∀ x y, (f (add x y) ^^ g (add x y)) = ((f x ^^ g x) ^^ (f y ^^ g y)) := by
  have bits : ∀ a b c d e i j : Bool,
      (a ^^ b ^^ c ^^ d) = (a ^^ e ^^ i ^^ j) ↔
      (d ^^ j) = ((b ^^ e) ^^ (c ^^ i)) := by decide
  constructor
  · intro h' x y
    exact (bits (c x y) _ _ _ _ _ _).mp ((h.2 x y).symm.trans (h'.2 x y))
  · intro linear
    refine ⟨?_,?_⟩
    · have e := linear zero zero
      simpa [show add zero zero = zero by decide,h.1] using e
    · intro x y
      exact (h.2 x y).trans ((bits _ _ _ _ _ _ _).mpr (linear x y))

end SixLift.Gauge
#print axioms SixLift.Gauge.tilt_twice
#print axioms SixLift.Gauge.tilt_fixed
#print axioms SixLift.Gauge.assoc
#print axioms SixLift.Gauge.commute
#print axioms SixLift.Gauge.axis_add
#print axioms SixLift.Gauge.join_add
#print axioms SixLift.Gauge.section_projection
#print axioms SixLift.Gauge.s_add
#print axioms SixLift.Gauge.section_equivalence
#print axioms SixLift.Gauge.conditional_uniqueness
#print axioms SixLift.Gauge.gauge_iff
#print axioms SixLift.Gauge.same_square_iff_gauge
#print axioms SixLift.Gauge.canonical_iff
#print axioms SixLift.Gauge.canonical
#print axioms SixLift.Gauge.gauge_freedom
