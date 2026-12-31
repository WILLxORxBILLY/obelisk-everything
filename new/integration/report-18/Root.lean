import Std
namespace Root18

/-- Intersection by the two rectangular subspaces. Equal nonzero traces
    cancel over the binary field. Add the same correcting pivot to both. -/
theorem split {X : Type} (xor : X → X → X) (tr : X → Bool)
    (A C : X → Prop) (a b d : X)
    (add : ∀ u v, tr (xor u v) = (tr u ^^ tr v))
    (ca : ∀ u v, A u → A v → A (xor u v))
    (cc : ∀ u v, C u → C v → C (xor u v))
    (cancel : xor (xor a d) (xor b d) = xor a b)
    (ha : A a) (hb : C b) (hd : A d ∧ C d) (one : tr d = true)
    (zero : tr (xor a b) = false) :
    ∃ u v, A u ∧ C v ∧ tr u = false ∧ tr v = false ∧ xor u v = xor a b := by
  rw [add] at zero
  cases h : tr a with
  | false =>
    have hh : tr b = false := by simpa [h] using zero
    exact ⟨a,b,ha,hb,h,hh,rfl⟩
  | true =>
    have hh : tr b = true := by simpa [h] using zero
    exact ⟨xor a d,xor b d,ca _ _ ha hd.1,cc _ _ hb hd.2,
      by simp [add,h,one],by simp [add,hh,one],cancel⟩

theorem rows (x y : Bool) :
    ((x ^^ y) = false ∧ y = false) → x = false := by
  cases x <;> cases y <;> decide

/-- On the common zero path, F's high probe repeats the pivot and
    G's low probe is silent for every physical routing. -/
theorem rival (family pivot low high : Bool)
    (f : family = false → high = pivot)
    (g : family = true → low = false)
    (ok : (pivot ^^ (if pivot then high else low)) = true) :
    pivot = family := by
  cases family <;> cases pivot <;> simp_all

theorem bill (M : Nat) (h : 2 ≤ M) :
    1 + (M-2)*2 + 3 + 4 = 2*M+4 := by omega
#print axioms split
#print axioms rival
end Root18
