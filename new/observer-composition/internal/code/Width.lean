import Std
namespace Width
set_option autoImplicit false

-- Pair counts from successive hyperbolic splits. t is the number of planes.
def entries (t : Nat) := t * (2*t-1)
def all (t : Nat) := 2 ^ (entries t)
def forms : Nat → Nat
  | 0 => 1
  | t+1 => forms t * (2*4^t-1) * 4^t
def readers (t : Nat) := (4^t + 2^t)/2
def joint (t : Nat) := forms t * readers t

theorem next (t : Nat) : all (t+1) = all t * (2*4^t*4^t) := by
  have q : entries (t+1) = entries t + (1+2*t+2*t) := by
    cases t with
    | zero => rfl
    | succ k =>
      unfold entries
      rw [show 2*(k+1+1)-1 = 2*k+3 by omega,show 2*(k+1)-1 = 2*k+1 by omega]
      grind
  unfold all
  rw [q,Nat.pow_add,Nat.pow_add,Nat.pow_add,Nat.pow_mul]

theorem margin (x : Nat) (p : x ≥ 4) :
    (4*x+4) * (2*x*x) ≤ (x+4)*(4*(2*x-1)*x) := by
  obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le p
  rw [show 2*(4+k)-1=7+2*k by omega]
  grind

theorem mass (t : Nat) (h : 1 ≤ t) :
    (4^t+4) * all t ≤ 4 * 4^t * forms t := by
  induction t with
  | zero => omega
  | succ t ih =>
    cases t with
    | zero => decide
    | succ t =>
      let x := 4^(t+1)
      have hx : x ≥ 4 := Nat.pow_le_pow_right (by decide : 4>0) (show 1 ≤ t+1 by omega)
      have e := ih (by omega)
      rw [Nat.pow_succ 4 (t+1), next, forms]
      change (x*4+4) * (all (t+1) * (2*x*x)) ≤
        4*(x*4)*(forms (t+1)*(2*x-1)*x)
      calc
        _ = ((4*x+4)*(2*x*x)) * all (t+1) := by grind
        _ ≤ ((x+4)*(4*(2*x-1)*x)) * all (t+1) :=
          Nat.mul_le_mul_right _ (margin x hx)
        _ = ((x+4)*all (t+1))*(4*(2*x-1)*x) := by grind
        _ ≤ (4*x*forms (t+1))*(4*(2*x-1)*x) := Nat.mul_le_mul_right _ e
        _ = _ := by grind

theorem floor (t : Nat) (h : 1 ≤ t) : all t < 4 * forms t := by
  have p : 0 < all t := Nat.two_pow_pos _
  apply Nat.lt_of_mul_lt_mul_right (a:=4^t)
  calc
    _ < (4^t+4)*all t := by rw [Nat.mul_comm (all t)]; exact Nat.mul_lt_mul_of_pos_right (by omega) p
    _ ≤ 4 * 4^t * forms t := mass t h
    _ = _ := by grind

theorem ceiling (t : Nat) (h : 2 ≤ t) : 16 * forms t ≤ 7 * all t := by
  induction t with
  | zero => omega
  | succ t ih =>
    by_cases r : t=1
    · subst t; decide
    have e := ih (by omega)
    rw [next,forms]
    calc
      _ = (16 * forms t) * ((2*4^t-1)*4^t) := by grind
      _ ≤ (7 * all t) * ((2*4^t-1)*4^t) := Nat.mul_le_mul_right _ e
      _ ≤ (7 * all t) * ((2*4^t)*4^t) :=
        Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ (Nat.sub_le _ _))
      _ = _ := by grind

theorem count (t : Nat) (h : t ≥ 1) : 2 * readers t = 4^t + 2^t := by
  cases t with
  | zero => omega
  | succ t => unfold readers; rw [Nat.pow_succ,Nat.pow_succ 2]; omega

theorem bounds (t : Nat) (h : 3 ≤ t) :
    all t * 4^t < 8 * joint t ∧ 4 * joint t ≤ all t * 4^t := by
  have half := count t (by omega)
  have p : 0 < 4^t := Nat.pow_pos (by decide)
  have f : 8 * 2^t ≤ 4^t := by
    have h8 := Nat.pow_le_pow_right (by decide : 2>0) h
    have h4 : 4^t = 2^t*2^t := by rw [←Nat.mul_pow]
    rw [h4]
    exact Nat.mul_le_mul_right _ h8
  constructor
  · calc
      _ < (4 * forms t) * 4^t := Nat.mul_lt_mul_of_pos_right (floor t (by omega)) p
      _ ≤ (4 * forms t) * (2 * readers t) := Nat.mul_le_mul_left _ (by omega)
      _ = _ := by unfold joint; grind
  · apply Nat.le_of_mul_le_mul_right (c:=64) _ (by decide)
    calc
      _ = (16 * forms t) * (8 * (2 * readers t)) := by unfold joint; grind
      _ ≤ (7 * all t) * (9 * 4^t) := Nat.mul_le_mul (ceiling t (by omega)) (by omega)
      _ = all t * 4^t * 63 := by grind
      _ ≤ _ := Nat.mul_le_mul_left _ (by decide)

theorem sharp (t : Nat) (h : 3 ≤ t) :
    2^(entries t + 2*t - 3) < joint t ∧ joint t ≤ 2^(entries t + 2*t - 2) := by
  have e : all t * 4^t = 2^(entries t + 2*t) := by
    rw [Nat.pow_add,Nat.pow_mul]; rfl
  obtain ⟨lo,hi⟩ := bounds t h
  rw [e] at lo hi
  constructor
  · apply Nat.lt_of_mul_lt_mul_left (a:=2^3)
    rw [←Nat.pow_add,show 3+(entries t+2*t-3)=entries t+2*t by omega]
    exact lo
  · apply Nat.le_of_mul_le_mul_left (c:=2^2) _ (by decide)
    rw [←Nat.pow_add,show 2+(entries t+2*t-2)=entries t+2*t by omega]
    exact hi

theorem four : joint 2 = 280 ∧ 2^8 < joint 2 ∧ joint 2 ≤ 2^9 := by decide
theorem six : joint 3 = 499968 ∧ 2^18 < joint 3 ∧ joint 3 ≤ 2^19 := by decide
#print axioms margin
#print axioms mass
#print axioms floor
#print axioms ceiling
#print axioms sharp
#print axioms four
#print axioms six
end Width
