import Shears
import CountFromContrast

/-! A fixed expression made only of group operations has a degree bound.
The inputs may include arbitrary powers of fixed shear words. Recompiling
a word from a measured central coefficient is outside this syntax. -/
namespace Obelisk.Transfer.Feedback
open Obelisk.Transfer.Shears
open Obelisk.Grouping.CountFromContrast (Bag count flipPair dot_raw)
open Obelisk.Grouping.Orbit (H)

/-- Doubling c handles the integral binomial coefficient in a power
without restricting it to polynomials with integral coefficients. -/
def Bounded (x : ℤ → Form) : Prop :=
  ∃ a b d e f g h : ℤ, ∀ n : ℤ,
    (x n).a = a*n + b ∧ (x n).b = d*n + e ∧
    2 * (x n).c = f*n^2 + g*n + h

private theorem twice (u v w : ℤ) :
    2 * (u + v + w) = 2*u + 2*v + 2*w := by ring

theorem fixed (x : Form) : Bounded (fun _ => x) := by
  refine ⟨0,x.a,0,x.b,0,0,2*x.c,?_⟩
  simp

theorem copies (x : Form) : Bounded (fun n => x ^ n) := by
  refine ⟨x.a,0,x.b,0,x.a*x.b,2*x.c - x.a*x.b,0,?_⟩
  intro n
  dsimp only
  induction n using Int.induction_on with
  | zero =>
    rw [zpow_zero]
    change (0 : ℤ) = _ ∧ (0 : ℤ) = _ ∧ 2 * (0 : ℤ) = _
    simp
  | succ n ih =>
    obtain ⟨ha,hb,hc⟩ := ih
    rw [zpow_add,zpow_one,mul_def]
    simp only [ha,hb,twice,hc]
    constructor
    · ring
    constructor <;> ring
  | pred n ih =>
    obtain ⟨ha,hb,hc⟩ := ih
    rw [zpow_sub,zpow_one,mul_def,inv_def]
    simp only [ha,hb,twice,hc]
    constructor
    · ring
    constructor <;> ring

theorem product {x y : ℤ → Form} (hx : Bounded x) (hy : Bounded y) :
    Bounded (fun n => x n * y n) := by
  obtain ⟨a,b,d,e,f,g,h,X⟩ := hx
  obtain ⟨A,B,D,E,F,G,H',Y⟩ := hy
  refine ⟨a+A,b+B,d+D,e+E,f+F+2*a*D,g+G+2*(a*E+b*D),h+H'+2*b*E,?_⟩
  intro n
  dsimp only
  obtain ⟨xa,xb,xc⟩ := X n
  obtain ⟨ya,yb,yc⟩ := Y n
  rw [mul_def]
  simp only [xa,xb,ya,yb,twice,xc,yc]
  constructor
  · ring
  constructor <;> ring

theorem inversion {x : ℤ → Form} (hx : Bounded x) :
    Bounded (fun n => (x n)⁻¹) := by
  obtain ⟨a,b,d,e,f,g,h,X⟩ := hx
  refine ⟨-a,-b,-d,-e,2*a*d-f,2*(a*e+b*d)-g,2*b*e-h,?_⟩
  intro n
  dsimp only
  obtain ⟨xa,xb,xc⟩ := X n
  rw [inv_def]
  simp only [xa,xb,mul_sub,xc]
  constructor
  · ring
  constructor <;> ring

inductive Circuit (ι : Type*) where
  | const (x : Form)
  | input (i : ι)
  | mul (x y : Circuit ι)
  | inv (x : Circuit ι)

variable {ι : Type*}

def eval (w : ι → ℤ → Form) : Circuit ι → ℤ → Form
  | .const x, _ => x
  | .input i, n => w i n
  | .mul x y, n => eval w x n * eval w y n
  | .inv x, n => (eval w x n)⁻¹

theorem degree (w : ι → ℤ → Form) (hw : ∀ i, Bounded (w i)) (C : Circuit ι) :
    Bounded (eval w C) := by
  induction C with
  | const x => exact fixed x
  | input i => exact hw i
  | mul _ _ x y => exact product x y
  | inv _ x => exact inversion x

/-- Feeding two central replies directly to the commutator erases them. -/
theorem collapse (x y p q : Form) : K (K x y) (K p q) = 1 := by
  rw [Shears.commutator,Shears.commutator,Shears.commutator]
  change central (0 * 0 - 0 * 0) = central 0
  simp

/-- The third finite difference of the central output vanishes. -/
theorem difference {x : ℤ → Form} (hx : Bounded x) :
    (x 4).c - 3*(x 3).c + 3*(x 2).c - (x 1).c = 0 := by
  obtain ⟨_,_,_,_,_,_,_,q⟩ := hx
  have u := (q 1).2.2
  have v := (q 2).2.2
  have w := (q 3).2.2
  have t := (q 4).2.2
  norm_num at u v w t
  omega

theorem joint_scale (z v : Bag) (n : ℤ) :
    count (n • z) (n • v) = n^4 * count z v := by
  have flip : flipPair (n • z) = n • flipPair z := by
    funext i
    fin_cases i <;> simp [flipPair]
  have linear (u : Bag) : H (n • u) = n • H u := by
    funext i
    fin_cases i <;> simp [H] <;> ring
  have pair (u : Bag) : dot_raw (n • u) (n • v) = n^2 * dot_raw u v := by
    simp [dot_raw]
    ring
  rw [count,flip,linear,pair,pair,count]
  ring

def a : Bag := ![1,0,0,0]
def s : Bag := ![0,0,1,0]

theorem witness (n : ℤ) : count (n • a) (n • s) = n^4 := by
  rw [joint_scale,show count a s = 1 from rfl,mul_one]

/-- The four positive copy sizes 1,2,3,4 suffice. The target's third
difference is 60 times the base count. -/
theorem obstruction (w : ι → ℤ → Form) (hw : ∀ i, Bounded (w i)) (C : Circuit ι)
    {z v : Bag} (live : count z v ≠ 0) :
    ¬ ∀ n : ℤ, 1 ≤ n → n ≤ 4 → (eval w C n).c = count (n • z) (n • v) := by
  intro eq
  have h := difference (degree w hw C)
  rw [eq 1 (by decide) (by decide),eq 2 (by decide) (by decide),
      eq 3 (by decide) (by decide),eq 4 (by decide) (by decide)] at h
  simp only [joint_scale] at h
  norm_num at h
  omega

theorem no_uniform_count (w : ι → ℤ → Form) (hw : ∀ i, Bounded (w i)) (C : Circuit ι) :
    ¬ ∀ n : ℤ, (eval w C n).c = count (n • a) (n • s) :=
  fun h => obstruction w hw C (z := a) (v := s) (by decide) (fun n _ _ => h n)

theorem no_uniform_powers (w : ι → Form) (C : Circuit ι) :
    ¬ ∀ n : ℤ, (eval (fun i k => w i ^ k) C n).c = n^4 := by
  intro h
  exact no_uniform_count _ (fun i => copies (w i)) C (fun n => (h n).trans (witness n).symm)

end Obelisk.Transfer.Feedback
#print axioms Obelisk.Transfer.Feedback.degree
#print axioms Obelisk.Transfer.Feedback.copies
#print axioms Obelisk.Transfer.Feedback.collapse
#print axioms Obelisk.Transfer.Feedback.joint_scale
#print axioms Obelisk.Transfer.Feedback.obstruction
#print axioms Obelisk.Transfer.Feedback.no_uniform_count
#print axioms Obelisk.Transfer.Feedback.no_uniform_powers
