-- Core Lean 4.15. Slots are profiles on the two-port alternating plane.
abbrev Slot := Bool × Bool
def hit (a x : Slot) := (a.1 && x.2) ^^ (a.2 && x.1)
def add (a x : Slot) : Slot := (a.1 ^^ x.1, a.2 ^^ x.2)
def tr (a x : Slot) := if hit a x then add x a else x
def cross (p : Slot × Slot) := (tr p.1 p.2,p.1)

theorem planeYB (a b c : Slot) : tr (tr a b) (tr a c) = tr a (tr b c) := by
  rcases a with ⟨u,v⟩
  rcases b with ⟨w,x⟩
  rcases c with ⟨y,z⟩
  revert u v w x y z
  decide

theorem pureVisible (a x : Slot) :
    cross (cross (a,x)) = (a,x) ↔ hit a x = false := by
  rcases a with ⟨u,v⟩
  rcases x with ⟨y,z⟩
  revert u v y z
  decide

theorem cubeStabilizes (a x : Slot) :
    hit a x = true → cross (cross (cross (a,x))) = (a,x) := by
  rcases a with ⟨u,v⟩
  rcases x with ⟨y,z⟩
  revert u v y z
  decide

def enc (x : Fin 3) : Slot := (x != 0, x != 1)
theorem fox (a x : Fin 3) : tr (enc a) (enc x) = enc (2*a-x) := by
  revert a x
  decide

-- An arbitrary degree-four class on the Klein datum.
def gauge (p q : Bool) (g h : Slot) :=
  (p && ((g.1 && h.2) ^^ (h.1 && h.2 && g.2))) ^^
  (q && ((g.2 && h.1) ^^ (h.1 && h.2 && g.1)))
theorem klein (p q : Bool) :
    let x : Slot := (true,false)
    let y : Slot := (false,true)
    (gauge p q y x, gauge p q x y, gauge p q x (add x y)) = (q,p,p ^^ q) := by
  cases p <;> cases q <;> decide

-- Last numerical bottleneck in the prime dimension argument.
theorem squeeze (p t N k : Int) (lo : 5 ≤ p) (ht : 0 < t) (hn : 0 < N)
    (hk : 1 ≤ k*k) (disc : t*t-4*N = p*(k*k))
    (bound : (t-2)*(t-2)+p*(k*k) ≤ p+1) : p = 5 ∧ t = 3 ∧ N = 1 := by
  have h := Int.mul_le_mul_of_nonneg_left hk (show 0 ≤ p by omega)
  have h3 : t ≤ 3 := by
    by_cases he : t ≤ 3
    · exact he
    have hh := Int.mul_le_mul_of_nonneg_left (show 2 ≤ t-2 by omega) (show 0 ≤ t-2 by omega)
    omega
  have hh := Int.mul_le_mul_of_nonneg_left h3 (show 0 ≤ t by omega)
  omega

-- Degree-weight bound in the induction on the last variable.
theorem productSix (a b c : Nat) (ha : a ≤ 2) (hb : b ≤ 2) (hc : c ≤ 2)
    (hs : 3 ≤ a+b+c) : 6 ≤ (1+a)*(1+b)*(1+c) := by
  have A : a=0 ∨ a=1 ∨ a=2 := by omega
  have B : b=0 ∨ b=1 ∨ b=2 := by omega
  have C : c=0 ∨ c=1 ∨ c=2 := by omega
  rcases A with rfl|rfl|rfl <;> rcases B with rfl|rfl|rfl <;>
    rcases C with rfl|rfl|rfl <;> first | decide | omega

#print axioms planeYB
#print axioms pureVisible
#print axioms cubeStabilizes
#print axioms fox
#print axioms klein
#print axioms squeeze
#print axioms productSix
