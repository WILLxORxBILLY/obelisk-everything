import TraceResponse
set_option autoImplicit false
noncomputable section
namespace Interior.Attribution
open Interior.Consequence Interior.Renewal Interior.Protection Interior.TraceResponse

-- The opposite participant contributes only its first comparison.
def lost (p q : View) : Bool := decide ((side p q).1 = (side p q).2)
theorem local_test : ∀ p q : View, p.1 ≠ p.2 →
    (lost p q = true ↔ p.1 ≠ q.1) := by decide +kernel

def gate (s : Pair) := decide (pool s = 0)
def checkResponse (p : Pair) (used : Bool) (q : View) :=
  (lost p.1 q,used)
def wrong (p : Pair) (a : F) := decide (p ≠ phase (a+1))
def record (r s : Pair) (q : View) := checkResponse (answer r s) (gate s) q

-- Nonzero single-site records always return a binary orientation.
theorem routes : ∀ k : Fin 5, k ≠ 0 → ∀ s : Pair,
    (∃ b : F, answer (mask k) s = phase b) ∧
    (gate s = true ↔ answer (mask k) s ≠ update s) ∧
    (gate s = true → update s=0) := by
  set_option maxHeartbeats 3000000 in decide +kernel

theorem attribution (k : Fin 5) (hk : k ≠ 0) (s : Pair) (a z : F) :
    record (mask k) s (a+1,z) =
      (wrong (answer (mask k) s) a,decide (answer (mask k) s ≠ update s)) := by
  unfold record checkResponse
  apply Prod.ext
  · obtain ⟨b,h⟩ := (routes k hk s).1
    change lost (answer (mask k) s).1 (a+1,z) = wrong (answer (mask k) s) a
    rw [h]
    exact (by decide +kernel : ∀ i j t : F, lost (phase i).1 (j+1,t) = wrong (phase i) j) b a z
  · change gate s = _
    exact Bool.eq_iff_iff.mpr ((routes k hk s).2.1.trans decide_eq_true_iff.symm)

-- A fresh independently disturbed encounter with at most one flip suffices.
theorem fresh (k : Fin 5) (hk : k ≠ 0) (s : Pair) (a : F) (e : Fin 5) :
    record (mask k) s (update (hit a e)).1 =
      (wrong (answer (mask k) s) a,decide (answer (mask k) s ≠ update s)) := by
  rw [(repair a e).2.1,(repair a e).2.2]
  exact attribution k hk s a _

-- Same raw input, same memory and all derived internal states, opposite verdicts.
def hidden (a : F) := if a=0 then twiceHit a 2 4 else twiceHit a 1 3
def prior (a : F) := (hidden a,keep (hit 0 1),answer (mask 1) (hidden a))
def verdict (a : F) := wrong (answer (mask 1) (hidden a)) a

theorem evidence_iff {D : Type} (e : F → D) :
    Recovers (fun a => (prior a,e a)) verdict ↔ e 0 ≠ e 1 := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h d
    exact (by decide : verdict 0 ≠ verdict 1) (h 0 1 (Prod.ext rfl d))
  · intro h x y eq
    have two : ∀ a : F, a=0 ∨ a=1 := by decide +kernel
    have f : e x = e y := congrArg Prod.snd eq
    rcases two x with rfl|rfl <;> rcases two y with rfl|rfl
    · rfl
    · exact (h f).elim
    · exact (h f.symm).elim
    · rfl

-- For target phase 1, a three-flip direct error and a two-flip
-- memory-mediated error give the same wrong answer and local consequence.
def stimulus (b : Bool) : Pair := if b then twiceHit 0 2 4 else disturb (twiceHit 0 2 4) 1
def after (b : Bool) :=
  (mask 1, answer (mask 1) (stimulus b), lost (answer (mask 1) (stimulus b)).1 (1,0))
theorem matched : after false=after true ∧
    (∀ b : Bool, record (mask 1) (stimulus b) (1,0)=(true,b)) ∧
    update (stimulus false)=phase 0 ∧ update (stimulus true)=0 := by decide +kernel

theorem route_min {M : Type} [Fintype M] :
    (∃ save : Bool → M, Recovers (fun b => (after b,save b)) id) ↔ 2 ≤ Fintype.card M := by
  constructor
  · rintro ⟨f,h⟩
    have ne : f false ≠ f true := by
      intro eq
      exact Bool.false_ne_true ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h false true
        (Prod.ext matched.1 eq))
    exact Fintype.one_lt_card_iff.mpr ⟨_,_,ne⟩
  · intro h
    obtain ⟨f⟩ := Function.Embedding.nonempty_of_card_le
      (show Fintype.card Bool ≤ Fintype.card M by simpa using h)
    exact ⟨f,(Obelisk.recovery_iff_constant_on_fibres _ _).mpr
      (fun _ _ eq => f.injective (congrArg Prod.snd eq))⟩

#print axioms local_test
#print axioms routes
#print axioms attribution
#print axioms fresh
#print axioms evidence_iff
#print axioms matched
#print axioms route_min
end Interior.Attribution

namespace Interior.Attribution
open Interior.Consequence Interior.Renewal Interior.Protection Interior.TraceResponse

-- Keeping the reversible encoding of the original stimulus retains the route.
theorem retained : ∀ s : Pair, gate (keep s)=gate s := by decide +kernel

-- Mere persistence without alignment is not a verdict.
theorem ungrounded : ∀ a b : F, live (phase b) ∧
    (lost (phase b).1 (phase a).1 = true ↔ b ≠ a) := by
  unfold live sees
  decide +kernel

theorem evidence_min {M : Type} [Fintype M] :
    (∃ e : F → M, Recovers (fun a => (prior a,e a)) verdict) ↔ 2 ≤ Fintype.card M := by
  constructor
  · rintro ⟨e,h⟩
    exact Fintype.one_lt_card_iff.mpr ⟨_,_,(evidence_iff e).mp h⟩
  · intro h
    obtain ⟨f⟩ := Function.Embedding.nonempty_of_card_le
      (show Fintype.card F ≤ Fintype.card M by simpa [F] using h)
    exact ⟨f,(Obelisk.recovery_iff_constant_on_fibres _ _).mpr
      (fun _ _ eq => congrArg verdict (f.injective (congrArg Prod.snd eq)))⟩

#print axioms retained
#print axioms ungrounded
#print axioms evidence_min
end Interior.Attribution

namespace Interior.Attribution
open Interior.Consequence Interior.Renewal
-- The second component of side is the old first component.
-- Only sequential local first answers need to be compared.
theorem local_repeat (p q : View) :
    lost p q = decide ((side p q).1 = p.1) := rfl
#print axioms local_repeat
end Interior.Attribution
