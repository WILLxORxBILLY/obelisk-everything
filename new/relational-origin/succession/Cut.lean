import Std
namespace Succession

variable {S : Type} {E : S → Nat → S → Prop} {s t : S}
-- Edge weights count passages at a single physical leg. Neither labels nor histories
-- enter the device. Paths are a specification of admissible finite completions.
inductive Path (E : S → Nat → S → Prop) (a : S) : S → Nat → Prop where
  | nil : Path E a a 0
  | snoc {x y n k} : Path E a x n → E x k y → Path E a y (n + k)

theorem cat {a b c : S} {n m} (p : Path E a b n) (q : Path E b c m) :
    Path E a c (n + m) := by
  induction q with
  | nil => exact p
  | snoc _ e ih => rw [← Nat.add_assoc]; exact .snoc ih e

def Trim (E : S → Nat → S → Prop) (s t : S) :=
  ∀ x, (∃ n, Path E s x n) ∧ (∃ m, Path E x t m)

def Exact (E : S → Nat → S → Prop) (s t : S) :=
  ∀ n, Path E s t n → n = 1

def Cut (E : S → Nat → S → Prop) (s t : S) (c : S → Nat) :=
  c s = 0 ∧ c t = 1 ∧ (∀ x, c x ≤ 1) ∧ ∀ x k y, E x k y → c y = c x + k

theorem integral {a b : S} {c : S → Nat} {n} (h : Cut E s t c)
    (p : Path E a b n) : c b = c a + n := by
  induction p with
  | nil => rfl
  | snoc _ e ih => rw [h.2.2.2 _ _ _ e, ih, Nat.add_assoc]

theorem backward {c : S → Nat} (h : Cut E s t c) : Exact E s t := by
  intro n p
  have a := integral h p
  rw [h.1,h.2.1] at a
  omega

theorem uniq {c d : S → Nat} (ht : Trim E s t)
    (h : Cut E s t c) (g : Cut E s t d) : c = d := by
  funext x
  obtain ⟨n,p⟩ := (ht x).1
  rw [integral h p, integral g p,h.1,g.1]

-- The cut is recovered by deleting all passages through the selected leg.
theorem factor (ht : Trim E s t) : Exact E s t ↔ ∃ c, Cut E s t c := by
  classical
  constructor
  · intro h
    let c := fun x => if Path E s x 0 then 0 else 1
    have pref : ∀ x n, Path E s x n → c x = n := by
      intro x n p
      obtain ⟨m,q⟩ := (ht x).2
      have h₁ := h _ (cat p q)
      unfold c
      split
      next r => have h₂ := h _ (cat r q); omega
      next r => have ne : n ≠ 0 := fun e => r (e ▸ p); omega
    obtain ⟨m,q⟩ := (ht t).1
    refine ⟨c,pref _ 0 .nil,(pref _ m q).trans (h m q),?_,?_⟩
    · intro x; unfold c; split <;> omega
    · intro x k y e
      obtain ⟨n,p⟩ := (ht x).1
      rw [pref _ n p]
      exact pref _ _ (.snoc p e)
  · rintro ⟨c,h⟩; exact backward h

theorem noReverse {x y : S} (h : Cut E s t c) (p : E x 1 y) (q : E y k x) : False := by
  have a := h.2.2.2 _ _ _ p
  have b := h.2.2.2 _ _ _ q
  omega

variable {L : Type}
inductive Reach (R : L → L → Prop) (x : L) : L → Prop where
  | refl : Reach R x x
  | step {y z} : Reach R x y → R y z → Reach R x z

def Respects (R : L → L → Prop) (p : L → Prop) :=
  ∀ x y, R x y → p x → p y

theorem together (R : L → L → Prop) :
    (∀ x y, Reach R x y) ↔
    (∀ p : L → Prop, Respects R p → ∀ x y, p x → p y) := by
  constructor
  · intro h p hp x y hx
    induction h x y with
    | refl => exact hx
    | step _ e ih => exact hp _ _ e ih
  · intro h x y
    have r : Respects R (Reach R x) := fun _ _ e a => .step a e
    exact h _ r x y .refl

theorem collision {V : Type} (v : S → V) (joint : S → Prop) {a b : S}
    (same : v a = v b) (x : joint a) (y : ¬ joint b) :
    ¬ ∃ f : V → Prop, ∀ i, f (v i) ↔ joint i := by
  rintro ⟨f,h⟩
  have p := (h a).mpr x
  rw [same] at p
  exact y ((h b).mp p)

#print axioms factor
#print axioms uniq
#print axioms noReverse
#print axioms together
#print axioms collision
end Succession
