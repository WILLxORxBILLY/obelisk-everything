import Access
namespace Valence
open LoopPair Device Four Access
set_option autoImplicit false
set_option maxRecDepth 30000
set_option maxHeartbeats 12000000
set_option synthInstance.maxSize 2000
set_option synthInstance.maxHeartbeats 4000000

/-- A fixed turn is reversible. The whole selector need not be. -/
theorem undo : ∀ q ∈ menu5, ∀ x : X, turn q (turn q x) = x := by decide +kernel
theorem reversible (q : X) (hq : q ∈ menu5) : Function.Injective (turn q) := by
  intro x y h
  rw [← undo q hq x, ← undo q hq y,h]

theorem invariant : ∀ q ∈ menu5, ∀ x : X, past (turn q x) = past x := by decide +kernel
def step (fresh : Bool) := if fresh then rightFirst else act
theorem stepKeeps (b : Bool) (s : S) : secret (step b s) = secret s := by
  cases b <;> simp only [step, Bool.false_eq_true, ite_false, ite_true, secret,
    act, rightFirst, q, Prod.fst_swap,Prod.snd_swap]
  all_goals rw [invariant _ (permitted _ _),invariant _ (permitted _ _)]

def seqRun (w : List Bool) (s : S) := w.foldl (fun z b => step b z) s
theorem retains (w : List Bool) (s : S) : secret (seqRun w s) = secret s := by
  induction w generalizing s with
  | nil => rfl
  | cons b w ih =>
    change secret (seqRun w (step b s)) = _
    rw [ih,stepKeeps]

/-- An orientation invariant under comparison-preserving changes of names
cannot assign a direction across a positive pair. -/
theorem exchange : ∀ x y : X, pair x y = true →
    turn (plus x y) x = y ∧ turn (plus x y) y = x := by decide +kernel

theorem noSign (v : X → X → Int)
    (natural : ∀ q x y : X, v (turn q x) (turn q y) = v x y)
    (reverse : ∀ x y : X, v x y = - v y x)
    (x y : X) (pos : pair x y = true) : v x y = 0 := by
  have h := natural (plus x y) x y
  rw [(exchange x y pos).1,(exchange x y pos).2] at h
  have hr := reverse x y
  omega

def s (i : Fin 10) := row i false false
def route (early : Bool) (z : S) :=
  if early then act (act (rightFirst z)) else rightFirst (act (act z))
def other (b : Bool) := if b then s 5 else s 9
def separate (b early : Bool) := decide (route early (s 7) ≠ route early (other b))
def sense (z : S) := pair z.1 (plus B C)
def contrast (b : Bool) := sense (s 7) ^^ sense (other b)

theorem endpoints :
    route false (s 5) = s 0 ∧ route false (s 7) = s 0 ∧ route false (s 9) = s 2 ∧
    route true (s 5) = s 8 ∧ route true (s 7) = s 2 ∧ route true (s 9) = s 2 := by
  decide +kernel
theorem forecast : ∀ b early : Bool,
    separate b early = (sense (route early (s 7)) ^^ sense (route early (other b))) ∧
    separate b early = decide (contrast b = early) ∧ contrast b = b := by decide +kernel

theorem unique (policy : Bool → Bool) :
    (∀ b, separate b (policy b) = true) ↔ (∀ b, policy b = contrast b) := by
  simp only [(forecast _ _).2.1,decide_eq_true_eq]
  exact forall_congr' (fun _ => eq_comm)

/-- The action rule factors through a supplied record if and only if that
record separates the two possible contrasts. -/
theorem controller {R : Type} (record : Bool → R) :
    (∃ choose : R → Bool, ∀ b, separate b (choose (record b)) = true) ↔
    record false ≠ record true := by
  constructor
  · rintro ⟨choose,h⟩ eq
    have h0 := (unique (fun b => choose (record b))).mp h false
    have h1 := (unique (fun b => choose (record b))).mp h true
    rw [eq,h1,(forecast true false).2.2,(forecast false false).2.2] at h0
    contradiction
  · intro ne
    classical
    let c := fun t : R => decide (record true = t)
    refine ⟨c,(unique (fun b => c (record b))).mpr ?_⟩
    intro b
    rw [(forecast b false).2.2]
    cases b <;> simp [c,Ne.symm ne]

/-- No numerical reward or introspection is needed for this policy. -/
theorem direct : ∀ b : Bool, separate b (contrast b) = true := by decide +kernel

#print axioms reversible
#print axioms retains
#print axioms noSign
#print axioms endpoints
#print axioms forecast
#print axioms unique
#print axioms controller
#print axioms direct
end Valence

namespace Valence
open LoopPair Device Four
set_option autoImplicit false
set_option maxRecDepth 30000
set_option maxHeartbeats 12000000
set_option synthInstance.maxSize 2000

/-- Interchanging two distinct active states by comparison symmetries,
including the case when they pair to zero. -/
theorem cannot_revive {Y Z : Type} (G : Y → Z) {u v : Y} (eq : u = v) :
    G u = G v := congrArg G eq


#print axioms cannot_revive
end Valence
