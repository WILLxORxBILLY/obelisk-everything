import Degree

/- A finite panel on a possibly infinite promise domain. The stage
   presentations need only cover each input eventually and be sound. -/
namespace Passage
open Finset
set_option autoImplicit false
variable {X R Y : Type} (Q : X → R) (f : X → Y)

def Full (Q : X → R) (f : X → Y) := ∃ r, ∀ y, ∃ x, Q x = r ∧ f x = y

theorem noAvoid :
    Full Q f ↔ ¬ ∃ d : R → Y, ∀ x, f x ≠ d (Q x) := by
  classical
  constructor
  · rintro ⟨r,h⟩ ⟨d,p⟩
    obtain ⟨x,e,u⟩ := h (d r)
    exact p x (e.symm ▸ u)
  · intro fail
    by_contra h
    unfold Full at h
    push Not at h
    choose d hd using h
    exact fail ⟨d, fun x => hd (Q x) x rfl⟩

/-- There is one fixed record that works beyond every size cutoff.
    The witnesses may depend on the cutoff and the word. -/
theorem cofinal [Fintype R] (size : X → Nat)
    (unbounded : ∀ n, ∃ r, ∀ y, ∃ x, n ≤ size x ∧ Q x = r ∧ f x = y) :
    ∃ r, ∀ n y, ∃ x, n ≤ size x ∧ Q x = r ∧ f x = y := by
  classical
  by_contra! h
  choose n y miss using h
  obtain ⟨r,hr⟩ := unbounded (univ.sup n)
  obtain ⟨x,hx,e,m⟩ := hr (y r)
  exact miss r x ((le_sup (f:=n) (mem_univ r)).trans hx) e m

variable [Fintype Y] [DecidableEq Y]

/-- Exact translation from a full record to one common finite parity
    certificate at every sufficiently late stage. No efficient access to
    the coefficients of the targets or the promise is assumed. -/
theorem eventual (even : (∑ _y : Y, (1:K)) = 0)
    (g : ∀ n : Nat, R → Finset (Fin n) → K)
    (reading : ∀ n : Nat, Finset (Fin n) → Y)
    (sound : ∀ n r a, g n r a = 1 → ∃ x, Q x = r ∧ f x = reading n a)
    (cover : ∀ x, ∃ m, ∀ n ≥ m, ∃ a, g n (Q x) a = 1 ∧ reading n a = f x) :
    Full Q f ↔ ∃ r m, ∀ n ≥ m, Certified (g n r) (reading n) (n-1) := by
  constructor
  · rintro ⟨r,p⟩
    choose x eq word using p
    choose N late using cover
    refine ⟨r,univ.sup (fun y => N (x y)),?_⟩
    intro n hn
    have c := full_iff (g n r) (reading n) even
    rw [Fintype.card_fin] at c
    apply c.mp
    intro y
    obtain ⟨a,h,m⟩ := late (x y) n
      ((le_sup (f:=fun y => N (x y)) (mem_univ y)).trans hn)
    rw [eq] at h
    exact ⟨a,h,m.trans (word y)⟩
  · rintro ⟨r,m,p⟩
    refine ⟨r,fun y => ?_⟩
    obtain ⟨a,h,e⟩ := support (p m le_rfl) y
    obtain ⟨x,q,b⟩ := sound m r a h
    exact ⟨x,q,b.trans e⟩

#print axioms noAvoid
#print axioms cofinal
#print axioms eventual
end Passage
