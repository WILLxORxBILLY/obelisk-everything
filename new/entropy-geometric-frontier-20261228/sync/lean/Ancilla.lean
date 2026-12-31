import Bridge

/-! A rank-one input distinguishes positivity from complete positivity. -/
namespace SpinReceipt
noncomputable section
open ManyQ
set_option autoImplicit false

def xz : Bool → (Bool → ℝ) → Bool → ℝ
  | false => fun v i => v (!i)
  | true => fun v i => if i then -v i else v i

def two : Bank Bool Bool where
  L := [false,true]
  dim := by norm_num [S]
  nodup := by decide
  axes := [false,true]
  unique := by decide
  covers := by decide
  two := ⟨false,true,by decide,by decide,by decide⟩
  Q := xz
  law := by
    constructor
    · intro i _ v w
      cases i <;> simp [xz,ip,S]
      ring
    · intro i _ v d _
      cases i <;> cases d <;> simp [xz]
    · intro i j _ _ h v d _
      cases i <;> cases j <;> cases d <;> simp_all [xz]

theorem symmetrize (A : Bool → Bool → ℝ) (i j : Bool) :
    two.E A i j = (A i j + A j i) / 2 := by
  cases i <;> cases j <;> simp [Bank.E,Bank.tr,Bank.obs,two,S,mat,xz,dl] <;> ring

abbrev Mode := Bool × Bool
abbrev Op := Mode → Mode → ℝ
def amp (A : Op) : Op :=
  fun i j => two.E (fun x y => A (i.1,x) (j.1,y)) i.2 j.2
def bell (i : Mode) : ℝ := if i.1 = i.2 then 1 else 0
def B : Op := fun i j => bell i * bell j
def form (A : Op) (v : Mode → ℝ) := ∑ i, ∑ j, v i * A i j * v j
def Good (A : Op) := ∀ v, 0 ≤ form A v
def odd (i : Mode) : ℝ := (if i = (false,true) then 1 else 0) -
  (if i = (true,false) then 1 else 0)

theorem bell_pos : Good B := by
  intro v
  have h : form B v = (∑ i, v i * bell i)^2 := by
    rw [form,sq,Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro i _
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j _
    unfold B
    ring
  rw [h]
  exact sq_nonneg _

theorem bell_test : form (amp B) odd = -1 := by
  simp [form,Fintype.sum_prod_type,odd,amp,symmetrize,B,bell]
  norm_num

theorem fails_with_ancilla : ¬ ∀ A, Good A → Good (amp A) := by
  intro h
  have u := h B bell_pos odd
  rw [bell_test] at u
  norm_num at u

#print axioms symmetrize
#print axioms bell_pos
#print axioms bell_test
#print axioms fails_with_ancilla
end
end SpinReceipt
