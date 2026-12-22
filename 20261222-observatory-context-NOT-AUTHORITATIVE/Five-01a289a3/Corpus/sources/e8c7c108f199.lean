import Decision

namespace Diminishing
open Precision Visibility
def price (n : ℕ) := 2 * exponent (3*n)
def radius (n : ℕ) (b : Bool) := 3*n + (if b then 2 else 1)
def code : List Bool → ℕ
  | [] => 0
  | b::w => 2 * exponent (radius w.length b) - code w

theorem inc : StrictMono exponent := strictMono_nat_of_lt_succ grows

theorem splitFib (k : ℕ) :
    exponent (k+2) = exponent (k+1) + exponent k := by
  unfold exponent
  rw [@Nat.fib_add_two (k+2),Nat.add_comm]

def cap (n : ℕ) := 2 * Nat.fib (3*n+1)
theorem capStep (n : ℕ) : cap (n+1) = 2*exponent (3*n+2) := by
  unfold cap exponent
  rw [show 3*(n+1)+1=3*n+2+2 by omega]

theorem low (n : ℕ) : 2*exponent (3*n+1) = price n + cap n := by
  unfold price cap exponent
  rw [show 3*n+1+2=3*n+3 by omega, @Nat.fib_add_two (3*n+1)]
  rw [show 3*n+1+1=3*n+2 by omega]; ring

theorem upper (w : List Bool) : code w ≤ cap w.length := by
  cases w with
  | nil => simp [code]
  | cons b w =>
    rw [List.length_cons,capStep,code]
    have : exponent (3*w.length+1) < exponent (3*w.length+2) := grows _
    cases b <;> simp [radius]; omega

theorem strict (w : List Bool) : code w < price w.length := by
  cases w with
  | nil => decide
  | cons b w =>
    apply lt_of_le_of_lt (upper _)
    rw [List.length_cons,capStep,price]
    exact Nat.mul_lt_mul_of_pos_left (inc (by omega)) (by decide)

theorem lower (w : List Bool) (b : Bool) : price w.length ≤ code (b::w) := by
  have u := upper w
  have l := low w.length
  have g : exponent (3*w.length+1) < exponent (3*w.length+2) := grows _
  rw [code]
  cases b <;> simp [radius] <;> omega

theorem latest (w : List Bool) (b : Bool) :
    code (b::w) > 2 * exponent (3*w.length+1) ↔ b = true := by
  have h := strict w
  unfold price at h
  cases b <;> simp [code,radius,splitFib]; omega

theorem addback (w : List Bool) (b : Bool) :
    code (b::w) + code w = 2 * exponent (radius w.length b) := by
  have l := lower w b
  have h := strict w
  rw [code] at *
  omega

theorem length_eq {v w : List Bool} (e : code v = code w) :
    v.length = w.length := by
  have lt : ∀ x y : List Bool, x.length < y.length → code x < code y := by
    intro x y h
    cases y with
    | nil => simp at h
    | cons b r =>
      apply lt_of_lt_of_le (strict x)
      apply le_trans _ (lower r b)
      exact Nat.mul_le_mul_left _ (inc.monotone (by simp at h; omega))
  rcases lt_trichotomy v.length w.length with t|t|t
  · exact False.elim ((lt v w t).ne e)
  · exact t
  · exact False.elim ((lt w v t).ne e.symm)

theorem unique : Function.Injective code := by
  intro x
  induction x with
  | nil =>
    intro y e
    have l := length_eq e
    cases y <;> simp_all
  | cons b w ih =>
    intro y e
    have l := length_eq e
    cases y with
    | nil => simp at l
    | cons c v =>
      simp only [List.length_cons,Nat.succ.injEq] at l
      have same : b = c := by
        apply Bool.eq_iff_iff.mpr
        rw [← latest w b, ← latest v c,e,l]
      subst c
      have a := addback w b
      rw [e,l] at a
      rw [ih (Nat.add_left_cancel (a.trans (addback v b).symm))]

def mem (w : List Bool) : ℚ := (1/2 : ℚ)^code w

theorem update (w : List Bool) (b : Bool) :
    scale (radius w.length b)^2 / mem w = mem (b::w) := by
  have p : 0 < mem w := by unfold mem; positivity
  apply (div_eq_iff p.ne').mpr
  unfold scale mem
  rw [← pow_mul,← pow_add,addback,Nat.mul_comm]

theorem decreasing : StrictAnti (fun k : ℕ => (1/2 : ℚ)^k) := by
  apply strictAnti_nat_of_succ_lt
  intro k
  change (1/2 : ℚ)^(k+1) < (1/2 : ℚ)^k
  rw [pow_succ]
  have : 0 < (1/2 : ℚ)^k := by positivity
  linarith

theorem smaller (w : List Bool) (b : Bool) : mem (b::w) < mem w := by
  exact decreasing
    (lt_of_lt_of_le (strict w) (lower w b))

theorem exactRead : Rec mem id := by
  rw [Rec, Obelisk.recovery_iff_constant_on_fibres]
  intro x y h
  apply unique
  rcases lt_trichotomy (code x) (code y) with t|t|t
  · exact False.elim ((decreasing t).ne h.symm)
  · exact t
  · exact False.elim ((decreasing t).ne h)

end Diminishing

namespace Diminishing
open Precision
def mass (n : ℕ) := 2 * reserve (3*n)
def remaining (w : List Bool) := mem w + 2 * mass w.length + 8 * scale (3*w.length)
def inactive (w : List Bool) (b : Bool) := scale (radius w.length (!b))

-- Both directions of bank refinement are charged to the bit.
def work (w : List Bool) (b : Bool) : ℚ :=
  (mem w - mem (b::w)) + 2 * (mass w.length - mass (w.length+1)) + 4 * inactive w b

def total : List Bool → ℚ
  | [] => 0
  | b::w => total w + work w b

theorem decay {i j : ℕ} (h : i ≤ j) : scale j ≤ scale i := by
  unfold scale
  exact decreasing.antitone (inc.monotone h)

theorem drop (n : ℕ) : scale (3*(n+1)) ≤ scale (3*n)/2 :=
  (decay (show 3*n+1 ≤ 3*(n+1) by omega)).trans (shrinks _)

theorem advance (n : ℕ) :
    mass n - mass (n+1) =
      2 * ((scale (3*n) - scale (3*n+3)) +
      (scale (3*n+1) - scale (3*n+4)) +
      (scale (3*n+2) - scale (3*n+5))) := by
  unfold mass reserve
  rw [show 3*(n+1) = 3*n+3 by omega]
  ring

theorem limit (w : List Bool) : total w + remaining w ≤ 17/2 := by
  induction w with
  | nil => norm_num [total,remaining,mem,code,mass,reserve,scale,exponent,Nat.fib]
  | cons b w ih =>
    have hi : inactive w b ≤ scale (3*w.length) :=
      decay (by unfold radius; omega)
    have d := drop w.length
    rw [total,work,remaining,List.length_cons]
    unfold remaining at ih
    linarith

theorem finiteCost (w : List Bool) : total w < 17/2 := by
  have p : 0 < remaining w := by
    unfold remaining mem mass reserve scale
    positivity
  linarith [limit w]

-- Any effective first gate on the normalized seeds.
def coord : Fin 3 → ℚ × ℚ := ![(1,0),(0,1),(1,1)]
def chord2 (a b : ℚ × ℚ) :=
  (a.1*b.2-a.2*b.1)^2/((a.1^2+a.2^2)*(b.1^2+b.2^2))
theorem first : ∀ i j k : Fin 3, i ≠ j → i ≠ k → j ≠ k →
    (4:ℚ)/5 ≤ chord2 (coord k) (Access.act (coord i) (coord j) (coord k)) := by
  intro i j k ij ik jk
  fin_cases i <;> fin_cases j <;> fin_cases k <;> first | contradiction | norm_num [coord,chord2,Access.act,Access.det,Access.raw]

#print axioms exactRead
#print axioms update
#print axioms finiteCost
#print axioms first
end Diminishing

namespace Diminishing
def compress (e x : ℚ) := e/(x+2)
theorem contracting {e x y : ℚ} (he : 0 < e) (hx : -1 ≤ x) (hy : -1 ≤ y) :
    |compress e x - compress e y| ≤ e * |x-y| := by
  have a : 0 < x+2 := by linarith
  have b : 0 < y+2 := by linarith
  have h : compress e x - compress e y = e*(y-x)/((x+2)*(y+2)) := by
    unfold compress
    field_simp
    ring
  rw [h, abs_div,abs_mul,abs_of_pos he,abs_sub_comm y x,abs_of_pos (mul_pos a b)]
  exact div_le_self (by positivity) (one_le_mul_of_one_le_of_one_le (by linarith) (by linarith))

theorem fit (w : List Bool) {e : ℚ} (he : 0 < e) :
    e * (18 + total w) < 27 * e := by
  nlinarith [mul_lt_mul_of_pos_left (finiteCost w) he]
#print axioms contracting
#print axioms fit
end Diminishing

namespace Diminishing
theorem pairMove {x y a : ℚ} (hx : 0 ≤ x) (hy : 0 ≤ y) (ha : 0 ≤ a)
    (ux : x ≤ 1) (uy : y ≤ 1) (ua : a ≤ 1) :
    |(x-a)^2-(y-a)^2| ≤ 2 * |x-y| := by
  rw [show (x-a)^2-(y-a)^2 = (x+y-2*a)*(x-y) by ring,abs_mul]
  exact mul_le_mul_of_nonneg_right (abs_le.mpr ⟨by linarith,by linarith⟩) (abs_nonneg _)

#print axioms pairMove
end Diminishing
