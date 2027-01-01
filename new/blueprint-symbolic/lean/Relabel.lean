import Crossing
/- The signed shift for a renaming is the XOR, over changed unordered
   pairs, of the products of their two multiplicity parities. -/
namespace Rename26
open Signed26
variable {I : Type} [DecidableEq I]

def odd (n : Nat) := decide (n%2=1)
theorem next (n : Nat) : odd (n+1) = !odd n := by
 unfold odd
 have h : (n+1)%2 = if n%2=1 then 0 else 1 := by split <;> omega
 rw [h]
 by_cases b : n%2=1 <;> simp [b]

def edge (a b i j : I) : Bool := ((i==a) && (j==b)) ^^ ((i==b) && (j==a))

theorem one (a b i : I) (w : List I) :
    row (fun k j => (k == a) && (j == b)) i w = ((i == a) && odd (w.count b)) := by
 induction w with
 | nil => simp [row,odd]
 | cons j w ih =>
    simp only [row,ih,List.count_cons]
    cases ha : (i==a) <;> cases hb : (j==b) <;> simp [next]

theorem rowChange (a b i : I) (w : List I) :
    row (edge a b) i w =
     (((i == a) && odd (w.count b)) ^^ ((i == b) && odd (w.count a))) := by
 rw [← one a b, ← one b a]
 induction w with
 | nil => rfl
 | cons j w ih => simp only [row,ih,edge]; exact four _ _ _ _

theorem pair (a b : I) (ne : a ≠ b) (w : List I) :
    phase (edge a b) w = (odd (w.count a) && odd (w.count b)) := by
 induction w with
 | nil => rfl
 | cons i w ih =>
   simp only [phase,rowChange,ih,List.count_cons]
   by_cases h : i = a
   · subst i
     have hb : (a==b) = false := by simp [ne]
     simp only [beq_self_eq_true, hb, Bool.true_and, Bool.false_and, Bool.xor_false,
        ite_true, Bool.false_eq_true, ite_false, Nat.add_zero, next]
     cases odd (w.count a) <;> cases odd (w.count b) <;> rfl
   · have ha : (i==a) = false := by simp [h]
     simp only [ha, Bool.false_and, Bool.false_xor, Bool.false_eq_true, ite_false, Nat.add_zero]
     cases (i==b) <;> simp only [Bool.false_eq_true, ite_true, ite_false, Nat.add_zero, next] <;>
       cases odd (w.count a) <;> cases odd (w.count b) <;> rfl

def revise (K : I → I → Bool) : List (I × I) → I → I → Bool
 | [] => K
 | (a,b) :: t => fun i j => edge a b i j ^^ revise K t i j

def correction (n : I → Nat) : List (I × I) → Bool
 | [] => false
 | (a,b) :: t => (odd (n a) && odd (n b)) ^^ correction n t

theorem revised (K : I → I → Bool) (edges : List (I × I))
   (ne : ∀ x ∈ edges, x.1 ≠ x.2) (w : List I) :
    phase (revise K edges) w =
      (correction (fun i => w.count i) edges ^^ phase K w) := by
 induction edges with
 | nil => simp [revise,correction]
 | cons e l ih =>
   rcases e with ⟨a,b⟩
   simp only [List.forall_mem_cons] at ne
   simp only [revise, sumPhase, pair a b ne.1, ih ne.2,correction, Bool.xor_assoc]

def signed {J : Type} (K : J → J → Bool) (b : Bool) (W : List (List J)) :=
    W.countP (fun w => phase K w == b)

theorem output {J : Type} (K : I → I → Bool) (H : J → J → Bool) (f : I → J)
    (edges : List (I × I)) (ne : ∀ x ∈ edges, x.1 ≠ x.2)
    (formula : (fun i j => H (f i) (f j)) = revise K edges)
    (n : I → Nat) (W : List (List I)) (b : Bool)
    (fixed : ∀ w ∈ W, ∀ i, w.count i = n i) :
    signed H b (W.map (List.map f)) = signed K (correction n edges ^^ b) W := by
 unfold signed
 rw [List.countP_map]
 apply List.countP_congr
 intro w hw
 have ec : (fun i => w.count i) = n := funext (fixed w hw)
 simp only [Function.comp_apply, relabel, formula, revised K _ ne, ec, beq_iff_eq]
 cases correction n edges <;> cases b <;> cases phase K w <;> decide

theorem balanced {J : Type} (K : J → J → Bool) (W : List (List J))
    (f : List J → List J)
    (closed : (W.map f).Perm W)
    (flip : ∀ w ∈ W, phase K (f w) = !phase K w) :
    signed K false W = signed K true W := by
 unfold signed
 rw [← closed.countP_congr (p := fun w => phase K w == false)
     (p' := fun w => phase K w == false) (fun _ _ => rfl), List.countP_map]
 apply List.countP_congr
 intro w hw
 simp only [Function.comp_apply, flip w hw]
 cases phase K w <;> decide

end Rename26
#print axioms Rename26.pair
#print axioms Rename26.revised
#print axioms Rename26.output
#print axioms Rename26.balanced
