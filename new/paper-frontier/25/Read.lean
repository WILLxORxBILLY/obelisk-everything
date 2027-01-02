import Std
namespace Read

-- External path cost certificates for a binary tree of height at most 11.
-- Per-depth contributions to Kraft after scaling by 2048.
def mass (d : Nat) := 2^(11-d)
theorem deep (d : Nat) (hd : d ≤ 11) : 12 ≤ 1*d + mass d := by
  unfold mass
  match d with
  | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 => decide
  | _ + 12 => omega

-- The tangent to Kraft at depths k and k+1.
theorem envelope (ds : List Nat) (k h : Nat) (valid : ∀ d ∈ ds, h ≤ k*d + mass d) :
    h*ds.length ≤ k*ds.sum + (ds.map mass).sum := by
  induction ds with
  | nil => simp
  | cons a as ih =>
    have p := valid a (by simp)
    have q := ih (by intro d hd; exact valid d (by simp [hd]))
    simp only [List.length_cons, List.sum_cons, List.map_cons, Nat.mul_add, Nat.mul_one]
    omega

theorem average (L R : List Nat) (l : L.length = 384) (r : R.length = 639)
    (left : (L.map mass).sum ≤ 1024) (right : (R.map mass).sum ≤ 1024)
    (height : ∀ d ∈ L++R, d ≤ 11) :
    10356 ≤ L.sum + R.sum := by
  have hl := envelope L 2 22 (by
    intro d hd
    have m := height d (by simp [hd])
    unfold mass
    match d with
    | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 => decide
    | _ + 12 => omega)
  have hr := envelope R 1 12 (by
    intro d hd
    exact deep d (height d (by simp [hd])))
  omega

theorem witness : 9*128 + 10*641 + 11*254 = 10356 ∧
    128*4 + 641*2 + 254 = 2048 ∧ 2^9 < 639 := by decide +kernel

-- An eleven-column binary code of length 1023 cannot have weight 384 per test.
theorem fixed (counts : Nat → Nat) (h0 : counts 0 ≤ 1)
    (h1 : counts 1 ≤ 11) (h2 : counts 2 ≤ 55)
    (h3 : counts 3 ≤ 165) (h4 : counts 4 ≤ 330)
    (deficit : 5*1023 ≤ 11*384 + 5*counts 0 + 4*counts 1 + 3*counts 2 +
      2*counts 3 + counts 4) : False := by omega

#print axioms average
#print axioms fixed
end Read
