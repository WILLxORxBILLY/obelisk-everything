import Occurrence
open Origin Occurrence
namespace Forced
variable {V : Type} (M : Rows V)

def total : List V → V
  | [] => M.z
  | a::t => M.add a (total t)

def bit : List V → Bool
  | [] => false
  | a::t => (true ^^ M.B a (total M t)) ^^ bit t

theorem displacement (w : List V) (x : V) (h : Runs M x w) :
    total M w = M.add x (run M x w) := by
  induction w generalizing x with
  | nil =>
    exact ((Motion.cancel M x x).mpr rfl).symm
  | cons a t ih =>
    obtain ⟨hx, ht⟩ := (show M.B x a = true ∧ Runs M (turn M a x) t from h)
    apply M.sep
    intro z
    rw [total, ih _ ht, run, M.lin, M.lin, M.lin]
    have eq : turn M a x = M.add x a := by simp [turn,hx]
    rw [eq, M.lin]
    generalize M.B (run M (M.add x a) t) z = u
    cases M.B x z <;> cases M.B a z <;> cases u <;> decide

theorem endpoint (w : List V) (x : V) (h : Runs M x w) :
    bit M w = M.B x (run M x w) := by
  induction w generalizing x with
  | nil => simp [bit,run,M.alt]
  | cons a t ih =>
    obtain ⟨hx, ht⟩ := (show M.B x a = true ∧ Runs M (turn M a x) t from h)
    have eq : turn M a x = M.add x a := by simp [turn,hx]
    rw [bit, ih _ ht, displacement M t _ ht,run,eq,right,right,M.lin,M.sym a x,hx,M.alt]
    generalize M.B a (run M (M.add x a) t) = u
    generalize M.B x (run M (M.add x a) t) = v
    cases u <;> cases v <;> decide

def tally (f : V → Bool) : List V → Bool
  | [] => false
  | a::t => f a ^^ tally f t

theorem telescopes (f : V → Bool) (line : ∀ a b, M.B a b = true →
    f (M.add a b) = (f a ^^ f b)) (w : List V) (x : V) (h : Runs M x w) :
    tally f w = (f x ^^ f (run M x w)) := by
  induction w generalizing x with
  | nil => simp [tally,run]
  | cons a t ih =>
    obtain ⟨hx, ht⟩ := (show M.B x a = true ∧ Runs M (turn M a x) t from h)
    have eq : turn M a x = M.add x a := by simp [turn,hx]
    rw [tally,ih _ ht,run,eq,line x a hx]
    generalize f (run M (M.add x a) t) = u
    cases f x <;> cases f a <;> cases u <;> decide

-- Silent actors are exactly those preserving this distinction everywhere.
def QuietFor (f : V → Bool) (a : V) := ∀ x, f (turn M a x) = f x

theorem conjugate (x a q : V) (hit : M.B q a = true) :
    turn M a (turn M (M.add q a) (turn M a x)) = turn M q x := by
  have qa : turn M a q = M.add q a := by simp [turn,hit]
  rw [← qa]
  have act (u v : V) : turn M (turn M a u) (turn M a v) = turn M a (turn M u v) := by
    have g := preserves M a v u
    unfold turn at g ⊢
    rw [g]
    cases hv : M.B v u
    · simp
    · apply M.sep
      intro z
      simp only [ite_true, M.lin]
      cases M.B u a <;> cases M.B v a <;> simp [M.lin] <;>
        cases M.B u z <;> cases M.B v z <;> cases M.B a z <;> decide
  rw [act,double_turn]

theorem forced_neighbour (f : V → Bool) (q a : V) (hq : ¬ QuietFor M f q)
    (h : M.B q a = true) : ¬ QuietFor M f a ∨ ¬ QuietFor M f (M.add q a) := by
  by_cases ha : QuietFor M f a
  · right
    intro hb
    apply hq
    intro x
    rw [← conjugate M x a q h, ha, hb, ha]
  · exact Or.inl ha

#print axioms displacement
#print axioms endpoint
#print axioms telescopes
#print axioms forced_neighbour
end Forced
