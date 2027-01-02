/-
Reach.lean -- how far can an effect get? In the signed totals, at most one link of otherness per round.
Lean 4.15.0 core only. No `sorry`, no `native_decide`.
-/
namespace Reach
/-- totals: add, a bracket that distributes, gives nothing on (P, P), and obeys the product rule (true of PQ - QP) -/
class Tot (M : Type) extends Add M, Zero M where
  comm : ∀ a b : M, a + b = b + a
  assoc : ∀ a b c : M, a + b + c = a + (b + c)
  zadd : ∀ a : M, 0 + a = a
  br : M → M → M
  brL : ∀ a b c, br (a + b) c = br a c + br b c
  brR : ∀ a b c, br a (b + c) = br a b + br a c
  br0L : ∀ a, br 0 a = 0
  br0R : ∀ a, br a 0 = 0
  same : ∀ a, br a a = 0
  rule : ∀ s u w, br s (br u w) = br (br s u) w + br u (br s w)
open Tot
variable {M : Type} [Tot M] {N W : Type}
theorem addz (a : M) : a + 0 = a := by rw [comm, zadd]
variable (other : W → W → Bool) (prod : W → W → W) (v : W → M)
/-! ## The run: start, plus one trace for each ordered positive pair; an item carries the name of its start item as target -/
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
theorem kept (H : Reads other prod v) (st : List (N × W)) : ∀ n, tot v all (run other prod st n) = tot v all st
  | 0 => rfl
  | n + 1 => by rw [run, tot_app, traces_tot H, same, addz]
theorem motion (H : Reads other prod v) (st : List (N × W)) (f : N → Bool) (n : Nat) :
    tot v f (run other prod st (n + 1)) = tot v f st + br (tot v all st) (tot v f (run other prod st n)) := by
  rw [run, tot_app, traces_tot H, kept H]

/-! ## Distance. `d` counts links from the part: other things are at most one link further, and the part is at 0. -/
variable (other) in
def Links (st : List (N × W)) (d : N → Nat) : Prop := ∀ i, i ∈ st → ∀ j, j ∈ st → other i.2 j.2 = true → d i.1 ≤ d j.1 + 1
/-- two or more links away means silent to the whole part -/
theorem far_from_start (H : Reads other prod v) (st : List (N × W)) (d : N → Nat) (k : Links other st d) (f : N → Bool)
    (z : ∀ n, f n = true → d n = 0) (s : N × W) (hs : s ∈ st) (far : 2 ≤ d s.1) :
    ∀ L : List (N × W), (∀ j, j ∈ L → j ∈ st) → br (v s.2) (tot v f L) = 0
  | [], _ => br0R _
  | j :: js, h => by
      have ih := far_from_start H st d k f z s hs far js (fun x hx => h x (List.mem_cons_of_mem _ hx))
      simp only [tot, brR, ih, addz]
      by_cases c : f j.1 = true
      · have o : other s.2 j.2 = false := by
          cases o : other s.2 j.2
          · rfl
          · have := k s hs j (h j (List.mem_cons_self _ _)) o; have := z _ c; omega
        simp only [c, if_true, H.neg _ _ o]
      · simp only [c, if_false, br0R, Bool.false_eq_true]
theorem through (s T : M) (f : N → Bool) : ∀ L : List (N × W), (∀ j, j ∈ L → br (br s (v j.2)) T = 0) → br (br s (tot v f L)) T = 0
  | [], _ => by simp only [tot, br0R, br0L]
  | j :: js, h => by
      have ih := through s T f js (fun x hx => h x (List.mem_cons_of_mem _ hx))
      simp only [tot, brR, brL, ih, addz]
      by_cases c : f j.1 = true
      · simp only [c, if_true, h j (List.mem_cons_self _ _)]
      · simp only [c, if_false, br0R, br0L, Bool.false_eq_true]
/-- after n rounds a part is still silent to everything n + 2 or more links away -/
theorem silent_far (H : Reads other prod v) (st : List (N × W)) (d : N → Nat) (k : Links other st d) (f : N → Bool)
    (z : ∀ n, f n = true → d n = 0) : ∀ n, ∀ s, s ∈ st → n + 2 ≤ d s.1 → br (v s.2) (tot v f (run other prod st n)) = 0
  | 0, s, hs, far => far_from_start H st d k f z s hs far st (fun _ h => h)
  | n + 1, s, hs, far => by
      have ih := silent_far H st d k f z n
      rw [motion H, brR, far_from_start H st d k f z s hs (by omega) st (fun _ h => h), zadd, rule, ih s hs (by omega), br0R, addz]
      refine through _ _ all st (fun j hj => ?_)
      cases o : other s.2 j.2
      · rw [H.neg _ _ o, br0L]
      · have l := k s hs j hj o
        have a := rule (v s.2) (v j.2) (tot v f (run other prod st n))
        rw [ih j hj (by omega), ih s hs (by omega), br0R, br0R, addz] at a
        exact a.symm
/-- keep only what is within m links -/
def near (d : N → Nat) (m : Nat) : List (N × W) → List (N × W)
  | [] => []
  | j :: js => if d j.1 ≤ m then j :: near d m js else near d m js
theorem near_part (d : N → Nat) (m : Nat) (f : N → Bool) (z : ∀ n, f n = true → d n = 0) : ∀ L : List (N × W), tot v f (near d m L) = tot v f L
  | [] => rfl
  | j :: js => by
      by_cases c : d j.1 ≤ m
      · simp only [near, c, if_true, tot, near_part d m f z js]
      · have : f j.1 = false := by cases e : f j.1; rfl; have := z _ e; omega
        simp only [near, c, if_false, tot, this, Bool.false_eq_true, zadd, near_part d m f z js]
theorem near_acts (d : N → Nat) (m : Nat) (T : M) : ∀ L : List (N × W), (∀ j, j ∈ L → m + 1 ≤ d j.1 → br (v j.2) T = 0) →
    br (tot v all (near d m L)) T = br (tot v all L) T
  | [], _ => rfl
  | j :: js, h => by
      have ih := near_acts d m T js (fun x hx => h x (List.mem_cons_of_mem _ hx))
      by_cases c : d j.1 ≤ m
      · simp only [near, c, if_true, tot, all, brL]; rw [ih]
      · simp only [near, c, if_false, tot, all, if_true, brL, h j (List.mem_cons_self _ _) (by omega), zadd]
        exact ih
/-- **One link per round.** Up to round n, a part's signed total is the same as if everything more than n links away
had never been there. Any start, any number of pairs. -/
theorem one_link_per_round (H : Reads other prod v) (st : List (N × W)) (d : N → Nat) (k : Links other st d) (f : N → Bool)
    (z : ∀ n, f n = true → d n = 0) (m : Nat) : ∀ n, n ≤ m → tot v f (run other prod (near d m st) n) = tot v f (run other prod st n)
  | 0, _ => near_part d m f z st
  | n + 1, h => by
      rw [motion H, motion H, one_link_per_round H st d k f z m n (by omega), near_part d m f z,
        near_acts d m _ st (fun j hj far => silent_far H st d k f z n j hj (by omega))]
#print axioms silent_far
#print axioms one_link_per_round
end Reach
