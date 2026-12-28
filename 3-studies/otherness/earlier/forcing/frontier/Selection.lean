import Recover

/-! Selecting the operator by tests for full generation and infinite
index. The cost lower bounds are separate finite certificates. -/
namespace Obelisk.Frontier.Selection
open Obelisk.Grouping Obelisk.Grouping.CountFromContrast Obelisk.Grouping.Orbit
open Obelisk.Grouping.Bags (a b s t)

def S (e f d : ℤ) (x : Bag) : Bag :=
  ![e*(x 2+x 3),e*(x 2-x 3),f*(x 0+x 1)+d*x 2,f*(x 0-x 1)+d*x 3]

def SymmetricMap (T : Bag →+ Bag) :=
  (∀ x, T (Bags.swap x) = Bags.swap (T x)) ∧ (∀ x, T (Bags.second x) = Bags.second (T x))

theorem form (T : Bag →+ Bag) (h : SymmetricMap T) :
    ∃ p e f d : ℤ, ∀ x, T x = p • x + S e f d x := by
  have ha := h.2 a
  have hs := h.1 s
  rw [show Bags.second a = a by decide] at ha
  rw [show Bags.swap s = s by decide] at hs
  have hb : T b = Bags.swap (T a) := by rw [← h.1,show Bags.swap a = b by decide]
  have ht : T t = Bags.second (T s) := by rw [← h.2,show Bags.second s = t by decide]
  have u := congrFun ha 1
  have v := congrFun ha 2
  have w := congrFun hs 0
  have j := congrFun hs 3
  simp [Bags.second,Bags.swap] at u v w j
  have r : T a 1 = 0 := by omega
  have k : T s 3 = 0 := by omega
  refine ⟨T a 0,T s 0,T a 2,T s 2 - T a 0,fun x => ?_⟩
  have dec : x = x 0 • a + x 1 • b + x 2 • s + x 3 • t := by
    funext i
    fin_cases i <;> simp only [Pi.add_apply,Pi.smul_apply,smul_eq_mul] <;> simp [a,b,s,t]
  conv => lhs; rw [dec]
  rw [map_add,map_add,map_add,map_zsmul,map_zsmul,map_zsmul,map_zsmul,hb,ht]
  funext i
  fin_cases i <;> simp only [Pi.add_apply,Pi.smul_apply,smul_eq_mul] <;>
    simp [S,Bags.swap,Bags.second,r,k,← v,← w] <;> ring

theorem quadratic (e f d : ℤ) (x : Bag) :
    S e f d (S e f d x) = d • S e f d x + (2*e*f) • x := by
  funext i
  fin_cases i <;> simp only [Pi.add_apply,Pi.smul_apply,smul_eq_mul] <;> simp [S] <;> ring

def family (e f d : ℤ) (z v : Bag) : Matrix (Fin 4) (Fin 4) ℤ :=
  Matrix.of fun i j => ![z i,S e f d z i,v i,S e f d v i] j

noncomputable def det (e f d : ℤ) (z v : Bag) := (family e f d z v).det
def mixed := (![1,0,1,0] : Bag)
def companion := (![-1,-1,1,1] : Bag)

set_option maxHeartbeats 1500000 in
theorem six (e f d : ℤ) : det e f d mixed companion = 2*(e+f)^2 + d^2 := by
  rw [det,Matrix.det_succ_row_zero,Fin.sum_univ_four]
  simp [Matrix.det_fin_three,Matrix.submatrix_apply,Fin.succAbove,family,S,mixed,companion]
  ring

theorem direction (e f d : ℤ) :
    det e f d mixed companion = 0 ↔ e = -f ∧ d = 0 := by
  rw [six]
  constructor
  · intro h
    constructor <;> nlinarith [sq_nonneg (e+f),sq_nonneg d]
  · rintro ⟨rfl,rfl⟩; ring

theorem generator (e f d : ℤ) : det e f d a s = -e*f := by
  rw [det,Matrix.det_succ_row_zero,Fin.sum_univ_four]
  simp [Matrix.det_fin_three,Matrix.submatrix_apply,Fin.succAbove,family,S,a,s]

theorem eight (e f d : ℤ) :
    det e f d mixed companion = 0 ∧ (det e f d a s).natAbs = 1 ↔
      e = -f ∧ d = 0 ∧ (f = 1 ∨ f = -1) := by
  rw [direction,generator]
  constructor
  · rintro ⟨⟨rfl,rfl⟩,h⟩
    have eq := Int.natAbs_eq_iff.mp h
    refine ⟨rfl,rfl,?_⟩
    have pos := mul_self_nonneg f
    rw [neg_neg] at eq
    have ff : f*f = 1 := by omega
    have unit : (f-1)*(f+1) = 0 := by nlinarith
    rcases mul_eq_zero.mp unit with a|b <;> omega
  · rintro ⟨rfl,rfl,rfl|rfl⟩ <;> decide

theorem selected (e f d : ℤ) (h : det e f d mixed companion = 0)
    (g : (det e f d a s).natAbs = 1) : S e f d = H ∨ S e f d = fun x => -H x := by
  obtain ⟨rfl,rfl,case'⟩ := (eight _ _ _).mp ⟨h,g⟩
  rcases case' with rfl | rfl
  · left; funext x i; fin_cases i <;> simp [S,H]; ring
  · right; funext x i; fin_cases i <;> simp [S,H]; ring

end Obelisk.Frontier.Selection
#print axioms Obelisk.Frontier.Selection.form
#print axioms Obelisk.Frontier.Selection.quadratic
#print axioms Obelisk.Frontier.Selection.direction
#print axioms Obelisk.Frontier.Selection.eight
#print axioms Obelisk.Frontier.Selection.selected
