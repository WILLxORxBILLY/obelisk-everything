import Obelisk.Recovery
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Int

namespace Directions
namespace Positive
open Finset
set_option maxHeartbeats 3000000
variable {X I J : Type} [Fintype X] [Fintype I] [Fintype J]

def dot (g : X → I → Int) (x y : X) := ∑ i, g x i * g y i

theorem eval_pair (g : X → I → Int) (p : X → J → Int) (x y : X) :
    (∑ z, dot g x z * dot p y z) =
    ∑ i, ∑ j, (g x i * p y j) * (∑ z, g z i * p z j) := by
  unfold dot
  simp only [sum_mul]
  simp only [mul_sum]
  rw [sum_comm]
  apply sum_congr rfl
  intro i _
  rw [sum_comm]
  apply sum_congr rfl
  intro j _
  apply sum_congr rfl
  intro z _
  ac_rfl

theorem energy (g : X → I → Int) (p : X → J → Int) :
    (∑ x, ∑ z, dot g x z * dot p x z) =
      ∑ i, ∑ j, (∑ x, g x i * p x j) * (∑ x, g x i * p x j) := by
  simp only [eval_pair]
  rw [sum_comm]
  apply sum_congr rfl
  intro i _
  rw [sum_comm]
  apply sum_congr rfl
  intro j _
  rw [sum_mul]

theorem zero_energy (g : X → I → Int) (p : X → J → Int)
    (h : (∑ x, ∑ z, dot g x z * dot p x z) = 0) (x y : X) :
    (∑ z, dot g x z * dot p y z) = 0 := by
  let q := fun i j => ∑ z, g z i * p z j
  have sq (i : I) (j : J) : 0 ≤ q i j * q i j := by
    by_cases a : 0 ≤ q i j
    · exact Int.mul_nonneg a a
    · have b : 0 ≤ -q i j := by omega
      simpa using Int.mul_nonneg b b
  rw [energy] at h
  have e (i : I) (j : J) : q i j = 0 := by
    have a := (sum_eq_zero_iff_of_nonneg
      (fun i _ => sum_nonneg (fun j _ => sq i j))).mp h i (mem_univ _)
    have b := (sum_eq_zero_iff_of_nonneg (fun j _ => sq i j)).mp a j (mem_univ _)
    exact (Int.mul_eq_zero.mp b).elim id id
  rw [eval_pair]
  apply sum_eq_zero
  intro i _
  apply sum_eq_zero
  intro j _
  exact congrArg ((g x i * p y j) * ·) (e i j) |>.trans (mul_zero _)

structure Certificate (X I J : Type) [Fintype X] [Fintype I] [Fintype J] where
  adj : X → X → Prop
  sym : ∀ {x y}, adj x y → adj y x
  loop : ∀ x, ¬ adj x x
  g : X → I → Int
  p : X → J → Int
  diag : Int
  edge : Int
  far : Int
  gap : edge < far
  norm : ∀ x, dot p x x = diag
  hit : ∀ x y, adj x y → dot p x y = edge
  miss : ∀ x y, x ≠ y → ¬ adj x y → dot p x y = far
  weight : ∀ x y, adj x y → 0 < dot g x y
  sparse : ∀ x y, x ≠ y → ¬ adj x y → dot g x y = 0
  tight : (∑ x, ∑ z, dot g x z * dot p x z) = 0

variable (G : Certificate X I J)
def silent (x y : X) := x ≠ y ∧ ¬ G.adj x y
def Keeps (f : X → X) := ∀ x y, G.adj x y → G.adj (f x) (f y)
def faithful (f : X → X) := ∀ x y, silent G x y → silent G (f x) (f y)
def coloring (f : X → X) := ∀ x y, f x ≠ f y → G.adj (f x) (f y)

theorem reverse {x y : X} (e : silent G x y) : silent G y x :=
  ⟨e.1.symm, fun h => e.2 (G.sym h)⟩

theorem pullback (f : X → X) (hf : Keeps G f) (x y : X) :
    (∑ z, dot G.g x z * dot G.p (f y) (f z)) = 0 := by
  apply zero_energy G.g (fun z => G.p (f z))
  rw [← G.tight]
  apply sum_congr rfl
  intro a _
  apply sum_congr rfl
  intro b _
  change dot G.g a b * dot G.p (f a) (f b) = _
  by_cases e : a = b
  · subst b; rw [G.norm,G.norm]
  by_cases k : G.adj a b
  · rw [G.hit _ _ (hf _ _ k),G.hit _ _ k]
  · rw [G.sparse _ _ e k,zero_mul,zero_mul]

theorem spread (f : X → X) (hf : Keeps G f) (x y z : X)
    (a : silent G y x) (b : silent G (f y) (f x))
    (c : G.adj x z) (d : silent G y z) : silent G (f y) (f z) := by
  have ne (w : X) (u : G.adj x w) : f y ≠ f w := by
    intro e
    have l := hf x w u
    rw [← e] at l
    exact b.2 (G.sym l)
  let D := fun w => dot G.g x w * dot G.p y w - dot G.g x w * dot G.p (f y) (f w)
  have nn (w : X) : 0 ≤ D w := by
    unfold D
    by_cases e : x = w
    · subst w; rw [G.miss _ _ a.1 a.2,G.miss _ _ b.1 b.2,sub_self]
    by_cases k : G.adj x w
    · by_cases l : G.adj y w
      · rw [G.hit _ _ l,G.hit _ _ (hf _ _ l),sub_self]
      have m : y ≠ w := by rintro rfl;exact a.2 (G.sym k)
      rw [G.miss _ _ m l,← mul_sub]
      apply Int.mul_nonneg (Int.le_of_lt (G.weight _ _ k))
      by_cases p : G.adj (f y) (f w)
      · rw [G.hit _ _ p];exact Int.sub_nonneg_of_le (Int.le_of_lt G.gap)
      · rw [G.miss _ _ (ne w k) p,sub_self]
    · rw [G.sparse _ _ e k,zero_mul,zero_mul,sub_self]
  have tot : (∑ w, D w) = 0 := by
    unfold D
    rw [sum_sub_distrib,pullback G f hf,zero_energy G.g G.p G.tight,sub_self]
  have zero := (sum_eq_zero_iff_of_nonneg (fun w _ => nn w)).mp tot z (mem_univ _)
  refine ⟨ne z c,fun t => ?_⟩
  unfold D at zero
  rw [G.miss _ _ d.1 d.2,G.hit _ _ t,← mul_sub] at zero
  exact (Int.ne_of_gt (Int.mul_pos (G.weight _ _ c) (Int.sub_pos_of_lt G.gap))) zero

def localPaths := ∀ y x z, silent G y x → silent G y z →
  x = z ∨ G.adj x z ∨ ∃ u, silent G y u ∧ G.adj x u ∧ G.adj u z
def globalPaths := ∀ x y, x = y ∨ silent G x y ∨ ∃ u, silent G x u ∧ silent G u y

theorem row (f : X → X) (hf : Keeps G f) (h : localPaths G)
    (y x : X) (a : silent G y x) (b : silent G (f y) (f x)) :
    ∀ z, silent G y z → silent G (f y) (f z) := by
  intro z d
  rcases h y x z a d with e|e|⟨u,v,k,l⟩
  · rwa [← e]
  · exact spread G f hf x y z a b e d
  · exact spread G f hf u y z v (spread G f hf x y u a b k v) l d

theorem dichotomy (f : X → X) (hf : Keeps G f)
    (h : localPaths G) (p : globalPaths G) :
    faithful G f ∨ coloring G f := by
  by_cases existsGood : ∃ y x, silent G y x ∧ silent G (f y) (f x)
  · left
    obtain ⟨y,x,a,b⟩ := existsGood
    have nextRow (i j : X) (r : ∀ z, silent G i z → silent G (f i) (f z))
        (e : silent G i j) := row G f hf h j i (reverse G e) (reverse G (r j e))
    have seed := row G f hf h y x a b
    intro i
    rcases p y i with u|u|⟨z,e,k⟩
    · subst i; exact seed
    · exact nextRow y i seed u
    · exact nextRow z i (nextRow y z seed e) k
  · right
    intro x y ne
    apply Classical.byContradiction
    intro bad
    exact existsGood ⟨x,y,⟨fun e => ne (congrArg f e),fun t => bad (hf x y t)⟩,ne,bad⟩

theorem one_silent_repair (f : X → X) (hf : Keeps G f)
    (h : localPaths G) (p : globalPaths G) (x y : X) (a : silent G (f x) (f y)) :
    ∃ d : {u // ∃ v, f v = u} → X, ∀ v, d ⟨f v,v,rfl⟩ = id v := by
  rw [Obelisk.recovery_iff_constant_on_fibres f id]
  rcases dichotomy G f hf h p with t|t
  · intro u v e
    by_cases q : u = v
    · exact q
    by_cases k : G.adj u v
    · have z := hf u v k
      rw [e] at z
      exact (G.loop _ z).elim
    exact ((t u v ⟨q,k⟩).1 e).elim
  · exact (a.2 (t x y a.1)).elim

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms eval_pair
#print axioms energy
#print axioms zero_energy
#print axioms reverse
#print axioms pullback
#print axioms spread
#print axioms row
#print axioms dichotomy
#print axioms one_silent_repair
end Positive
end Directions
