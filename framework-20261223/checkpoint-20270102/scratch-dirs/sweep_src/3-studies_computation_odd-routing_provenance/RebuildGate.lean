import JoinGate
namespace Provenance
open Compatibility Continuing Act
open Moving (active)
open ObeliskV6.Bridges.QuaternionFourClass (G)
open ObeliskV6.Bridges.ExchangeSelectors.Return (Reads)
set_option maxHeartbeats 2000000
set_option maxRecDepth 12000

theorem reconstruct (u v : G) (h : active u v) (k r e : Bool) :
    let p := rebuild k r (initial u v) e
    validPath k r (initial u v) p = true ∧
    act k r (initial u v) p = seat r u v e := by
  have j : reaches k r (initial u v) [D,F,C] (seat r u v (k == r)) := by
    have t := prepare u v h k r false
    rw [Bool.xor_false] at t
    exact t
  have z := twoTests u v h k r (k == r)
  have l : reaches k r (seat r u v (k == r)) [c,c,c,c] (seat r u v (k == r)) := by
    have b := z.2.1
    rw [roundTrip,Bool.and_eq_true,decide_eq_true_eq] at b
    exact b
  have b := join j l
  dsimp only [rebuild]
  rw [j.2,z.2.2.2]
  by_cases d : ((k == r) == e) = true
  · rw [ite_eq_left d,← eq_of_beq d]
    exact b
  · have m : e = !(k == r) := by revert d;cases k <;> cases r <;> cases e <;> decide
    rw [ite_eq_right d,m]
    exact join b (doubleD u v h k r)

theorem reversible (x : Event) :
    released x = initial x.u x.v ∧
    act x.k x.r (released x) (rebuild x.k x.r (released x) (response x)) = board x := by
  have h : released x = initial x.u x.v := by
    unfold released;rw [normal x];exact (release x.u x.v x.live x.k x.r (net x)).2
  refine ⟨h,?_⟩
  rw [h,(classify x).2.1,normal x];exact (reconstruct x.u x.v x.live x.k x.r (net x)).2

