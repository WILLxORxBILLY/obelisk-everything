import Std
/- Positive paths are nonempty. Transpose is optional. -/
namespace Arrow
variable {S A : Type}
def Apart (P : S → S → Prop) (fresh : S → Prop) :=
  ∀ x y, fresh x → fresh y → ¬ P x y
def Fwd (P : S → S → Prop) (fresh : S → Prop) (y : S) :=
  ∃ x, fresh x ∧ P x y
def Back (P : S → S → Prop) (fresh : S → Prop) (x : S) :=
  ∃ y, fresh y ∧ P x y

variable (P : S → S → Prop) (fresh : S → Prop)
theorem split (comp : ∀ x y z, P x y → P y z → P x z) :
    Apart P fresh ↔
    (∀ z, fresh z → ¬ Fwd P fresh z) ∧
    (∀ z, fresh z → ¬ Back P fresh z) ∧
    (∀ z, Fwd P fresh z → ¬ Back P fresh z) := by
  constructor
  · intro h
    refine ⟨?_,?_,?_⟩
    · rintro z hz ⟨x,hx,p⟩
      exact h _ _ hx hz p
    · rintro z hz ⟨y,hy,p⟩
      exact h _ _ hz hy p
    · rintro z ⟨x,hx,p⟩ ⟨y,hy,q⟩
      exact h _ _ hx hy (comp _ _ _ p q)
  · intro h x y hx hy p
    exact h.1 _ hy ⟨x,hx,p⟩

-- A symmetry exchanging two fresh states transports the path back.
theorem apart (comp : ∀ x y z, P x y → P y z → P x z)
    (swap : ∀ x y, fresh x → fresh y → P x y → P y x)
    (loops : ∀ x, fresh x → ¬ P x x) : Apart P fresh := by
  intro x y hx hy p
  exact loops _ hx (comp _ _ _ p (swap _ _ hx hy p))

theorem arrow (comp : ∀ x y z, P x y → P y z → P x z)
    (J : S → S) (load : ∀ x, fresh x → J x = x)
    (reverse : ∀ x y, P x y → P (J y) (J x)) :
    Apart P fresh ↔ ∀ z, Fwd P fresh z → J z ≠ z := by
  constructor
  · rintro h z ⟨x,hx,p⟩ eq
    have r := reverse x z p
    rw [eq,load x hx] at r
    exact h _ _ hx hx (comp _ _ _ p r)
  · intro h x y hx hy p
    exact h y ⟨x,hx,p⟩ (load y hy)

-- The concrete application supplies a second loop by turning the bank at x.
-- A loop with zero displacement acts by a partial identity on every input.
def PartId (f : S → S → Prop) := ∀ x y, f x y → x = y
def thenR (f g : S → S → Prop) (x z : S) := ∃ y, f x y ∧ g y z

theorem commute (f g : S → S → Prop) (hf : PartId f) (hg : PartId g) :
    thenR f g = thenR g f := by
  funext x z
  apply propext
  constructor
  · rintro ⟨y,p,q⟩
    obtain rfl := hf _ _ p
    obtain rfl := hg _ _ q
    exact ⟨_,q,p⟩
  · rintro ⟨y,p,q⟩
    obtain rfl := hg _ _ p
    obtain rfl := hf _ _ q
    exact ⟨_,q,p⟩

-- R is a successful return from a single loading, e the complete partial action.
theorem obstruct (R : List A → Prop) (e : List A → S → S → Prop)
    (join : ∀ u v, R u → R v → R (u++v))
    (act : ∀ u v, e (u++v) = thenR (e u) (e v))
    (zero : ∀ u, R u → PartId (e u))
    (exactRec : ∀ u v, R u → R v → u.length = v.length → e u = e v → u=v)
    (a b : A) (u v : List A) (ab : a ≠ b) (p : R (a::u)) (q : R (b::v)) :
    False := by
  have h := exactRec _ _ (join _ _ p q) (join _ _ q p)
    (by simp only [List.length_append,Nat.add_comm])
    (by rw [act,act,commute _ _ (zero _ p) (zero _ q)])
  exact ab (List.cons.inj h).1

#print axioms split
#print axioms apart
#print axioms arrow
#print axioms obstruct
end Arrow
