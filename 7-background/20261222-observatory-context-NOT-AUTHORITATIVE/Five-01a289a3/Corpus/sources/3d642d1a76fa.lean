import AnyScale

/-! Work with the rational coefficients of the existing two-site
separable algebra. The two exposed legs may be closed by its identity
and the ordinary rational trace. This is a coefficient operation. -/
namespace Duality
open Halfway Junction Resolve
theorem cases4 (i : I) : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 :=
  (by decide : ∀ j : I, j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3) i

def contract (v : PairVec) : PairVec := fun x y =>
  if x = y then v x x + v (halfTurn x) (halfTurn x) else 0
def swap (v : PairVec) : PairVec := fun x y => v y x
def central (v : PairVec) := shift 2 2 v

def zigzag (ev co : Mat) := mul ev co = ident ∧ mul co ev = ident

theorem snakes : zigzag ident ident := units ident

def toggle (x : Fin 2) := x + 1
theorem twoSites (R : Obj) :
    Algebra R parity (fun _ _ => Cross.nil) ∧ Separable parity := by
  have a : Med.Fourth toggle := by unfold Med.Fourth toggle; decide
  have m : act toggle 0 = parity := by
    funext i
    exact (by unfold toggle act parity; decide : ∀ j, act toggle 0 j = parity j) i
  rw [← m]
  exact ⟨movingBlock toggle 0 a (by decide),separable toggle 0 a⟩

def attach (v : PairVec) : Tensor := fun i j k l =>
  if i = l ∧ parity i = parity j ∧ parity k = parity l then v j k else 0
def trace (A : Tensor) : PairVec := fun j k => sum (fun i => A i j k i)

noncomputable def loop (v : PairVec) := trace (Resolve.split parity (product (attach v)))
theorem supported (v : PairVec) (i j k l : I) (e : attach v i j k l ≠ 0) :
    parity i = parity j ∧ parity k = parity l := by
  unfold attach at e
  split at e <;> grind

theorem cap (v : PairVec) (i : I) :
    product (attach v) i i = v i i + v (halfTurn i) (halfTurn i) := by
  rcases cases4 i with e|e|e|e <;> subst i <;>
    simp [Resolve.product,attach,sum,parity,halfTurn,Fin.ofNat] <;> grind

theorem symmetricWeight (i j : I) : weight parity i j = weight parity j i := by
  have size (x : I) : count parity x = 2 := by
    rcases cases4 x with e|e|e|e <;> subst x <;>
      simp [count,sum,indicator,parity,Fin.ofNat] <;> grind
  simp only [weight,size,indicator,eq_comm (a:=parity i)]
  split <;> simp_all

theorem existing : loop = contract := by
  funext v j k
  unfold loop trace contract Resolve.split
  by_cases h : j = k
  · subst k
    simp only [ite_true]
    have m (i : I) : weight parity i j * product (attach v) i i =
        weight parity j i * (v j j + v (halfTurn j) (halfTurn j)) := by
      rw [symmetricWeight i j,cap]
      by_cases g : parity j = parity i
      · rcases (alternatives j i).mp g with e|e
        · rw [e]
        · rw [e,(changes j).2]
          grind
      · simp [weight,indicator,g,Rat.div_def]
    rw [sumCong m,← sumMul,normalized]
    grind
  · simp [h,sum] <;> grind

theorem twice (v : PairVec) (x y : I) :
    contract (contract v) x y = 2 * contract v x y := by
  simp only [contract,(changes x).2,ite_true]
  split <;> grind
end Duality
#print axioms Duality.cases4
#print axioms Duality.snakes
#print axioms Duality.twoSites
#print axioms Duality.supported
#print axioms Duality.cap
#print axioms Duality.symmetricWeight
#print axioms Duality.existing
#print axioms Duality.twice
