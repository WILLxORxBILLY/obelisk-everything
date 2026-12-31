import Std
/- Abstract rational inner product calculation. P is an orthogonal projector.
   Addition/subtraction is specified through the pairing. No dimension assumption. -/
namespace Energy
set_option autoImplicit false
variable {V : Type}
structure Lawson (B : V → V → Rat) (P U : V → V) (sub : V → V → V) : Prop where
  sym : ∀ x y, B x y = B y x
  pos : ∀ x y, B (sub x y) (sub x y) = 0 ↔ x = y
  minus : ∀ x y z, B (sub x y) z = B x z - B y z
  proj : ∀ x, P (P x) = P x
  adj : ∀ x y, B (P x) y = B x (P y)
  unit : ∀ x y, B (U x) (U y) = B x y

variable {B : V → V → Rat} {P U : V → V} {sub : V → V → V}
def L (P U : V → V) (sub : V → V → V) (x : V) := sub (U (P x)) (P (U (P x)))

theorem gram (h : Lawson B P U sub) (x y : V) :
    B (L P U sub x) (L P U sub y) =
      B (P x) (P y) - B (P (U (P x))) (P (U (P y))) := by
  have ortho (a b : V) : B (sub a (P a)) (P b) = 0 := by
    rw [h.minus,h.adj a (P b), h.proj]
    grind
  unfold L
  rw [h.sym,h.minus, h.sym (P _) _,ortho,h.sym (U _) _,h.minus,h.unit]
  have k : B (P (U (P x))) (P (U (P y))) = B (P (U (P x))) (U (P y)) := by
    rw [← h.adj, h.proj]
  rw [k]
  grind

theorem signedSquare (h : Lawson B P U sub) (undo : ∀ a, U (U a) = a) (x y : V) :
    B (L P U sub x) (L P U sub y) =
      B x (sub (P y) (P (U (P (U (P y)))))) := by
  have adjU (a b : V) : B (U a) b = B a (U b) := by
    rw [← h.unit (U a) b,undo]
  have m (a b : V) : B (P a) (P b) = B a (P b) := by rw [h.adj,h.proj]
  rw [gram h,m,m,adjU,h.adj,h.sym x (sub _ _),h.minus,h.sym (P y),h.sym (P (U _))]

theorem stable (h : Lawson B P U sub) :
    (∀ x, B (L P U sub x) (L P U sub x) = 0) ↔
      ∀ x, P x = x → P (U x) = U x := by
  constructor
  · intro k x e
    have t := (h.pos _ _).mp (k x)
    rwa [e,eq_comm] at t
  · intro k x
    exact (h.pos _ _).mpr (k _ (h.proj x)).symm

end Energy
#print axioms Energy.gram
#print axioms Energy.signedSquare
#print axioms Energy.stable
