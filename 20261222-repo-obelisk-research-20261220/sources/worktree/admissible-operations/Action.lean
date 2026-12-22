import Transvection
namespace Otherness.Action
open Otherness.Return
variable {V : Type} [AddCommGroup V] [Module F V] {B : LinearMap.BilinForm F V}

theorem transport (alt : B.IsAlt) (q y x : V) :
    turn B q (turn B y x) = turn B (turn B q y) (turn B q x) := by
  conv_rhs => rw [turn, isometry alt]
  simp only [turn,map_add,LinearMap.add_apply,map_smul,LinearMap.smul_apply,
    smul_eq_mul,add_smul,smul_add,mul_smul]
  abel

theorem three (alt : B.IsAlt) {a b : V} (e : B a b = 1) (x : V) :
    turn B a (turn B b (turn B a x)) = turn B (a+b) x := by
  rw [transport alt, involutive alt a x, hit ((Otherness.Return.symm alt b a).trans e),add_comm b a]

theorem contrast (alt : B.IsAlt) {a b : V} (e : B a b = 1) (x : V) :
    turn B a (turn B b (turn B a x)) = x ↔ B x a = B x b := by
  rw [three alt e, fixed, map_add]
  exact sum_zero

#print axioms three
#print axioms contrast
end Otherness.Action

namespace Otherness.Action
variable {D : Type} (f : D → D → D)

-- A list in execution order. The target is the sole writable register.
def run : List D → D → D
  | [], x => x
  | q :: qs, x => run qs (f q x)

theorem stuck (a b : D) (aa : f a a = a) (ba : f b a = a)
    (w : List D) (allowed : ∀ q ∈ w, q = a ∨ q = b) : run f w a = a := by
  induction w with
  | nil => rfl
  | cons q w ih =>
    have t := ih (fun i hi => allowed i (List.mem_cons_of_mem q hi))
    rcases allowed q (by simp) with rfl|rfl <;> simp [run,aa,ba,t]

theorem moved (a b : D) (aa : f a a = a) (w : List D)
    (allowed : ∀ q ∈ w, q = a ∨ q = b) (moves : run f w a ≠ a) :
    f b a ≠ a := fun h => moves (stuck f a b aa h w allowed)

-- The last step of any return uses only these three possible target values.
theorem lastStep (a b c z : D) (ac : a ≠ c) (aa : f a a = a)
    (active : f a c ≠ c) (inside : z = a ∨ z = b ∨ z = c)
    (out : f a z = c) : f a b = c := by
  rcases inside with rfl|rfl|rfl
  · exact (ac (aa.symm.trans out)).elim
  · exact out
  · exact (active out).elim

#print axioms moved
#print axioms lastStep
end Otherness.Action

namespace Otherness.Action
open Otherness.Return
variable {V : Type} [AddCommGroup V] [Module F V] {B : LinearMap.BilinForm F V}

theorem quiet (alt : B.IsAlt) (f : V → V → V)
    (edge : ∀ p q, B p q = 1 → f p q = q+p)
    {a b x : V} (ab : B a b = 1) (ax : B a x = 0) (bx : B b x = 0)
    (inside : f a x = a ∨ f a x = x ∨ f a x = x+a)
    (back : f a (f b (f a x)) = x) : f a x = x := by
  have ba := (Otherness.Return.symm alt b a).trans ab
  have nz := (edge_nonzero alt ab).2.1
  rcases inside with h|h|h
  · rw [h,edge b a ba,edge a (a+b) (by rw [map_add,alt.self_eq_zero,ab,zero_add])] at back
    have e : b = x := by
      calc
        b = a+b+a := by rw [add_comm a b,add_assoc,double,add_zero]
        _ = x := back
    rw [← e,ab] at ax
    exact (one_ne_zero ax).elim
  · exact h
  · rw [h, edge b (x+a) (by rw [map_add,bx,ba,zero_add]),
        edge a (x+a+b) (by rw [map_add,map_add,ax,alt.self_eq_zero,ab,zero_add,zero_add])] at back
    have eq : x+b = x := by
      calc
        x+b = x+b+(a+a) := by rw [double,add_zero]
        _ = x+a+b+a := by abel
        _ = x := back
    exact (nz (add_left_cancel (eq.trans (add_zero x).symm))).elim

#print axioms quiet
end Otherness.Action
