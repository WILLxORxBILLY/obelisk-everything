import ObeliskV6.Analysis.Substrate.RegionCompact

/-! # Guard entries for `ObeliskV6.Analysis.Substrate.RegionCompact`. See `Guardrails.lean` for the rules. -/

set_option pp.funBinderTypes true
set_option pp.coercions.types true

/-! ## ObeliskV6.Analysis.Substrate.RegionCompact — `ObeliskV6/Analysis/Substrate/RegionCompact.lean` -/

/--
info: def Obelisk.Substrate.RegionCompact.C.{u_1} : {V : Type u_1} → (V → ℝ) → Set (ℝ × V) :=
fun {V : Type u_1} (N : V → ℝ) => {x : ℝ × V | N x.2 ≤ x.1}
-/
#guard_msgs in
#print Obelisk.Substrate.RegionCompact.C

/--
info: def Obelisk.Substrate.RegionCompact.rho.{u_1} : {V : Type u_1} → [NormedAddCommGroup V] → (V → ℝ) → ℝ × V → ℝ :=
fun {V : Type u_1} [NormedAddCommGroup V] (N : V → ℝ) (x : ℝ × V) => max (N x.2 - x.1) (N (-x.2) + x.1)
-/
#guard_msgs in
#print Obelisk.Substrate.RegionCompact.rho

/--
info: 'Obelisk.Substrate.RegionCompact.mem_C_of_rho' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.RegionCompact.mem_C_of_rho

/--
info: Obelisk.Substrate.RegionCompact.mem_C_of_rho.{u_1} {V : Type u_1} [NormedAddCommGroup V] (N : V → ℝ) (x : ℝ × V) :
  (Obelisk.Substrate.RegionCompact.rho N x, 0) + x ∈ Obelisk.Substrate.RegionCompact.C N ∧
    (Obelisk.Substrate.RegionCompact.rho N x, 0) - x ∈ Obelisk.Substrate.RegionCompact.C N
-/
#guard_msgs in
#check Obelisk.Substrate.RegionCompact.mem_C_of_rho

/--
info: 'Obelisk.Substrate.RegionCompact.rho_le_of_mem' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.RegionCompact.rho_le_of_mem

/--
info: Obelisk.Substrate.RegionCompact.rho_le_of_mem.{u_1} {V : Type u_1} [NormedAddCommGroup V] (N : V → ℝ) (x : ℝ × V)
  (t : ℝ) (h1 : (t, 0) + x ∈ Obelisk.Substrate.RegionCompact.C N)
  (h2 : (t, 0) - x ∈ Obelisk.Substrate.RegionCompact.C N) : Obelisk.Substrate.RegionCompact.rho N x ≤ t
-/
#guard_msgs in
#check Obelisk.Substrate.RegionCompact.rho_le_of_mem

/--
info: 'Obelisk.Substrate.RegionCompact.rho_le_of_preserves' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.RegionCompact.rho_le_of_preserves

/--
info: Obelisk.Substrate.RegionCompact.rho_le_of_preserves.{u_1} {V : Type u_1} [NormedAddCommGroup V] [NormedSpace ℝ V]
  (N : V → ℝ) (T : ℝ × V →L[ℝ] ℝ × V) (he : (T : ℝ × V → ℝ × V) (1, 0) = (1, 0))
  (hC : ∀ x ∈ Obelisk.Substrate.RegionCompact.C N, (T : ℝ × V → ℝ × V) x ∈ Obelisk.Substrate.RegionCompact.C N)
  (x : ℝ × V) : Obelisk.Substrate.RegionCompact.rho N ((T : ℝ × V → ℝ × V) x) ≤ Obelisk.Substrate.RegionCompact.rho N x
-/
#guard_msgs in
#check Obelisk.Substrate.RegionCompact.rho_le_of_preserves

/--
info: 'Obelisk.Substrate.RegionCompact.rho_bounds' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.RegionCompact.rho_bounds

/--
info: Obelisk.Substrate.RegionCompact.rho_bounds.{u_1} {V : Type u_1} [NormedAddCommGroup V] [NormedSpace ℝ V]
  [FiniteDimensional ℝ V] (N : V → ℝ) (hcont : Continuous N) (hhom : ∀ (t : ℝ) (u : V), 0 ≤ t → N (t • u) = t * N u)
  (hpos : ∀ (u : V), u ≠ 0 → 0 < N u) :
  ∃ (c : ℝ) (K : ℝ),
    0 < c ∧
      0 < K ∧
        ∀ (x : ℝ × V),
          c * ‖x‖ ≤ Obelisk.Substrate.RegionCompact.rho N x ∧ Obelisk.Substrate.RegionCompact.rho N x ≤ K * ‖x‖
-/
#guard_msgs in
#check Obelisk.Substrate.RegionCompact.rho_bounds

/--
info: def Obelisk.Substrate.RegionCompact.Preserving.{u_1} : {V : Type u_1} →
  [inst : NormedAddCommGroup V] → [inst_1 : NormedSpace ℝ V] → (V → ℝ) → Set (ℝ × V →L[ℝ] ℝ × V) :=
fun {V : Type u_1} [NormedAddCommGroup V] [NormedSpace ℝ V] (N : V → ℝ) =>
  {T : ℝ × V →L[ℝ] ℝ × V |
    (T : ℝ × V → ℝ × V) (1, 0) = (1, 0) ∧
      ∀ x ∈ Obelisk.Substrate.RegionCompact.C N, (T : ℝ × V → ℝ × V) x ∈ Obelisk.Substrate.RegionCompact.C N}
-/
#guard_msgs in
#print Obelisk.Substrate.RegionCompact.Preserving

/--
info: 'Obelisk.Substrate.RegionCompact.isCompact_preserving' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.RegionCompact.isCompact_preserving

/--
info: Obelisk.Substrate.RegionCompact.isCompact_preserving.{u_1} {V : Type u_1} [NormedAddCommGroup V] [NormedSpace ℝ V]
  [FiniteDimensional ℝ V] (N : V → ℝ) (hcont : Continuous N) (hhom : ∀ (t : ℝ) (u : V), 0 ≤ t → N (t • u) = t * N u)
  (hpos : ∀ (u : V), u ≠ 0 → 0 < N u) : IsCompact (Obelisk.Substrate.RegionCompact.Preserving N)
-/
#guard_msgs in
#check Obelisk.Substrate.RegionCompact.isCompact_preserving

/--
info: def Obelisk.Substrate.RegionCompact.Aut.{u_1} : {V : Type u_1} →
  [inst : NormedAddCommGroup V] → [inst_1 : NormedSpace ℝ V] → (V → ℝ) → Set (ℝ × V →L[ℝ] ℝ × V) :=
fun {V : Type u_1} [NormedAddCommGroup V] [NormedSpace ℝ V] (N : V → ℝ) =>
  {T : ℝ × V →L[ℝ] ℝ × V |
    (T : ℝ × V → ℝ × V) (1, 0) = (1, 0) ∧
      ∀ (x : ℝ × V),
        x ∈ Obelisk.Substrate.RegionCompact.C N ↔ (T : ℝ × V → ℝ × V) x ∈ Obelisk.Substrate.RegionCompact.C N}
-/
#guard_msgs in
#print Obelisk.Substrate.RegionCompact.Aut

/--
info: 'Obelisk.Substrate.RegionCompact.aut_subset' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.RegionCompact.aut_subset

/--
info: Obelisk.Substrate.RegionCompact.aut_subset.{u_1} {V : Type u_1} [NormedAddCommGroup V] [NormedSpace ℝ V] (N : V → ℝ) :
  Obelisk.Substrate.RegionCompact.Aut N ⊆ Obelisk.Substrate.RegionCompact.Preserving N
-/
#guard_msgs in
#check Obelisk.Substrate.RegionCompact.aut_subset

/--
info: 'Obelisk.Substrate.RegionCompact.isCompact_closure_aut' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms Obelisk.Substrate.RegionCompact.isCompact_closure_aut

/--
info: Obelisk.Substrate.RegionCompact.isCompact_closure_aut.{u_1} {V : Type u_1} [NormedAddCommGroup V] [NormedSpace ℝ V]
  [FiniteDimensional ℝ V] (N : V → ℝ) (hcont : Continuous N) (hhom : ∀ (t : ℝ) (u : V), 0 ≤ t → N (t • u) = t * N u)
  (hpos : ∀ (u : V), u ≠ 0 → 0 < N u) : IsCompact (closure (Obelisk.Substrate.RegionCompact.Aut N))
-/
#guard_msgs in
#check Obelisk.Substrate.RegionCompact.isCompact_closure_aut
