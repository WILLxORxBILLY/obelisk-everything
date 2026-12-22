import Mathlib.LinearAlgebra.TensorProduct.Pi
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fintype.Pi

/-!
# Obelisk words from a single exchange

The primitive object is B with s. A point o labels the positive coordinate.
All other types here are mathematical constructions. For an external commutative
ring R we take R-valued amplitudes on finite strings of B. The tensor equivalence
below follows for this construction, with no postulated multiplication of cells.
Signs become indistinguishable in characteristic two.
-/

noncomputable section
open scoped TensorProduct
open Classical
namespace OneLaw.Words

variable {B : Type} (s : B → B) (law : ∀ x y, s x = y ↔ x ≠ y)
variable (o : B) (R : Type) [CommRing R] {m n : ℕ}

abbrev Mask (n : ℕ) := Fin n → Bool
abbrev Bits (B : Type) (n : ℕ) := Fin n → B
abbrev Amplitude (B R : Type) (n : ℕ) := Bits B n → R

def toggle (a : Mask n) (x : Bits B n) : Bits B n :=
  fun i => if a i then s (x i) else x i

def phase (b : Mask n) (x : Bits B n) : R :=
  ∏ i, if b i then (if x i = o then 1 else -1) else 1

/-- One minus for each crossing of a Z in the left word and an X in the right. -/
def sign (b c : Mask n) : R :=
  ∏ i, if b i && c i then -1 else 1

def combine (a c : Mask n) : Mask n := fun i => a i ^^ c i

/-- Normal order X^a Z^b, acting on column amplitudes. -/
def word (a b : Mask n) : Module.End R (Amplitude B R n) where
  toFun f x := phase o R b (toggle s a x) * f (toggle s a x)
  map_add' f g := by funext x; exact mul_add _ _ _
  map_smul' r f := by
    funext x
    simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]
    exact mul_left_comm _ _ _

theorem word_apply (a b : Mask n) (f : Amplitude B R n) (x : Bits B n) :
    word s o R a b f x = phase o R b (toggle s a x) * f (toggle s a x) := rfl

include law in
private theorem twice (x : B) : s (s x) = x :=
  (law (s x) x).2 (fun h => (law x x).1 h rfl)

include law in
theorem toggle_combine (a c : Mask n) (x : Bits B n) :
    toggle s c (toggle s a x) = toggle s (combine a c) x := by
  funext i
  simp only [toggle, combine]
  rcases Bool.eq_false_or_eq_true (a i) with ha | ha <;>
    rcases Bool.eq_false_or_eq_true (c i) with hc | hc <;> simp [ha, hc, twice s law]

theorem phase_combine (b d : Mask n) (x : Bits B n) :
    phase o R (combine b d) x = phase o R b x * phase o R d x := by
  unfold phase combine
  rw [← Finset.prod_mul_distrib]
  refine Finset.prod_congr rfl fun i _ => ?_
  cases b i <;> cases d i <;> by_cases h : x i = o <;> simp [h]

include law in
theorem phase_toggle (b c : Mask n) (x : Bits B n) :
    phase o R b (toggle s c x) = sign R b c * phase o R b x := by
  unfold phase toggle sign
  rw [← Finset.prod_mul_distrib]
  refine Finset.prod_congr rfl fun i _ => ?_
  cases b i <;> cases c i <;> by_cases h : x i = o <;> simp [law, h]

theorem sign_square (b c : Mask n) : sign R b c * sign R b c = 1 := by
  unfold sign
  rw [← Finset.prod_mul_distrib]
  apply Finset.prod_eq_one
  intro i _
  split <;> simp

include law in
theorem word_mul (a b c d : Mask n) (f : Amplitude B R n) :
    word s o R a b (word s o R c d f) =
      sign R b c • word s o R (combine a c) (combine b d) f := by
  funext x
  simp only [word_apply, Pi.smul_apply, smul_eq_mul, phase_combine]
  rw [← toggle_combine s law, phase_toggle s law o R b c]
  simp only [← mul_assoc, sign_square, one_mul]

include law in
/-- The symplectic commutation sign at every length. -/
theorem word_swap (a b c d : Mask n) (f : Amplitude B R n) :
    word s o R a b (word s o R c d f) =
      (sign R b c * sign R d a) • word s o R c d (word s o R a b f) := by
  have comm (u v : Mask n) : combine u v = combine v u := by
    funext i
    exact Bool.xor_comm _ _
  rw [word_mul s law, word_mul s law o R c d a b, ← mul_smul, mul_assoc, sign_square,
    mul_one, comm c a, comm d b]

include law in
/-- Reversing the labeling multiplies a whole word by the parity of its Z factors. -/
theorem word_relabel (a b : Mask n) (f : Amplitude B R n) :
    word s (s o) R a b f = sign R b (fun _ => true) • word s o R a b f := by
  have h (u : B) : u = s o ↔ s u = o := by rw [eq_comm, law, law, ne_comm]
  have hp (y : Bits B n) :
      phase (s o) R b y = phase o R b (toggle s (fun _ => true) y) := by
    simp only [phase, toggle, ite_true, h]
  funext x
  rw [Pi.smul_apply, word_apply, word_apply, hp, phase_toggle s law]
  exact mul_assoc _ _ _

def site (i : Fin n) : Mask n := fun j => decide (j = i)

include law in
/-- X and Z anticommute on the same cell and commute on different cells. -/
theorem site_swap (i j : Fin n) (f : Amplitude B R n) :
    word s o R (site i) (fun _ => false) (word s o R (fun _ => false) (site j) f) =
      (if i = j then (-1 : R) else 1) •
        word s o R (fun _ => false) (site j) (word s o R (site i) (fun _ => false) f) := by
  have hs : sign R (site j) (site i) = if i = j then -1 else 1 := by
    unfold sign
    rw [Finset.prod_eq_single i]
    · simp [site]
    · intro k _ hk
      simp [site, hk]
    · simp
  rw [word_swap s law, hs]
  simp [sign]

/-- Put a block of n cells after a block of m cells. -/
private def flatten (m n : ℕ) :
    (Bits B n → Amplitude B R m) ≃ₗ[R] Amplitude B R (m + n) where
  toFun f x := f (fun i => x (Fin.natAdd m i)) (fun i => x (Fin.castAdd n i))
  invFun f y x := f (Fin.append x y)
  left_inv f := by funext y x; simp
  right_inv f := by funext x; exact congrArg f Fin.append_castAdd_natAdd
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

include law o in
private theorem finiteBits (n : ℕ) : Finite (Bits B n) := by
  let _ : Finite B := Finite.of_surjective (fun b : Bool => if b then s o else o) (by
    intro x
    by_cases h : o = x
    · exact ⟨false, h⟩
    · exact ⟨true, (law o x).2 h⟩)
  unfold Bits
  infer_instance

/-- Linearizing concatenation gives the tensor product for any two block lengths. -/
def tensor (s : B → B) (law : ∀ x y, s x = y ↔ x ≠ y) (o : B) (m n : ℕ) :
    (Amplitude B R m ⊗[R] Amplitude B R n) ≃ₗ[R] Amplitude B R (m + n) := by
  letI : Finite (Bits B n) := finiteBits s law o n
  letI := Fintype.ofFinite (Bits B n)
  exact TensorProduct.piScalarRight R R (Amplitude B R m) (Bits B n) ≪≫ₗ flatten R m n

theorem tensor_apply (f : Amplitude B R m) (g : Amplitude B R n)
    (x : Bits B m) (y : Bits B n) :
    tensor R s law o m n (f ⊗ₜ[R] g) (Fin.append x y) = f x * g y := by
  simp [tensor, flatten, mul_comm]

private theorem toggle_append (a : Mask m) (c : Mask n) (x : Bits B m) (y : Bits B n) :
    toggle s (Fin.append a c) (Fin.append x y) =
      Fin.append (toggle s a x) (toggle s c y) := by
  funext i
  refine Fin.addCases (fun j => ?_) (fun j => ?_) i <;> simp [toggle]

private theorem phase_append (b : Mask m) (d : Mask n) (x : Bits B m) (y : Bits B n) :
    phase o R (Fin.append b d) (Fin.append x y) = phase o R b x * phase o R d y := by
  unfold phase
  rw [Fin.prod_univ_add]
  simp

/-- Concatenated words act as the tensor product of the two block actions.
This holds on the whole tensor product, including nonseparable amplitudes. -/
theorem word_tensor (a b : Mask m) (c d : Mask n) (t : Amplitude B R m ⊗[R] Amplitude B R n) :
    word s o R (Fin.append a c) (Fin.append b d) (tensor R s law o m n t) =
      tensor R s law o m n (TensorProduct.map (word s o R a b) (word s o R c d) t) := by
  induction t using TensorProduct.inductionOn with
  | add u v hu hv => simp only [map_add, hu, hv]
  | tmul f g =>
    funext z
    rw [← Fin.append_castAdd_natAdd (m := m) (n := n) (f := z)]
    simp only [TensorProduct.map_tmul, word_apply, toggle_append,
      phase_append, tensor_apply]
    exact mul_mul_mul_comm _ _ _ _

end OneLaw.Words

#print axioms OneLaw.Words.word_mul
#print axioms OneLaw.Words.word_swap
#print axioms OneLaw.Words.word_relabel
#print axioms OneLaw.Words.site_swap
#print axioms OneLaw.Words.tensor
#print axioms OneLaw.Words.word_tensor
