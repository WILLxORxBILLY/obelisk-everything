import Protection
set_option autoImplicit false
noncomputable section
namespace Interior.TraceResponse
open Interior.Consequence Interior.Renewal Interior.Protection
def traceOf (s : Pair) : Pair := s + (pool s,pool s)
def mask (e : Fin 5) := disturb (0 : Pair) e
def visible (s : Pair) : Pair := (pool s,pool s)
-- In-place permutation. The visible pair is a readout of this state.
def keep (s : Pair) : Pair :=
  if pool s = 0 then s else s + ((1,1),(1,1))
def answer (r s : Pair) : Pair :=
  if pool s = 0 then update (s+r) else update s
def next (stored incoming : Pair) := answer (traceOf stored) incoming

theorem perm : ∀ s : Pair, keep (keep s)=s ∧ keep s.swap=(keep s).swap ∧
    visible (keep s)=update s ∧ traceOf (keep s)=traceOf s := by decide +kernel

theorem extract : ∀ a : F, ∀ e : Fin 5,
    traceOf (keep (hit a e))=mask e ∧
    visible (keep (hit a e))=phase (a+1) := by decide +kernel

theorem mirror : ∀ s t : Pair, next s.swap t.swap=(next s t).swap := by
  set_option maxHeartbeats 4000000 in decide +kernel

theorem safe (r : Pair) (a : F) (e : Fin 5) :
    answer r (hit a e) = phase (a+1) := by
  have ne : pool (hit a e) ≠ 0 := by
    rw [(repair a e).1]
    exact (by decide +kernel : ∀ b : F, ((b,b+1) : View) ≠ 0) a
  rw [answer,ite_eq_right ne,(repair a e).2.1,(repair a e).2.2]

def twiceHit (a : F) (i j : Fin 5) := disturb (hit a i) j
theorem two : ∀ a : F, ∀ i j : Fin 5, i≠0 → j≠0 → i≠j →
    pool (twiceHit a i j)=0 ∧ update (twiceHit a i j)=0 ∧
    (∀ k : Fin 5, answer (mask k) (twiceHit a i j) =
      if k=0 then 0 else if k=i ∨ k=j then phase (a+1) else phase a) := by
  set_option maxHeartbeats 4000000 in decide +kernel

theorem benefit (a : F) (i j : Fin 5) (hi : i≠0) (hj : j≠0) (d : i≠j) :
    next (keep (hit a i)) (twiceHit (a+1) i j) = phase a := by
  rw [next,(extract a i).1,(two (a+1) i j hi hj d).2.2 i,ite_eq_right hi,ite_eq_left (Or.inl rfl)]
  exact (by decide +kernel : ∀ b : F, phase (b+1+1)=phase b) a

-- Same previous phase and same incoming pair. Only the trace differs.
theorem intervention :
    visible (keep (hit 0 1))=visible (keep (hit 0 2)) ∧
    next (keep (hit 0 1)) 0 = phase 0 ∧
    next (keep (hit 0 2)) 0 = phase 1 := by decide +kernel

def policy (e : Fin 5) : Pair → Pair := answer (mask e)
theorem separate (i j : Fin 5) (h : policy i = policy j) : i=j := by
  have test : ∀ u v : Fin 5, (∀ s : Pair, policy u s=policy v s) → u=v := by
    set_option maxHeartbeats 4000000 in decide +kernel
  exact test i j (congrFun h)

theorem policy_min {M : Type} [Fintype M] (a : F) :
    (∃ save : Fin 5 → M, Recovers
      (fun e => (visible (keep (hit a e)),save e)) policy) ↔ 5 ≤ Fintype.card M := by
  constructor
  · rintro ⟨f,h⟩
    have inj : Function.Injective f := by
      intro i j eq
      exact separate i j ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h i j
        (Prod.ext ((extract a i).2.trans (extract a j).2.symm) eq))
    simpa using Fintype.card_le_of_injective f inj
  · intro h
    obtain ⟨f⟩ := Function.Embedding.nonempty_of_card_le
      (show Fintype.card (Fin 5) ≤ Fintype.card M by simpa using h)
    exact ⟨f,(Obelisk.recovery_iff_constant_on_fibres _ _).mpr
      (fun _ _ e => congrArg policy (f.injective (congrArg Prod.snd e)))⟩
#print axioms perm
#print axioms extract
#print axioms mirror
#print axioms safe
#print axioms two
#print axioms benefit
#print axioms intervention
#print axioms policy_min
end Interior.TraceResponse

namespace Interior.TraceResponse
open Interior.Consequence Interior.Renewal Interior.Protection
-- If a clock is allowed, it can predict the clean scheduled output outright.
theorem clock (a : F) (e : Fin 5) :
    Renewal.step (visible (keep (hit a e))) = phase a := by
  rw [(extract a e).2]
  exact (by decide +kernel : ∀ b : F, Renewal.step (phase (b+1))=phase b) a

-- With a genuinely new unknown input phase, a recurring position breaks
-- the ambiguity. Other observables cannot be assumed to supply the phase.
theorem ambiguous {M : Type} [Fintype M] :
    (∃ save : F → M, Recovers
      (fun a => (if a=0 then twiceHit a 2 4 else twiceHit a 1 3,save a))
      (fun a => phase (a+1))) ↔ 2 ≤ Fintype.card M := by
  constructor
  · rintro ⟨f,h⟩
    have ne : f 0 ≠ f 1 := by
      intro e
      have d := (Obelisk.recovery_iff_constant_on_fibres _ _).mp h 0 1 (Prod.ext (by rfl) e)
      exact (by decide : phase (0+1) ≠ phase (1+1)) d
    exact Fintype.one_lt_card_iff.mpr ⟨_,_,ne⟩
  · intro h
    obtain ⟨f⟩ := Function.Embedding.nonempty_of_card_le
      (show Fintype.card F ≤ Fintype.card M by simpa [F] using h)
    exact ⟨f,(Obelisk.recovery_iff_constant_on_fibres _ _).mpr
      (fun _ _ e => congrArg (fun a => phase (a+1)) (f.injective (congrArg Prod.snd e)))⟩
#print axioms clock
#print axioms ambiguous
end Interior.TraceResponse
