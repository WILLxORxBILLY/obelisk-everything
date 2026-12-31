import Mark
open OnlyThoseTwo
namespace Star
variable {V : Type} (F : Frame V) (Q h : V → Bool) (z : V)
def shear (x : V) := if h x then F.add x z else x
def change (x : V) := Q x ^^ (!F.B z x && h x)

theorem undo (lin : ∀ x y, h (F.add x y) = (h x ^^ h y)) (hz : h z = false)
    (x : V) : shear F h z (shear F h z x) = x := by
  by_cases p : h x = true
  · simp [shear,p,lin,hz,F.back]
  · simp [shear,p]

theorem action (law : Mark.Polar F Q) (qz : Q z = true) (x : V) :
    Q (shear F h z x) = change F Q h z x := by
  unfold shear change
  cases e : h x
  · simp
  · simp [law x z,qz,F.symm x z]

theorem survive (x : V) :
    change F Q h z x = Q x ↔ (F.B z x = false → h x = false) := by
  unfold change
  cases Q x <;> cases F.B z x <;> cases h x <;> decide

theorem polar (law : Mark.Polar F Q) (lin : ∀ x y, h (F.add x y) = (h x ^^ h y))
    (x y : V) :
    change F Q h z (F.add x y) =
      (change F Q h z x ^^ change F Q h z y ^^
       (F.B x y ^^ (F.B z x && h y) ^^ (F.B z y && h x))) := by
  unfold change
  rw [law x y,lin,F.B_add]
  cases Q x <;> cases Q y <;> cases F.B x y <;> cases F.B z x <;>
    cases F.B z y <;> cases h x <;> cases h y <;> decide

-- Conversely two refinements with the same z-row and equal values on
-- the positive half differ on the silent half by this explicit linear form.
theorem converse (G : Frame V) (P : V → Bool)
    (law : Mark.Polar F Q) (other : Mark.Polar G P)
    (add : ∀ x y, G.add x y = F.add x y)
    (agree : ∀ x, F.B z x = true → P x = Q x)
    (a : V) (hit : F.B z a = true) (x : V) :
    P x = change F Q (fun y => G.B a y ^^ F.B a y) z x := by
  unfold change
  cases u : F.B z x with
  | true => simp [agree x u]
  | false =>
    have b := agree (F.add a x) (by rw [F.B_add,hit,u]; rfl)
    have c := other a x
    rw [add,agree a hit] at c
    rw [c,law a x] at b
    cases e : Q x <;> cases d : P x <;> cases f : G.B a x <;> cases g : F.B a x <;>
      cases j : Q a <;> simp [d,e,f,g,j] at b ⊢

#print axioms undo
#print axioms action
#print axioms survive
#print axioms polar
#print axioms converse
end Star
