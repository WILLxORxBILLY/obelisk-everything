import Std
set_option autoImplicit false
namespace Attain

abbrev W := List Bool
def ones : W → Nat
  | [] => 0
  | b :: v => b.toNat + ones v

theorem cat (u v : W) : ones (u ++ v) = ones u + ones v := by
  induction u <;> simp_all [ones,Nat.add_assoc]

-- A word balance condition restricted to its prefixes and suffixes.
def Bound (w : W) (n : Nat) :=
  ∀ p q u v : W, w = p ++ u → w = v ++ q → p.length = q.length →
    ones p ≤ ones q + n

theorem peel (a b : Bool) (w : W) (n m : Nat) (h : Bound (a :: (w ++ [b])) n)
    (e : b.toNat + n = a.toNat + m) : Bound w m := by
  intro p q u v hp hq l
  have g := h (a::p) (q++[b]) (u++[b]) (a::v)
    (by simp [hp]) (by simp [hq]) (by simp [l])
  simp only [ones, cat, Nat.add_zero] at g
  omega

theorem first (a b : Bool) (w : W) (h : Bound (a :: (w ++ [b])) 0) :
    a.toNat ≤ b.toNat := by
  have g := h [a] [b] (w++[b]) (a::w) rfl rfl rfl
  simpa [ones] using g

structure Mat where
  a : Nat
  b : Nat
  c : Nat
  d : Nat

def pre (s : Bool) (m : Mat) : Mat :=
  if s then ⟨m.a+m.b,m.b,m.c+m.d,m.d⟩ else ⟨m.a,m.a+m.b,m.c,m.c+m.d⟩
def post (s : Bool) (m : Mat) : Mat :=
  if s then ⟨m.a,m.b,m.a+m.c,m.b+m.d⟩ else ⟨m.a+m.c,m.b+m.d,m.c,m.d⟩
def matrix : W → Mat
  | [] => ⟨1,0,0,1⟩
  | s :: w => pre s (matrix w)

theorem ends (w : W) (s : Bool) : matrix (w ++ [s]) = post s (matrix w) := by
  induction w with
  | nil => cases s <;> rfl
  | cons a u ih =>
    simp only [List.cons_append,matrix,ih]
    cases a <;> cases s <;> simp [pre,post] <;> omega

theorem splitLast (w : W) (h : w ≠ []) : ∃ v b, w = v ++ [b] := by
  induction w with
  | nil => contradiction
  | cons a u ih =>
    by_cases hu : u = []
    · exact ⟨[],a,by simp [hu]⟩
    obtain ⟨v,b,hv⟩ := ih hu
    exact ⟨a::v,b,by simp [hv]⟩

theorem diagonal (w : W) (h : Bound w 0) : (matrix w).a ≤ (matrix w).d := by
  cases w with
  | nil => decide
  | cons a u =>
    by_cases hu : u = []
    · subst u; cases a <;> decide
    obtain ⟨v,b,hv⟩ := splitLast u hu
    subst u
    have le := first a b v h
    by_cases e : b.toNat = a.toNat
    · have ih := diagonal v (peel a b v 0 0 h (by omega))
      rw [matrix,ends]
      cases a <;> cases b <;> simp [pre,post] at e ⊢ <;> omega
    rw [matrix,ends]
    cases a <;> cases b <;> simp [pre,post] at e le ⊢ <;> omega
termination_by w.length
decreasing_by simp_all; omega

/-- Prefix/suffix balance already suffices at every positive length. -/
theorem endpoint (w : W) (ne : w ≠ []) (h : Bound w 1) :
    (matrix w).a ≤ (matrix w).b + (matrix w).c := by
  cases w with
  | nil => contradiction
  | cons a u =>
    by_cases hu : u = []
    · subst u; cases a <;> decide
    obtain ⟨v,b,hv⟩ := splitLast u hu
    subst u
    rw [matrix,ends]
    cases a <;> cases b
    · simp [pre,post];omega
    · simp [pre,post];omega
    · have ih := diagonal v (peel true false v 1 0 h rfl)
      simp [pre,post];omega
    · simp [pre,post];omega

-- Integer determinant identity underlying the triangle obstruction.
theorem edge (x y : Int) :
    (1+y-x)*(x*y+y-x)-y*y = (y-x)*(1-x+x*y) := by grind
theorem triangle (a b c : Int) :
    (1-a+a*b) = (1-c+c*a)*b + (1-b+b*c)*(1-a) := by grind
theorem gram (s t : Int) :
    (1-s*s)*(1-t*t)-s*t = 1-s*s-t*t-s*t+s*s*t*t := by grind
theorem errors (k z p : Int) :
    (-k ≤ k + 2*z - 2*p ∧ k + 2*z - 2*p ≤ k) ↔
    (p-k ≤ z ∧ z ≤ p) := by omega

#print axioms cat
#print axioms peel
#print axioms first
#print axioms ends
#print axioms splitLast
#print axioms diagonal
#print axioms endpoint
#print axioms edge
#print axioms triangle
#print axioms gram
#print axioms errors
end Attain
