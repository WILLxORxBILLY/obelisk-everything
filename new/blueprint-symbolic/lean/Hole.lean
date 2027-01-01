import Imbalance
/- Unary complete components with one initially disabled actor.
   Integral weighted two-step identity. The weight of a paid history is
   a commuting product, with no inversion sign in this module. -/
namespace Hole26
open Triple26 Imbalance26
variable {I : Type}

theorem mulS (x : Int) (L : List I) (f : I → Int) :
    S L (fun i => x*f i) = x*S L f := by
 induction L <;> simp_all [S,Int.mul_add]

theorem Smul (x : Int) (L : List I) (f : I → Int) :
    S L (fun i => f i*x) = S L f*x := by
 induction L <;> simp_all [S,Int.add_mul]

variable [DecidableEq I]

def hole (h : I) := fun i => decide (i ≠ h)
theorem second {h i : I} (d : i ≠ h) (j : I) :
    shift (hole h) i j = true ↔ j=i ∨ j=h := by
 by_cases e : j = i
 · subst j; simp [shift,hole,d]
 by_cases f : j = h
 · subst j; simp [shift,hole,d]
 simp [shift,hole,e,f,Ne.symm e]

theorem exchange (h i : I) : shift (shift (hole h) i) h = hole i := by
 funext j
 unfold hole shift
 by_cases x : j=h
 · subst j
   by_cases y : h=i
   · subst i; simp
   · simp [y,Ne.symm y]
 · by_cases y : j=i
   · subst j; simp [x,Ne.symm x]
   · simp [x,Ne.symm x,y,Ne.symm y]

variable (w : I → Int) (Y : (I → Bool) → Int)
def pay (h i j : I) :=
  if hole h i && shift (hole h) i j then
    w i * w j * Y (shift (shift (hole h) i) j)
  else 0

theorem terms {h i : I} (d : i ≠ h) (j : I) :
    pay w Y h i j =
      (if j=i then w i*w i*Y (hole h) else 0) +
      (if j=h then w i*w h*Y (hole i) else 0) := by
 unfold pay
 have p : hole h i = true := by simp [hole,d]
 by_cases a : j=i
 · subst j; simp [p,twice,d,second d]
 by_cases b : j=h
 · subst j; simp [p,exchange,Ne.symm d,second d]
 simp [p,second d,a,b]

variable (L : List I)
theorem resolve (nd : L.Nodup) {h i : I} (u : h ∈ L) (v : i ∈ L) :
    S L (fun j => pay w Y h i j) =
    (w i*w i*Y (hole h) + w h*(w i*Y (hole i))) -
    (if i=h then 2*(w h*w h*Y (hole h)) else 0) := by
 by_cases d : i=h
 · subst i
   simp only [pay, hole, ne_eq, not_true_eq_false, decide_false, Bool.false_and,
      Bool.false_eq_true,ite_false,zero,ite_true,Int.mul_assoc]
   omega
 · simp only [terms w Y d,sumAdd, d, ite_false,Int.sub_zero]
   rw [singleton L i _ nd v (by intro k _ ne; simp [ne]),
       singleton L h _ nd u (by intro k _ ne; simp [ne])]
   simp [Int.mul_assoc,Int.mul_comm]

theorem rankOne (nd : L.Nodup) (h : I) (u : h ∈ L) :
    S L (fun i => S L (fun j => pay w Y h i j)) =
    (S L (fun i => w i*w i) - 2*(w h*w h))*Y (hole h) +
      w h*S L (fun i => w i*Y (hole i)) := by
 rw [ext L (fun _ v => resolve w Y L nd u v),sumSub,sumAdd]
 rw [singleton L h (fun i => if i=h then 2*(w h*w h*Y (hole h)) else 0) nd u (by intro k _ ne; simp [ne])]
 simp only [ite_true,Smul,mulS,Int.sub_mul]
 simp only [Int.mul_assoc]
 omega

end Hole26
#print axioms Hole26.second
#print axioms Hole26.exchange
#print axioms Hole26.terms
#print axioms Hole26.resolve
#print axioms Hole26.rankOne
