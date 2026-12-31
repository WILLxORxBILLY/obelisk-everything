import Mathlib.Data.Fintype.Card
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Logic.Equiv.Basic

namespace AnonymousReturn
set_option autoImplicit false

-- q = B(v_i,y), r = B(v_j,y), c = B(x,y), h = B(v_i,v_j).
-- All-hit means B(v_i,x)=B(v_j,x)=1. Final hit from the two prior turns.
theorem coefficient (r q c : ZMod 2) (h : Bool) :
    r + q * (if h then 1 else 0) + (c + q) =
    c + (r - (if h then 0 else q)) := by
  revert r q c h
  decide

variable {A : Type} [Fintype A] [DecidableEq A]
variable {t : ℕ}
abbrev Bits (t : ℕ) := Fin t → ZMod 2

def claim (q : A → Bits t) (h : A → A → Bool) (c : Bits t)
    (p : A → Option A) : Prop :=
  ∀ j, (∑ i : A, if p i = some j then
    c + (q j - (if h i j then 0 else q i)) else 0) = c

def legal (q : A → Bits t) (h : A → A → Bool) (i j : A) : Prop :=
  q j = (if h i j then 0 else q i)

theorem row {q : A → Bits t} {h : A → A → Bool} {c : Bits t}
    {p : A → Option A} (hi : Function.Injective p) {i j : A} (e : p i = some j) :
    ((∑ a : A, if p a = some j then
      c + (q j - (if h a j then 0 else q a)) else 0) = c) ↔ legal q h i j := by
  rw [Finset.sum_eq_single_of_mem i (Finset.mem_univ _)]
  · simp [e, legal, sub_eq_zero]
  · intro b _ hb
    exact ite_eq_right (fun he => hb (hi (he.trans e.symm)))

theorem full {q : A → Bits t} {h : A → A → Bool} {c : Bits t}
    {p : A → Option A} (hc : c ≠ 0) (ok : claim q h c p) :
    Function.Injective p ∧ (∀ i, ∃ j, p i = some j) := by
  have hit (j : A) : ∃ i, p i = some j := by
    by_contra miss
    have off (i : A) : p i ≠ some j := fun e => miss ⟨i,e⟩
    have eq := ok j
    simp only [off, ite_false, Finset.sum_const_zero] at eq
    exact hc eq.symm
  let f (j : A) := Classical.choose (hit j)
  have hf (j : A) : p (f j) = some j := Classical.choose_spec (hit j)
  have hinj : Function.Injective f := by
    intro i j e
    exact Option.some.inj ((hf i).symm.trans ((congrArg p e).trans (hf j)))
  have onto := Finite.surjective_of_injective hinj
  constructor
  · intro a b e
    obtain ⟨i,rfl⟩ := onto a
    obtain ⟨j,rfl⟩ := onto b
    exact congrArg f (Option.some.inj ((hf i).symm.trans (e.trans (hf j))))
  · intro a
    obtain ⟨i,rfl⟩ := onto a
    exact ⟨i,hf i⟩

theorem unique {q : A → Bits t} {h : A → A → Bool} {c : Bits t}
    {p : A → Option A} (hc : c ≠ 0)
    (separate : ∀ i j, i ≠ j → ¬ (legal q h i j ∧ legal q h j i))
    (sym : ∀ i j, h i j = h j i) (ok : claim q h c p) :
    ∀ i, p i = some i := by
  obtain ⟨hi,ht⟩ := full hc ok
  have edge (i j : A) (e : p i = some j) : legal q h i j :=
    (row hi e).mp (ok j)
  have idem (i j : A) (e : p i = some j) (z : q i = 0) : i = j := by
    have u := edge i j e
    have z' : q j = 0 := by simpa [legal,z] using u
    by_contra ne
    exact separate i j ne ⟨u,by simp [legal,z,z']⟩
  intro i
  obtain ⟨j,e⟩ := ht i
  have a := edge i j e
  by_cases eq : i = j
  · exact eq.symm ▸ e
  cases b : h i j
  · exact False.elim (separate i j eq ⟨a,by
      simp [legal,b] at a
      simp [legal,← sym i j,b,a]⟩)
  · have z : q j = 0 := by simpa [legal,b] using a
    obtain ⟨k,d⟩ := ht j
    have fix : p j = some j := by rw [d,idem j k d z]
    exact False.elim (eq (hi (e.trans fix.symm)))

theorem sharp [Nonempty A] (q : A → Bits t) (h : A → A → Bool) (c : Bits t)
    (sym : ∀ i j, h i j = h j i) (diag : ∀ i, h i i = false) :
    (∀ p, claim q h c p → ∀ i, p i = some i) ↔
    c ≠ 0 ∧ ∀ i j, i ≠ j → ¬ (legal q h i j ∧ legal q h j i) := by
  constructor
  · intro only
    constructor
    · intro z
      obtain ⟨i⟩ := ‹Nonempty A›
      have e := only (fun _ => none) (by intro j; simp [z]) i
      cases e
    · intro i j ne pair
      let s := Equiv.swap i j
      let p (k : A) := some (s k)
      have hi : Function.Injective p := fun _ _ e => s.injective (Option.some.inj e)
      have pass : claim q h c p := by
        intro b
        obtain ⟨k,rfl⟩ := s.surjective b
        apply (row hi (show p k = some (s k) from rfl)).mpr
        by_cases l : k = i
        · simpa [l,s] using pair.1
        by_cases r : k = j
        · simpa [r,s] using pair.2
        simp [s,Equiv.swap_apply_of_ne_of_ne l r,legal,diag]
      have e := only p pass i
      exact ne (by simpa [p,s] using (Option.some.inj e).symm)
  · rintro ⟨hc,hs⟩ p ok
    exact unique hc hs sym ok

#print axioms coefficient
#print axioms row
#print axioms full
#print axioms unique
#print axioms sharp
end AnonymousReturn
