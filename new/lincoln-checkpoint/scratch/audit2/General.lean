/-
General.lean (auditor's own). How little M1, M2, U1 and U3 use.
`br` is ANY operation that distributes over + on both sides and gives nothing on (P, P). It need not come from an
associative product, need not satisfy the Jacobi rule, and nothing here mentions qubits. Lean 4.15.0 core.
-/
namespace General
class Alt (M : Type) extends Add M, Zero M where
  comm : ∀ a b : M, a + b = b + a
  assoc : ∀ a b c : M, a + b + c = a + (b + c)
  zadd : ∀ a : M, 0 + a = a
  br : M → M → M
  brL : ∀ a b c, br (a + b) c = br a c + br b c
  brR : ∀ a b c, br a (b + c) = br a b + br a c
  br0L : ∀ a, br 0 a = 0
  br0R : ∀ a, br a 0 = 0
  same : ∀ a, br a a = 0
open Alt
variable {M : Type} [Alt M] {N W : Type}
instance : Std.Commutative (α := M) (· + ·) := ⟨comm⟩
instance : Std.Associative (α := M) (· + ·) := ⟨assoc⟩
theorem addz (a : M) : a + 0 = a := by rw [comm, zadd]
variable (other : W → W → Bool) (prod : W → W → W) (v : W → M)
/-- items: (name of the start item it descends from as target, word) -/
def row (i : N × W) : List (N × W) → List (N × W)
  | [] => []
  | j :: js => if other i.2 j.2 then (j.1, prod i.2 j.2) :: row i js else row i js
def traces : List (N × W) → List (N × W) → List (N × W)
  | [], _ => []
  | i :: is, L => row other prod i L ++ traces is L
def run (st : List (N × W)) : Nat → List (N × W)
  | 0 => st
  | n + 1 => st ++ traces other prod (run st n) (run st n)
def tot (f : N → Bool) : List (N × W) → M
  | [] => 0
  | j :: js => (if f j.1 then v j.2 else 0) + tot f js
def all : N → Bool := fun _ => true
/-- a trace of an other pair is read as the bracket, and silent items have bracket nothing -/
structure Reads : Prop where
  pos : ∀ p q, other p q = true → v (prod p q) = br (v p) (v q)
  neg : ∀ p q, other p q = false → br (v p) (v q) = 0
variable {other prod v}
theorem tot_app (f : N → Bool) : ∀ A B : List (N × W), tot v f (A ++ B) = tot v f A + tot v f B
  | [], _ => (zadd _).symm
  | a :: A, B => by show _ + tot v f (A ++ B) = _; rw [tot_app f A B, ← assoc]; rfl
theorem row_tot (H : Reads other prod v) (f : N → Bool) (i : N × W) : ∀ L, tot v f (row other prod i L) = br (v i.2) (tot v f L)
  | [] => (br0R _).symm
  | j :: js => by
      have ih := row_tot H f i js
      cases o : other i.2 j.2
      · have z := H.neg _ _ o
        by_cases c : f j.1 = true <;> simp only [row, o, tot, if_true, if_false, Bool.false_eq_true, brR, ih, c, z, br0R, zadd]
      · have z := H.pos _ _ o
        by_cases c : f j.1 = true <;> simp only [row, o, tot, if_true, if_false, Bool.false_eq_true, brR, ih, c, z, br0R, zadd]
theorem traces_tot (H : Reads other prod v) (f : N → Bool) (L : List (N × W)) : ∀ K, tot v f (traces other prod K L) = br (tot v all K) (tot v f L)
  | [] => (br0L _).symm
  | i :: is => by simp only [traces, tot_app, row_tot H, traces_tot H f L is, tot, all, if_true, brL]
/-- M1 / U1 -/
theorem total_kept (H : Reads other prod v) (st : List (N × W)) : ∀ n, tot v all (run other prod st n) = tot v all st
  | 0 => rfl
  | n + 1 => by rw [run, tot_app, traces_tot H, same, addz]
/-- M2 / U1 -/
theorem motion (H : Reads other prod v) (st : List (N × W)) (f : N → Bool) (n : Nat) :
    tot v f (run other prod st (n + 1)) = tot v f st + br (tot v all st) (tot v f (run other prod st n)) := by
  rw [run, tot_app, traces_tot H, total_kept H]
/-- U3, forward half: two starts with the same whole total and the same part total evolve alike, whatever is inside. -/
theorem two_totals_fix_it (H : Reads other prod v) {N' : Type} (st : List (N × W)) (st' : List (N' × W)) (f : N → Bool) (f' : N' → Bool)
    (w : tot v all st = tot v all st') (p : tot v f st = tot v f' st') : ∀ n, tot v f (run other prod st n) = tot v f' (run other prod st' n)
  | 0 => p
  | n + 1 => by rw [motion H, motion H, w, p, two_totals_fix_it H st st' f f' w p n]
#print axioms total_kept
#print axioms motion
#print axioms two_totals_fix_it
end General
