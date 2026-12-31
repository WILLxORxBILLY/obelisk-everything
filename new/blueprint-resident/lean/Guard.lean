import Positive
import Reuse
namespace Resident
set_option autoImplicit false
variable {V : Type}

/-- A check of the all-ones aggregate uses no slot labels. No blank
    contributes a first displacement, so seen can be shorter than base. -/
theorem orderFree [DecidableEq V] (B : V → V → Bool) (D : V → V)
    (base seen : List V) (nd : base.Nodup)
    (len : seen.length ≤ base.length) (origin : seen ⊆ base)
    (dual : ∀ f ∈ base, ∀ v ∈ base, B (D f) v = true ↔ f = v)
    (eq : ∀ z, parity seen (B z) = parity base (B z)) : base.Perm seen := by
  apply coverage base seen nd len B D
  · intro f hf w hw e
    exact (dual f hf w (origin hw)).mp e
  · intro f hf
    rw [eq (D f)]
    have e := unitParity base f (B (D f)) nd (dual f hf) (fun _ => true)
    simpa [hf] using e

/-- A disabled step stutters. -/
def middleStep (B : V → V → Bool) (p : V) (on : Bool) (q : Profile V) :=
  if on then turn B p q else q

def verifyLane (B : V → V → Bool) (p t f d h : V) (on : Bool) (w : Option V) :=
  let qu := turn B f (row B t)
  let qv := turn B f (row B h)
  ((middleStep B p on qv t ^^ qv t) && lastProbe B d (middleStep B p on qu) w)

/-- Verdict only for the stated stable routing model. The positive p is
    physically present or absent on BOTH calls. The terminal actor is
    a frame column or absent. Its displacement is observed in flight. -/
theorem guardLane (B : V → V → Bool) (alt : ∀ u, B u u = false)
    (sym : ∀ i j, B i j = B j i)
    (p t f d h : V) (ht : B f t = true) (hc : B p t = true)
    (ph : B p h = true) (dh : B f h = true ↔ f = p)
    (on : Bool) (w : Option V)
    (dual : ∀ j, w = some j → (B d j = true ↔ f = j)) :
    verifyLane B p t f d h on w = true ↔ on = true ∧ w = some f := by
  cases on with
  | false => simp [verifyLane,middleStep]
  | true =>
    have hm : turn B f (row B h) p = true := by
      have hz := pilot_disjoint B alt p f h dh
      unfold turn row
      rw [sym p f,ph,Bool.and_comm (B f h),hz]
      rfl
    have hp : (turn B p (turn B f (row B h)) t ^^ turn B f (row B h) t) = true := by
      change (turn B f (row B h) t ^^ (turn B f (row B h) p && B t p) ^^
             turn B f (row B h) t) = true
      rw [hm,sym t p,hc]
      cases turn B f (row B h) t <;> rfl
    simp only [verifyLane,middleStep,ite_true,hp,Bool.true_and,true_and]
    exact positiveEnds B alt sym p t f d ht hc w dual

#print axioms orderFree
#print axioms guardLane
end Resident
