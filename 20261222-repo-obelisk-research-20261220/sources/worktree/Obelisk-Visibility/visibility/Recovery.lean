import Terms
set_option autoImplicit false
open Recursive Recursive.Term
namespace Recovery
variable {A : Type} (D : A → A → Bool)

/-- Sum of positive and negative signs. A sample lists the recipes
of actual objects, with no membership labels in the observed sums. -/
def score (q : Term A) : List (Term A) → Int
  | [] => 0
  | x::xs => (if pair D q x then -1 else 1) + score q xs

def select (a : A) (b : Bool) (xs : List (Term A)) :=
  xs.filter fun x => pair D (atom a) x == b

theorem halve (a : A) (b : Bool) (q : Term A) (xs : List (Term A)) :
    2 * score D q (select D a b xs) =
    score D q xs + (if b then -1 else 1) * score D (diff q (atom a)) xs := by
  induction xs with
  | nil => simp [score,select]
  | cons x xs ih =>
    unfold select at *
    cases b <;> cases hx : pair D (atom a) x <;> cases hq : pair D q x <;>
      simp [score,left,hq,hx] at * <;> omega

theorem sameScore {s t : Term A} (h : Same D s t) (xs : List (Term A)) :
    score D s xs = score D t xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    rw [score,score,ih,(complete _ _).mp h x]

def agrees (p : Term A) (ts : List A) (xs : List (Term A)) :=
  ∃ x ∈ xs, ∀ a ∈ ts, pair D (atom a) x = pair D (atom a) p

theorem step (p : Term A) (a : A) (ts : List A) (xs : List (Term A)) :
    agrees D p (a::ts) xs ↔ agrees D p ts (select D a (pair D (atom a) p) xs) := by
  simp [agrees,select,and_assoc]

theorem recover (p : Term A) (ts : List A) (xs ys : List (Term A))
    (h : ∀ q, score D q xs = score D q ys) :
    agrees D p ts xs ↔ agrees D p ts ys := by
  induction ts generalizing xs ys with
  | nil =>
    have len (ws : List (Term A)) : score D (diff p p) ws = (ws.length : Int) := by
      induction ws with
      | nil => rfl
      | cons x ws ih => simp [score,left,ih]; omega
    have e := h (diff p p)
    rw [len,len] at e
    cases xs <;> cases ys <;> simp [agrees] at * <;> omega
  | cons a ts ih =>
    rw [step,step]
    apply ih
    intro q
    have ex := halve D a (pair D (atom a) p) q xs
    have ey := halve D a (pair D (atom a) p) q ys
    rw [h q,h (diff q (atom a))] at ex
    omega

inductive Short : Term A → Prop where
  | zero (a : A) : Short (diff (atom a) (atom a))
  | one (a : A) : Short (atom a)
  | two (a b : A) : Short (diff (atom a) (atom b))
  | three (a b c : A) : Short (diff (diff (atom a) (atom b)) (atom c))

def realized (p : Term A) (xs : List (Term A)) := ∃ x ∈ xs, Same D x p

theorem full (sy : Sym D) (p : Term A) (ts : List A) (cover : ∀ a, a ∈ ts)
    (xs : List (Term A)) : agrees D p ts xs ↔ realized D p xs := by
  constructor
  · rintro ⟨x,hx,h⟩
    exact ⟨x,hx,fun a => (symmetric sy _ _).trans
      ((h a (cover a)).trans (symmetric sy _ _))⟩
  · rintro ⟨x,hx,h⟩
    exact ⟨x,hx,fun a _ => (symmetric sy _ _).trans ((h a).trans (symmetric sy _ _))⟩

theorem triple (sy : Sym D) (ts : List A) (cover : ∀ a, a ∈ ts)
    (span : ∀ q, ∃ r, Short r ∧ Same D q r)
    (xs ys : List (Term A)) (h : ∀ r, Short r → score D r xs = score D r ys)
    (p : Term A) : realized D p xs ↔ realized D p ys := by
  rw [← full D sy p ts cover,← full D sy p ts cover]
  apply recover
  intro q
  obtain ⟨r,hr,eq⟩ := span q
  rw [sameScore D eq,sameScore D eq,h r hr]

end Recovery
#print axioms Recovery.halve
#print axioms Recovery.recover
#print axioms Recovery.triple
