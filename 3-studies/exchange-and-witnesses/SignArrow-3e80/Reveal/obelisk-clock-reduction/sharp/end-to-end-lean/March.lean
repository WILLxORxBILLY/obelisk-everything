import Guard
import Shot
open Module LinearMap Submodule Motion
open scoped InnerProductSpace
namespace ConfinementClock.Device
noncomputable section
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
variable {d : ℕ} (M : Device H d)
lemma clear {b n a c x} (h : x ∈ M.guard b n a c) : x ∈ M.ready b n := by
  induction n generalizing a c x with
  | zero => exact mem_top
  | succ n ih =>
    rw [ready]
    refine ⟨ih (M.crossGuard h),?_⟩
    have t := M.mark h
    by_cases e : c
    · simp [guard,e] at t
      change M.cycleOp (!b) x ∈ M.shield b ((n+1)/2)
      rw [t];exact zero_mem _
    · simpa [guard,e] using t
lemma loosen {b n a c x} (h : x ∈ M.guard b n True c) : x ∈ M.guard b n a c := by
  by_cases e : c
  · simp [guard,e] at h
    rw [h];exact zero_mem _
  by_cases v : a
  · simpa [v] using h
  simpa [guard,v,e] using M.clear h
lemma stay (b n a c) : Keeps (M.cycleOp (!b)) (M.guard b (n+1) a c) :=
  fun _ h => M.loosen (M.mark h)
variable {M} {i : V} {b : Bool} {S D : Space H}
namespace Pair
variable (f : M.Pair i b S D) (g : M.Pair (step i b) b D S)
lemma march {z : Phase} {n : ℕ} {a c : Prop} (t : Shot M b S D (f.feed g z))
    {x : M.pitch b D} (h : (x:H) ∈ M.guard b (n+1) a c) :
    (t.op x : H) ∈ M.guard b n c (a ∨ t.mark) := by
  by_cases e : t.mark
  · obtain ⟨y,hy,q⟩ := t.pass e x _ (M.stay b n True c) (M.mark h)
    rw [← q]
    simpa [e] using M.crossGuard hy
  · rw [t.base e]
    obtain ⟨y,hy,q⟩ := f.ripple g z (M.stay b n a c) x h
    rw [← q]
    simpa [e] using M.crossGuard hy
end Pair
abbrev Duo (M : Device H d) (b : Bool) (S D : Space H)
    (A : M.pitch b D →ₗ[ℂ] M.pitch b S) (B : M.pitch b S →ₗ[ℂ] M.pitch b D) :=
    Shot M b S D A × Shot M b D S B
namespace Duo
variable {A : M.pitch b D →ₗ[ℂ] M.pitch b S} {B : M.pitch b S →ₗ[ℂ] M.pitch b D}
def act (t : Duo M b S D A B) : Op (M.pitch b D) := t.2.op.comp t.1.op
def left (t : Duo M b S D A B) := t.1.mark
def right (t : Duo M b S D A B) := t.2.mark
end Duo
namespace Pair
open Duo Sharp
variable (f : M.Pair i b S D) (g : M.Pair (ConfinementClock.step i b) b D S)
lemma mixed {z w : Phase} {r} {x : M.pitch b D} (h : (x:H) ∈ M.ready b (2*r))
    (l : List (Duo M b S D (f.feed g z) (g.feed f.flip w))) (e : l.length ≤ r)
    (p : hit left l) (q : hit right l) :
    prod act l (x : M.pitch b D) = 0 := by
  suffices ∀ (a c : Prop) (v : M.pitch b D), (v:H) ∈ M.guard b (2*r) a c →
      (a ∨ hit left l) → (c ∨ hit right l) → prod act l v = 0 by
    exact this False False x (by simpa [guard] using h) (.inr p) (.inr q)
  clear p q h
  induction l generalizing r with
  | nil =>
    intro a c v hv p q
    simp [hit] at p q
    simp [guard,p,q] at hv
    exact hv
  | cons t l ih =>
    intro a c v hv p q
    cases r with
    | zero => simp at e
    | succ r =>
      rw [show 2*(r+1) = 2*r+1+1 by omega] at hv
      have u := f.march g t.1 hv
      have y := g.march f.flip t.2 u
      apply ih (Nat.le_of_succ_le_succ e) _ _ _ y
      · simp only [hit,List.mem_cons,left] at p ⊢;aesop
      · simp only [hit,List.mem_cons,right] at q ⊢;aesop
#print axioms mixed
