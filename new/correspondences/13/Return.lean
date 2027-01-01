import Std
namespace Junction
set_option maxHeartbeats 8000000
-- Fixed second parent. A relative comparison cancels all stable offsets
-- exactly when the response is injective in the first sign.
def Binds (b : Bool → Bool) := ∀ s d, (b s ^^ b (s ^^ d)) = d
theorem bind_iff (b : Bool → Bool) : Binds b ↔ b false ≠ b true := by
  constructor
  · intro h e
    have k := h false true
    simp [e] at k
  · intro h s d
    cases s <;> cases d <;> cases p : b false <;> cases q : b true <;>
      simp_all
theorem classify (b : Bool → Bool → Bool)
    (h : ∀ s t u v, b (s ^^ u) (t ^^ v) = (b s t ^^ u ^^ v))
    (x y : Bool) : b x y = (b false false ^^ x ^^ y) := by
  simpa using h false false x y
theorem drift (s a c e d : Bool) :
   ((s ^^ a ^^ c) ^^ ((s ^^ d) ^^ a ^^ (c ^^ e))) = (d ^^ e) := by
  decide +revert +kernel
theorem align (initial measured late : Bool) :
    ((initial ^^ measured ^^ late) ^^ (!measured) ^^ true) =
      (initial ^^ late) := by decide +revert +kernel
theorem centralGuard (s t f : Bool) :
    ((s ^^ t ^^ f) ^^ t) = (s ^^ f) := by decide +revert +kernel
theorem delayed (s a f : Bool) :
  ((s ^^ a) ^^ (s ^^ f ^^ a)) = f := by decide +revert +kernel
theorem temporal (s d : Bool) : (s ^^ (s ^^ d)) = d := by decide +revert +kernel
theorem no_last (r : Bool → Bool) (v : Bool) :
    ¬ (r v = false ∧ r v = true) := by simp_all
def scan : List Bool → Bool → List Bool
 | [], _ => []
 | d::ds, t => (t ^^ d) :: scan ds (t ^^ d)
def differences : List Bool → Bool → List Bool
 | [], _ => []
 | t::ts, s => (s ^^ t) :: differences ts t
theorem recover (ds : List Bool) (t : Bool) :
    differences (scan ds t) t = ds := by
  induction ds generalizing t with
  | nil => rfl
  | cons d ds ih =>
    have h : (t ^^ (t ^^ d)) = d := temporal t d
    simp [scan,differences,h,ih]
-- A tested atomic close either succeeds, or consumes one attempt.
-- Initial read forced negative. Every later failure consumes a new fault.
def failures : List Bool → Nat
 | [] => 0
 | false::_ => 0
 | true::l => 1 + failures l
theorem bounded (l : List Bool) : failures l ≤ l.count true := by
  induction l with
  | nil => simp [failures]
  | cons b l ih =>
    cases b <;> simp [failures] <;> omega
theorem tight (n : Nat) : failures (List.replicate n true) = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [List.replicate_succ, failures, ih, Nat.add_comm]
#print axioms bind_iff
#print axioms classify
#print axioms drift
#print axioms align
#print axioms centralGuard
#print axioms delayed
#print axioms temporal
#print axioms no_last
#print axioms recover
#print axioms bounded
#print axioms tight
end Junction

namespace Clean
-- h counts H incidences in the k birth rows. u counts singleton columns
-- outside H. excess sums (weight minus 2) for columns of weight >= 2.
theorem lower (k h u excess : Nat)
    (budget : 3*k = h + u + 2*(4+k-u) + excess)
    (need : 4 ≤ h) (units : u ≤ k)
    (noSaturation : u = k → h = 4 → 1 ≤ excess) : 7 ≤ k := by
  by_cases e : u = k
  · have := noSaturation e
    by_cases f : h = 4
    · have := noSaturation e f
      omega
    omega
  · omega
-- Target blind locator plus one responsive check
theorem decode (t a : Bool) : ((t ^^ a) ^^ a) = t := by decide +revert +kernel
theorem alias_pair (partner child : Bool) :
    ((!partner) ^^ child) = (partner ^^ (!child)) := by decide +revert +kernel
theorem labelE : [6,1,3,5,11,9,14,0,12,2,4,8,7,10,15,13].Nodup := by decide +kernel
theorem labelU : [6,9,5,3,11,13,15,0,1,2,4,8,7,10,12,14].Nodup := by decide +kernel
#print axioms lower
#print axioms decode
#print axioms alias_pair
#print axioms labelE
#print axioms labelU
end Clean
