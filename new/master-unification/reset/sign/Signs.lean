import Std
namespace Signs

def total {ι : Type} (xs : List ι) (f : ι → Rat) := (xs.map f).sum

theorem zero_law {ι : Type} (xs : List ι) (r : ι → Rat)
    (nonneg : ∀ i, 0 ≤ r i) :
    0 ≤ total xs r ∧ (total xs r = 0 → ∀ i ∈ xs, r i = 0) := by
  induction xs with
  | nil => simp [total]
  | cons a l ih =>
    have aa := nonneg a
    change 0 ≤ total l r ∧ _ at ih
    have h : total (a :: l) r = r a + total l r := by simp [total]
    rw [h]
    constructor
    · grind
    · intro z i hi
      rcases List.mem_cons.mp hi with eq|mem
      · grind
      · exact ih.2 (by grind) i mem

theorem scale {ι : Type} (xs : List ι) (f : ι → Rat) (a : Rat) :
    total xs (fun i => a * f i) = a * total xs f := by
  induction xs with
  | nil => simp [total]
  | cons k l ih =>
    simp [total] at *
    grind

-- Two independently drawn neighbours of the given centre, under reverse balance.
theorem fork {ι : Type} (xs : List ι) (g : ι → Rat) :
    total xs (fun i => total xs (fun j => g i * g j)) = (total xs g)^2 := by
  have h : (fun i => total xs (fun j => g i * g j)) =
      (fun i => total xs g * g i) := by
    funext i
    rw [scale]
    grind
  rw [h, scale]
  grind

theorem fresh {ι : Type} (xs : List ι) (p : ι → Rat) (g : ι → ι → Rat)
    (pos : ∀ i, 0 < p i)
    (zero : total xs (fun k => p k * total xs
      (fun i => total xs (fun j => g k i * g k j))) = 0) :
    ∀ k ∈ xs, total xs (g k) = 0 := by
  have nonneg : ∀ k, 0 ≤ p k * total xs (fun i => total xs (fun j => g k i * g k j)) := by
    intro k
    rw [fork]
    apply Rat.mul_nonneg (by have := pos k; grind)
    have h := Rat.mul_nonneg (a := total xs (g k)) (b := total xs (g k))
    by_cases h' : 0 ≤ total xs (g k)
    · have := h h' h'; grind
    · have := Rat.mul_nonneg (show 0 ≤ -total xs (g k) by grind)
          (show 0 ≤ -total xs (g k) by grind)
      grind
  intro k hk
  have z := (zero_law xs _ nonneg).2 zero k hk
  rw [fork] at z
  have hp := pos k
  grind

theorem lag_terms (x y a b : Rat) : x*y-a^2 =
    x*(y-a) + a*(x-b) + a*(b-a) := by grind

theorem bias_cap (a b u : Rat) :
    (1-u)*(b-u) - (a-u)^2 = b-a^2-u*(1-2*a+b) := by grind

theorem binary (u r : Rat) :
    let a := u+(1-u)*r
    let b := u+(1-u)*r^2
    (1-u)*(1-2*a+b) = (1-a)^2 ∧ a-b = r*(1-a) := by
  dsimp
  constructor <;> grind

theorem shift (a b h s t : Rat) :
    (1+b*s)*(1+a*s*t) + (1-b*s)*(1-a*s*t) = 2*(1+a*b*s^2*t) ∧
    (1+a*h)*(1+b*h*t) + (1-a*h)*(1-b*h*t) = 2*(1+a*b*h^2*t) := by
  constructor <;> grind

#print axioms zero_law
#print axioms scale
#print axioms fork
#print axioms fresh
#print axioms lag_terms
#print axioms bias_cap
#print axioms binary
#print axioms shift
end Signs
