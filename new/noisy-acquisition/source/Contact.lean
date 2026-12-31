import Std
namespace Contact

-- First leg a, last leg d, middle X hits all residents, b = B(a,y),
-- c = B(X,y), h = B(a,d), e = B(d,y).
def middle (b c : Bool) := c ^^ b
def terminal (b c h e : Bool) := (e ^^ (b && h)) ^^ middle b c
theorem raw (b c h e : Bool) :
    terminal b c h e = ((e ^^ c) ^^ (b && !h)) := by
  cases b <;> cases c <;> cases h <;> cases e <;> rfl
theorem aligned (b c : Bool) : terminal b c false b = c := by
  cases b <;> cases c <;> rfl

-- Both returns see the same d. After the bare turn the self-test is
-- unchanged. The local contact contributes exactly the remaining bit.
def live (prior active contact : Bool) :=
  prior ^^ (prior ^^ (active && contact))
theorem isolate (prior active contact : Bool) :
    live prior active contact = (active && contact) := by
  cases prior <;> cases active <;> cases contact <;> rfl

variable {I V : Type}
def paid (prior active contact : I → Bool) (i : I) :=
  live (prior i) (active i) (contact i)

theorem exactReceipt (sum : (I → Bool) → V)
    (inj : ∀ f g, sum f = sum g → f = g)
    (prior active contact : I → Bool) :
    sum (paid prior active contact) = sum active ↔
      ∀ i, active i = true → contact i = true := by
  constructor
  · intro pass i hi
    have t := congrFun (inj _ _ pass) i
    simpa [paid,isolate,hi] using t
  · intro allPaid
    apply congrArg sum
    funext i
    cases h : active i
    · simp [paid,isolate,h]
    · simp [paid,isolate,h,allPaid i h]

-- One delivered launch separates all loss patterns only with an
-- injective linear monitor when every position is requested.
theorem linearRead (g : (I → Bool) → V) (zero : V)
    (law : ∀ f k, g f = g k → g (fun i => f i ^^ k i) = zero)
    (accept : ∀ f, g f = zero → ∀ i, f i = false)
    (f k : I → Bool) (e : g f = g k) : f = k := by
  funext i
  have h := accept _ (law f k e) i
  cases a : f i <;> cases b : k i <;> simp_all

-- No product axiom. Each true slot chooses whether to retain its own
-- coefficient. A second honest pass at the same frame is idempotent.
def select (a b : I → Bool) : I → Bool := fun i => a i && b i
theorem again (encode : (I → Bool) → V) (decode : V → I → Bool)
    (stable : ∀ x, decode (encode x) = x)
    (x : I → Bool) (y : V) :
    encode (select x (decode (encode (select x (decode y))))) =
       encode (select x (decode y)) := by
  rw [stable]
  apply congrArg encode
  funext i
  simp [select]

#print axioms raw
#print axioms aligned
#print axioms isolate
#print axioms exactReceipt
#print axioms linearRead
#print axioms again
-- A tag collision changes the comparison once, inside the return.
theorem decorated (b c h e tag : Bool) :
    terminal b c (h ^^ tag) e = c ↔
    e = (b && !(h ^^ tag)) := by
  cases b <;> cases c <;> cases h <;> cases e <;> cases tag <;> decide

theorem passRow (b e : I → Bool) (c : I → Bool)
    (h tag : Bool) (nz : ∃ i, e i = true) :
    (∀ i, terminal (b i) (c i) (h ^^ tag) (e i) = c i) ↔
    e = b ∧ h = tag := by
  simp only [decorated]
  obtain ⟨k,hk⟩ := nz
  constructor
  · intro pass
    have hh := pass k
    rw [hk] at hh
    have ht : h = tag := by cases h <;> cases tag <;> first | rfl | simp at hh
    subst tag
    exact ⟨funext fun i => by simpa using pass i,rfl⟩
  · rintro ⟨rfl,rfl⟩ i
    simp

#print axioms decorated
#print axioms passRow
end Contact
