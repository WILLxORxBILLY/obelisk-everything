import Std
set_option autoImplicit false
namespace Whole
variable {V P : Type}

-- A quiet probe which is disturbed by a proposed intermediate value.
-- Only separation and closure of the probe family under other are used.
theorem fresh (D : P → V → Bool)
    (sep : ∀ x y : V, x ≠ y → ∃ p, D p x ≠ D p y)
    (fuse : ∀ p q, ∃ r, ∀ x, D r x = (D p x ^^ D q x))
    {x y z : V} (hx : z ≠ x) (hy : z ≠ y) :
    ∃ p, D p x = D p y ∧ D p z ≠ D p x := by
  obtain ⟨p,hp⟩ := sep z x hx
  obtain ⟨q,hq⟩ := sep z y hy
  by_cases ax : D p x = D p y
  · exact ⟨p,ax,hp⟩
  by_cases ay : D q x = D q y
  · exact ⟨q,ay,ay.symm ▸ hq⟩
  obtain ⟨r,hr⟩ := fuse p q
  refine ⟨r, ?_⟩
  simp only [hr]
  revert hp hq ax ay
  generalize D p x = a
  generalize D p y = b
  generalize D q x = c
  generalize D q y = d
  generalize D p z = e
  generalize D q z = f
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> decide

def Below (D : P → V → Bool) (h g : V → V) :=
  ∀ x p, D p x = D p (g x) → D p x = D p (h x)

theorem exactChoice (D : P → V → Bool)
    (sep : ∀ x y : V, x ≠ y → ∃ p, D p x ≠ D p y)
    (fuse : ∀ p q, ∃ r, ∀ x, D r x = (D p x ^^ D q x))
    (h g : V → V) :
    Below D h g ↔ ∀ x, h x = x ∨ h x = g x := by
  constructor
  · intro F x
    by_cases u : h x = x
    · exact Or.inl u
    by_cases v : h x = g x
    · exact Or.inr v
    obtain ⟨p,hp,hz⟩ := fresh D sep fuse u v
    exact False.elim (hz (F x p hp).symm)
  · intro c x p h0
    rcases c x with s|s <;> simp [s,h0]

-- The choice cannot vary on moved inputs for additive maps.
theorem linearRigid (add : V → V → V)
    (lc : ∀ a b c, add a b = add a c → b = c)
    (rc : ∀ a b c, add b a = add c a → b = c)
    (h g : V → V)
    (ah : ∀ x y, h (add x y) = add (h x) (h y))
    (ag : ∀ x y, g (add x y) = add (g x) (g y))
    (c : ∀ x, h x = x ∨ h x = g x) :
    h = id ∨ h = g := by
  classical
  by_cases s : ∀ x, h x = x
  · exact .inl (funext s)
  obtain ⟨x,hx⟩ := Classical.not_forall.mp s
  have k := (c x).resolve_left hx
  right
  funext y
  rcases c y with o|o
  · rcases c (add x y) with z|z
    · rw [ah,o] at z
      exact (hx (rc y _ _ z)).elim
    · rw [ah,ag,k] at z
      exact lc (g x) _ _ z
  · exact o

-- Exactly the unions of whole cycles are reversible.
theorem cycle (g h : V → V)
    (s : ∀ y, ∃ x, g x = y) (i : ∀ x y, g x = g y → x = y)
    (c : ∀ x, h x = x ∨ h x = g x) :
    ((∀ y, ∃ x, h x = y) ∧ (∀ x y, h x = h y → x = y)) ↔
    ∀ x, (h x = x ↔ h (g x) = g x) := by
  constructor
  · rintro ⟨sh,ih⟩ x
    constructor
    · intro t
      obtain ⟨z,r⟩ := sh (g x)
      rcases c z with f|f
      · rw [← r,f]
        exact f
      · have e := i z x (f.symm.trans r)
        subst z
        rw [← r,t]
        exact t
    · intro t
      rcases c x with f|f
      · exact f
      · have e := ih x (g x) (f.trans t.symm)
        exact f.trans e.symm
  · intro v
    constructor
    · intro y
      obtain ⟨x,rfl⟩ := s y
      by_cases m : h x = x
      · exact ⟨g x,(v x).mp m⟩
      · exact ⟨x,(c x).resolve_left m⟩
    · intro x y eq
      rcases c x with a|a <;> rcases c y with b|b
      · exact a.symm.trans (eq.trans b)
      · have u := a.symm.trans (eq.trans b)
        have m := (v y).mpr (by rw [← u];exact a)
        exact a.symm.trans (eq.trans m)
      · have u := b.symm.trans (eq.symm.trans a)
        have m := (v x).mpr (by rw [← u];exact b)
        exact m.symm.trans (eq.trans b)
      · exact i x y (a.symm.trans (eq.trans b))

-- A transvection controlled by an arbitrary mask. No assumption of linearity of the mask.
theorem cross (B : V → V → Bool) (a : V) (S : V → V)
    (alt : B a a = false) (sym : ∀ x, B x a = B a x)
    (left : ∀ x y, B (S x) y = (B x y ^^ B a y))
    (right : ∀ x y, B x (S y) = (B x y ^^ B x a))
    (f : V → Bool) (x y : V) :
    (B (if f x then S x else x) (if f y then S y else y) ^^ B x y) =
    ((f x && B a y) ^^ (f y && B a x)) := by
  cases hx : f x <;> cases hy : f y <;>
    simp only [Bool.false_eq_true, ite_false, ite_true, left, right, alt, sym]
  all_goals generalize B x y = b
  all_goals generalize B a x = c
  all_goals generalize B a y = d
  all_goals cases b <;> cases c <;> cases d <;> decide

theorem uniqueUpToFlip (p f h : V → Bool)
    (nonempty : ∃ x, p x = true)
    (e : ∀ x y, ((f x && p y) ^^ (f y && p x)) =
                   ((h x && p y) ^^ (h y && p x))) :
    ∃ bit : Bool, ∀ x, h x = (f x ^^ (bit && p x)) := by
  obtain ⟨z,hz⟩ := nonempty
  refine ⟨h z ^^ f z, fun x => ?_⟩
  have r := e x z
  rw [hz] at r
  revert r
  generalize h z = a
  generalize f z = b
  generalize p x = c
  generalize f x = d
  generalize h x = k
  cases a <;> cases b <;> cases c <;> cases d <;> cases k <;> decide

theorem detour (B : V → V → Bool) (a u v w : V)
    (h : ∀ x, B a x = (B u x ^^ B v x)) (s : B u u = false)
    (t : B v v = false) (uv : B u v = true) (vu : B v u = true)
    (uw : B u w = true) (vw : B v w = true) :
    B a u = true ∧ B a v = true ∧ B a w = false := by
  simp [h,s,t,uv,vu,uw,vw]

theorem universalFactor (mul : V → V → V) (inv : V → V)
    (law : ∀ x y, mul (mul y (inv x)) x = y) (x y : V) :
    ∃ z, mul z x = y := ⟨_,law x y⟩

#print axioms fresh
#print axioms exactChoice
#print axioms linearRigid
#print axioms cycle
#print axioms cross
#print axioms uniqueUpToFlip
#print axioms detour
#print axioms universalFactor
end Whole
