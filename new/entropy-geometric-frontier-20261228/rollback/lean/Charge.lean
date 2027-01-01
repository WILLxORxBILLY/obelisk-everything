import Undo

/-! At cut six, expose the complete outward prefix and the high return tap.
    The command switch exchanges the two old rows in a fixed sector.
    All integer variables below count occurrences; there is no probability law. -/
namespace Charge
set_option autoImplicit false
set_option maxHeartbeats 3000000
abbrev Pair := ℤ × ℤ

/-- The (plus,minus) counts among switches from a positive-oriented row
    in the high and low sectors, then from its mate. -/
structure Plan where
  big : Pair
  small : Pair
  mateBig : Pair
  mateSmall : Pair

def possible (x : Pair) (p n K : ℤ) : Prop :=
  0 ≤ x.1 ∧ x.1 ≤ p*K ∧ 0 ≤ x.2 ∧ x.2 ≤ n*K

def noAddedLoss (x : Pair) (p n : ℤ) : Prop := n*x.1 = p*x.2
def mass (x : Pair) := x.1+x.2

def admissible (K : ℤ) (w : Plan) : Prop :=
  possible w.big 38 34 K ∧ possible w.small 30 26 K ∧
  possible w.mateBig 32 36 K ∧ possible w.mateSmall 28 32 K

/-- Each old cell retains its own sign mean on revealing which branch was taken. -/
def maximal (w : Plan) : Prop :=
  noAddedLoss w.big 38 34 ∧ noAddedLoss w.small 30 26 ∧
  noAddedLoss w.mateBig 32 36 ∧ noAddedLoss w.mateSmall 28 32

def fair (K : ℤ) (w : Plan) : Prop :=
  38*K - w.big.1 + w.mateBig.1 = 34*K - w.big.2 + w.mateBig.2 ∧
  30*K - w.small.1 + w.mateSmall.1 = 26*K - w.small.2 + w.mateSmall.2

def margin (w : Plan) : Prop :=
  mass w.big + mass w.small = mass w.mateBig + mass w.mateSmall

def switches (w : Plan) :=
  mass w.big + mass w.small + mass w.mateBig + mass w.mateSmall

def target (K t : ℤ) : Plan :=
  ⟨(19*(K-29*t),17*(K-29*t)), (15*(K+35*t),13*(K+35*t)),
   (16*(K+29*t),18*(K+29*t)), (14*(K-35*t),16*(K-35*t))⟩

theorem classification (K : ℤ) (w : Plan) :
    admissible K w ∧ maximal w ∧ fair K w ∧ margin w ↔
    ∃ t : ℤ, -K ≤ 35*t ∧ 35*t ≤ K ∧ w = target K t := by
  constructor
  · rintro ⟨ha,hm,hf,hd⟩
    have e : w.big.1 - w.big.2 + w.mateBig.2 - w.mateBig.1 = 4*K := by
      unfold fair at hf; omega
    unfold admissible possible at ha
    unfold maximal noAddedLoss at hm
    unfold fair at hf
    unfold margin mass at hd
    let a := 9*w.big.1 - 10*w.big.2
    let b := 7*w.small.1 - 8*w.small.2
    have eq1 : w.big.1 = 19*a ∧ w.big.2 = 17*a := by unfold a; omega
    have eq2 : w.small.1 = 15*b ∧ w.small.2 = 13*b := by unfold b; omega
    have eq3 : w.mateBig.1 = 16*(2*K-a) ∧ w.mateBig.2 = 18*(2*K-a) := by omega
    have eq4 : w.mateSmall.1 = 14*(2*K-b) ∧ w.mateSmall.2 = 16*(2*K-b) := by omega
    let t := 6*(a-K)+5*(b-K)
    have eq5 : a = K-29*t ∧ b = K+35*t := by unfold t; omega
    refine ⟨t, by omega, by omega, ?_⟩
    calc
      w = ⟨w.big,w.small,w.mateBig,w.mateSmall⟩ := rfl
      _ = _ := by
        unfold target
        congr 1 <;> apply Prod.ext <;> dsimp <;> omega
  · rintro ⟨t,hl,hu,rfl⟩
    unfold admissible maximal fair margin noAddedLoss possible mass target
    dsimp
    omega

theorem bill (K t : ℤ) : switches (target K t) = 128*(K-t) := by
  unfold switches mass target; dsimp; ring

theorem least (K : ℤ) (hK : 0 ≤ K) :
    let lo := 128*(K - K/35)
    (∀ w, admissible K w → maximal w → fair K w → margin w → lo ≤ switches w) ∧
    ∃ w, admissible K w ∧ maximal w ∧ fair K w ∧ margin w ∧ switches w = lo := by
  dsimp only
  constructor
  · intro w a b c d
    obtain ⟨t,_,u,rfl⟩ := (classification K w).mp ⟨a,b,c,d⟩
    rw [bill]; omega
  · have j := (classification K (target K (K/35))).mpr ⟨K/35, by omega, by omega,rfl⟩
    exact ⟨_,j.1,j.2.1,j.2.2.1,j.2.2.2,bill _ _⟩

theorem first (K : ℤ) (lt : K < 35) (w : Plan)
    (a : admissible K w) (b : maximal w) (c : fair K w) (d : margin w) :
    w = target K 0 ∧ switches w = 128*K := by
  obtain ⟨t,l,u,rfl⟩ := (classification K w).mp ⟨a,b,c,d⟩
  have h : t = 0 := by omega
  simp [bill,h]

theorem threshold :
    admissible 35 (target 35 1) ∧ maximal (target 35 1) ∧ fair 35 (target 35 1) ∧
    margin (target 35 1) ∧ switches (target 35 1) = 4352 := by
  have h := (classification 35 (target 35 1)).mpr ⟨1,by norm_num,by norm_num,rfl⟩
  exact ⟨h.1,h.2.1,h.2.2.1,h.2.2.2, by rw [bill]; norm_num⟩

end Charge

#print axioms Charge.classification
#print axioms Charge.bill
#print axioms Charge.least
#print axioms Charge.first
#print axioms Charge.threshold
