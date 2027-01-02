import Partner
import Closure

/-!
The old port law already intertwines an operation on answers with squaring
of permutations. Only existence of the preimages is left to supply.
-/
namespace Obelisk.Recursion
open Obelisk.One Function
noncomputable section
variable {P : Type} {H : Op P} {i o e : P}
variable (h : Axiom H) (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e)
local notation "j" => J H i o e

def mirror (H : Op P) (i o e x : P) := s H x (J H i o e x)
def step (H : Op P) (i o e x : P) := mirror H i o e x ∘ mirror H i o e o

local notation "m" => mirror H i o e
local notation "T" => step H i o e
local notation "E" => Line.reply (s H) i o e

include h io ie oe

theorem start : T e = j := by
  obtain ⟨_,jo,je,_⟩ := h.original io ie oe
  funext z
  change s H e (j e) (s H o (j o) z) = j z
  have k := (axiom_iff H).mp h
  rw [jo,je,k.sym o i]
  exact (h.commute i o e z).symm

theorem acts (x : P) : T x o = E x := by
  have k := (axiom_iff H).mp h
  have fixed : m o o = o := k.anchor (of_triple io ie oe) o (j o) (h.no_fixed io ie oe o).symm
  change m x (m o o) = m x o
  rw [fixed]

theorem doubling (x : P) : T x ∘ T x = T (E x) := by
  have k := (axiom_iff H).mp h
  have c : j (m x o) = m x (j o) :=
    (h.incident io ie oe (h.no_fixed io ie oe x).symm).mpr rfl o
  funext z
  change s H x (j x) (s H o (j o) (s H x (j x) (m o z))) =
    s H (m x o) (j (m x o)) (m o z)
  rw [k.carry x (j x) o (j o), k.twice, c]
  rfl

/-- One port-language rule. The fixed query o gets the same answer for
a pair with fixed first anchor i as for some pair of partners. -/
theorem replay_iff :
    (∀ x, ∃ y, s H i x o = E y) ↔ Surjective E := by
  constructor
  · intro replay v
    by_cases eq : v = i
    · subst v
      exact ⟨e,(acts h io ie oe e).symm.trans
        ((congrFun (start h io ie oe) o).trans (h.original io ie oe).2.1)⟩
    · let L := ((axiom_iff H).mp h).exchange (of_triple io ie oe)
      obtain ⟨x,⟨_,hit⟩,_⟩ := L.center io.symm eq
      obtain ⟨y,hy⟩ := replay x
      exact ⟨y,hy.symm.trans hit⟩
  · intro full x
    obtain ⟨y,hy⟩ := full (s H i x o)
    exact ⟨y,hy.symm⟩

theorem faithful (x y : P) (eq : T x = T y) : x = y ∨ x = j y := by
  have mx : m x = m y := by
    funext z
    have q : m x (m o (m o z)) = m y (m o (m o z)) := congrFun eq (m o z)
    have inv : m o (m o z) = z := ((axiom_iff H).mp h).twice _ _ _
    rwa [inv] at q
  let L := ((axiom_iff H).mp h).exchange (of_triple io ie oe)
  apply (L.fixed y (j y) (h.no_fixed io ie oe y).symm x).mp
  change m y x = x
  rw [← mx]
  exact (L.fixed x (j x) (h.no_fixed io ie oe x).symm x).mpr (.inl rfl)

/-- Any chain of preimages gives a chain of reversible actions. -/
theorem from_chain {u : ℕ → P} (h0 : u 0 = e) (hs : ∀ n, E (u (n+1)) = u n) :
    let R := fun n => T (u n)
    R 0 = j ∧ (∀ n, R (n+1) ∘ R (n+1) = R n ∧ R (n+1) o = u n) ∧
    ∀ n, (R n)^[2^n] = j ∧ (R n)^[2^(n+1)] = id ∧ (R n)^[2^n] ≠ id := by
  let R := fun n => T (u n)
  have initial : R 0 = j := by rw [show R 0 = T (u 0) from rfl,h0,start h io ie oe]
  have nxt (n : ℕ) : R (n+1) ∘ R (n+1) = R n ∧ R (n+1) o = u n := by
    unfold R
    rw [doubling h io ie oe,acts h io ie oe,hs]
    exact ⟨rfl,rfl⟩
  have it (n : ℕ) : (R n)^[2^n] = j := by
    induction n with
    | zero => simpa using initial
    | succ n ih =>
      have eq : (R (n+1))^[2] = R n := by
        simpa only [iterate_succ,iterate_zero,id_comp] using (nxt n).1
      rw [pow_succ',iterate_mul,eq,ih]
  refine ⟨initial,nxt,fun n => ⟨it n,?_,?_⟩⟩
  · change (R n)^[2^(n+1)] = id
    rw [pow_succ,iterate_mul,it n]
    exact funext (h.square i o e)
  · change (R n)^[2^n] ≠ id
    rw [it n]
    exact fun eq => h.no_fixed io ie oe o (congrFun eq o)

theorem tower (full : Surjective E) :
    ∃ R : ℕ → P → P, R 0 = j ∧ R 1 o = e ∧
      (∀ n, R (n+1) ∘ R (n+1) = R n) ∧
      ∀ n, (R n)^[2^n] = j ∧ (R n)^[2^(n+1)] = id ∧ (R n)^[2^n] ≠ id := by
  let u : ℕ → P := Nat.rec e (fun _ p => Classical.choose (full p))
  have hs : ∀ n, E (u (n+1)) = u n := fun n => Classical.choose_spec (full (u n))
  obtain ⟨init,nxt,it⟩ := from_chain h io ie oe (u:=u) rfl hs
  exact ⟨fun n => T (u n),init,(nxt 0).2,fun n => (nxt n).1,it⟩

end
end Obelisk.Recursion
#print axioms Obelisk.Recursion.start
#print axioms Obelisk.Recursion.acts
#print axioms Obelisk.Recursion.doubling
#print axioms Obelisk.Recursion.replay_iff
#print axioms Obelisk.Recursion.faithful
#print axioms Obelisk.Recursion.from_chain
#print axioms Obelisk.Recursion.tower
