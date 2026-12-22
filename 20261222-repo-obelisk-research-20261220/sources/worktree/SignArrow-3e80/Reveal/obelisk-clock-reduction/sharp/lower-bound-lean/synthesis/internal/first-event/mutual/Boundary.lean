import FirstEvent
namespace Boundary
open Twin Sensor Extension
variable {H : Type}
-- If the seven-state monitor law is required at each individual involution,
-- even the lifted construction cannot produce a first mark.
theorem atom (J : H × Registers → H × Registers) (invol : Function.Involutive J)
    (back : ∀ x, (J x).2 = blank → x.2 = blank) (x : H × Registers)
    (e : x.2 = blank) : (J x).2 = blank :=
  back (J x) (by rw [invol,e])
theorem everyWord (F : Bool → H × Registers → H × Registers) (matchings : Return.involutions F)
    (back : ∀ b x, (F b x).2 = blank → x.2 = blank) (w : List Bool) (x : H × Registers)
    (e : x.2 = blank) : (w.foldl (fun p b => F b p) x).2 = blank := by
  induction w generalizing x with
  | nil => exact e
  | cons b w ih => exact ih (F b x) (atom _ (matchings b) (back b) x e)
theorem obstruction :
    ¬∀ b x, (lift b x).2 = blank → x.2 = blank := by
  intro h
  apply concrete.1
  exact atom _ (pairing true).1 (h true) _ (atom _ (pairing false).1 (h false) _ rfl)
-- Law for any common signal on the blank slice.
variable (R : H × Registers → H × Registers) (s : H → S)
    (rev : Function.Bijective R) (legal : ∀ z, (R (z,blank)).2 = gate (s z) blank)
include rev legal
theorem signed : Return.solve (fun z => (baseMap R z,s z)) id := by
  unfold Return.solve;rw [Obelisk.recovery_iff_constant_on_fibres]
  intro a b e
  obtain ⟨t,h⟩ := Prod.mk.inj e
  have eq : R (a,blank) = R (b,blank) := Prod.ext t (by rw [legal,legal,h])
  exact (Prod.mk.inj (rev.1 eq)).1
theorem bitCriterion : Return.solve (fun z => (baseMap R z,(s z).isSome)) id ↔
    ¬∃ a b, baseMap R a = baseMap R b ∧ s a = some false ∧ s b = some true := by
  have full := signed R s rev legal
  unfold Return.solve at full ⊢
  rw [Obelisk.recovery_iff_constant_on_fibres] at full ⊢
  constructor
  · rintro h ⟨a,b,e,f,g⟩
    have eq : a = b := h a b (Prod.ext e (by rw [f,g];rfl))
    rw [eq,g] at f;contradiction
  · intro h a b e
    obtain ⟨eq,j⟩ := Prod.mk.inj e
    apply full
    refine Prod.ext eq ?_
    change s a = s b
    cases f : s a with
    | none => cases g : s b <;> simp [f,g] at j ⊢
    | some u =>
      cases g : s b with
      | none => simp [f,g] at j
      | some v =>
        cases u <;> cases v
        · rfl
        · exact (h ⟨a,b,eq,f,g⟩).elim
        · exact (h ⟨b,a,eq.symm,g,f⟩).elim
        · rfl
theorem three (back : ∀ p, (R p).2 = blank → p.2 = blank)
    (a b : H) (e : baseMap R a = baseMap R b) (f : s a = some false) (g : s b = some true)
    {Y : Type} [Fintype Y] (tag : H → Y)
    (r : Return.solve (fun z => (baseMap R z,tag z)) id) : 3 ≤ Fintype.card Y := by
  obtain ⟨w,⟨m,h⟩,_⟩ := oneBlank R rev back (baseMap R a)
  have k : s w = none := by
    have t : (R (w,blank)).2 = blank := not_not.mp h
    rw [legal] at t
    exact (by decide +kernel : ∀ u, gate u blank = blank → u = none) _ t
  let pick : S → H := fun u => match u with
    | none => w
    | some false => a
    | some true => b
  have on (u : S) : s (pick u) = u ∧ baseMap R (pick u) = baseMap R a := by
    rcases u with _|(_|_)
    · exact ⟨k,m⟩
    · exact ⟨f,rfl⟩
    · exact ⟨g,e.symm⟩
  unfold Return.solve at r;rw [Obelisk.recovery_iff_constant_on_fibres] at r
  have inj : Function.Injective (tag ∘ pick) := by
    intro u v p
    have t : pick u = pick v := r _ _ (Prod.ext ((on u).2.trans (on v).2.symm) p)
    exact (on u).1.symm.trans ((congrArg s t).trans (on v).1)
  simpa [S,Origin.Signal] using Fintype.card_le_of_injective _ inj
-- audit lines
#print axioms atom
#print axioms everyWord
#print axioms obstruction
#print axioms signed
#print axioms bitCriterion
#print axioms three
