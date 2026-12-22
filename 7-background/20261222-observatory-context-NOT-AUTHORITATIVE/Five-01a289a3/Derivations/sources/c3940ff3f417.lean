import Rewire

/-! Compare the pulse path with the idle path. Path addition and
rational scalar weights are allowed explicitly in this experiment. -/
namespace Erasure
open Obelisk.Readings.MixedWrites.Persistent
def positive (a b : V) (u : Bool × Bool) : Amp :=
  fun s => atom (point a b u false) s + atom (point a b u true) s
def bright (v : Amp) := avg v (evolve pulse v)
def zeroAmp : Amp := fun _ => 0

theorem available : Circuit bright := by
  have h : Circuit (fun v s => evolve [] v s + evolve pulse v s) :=
    Circuit.add (.run []) (.run pulse)
  have p := Circuit.chain h (.filter (fun _ => (1/2 : Rat)))
  have e : bright = (fun v s => (1/2 : Rat) * (evolve [] v s + evolve pulse v s)) := by
    funext v s
    change (v s + evolve pulse v s) * (1/2) = (1/2) * (v s + evolve pulse v s)
    grind
  rw [e]
  exact p

variable {a b : V}
theorem nullControl (k : active a b) (u : Bool × Bool) :
    bright (positive a b u) = positive a b u := by
  have eq : evolve pulse (positive a b u) = positive a b u := by
    funext s
    change evolve pulse (atom (point a b u false)) s +
      evolve pulse (atom (point a b u true)) s = _
    rw [basis,basis,moved k,moved k]
    cases parity u <;> simp [positive] <;> grind
  funext s
  simp only [bright,eq,avg]
  grind

theorem interferes (k : active a b) (u : Bool × Bool) :
    bright (ray a b u) = if parity u then zeroAmp else ray a b u := by
  unfold bright
  rw [phase k]
  cases parity u <;> funext s <;> simp only [avg,neg,zeroAmp,ite_true,Bool.false_eq_true,
    ite_false] <;> grind

theorem erasesDifference (k : active a b) (u : Bool × Bool) :
    ray a b u ≠ ray a b (change u) ∧
    project a b (diff (ray a b u) (ray a b (change u))) = zeroAmp := by
  have eq := (sharp k u (change u)).mpr (by simp [change,parity])
  constructor
  · intro e
    have d : u.2 ≠ (change u).2 := by simp [change]
    have z := trapped k (.run []) u (change u) d (congrArg (evolve []) e)
    change ray a b u = zeroAmp at z
    have p := survives k u
    rw [z] at p
    unfold project avg zeroAmp at p
    grind
  · funext s
    have m := congrFun eq s
    simp only [project,avg,diff,zeroAmp] at m ⊢
    grind

theorem operational (k : active a b) {Z : Type} (C : Amp → Z)
    (law : ∀ x y, C x = C y → C (bright x) = C (bright y))
    (u v : Bool × Bool) (same : C (ray a b u) = C (ray a b v))
    (d : parity u ≠ parity v) : C (ray a b u) = C zeroAmp := by
  have e := law _ _ same
  rw [interferes k,interferes k] at e
  cases p : parity u <;> cases q : parity v <;> grind

theorem visibleAfter (k : active a b) (u : Bool × Bool) :
    bright (project a b (ray a b u)) (point a b u false) =
      if parity u then 0 else 1/2 := by
  have m : bright (project a b (ray a b u)) = project a b (bright (ray a b u)) := by
    funext s
    unfold bright
    rw [← compatible k]
    simp only [avg,project,evolve]
    grind
  rw [m,interferes k]
  cases parity u <;> simp [survives k] <;> unfold project avg zeroAmp <;> grind
end Erasure
#print axioms Erasure.available
#print axioms Erasure.nullControl
#print axioms Erasure.interferes
#print axioms Erasure.erasesDifference
#print axioms Erasure.operational
#print axioms Erasure.visibleAfter
