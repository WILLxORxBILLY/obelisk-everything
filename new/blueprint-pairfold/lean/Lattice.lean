import History

/-! Arithmetic precision of the accepted decoder. -/
namespace PF
set_option autoImplicit false
set_option maxRecDepth 8000
set_option maxHeartbeats 4000000

def center (n : Int) := (n + 32) % 64 - 32

theorem reduce3 (n : Int) : (43*(3*n)) % 64 = n % 64 := by omega
theorem reduce4 (n : Int) : (4*n) % 256 / 4 = n % 64 := by omega
theorem narrow (x y : Int) : (x%64 - y%64)%64 = (x-y)%64 := by omega
theorem wide (x y : Int) : (x%256 - y%256)%256 = (x-y)%256 := by omega
theorem shifted (x : Int) (h : -24 ≤ x ∧ x ≤ 24) : center x = x := by
  unfold center
  omega

/-- The circuit forms the residual modulo 64 except on the last tap. -/
def low (x : History) : History :=
  ⟨x.c11%64,x.c12%64,x.c13%64,x.c21%64,x.c22%64,x.c31%64,x.c32%64,x.c33%64,
   x.c41%64,x.c42%256⟩

def decode64 (x : History) : Hidden :=
  let r := low x
  ⟨center r.c11, center r.c21, center (r.c31-2*r.c11-3*r.c12),
   center (r.c41-r.c21-4*r.c22), center (r.c12-r.c11), center (r.c22-2*r.c21),
   center (4*r.c11+3*r.c12-3*r.c13-3*r.c31+r.c32),
   center (r.c11-r.c12+r.c13), center (4*r.c21-r.c41+r.c42/4),
   center (2*r.c31-3*r.c11-r.c32+43*r.c33)⟩

def small (x : Hidden) : Prop :=
  (-24 ≤ x.c12 ∧ x.c12 ≤ 24) ∧ (-24 ≤ x.c13 ∧ x.c13 ≤ 24) ∧
  (-24 ≤ x.c14 ∧ x.c14 ≤ 24) ∧ (-24 ≤ x.c15 ∧ x.c15 ≤ 24) ∧
  (-24 ≤ x.c23 ∧ x.c23 ≤ 24) ∧ (-24 ≤ x.c24 ∧ x.c24 ≤ 24) ∧
  (-24 ≤ x.c25 ∧ x.c25 ≤ 24) ∧ (-24 ≤ x.c34 ∧ x.c34 ≤ 24) ∧
  (-24 ≤ x.c35 ∧ x.c35 ≤ 24) ∧ (-24 ≤ x.c45 ∧ x.c45 ≤ 24)

theorem bounded (x r : Table) (p : nonnegative x) (q : nonnegative r)
    (a : mass x = 24) (b : mass r = 24) : small (coord (sub x r)) := by
  simp only [nonnegative,mass] at p q a b
  simp only [small,coord,sub]
  repeat' apply And.intro
  all_goals omega

theorem compact (u : Hidden) (h : small u) : decode64 (measure u) = u := by
  unfold small at h
  apply Hidden.ext <;> simp only [decode64,low,measure,center] <;> omega

theorem accepted (x r : Table) (p : nonnegative x) (q : nonnegative r)
    (a : mass x = 24) (b : mass r = 24) (h : noMargins (sub x r)) :
    plus r (mixed (decode64 (subtract (acquire x) (acquire r)))) = x := by
  rw [← acquire_sub, from_actual _ h, compact _ (bounded _ _ p q a b),from_prefix _ h]
  apply Table.ext <;> simp only [plus,sub] <;> omega

#print axioms reduce3
#print axioms reduce4
#print axioms narrow
#print axioms wide
#print axioms shifted
#print axioms bounded
#print axioms compact
#print axioms accepted
end PF
