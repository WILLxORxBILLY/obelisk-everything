import Init

/-!
An exact threshold for freedom of the six optional joins.

The carrier is all functions on triples of Fin 4 with natural multiplicities.
There is no symmetry hypothesis. The three ordered pair projections all have
the same prescribed diagonal and off-diagonal counts. Every triple with a
repeated name must occur. Label differences are the XOR operation on Fin 4.
-/
set_option autoImplicit false
namespace OthernessThreshold

abbrev Label := Fin 4
abbrev Bag := Label → Label → Label → Nat

def sum4 (f : Label → Nat) : Nat := f 0 + f 1 + f 2 + f 3

def target (d m : Nat) (i j : Label) := if i = j then d else m

abbrev Marginal (b : Bag) (d m : Nat) : Prop :=
  ∀ i j : Label, sum4 (b i j) = target d m i j ∧
    sum4 (fun k => b i k j) = target d m i j ∧
    sum4 (fun k => b k i j) = target d m i j

abbrev Required (b : Bag) : Prop :=
  ∀ i j : Label, 0 < b i i j ∧ 0 < b i j i ∧ 0 < b j i i

abbrev Legal (b : Bag) (d m : Nat) := Marginal b d m ∧ Required b

def count (b : Bag) (u v : Label) := sum4 fun j => b (u ^^^ j) j (j ^^^ v)
def digit (t : Nat) := if t = 0 then 0 else 1
def mask (b : Bag) := digit (count b 1 2) + 2 * digit (count b 1 3) +
  4 * digit (count b 2 1) + 8 * digit (count b 2 3) +
  16 * digit (count b 3 1) + 32 * digit (count b 3 2)

def Free (d m : Nat) := ∀ i : Fin 64, ∃ b : Bag, Legal b d m ∧ mask b = i.val

def constantBag : Bag := fun i j k => if i = j ∧ j = k then 1 else 0
def doubleBag : Bag := fun i j k =>
  if i = j ∧ j = k then 0 else if i = j ∨ i = k ∨ j = k then 1 else 0
abbrev Silent (b : Bag) :=
  count b 1 2 = 0 ∧ count b 1 3 = 0 ∧ count b 2 1 = 0 ∧
  count b 2 3 = 0 ∧ count b 3 1 = 0 ∧ count b 3 2 = 0

theorem constant_step : Marginal constantBag 1 0 ∧ Silent constantBag := by decide +kernel
theorem double_step : Marginal doubleBag 3 2 ∧ Silent doubleBag := by decide +kernel

def pad (b a : Bag) (n : Nat) : Bag := fun i j k => b i j k + n * a i j k

theorem sum4_add (f g : Label → Nat) (n : Nat) :
    sum4 (fun i => f i + n * g i) = sum4 f + n * sum4 g := by
  simp only [sum4, Nat.mul_add]
  omega

theorem pad_marginal {a b : Bag} {d m x y : Nat}
    (h : Marginal b d m) (k : Marginal a x y) (n : Nat) :
    Marginal (pad b a n) (d + n * x) (m + n * y) := by
  intro i j
  have ht : target (d + n*x) (m + n*y) i j = target d m i j + n * target x y i j := by
    unfold target
    split <;> rfl
  rw [ht]
  obtain ⟨b₁,b₂,b₃⟩ := h i j
  obtain ⟨a₁,a₂,a₃⟩ := k i j
  unfold pad
  rw [sum4_add (b i j) (a i j), sum4_add (fun k => b i k j) (fun k => a i k j),
      sum4_add (fun k => b k i j) (fun k => a k i j), b₁, b₂, b₃, a₁, a₂, a₃]
  exact ⟨rfl,rfl,rfl⟩

theorem pad_required {a b : Bag} (h : Required b) (n : Nat) : Required (pad b a n) := by
  intro i j
  obtain ⟨x,y,z⟩ := h i j
  unfold pad
  omega

theorem pad_count (b a : Bag) (n : Nat) (u v : Label) :
    count (pad b a n) u v = count b u v + n * count a u v :=
  sum4_add (fun j => b (u ^^^ j) j (j ^^^ v)) (fun j => a (u ^^^ j) j (j ^^^ v)) n

theorem pad_mask (b : Bag) {a : Bag} (h : Silent a) (n : Nat) :
    mask (pad b a n) = mask b := by
  obtain ⟨h₁,h₂,h₃,h₄,h₅,h₆⟩ := h
  simp only [mask, pad_count, h₁,h₂,h₃,h₄,h₅,h₆, Nat.mul_zero, Nat.add_zero]

theorem free_step {a : Bag} {d m x y : Nat} (h : Free d m)
    (inc : Marginal a x y ∧ Silent a) (n : Nat) : Free (d + n*x) (m + n*y) := by
  intro i
  obtain ⟨b,⟨hm,hr⟩,hi⟩ := h i
  exact ⟨pad b a n, ⟨pad_marginal hm inc.1 n, pad_required hr n⟩, (pad_mask b inc.2 n).trans hi⟩

#print axioms constant_step
#print axioms double_step
#print axioms sum4_add
#print axioms pad_marginal
#print axioms pad_required
#print axioms pad_count
#print axioms pad_mask
#print axioms free_step
end OthernessThreshold
