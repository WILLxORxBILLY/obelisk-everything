import Spectrum
import CycleIndex

/-! Five explicit linear cycles on one fixed, nondegenerate eight-bit
pairing. The four-bit basis images agree with the columns in linear.py. -/
set_option autoImplicit false
noncomputable section
namespace Otherness.Return.Quarter.Examples
open Module
abbrev Pair := F × F
abbrev Block := Pair × Pair
abbrev Space := Block × Block

def det (x y : Pair) : F := x.1*y.2 + x.2*y.1
def b (x y : Block) : F := det x.1 y.1 + det x.2 y.2

def beta : LinearMap.BilinForm F Block :=
  LinearMap.mk₂ F b (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel)

def form : LinearMap.BilinForm F Space :=
  LinearMap.mk₂ F (fun x y => beta x.1 y.1 + beta x.2 y.2)
    (by intros; simp only [Prod.fst_add,Prod.snd_add,map_add,LinearMap.add_apply]; abel)
    (by intros; simp only [Prod.smul_fst,Prod.smul_snd,map_smul,LinearMap.smul_apply,smul_add])
    (by intros; simp only [Prod.fst_add,Prod.snd_add,map_add]; abel)
    (by intros; simp only [Prod.smul_fst,Prod.smul_snd,map_smul,smul_add])

theorem dim : finrank F Space = 8 := by
  simp only [Space,Block,Pair,finrank_prod,finrank_self]

theorem alt : form.IsAlt := by
  have e : ∀ x : Block, beta x x = 0 := by decide +kernel
  intro x
  change beta x.1 x.1 + beta x.2 x.2 = 0
  rw [e,e,zero_add]

theorem nd : form.Nondegenerate := by
  have sep : ∀ x : Block, (∀ y, beta x y = 0) → x = 0 := by decide +kernel
  have left (x : Space) (h : ∀ y, form x y = 0) : x = 0 := by
    apply Prod.ext
    · apply sep
      intro y
      have u : beta x.1 y + beta x.2 0 = 0 := h (y,0)
      rwa [map_zero,add_zero] at u
    · apply sep
      intro y
      have u : beta x.1 0 + beta x.2 y = 0 := h (0,y)
      rwa [map_zero,zero_add] at u
  exact ⟨left,fun x h => left x (fun y => alt.isRefl y x (h y))⟩

/-- Bits in order 1, 2, 4, 8. The three column lists are
(4,8,5,10), (4,13,5,14), and (2,3,8,12). -/
def raw (i : Fin 3) (x : Block) : Block :=
  let ((a,b'),(c,d)) := x
  if i = 0 then ((c,d),(a+c,b'+d))
  else if i = 1 then ((b'+c,d),(a+b'+c+d,b'+d))
  else ((b',a+b'),(d,c+d))

def map4 (i : Fin 3) : Block →ₗ[F] Block where
  toFun := raw i
  map_add' := (by decide +kernel : ∀ j : Fin 3, ∀ x y, raw j (x+y) = raw j x + raw j y) i
  map_smul' := by
    intro r x
    change raw i (r • x) = r • raw i x
    exact (by decide +kernel : ∀ j : Fin 3, ∀ t : F, ∀ z, raw j (t • z) = t • raw j z) i r x

def map8 (i j : Fin 3) := (map4 i).prodMap (map4 j)

theorem cycles (i j : Fin 3) : Cycles (map8 i j) := by
  have h : ∀ k : Fin 3, ∀ x, map4 k (map4 k x) = x + map4 k x := by decide +kernel
  intro x
  exact Prod.ext (h i x.1) (h j x.2)

theorem biases : bias beta (map4 0) = 16 ∧ bias beta (map4 1) = -8 ∧
    bias beta (map4 2) = 4 := by decide +kernel

theorem product (i j : Fin 3) :
    bias form (map8 i j) = bias beta (map4 i) * bias beta (map4 j) := by
  have mult : ∀ x y : F, sign (x+y) = sign x * sign y := by decide +kernel
  unfold bias
  rw [Fintype.sum_prod_type,Finset.sum_mul]
  apply Fintype.sum_congr
  intro x
  rw [Finset.mul_sum]
  apply Fintype.sum_congr
  intro y
  exact mult (score beta (map4 i) x) (score beta (map4 j) y)

def Attain (k : ℕ) : Prop :=
  ∃ (J : Space →ₗ[F] Space), Cycles J ∧ ∃ (I : Type) (_ : Fintype I) (p : I → Space),
    Function.Injective (enumerate J p) ∧ (∀ x, x ≠ 0 → ∃ r, enumerate J p r = x) ∧
      (∀ i, p i ≠ 0) ∧ activeLines form J p = k

theorem realize (i j : Fin 3) (k : ℕ)
    (h : bias beta (map4 i) * bias beta (map4 j) = 256 - 6*(k:ℤ)) : Attain k := by
  obtain ⟨I,inst,p,dis,cover,nz⟩ := cycle_index (cycles i j)
  refine ⟨map8 i j,cycles i j,I,inst,p,dis,cover,nz,?_⟩
  have eq := (product i j).trans h
  rw [bias_count,size8 dim,← counts alt (cycles i j) p dis cover,Nat.cast_mul] at eq
  omega

theorem exact_five (k : ℕ) :
    Attain k ↔ k = 0 ∨ k = 64 ∨ k = 32 ∨ k = 48 ∨ k = 40 := by
  constructor
  · rintro ⟨J,cy,I,inst,p,dis,cover,_,rfl⟩
    have ok := spectrum dim alt cy p dis cover
    omega
  · obtain ⟨b0,b1,b2⟩ := biases
    rintro (rfl|rfl|rfl|rfl|rfl)
    · exact realize 0 0 0 (by rw [b0]; decide)
    · exact realize 1 0 64 (by rw [b1,b0]; decide)
    · exact realize 2 0 32 (by rw [b2,b0]; decide)
    · exact realize 2 1 48 (by rw [b2,b1]; decide)
    · exact realize 2 2 40 (by rw [b2]; decide)

end Otherness.Return.Quarter.Examples
#print axioms Otherness.Return.Quarter.Examples.dim
#print axioms Otherness.Return.Quarter.Examples.alt
#print axioms Otherness.Return.Quarter.Examples.nd
#print axioms Otherness.Return.Quarter.Examples.cycles
#print axioms Otherness.Return.Quarter.Examples.biases
#print axioms Otherness.Return.Quarter.Examples.exact_five
