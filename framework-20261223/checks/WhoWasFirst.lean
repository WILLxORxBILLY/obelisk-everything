/-! # Is [x, y] the same thing as [y, x]? Lean 4.15.0, core only. Agent-written, Dec 28, 2026.
The register asks this (D2, O2.3). With the sign of step 26a on, they are two, and nothing can merge them. With it off, merging them is allowed; it is
not forced, and it takes a supplied canonical form (CHAIN step 96). Words are a product `mul` with a
sign ω that commutes with everything; two others swap with the sign (x·y = ω·(y·x)), two silent ones swap freely. -/
namespace WhoWasFirst
inductive Item where
  | start (i : Nat) : Item
  | made (u v : Item) : Item
deriving DecidableEq
variable {G : Type} (mul : G → G → G) (w0 : Nat → G)
/-- the word of a thing: the product of its makers, the first one first -/
def word : Item → G
  | .start i => w0 i
  | .made u v => mul (word u) (word v)
/-- a sameness of things may be used only if things that are the same have the same word -/
def Keeps (same : Item → Item → Prop) : Prop := ∀ a b, same a b → word mul w0 a = word mul w0 b
/-- **1. With the sign on, the two are two things.** Two others u, v, whose words swap with ω. If ω·g = g happens for no word g, then no sameness that keeps
the word can call [u, v] and [v, u] the same. -/
theorem sign_on_two_things (ω : G) (on : ∀ g, mul ω g ≠ g) (same : Item → Item → Prop) (k : Keeps mul w0 same) (u v : Item)
    (swap : mul (word mul w0 u) (word mul w0 v) = mul ω (mul (word mul w0 v) (word mul w0 u))) : ¬ same (.made u v) (.made v u) := by
  intro s
  have h := k _ _ s
  simp only [word] at h
  rw [swap] at h
  exact on _ h
/-- made of the same two, in either order, all the way down -/
inductive Either : Item → Item → Prop
  | start (i : Nat) : Either (.start i) (.start i)
  | keep {u u' v v' : Item} : Either u u' → Either v v' → Either (.made u v) (.made u' v')
  | swap {u u' v v' : Item} : Either u u' → Either v v' → Either (.made u v) (.made v' u')
/-- **2. With the sign off, calling them one is allowed.** Then all words swap freely, and "either order" keeps the word of every thing. -/
theorem sign_off_one_thing (comm : ∀ a b, mul a b = mul b a) : Keeps mul w0 Either := by
  intro a b h
  induction h with
  | start i => rfl
  | keep _ _ iu iv => simp only [word]; rw [iu, iv]
  | swap _ _ iu iv => simp only [word]; rw [iu, iv]; exact comm _ _
/-- **3. So "either order" is allowed exactly when every two things' words swap freely:** the sign off, for everything that is there to be made. -/
theorem either_iff_no_sign : Keeps mul w0 Either ↔ ∀ u v : Item, mul (word mul w0 u) (word mul w0 v) = mul (word mul w0 v) (word mul w0 u) := by
  refine ⟨fun k u v => ?_, fun c => ?_⟩
  · have r : ∀ a, Either a a := by
      intro a; induction a with
      | start i => exact .start i
      | made u v iu iv => exact .keep iu iv
    exact k _ _ (.swap (r u) (r v))
  · intro a b h
    induction h with
    | start i => rfl
    | keep _ _ iu iv => simp only [word]; rw [iu, iv]
    | @swap u u' v v' _ _ iu iv => simp only [word]; rw [iu, iv]; exact c u' v'

/-! ## What it changes: step 58's counts. From one x and one y: a things meaning x, a meaning y, c meaning x + y, at most n deep. -/
/-- ordered makers (step 58, and decision 2 as it stands): 1 + 2ac and 2aa -/
def two : Nat → Nat × Nat
  | 0 => (1, 0)
  | n + 1 => (1 + 2 * ((two n).1 * (two n).2), 2 * ((two n).1 * (two n).1))
/-- either order, with a supplied canonical form: 1 + ac and aa -/
def one : Nat → Nat × Nat
  | 0 => (1, 0)
  | n + 1 => (1 + (one n).1 * (one n).2, (one n).1 * (one n).1)
theorem both_counts : [two 0, two 1, two 2, two 3, two 4] = [(1,0), (1,2), (5,2), (21,50), (2101,882)] ∧
    [one 0, one 1, one 2, one 3, one 4] = [(1,0), (1,1), (2,1), (3,4), (13,9)] := by decide
/-- **4. The flip does not need the order.** With either order too, from two deep on, the lead of x + y changes at every step and never settles. -/
theorem still_flips : ∀ n, 2 ≤ (one (n + 2)).1 ∧ ((one (n + 2)).2 < (one (n + 2)).1 ∧ (one (n + 3)).1 < (one (n + 3)).2 ∨
    (one (n + 2)).1 < (one (n + 2)).2 ∧ (one (n + 3)).2 < (one (n + 3)).1) := by
  have up : ∀ a c : Nat, 2 ≤ a → c < a → 1 + a * c < a * a := by
    intro a c h k
    obtain ⟨d, rfl⟩ : ∃ d, a = c + d + 1 := ⟨a - c - 1, by omega⟩
    have e : (c + d + 1) * (c + d + 1) = (c + d + 1) * c + (c + d + 1) * (d + 1) := by rw [← Nat.mul_add]; rfl
    have g : (c + d + 1) * 1 ≤ (c + d + 1) * (d + 1) := Nat.mul_le_mul_left _ (by omega)
    omega
  have down : ∀ a c : Nat, a < c → a * a < 1 + a * c := by
    intro a c k
    have g : a * a ≤ a * c := Nat.mul_le_mul_left _ (Nat.le_of_lt k)
    omega
  intro n
  induction n with
  | zero => decide
  | succ n ih =>
    have p : 2 ≤ (one (n + 3)).1 := by
      show 2 ≤ 1 + (one (n + 2)).1 * (one (n + 2)).2
      have c1 : 1 ≤ (one (n + 2)).2 := by
        show 1 ≤ (one (n + 1)).1 * (one (n + 1)).1
        have : 1 ≤ (one (n + 1)).1 := by cases n <;> exact Nat.le_add_right _ _
        exact Nat.mul_le_mul this this
      have := Nat.mul_le_mul ih.1 c1
      omega
    refine ⟨p, ?_⟩
    rcases ih.2 with ⟨_, h⟩ | ⟨_, h⟩
    · exact Or.inr ⟨h, down _ _ h⟩
    · exact Or.inl ⟨h, up _ _ p h⟩
end WhoWasFirst
#print axioms WhoWasFirst.sign_on_two_things
#print axioms WhoWasFirst.sign_off_one_thing
#print axioms WhoWasFirst.either_iff_no_sign
#print axioms WhoWasFirst.both_counts
#print axioms WhoWasFirst.still_flips
