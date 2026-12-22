import Obelisk.Geometry

/-!
# Two setpoints name one cell; endpoint totals lose the pairing

The five proofs behind part 1 of `first-open-question.md`, restated in Lean core so v5 needs
neither v1 nor v3 nor Mathlib to check them.

1. `ofPair_pair`, `pair_ofPair`, `pair_injective`: pair and inverse.
2. `isCell_ofPair_iff`, `setpoints_ofPair`, `setpoints_coincide_iff`: range and diagonal.
3. `swapped_pairs_same_totals`, `table_same_totals`: equal endpoint totals.
4. `walk`, `kappa`, `arrivalBy`, `walk_arrival_outside`, `table_told_apart_by_arrivals`: v1's sending
   rule, for every switching chance.
5. `arrivalBy_recovers_table`, `walk_arrival_recovers_table`: arrivals recorded by bin and step
   recover the table.

Scope of 4 and 5. `walk`, `kappa` and the recovery theorem are v1's (`MediumWalk.walk`,
`KeepsTime.kappa`, `KeepsTime.arrT_injective`) with the same hypotheses. What differs from v1:

* numbers are rational where v1 used reals;
* a table is a function on all pairs of bins where v1 used an `n`-bin lattice of places with
  radial bin at most vertical bin; entries below the diagonal are never read, and recovery is
  stated for cells `i ≤ j`;
* the conclusion is agreement cell by cell; v1 also stated injectivity of a linear map and its rank;
* the step at which a cell arrives is its endpoint separation by definition of `arrivalBy`. v1
  derived that from the cone; of that derivation only `reaches_surface_iff` (`Geometry.lean`) is
  here, and bins are bare numbers, not tied to points of the cone.

The pair coordinates here are depths `(x, y) = (1 - h, r)`; v3's `Fields.lean` used heights. The
recovery proof holds for any profile that is not identically zero at each step
(`arrivalBy_recovers_table`); the walk is one such profile.
-/
namespace Obelisk

open Lean.Grind

section PairCoordinates
variable {α : Type} {Θ : Type} [CommRing α]

/-- Depth below the apex of the radial setpoint: `x = 1 - h`. -/
def pairX (p : Pt α Θ) : α := 1 - p.h

/-- Depth below the apex of the vertical setpoint: `y = r`. -/
def pairY (p : Pt α Θ) : α := p.r

/-- The point whose setpoints sit at depths `x` and `y` in meridian `θ`. -/
def ofPair (x y : α) (θ : Θ) : Pt α Θ := ⟨y, θ, 1 - x⟩

theorem ofPair_pair (p : Pt α Θ) : ofPair (pairX p) (pairY p) p.θ = p := by
  cases p; simp only [ofPair, pairX, pairY, Pt.mk.injEq]; grind

theorem pair_ofPair (x y : α) (θ : Θ) :
    pairX (ofPair x y θ) = x ∧ pairY (ofPair x y θ) = y ∧ (ofPair x y θ).θ = θ := by
  simp only [ofPair, pairX, pairY]; grind

/-- Two points with the same two setpoint depths in the same meridian are the same point. -/
theorem pair_injective (p q : Pt α Θ) (hx : pairX p = pairX q) (hy : pairY p = pairY q)
    (hθ : p.θ = q.θ) : p = q := by
  cases p; cases q; simp only [pairX, pairY, Pt.mk.injEq] at *; grind

/-- Projecting the cell named by `(x, y)` returns the surface points at depths `x` and `y`. -/
theorem setpoints_ofPair (x y : α) (θ : Θ) :
    radialSetpoint (ofPair x y θ) = ofPair x x θ ∧
    verticalSetpoint (ofPair x y θ) = ofPair y y θ := by
  simp only [radialSetpoint, verticalSetpoint, ofPair, Pt.mk.injEq]; grind

/-- The two setpoints of a point coincide exactly on the diagonal `x = y`. -/
theorem setpoints_coincide_iff (p : Pt α Θ) :
    radialSetpoint p = verticalSetpoint p ↔ pairX p = pairY p := by
  cases p; simp only [radialSetpoint, verticalSetpoint, pairX, pairY, Pt.mk.injEq]; grind

/-- The signed arm length is the difference of the two depths. -/
theorem departure_eq_pair (p : Pt α Θ) : departure p = pairY p - pairX p := by
  simp only [departure, pairX, pairY]; grind

end PairCoordinates

section PairRange
variable {α : Type} {Θ : Type}
  [CommRing α] [LE α] [LT α] [Std.IsLinearOrder α] [Std.LawfulOrderLT α] [OrderedRing α]

/-- The cells are exactly the pairs `0 < x ≤ y ≤ 1`. -/
theorem isCell_ofPair_iff (x y : α) (θ : Θ) : IsCell (ofPair x y θ) ↔ 0 < x ∧ x ≤ y ∧ y ≤ 1 := by
  rw [isCell_iff_inCellDomain]; simp only [InCellDomain, ofPair]; grind

/-- Two admissible cells can exchange vertical endpoints exactly when each
radial endpoint lies no deeper than the other cell's vertical endpoint. -/
theorem crossed_cells_iff (x y u v : α) (θ : Θ)
    (hp : IsCell (ofPair x y θ)) (hq : IsCell (ofPair u v θ)) :
    (IsCell (ofPair x v θ) ∧ IsCell (ofPair u y θ)) ↔ x ≤ v ∧ u ≤ y := by
  rw [isCell_ofPair_iff] at hp hq
  simp only [isCell_ofPair_iff]
  constructor
  · exact fun h => ⟨h.1.2.1, h.2.2.1⟩
  · exact fun h => ⟨⟨hp.1, h.1, hq.2.2⟩, ⟨hq.1, h.2, hp.2.2⟩⟩

/-- The one-anchor fixture of the sealed pairing experiment (`arena/apex_pairing`):
pads at depths `l`, `3l`, `9l` and a fixed anchor `a`, with the radial addresses on the
two moving pads `l` and `3l`. Pairing I occupies `(l, 9l)` and `(3l, a)`; pairing II
occupies `(l, a)` and `(3l, 9l)`. All four cells are admissible for every `l` with
`0 < l`, `9l ≤ 1` and `3l ≤ a ≤ 1`, so the switch survives the limit `l → 0`. The
crossing conditions of `crossed_cells_iff` are `l ≤ a` and `3l ≤ 9l`; neither compares a
fixed radial pad with a moving vertical one, which is what produces the cutoff when a
whole cell is held fixed. -/
theorem one_anchor_pairings_admissible (l a : α) (θ : Θ)
    (hl : 0 < l) (h9 : 9 * l ≤ 1) (h3a : 3 * l ≤ a) (ha : a ≤ 1) :
    (IsCell (ofPair l (9 * l) θ) ∧ IsCell (ofPair (3 * l) a θ)) ∧
      (IsCell (ofPair l a θ) ∧ IsCell (ofPair (3 * l) (9 * l) θ)) := by
  have hI1 : IsCell (ofPair l (9 * l) θ) := by
    rw [isCell_ofPair_iff]; refine ⟨hl, ?_, h9⟩; grind
  have hI2 : IsCell (ofPair (3 * l) a θ) := by
    rw [isCell_ofPair_iff]; refine ⟨?_, h3a, ha⟩; grind
  refine ⟨⟨hI1, hI2⟩, (crossed_cells_iff l (9 * l) (3 * l) a θ hI1 hI2).2 ⟨?_, ?_⟩⟩ <;> grind

end PairRange

/-! ## Endpoint totals -/

/-- A finite preparation on one meridian: entries (radial bin, vertical bin, mass). -/
abbrev Table := List (Nat × Nat × Rat)

/-- Mass whose radial endpoint is bin `k`. -/
def radialTotal (s : Table) (k : Nat) : Rat :=
  s.foldr (fun e acc => (if e.1 = k then e.2.2 else 0) + acc) 0

/-- Mass whose vertical endpoint is bin `k`. -/
def verticalTotal (s : Table) (k : Nat) : Rat :=
  s.foldr (fun e acc => (if e.2.1 = k then e.2.2 else 0) + acc) 0

/-- Mass on entries whose two endpoints are the same bin. -/
def coincidentMass (s : Table) : Rat :=
  s.foldr (fun e acc => (if e.1 = e.2.1 then e.2.2 else 0) + acc) 0

/-- Exchanging which vertical endpoint goes with which radial endpoint, at equal mass, changes
neither endpoint total at any bin. -/
theorem swapped_pairs_same_totals (i i' j j' k : Nat) (m : Rat) :
    radialTotal [(i, j, m), (i', j', m)] k = radialTotal [(i, j', m), (i', j, m)] k ∧
    verticalTotal [(i, j, m), (i', j', m)] k = verticalTotal [(i, j', m), (i', j, m)] k := by
  simp only [radialTotal, verticalTotal, List.foldr]; grind

/-- Preparation I of the page: pairs (1, 2) and (2, 3), half the mass each. -/
def prepI : Table := [(1, 2, 1 / 2), (2, 3, 1 / 2)]

/-- Preparation II of the page: pairs (1, 3) and (2, 2), half the mass each. -/
def prepII : Table := [(1, 3, 1 / 2), (2, 2, 1 / 2)]

/-- Both endpoint totals agree at every bin. -/
theorem table_same_totals (k : Nat) :
    radialTotal prepI k = radialTotal prepII k ∧ verticalTotal prepI k = verticalTotal prepII k :=
  swapped_pairs_same_totals 1 2 2 3 k (1 / 2)

/-- The preparations are different: one has no mass with coincident endpoints, the other half. -/
theorem table_coincident_mass : coincidentMass prepI = 0 ∧ coincidentMass prepII = 1 / 2 := by
  simp only [coincidentMass, prepI, prepII, List.foldr]; grind

/-! ## Finite sums -/

/-- `Σ_{i < n} f i`. -/
def sumTo (n : Nat) (f : Nat → Rat) : Rat :=
  match n with
  | 0 => 0
  | n + 1 => sumTo n f + f n

theorem sumTo_zero (n : Nat) (f : Nat → Rat) (h : ∀ i, i < n → f i = 0) : sumTo n f = 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have h1 := ih (fun i hi => h i (by omega))
    have h2 := h n (by omega)
    simp only [sumTo, h1, h2]; grind

theorem sumTo_sub (n : Nat) (f g : Nat → Rat) :
    sumTo n f - sumTo n g = sumTo n (fun i => f i - g i) := by
  induction n with
  | zero => simp only [sumTo]; grind
  | succ n ih => simp only [sumTo, ← ih]; grind

theorem sumTo_single (n j : Nat) (f : Nat → Rat) (hj : j < n)
    (h : ∀ i, i < n → i ≠ j → f i = 0) : sumTo n f = f j := by
  induction n with
  | zero => omega
  | succ n ih =>
    simp only [sumTo]
    by_cases hjn : j = n
    · have hz := sumTo_zero n f (fun i hi => h i (by omega) (by omega))
      rw [hz, hjn]; grind
    · have h1 := ih (by omega) (fun i hi hne => h i (by omega) hne)
      have h2 := h n (by omega) (fun hc => hjn hc.symm)
      rw [h1, h2]; grind

/-! ## v1's sending rule: a two-heading walk along the strip between a cell's endpoints -/

/-- Amounts at strip index `k`: (heading down, heading across). -/
abbrev Amt := Nat → Rat × Rat

/-- After the first step: share `pD` has moved down (index 1), share `pX` across (index 0). -/
def walkInit (pD pX : Rat) : Amt :=
  fun k => if k = 1 then (pD, 0) else if k = 0 then (0, pX) else (0, 0)

/-- One step: switch heading with chance `a`, then move one bin. Down raises the index by one,
across keeps it. -/
def walkStep (a : Rat) (u : Amt) : Amt := fun k =>
  ((if k = 0 then 0 else (1 - a) * (u (k - 1)).1 + a * (u (k - 1)).2),
   (1 - a) * (u k).2 + a * (u k).1)

/-- The state after `t + 1` steps. -/
def walk (a pD pX : Rat) : Nat → Amt
  | 0 => walkInit pD pX
  | t + 1 => walkStep a (walk a pD pX t)

/-- Total at an index, both headings. -/
def tot (u : Amt) (k : Nat) : Rat := (u k).1 + (u k).2

/-- `kappa a pD pX d m`: what a cell whose endpoints are `d` bins apart lands `m` bins along its
strip, counted from its radial bin. For `d = 0` both shares land on the one bin. -/
def kappa (a pD pX : Rat) (d : Nat) : Nat → Rat :=
  match d with
  | 0 => fun m => if m = 0 then pD + pX else 0
  | t + 1 => tot (walk a pD pX t)

theorem walk_support (a pD pX : Rat) (t k : Nat) (hk : t + 1 < k) :
    walk a pD pX t k = (0, 0) := by
  induction t generalizing k with
  | zero =>
    have h1 : k ≠ 1 := by omega
    have h0 : k ≠ 0 := by omega
    simp [walk, walkInit, h1, h0]
  | succ t ih =>
    have h0 : k ≠ 0 := by omega
    have e1 := ih (k - 1) (by omega)
    have e2 := ih k (by omega)
    simp [walk, walkStep, h0, e1, e2]; grind

/-- Nothing lands beyond the vertical bin. -/
theorem kappa_support (a pD pX : Rat) (d m : Nat) (hm : d < m) : kappa a pD pX d m = 0 := by
  cases d with
  | zero =>
    have h0 : m ≠ 0 := by omega
    simp [kappa, h0]
  | succ t =>
    have e := walk_support a pD pX t m (by omega)
    simp [kappa, tot, e]; grind

theorem walkStep_mass (a : Rat) (u : Amt) (n : Nat) :
    sumTo (n + 1) (tot (walkStep a u)) = sumTo n (tot u) + ((1 - a) * (u n).2 + a * (u n).1) := by
  induction n with
  | zero => simp only [sumTo, tot, walkStep]; grind
  | succ n ih =>
    rw [sumTo, ih]
    simp only [sumTo, tot, walkStep, Nat.add_sub_cancel]; grind

/-- The walk loses nothing, for every switching chance. -/
theorem walk_mass (a pD pX : Rat) (t : Nat) : sumTo (t + 2) (tot (walk a pD pX t)) = pD + pX := by
  induction t with
  | zero => simp [sumTo, tot, walk, walkInit]; grind
  | succ t ih =>
    have e := walk_support a pD pX t (t + 2) (by omega)
    rw [show walk a pD pX (t + 1) = walkStep a (walk a pD pX t) from rfl, walkStep_mass, ih, e]
    grind

/-- Every profile has total `pD + pX`. -/
theorem kappa_sum (a pD pX : Rat) (d : Nat) : sumTo (d + 1) (kappa a pD pX d) = pD + pX := by
  cases d with
  | zero => simp [sumTo, kappa]; grind
  | succ t => exact walk_mass a pD pX t

/-- If the two shares have nonzero sum, no profile is identically zero, and it is nonzero
somewhere on the strip `m ≤ d`. -/
theorem kappa_ne_zero (a pD pX : Rat) (hp : pD + pX ≠ 0) (d : Nat) :
    ∃ m, m ≤ d ∧ kappa a pD pX d m ≠ 0 := by
  apply Classical.byContradiction
  intro hno
  have hz : ∀ m, m < d + 1 → kappa a pD pX d m = 0 := fun m hm =>
    Classical.byContradiction fun hne => hno ⟨m, by omega, hne⟩
  have hs := kappa_sum a pD pX d
  rw [sumTo_zero _ _ hz] at hs
  exact hp hs.symm

/-! ## Arrivals by bin and step -/

/-- Arrival at bin `k` and step `s` of a table `e` (radial bin, vertical bin ↦ mass) under a
profile `κ`: a cell with radial bin `i` and endpoints `s` bins apart lands `κ s (k - i)` of its
mass on bin `k`, at step `s`. The step is the endpoint separation by definition. Only entries with
radial bin at most vertical bin are read. -/
def arrivalBy (κ : Nat → Nat → Rat) (e : Nat → Nat → Rat) (k s : Nat) : Rat :=
  sumTo (k + 1) (fun i => κ s (k - i) * e i (i + s))

/-- A single cell `(i, j)` with unit mass. -/
def unitCell (i j : Nat) : Nat → Nat → Rat := fun x y => if x = i ∧ y = j then 1 else 0

/-- Under the walk, a cell lands only on the bins between its two endpoints, and its arrivals are
filed under the step equal to their separation. The first half is the walk's support. The second
half is how `arrivalBy` is defined, for any profile; the geometry behind that definition is
`reaches_surface_iff`. -/
theorem walk_arrival_outside (a pD pX : Rat) (i j k s : Nat)
    (h : s ≠ j - i ∨ k < i ∨ j < k) :
    arrivalBy (kappa a pD pX) (unitCell i j) k s = 0 := by
  apply sumTo_zero
  intro x hx
  by_cases hc : x = i ∧ x + s = j
  · have hsup := kappa_support a pD pX s (k - x)
    rcases h with h | h | h
    · omega
    · omega
    · rw [hsup (by omega)]; grind
  · simp only [unitCell, hc, ite_false]; grind

/-- A list table as a function of (radial bin, vertical bin). -/
def ofTable (s : Table) : Nat → Nat → Rat := fun x y =>
  s.foldr (fun e acc => (if e.1 = x ∧ e.2.1 = y then e.2.2 else 0) + acc) 0

/-- At bin 2 and step 0, preparation I sends nothing and preparation II sends `(pD + pX) / 2`,
for every switching chance. -/
theorem table_arrival_steps_differ (a pD pX : Rat) :
    arrivalBy (kappa a pD pX) (ofTable prepI) 2 0 = 0 ∧
    arrivalBy (kappa a pD pX) (ofTable prepII) 2 0 = (pD + pX) / 2 := by
  simp [arrivalBy, sumTo, ofTable, prepI, prepII, kappa]; grind

/-- The same two preparations whose endpoint totals agree at every bin (`table_same_totals`) have
different arrival records, provided the two shares have nonzero sum. -/
theorem table_told_apart_by_arrivals (a pD pX : Rat) (hp : pD + pX ≠ 0) :
    ∃ k s, arrivalBy (kappa a pD pX) (ofTable prepI) k s
      ≠ arrivalBy (kappa a pD pX) (ofTable prepII) k s := by
  have h := table_arrival_steps_differ a pD pX
  exact ⟨2, 0, by rw [h.1, h.2]; grind⟩

/-- A profile that is not identically zero has a first nonzero offset. -/
theorem exists_first_nonzero (κ : Nat → Rat) (h : ∃ m, κ m ≠ 0) :
    ∃ m₀, κ m₀ ≠ 0 ∧ ∀ m, m < m₀ → κ m = 0 := by
  obtain ⟨m, hm⟩ := h
  induction m using Nat.strongRecOn with
  | _ m ih =>
    by_cases hex : ∃ m', m' < m ∧ κ m' ≠ 0
    · obtain ⟨m', hlt, hne⟩ := hex
      exact ih m' hlt hne
    · exact ⟨m, hm, fun m' hlt => Classical.byContradiction fun hne => hex ⟨m', hlt, hne⟩⟩

/-- **Recovery, any profile.** If at every step the profile is not identically zero, two tables
with the same arrival at every bin and step agree at every cell `i ≤ j`. -/
theorem arrivalBy_recovers_table (κ : Nat → Nat → Rat) (hκ : ∀ s, ∃ m, κ s m ≠ 0)
    (e e' : Nat → Nat → Rat) (h : ∀ k s, arrivalBy κ e k s = arrivalBy κ e' k s) :
    ∀ i j, i ≤ j → e i j = e' i j := by
  have key : ∀ s i, e i (i + s) = e' i (i + s) := by
    intro s
    obtain ⟨m₀, hne, hmin⟩ := exists_first_nonzero (κ s) (hκ s)
    intro i
    induction i using Nat.strongRecOn with
    | _ i ih =>
      have hk := h (i + m₀) s
      simp only [arrivalBy] at hk
      have hsub := sumTo_sub (i + m₀ + 1) (fun x => κ s (i + m₀ - x) * e x (x + s))
        (fun x => κ s (i + m₀ - x) * e' x (x + s))
      have hsingle := sumTo_single (i + m₀ + 1) i
        (fun x => κ s (i + m₀ - x) * e x (x + s) - κ s (i + m₀ - x) * e' x (x + s)) (by omega)
        (fun x hx hxi => by
          by_cases hlt : x < i
          · have := ih x hlt
            simp only [this]; grind
          · have := hmin (i + m₀ - x) (by omega)
            simp only [this]; grind)
      have hm : i + m₀ - i = m₀ := by omega
      simp only [hm] at hsingle
      grind
  intro i j hij
  have := key (j - i) i
  have hk : i + (j - i) = j := by omega
  rw [hk] at this
  exact this

/-- **Recovery, v1's rule.** If the two shares have nonzero sum then, for every switching chance,
two tables with the same arrival at every bin and step agree at every cell `i ≤ j`. -/
theorem walk_arrival_recovers_table (a pD pX : Rat) (hp : pD + pX ≠ 0) (e e' : Nat → Nat → Rat)
    (h : ∀ k s, arrivalBy (kappa a pD pX) e k s = arrivalBy (kappa a pD pX) e' k s) :
    ∀ i j, i ≤ j → e i j = e' i j :=
  arrivalBy_recovers_table _
    (fun s => let ⟨m, _, hm⟩ := kappa_ne_zero a pD pX hp s; ⟨m, hm⟩) e e' h

/-- The nonzero-sum condition is needed: with `pD + pX = 0` the diagonal cell `(0, 0)` is
invisible at every bin and step. -/
theorem walk_arrival_blind_when_shares_cancel (a pD pX : Rat) (hp : pD + pX = 0) :
    ∀ k s, arrivalBy (kappa a pD pX) (unitCell 0 0) k s = arrivalBy (kappa a pD pX) (fun _ _ => 0) k s := by
  intro k s
  have hz : arrivalBy (kappa a pD pX) (fun _ _ => 0) k s = 0 :=
    sumTo_zero _ _ (fun x _ => by grind)
  rw [hz]
  apply sumTo_zero
  intro x hx
  by_cases hc : x = 0 ∧ x + s = 0
  · have hs : s = 0 := by omega
    have hx0 : x = 0 := hc.1
    by_cases hk : k = 0
    · simp [unitCell, kappa, hs, hx0, hk, hp]
    · simp [unitCell, kappa, hs, hx0, hk]
  · simp only [unitCell, hc, ite_false]; grind

end Obelisk
