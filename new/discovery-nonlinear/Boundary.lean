import Std
namespace Boundary

def Covered {X R T : Type} (read : X → R) (target : X → T) :=
  ∀ x y, read x = read y → target x = target y

theorem lower {X R T C : Type} (r : X → R) (t : X → T) (c : X → C)
    (h : Covered (fun x => (r x,c x)) t)
    (x y : X) (same : r x = r y) (diff : t x ≠ t y) : c x ≠ c y := by
  intro e
  exact diff (h x y (Prod.ext same e))

theorem upper {X R T C : Type} (r : X → R) (t : X → T) (c : X → C)
    (decode : R → C → T) (h : ∀ x, decode (r x) (c x) = t x) :
    Covered (fun x => (r x,c x)) t := by
  intro x y e
  have a : r x = r y := congrArg Prod.fst e
  have b : c x = c y := congrArg Prod.snd e
  rw [← h x, ← h y, a, b]

theorem mux (b x y : Bool) :
    (x ^^ (b && (x ^^ y))) = if b then y else x := by
  cases b <;> cases x <;> cases y <;> rfl

theorem noPlane {V : Type} (add : V → V → V) (good kernel : V → Prop)
    (closed : ∀ x y, x ≠ y → kernel x → kernel y → kernel (add x y))
    (safe : ∀ x, kernel x → good x)
    (empty : ∀ x y, good x → good y → ¬ good (add x y))
    (x y : V) (ne : x ≠ y) (hx : kernel x) (hy : kernel y) : False :=
  empty x y (safe x hx) (safe y hy) (safe _ (closed x y ne hx hy))
end Boundary
#print axioms Boundary.lower
#print axioms Boundary.upper
#print axioms Boundary.mux
#print axioms Boundary.noPlane
