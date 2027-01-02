import Std
namespace Overlap

-- Dependency x has a source coefficient x_s and a destination coefficient x_t.
-- wt includes r unaffected positions. No uniqueness of the dependency needed.
theorem fixed_arity (x y : Bool) (r : Nat) :
  r + (x ^^ y).toNat = r + x.toNat ↔ y = false := by
  simp only [Nat.add_left_cancel_iff]
  cases x <;> cases y <;> decide

theorem roster {I : Type} (a b : I → Bool) (r : I → Nat) :
  (∀ i, r i + (a i ^^ b i).toNat = r i + (a i).toNat) ↔ ∀ i, b i = false := by
  simp only [fixed_arity]

-- Two active, mutually silent actors. The four grades return and stay hot.
def toggle (v a : Bool) := v ^^ a
theorem silent (h g : Bool) (z : Bool) (s : z = false) :
    toggle h z = h ∧ toggle g z = g := by simp [toggle,s]

-- Signed group with common central square z and z*z = 1.
structure Word (α : Type) where
  m : α → α → α
  one : α
  z : α
  assoc : ∀ a b c, m (m a b) c = m a (m b c)
  unit : ∀ a, m a one = a
  invol : m z z = one
variable {α : Type} (W : Word α)

theorem square (a b : α) (aa : W.m a a = W.z) (bb : W.m b b = W.z)
    (comm : W.m b a = W.m a b) :
    W.m (W.m a b) (W.m a b) = W.one := by
  rw [W.assoc, ← W.assoc b, comm, W.assoc a b, ← W.assoc, aa, bb, W.invol]

-- Voltage around a proper loop adds a nonzero displacement in the kernel of
-- the projection to the moving hot pair. Distinct copies cannot alias.
theorem two_laps {X Y : Type} (proj : X → Y) (v : X → X) (u : X)
    (visible : ∀ x, proj (v x) = proj x)
    (noFix : ∀ x, v x ≠ x) (j : X) (eq : u = v j) :
    proj u = proj j ∧ u ≠ j := by
  rw [eq]
  exact ⟨visible j, noFix j⟩

-- One raw guard can grant an arm at p and block every competing hot cut
-- exactly if one column separates p from all those cuts. Multiple arms
-- cannot help at p when all permitted columns collide there.
variable {X R : Type}
def allowed (q : X → Bool) (read : R → X → Bool) (k : R) (b : Bool) (x : X) :=
  q x = true ∧ read k x = b
theorem one_guard (q : X → Bool) (read : R → X → Bool) (p : X)
    (hot : q p = true) (wrong : X → Prop) :
    (∃ k b, allowed q read k b p ∧ ∀ x, wrong x → ¬allowed q read k b x) ↔
    ∃ k, ∀ x, wrong x → q x = true → read k x ≠ read k p := by
  constructor
  · rintro ⟨k,b,⟨_,e⟩,h⟩
    exact ⟨k, fun x hw ht eq => h x hw ⟨ht,eq.trans e⟩⟩
  · rintro ⟨k,h⟩
    exact ⟨k,read k p,⟨hot,rfl⟩,fun x hw hx => h x hw hx.1 hx.2⟩

-- A tester reading only the current row is deterministic after agreement.
theorem reuse {X R A : Type} (record : X → R) (choose : R → A)
    (run : X → A → X) (f : R → A → R)
    (comm : ∀ x a, record (run x a) = f (record x) a)
    (x y : X) (eq : record x = record y) :
    choose (record x) = choose (record y) ∧
    record (run x (choose (record x))) = record (run y (choose (record y))) := by
  simp only [comm, eq, and_self]

#print axioms roster
#print axioms silent
#print axioms square
#print axioms two_laps
#print axioms one_guard
#print axioms reuse
end Overlap
