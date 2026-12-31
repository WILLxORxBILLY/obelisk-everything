import Std
/- Integral amplitudes. Columns in a slice are (fresh, left, right).
   The four inputs are coefficients indexed by {}, {l}, {r}, {l,r}.
   Every other column mask is a separate slice. -/
namespace Fresh
set_option autoImplicit false
structure Row where
  a : Nat
  b : Nat
  c : Nat
  deriving DecidableEq, Repr

def size (r : Row) := r.a^2+r.b^2+r.c^2
structure Slice where
  u : Nat
  v : Nat
  w : Nat
  t : Nat

def before (s : Slice) := [s.u,s.v,s.w,s.t,0,0,0,0]
def after (r : Row) (s : Slice) :=
  [0,r.b*s.u,r.c*s.u,r.c*s.v+r.b*s.w,r.a*s.u,r.a*s.v,r.a*s.w,r.a*s.t]

def energy (x : List Nat) := (x.map fun t => t^2).sum

theorem cs (a b x y : Nat) :
    (a*x+b*y)^2 ≤ (a^2+b^2)*(x^2+y^2) := by
  have h : 2*(a*y)*(b*x) ≤ (a*y)^2+(b*x)^2 := by
    rcases Nat.le_total (a*y) (b*x) with h|h
    · obtain ⟨d,hd⟩ := Nat.exists_eq_add_of_le h
      rw [hd]
      grind
    · obtain ⟨d,hd⟩ := Nat.exists_eq_add_of_le h
      rw [hd]
      grind
  have e : (a*x+b*y)^2+((a*y)^2+(b*x)^2) =
      (a^2+b^2)*(x^2+y^2)+2*(a*y)*(b*x) := by grind
  omega

theorem fresh (r : Row) (s : Slice) :
    energy (after r s) ≤ size r * energy (before s) := by
  have h := cs r.c r.b s.v s.w
  simp only [after, before, energy, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, size]
  have e : (0:Nat)^2 + (r.b*s.u)^2 + (r.c*s.u)^2 +
      (r.c^2+r.b^2)*(s.v^2+s.w^2)+(r.a*s.u)^2+(r.a*s.v)^2+
      (r.a*s.w)^2+(r.a*s.t)^2+(r.c^2+r.b^2)*s.t^2 =
      (r.a^2+r.b^2+r.c^2)*(s.u^2+s.v^2+s.w^2+s.t^2) := by grind
  simp only [Nat.zero_pow (by decide : 0 < 2), Nat.add_zero, Nat.zero_add, ← Nat.add_assoc] at *
  omega

theorem many (r : Row) (ss : List Slice) :
    energy (ss.flatMap (after r)) ≤ size r * energy (ss.flatMap before) := by
  induction ss with
  | nil => simp [energy]
  | cons s ss ih =>
    simp only [List.flatMap_cons, energy, List.map_append, List.sum_append, Nat.mul_add]
    exact Nat.add_le_add (fresh r s) ih

theorem reindex {x y : List Nat} (p : x.Perm y) : energy x = energy y :=
by
  induction p with
  | nil => rfl
  | cons _ _ ih => simp only [energy, List.map_cons,List.sum_cons] at *; omega
  | swap => simp only [energy,List.map_cons,List.sum_cons]; omega
  | trans _ _ h k => exact h.trans k

-- Reindexing is allowed on either side of a sliced transfer.
inductive Sweep : List Row → List Nat → List Nat → Prop
| stop (x : List Nat) : Sweep [] x x
| step {rs : List Row} {x y z : List Nat} (r : Row) (ss : List Slice)
    (pin : x.Perm (ss.flatMap before)) (pout : y.Perm (ss.flatMap (after r)))
    (next : Sweep rs y z) : Sweep (r::rs) x z

theorem sweepBound {rs : List Row} {x y : List Nat} (run : Sweep rs x y) :
    energy y ≤ (rs.map size).prod * energy x := by
  induction run with
  | stop => simp
  | @step rs x y z r ss pin pout _ ih =>
    have h := many r ss
    rw [← reindex pin, ← reindex pout] at h
    rw [List.map_cons,List.prod_cons,Nat.mul_comm (size r),Nat.mul_assoc]
    exact Nat.le_trans ih (Nat.mul_le_mul_left _ h)

def dot : List Nat → List Nat → Nat
| a::x,b::y => a*b + dot x y
| _,_ => 0

theorem dotBound (x y : List Nat) : dot x y ^ 2 ≤ energy x * energy y := by
  induction x generalizing y with
  | nil => simp [dot]
  | cons a x ih =>
    cases y with
    | nil => simp [dot]
    | cons b y =>
      have h := ih y
      have t := Nat.mul_le_mul_left ((a*b)^2) h
      have v : 2*(a*b)*(dot x y) ≤ a^2*energy y + b^2*energy x := by
        apply Nat.le_of_not_gt
        intro h'
        have u := Nat.mul_lt_mul_of_lt_of_lt h' h'
        have l : 4*(a^2*energy y)*(b^2*energy x) ≤ (a^2*energy y+b^2*energy x)^2 := by
          have j := cs 1 1 (a^2*energy y) (b^2*energy x)
          simp only [Nat.one_mul,Nat.one_pow] at j
          grind
        grind
      simp only [dot,energy,List.map_cons,List.sum_cons] at *
      grind

theorem join {L R : List Row} {x y u v : List Nat}
    (l : Sweep L u x) (r : Sweep R v y) (hl : energy u = 1) (hr : energy v = 1) :
    dot x y ^ 2 ≤ (L.map size).prod * (R.map size).prod := by
  have a := sweepBound l
  have b := sweepBound r
  rw [hl, Nat.mul_one] at a
  rw [hr, Nat.mul_one] at b
  exact Nat.le_trans (dotBound _ _) (Nat.mul_le_mul a b)
#print axioms fresh
#print axioms join
end Fresh
