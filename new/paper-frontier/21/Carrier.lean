import Std
namespace Carrier
set_option autoImplicit false
set_option maxHeartbeats 2000000

-- Test columns are vectors over F2. Replace one unit at slot g by u.
abbrev V (ι : Type) := ι → Bool
def plus {ι : Type} (x y : V ι) : V ι := fun i => x i ^^ y i
variable {ι : Type} [DecidableEq ι]
def unit (g : ι) : V ι := fun i => decide (i = g)
def basis (g : ι) (u x : V ι) : V ι :=
  if x g then plus x (plus u (unit g)) else x

theorem twice (g : ι) (u x : V ι) (hg : u g = true) :
    basis g u (basis g u x) = x := by
  cases hx : x g
  · simp [basis,hx]
  · funext i
    simp [basis,hx,plus,hg,unit]

theorem columns (g i : ι) (u : V ι) (hi : i ≠ g) :
    basis g u (unit g) = u ∧ basis g u (unit i) = unit i := by
  constructor
  · funext j; simp [basis,plus,unit]; cases (decide (j = g)) <;> cases u j <;> rfl
  · simp [basis,unit,Ne.symm hi]

-- A higher carrier test lets us shear any lower tests without changing
-- the annihilator of the flag. No parity condition on the number of tests.
omit [DecidableEq ι] in
theorem shear (u : V ι) (R : List (V ι)) (active : V ι → Bool)
    (f : V ι → Bool) (lin : ∀ x y, f (plus x y) = (f x ^^ f y)) :
    (∀ x ∈ u :: R, f x = false) ↔
    (∀ x ∈ u :: R.map (fun x => if active x then plus x u else x), f x = false) := by
  simp only [List.forall_mem_cons,List.forall_mem_map]
  constructor
  · rintro ⟨h,k⟩
    refine ⟨h, fun x hx => ?_⟩
    split <;> simp [lin,h,k x hx]
  · rintro ⟨h,k⟩
    refine ⟨h, fun x hx => ?_⟩
    have e := k x hx
    split at e <;> simpa [lin,h] using e

-- Arbitrarily masked inversion length, in particular head-truncated length.
-- Each compared pair appears once in a fixed orientation.
abbrev Edge := Nat × Nat
def clean (E : List Edge) := E.Nodup ∧ ∀ p ∈ E, p.1 < p.2
def score (a : Nat → Nat) (p : Edge) := if a p.1 < a p.2 then 1 else 0
def total (a : Nat → Nat) (E : List Edge) := (E.map (score a)).sum

theorem localize (a b : Nat → Nat) (k : Nat)
    (same : ∀ i t, t ≠ k+1 → (a i ≥ t ↔ b i ≥ t)) (i : Nat) :
    a i = b i ∨ ((a i = k ∨ a i = k+1) ∧ (b i = k ∨ b i = k+1)) := by
  have u := same i (a i)
  have v := same i (b i)
  have x := same i k (by omega)
  have y := same i (k+2) (by omega)
  omega

theorem onlyPair (a b : Nat → Nat) (k : Nat)
    (same : ∀ i t, t ≠ k+1 → (a i ≥ t ↔ b i ≥ t)) (p : Edge)
    (ne : score a p ≠ score b p) :
    (a p.1 = k ∨ a p.1 = k+1) ∧ (a p.2 = k ∨ a p.2 = k+1) := by
  have u := localize a b k same p.1
  have v := localize a b k same p.2
  unfold score at ne
  split at ne <;> split at ne <;> omega

theorem moving (a b : Nat → Nat) (k : Nat)
    (inj : ∀ i j, a i = a j → i = j)
    (same : ∀ i t, t ≠ k+1 → (a i ≥ t ↔ b i ≥ t))
    (E : List Edge) (ok : clean E) :
    total a E ≤ total b E + 1 ∧ total b E ≤ total a E + 1 := by
  induction E with
  | nil => simp [total]
  | cons p L ih =>
    have no := (List.nodup_cons.mp ok.1).1
    have hp := ok.2 p (by simp)
    have tail : clean L := ⟨(List.nodup_cons.mp ok.1).2,
      fun q h => ok.2 q (by simp [h])⟩
    have h := ih tail
    simp only [total,List.map_cons,List.sum_cons] at *
    by_cases he : score a p = score b p
    · omega
    have e : L.map (score a) = L.map (score b) := by
      apply List.map_congr_left
      intro q hq
      have lt := tail.2 q hq
      have nq : p ≠ q := fun eq => no (eq.symm ▸ hq)
      apply Classical.byContradiction
      intro bad
      have u := onlyPair a b k same p he
      have v := onlyPair a b k same q bad
      have e1 := inj p.1 p.2
      have e2 := inj q.1 q.2
      have e3 := inj p.1 q.1
      have e4 := inj p.1 q.2
      have e5 := inj p.2 q.1
      have e6 := inj p.2 q.2
      apply nq
      apply Prod.ext <;> omega
    rw [e]
    have a1 : score a p ≤ 1 := by unfold score; split <;> omega
    have b1 : score b p ≤ 1 := by unfold score; split <;> omega
    omega
#print axioms twice
#print axioms columns
#print axioms shear
#print axioms moving
end Carrier
