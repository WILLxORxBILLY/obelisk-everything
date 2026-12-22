import Closure
import Reuse
open Physical Physical.Twist Reuse
namespace Other
def model : World := ⟨T,combine B,(both nativeB.1).symm,(both nativeB.1).zero⟩
theorem sep : distinctRows model := twisted.2.1
def sum (p q : T) : T := (add p.1 q.1,add p.2 q.2)
set_option synthInstance.maxSize 4096
set_option maxHeartbeats 6000000

theorem binary : ∀ p q t : P, B (add p q) t = xor (B p t) (B q t) := by
  simp only [Option.forall]; decide +kernel

theorem closed : closedRows model := by
  intro x y _
  change T at x y
  refine ⟨sum x y,?_⟩
  intro t
  change T at t
  change combine B (sum x y) t = xor (combine B x t) (combine B y t)
  simp only [combine,sum,binary]
  exact (show ∀ a b c d : Bool, xor (xor a b) (xor c d) = xor (xor a c) (xor b d) by decide) _ _ _ _

theorem active_iff (x : T) : active model x ↔ x ≠ origin := by
  have z (t : T) : combine B origin t = false := by
    have hh : ∀ u : T, combine B origin u = false := by
      simp only [Prod.forall,Option.forall]; decide +kernel
    exact hh t
  constructor
  · rintro ⟨t,e⟩ rfl; exact Bool.noConfusion ((z t).symm.trans e)
  · intro ne
    apply Classical.byContradiction
    intro h
    apply ne
    apply sep
    intro t
    change T at t
    change combine B x t = combine B origin t
    rw [z]
    cases e : combine B x t with
    | false => rfl
    | true => exact (h ⟨t,e⟩).elim

theorem fifteen (n : Nat) :
    ∃ f : Copy model (tower model (n+1)),
      (∀ x : T, (∃ e, f.val e = x) ↔ x ≠ origin) ∧
      ∀ a b, (∀ t, (tower model (n+1)).r a t = (tower model (n+1)).r b t) ↔ f.val a = f.val b := by
  let g := copies model closed sep n
  let f := advance model closed sep g
  refine ⟨f,?_,exactRows model sep f⟩
  intro x
  rw [← active_iff]
  constructor
  · rintro ⟨e,rfl⟩; exact no_silent model _ closed sep g e
  · exact f.cover x

/-- Even arbitrary deterministic postprocessing and a fixed partner cannot
recover the action of a lost word. -/
theorem no_factor :
    ¬ ∃ f : T → T → T, ∀ w t, f (atStart w) t = ChangeQuestion.Return.go machine t w := by
  rintro ⟨f,h⟩
  have e : ∀ t, ChangeQuestion.Return.go machine t [0,1] =
      ChangeQuestion.Return.go machine t [0,2,0] := by
    intro t; rw [← h,← h,example_pair.1]
  exact Bool.noConfusion (example_pair.2.1.symm.trans
    (((reuse _ _).mp e).2.trans example_pair.2.2))

end Other
#print axioms Other.closed
#print axioms Other.active_iff
#print axioms Other.fifteen
#print axioms Other.no_factor
