import Obelisk.Recovery

namespace Participation

-- Existence is always for the actually attained observations.
def Reads {X Y Z : Type} (r : X → Y) (t : X → Z) : Prop :=
  ∃ d : {y // ∃ x, r x = y} → Z, ∀ x, d ⟨r x, x, rfl⟩ = t x

def edges : Fin 15 → Nat × Nat := fun e =>
  #[(0,1),(0,3),(0,7),(1,3),(1,5),(2,4),(2,5),(2,6),
    (3,6),(3,7),(4,6),(4,7),(5,6),(5,7),(6,7)][e.val]'e.isLt

def stamp (f : Nat → Nat) (e : Fin 15) : Nat :=
  f (edges e).1 ^^^ f (edges e).2

def old (i : Nat) := i + if i == 6 then 8 else 0
def improved (i : Nat) := old i + if i == 7 then 16 else 0

theorem old_collision : ¬ Reads (stamp old) edges := by
  intro h
  have c := (Obelisk.recovery_iff_constant_on_fibres (stamp old) edges).mp h
  exact (by decide : edges 3 ≠ edges 13) (c 3 13 (by decide))

theorem edge_fibres : ∀ i j, stamp improved i = stamp improved j → edges i = edges j := by
  decide +kernel

theorem improved_recovers : Reads (stamp improved) edges :=
  (Obelisk.recovery_iff_constant_on_fibres (stamp improved) edges).mpr edge_fibres

def inPair (c : Fin 8) (e : Fin 15) : Bool :=
  (c.val == (edges e).1) || (c.val == (edges e).2)

def localRead (f : Nat → Nat) (z : Fin 8 × Fin 15) := (z.1, stamp f z.2)
def shouldUndo (z : Fin 8 × Fin 15) := inPair z.1 z.2

-- In both histories the candidate is clean and adjacent to the dirty target.
-- Verifier checks actual reachability and adjacency of these examples.
theorem local_collision : ¬ Reads (localRead old) shouldUndo := by
  intro h
  have c := (Obelisk.recovery_iff_constant_on_fibres (localRead old) shouldUndo).mp h
  exact (by decide : shouldUndo (1,3) ≠ shouldUndo (1,13)) (c (1,3) (1,13) (by decide))

theorem local_repair : Reads (localRead improved) shouldUndo := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  rintro ⟨c,i⟩ ⟨d,j⟩ h
  have u : c = d := congrArg Prod.fst h
  have v := edge_fibres i j (congrArg Prod.snd h)
  simp only [shouldUndo, inPair, u, v]

-- Any exact added record must separate these two, independent of its encoding.
theorem necessary {A : Type} (extra : Fin 15 → A)
    (h : Reads (fun e => (stamp old e, extra e)) edges) : extra 3 ≠ extra 13 := by
  intro eq
  have c := (Obelisk.recovery_iff_constant_on_fibres
    (fun e => (stamp old e, extra e)) edges).mp h
  exact (by decide : edges 3 ≠ edges 13) (c 3 13 (Prod.ext (by exact (show stamp old 3 = stamp old 13 by decide)) eq))

-- The new graph link supplies exactly one Boolean difference.
def seven (i : Nat) : Bool := i == 7
def bit (e : Fin 15) := xor (seven (edges e).1) (seven (edges e).2)

theorem one_bit_suffices : Reads (fun e => (stamp old e, bit e)) edges := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  decide +kernel

-- With the helper suppressed, (1,3), (4,6), (5,7) all have XOR 2.
theorem no_single_bit (b : Fin 15 → Bool) :
    ¬ Reads (fun e => (stamp id e, b e)) edges := by
  intro h
  have c := (Obelisk.recovery_iff_constant_on_fibres
    (fun e => (stamp id e, b e)) edges).mp h
  have ne : ∀ i j, edges i ≠ edges j → stamp id i = stamp id j → b i ≠ b j := by
    intro i j hij hr hb
    exact hij (c i j (Prod.ext hr hb))
  have x := ne 3 10 (by decide) (by decide)
  have y := ne 3 13 (by decide) (by decide)
  have z := ne 10 13 (by decide) (by decide)
  cases h₁ : b 3 <;> cases h₂ : b 10 <;> cases h₃ : b 13 <;> simp_all

end Participation

namespace Participation

-- Query one of the two interchangeable positions after the three actions.
-- The record is its pointed anonymous graph class (the same for both).
def originalRole (q : Bool) : Nat := if q then 2 else 0
def structuralClass (_ : Bool) : Unit := ()
def newLink (q : Bool) : Bool := !q

theorem swapped_roles_lost : ¬ Reads structuralClass originalRole := by
  intro h
  have c := (Obelisk.recovery_iff_constant_on_fibres structuralClass originalRole).mp h
  exact (by decide : originalRole false ≠ originalRole true) (c false true rfl)

theorem swapped_roles_found :
    Reads (fun q => (structuralClass q, newLink q)) originalRole := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  decide +kernel

-- A functional trace decoder with a verified invariant gives recovery on all
-- reachable presentations, even after the presentation names are changed.
theorem by_invariant {X Y Z : Type} (read : X → Y) (target : X → Z)
    (unpack : Y → Z) (verified : ∀ x, unpack (read x) = target x) : Reads read target := by
  apply (Obelisk.recovery_iff_constant_on_fibres read target).mpr
  intro x y eq
  exact (verified x).symm.trans ((congrArg unpack eq).trans (verified y))

end Participation
#print axioms Participation.local_repair
#print axioms Participation.one_bit_suffices
#print axioms Participation.no_single_bit
#print axioms Participation.swapped_roles_found

namespace Participation

-- Lower bound on the actual two reachable local experiments, rather than
-- on the larger product of all possible candidates and edge codes.
def trial (b : Bool) : Fin 8 × Fin 15 := if b then (1,13) else (1,3)

theorem trial_minimum {A : Type} (r : Bool → A)
    (works : Reads (fun b => (localRead old (trial b),r b)) (fun b => shouldUndo (trial b))) :
    r false ≠ r true := by
  intro h
  have c := (Obelisk.recovery_iff_constant_on_fibres
    (fun b => (localRead old (trial b),r b)) (fun b => shouldUndo (trial b))).mp works
  exact (by decide : shouldUndo (trial false) ≠ shouldUndo (trial true))
    (c false true (Prod.ext (by rfl) h))

theorem trial_bit_suffices :
    Reads (fun z : Fin 8 × Fin 15 => (localRead old z, bit z.2)) shouldUndo := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  rintro ⟨c,i⟩ ⟨d,j⟩ h
  have u : c = d := congrArg (fun w => w.1.1) h
  have v := (Obelisk.recovery_iff_constant_on_fibres
    (fun e => (stamp old e, bit e)) edges).mp one_bit_suffices i j
    (congrArg (fun w => (w.1.2, w.2)) h)
  simp only [shouldUndo, inPair, u, v]

-- For the new readout, a root can remove the pending XOR and restore
-- the same calibrated code. This also works at the other orientation.
theorem reciprocal : ∀ e : Fin 15,
    (improved (edges e).1 ^^^ stamp improved e = improved (edges e).2) ∧
    (improved (edges e).2 ^^^ stamp improved e = improved (edges e).1) := by
  decide +kernel

end Participation
#print axioms Participation.trial_minimum
#print axioms Participation.trial_bit_suffices
#print axioms Participation.reciprocal
