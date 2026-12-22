import Component
open Finset Cube.Both
open scoped InnerProductSpace
noncomputable section
namespace Cube.Walk
variable {n : ℕ}
def parity (x : Dir n) : Bool := decide ((∏ j, signZ (x j)) = -1)
lemma parityFlip (x : Dir n) (i : Fin n) : parity (flip x i) = !parity x := by
  have p (j : Fin n) : signZ (flip x i j) =
      (if j=i then -1 else 1)*signZ (x j) := by
    by_cases a : i=j
    · subst j; simp [flip,phaseBool]
    · simp [flip,a,Ne.symm a]
  have z : (∏ j, signZ (x j)) * (∏ j, signZ (x j)) = 1 := by
    simp [← prod_mul_distrib,phaseSq]
  unfold parity
  rw [show (∏ j, signZ (flip x i j)) = -(∏ j, signZ (x j)) by
    simp only [p,prod_mul_distrib,Fintype.prod_ite_eq',neg_one_mul]]
  rcases mul_self_eq_one_iff.mp z with h|h <;> norm_num [h]

def site (p : Bool) (x : Dir n) : Dir (n+1) := ins (p ^^ parity x) x
def label (y : Dir (n+1)) := y 0 ^^ parity (cut y)
def step (x : Dir n) (i : Fin (n+1)) : Dir n := Fin.cases x (flip x) i
lemma sites (p : Bool) (x : Dir n) : label (site p x) = p := by
  simp [label,site,cutIns,show ∀ b, ins b x 0=b by intro b;rfl]
lemma siteBack (x : Dir (n+1)) : site (label x) (cut x) = x := by
  simp [site,label,insCut]
lemma siteEq (p q : Bool) (x y : Dir n) : site p x = site q y ↔ p=q ∧ x=y := by
  constructor
  · intro h
    exact ⟨by simpa only [sites] using congrArg label h,
      by simpa only [site,cutIns] using congrArg cut h⟩
  · rintro ⟨rfl,rfl⟩;rfl
lemma flipSite (p : Bool) (x : Dir n) (i : Fin (n+1)) :
    flip (site p x) i = site (!p) (step x i) := by
  funext j
  cases i using Fin.cases <;> cases j using Fin.cases <;>
    simp [step,flip,site,ins,parityFlip]
  exact Ne.symm (Fin.succ_ne_zero _)

def sitesEquiv (n : ℕ) : Bool × Dir n ≃ Dir (n+1) where
  toFun a := site a.1 a.2
  invFun x := (label x, cut x)
  left_inv := by rintro ⟨p,x⟩; simp [sites,show cut (site p x) = x from cutIns ..]
  right_inv := siteBack

def join (a b : Cfg n) (x : Dir (n+1)) := if label x then b (cut x) else a (cut x)
lemma joinSite (a b : Cfg n) (p : Bool) (x : Dir n) :
    join a b (site p x) = if p then b x else a x := by
  rw [join,sites,site,cutIns]
lemma joinBack (v : Cfg (n+1)) : join (v ∘ site false) (v ∘ site true) = v := by
  funext x
  have e := siteBack x
  unfold join
  cases a : label x <;> rw [a] at e <;> simp [e]

lemma packFlip (a b : Cfg n) (y : Dir n) :
    flip (join a b) (site false y) = join (flip a y) b ∧
    flip (join a b) (site true y) = join a (flip b y) := by
  constructor <;> funext z <;>
    obtain ⟨⟨p,x⟩,rfl⟩ := (sitesEquiv n).surjective z <;>
    cases p <;> simp [flip,sitesEquiv,siteEq,joinSite]

def checkBit (x : Cfg n) (i : Dir n) := ∏ j : Fin (n+1), signZ (x (step i j))
lemma bitSite (a b : Cfg n) (p : Bool) (x : Dir n) :
    bit (join a b) (site (!p) x) = checkBit (if p then b else a) x := by
  rw [bit,hood,prod_image (inj _).injOn]
  cases p <;> simp [flipSite,joinSite,checkBit]

abbrev HalfSigns (n : ℕ) := Dir n → Fin (n+1) → ℂ
def restricted (b : Edge (Dim n) → ℂ) (p : Bool) : HalfSigns n :=
  fun y j => b (site p y,j)
def coeff (s : HalfSigns n) (x : Cfg n) (i : Dir n) :=
  ∑ j, s i j * (-Complex.I) * signZ (x i) * checkBit x (step i j)
lemma separateWeight (s : Edge (Dim n) → ℂ) (p : Bool) (a b : Cfg n) (i : Dir n) :
    weight s (site p i) (join a b) = coeff (restricted s p) (if p then b else a) i := by
  unfold weight coeff restricted
  simp only [flipSite,bitSite,joinSite]
  cases p <;> rfl

def halfOp (s : HalfSigns n) (v : Cfg n → ℂ) (a : Cfg n) :=
    ∑ i, coeff s a i * v (flip a i)
theorem splitEquation (s : Edge (Dim n) → ℂ) (z : ℂ) (v : Cfg (n+1) → ℂ)
    (eq : ∀ x, z*v x = ∑ y, weight s y x * v (flip x y)) (a b : Cfg n) :
    z*v (join a b) = halfOp (restricted s false) (fun u => v (join u b)) a +
                     halfOp (restricted s true) (fun u => v (join a u)) b := by
  rw [eq,← Equiv.sum_comp (sitesEquiv n),Fintype.sum_prod_type,Fintype.sum_bool,add_comm]
  simp only [sitesEquiv,Equiv.coe_fn_mk,separateWeight,halfOp,Bool.false_eq_true,ite_true,ite_false,
    fun i => (packFlip a b i).1,fun i => (packFlip a b i).2]
end Cube.Walk
