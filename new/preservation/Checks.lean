import Original
import Plane
import Transfer
import MoreRoom
open Preservation ObeliskDictionary ObeliskUnified

namespace Link
open Plane Cert_Transfer
-- Identify both presentations, including the extra zero case and table order.
theorem same_inputs :
    read_need = (false :: (List.finRange 3).map d).map Bool.toNat ∧
    read_u = (false :: (List.finRange 3).map u).map Bool.toNat ∧
    (∀ x : X, ∀ i : Fin 2, (case_origin.getD x.val (fun _ => false)) i =
      (Cert_Survival.case_live.getD x.val (fun _ => false)) i) ∧
    (∀ actor : Fin 4, ∀ i : Fin 2,
      turnProfile modelD (case_input.getD actor.val alg_zero) alg_zero i = false) := by
  decide

-- One-bit transfer forces a move at the witnessed p, with the actor b.
theorem at_witness (f : Rule) (h : seen f) (k : X → Nat)
    (ok : Covers (single f k) goal) :
    k 2 ≠ 0 ∧ f 2 = 1 ∧ action f 2 = 0 := by
  have e := (through_one f h).mp ⟨k,ok⟩
  exact ⟨(must_move f k ok).2, e.symm ▸ (by decide : wire Cert_Survival.read_s101 2 = 1),
    e.symm ▸ (by decide : action (wire Cert_Survival.read_s101) 2 = 0)⟩

-- The only active choices in WhichTurns both flip d. If the final record
-- is d itself, either direction preserves that partition at each common
-- depth. No actor or length appears in the record.
def Active (f : Rule) : Prop := ∀ x, d (action f x) = !(d x)
theorem flip_cases : Active (wire Cert_Survival.read_s100) ∧
    Active (wire Cert_Survival.read_s101) := by unfold Active; decide

theorem equal_length (f g : Rule) (hf : Active f) (hg : Active g) (x y : X) (n : Nat) :
    d (advance f x n) = d (advance g y n) ↔ d x = d y := by
  induction n with
  | zero => exact Iff.rfl
  | succ n ih =>
    rw [advance,advance,hf,hg]
    simpa using ih

-- The successful rule for one probe alternates after the first call.
theorem successful_twice (x : X) (n : Nat) :
    let f := wire Cert_Survival.read_s101
    u (advance f x (n+2)) = !(u (advance f x (n+1))) := by
  have e : ∀ z : X, let f := wire Cert_Survival.read_s101
                    u (action f (action f z)) = !(u (action f z)) := by decide
  exact e (advance (wire Cert_Survival.read_s101) x n)
end Link

namespace Four
open Cert_MoreRoom
abbrev X := Fin 16
def p (x : X) := case_all.getD x.val alg_z
def Q (x : X) := read_u.getD x.val 0
def g (x : X) := if read_gbit.getD x.val 0 = 0 then atomProfile (n:=4) 0 else alg_e
-- Alternative policies in table order, unpacked from the native expressions.
def S : List X := [0,1,3,2,4,5,7,6,8,9,11,10,12,13,15,14]
def G : List X := [0,1,3,6,4,5,7,2,8,9,11,10,12,13,15,14]
def F (t : List X) (x : X) := t.getD x.val 0

theorem native :
    (∀ x : X, ∀ i : Fin 4,
      p (F S x) i = turnProfile modelD (atomProfile 0) (p x) i ∧
      p (F G x) i = turnProfile modelD (g x) (p x) i) ∧
    (∀ x : X, pairD modelD (g x) (p x) = (Q x != 0) ∧
              pairD modelD (atomProfile 0) (p x) = (Q x != 0)) ∧
    read_safe = [0,1,0,0,0,1,0,0,0,1,0,0,0,1,0,0] := by decide

theorem reversible :
    ∀ x, F S (F S x) = x ∧ F G (F G (F G (F G x))) = x := by decide

theorem overlap :
    F S 2 = 3 ∧ F G 2 = 3 ∧ F S 3 = 2 ∧ F G 3 = 6 ∧
    F G 6 = 7 ∧ F G 7 = 2 ∧ Q 2 = 1 ∧ Q 0 = 0 := by decide

-- Even mixing the two actions with no branch or length label in the
-- surviving bit causes no loss of Q, for every finite trace.
theorem pooled : Pool (fun x y => y = F S x ∨ y = F G x) Q Q := by
  rw [pool_iff]
  exact ⟨fun _ _ e => e, by decide⟩
end Four
#print axioms Link.same_inputs
#print axioms Link.at_witness
#print axioms Link.flip_cases
#print axioms Link.equal_length
#print axioms Link.successful_twice
#print axioms Four.native
#print axioms Four.reversible
#print axioms Four.overlap
#print axioms Four.pooled

namespace ThirdActor
open Cert_Original
abbrev X := Fin 3
def index (l : List (Fin 2 → Bool)) (x : X) : X :=
  ⟨(findProfileIdx modelD case_starts (l.getD x.val alg_p)) % 3, Nat.mod_lt _ (by decide)⟩
abbrev L := index case_cycle1
abbrev R := index case_cycle2
theorem outputs :
    (L 0 = 1 ∧ L 1 = 2 ∧ L 2 = 1) ∧ (R 0 = 1 ∧ R 1 = 2 ∧ R 2 = 0) ∧
    (∀ x : X, pairD modelD (case_actors1.getD x.val alg_p) (case_starts.getD x.val alg_p) = true ∧
              pairD modelD (case_actors2.getD x.val alg_p) (case_starts.getD x.val alg_p) = true) := by decide

def iterate (f : X → X) (x : X) : Nat → X
| 0 => x
| n+1 => f (iterate f x n)

def good (f : X → X) := ∀ n, iterate f 0 n ≠ iterate f 1 n

theorem opposite_next : good L ∧ good R ∧ L 2 ≠ R 2 := by
  have closed (f : X → X) (P : X → X → Prop) (start : P 0 1)
      (step : ∀ i j, P i j → P (f i) (f j)) (sep : ∀ i j, P i j → i ≠ j) : good f := by
    intro n
    apply sep
    induction n with
    | zero => exact start
    | succ k ih => exact step _ _ ih
  refine ⟨closed L (fun i j => (i = 0 ∧ j = 1) ∨ (i = 1 ∧ j = 2) ∨ (i = 2 ∧ j = 1))
    (by decide) (by decide) (by decide), ?_, by decide⟩
  exact closed R (fun i j => (i = 0 ∧ j = 1) ∨ (i = 1 ∧ j = 2) ∨ (i = 2 ∧ j = 0))
    (by decide) (by decide) (by decide)

/-- On the nonzero triangle every fixed-point-free map is made of
positive turns. If b goes to p, these two exhaust the pair survivors. -/
theorem all (f : X → X) (positive : ∀ i, f i ≠ i) (h : f 1 = 2) :
    good f ↔ f = L ∨ f = R := by
  constructor
  · intro k
    have a : f 0 = 1 := (by decide : ∀ x : X, x ≠ 0 → x ≠ 2 → x = 1)
      (f 0) (positive 0) (fun e => k 1 (e.trans h.symm))
    have cases3 : ∀ i : X, i = 0 ∨ i = 1 ∨ i = 2 := by decide
    rcases cases3 (f 2) with b|b|b
    · right
      funext i
      rcases cases3 i with rfl|rfl|rfl
      · exact a.trans (by decide)
      · exact h.trans (by decide)
      · exact b.trans (by decide)
    · left
      funext i
      rcases cases3 i with rfl|rfl|rfl
      · exact a.trans (by decide)
      · exact h.trans (by decide)
      · exact b.trans (by decide)
    · exact (positive 2 b).elim
  · rintro (rfl|rfl)
    · exact opposite_next.1
    · exact opposite_next.2.1
end ThirdActor
#print axioms ThirdActor.outputs
#print axioms ThirdActor.opposite_next
#print axioms ThirdActor.all
