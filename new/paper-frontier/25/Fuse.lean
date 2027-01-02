import Std
namespace Fuse
set_option autoImplicit false

-- The allowance of either half is in the final two layers.
theorem endpoints (H a c : Nat) (hp : 0 < H) (order : c ≤ a)
    (near : a ≤ H) (price : a+c ≤ 2*H-1) :
    min H (2*H-1-c) = H ∧ H-1 ≤ min H (2*H-1-a) ∧
    min H (2*H-1-a) ≤ H := by omega

theorem slack (d p m : Nat) (h : d ≤ p+17) (adj : p ≤ m+1) :
    d-1 ≤ m+17 := by omega

-- Silent prefix substitution continues to hold after any suffix.
variable {G : Type} (op : G → G → G)
theorem suffix (assoc : ∀ a b c, op (op a b) c = op a (op b c))
    (y h z u : G) (e : y = op h z) :
    op y u = op h (op z u) := by rw [e,assoc]

-- One completed word, two simultaneous replacements. Each old alternative
-- is the cheaper one preceded by a silent factor. Absorb both at the seam.
theorem seam (rev : G → G) (assoc : ∀ a b c, op (op a b) c = op a (op b c))
    (anti : ∀ a b, rev (op a b) = op (rev b) (rev a))
    (R : G) (cyclic : ∀ x y, op x y = R → op y x = R)
    (P Q p q h k s : G)
    (left : P = op h p) (right : Q = op k q)
    (ok : op (op P (rev Q)) s = R) :
    op (op p (rev q)) (op (rev k) (op s h)) = R := by
  subst P; subst Q
  rw [anti] at ok
  simp only [assoc] at ok
  have r := cyclic h _ ok
  simpa only [assoc] using r

theorem cost (P Q p q h k s closing : Nat)
    (left : p+h ≤ P) (right : q+k ≤ Q) (merged : closing ≤ k+s+h) :
    p+q ≤ P+Q ∧ p+q+closing ≤ P+Q+s := by omega

-- For a silent correction H and common right factor Z, the difference
-- of the two matrix columns is obtained by applying I+ZΓ to the H column.
theorem absent {V : Type} (zero : V) (f : V → V) (pres : f zero = zero)
    (x y : V) (e : y = f x) (h : y ≠ zero) : x ≠ zero := by
  intro hx; exact h (by rw [e,hx,pres])

-- Cost arithmetic only. Both the completed minimum and small-cap exclusion
-- are inputs, so this is not a kernel verification of the group search.
theorem partition (gathered : Nat → Prop) (m : Nat) (odd : m % 2 = 1) (hi : m ≤ 169)
    (schedule : m ≤ 167 → ∃ s, gathered s ∧ 24 ≤ s ∧ s ≤ m)
    (joined : ∀ s, gathered s → s ≤ m → m-s ≤ 143 → 169 ≤ m) :
    m = 169 := by
  by_cases h : m ≤ 167
  · obtain ⟨s,hg,hs,sm⟩ := schedule h
    have := joined s hg sm (by omega)
    omega
  · omega
#print axioms endpoints
#print axioms seam
#print axioms cost
#print axioms partition
end Fuse
