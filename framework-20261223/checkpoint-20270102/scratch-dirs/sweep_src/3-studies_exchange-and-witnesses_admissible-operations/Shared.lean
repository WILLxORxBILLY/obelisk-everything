import Std
namespace Shared
variable {D : Type}

def Same (u v x y : D) : Prop :=
  (u = x ∧ v = y) ∨ (u = y ∧ v = x)

theorem dichotomy (a b c u v : D) (g : D → D)
    (ab : a ≠ b) (ha : g a = b) (hb : g b = a) (hc : g c = c)
    (hu : u = a ∨ u = b ∨ u = c)
    (hv : v = a ∨ v = b ∨ v = c)
    (inv : Same (g u) (g v) u v) :
    Same u v a b ∨ (u = c ∧ v = c) := by
  unfold Same at *
  grind

theorem tooMany (u v : D) (g h : D → D)
    (gi : Same (g u) (g v) u v) (hi : Same (h u) (h v) u v)
    (gu : g u ≠ u) (hu : h u ≠ u) : g u = h u := by
  unfold Same at *
  grind

theorem contrast {P : Type} (r : D → P → Bool) (a b : D) :
    (fun p => r a p != r b p) = (fun p => r b p != r a p) := by
  funext p
  cases r a p <;> cases r b p <;> rfl

#print axioms dichotomy
#print axioms tooMany
#print axioms contrast
end Shared
