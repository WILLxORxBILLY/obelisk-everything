import Std
set_option autoImplicit false
namespace Counts

-- If each coordinate can be padded by two at either endpoint, equal parities
-- suffice to make the two vectors identical without changing either endpoint.
def Pad {X : Type} {n : Nat} (can : X → (Fin n → Nat) → Prop) :=
  ∀ x u, can x u → ∀ i, can x (fun j => if i=j then u j + 2 else u j)

theorem fill {X : Type} {n : Nat} {can : X → (Fin n → Nat) → Prop}
    (pad : Pad can) (x : X) (u : Fin n → Nat) (hu : can x u)
    (extra : Fin n → Nat) :
    can x (fun j => u j + 2 * extra j) := by
  have one (w : Fin n → Nat) (hw : can x w) (i : Fin n) (k : Nat) :
      can x (fun j => if i=j then w j + 2*k else w j) := by
    induction k with
    | zero => simpa
    | succ k ih =>
      have a := pad _ _ ih i
      refine Eq.mp (congrArg (can _) ?_) a
      funext j
      by_cases e : i=j <;> simp [e] <;> omega
  have partialResult (m : Nat) (bound : m ≤ n) :
      can x (fun j => if j.val < m then u j + 2*extra j else u j) := by
    induction m with
    | zero => simpa
    | succ m ih =>
      let i : Fin n := ⟨m,by omega⟩
      have a := one _ (ih (by omega)) i (extra i)
      refine Eq.mp (congrArg (can _) ?_) a
      funext j
      by_cases e : i=j
      · subst j
        simp [i]
      · have h : j.val ≠ m := fun a => e (Fin.ext a.symm)
        simp [e, show (j.val < m+1) = (j.val < m) from propext (by omega)]
  simpa using partialResult n (Nat.le_refl _)

theorem common {X : Type} {n : Nat} {can : X → (Fin n → Nat) → Prop}
    (pad : Pad can) (x y : X) (u v : Fin n → Nat) (hu : can x u) (hv : can y v)
    (same : ∀ i, u i % 2 = v i % 2) :
    ∃ w, can x w ∧ can y w := by
  refine ⟨_,fill pad x u hu (fun i => v i / 2),?_⟩
  have a := fill pad y v hv (fun i => u i / 2)
  refine Eq.mp (congrArg (can _) ?_) a
  funext i
  have h := same i
  omega

-- Fixed labels may be multiplied in order, without commutativity or cancellation.
variable {M X L : Type} [Mul M] [One M]
structure Laws (M : Type) [Mul M] [One M] : Prop where
  assoc : ∀ a b c : M, a*b*c=a*(b*c)
  left : ∀ a : M, 1*a=a
  right : ∀ a : M, a*1=a

inductive Reach (step : X → L → X → Prop) (s : X) : X → Prop where
  | start : Reach step s s
  | next {x y : X} (l : L) : Reach step s x → step x l y → Reach step s y

theorem forget (laws : Laws M) (step : X → L → X → Prop) (s : X)
    (w : L → M) (f : X → M) (init : f s = 1)
    (update : ∀ x l y, Reach step s x → step x l y → f y = f x * w l)
    (rev : ∀ x l y, step x l y → step y l x)
    (silent : ∀ x l y, Reach step s x → step x l y →
      ∃ z, Reach step s z ∧ step z l z) :
    ∀ x, Reach step s x → f x = 1 := by
  have inv (x : X) (h : Reach step s x) : ∃ r : M, r * f x = 1 := by
    induction h with
    | start => exact ⟨1,by rw [init,laws.left]⟩
    | @next x y l p e ih =>
      obtain ⟨r,k⟩ := ih
      have u := update x l y p e
      have b := update y l x (.next l p e) (rev x l y e)
      have a : r * f y = w l := by rw [u,← laws.assoc,k,laws.left]
      have ww : w l * w l = 1 := by rw [← a, laws.assoc,a,← b,k]
      exact ⟨w l*r,by rw [laws.assoc,a,ww]⟩
  intro x h
  induction h with
  | start => exact init
  | @next x y l p e ih =>
    obtain ⟨z,q,t⟩ := silent x l y p e
    obtain ⟨r,k⟩ := inv z q
    have m : 1 = w l := calc
      1 = r * f z := k.symm
      _ = r * (f z * w l) := congrArg (r*·) (update z l z q t)
      _ = w l := by rw [← laws.assoc,k,laws.left]
    rw [update x l y p e,ih,← m,laws.left]

#print axioms common
#print axioms forget
end Counts
