import Std
namespace Marker
-- 0 for an unshifted marker, 2 and 4 for its two neighbors.
def visits : List (Nat × Nat) :=
  [(20,4),(23,4),(29,4),(37,4),(52,2),(56,2),
   (56,4),(59,4),(66,4),(74,4),(80,2),(83,2)]
def pairs : List (Nat × Nat) :=
  [(9,57),(13,53),(61,21),(24,22),(28,30),(38,36),
   (42,82),(65,67),(75,73),(79,81)]
def shift (i : Nat) :=
  (visits.filter (fun p => decide (p.1 ≤ i))).foldl
    (fun m p => m ^^^ p.2) 0
def good : List (Nat × Nat) → Nat → Bool
  | [],m => m == 0
  | (_,a)::l,m => (m == 0 || m == a) && good l (m ^^^ a)
def signed (n : Nat) := decide (n % 4 = 0)
set_option maxRecDepth 4096
set_option maxHeartbeats 4000000
theorem motion : good visits 0 = true ∧
    signed visits.length = true ∧ shift 60 = 0 ∧
    signed (visits.filter (fun p => decide (p.1 < 60))).length = true := by decide +kernel
theorem readout :
    pairs.all (fun p => (shift p.1 == 0) && (shift p.2 != 0)) = true := by decide +kernel
theorem signedPrice (n : Nat) (h : 10 ≤ n) (q : n % 4 = 0) : 12 ≤ n := by omega
theorem toggle (x m d : Bool) :
    ((x ^^ m) ^^ d) = (x ^^ (m ^^ d)) := by
  cases x <;> cases m <;> cases d <;> decide

-- No anonymous actor may be moved by an input stabilizer.
theorem rigidity {V A : Type} (f : V → A) (g : V → V) (h : A → A)
    (x : V) (fix : g x = x) (eq : ∀ y, f (g y) = h (f y)) :
    h (f x) = f x := by rw [← eq,fix]
-- Equal observed deterministic states lead to equal commands at every depth.
theorem future {V A : Type} (update : V → V) (act : V → A)
    (x y : V) (h : x = y) (n : Nat) :
    act (Nat.rec x (fun _ v => update v) n) =
    act (Nat.rec y (fun _ v => update v) n) := by subst y; rfl
#print axioms motion
#print axioms readout
#print axioms signedPrice
#print axioms toggle
#print axioms rigidity
#print axioms future
end Marker
