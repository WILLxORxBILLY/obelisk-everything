import Std

/- The bit passed between consecutive pairs is low. Store all carries. -/
namespace After.Carry
set_option autoImplicit false

abbrev Pairs := List (Bool × Bool)
def costbit (u a b : Bool) : Bool := u ^^ ((u ^^ a) && (u ^^ b))
def low (u a b : Bool) : Bool := (u ^^ a) ^^ b
def wt : Pairs → Nat
  | [] => 0
  | (a,b)::ps => a.toNat + b.toNat + wt ps

def run (u : Bool) : Pairs → Bool × Bool
  | [] => (u,true)
  | (a,b)::ps =>
    let tail := run (low u a b) ps
    (tail.1, costbit u a b && tail.2)

theorem split (u a b : Bool) :
    u.toNat + a.toNat + b.toNat = (low u a b).toNat + 2 * (costbit u a b).toNat := by
  decide +revert

theorem count (u : Bool) (ps : Pairs) :
    ∃ c, c ≤ ps.length ∧ u.toNat + wt ps = (run u ps).1.toNat + 2*c ∧
    ((run u ps).2 = true ↔ c = ps.length) := by
  induction ps generalizing u with
  | nil => exact ⟨0,by simp [run,wt]⟩
  | cons p ps ih =>
    obtain ⟨a,b⟩ := p
    obtain ⟨c,h,k,l⟩ := ih (low u a b)
    have z := split u a b
    refine ⟨c + (costbit u a b).toNat,?_⟩
    simp only [run,wt,List.length_cons,Bool.and_eq_true,l]
    cases e : costbit u a b <;> simp [e] at z ⊢ <;> omega

theorem threshold (u : Bool) (ps : Pairs) :
    (run u ps).2 = true ↔ 2*ps.length ≤ u.toNat + wt ps := by
  obtain ⟨c,h,k,l⟩ := count u ps
  rw [l]
  cases e : (run u ps).1 <;> simp [e] at k <;> omega

theorem omitted (u x : Bool) (ps : Pairs) :
    ((run u ps).2 && ((run u ps).1 == x)) = true ↔
    u.toNat + wt ps = 2*ps.length + x.toNat := by
  obtain ⟨c,h,k,l⟩ := count u ps
  rw [Bool.and_eq_true,beq_iff_eq,l]
  cases e : (run u ps).1 <;> cases x <;> simp [e] at k ⊢ <;> omega

/-- XOR of q and the differences against the anchor z.
    Count both members of each pair, including the anchor's zero term. -/
def recover (q z u : Bool) : Pairs → Bool
  | [] => q ^^ (q && (u ^^ z))
  | (a,b)::ps => (recover q z u ps ^^ (q && (a ^^ z))) ^^ (q && (b ^^ z))

theorem replaceLow (q z u a b : Bool) (ps : Pairs) :
    recover q z (low u a b) ps =
    ((recover q z u ps ^^ (q && (a ^^ z))) ^^ (q && (b ^^ z))) := by
  induction ps with
  | nil => simp only [recover]; decide +revert
  | cons p ps ih =>
    obtain ⟨v,w⟩ := p
    simp only [recover,ih]
    have e (i j k l m : Bool) : ((((i ^^ j) ^^ k) ^^ l) ^^ m) =
        ((((i ^^ l) ^^ m) ^^ j) ^^ k) := by decide +revert
    exact e _ _ _ _ _

theorem recover_eq (q z u : Bool) (ps : Pairs) :
    recover q z u ps = (q && ((run u ps).1 == z)) := by
  induction ps generalizing u with
  | nil => simp only [recover,run]; decide +revert
  | cons p ps ih =>
    obtain ⟨a,b⟩ := p
    rw [recover,← replaceLow,ih,run]

#print axioms split
#print axioms count
#print axioms threshold
#print axioms omitted
#print axioms recover_eq
end After.Carry
