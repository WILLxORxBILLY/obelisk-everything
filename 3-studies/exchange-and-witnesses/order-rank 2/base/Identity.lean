import Terms

/-! The response equivalence of an object, and the inverse problem for
an algebra of questions after the original generators have been unmarked. -/
set_option autoImplicit false
namespace Response
open Recursive Recursive.Term
variable {A W : Type}

/-- No two objects have the same complete response function. -/
def Separates (D : A → A → Bool) := ∀ x y, (∀ t, D x t = D y t) → x = y

theorem identity (D : A → A → Bool) (x y : A) :
    D x = D y ↔ ∀ u, pair D (atom x) u = pair D (atom y) u :=
  (show D x = D y ↔ Same D (atom x) (atom y) from
    ⟨fun e t => congrFun e t, fun h => funext h⟩).trans (complete _ _)

theorem recover (D : A → A → Bool) :
    Separates D ↔ ∀ x y, (∀ u, pair D (atom x) u = pair D (atom y) u) → x = y := by
  constructor
  · intro h x y e
    exact h _ _ (fun t => e (atom t))
  · intro h x y e
    exact h _ _ ((identity _ _ _).mp (funext e))

/-- Even allowing comparison contexts that reuse an argument on both sides
cannot distinguish objects having the same response profile. -/
theorem substitute {D : A → A → Bool} (s : Sym D)
    {x y : A} (e : D x = D y) (f g : Term A → Term A)
    (hf : ∀ p q, Same D p q → Same D (f p) (f q))
    (hg : ∀ p q, Same D p q → Same D (g p) (g q)) :
    pair D (f (atom x)) (g (atom x)) = pair D (f (atom y)) (g (atom y)) := by
  have h : Same D (atom x) (atom y) := fun t => congrFun e t
  exact consistent s (hf _ _ h) (hg _ _ h)

theorem compatible {D : A → A → Bool} {u v x y : Term A}
    (h : Same D u v) (k : Same D x y) : Same D (diff u x) (diff v y) := by
  intro t
  rw [left,left,h t,k t]

/-- Copying each input with a hidden tag leaves profile equality unchanged. -/
theorem copies (D : A → A → Bool) (h : Separates D) (x y : A) (i j : Bool) :
    let E := fun u v : A × Bool => D u.1 v.1
    (∀ q, pair E (atom (x,i)) q = pair E (atom (y,j)) q) ↔ x = y := by
  intro E
  rw [← identity]
  constructor
  · exact fun eq => h x y (fun t => congrFun eq (t,false))
  · intro eq
    subst y
    rfl

/-- An abstract algebra in which otherness of a composite is disagreement
of its two inputs against the same probe, and profiles separate. -/
structure Algebra (W : Type) where
  test : W → W → Bool
  join : W → W → W
  sym : Sym test
  diag : Diag test
  sep : Separates test
  law : ∀ x y z, test (join x y) z = xor (test x z) (test y z)

namespace Algebra
variable (B : Algebra W) (i : A → W)

def pull (a b : A) := B.test (i a) (i b)

def value : Term A → W
  | atom x => i x
  | diff s t => B.join (value s) (value t)

def Generates : Prop := ∀ w, ∃ s, B.value i s = w

theorem all_pairs (s t : Term A) :
    pair (B.pull i) s t = B.test (B.value i s) (B.value i t) := by
  let F := fun p q => B.test (B.value i p) (B.value i q)
  have h : F = pair (B.pull i) := by
    apply unique F (fun _ _ => B.sym _ _) (fun _ _ => rfl)
    intro p q u
    change B.test (B.join (B.value i p) (B.value i q)) (B.value i u) = true ↔ _
    rw [B.law,xor_iff]
  exact (congrFun (congrFun h s) t).symm

/-- When i generates, two expressions have the same responses exactly
when they reach the same element. Thus the quotient recovers B. -/
theorem exact (gen : B.Generates i) (s t : Term A) :
    Same (B.pull i) s t ↔ B.value i s = B.value i t := by
  rw [complete]
  constructor
  · intro h
    apply B.sep
    intro w
    obtain ⟨u,rfl⟩ := gen w
    rw [← B.all_pairs,← B.all_pairs]
    exact h u
  · intro h u
    rw [B.all_pairs,B.all_pairs,h]

theorem separated_iff (gen : B.Generates i) :
    Separates (B.pull i) ↔ (∀ x y, i x = i y → x = y) := by
  constructor
  · intro h x y e
    exact h _ _ ((B.exact i gen (atom x) (atom y)).mpr e)
  · intro h x y same
    exact h _ _ ((B.exact i gen (atom x) (atom y)).mp same)

/-- A full interpretation with fixed source images is forced to be
evaluation. Surjectivity on terms is exactly generation. -/
theorem presentation :
    (∃ f : Term A → W, (∀ x, f (atom x) = i x) ∧
      (∀ s t, f (diff s t) = B.join (f s) (f t)) ∧
      (∀ s t, pair (B.pull i) s t = B.test (f s) (f t)) ∧
      (∀ s t, Same (B.pull i) s t ↔ f s = f t) ∧ (∀ w, ∃ s, f s = w)) ↔
    B.Generates i := by
  constructor
  · rintro ⟨f,atEq,diffEq,_,_,onto⟩
    have h (s) : f s = B.value i s := by
      induction s with
      | atom x => exact atEq x
      | diff x y hx hy => rw [diffEq,hx,hy,value]
    intro w
    obtain ⟨s,e⟩ := onto w
    exact ⟨s,(h s).symm.trans e⟩
  · intro gen
    exact ⟨B.value i,fun _ => rfl,fun _ _ => rfl,B.all_pairs i,B.exact i gen,gen⟩

end Algebra
end Response
#print axioms Response.identity
#print axioms Response.recover
#print axioms Response.substitute
#print axioms Response.compatible
#print axioms Response.copies
#print axioms Response.Algebra.all_pairs
#print axioms Response.Algebra.exact
#print axioms Response.Algebra.separated_iff
#print axioms Response.Algebra.presentation
