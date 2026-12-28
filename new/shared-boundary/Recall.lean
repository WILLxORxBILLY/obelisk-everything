import Routing
open ObeliskUnified ObeliskDictionary ObeliskBridge Preservation Routing
namespace Recall
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable (a q : P n)
variable (seen : ∃ x, pairD D q x = true)
  (diff : ¬ ∀ x, pairD D a x = pairD D q x)
  (quiet : pairD D a q = false)

-- The same turn cannot change a silently responding comparison later.
include sym diag in
theorem stuck (s x : P n) (h : pairD D a x = false)
    (e : pairD D a (turnProfile D s x) = false) :
    pairD D a (turnProfile D s (turnProfile D s x)) = false := by
  have same : pairD D s (turnProfile D s x) = pairD D s x := by
    rw [shift,pairD_self D sym diag]; simp
  rw [shift,same,e,← h]
  exact (shift D a s x).symm.trans (e.trans h.symm)

-- Count indexes the analysis, and is never supplied to the selector.
def stream (f : Bool → P n) (x : P n) : Nat → Bool
  | 0 => pairD D a x
  | k+1 => stream f (turnProfile D (f (pairD D a x)) x) k

include sym diag in
theorem constant (f : Bool → P n) (x : P n) (h : pairD D a x = false)
    (e : pairD D a (turnProfile D (f false) x) = false) (k : Nat) :
    stream D a f x k = false := by
  induction k generalizing x with
  | zero => exact h
  | succ k ih =>
    rw [stream,h]
    exact ih _ e (stuck D sym diag a _ _ h e)

include sym diag seen diff quiet in
theorem blind_forever (f : Bool → P n) :
    ¬ Covers (stream D a f) (pairD D q) := by
  obtain ⟨x,h,yes,e⟩ := twin D sym diag a q seen diff quiet (f false)
  let z : P n := fun _ => false
  have zero : pairD D a z = false := zero_read _ _
  have step : pairD D a (turnProfile D (f false) z) = false := by
    unfold z
    rw [shift,zero_read,zero_read]; rfl
  intro ok
  have bad := ok x z (funext fun k => (constant D sym diag a f x h e k).trans
    (constant D sym diag a f z zero step k).symm)
  exact Bool.noConfusion (yes.symm.trans (bad.trans (zero_read D q)))

-- More generally a deterministic peer which never varies its own offered
-- actor on an all-false input stays blind on a pair of origins forever.
variable (f : Expr (P n) Bool)
include sym diag in
theorem same_peer (s : P n) (b : f.S)
    (fixed : ∀ k, f.put (f.after b (List.replicate k false)) = s)
    (x : P n) (hx : pairD D a x = false) (e : pairD D a (turnProfile D s x) = false)
    (k : Nat) :
    ((endpoint D a).meets f k (x,b)).2 = f.after b (List.replicate k false) := by
  induction k generalizing b x with
  | zero => rfl
  | succ k ih =>
    have start : f.put b = s := fixed 0
    have later : ∀ j, f.put (f.after (f.take b false) (List.replicate j false)) = s :=
      fun j => by simpa only [List.replicate_succ,Expr.after] using fixed (j+1)
    rw [List.replicate_succ,Expr.after]
    change ((endpoint D a).meets f k (turnProfile D (f.put b) x, f.take b (pairD D a x))).2 = _
    rw [hx,start]
    exact ih _ later _ e (stuck D sym diag a _ _ hx e)

-- Any peer able to distinguish the original q across the whole bank, even
-- granted its entire state history for the test, must change its offer on
-- the all-false history. The zero origin realizes this very history.
include sym diag seen diff quiet in
theorem must_vary (b : f.S)
    (ok : Covers (fun x => fun k => ((endpoint D a).meets f k (x,b)).2) (pairD D q)) :
    ∃ k, f.put (f.after b (List.replicate k false)) ≠ f.put b := by
  apply Classical.byContradiction
  intro none
  have fixed : ∀ k, f.put (f.after b (List.replicate k false)) = f.put b :=
    fun k => Classical.byContradiction (fun bad => none ⟨k,bad⟩)
  obtain ⟨x,h,yes,e⟩ := twin D sym diag a q seen diff quiet (f.put b)
  let z : P n := fun _ => false
  have step : pairD D a (turnProfile D (f.put b) z) = false := by
    unfold z
    rw [shift,zero_read,zero_read]; rfl
  have bad := ok x z (funext fun k => (same_peer D sym diag a f _ b fixed x h e k).trans
    (same_peer D sym diag a f _ b fixed z (zero_read D a) step k).symm)
  exact Bool.noConfusion (yes.symm.trans (bad.trans (zero_read D q)))

#print axioms stuck
#print axioms constant
#print axioms blind_forever
#print axioms same_peer
#print axioms must_vary
end Recall
