import Probe
import Mathlib.Algebra.Order.BigOperators.Group.Finset

namespace Sq
open Finset
open scoped Classical
variable {X R Y : Type}

/-- A panel collision forced on a subfamily with a known total reply weight. -/
theorem weightCollision [Fintype X] [Fintype Y]
    (rec : X → R) (other : X → Y) (wt : Y → ℕ) (k : ℕ)
    (link : ∀ x y, other x = other y → rec x = rec y)
    (bound : (∑ y, (k - wt y)) + (∑ x, wt (other x)) < Fintype.card X * k) :
    ∃ x y, rec x = rec y ∧ x ≠ y := by
  by_contra! fail
  have good : Works rec := (criterion rec).mpr (fun {_ _} e => fail _ _ e)
  have inj : Function.Injective other :=
    fun {_ _} e => (criterion rec).mp good (link _ _ e)
  have h : (∑ x, (k-wt (other x))) ≤ ∑ y, (k-wt y) := by
    calc
      _ = ∑ y ∈ univ.image other, (k-wt y) := by
        rw [sum_image (show Set.InjOn other ↑(univ : Finset X) from inj.injOn)]
      _ ≤ _ := sum_le_sum_of_subset_of_nonneg (subset_univ _) (fun _ _ _ => Nat.zero_le _)
  apply bound.not_ge
  calc
    _ = ∑ _x : X, k := by simp
    _ ≤ ∑ x : X, ((k-wt (other x)) + wt (other x)) :=
      sum_le_sum fun _ _ => by omega
    _ ≤ _ := by rw [sum_add_distrib]; exact Nat.add_le_add_right h _

def conflict (a : List Q) (d : D) : Prop :=
  ∃ x y, x ≠ y ∧ word a x = word a y ∧ (x.2.2.val ^^^ y.2.2.val) = d.val

theorem sharedConflict {a b : List Q} {d : D}
    (h : conflict a d) (g : conflict b d) : ¬Works (read a b) := by
  obtain ⟨x,y,ne,s,r⟩ := h
  obtain ⟨v,w,_,t,u⟩ := g
  have same : delta x.2.2 v.2.2 0 = delta y.2.2 w.2.2 0 := by
    have z : ∀ i j k l : D, (i.val ^^^ j.val) = (k.val ^^^ l.val) →
      delta i k 0 = delta j l 0 := by decide
    exact z _ _ _ _ (r.trans u.symm)
  intro ok
  have eq : read a b (x,v,0) = read a b (y,w,0) := by simp [read,s,t,same]
  exact ne (congrArg Prod.fst ((criterion _).mp ok eq))

theorem selfConflict {a b : List Q} (h : conflict a 0) : ¬Works (read a b) := by
  obtain ⟨x,y,ne,s,r⟩ := h
  have zero : ∀ i j : D, (i.val ^^^ j.val) = 0 → i = j := by decide
  have e := zero x.2.2 y.2.2 r
  intro ok
  let z : State := (0,0,0)
  have eq : read a b (x,z,0) = read a b (y,z,0) := by simp [read,s,e]
  exact ne (congrArg Prod.fst ((criterion _).mp ok eq))

/-- The separately enumerated bounds on the three nonzero offset differences. -/
def MenuFacts (a : List Q) :=
  (a.length ≤ 9 → conflict a 0) ∧
  (a.length ≤ 10 → ¬conflict a 0 → ∀ d : D, d ≠ 0 → conflict a d) ∧
  (a.length ≤ 11 → ¬conflict a 0 → ∀ d : D, d ≠ 0 → ∃ e : D, e ≠ 0 ∧ e ≠ d ∧ conflict a e) ∧
  (a.length ≤ 12 → ∃ d : D, conflict a d)

theorem flip {a b : List Q} (ok : Works (read a b)) : Works (read b a) := by
  apply (criterion _).mpr
  rintro ⟨x,y,z⟩ ⟨x',y',z'⟩ e
  have h : ∀ i j k, delta i j k = delta j i k := by decide
  simp only [read,Prod.mk.injEq] at e
  have t : read a b (y,x,z) = read a b (y',x',z') := by
    simp only [read,Prod.mk.injEq]
    exact ⟨e.2.1,e.1,e.2.2.1,by rw [h y.2.2,h y'.2.2]; exact e.2.2.2⟩
  have r := (criterion _).mp ok t
  simp only [Prod.mk.injEq] at r ⊢
  exact ⟨r.2.1,r.1,r.2.2⟩

theorem anchoredLower {a b : List Q} (fa : MenuFacts a) (fb : MenuFacts b)
    (ok : Works (read a b)) : 29 ≤ a.length + b.length + 6 := by
  have impossible {p q : List Q} (fp : MenuFacts p) (fq : MenuFacts q)
      (c : Works (read p q)) (l : p.length ≤ 10) (r : q.length ≤ 12) : False := by
    obtain ⟨d,e⟩ := fq.2.2.2 r
    by_cases x : d = 0
    · subst d; exact selfConflict e (flip c)
    exact sharedConflict (fp.2.1 l (fun e => selfConflict e c) d x) e c
  have u : 10 ≤ a.length := by
    by_contra! bad
    exact selfConflict (fa.1 (by omega)) ok
  have v : 10 ≤ b.length := by
    by_contra! bad
    exact selfConflict (fb.1 (by omega)) (flip ok)
  by_contra! small
  by_cases i : a.length ≤ 10
  · exact impossible fa fb ok i (by omega)
  by_cases j : b.length ≤ 10
  · exact impossible fb fa (flip ok) j (by omega)
  have pair {p : List Q} (f : MenuFacts p) (l : p.length ≤ 11) (nc : ¬conflict p 0) :
      (conflict p 1 ∧ conflict p 2) ∨ (conflict p 1 ∧ conflict p 3) ∨
        (conflict p 2 ∧ conflict p 3) := by
    have both (d : D) (hd : d ≠ 0) :
        (1 ≠ d ∧ conflict p 1) ∨ (2 ≠ d ∧ conflict p 2) ∨ (3 ≠ d ∧ conflict p 3) := by
      obtain ⟨e,h,g,w⟩ := f.2.2.1 l nc d hd
      have cover : ∀ z : D, z ≠ 0 → z = 1 ∨ z = 2 ∨ z = 3 := by decide
      rcases cover e h with rfl|rfl|rfl
      · exact .inl ⟨g,w⟩
      · exact .inr (.inl ⟨g,w⟩)
      · exact .inr (.inr ⟨g,w⟩)
    have h1 := both 1 (by decide)
    have h2 := both 2 (by decide)
    have h3 := both 3 (by decide)
    simp at h1 h2 h3
    grind
  have x := pair fa (by omega) (fun e => selfConflict e ok)
  have y := pair fb (by omega) (fun e => selfConflict e (flip ok))
  have z (d : D) (s : conflict a d) (t : conflict b d) := sharedConflict s t ok
  rcases x with x|x|x <;> rcases y with y|y|y <;>
    first | exact z _ x.1 y.1 | exact z _ x.1 y.2 | exact z _ x.2 y.1 | exact z _ x.2 y.2
end Sq
#print axioms Sq.weightCollision
#print axioms Sq.sharedConflict
#print axioms Sq.selfConflict
#print axioms Sq.flip
#print axioms Sq.anchoredLower
