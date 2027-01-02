import Obelisk
namespace Pencil
variable {X Y : Type} [Zero X] [Zero Y]

def PlusOne (f : X → Y) := ∃ g : X → Bool, ∃ d : Y → Bool → X,
  ∀ x, d (f x) (g x) = x

theorem noPair (f : X → Y) (h : PlusOne f) (hf : f 0 = 0)
    (x y : X) (hx : x ≠ 0) (hy : y ≠ 0) (ne : x ≠ y)
    (u : f x = 0) (v : f y = 0) : False := by
  obtain ⟨g,d,hg⟩ := h
  have a := hg 0
  have b := hg x
  have c := hg y
  rw [hf] at a
  rw [u] at b
  rw [v] at c
  cases z : g 0 <;> cases j : g x <;> cases k : g y <;>
    rw [z] at a <;> rw [j] at b <;> rw [k] at c <;> first
      | exact hx (b.symm.trans a)
      | exact hy (c.symm.trans a)
      | exact ne (b.symm.trans c)

theorem obstruction (f g t : X → Y)
    (hf : PlusOne f) (hg : PlusOne g) (ht : PlusOne t)
    (zf : f 0 = 0) (zg : g 0 = 0) (zt : t 0 = 0)
    (x y : X) (hx : x ≠ 0) (hy : y ≠ 0) (ne : x ≠ y)
    (a b : Bool)
    (p : a = false → f x = 0 ∧ f y = 0)
    (q : b = false → g x = 0 ∧ g y = 0)
    (r : a = b → t x = 0 ∧ t y = 0) : False := by
  by_cases u : a = false
  · exact noPair f hf zf x y hx hy ne (p u).1 (p u).2
  by_cases v : b = false
  · exact noPair g hg zg x y hx hy ne (q v).1 (q v).2
  have e : a = b := by cases a <;> cases b <;> simp_all
  exact noPair t ht zt x y hx hy ne (r e).1 (r e).2

theorem inhabited : PlusOne (fun _ : Bool => (0 : Nat)) :=
  ⟨id,fun _ b => b,fun _ => rfl⟩
#print axioms noPair
#print axioms obstruction
#print axioms inhabited
end Pencil
