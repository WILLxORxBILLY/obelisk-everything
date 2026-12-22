import Reuse
open Physical Physical.Twist ChangeQuestion Return Reuse
namespace Joint
set_option synthInstance.maxSize 4096
abbrev X : P := some 0
abbrev Z : P := some 1
abbrev Y : P := some 2
def f (t : T) := go machine t [0,1]
def g (t : T) := go machine t [0,2,0]
def backF (t : T) := go machine t [1,0]
def shear (t : T) : T := (t.1,add t.2 t.1)
abbrev Law := T → Nat
def left (m : Law) : Law := fun t => m (backF t)
def right (m : Law) : Law := fun t => m (g t)
def independent (a b : P → Nat) : Law := fun t => a t.1 * b t.2

theorem perm : ∀ t, backF (f t) = t ∧ f (backF t) = t ∧ g (g t) = t ∧
    g (f t) = shear t ∧ (f t).1 = (g t).1 := by
  simp only [Prod.forall, Option.forall]; decide +kernel

theorem erase (m : Law) : left m = right m ↔ ∀ t, m t = m (shear t) := by
  constructor
  · intro e t
    have a := congrFun e (f t)
    unfold left right at a
    rwa [(perm t).1,(perm t).2.2.2.1] at a
  · intro e; funext t
    have a := e (backF t)
    rwa [← (perm (backF t)).2.2.2.1,(perm t).2.1] at a

theorem product_eq (a b : P → Nat) :
    left (independent a b) = right (independent a b) ↔
    ∀ p, 0 < a p → ∀ h, b h = b (add h p) := by
  rw [erase]
  constructor
  · exact fun e p hp h => Nat.eq_of_mul_eq_mul_left hp (e (p,h))
  · rintro e ⟨p,h⟩
    by_cases w : a p = 0
    · simp [independent,shear,w]
    · simp [independent,shear,e p (Nat.pos_of_ne_zero w) h]

theorem span : ∀ (i j : Q), i ≠ j → ∀ u v : P,
    v = u ∨ v = add u (some i) ∨ v = add u (some j) ∨ v = add (add u (some i)) (some j) := by
  simp only [Option.forall]; decide +kernel

theorem necessity (a b : P → Nat) (i j : Q) (ne : i ≠ j)
    (p : 0 < a (some i)) (q : 0 < a (some j)) :
    left (independent a b) = right (independent a b) ↔ ∀ u v, b u = b v := by
  rw [product_eq]
  constructor
  · intro e u v
    rcases span i j ne u v with rfl|rfl|rfl|rfl
    · rfl
    · exact e _ p _
    · exact e _ q _
    · exact (e _ p _).trans (e _ q _)
  · exact fun e _ _ _ => e _ _

def marginal (m : Law) (h : P) := m (none,h) + m (X,h) + m (Z,h) + m (Y,h)
def first (m : Law) (p : P) := m (p,none) + m (p,X) + m (p,Z) + m (p,Y)
theorem same_first (m : Law) : first (left m) = first (right m) := by
  funext p
  have test : ∀ a : P, first (left m) a = first (right m) a := by
    simp only [Option.forall,Fin.forall_fin_succ]
    all_goals simp [first,left,right,backF,g,go,machine,N,ChangeQuestion.Sharp.native,
      ChangeQuestion.Sharp.read,ChangeQuestion.Sharp.third,X,Z,Y] <;> omega
  exact test p

theorem identical_states {A B C : Type} (r : A → B → C) {a a' b b'}
    (h : a = a') (k : b = b') : r a b = r a' b' := by rw [h,k]
end Joint
#print axioms Joint.perm
#print axioms Joint.erase
#print axioms Joint.product_eq
#print axioms Joint.necessity
#print axioms Joint.same_first
#print axioms Joint.identical_states
