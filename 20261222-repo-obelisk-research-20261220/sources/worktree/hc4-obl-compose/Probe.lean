import Obelisk
import Fundamental
open ObeliskFundamental
namespace Bank
variable {S A I : Type}
def read (q : S → Bool) (f : I → S → Bool) (s : S) (i : I) := xor (q s) (f i s)
theorem pair (q : S → Bool) (f : I → S → Bool) (s : S) (i j : I) :
    xor (read q f s i) (read q f s j) = xor (f i s) (f j s) := by
  unfold read
  cases q s <;> cases f i s <;> cases f j s <;> rfl
theorem recover (q : S → Bool) (f : I → S → Bool) (i j : I) :
    ∃ d : {p // ∃ s, (read q f s i, read q f s j) = p} → Bool,
      ∀ s, d ⟨(read q f s i, read q f s j),s,rfl⟩ = xor (f i s) (f j s) := by
  apply (Obelisk.recovery_iff_constant_on_fibres
    (fun s => (read q f s i, read q f s j)) (fun s => xor (f i s) (f j s))).mpr
  intro s t h
  rw [← pair q f s i j, ← pair q f t i j]
  exact congrArg (fun p : Bool × Bool => xor p.1 p.2) h
theorem continuation (m : Machine S A) (q : S → Bool) (f : I → S → Bool)
    (sep : ∀ s t, (∀ i j, xor (f i s) (f j s) = xor (f i t) (f j t)) → s = t)
    (w : List A) {s t : S} (h : read q f s = read q f t) :
    read q f (m.run s w) = read q f (m.run t w) := by
  have ok : Reusable m (read q f) id := by
    intro a b x y hab hxy
    have same : a = b := by
      apply sep
      intro i j
      rw [← pair q f a i j, ← pair q f b i j, hab]
    change x = y at hxy
    subst b
    subst y
    exact ⟨rfl,rfl⟩
  exact reusable_along ok w h
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms pair
#print axioms recover
#print axioms continuation
end Bank

namespace Bank
def localReading (a b x y : Bool) : Bool :=
  xor (x && y) (xor (a && x) (b && y))
theorem localTurn (a b x y : Bool) :
    localReading a b (xor x y) y = localReading a (xor b (!a)) x y := by
  cases a <;> cases b <;> cases x <;> cases y <;> rfl

variable {X I A : Type}
def advance {S : Type} (step : A → S → S) : List A → S → S
  | [], s => s
  | a :: w, s => advance step w (step a s)
theorem reindex (step : A → X → X) (perm : A → I → I) (p : I → X → Bool)
    (ok : ∀ a i x, p i (step a x) = p (perm a i) x) (w : List A) (i : I) (x : X) :
    p i (advance step w x) = p (advance perm w.reverse i) x := by
  have app (s t : List A) (j : I) :
      advance perm (s ++ t) j = advance perm t (advance perm s j) := by
    induction s generalizing j with
    | nil => rfl
    | cons b v ih => exact ih (perm b j)
  induction w generalizing x with
  | nil => rfl
  | cons a w ih =>
    rw [advance, ih, ok, List.reverse_cons, app]
    rfl
#print axioms localTurn
#print axioms reindex
end Bank
