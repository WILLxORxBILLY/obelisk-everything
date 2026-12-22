import ObeliskV6.Analysis.Substrate.EvenYGraph

/-! # Guard entries for `ObeliskV6.Analysis.Substrate.EvenYGraph`. See `Guardrails.lean` for the rules. -/

set_option pp.funBinderTypes true
set_option pp.coercions.types true

/-! ## ObeliskV6.Analysis.Substrate.EvenYGraph — `ObeliskV6/Analysis/Substrate/EvenYGraph.lean` -/

/--
info: @[reducible] def ObeliskV6.Analysis.Substrate.EvenYGraph.L : Type :=
ZMod 2 × ZMod 2
-/
#guard_msgs in
#print ObeliskV6.Analysis.Substrate.EvenYGraph.L

/--
info: def ObeliskV6.Analysis.Substrate.EvenYGraph.lX : ObeliskV6.Analysis.Substrate.EvenYGraph.L :=
(1, 0)
-/
#guard_msgs in
#print ObeliskV6.Analysis.Substrate.EvenYGraph.lX

/--
info: def ObeliskV6.Analysis.Substrate.EvenYGraph.lY : ObeliskV6.Analysis.Substrate.EvenYGraph.L :=
(1, 1)
-/
#guard_msgs in
#print ObeliskV6.Analysis.Substrate.EvenYGraph.lY

/--
info: def ObeliskV6.Analysis.Substrate.EvenYGraph.sympl : {n : ℕ} →
  (Fin n → ObeliskV6.Analysis.Substrate.EvenYGraph.L) → (Fin n → ObeliskV6.Analysis.Substrate.EvenYGraph.L) → ZMod 2 :=
fun {n : ℕ} (v w : Fin n → ObeliskV6.Analysis.Substrate.EvenYGraph.L) =>
  ∑ i : Fin n, ((v i).1 * (w i).2 + (v i).2 * (w i).1)
-/
#guard_msgs in
#print ObeliskV6.Analysis.Substrate.EvenYGraph.sympl

/--
info: def ObeliskV6.Analysis.Substrate.EvenYGraph.ypar : {n : ℕ} →
  (Fin n → ObeliskV6.Analysis.Substrate.EvenYGraph.L) → ZMod 2 :=
fun {n : ℕ} (v : Fin n → ObeliskV6.Analysis.Substrate.EvenYGraph.L) => ∑ i : Fin n, (v i).1 * (v i).2
-/
#guard_msgs in
#print ObeliskV6.Analysis.Substrate.EvenYGraph.ypar

/--
info: 'ObeliskV6.Analysis.Substrate.EvenYGraph.ypar_add' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Substrate.EvenYGraph.ypar_add

/--
info: ObeliskV6.Analysis.Substrate.EvenYGraph.ypar_add {n : ℕ} (v g : Fin n → ObeliskV6.Analysis.Substrate.EvenYGraph.L) :
  ObeliskV6.Analysis.Substrate.EvenYGraph.ypar (v + g) =
    ObeliskV6.Analysis.Substrate.EvenYGraph.ypar v + ObeliskV6.Analysis.Substrate.EvenYGraph.ypar g +
      ObeliskV6.Analysis.Substrate.EvenYGraph.sympl v g
-/
#guard_msgs in
#check ObeliskV6.Analysis.Substrate.EvenYGraph.ypar_add

/--
info: 'ObeliskV6.Analysis.Substrate.EvenYGraph.sympl_add_right' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Substrate.EvenYGraph.sympl_add_right

/--
info: ObeliskV6.Analysis.Substrate.EvenYGraph.sympl_add_right {n : ℕ}
  (v g h : Fin n → ObeliskV6.Analysis.Substrate.EvenYGraph.L) :
  ObeliskV6.Analysis.Substrate.EvenYGraph.sympl v (g + h) =
    ObeliskV6.Analysis.Substrate.EvenYGraph.sympl v g + ObeliskV6.Analysis.Substrate.EvenYGraph.sympl v h
-/
#guard_msgs in
#check ObeliskV6.Analysis.Substrate.EvenYGraph.sympl_add_right

/--
info: 'ObeliskV6.Analysis.Substrate.EvenYGraph.sympl_single' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Substrate.EvenYGraph.sympl_single

/--
info: ObeliskV6.Analysis.Substrate.EvenYGraph.sympl_single {n : ℕ} (v : Fin n → ObeliskV6.Analysis.Substrate.EvenYGraph.L)
  (k : Fin n) (a : ObeliskV6.Analysis.Substrate.EvenYGraph.L) :
  ObeliskV6.Analysis.Substrate.EvenYGraph.sympl v (Pi.single k a) = (v k).1 * a.2 + (v k).2 * a.1
-/
#guard_msgs in
#check ObeliskV6.Analysis.Substrate.EvenYGraph.sympl_single

/--
info: 'ObeliskV6.Analysis.Substrate.EvenYGraph.ypar_single' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Substrate.EvenYGraph.ypar_single

/--
info: ObeliskV6.Analysis.Substrate.EvenYGraph.ypar_single {n : ℕ} (k : Fin n)
  (a : ObeliskV6.Analysis.Substrate.EvenYGraph.L) :
  ObeliskV6.Analysis.Substrate.EvenYGraph.ypar (Pi.single k a) = a.1 * a.2
-/
#guard_msgs in
#check ObeliskV6.Analysis.Substrate.EvenYGraph.ypar_single

/--
info: inductive ObeliskV6.Analysis.Substrate.EvenYGraph.Reached : {n : ℕ} →
  Set (Fin n → ObeliskV6.Analysis.Substrate.EvenYGraph.L) →
    Set (Fin n → ObeliskV6.Analysis.Substrate.EvenYGraph.L) → (Fin n → ObeliskV6.Analysis.Substrate.EvenYGraph.L) → Prop
number of parameters: 3
constructors:
ObeliskV6.Analysis.Substrate.EvenYGraph.Reached.base : ∀ {n : ℕ}
  {gens base : Set (Fin n → ObeliskV6.Analysis.Substrate.EvenYGraph.L)},
  ∀ v ∈ base, ObeliskV6.Analysis.Substrate.EvenYGraph.Reached gens base v
ObeliskV6.Analysis.Substrate.EvenYGraph.Reached.step : ∀ {n : ℕ}
  {gens base : Set (Fin n → ObeliskV6.Analysis.Substrate.EvenYGraph.L)}
  (v g : Fin n → ObeliskV6.Analysis.Substrate.EvenYGraph.L),
  ObeliskV6.Analysis.Substrate.EvenYGraph.Reached gens base v →
    g ∈ gens →
      ObeliskV6.Analysis.Substrate.EvenYGraph.sympl v g = 1 →
        ObeliskV6.Analysis.Substrate.EvenYGraph.Reached gens base (v + g)
-/
#guard_msgs in
#print ObeliskV6.Analysis.Substrate.EvenYGraph.Reached

/--
info: def ObeliskV6.Analysis.Substrate.EvenYGraph.noY : {n : ℕ} → Set (Fin n → ObeliskV6.Analysis.Substrate.EvenYGraph.L) :=
fun {n : ℕ} =>
  {u : Fin n → ObeliskV6.Analysis.Substrate.EvenYGraph.L |
    ∀ (i : Fin n), u i ≠ ObeliskV6.Analysis.Substrate.EvenYGraph.lY}
-/
#guard_msgs in
#print ObeliskV6.Analysis.Substrate.EvenYGraph.noY

/--
info: 'ObeliskV6.Analysis.Substrate.EvenYGraph.reached_even' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Substrate.EvenYGraph.reached_even

/--
info: ObeliskV6.Analysis.Substrate.EvenYGraph.reached_even {n : ℕ}
  {gens : Set (Fin n → ObeliskV6.Analysis.Substrate.EvenYGraph.L)}
  (hodd : ∀ g ∈ gens, ObeliskV6.Analysis.Substrate.EvenYGraph.ypar g = 1)
  {base : Set (Fin n → ObeliskV6.Analysis.Substrate.EvenYGraph.L)}
  (hb : ∀ u ∈ base, ObeliskV6.Analysis.Substrate.EvenYGraph.ypar u = 0)
  {v : Fin n → ObeliskV6.Analysis.Substrate.EvenYGraph.L}
  (h : ObeliskV6.Analysis.Substrate.EvenYGraph.Reached gens base v) : ObeliskV6.Analysis.Substrate.EvenYGraph.ypar v = 0
-/
#guard_msgs in
#check ObeliskV6.Analysis.Substrate.EvenYGraph.reached_even

/--
info: 'ObeliskV6.Analysis.Substrate.EvenYGraph.noY_even' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Substrate.EvenYGraph.noY_even

/--
info: ObeliskV6.Analysis.Substrate.EvenYGraph.noY_even {n : ℕ} (u : Fin n → ObeliskV6.Analysis.Substrate.EvenYGraph.L)
  (hu : u ∈ ObeliskV6.Analysis.Substrate.EvenYGraph.noY) : ObeliskV6.Analysis.Substrate.EvenYGraph.ypar u = 0
-/
#guard_msgs in
#check ObeliskV6.Analysis.Substrate.EvenYGraph.noY_even

/--
info: 'ObeliskV6.Analysis.Substrate.EvenYGraph.back' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Substrate.EvenYGraph.back

/--
info: ObeliskV6.Analysis.Substrate.EvenYGraph.back {n : ℕ}
  {gens base : Set (Fin n → ObeliskV6.Analysis.Substrate.EvenYGraph.L)}
  {v g : Fin n → ObeliskV6.Analysis.Substrate.EvenYGraph.L}
  (h : ObeliskV6.Analysis.Substrate.EvenYGraph.Reached gens base (v + g)) (hg : g ∈ gens)
  (hs : ObeliskV6.Analysis.Substrate.EvenYGraph.sympl v g = 1) :
  ObeliskV6.Analysis.Substrate.EvenYGraph.Reached gens base v
-/
#guard_msgs in
#check ObeliskV6.Analysis.Substrate.EvenYGraph.back

/--
info: structure ObeliskV6.Analysis.Substrate.EvenYGraph.Order {n : ℕ}
  (gens : Set (Fin n → ObeliskV6.Analysis.Substrate.EvenYGraph.L)) : Type
number of parameters: 2
fields:
  ObeliskV6.Analysis.Substrate.EvenYGraph.Order.p : Fin n → Fin n
  ObeliskV6.Analysis.Substrate.EvenYGraph.Order.up : ∀ (i : Fin n), (↑i : ℕ) + 1 < n → i < self.p i
  ObeliskV6.Analysis.Substrate.EvenYGraph.Order.localY : ∀ (i : Fin n),
      Pi.single i ObeliskV6.Analysis.Substrate.EvenYGraph.lY ∈ gens
  ObeliskV6.Analysis.Substrate.EvenYGraph.Order.edgeYX : ∀ (i : Fin n),
      (↑i : ℕ) + 1 < n →
        Pi.single i ObeliskV6.Analysis.Substrate.EvenYGraph.lY +
            Pi.single (self.p i) ObeliskV6.Analysis.Substrate.EvenYGraph.lX ∈
          gens
  ObeliskV6.Analysis.Substrate.EvenYGraph.Order.edgeXY : ∀ (i : Fin n),
      (↑i : ℕ) + 1 < n →
        Pi.single i ObeliskV6.Analysis.Substrate.EvenYGraph.lX +
            Pi.single (self.p i) ObeliskV6.Analysis.Substrate.EvenYGraph.lY ∈
          gens
constructor:
  ObeliskV6.Analysis.Substrate.EvenYGraph.Order.mk {n : ℕ}
    {gens : Set (Fin n → ObeliskV6.Analysis.Substrate.EvenYGraph.L)} (p : Fin n → Fin n)
    (up : ∀ (i : Fin n), (↑i : ℕ) + 1 < n → i < p i)
    (localY : ∀ (i : Fin n), Pi.single i ObeliskV6.Analysis.Substrate.EvenYGraph.lY ∈ gens)
    (edgeYX :
      ∀ (i : Fin n),
        (↑i : ℕ) + 1 < n →
          Pi.single i ObeliskV6.Analysis.Substrate.EvenYGraph.lY +
              Pi.single (p i) ObeliskV6.Analysis.Substrate.EvenYGraph.lX ∈
            gens)
    (edgeXY :
      ∀ (i : Fin n),
        (↑i : ℕ) + 1 < n →
          Pi.single i ObeliskV6.Analysis.Substrate.EvenYGraph.lX +
              Pi.single (p i) ObeliskV6.Analysis.Substrate.EvenYGraph.lY ∈
            gens) :
    ObeliskV6.Analysis.Substrate.EvenYGraph.Order gens
-/
#guard_msgs in
#print ObeliskV6.Analysis.Substrate.EvenYGraph.Order

/--
info: 'ObeliskV6.Analysis.Substrate.EvenYGraph.pair_apply_left' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Substrate.EvenYGraph.pair_apply_left

/--
info: ObeliskV6.Analysis.Substrate.EvenYGraph.pair_apply_left {n : ℕ} (k j : Fin n) (hkj : k ≠ j)
  (a b : ObeliskV6.Analysis.Substrate.EvenYGraph.L) : (Pi.single k a + Pi.single j b) k = a
-/
#guard_msgs in
#check ObeliskV6.Analysis.Substrate.EvenYGraph.pair_apply_left

/--
info: 'ObeliskV6.Analysis.Substrate.EvenYGraph.pair_apply_right' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Substrate.EvenYGraph.pair_apply_right

/--
info: ObeliskV6.Analysis.Substrate.EvenYGraph.pair_apply_right {n : ℕ} (k j : Fin n) (hkj : k ≠ j)
  (a b : ObeliskV6.Analysis.Substrate.EvenYGraph.L) : (Pi.single k a + Pi.single j b) j = b
-/
#guard_msgs in
#check ObeliskV6.Analysis.Substrate.EvenYGraph.pair_apply_right

/--
info: 'ObeliskV6.Analysis.Substrate.EvenYGraph.pair_apply_other' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Substrate.EvenYGraph.pair_apply_other

/--
info: ObeliskV6.Analysis.Substrate.EvenYGraph.pair_apply_other {n : ℕ} (k j i : Fin n) (hk : i ≠ k) (hj : i ≠ j)
  (a b : ObeliskV6.Analysis.Substrate.EvenYGraph.L) : (Pi.single k a + Pi.single j b) i = 0
-/
#guard_msgs in
#check ObeliskV6.Analysis.Substrate.EvenYGraph.pair_apply_other

/--
info: 'ObeliskV6.Analysis.Substrate.EvenYGraph.sympl_pair' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Substrate.EvenYGraph.sympl_pair

/--
info: ObeliskV6.Analysis.Substrate.EvenYGraph.sympl_pair {n : ℕ} (v : Fin n → ObeliskV6.Analysis.Substrate.EvenYGraph.L)
  (k j : Fin n) (a b : ObeliskV6.Analysis.Substrate.EvenYGraph.L) :
  ObeliskV6.Analysis.Substrate.EvenYGraph.sympl v (Pi.single k a + Pi.single j b) =
    (v k).1 * a.2 + (v k).2 * a.1 + ((v j).1 * b.2 + (v j).2 * b.1)
-/
#guard_msgs in
#check ObeliskV6.Analysis.Substrate.EvenYGraph.sympl_pair

/--
info: 'ObeliskV6.Analysis.Substrate.EvenYGraph.ypar_pair' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Substrate.EvenYGraph.ypar_pair

/--
info: ObeliskV6.Analysis.Substrate.EvenYGraph.ypar_pair {n : ℕ} (k j : Fin n) (hkj : k ≠ j)
  (a b : ObeliskV6.Analysis.Substrate.EvenYGraph.L) :
  ObeliskV6.Analysis.Substrate.EvenYGraph.ypar (Pi.single k a + Pi.single j b) = a.1 * a.2 + b.1 * b.2
-/
#guard_msgs in
#check ObeliskV6.Analysis.Substrate.EvenYGraph.ypar_pair

/--
info: 'ObeliskV6.Analysis.Substrate.EvenYGraph.push' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Substrate.EvenYGraph.push

/--
info: ObeliskV6.Analysis.Substrate.EvenYGraph.push {n : ℕ} {gens : Set (Fin n → ObeliskV6.Analysis.Substrate.EvenYGraph.L)}
  (o : ObeliskV6.Analysis.Substrate.EvenYGraph.Order gens)
  {base : Set (Fin n → ObeliskV6.Analysis.Substrate.EvenYGraph.L)}
  (v : Fin n → ObeliskV6.Analysis.Substrate.EvenYGraph.L) (k : Fin n) (hk : (↑k : ℕ) + 1 < n)
  (hY : v k = ObeliskV6.Analysis.Substrate.EvenYGraph.lY) :
  ∃ (v' : Fin n → ObeliskV6.Analysis.Substrate.EvenYGraph.L),
    v' k ≠ ObeliskV6.Analysis.Substrate.EvenYGraph.lY ∧
      (∀ (i : Fin n), i ≠ k → i ≠ o.p k → v' i = v i) ∧
        ObeliskV6.Analysis.Substrate.EvenYGraph.ypar v' = ObeliskV6.Analysis.Substrate.EvenYGraph.ypar v ∧
          (ObeliskV6.Analysis.Substrate.EvenYGraph.Reached gens base v' →
            ObeliskV6.Analysis.Substrate.EvenYGraph.Reached gens base v)
-/
#guard_msgs in
#check ObeliskV6.Analysis.Substrate.EvenYGraph.push

/--
info: 'ObeliskV6.Analysis.Substrate.EvenYGraph.reaches_all' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Substrate.EvenYGraph.reaches_all

/--
info: ObeliskV6.Analysis.Substrate.EvenYGraph.reaches_all {n : ℕ}
  {gens : Set (Fin n → ObeliskV6.Analysis.Substrate.EvenYGraph.L)}
  (o : ObeliskV6.Analysis.Substrate.EvenYGraph.Order gens) (v : Fin n → ObeliskV6.Analysis.Substrate.EvenYGraph.L)
  (hv : ObeliskV6.Analysis.Substrate.EvenYGraph.ypar v = 0) :
  ObeliskV6.Analysis.Substrate.EvenYGraph.Reached gens ObeliskV6.Analysis.Substrate.EvenYGraph.noY v
-/
#guard_msgs in
#check ObeliskV6.Analysis.Substrate.EvenYGraph.reaches_all

/--
info: 'ObeliskV6.Analysis.Substrate.EvenYGraph.reached_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Substrate.EvenYGraph.reached_iff

/--
info: ObeliskV6.Analysis.Substrate.EvenYGraph.reached_iff {n : ℕ}
  {gens : Set (Fin n → ObeliskV6.Analysis.Substrate.EvenYGraph.L)}
  (o : ObeliskV6.Analysis.Substrate.EvenYGraph.Order gens)
  (hodd : ∀ g ∈ gens, ObeliskV6.Analysis.Substrate.EvenYGraph.ypar g = 1)
  (v : Fin n → ObeliskV6.Analysis.Substrate.EvenYGraph.L) :
  ObeliskV6.Analysis.Substrate.EvenYGraph.Reached gens ObeliskV6.Analysis.Substrate.EvenYGraph.noY v ↔
    ObeliskV6.Analysis.Substrate.EvenYGraph.ypar v = 0
-/
#guard_msgs in
#check ObeliskV6.Analysis.Substrate.EvenYGraph.reached_iff
