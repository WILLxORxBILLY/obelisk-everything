import Std

namespace Meter
variable {S P : Type}

def lap (f : S → S) : Nat → S → S
  | 0, x => x
  | i+1, x => f (lap f i x)

theorem strip {f : S → S} (rev : Function.Injective f)
    (i k : Nat) {x y : S} (e : lap f i x = lap f (i+k) y) :
    x = lap f k y := by
  induction i with
  | zero => simpa [lap] using e
  | succ i ih =>
    rw [Nat.succ_add] at e
    exact ih (rev e)

-- A perfect suffix test embeds h+1 disjoint copies of the entire payload.
theorem lower {f : S → S} (rev : Function.Injective f) (h : Nat)
    (seed : P → S) (distinct : Function.Injective seed)
    (test : S → Bool) (good : ∀ p, test (seed p) = true)
    (bad : ∀ k, 0 < k → k ≤ h → ∀ p, test (lap f k (seed p)) = false) :
    Function.Injective (fun u : Fin (h+1) × P => lap f u.1.val (seed u.2)) := by
  have sep : ∀ i j : Nat, i < j → j ≤ h → ∀ x y : P,
      lap f i (seed x) ≠ lap f j (seed y) := by
    intro i j lt bound x y e
    have r := strip rev i (j-i) (x := seed x) (y := seed y) (by
      rw [show i+(j-i)=j by omega]; exact e)
    have t := good x
    rw [r, bad (j-i) (by omega) (by omega)] at t
    contradiction
  rintro ⟨i,x⟩ ⟨j,y⟩ e
  change lap f i.val (seed x) = lap f j.val (seed y) at e
  have ij : i = j := by
    apply Fin.ext
    have a : ¬ i.val < j.val := fun hlt => sep i.val j.val hlt (by omega) x y e
    have b : ¬ j.val < i.val := fun hlt => sep j.val i.val hlt (by omega) y x e.symm
    omega
  subst j
  have xy : x = y := distinct (strip rev i.val 0 e)
  rw [xy]

theorem holes (m : Nat) (f : Nat → Nat) (b : ∀ i, i ≤ m → f i < m) :
    ∃ i j, i < j ∧ j ≤ m ∧ f i = f j := by
  induction m generalizing f with
  | zero => have := b 0 (by omega); omega
  | succ m ih =>
    by_cases c : ∃ i, i ≤ m ∧ f i = f (m+1)
    · obtain ⟨i, hi, e⟩ := c
      exact ⟨i,m+1,by omega,by omega,e⟩
    let g := fun i => if f i = m then f (m+1) else f i
    have bound : ∀ i, i ≤ m → g i < m := by
      intro i hi
      have ne : f i ≠ f (m+1) := fun e => c ⟨i,hi,e⟩
      have := b i (by omega)
      have := b (m+1) (by omega)
      unfold g
      split <;> omega
    obtain ⟨i,j,lt,le,e⟩ := ih g bound
    have ni : f i ≠ f (m+1) := fun eq => c ⟨i,by omega,eq⟩
    have nj : f j ≠ f (m+1) := fun eq => c ⟨j,le,eq⟩
    refine ⟨i,j,lt,by omega,?_⟩
    unfold g at e
    split at e <;> split at e <;> omega

-- Some 2k extra raw turns restore the entire side state, k at most m.
theorem pump {m : Nat} (f : Fin m → Fin m) (rev : Function.Injective f) (x : Fin m) :
    ∃ k, 0 < k ∧ k ≤ m ∧ x = lap f k x := by
  obtain ⟨i,j,lt,le,e⟩ := holes m (fun i => (lap f i x).val) (fun i _ => (lap f i x).isLt)
  refine ⟨j-i,by omega,by omega,strip rev i (j-i) ?_⟩
  rw [show i+(j-i)=j by omega]
  exact Fin.ext e

theorem flag (h k j : Nat) (lt : k < j) (bound : j ≤ h) :
    1 ≤ k + (h+1-j) ∧ k + (h+1-j) ≤ h := by omega

theorem falls (d k : Nat) : (d+2*k)/2 = d/2+k := by omega

theorem detect (h k : Nat) (b : k ≤ h) :
    k % (h+1) = 0 ↔ k = 0 := by
  rw [Nat.mod_eq_of_lt (by omega : k < h+1)]

def tick (x : Bool × Bool) : Bool × Bool := (!x.1, xor x.1 x.2)
theorem bit : ∀ a b : Bool, tick (tick (a,b)) = (a,!b) ∧
    lap tick 5 (a,b) = tick (a,b) := by decide +kernel

theorem bypass (p : S → S) (inv : ∀ x, p (p x) = x) (preop : S → S) (x : S) :
    p (p (p (preop x))) = p (preop x) := inv _

-- b counts reachable bad states. Each injective downward step adds one.
theorem lossPath (b d : Nat → Nat) (init : 1 ≤ b 0)
    (step : ∀ i, b i + d i ≤ b (i+1)) (cap : ∀ i, b i < M)
    (total : Nat → Nat) (base : total 0 = 0)
    (add : ∀ i, total (i+1) = total i + d i) (n : Nat) :
    total n + 2 ≤ M := by
  have a : ∀ i, total i + 1 ≤ b i := by
    intro i
    induction i with
    | zero => omega
    | succ i ih =>
      have := step i
      rw [add]
      omega
  have := a n
  have := cap n
  omega

#print axioms lossPath
#print axioms lower
#print axioms pump
#print axioms flag
#print axioms falls
#print axioms detect
#print axioms bit
#print axioms bypass
end Meter
