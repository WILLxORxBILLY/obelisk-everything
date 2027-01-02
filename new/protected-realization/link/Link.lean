import Std

namespace Link

def l (v w t : Bool) := t ^^ (v && w)
def r (u v w : Bool) := u ^^ (v && w)
def s (v : Bool) : Int := if v then -1 else 1
def bit (v : Bool) : Int := if v then 1 else 0

theorem angle (v w : Bool) :
    s v + 2 * bit v * s w = 1 - 4 * bit (v && w) := by
  cases v <;> cases w <;> decide

theorem frame (u v w t : Bool) :
    (l v w t ^^ r u v w) = (u ^^ t) := by
  cases u <;> cases v <;> cases w <;> cases t <;> decide

theorem alice_message (u w u' w' : Bool)
    (h : ∀ v, r u v w = r u' v w') : u = u' ∧ w = w' := by
  have h0 := h false
  have h1 := h true
  cases u <;> cases u' <;> cases w <;> cases w' <;> simp_all [r]
theorem bob_message (v t v' t' : Bool)
    (h : ∀ w, l v w t = l v' w t') : v = v' ∧ t = t' := by
  have h0 := h false
  have h1 := h true
  cases v <;> cases v' <;> cases t <;> cases t' <;> simp_all [l]

-- After matrix factorization, a change of Alice's exponent along a row
-- forces Bob's exponent to be constant down the first column.
theorem impossible {I J : Type} (a b : I → J → Bool) (i : I)
    (row : ∀ x, ∃ j k, a x j ≠ a x k)
    (col : ∀ j, ∃ x y, b x j ≠ b y j)
    (rectangle : ∀ x j k, a x j ≠ a x k → ∀ y, b x j = b y j) : False := by
  obtain ⟨j,k,h⟩ := row i
  obtain ⟨x,y,g⟩ := col j
  exact g ((rectangle i j k h x).symm.trans (rectangle i j k h y))

theorem resources : 2 * 2048 = 4096 ∧ 4 * 2048 = 8192 ∧
    8 * 2048 = 16384 ∧ 16 * 256 = 4096 := by decide
end Link
#print axioms Link.angle
#print axioms Link.frame
#print axioms Link.alice_message
#print axioms Link.bob_message
#print axioms Link.impossible
#print axioms Link.resources
