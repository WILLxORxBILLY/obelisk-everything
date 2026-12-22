import ObeliskV6.Analysis.Substrate.RegionAutCompact

/-! # Guard entries for `ObeliskV6.Analysis.Substrate.RegionAutCompact`. See `Guardrails.lean` for the rules. -/

set_option pp.funBinderTypes true
set_option pp.coercions.types true

/-! ## ObeliskV6.Analysis.Substrate.RegionAutCompact — `ObeliskV6/Analysis/Substrate/RegionAutCompact.lean` -/

/--
info: 'Obelisk.Substrate.RegionCompact.pointed' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.RegionCompact.pointed

/--
info: Obelisk.Substrate.RegionCompact.pointed.{u_1} {V : Type u_1} [NormedAddCommGroup V] [NormedSpace ℝ V] (N : V → ℝ)
  (hhom : ∀ (t : ℝ) (u : V), 0 ≤ t → N (t • u) = t * N u) (hpos : ∀ (u : V), u ≠ 0 → 0 < N u) (x : ℝ × V)
  (h1 : x ∈ Obelisk.Substrate.RegionCompact.C N) (h2 : -x ∈ Obelisk.Substrate.RegionCompact.C N) : x = 0
-/
#guard_msgs in
#check Obelisk.Substrate.RegionCompact.pointed

/--
info: 'Obelisk.Substrate.RegionCompact.aut_injective' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.RegionCompact.aut_injective

/--
info: Obelisk.Substrate.RegionCompact.aut_injective.{u_1} {V : Type u_1} [NormedAddCommGroup V] [NormedSpace ℝ V] (N : V → ℝ)
  (hhom : ∀ (t : ℝ) (u : V), 0 ≤ t → N (t • u) = t * N u) (hpos : ∀ (u : V), u ≠ 0 → 0 < N u) (T : ℝ × V →L[ℝ] ℝ × V)
  (hT : T ∈ Obelisk.Substrate.RegionCompact.Aut N) : Function.Injective (⇑T : ℝ × V → ℝ × V)
-/
#guard_msgs in
#check Obelisk.Substrate.RegionCompact.aut_injective

/--
info: 'Obelisk.Substrate.RegionCompact.aut_inverse' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.RegionCompact.aut_inverse

/--
info: Obelisk.Substrate.RegionCompact.aut_inverse.{u_1} {V : Type u_1} [NormedAddCommGroup V] [NormedSpace ℝ V]
  [FiniteDimensional ℝ V] (N : V → ℝ) (hhom : ∀ (t : ℝ) (u : V), 0 ≤ t → N (t • u) = t * N u)
  (hpos : ∀ (u : V), u ≠ 0 → 0 < N u) (T : ℝ × V →L[ℝ] ℝ × V) (hT : T ∈ Obelisk.Substrate.RegionCompact.Aut N) :
  ∃ S ∈ Obelisk.Substrate.RegionCompact.Aut N, T * S = 1 ∧ S * T = 1
-/
#guard_msgs in
#check Obelisk.Substrate.RegionCompact.aut_inverse

/--
info: 'Obelisk.Substrate.RegionCompact.aut_eq_image' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.RegionCompact.aut_eq_image

/--
info: Obelisk.Substrate.RegionCompact.aut_eq_image.{u_1} {V : Type u_1} [NormedAddCommGroup V] [NormedSpace ℝ V]
  [FiniteDimensional ℝ V] (N : V → ℝ) (hhom : ∀ (t : ℝ) (u : V), 0 ≤ t → N (t • u) = t * N u)
  (hpos : ∀ (u : V), u ≠ 0 → 0 < N u) :
  Obelisk.Substrate.RegionCompact.Aut N =
    Prod.fst ''
      {p : (ℝ × V →L[ℝ] ℝ × V) × (ℝ × V →L[ℝ] ℝ × V) |
        p.1 ∈ Obelisk.Substrate.RegionCompact.Preserving N ∧
          p.2 ∈ Obelisk.Substrate.RegionCompact.Preserving N ∧ p.1 * p.2 = 1 ∧ p.2 * p.1 = 1}
-/
#guard_msgs in
#check Obelisk.Substrate.RegionCompact.aut_eq_image

/--
info: 'Obelisk.Substrate.RegionCompact.isCompact_aut' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.RegionCompact.isCompact_aut

/--
info: Obelisk.Substrate.RegionCompact.isCompact_aut.{u_1} {V : Type u_1} [NormedAddCommGroup V] [NormedSpace ℝ V]
  [FiniteDimensional ℝ V] (N : V → ℝ) (hcont : Continuous N) (hhom : ∀ (t : ℝ) (u : V), 0 ≤ t → N (t • u) = t * N u)
  (hpos : ∀ (u : V), u ≠ 0 → 0 < N u) : IsCompact (Obelisk.Substrate.RegionCompact.Aut N)
-/
#guard_msgs in
#check Obelisk.Substrate.RegionCompact.isCompact_aut

/--
info: 'Obelisk.Substrate.RegionCompact.aut_mul' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.RegionCompact.aut_mul

/--
info: Obelisk.Substrate.RegionCompact.aut_mul.{u_1} {V : Type u_1} [NormedAddCommGroup V] [NormedSpace ℝ V] (N : V → ℝ)
  (T S : ℝ × V →L[ℝ] ℝ × V) (hT : T ∈ Obelisk.Substrate.RegionCompact.Aut N)
  (hS : S ∈ Obelisk.Substrate.RegionCompact.Aut N) : T * S ∈ Obelisk.Substrate.RegionCompact.Aut N
-/
#guard_msgs in
#check Obelisk.Substrate.RegionCompact.aut_mul

/--
info: 'Obelisk.Substrate.RegionCompact.aut_one' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.RegionCompact.aut_one

/--
info: Obelisk.Substrate.RegionCompact.aut_one.{u_1} {V : Type u_1} [NormedAddCommGroup V] [NormedSpace ℝ V] (N : V → ℝ) :
  1 ∈ Obelisk.Substrate.RegionCompact.Aut N
-/
#guard_msgs in
#check Obelisk.Substrate.RegionCompact.aut_one
