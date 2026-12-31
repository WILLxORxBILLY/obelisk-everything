import Echo
namespace Resident
set_option autoImplicit false
variable {V : Type}

theorem pilotA : hits true true false = (true,true,false) := by decide
theorem pilotB (b : Bool) : hits true b true = (b,!b,true) := by cases b <;> decide

def coversAll (p q : Bool × Bool × Bool) :=
  (p.1 || q.1) && (p.2.1 || q.2.1) && (p.2.2 || q.2.2)

theorem twoSuffice (b : Bool) :
    coversAll (hits true true false) (hits true b true) = true := by
  cases b <;> decide

theorem oneFails (b c : Bool) : hits true b c ≠ (true,true,true) := by
  cases b <;> cases c <;> decide

/-- The lower bound assumes the middle actor is detected by at least one resident.
    This follows from separation, a spanning body and nonzero middle actor. -/
theorem oneFailsBank (B : V → V → Bool) (vs : List V) (x : V)
    (found : ∃ v ∈ vs, B v x = true) (m : Profile V) :
    ¬ ∀ v ∈ vs, hits (B v x) (m v) (m x) = (true,true,true) := by
  obtain ⟨v,hv,h⟩ := found
  intro all
  have hh := all v hv
  rw [h] at hh
  exact oneFails _ _ hh

def row (B : V → V → Bool) (v : V) : Profile V := fun z => B z v

/-- Actual target version after the second stage of A. -/
theorem exposes (B : V → V → Bool) (alt : ∀ u, B u u = false)
    (t f : V) (ht : B f t = true) (ht' : B t f = true) :
    turn B t (turn B f (row B t)) = row B f := by
  funext z
  simp [turn,row,alt,ht,ht',Bool.xor_comm]

/-- An absent terminal action is represented by no displacement. -/
def lastProbe (B : V → V → Bool) (p : V) (q : Profile V) : Option V → Bool
  | none => false
  | some w => turn B w q p ^^ q p

/-- A B-pilot final displacement at the independently computed dual of f
    identifies that column, even if an alternative column might be silent.
    The calibrated dual is a comparison probe, not a physical source test. -/
theorem sameEnds (B : V → V → Bool) (alt : ∀ u, B u u = false)
    (sym : ∀ i j, B i j = B j i) (t f p : V) (ht : B f t = true)
    (m : Profile V) (hc : m t = true) (w : Option V)
    (dual : ∀ j, w = some j → (B p j = true ↔ f = j)) :
    lastProbe B p (turn B t (turn B f m)) w = true ↔ w = some f := by
  cases w with
  | none => simp [lastProbe]
  | some j =>
    have h : (lastProbe B p (turn B t (turn B f m)) (some j) = true) ↔
        (turn B t (turn B f m) j = true ∧ B p j = true) := by
      unfold lastProbe
      generalize turn B t (turn B f m) = q
      change ((q p ^^ (q j && B p j)) ^^ q p) = true ↔ _
      exact (by decide : ∀ a b c : Bool, ((a ^^ (b && c)) ^^ a) = true ↔ (b = true ∧ c = true)) _ _ _
    rw [h,dual j rfl]
    simp only [Option.some.injEq]
    constructor
    · exact fun h => h.2.symm
    · intro eq
      subst j
      have H := hit_formula B alt sym f t m
      rw [ht,hc,pilotB] at H
      exact ⟨congrArg (fun t => t.2.2) H,rfl⟩

private theorem recover (base seen : List V) [DecidableEq V] (nd : base.Nodup)
    (sub : base ⊆ seen) (len : seen.length ≤ base.length) : base.Perm seen := by
  induction base generalizing seen with
  | nil =>
    have h : seen = [] := by simpa using len
    subst seen
    exact .nil
  | cons v vs ih =>
    have hv : v ∈ seen := (List.cons_subset.mp sub).1
    have ns := List.nodup_cons.mp nd
    have sub' : vs ⊆ seen.erase v := by
      intro w hw
      have ne : w ≠ v := by
        intro e
        subst w
        exact ns.1 hw
      exact (List.mem_erase_of_ne ne).mpr ((List.cons_subset.mp sub).2 hw)
    have len' : (seen.erase v).length ≤ vs.length := by
      rw [List.length_erase_of_mem hv]
      simp only [List.length_cons] at len
      omega
    exact (List.Perm.cons v (ih _ ns.2 sub' len')).trans (List.perm_cons_erase hv).symm

private theorem vanishes (seen : List V) (g : V → Bool)
    (h : ∀ w ∈ seen, g w = false) : parity seen g = false := by
  induction seen with
  | nil => rfl
  | cons v vs ih =>
    change (g v ^^ parity vs g) = false
    rw [h v (by simp), ih (fun w hw => h w (by simp [hw]))]
    rfl

/-- No explicit slot labels required. Apply each mathematical dual to the
    first displacement XOR. The dual may be unknown to the receiver. -/
theorem coverage (base seen : List V) [DecidableEq V] (nd : base.Nodup)
    (len : seen.length ≤ base.length) (B : V → V → Bool) (dual : V → V)
    (sep : ∀ f ∈ base, ∀ w ∈ seen, B (dual f) w = true → f = w)
    (seenSum : ∀ f ∈ base, parity seen (fun w => B (dual f) w) = true) :
    base.Perm seen := by
  apply recover _ _ nd _ len
  intro f hf
  by_cases h : f ∈ seen
  · exact h
  · have hz := vanishes seen (fun w => B (dual f) w) (by
      intro w hw
      cases e : B (dual f) w
      · rfl
      · exact False.elim (h ((sep f hf w hw e).symm ▸ hw)))
    rw [seenSum f hf] at hz
    contradiction

#print axioms pilotA
#print axioms pilotB
#print axioms twoSuffice
#print axioms oneFailsBank
#print axioms exposes
#print axioms sameEnds
#print axioms coverage
end Resident
