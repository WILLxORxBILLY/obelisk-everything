import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.IntervalCases
import Mathlib.Data.Fintype.Sigma
import SinkRankTwo
import Mathlib.Tactic.NormNum
import Mathlib.Data.Finset.Powerset
open SinkTwo Finset
open scoped Classical
noncomputable section
namespace SinkTwo.Dag
variable {s n : ℕ} (D : Dag n s)

theorem logThree (t : X n) :
    8 ∣ D.series t - (D.layer t ∅ +
      2 * ∑ i : Fin s, D.layer t {i} +
      4 * ∑ m ∈ (univ : Finset (Fin s)).powersetCard 2, D.layer t m) := by
  let u := (univ : Finset (Fin s)).powerset
  let g (m : Finset (Fin s)) :=
    (if m=∅ then D.layer t ∅ else 0) +
    2 * (∑ i : Fin s, if m={i} then D.layer t {i} else 0) +
    4 * (if m.card=2 then D.layer t m else 0)
  have h2 : u.filter (fun m => m.card=2) = (univ : Finset (Fin s)).powersetCard 2 := by
    ext; simp [u]
  have eq : (∑ m ∈ u, g m) = D.layer t ∅ + 2 * (∑ i : Fin s, D.layer t {i}) +
      4 * ∑ m ∈ (univ : Finset (Fin s)).powersetCard 2, D.layer t m := by
    unfold g
    rw [sum_add_distrib,sum_add_distrib,← mul_sum,← mul_sum,← sum_filter (fun m : Finset (Fin s) => m.card=2),h2,sum_comm]
    simp [u]
  rw [← eq,series,← sum_sub_distrib]
  apply dvd_sum
  intro m _
  by_cases e : m = ∅
  · subst m; simp [g]
  by_cases d : m.card = 1
  · obtain ⟨i,rfl⟩ := card_eq_one.mp d
    simp [g]
  have ne : ∀ i, m ≠ {i} := fun i hi => d (by simp [hi])
  by_cases b : m.card=2
  · simp [g,e,ne,b]
  simp only [g,e,ne,b,↓reduceIte,sum_const_zero,mul_zero,add_zero,sub_zero]
  have h := card_pos.mpr (nonempty_iff_ne_empty.mpr e)
  exact dvd_mul_of_dvd_left (show (8:ℤ) ∣ 2^m.card from
    pow_dvd_pow (2:ℤ) (show 3 ≤ m.card by omega)) _

/-- A two-omission layer has the same unique shift rule as a single. -/
theorem shifted (t : X n) (m : Finset (Fin s)) (l v : L s)
    (inj : Function.Injective D.M) (hl : D.M l = D.rhs t ∅)
    (hv : ∀ w, D.M v w = mask m w.2) :
    D.layer t m = if passes m (l+v) then sg (D.phase (l+v)) else 0 := by
  apply D.layerAt _ _ _ inj
  rw [D.MAdd,hl]
  funext w
  simp [rhs,mask,hv]

theorem phaseDiff (v : L s) (a b : L s) :
    D.phase (a+b+v)+D.phase (a+b) =
      (D.phase (a+v)+D.phase a)+(D.phase (b+v)+D.phase b)+(D.phase v+D.phase 0) := by
  have aux (q : L s) : D.phase (q+v) + D.phase q =
      D.phase v + D.phase 0 + ∑ i, ((q i).1*(v i).2+(v i).1*(q i).2) := by
    simp only [phase,inner,Pi.add_apply,Prod.fst_add,Prod.snd_add,Pi.zero_apply,
      Prod.fst_zero,Prod.snd_zero,zero_mul,add_mul,mul_add,sum_add_distrib]
    have h (x y z : K) : (x+y)+(x+z) = y+z := by
      rw [add_add_add_comm,two,zero_add]
    generalize (∑ i, (q i).1 * (q i).2) = x
    generalize (∑ i, (q i).1 * (D.d i).1) = y
    generalize (∑ i, (q i).2 * (D.d i).2) = z
    simp only [sum_const_zero,add_zero]
    ring_nf
    simp [show (2:K)=0 by decide +kernel]
  rw [aux,aux,aux]
  simp only [Pi.add_apply,Prod.fst_add,Prod.snd_add,add_mul,mul_add,sum_add_distrib]
  abel_nf
  simp [show (3:K) = 1 by decide +kernel]
end SinkTwo.Dag

namespace Nine
/-- Signed carry. a counts singles, c counts negative singles, b is the signed double sum. -/
theorem carry (a c b p D : ℤ) (hp : p=0 ∨ p=1)
    (h : 8 ∣ D - ((1-2*p) + 2*(a-2*c) + 4*b)) :
    8 ∣ D - ((1-2*((p+a)%2)) + 4*((1+p)*a + a/2 + c + b)) := by
  obtain ⟨q,hq⟩ := h
  have e : a%2=0 ∨ a%2=1 := by omega
  rcases hp with rfl | rfl <;> rcases e with e|e <;> norm_num at * <;> omega

variable {T : Type} [AddCommGroup T]
def diff (x : T) (f : T → K) := fun y => f (y+x)+f y
def det (a b : T →+ K) (x y : T) := a x*b y+a y*b x
def quad (a b : T →+ K) (c d : K) := fun t => (a t+c)*(b t+d)
def four (f : T → K) (x y z w : T) := diff w (diff z (diff y (diff x f))) 0

theorem diffAdd (x : T) (f g : T → K) : diff x (f+g) = diff x f + diff x g := by
  funext y; simp only [diff,Pi.add_apply]; abel

theorem diffProd (x : T) (f g : T → K) :
    diff x (f*g) = diff x f * (fun y => g (y+x)) + f * diff x g := by
  funext y
  simp only [diff,Pi.mul_apply,Pi.add_apply,add_mul,mul_add]
  rw [add_assoc,← add_assoc (f y*g (y+x)),two,zero_add]

theorem diffQuad (a b : T →+ K) (c d : K) (x y : T) :
    diff y (diff x (quad a b c d)) = fun _ => det a b x y := by
  funext t
  simp only [diff,quad,map_add,det]
  ring_nf
  simp [show (2:K)=0 by decide +kernel,show (4:K)=0 by decide +kernel]

theorem diffConst (x : T) (a : K) : diff x (fun _ => a) = 0 := by
  funext t; exact two _

def Q (f : T → K) (A : T → T → K) :=
  ∀ x y, diff y (diff x f) = fun _ => A x y

theorem third (f g : T → K) (A B : T → T → K) (hf : Q f A) (hg : Q g B)
    (x y z : T) : diff z (diff y (diff x (f*g))) =
      (fun t => A x y * diff z g (t+y+x) + A x z * diff y g (t+z+x) +
        diff x f t * B y z + A y z * diff x g (t+z+y) +
        diff y f t * B x z + diff z f t * B x y) := by
  have sh (a : T) (u : T → K) (v : T) :
      diff v (fun t => u (t+a)) = fun t => diff v u (t+a) := by
    funext t
    simp only [diff]; rw [add_right_comm t v a]
  rw [diffProd,diffAdd,diffProd,diffProd,hf,sh,hg,diffAdd,diffAdd,diffAdd,
    diffProd,diffProd,diffProd,diffProd]
  simp only [sh,hg _ _,hf _ _,diffConst]
  funext t
  simp only [Pi.add_apply,Pi.mul_apply,Pi.zero_apply,zero_mul,mul_zero,zero_add,add_zero]
  have e : diff z (fun t => g (t+y+x)) t = diff z g (t+y+x) := by
    simp only [diff]; rw [add_right_comm t z y,add_right_comm (t+y) z x]
  rw [e]
  abel

theorem fourProd (f g : T → K) (A B : T → T → K) (hf : Q f A) (hg : Q g B)
    (x y z w : T) : four (f*g) x y z w =
      A x y * B z w + A x z * B y w + A x w * B y z +
      A y z * B x w + A y w * B x z + A z w * B x y := by
  unfold four
  rw [third f g A B hf hg]
  have a (u v : T) : diff u f (v+w) + diff u f v = A u w := congrFun (hf u w) v
  have b (u v : T) : diff u g (v+w) + diff u g v = B u w := congrFun (hg u w) v
  have move (u v : T) : w+u+v=u+v+w := by abel
  rw [show ∀ q : T → K, diff w q 0 = q w + q 0 by intro q; simp only [diff,zero_add]]
  rw [← a x 0,← a y 0,← a z 0,← b z (y+x),← b y (z+x),← b x (z+y)]
  simp only [zero_add,move,
    add_mul,mul_add]
  abel

theorem cancelPair (a b c d : T →+ K) (e f g h i j k l : K) (x y z w : T) :
    four (quad a b e f * quad c d g h + quad a b i j * quad c d k l) x y z w = 0 := by
  have add (r s : T → K) : four (r+s) x y z w = four r x y z w + four s x y z w := by
    simp only [four,diffAdd,Pi.add_apply]
  rw [add,fourProd _ _ _ _ (diffQuad a b e f) (diffQuad c d g h),
    fourProd _ _ _ _ (diffQuad a b i j) (diffQuad c d k l),two]

theorem cancelSingle (a b c : T →+ K) (e f g : K) (x y z w : T) :
    four (quad a b e f * (fun t => c t + g)) x y z w = 0 := by
  have q : Q (fun t => c t+g) (fun _ _ => 0) := by
    intro i j
    have eq : diff i (fun t => c t+g) = fun _ => c i := by
      funext t
      simp only [diff,map_add]
      rw [add_comm (c t) (c i),add_assoc (c i) (c t) g,add_assoc (c i),two,add_zero]
    rw [eq,diffConst]; rfl
  rw [fourProd _ _ _ _ (diffQuad a b e f) q]
  simp

/-- The six ways of putting two row directions into four linear forms. -/
def mixed (a b c d : T →+ K) (x y z w : T) :=
  det a b x y * det c d z w + det a c x y * det b d z w +
  det a d x y * det b c z w + det b c x y * det a d z w +
  det b d x y * det a c z w + det c d x y * det a b z w

theorem pairFormula (a b c d : T →+ K) (e f g h : K) (x y z w : T) :
    four (quad a b e f * quad c d g h) x y z w = mixed a b c d x y z w := by
  rw [fourProd _ _ _ _ (diffQuad a b e f) (diffQuad c d g h)]
  unfold mixed det
  ring

theorem classCost (m : ℕ) (lo : 2 ≤ m) (hi : m ≤ 4) :
    m*(2*m-1) ≤ 9*(m-1) + (if m=4 then 1 else 0) := by
  interval_cases m <;> decide +kernel

variable {I : Type} [Fintype I]
theorem budget (u : ℕ) (m : I → ℕ) (lo : ∀ i, 2 ≤ m i)
    (hu : 1 ≤ u) (bound : u + ∑ i, (m i-1) ≤ 4) :
    ∑ i, m i*(2*m i-1) ≤ 28 := by
  have all (i : I) : 10 * (m i * (2*m i - 1)) ≤ 94 * (m i - 1) := by
    have e : m i-1 ≤ ∑ j, (m j-1) := single_le_sum (f:=fun j => m j-1)
      (fun _ _ => Nat.zero_le _) (mem_univ i)
    have l := lo i
    have h : m i ≤ 4 := by omega
    generalize m i = z at *
    interval_cases z <;> decide +kernel
  have z := sum_le_sum (s:=univ) (fun i _ => all i)
  rw [← mul_sum,← mul_sum] at z
  omega


/-- A slot is an unordered pair of distinct linear forms in a single class. -/
abbrev slot (k : ℕ) := ↥((univ : Finset (Fin (2*k))).powersetCard 2)
abbrev slots (m : I → ℕ) := Σ i, slot (m i)
theorem slotsBound (u : ℕ) (m : I → ℕ) (lo : ∀ i, 2 ≤ m i)
    (hu : 1 ≤ u) (h : u + ∑ i, (m i-1) ≤ 4) :
    Fintype.card (slots m) ≤ 28 := by
  rw [Fintype.card_sigma]
  refine le_trans (sum_le_sum (g:=fun i => m i*(2*m i-1)) ?_) (budget u m lo hu h)
  intro i _
  have e : m i-1 ≤ ∑ j, (m j-1) := single_le_sum (f:=fun j => m j-1)
    (fun _ _ => Nat.zero_le _) (mem_univ i)
  have l := lo i
  have b : m i ≤ 4 := by omega
  simp only [slot,Fintype.card_coe,card_powersetCard,card_univ,Fintype.card_fin]
  generalize m i = z at *
  interval_cases z <;> decide +kernel

def channel (m : I → ℕ) (L : ∀ i, Fin (2*m i) → T →+ K)
    (x y : T) (p : slots m) : K :=
  ∑ a ∈ p.2.val, ∑ b ∈ p.2.val, if a < b then det (L p.1 a) (L p.1 b) x y else 0

def key {k : ℕ} (a b : Fin (2*k)) (h : a < b) : slot k :=
  ⟨{a,b},by simp [mem_powersetCard,h.ne]⟩

omit [Fintype I] in
theorem readDet (m : I → ℕ) (L : ∀ i, Fin (2*m i) → T →+ K)
    (i : I) (a b : Fin (2*m i)) (h : a < b) (x y : T) :
    channel m L x y ⟨i,key a b h⟩ = det (L i a) (L i b) x y := by
  simp [channel,key,h.ne,h,not_lt.mpr h.le]

variable {B : Type} [Fintype B]
def via (bits : B → I → K) (q : B → K) :=
  ∀ c : B → K, (∀ i, ∑ j, c j * bits j i = 0) → ∑ j, c j * q j = 0

omit [Fintype I] in
theorem viaSum {E : Type} (S : Finset E) (bits : B → I → K) (f : E → B → K)
    (h : ∀ e ∈ S, via bits (f e)) : via bits (fun j => ∑ e ∈ S, f e j) := by
  intro c hc
  simp only [mul_sum]
  rw [sum_comm]
  exact sum_eq_zero fun i hi => h i hi c hc

omit [Fintype I] in
theorem viaMixed (m : I → ℕ) (L : ∀ i, Fin (2*m i) → T →+ K)
    (i : I) (a b c d : Fin (2*m i)) (h : a<b) (g : b<c) (k : c<d)
    (x y : B → T) (z w : T) :
    via (fun j => channel m L (x j) (y j))
      (fun j => mixed (L i a) (L i b) (L i c) (L i d) (x j) (y j) z w) := by
  intro u hu
  have aux (p q : Fin (2*m i)) (hp : p<q) :
      (∑ j, u j * det (L i p) (L i q) (x j) (y j)) = 0 := by
    have r := hu ⟨i,key p q hp⟩
    simp only [readDet] at r
    exact r
  simp only [mixed,mul_add,← mul_assoc,sum_add_distrib,← sum_mul,aux a b h,aux a c (h.trans g),
    aux a d ((h.trans g).trans k),aux b c g,aux b d (g.trans k),aux c d k,zero_mul,zero_add]

def mixRows (q : B → I → K) (v : B → K) (i : I) := ∑ j, v j * q j i
theorem cap (m : I → ℕ) (L : ∀ i, Fin (2*m i) → T →+ K)
    (x y : B → T) (q : B → B → K)
    (h : ∀ i, via (fun j => channel m L (x j) (y j)) (fun j => q j i))
    (inj : Function.Injective (mixRows q)) (u : ℕ) (lo : ∀ i, 2 ≤ m i)
    (hu : 1 ≤ u) (sz : u + ∑ i, (m i-1) ≤ 4) :
    Fintype.card B ≤ 28 := by
  let f := mixRows (fun j => channel m L (x j) (y j))
  have hf : Function.Injective f := by
    intro a b hab
    apply inj
    funext i
    have eq := h i (a+b) (fun r => by
      simp only [Pi.add_apply,add_mul,sum_add_distrib]
      change f a r + f b r = 0
      rw [hab,two])
    simp only [Pi.add_apply,add_mul,sum_add_distrib] at eq
    exact add_right_cancel (eq.trans (two _).symm)
  have p := Fintype.card_le_of_injective f hf
  rw [Fintype.card_fun,Fintype.card_fun,ZMod.card,Nat.pow_le_pow_iff_right (by decide +kernel : 1<2)] at p
  exact p.trans (slotsBound u m lo hu sz)

-- Begin generated minor
abbrev Word := Fin 30 → K
def minor (v : Word) : Word :=
  ![v 20,
    v 19,
    v 10,
    v 29,
    v 17,
    v 9,
    v 8 + v 12 + v 15 + v 18 + v 23 + v 24 + v 26 + v 27 + v 28,
    v 16,
    v 6 + v 13 + v 15 + v 18 + v 22 + v 23 + v 26 + v 27 + v 28,
    v 5,
    v 2,
    v 25,
    v 6 + v 13 + v 15 + v 18 + v 22 + v 23 + v 24 + v 27 + v 28,
    v 8 + v 12 + v 15 + v 18 + v 22 + v 24 + v 26 + v 27 + v 28,
    v 21,
    v 6 + v 8 + v 12 + v 13 + v 22 + v 23 + v 24 + v 26 + v 28,
    v 7,
    v 4,
    v 6 + v 8 + v 12 + v 13 + v 22 + v 23 + v 24 + v 26 + v 27,
    v 1,
    v 0,
    v 14,
    v 8 + v 12 + v 13 + v 15 + v 18 + v 24 + v 26 + v 27 + v 28,
    v 6 + v 8 + v 12 + v 15 + v 18 + v 24 + v 26 + v 27 + v 28,
    v 6 + v 12 + v 13 + v 15 + v 18 + v 22 + v 23 + v 27 + v 28,
    v 11,
    v 6 + v 8 + v 13 + v 15 + v 18 + v 22 + v 23 + v 27 + v 28,
    v 6 + v 8 + v 12 + v 13 + v 18 + v 22 + v 23 + v 24 + v 26,
    v 6 + v 8 + v 12 + v 13 + v 15 + v 22 + v 23 + v 24 + v 26,
    v 3]

set_option maxHeartbeats 1200000 in
theorem involutive (v : Word) : minor (minor v) = v := by
  funext i
  have split : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 ∨ i=6 ∨ i=7 ∨ i=8 ∨ i=9 ∨ i=10 ∨ i=11 ∨ i=12 ∨ i=13 ∨ i=14 ∨ i=15 ∨ i=16 ∨ i=17 ∨ i=18 ∨ i=19 ∨ i=20 ∨ i=21 ∨ i=22 ∨ i=23 ∨ i=24 ∨ i=25 ∨ i=26 ∨ i=27 ∨ i=28 ∨ i=29 := by omega
  rcases split with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · change (v 0) = v 0
    rfl
  · change (v 1) = v 1
    rfl
  · change (v 2) = v 2
    rfl
  · change (v 3) = v 3
    rfl
  · change (v 4) = v 4
    rfl
  · change (v 5) = v 5
    rfl
  · change (v 6 + v 13 + v 15 + v 18 + v 22 + v 23 + v 26 + v 27 + v 28) + (v 6 + v 13 + v 15 + v 18 + v 22 + v 23 + v 24 + v 27 + v 28) + (v 6 + v 8 + v 12 + v 13 + v 22 + v 23 + v 24 + v 26 + v 28) + (v 6 + v 8 + v 12 + v 13 + v 22 + v 23 + v 24 + v 26 + v 27) + (v 6 + v 8 + v 12 + v 15 + v 18 + v 24 + v 26 + v 27 + v 28) + (v 6 + v 12 + v 13 + v 15 + v 18 + v 22 + v 23 + v 27 + v 28) + (v 6 + v 8 + v 13 + v 15 + v 18 + v 22 + v 23 + v 27 + v 28) + (v 6 + v 8 + v 12 + v 13 + v 18 + v 22 + v 23 + v 24 + v 26) + (v 6 + v 8 + v 12 + v 13 + v 15 + v 22 + v 23 + v 24 + v 26) = v 6
    ring_nf
    simp [show (6:K) = 0 by decide +kernel, show (8:K) = 0 by decide +kernel, show (9:K) = 1 by decide +kernel]
  · change (v 7) = v 7
    rfl
  · change (v 8 + v 12 + v 15 + v 18 + v 23 + v 24 + v 26 + v 27 + v 28) + (v 8 + v 12 + v 15 + v 18 + v 22 + v 24 + v 26 + v 27 + v 28) + (v 6 + v 8 + v 12 + v 13 + v 22 + v 23 + v 24 + v 26 + v 28) + (v 6 + v 8 + v 12 + v 13 + v 22 + v 23 + v 24 + v 26 + v 27) + (v 8 + v 12 + v 13 + v 15 + v 18 + v 24 + v 26 + v 27 + v 28) + (v 6 + v 8 + v 12 + v 15 + v 18 + v 24 + v 26 + v 27 + v 28) + (v 6 + v 8 + v 13 + v 15 + v 18 + v 22 + v 23 + v 27 + v 28) + (v 6 + v 8 + v 12 + v 13 + v 18 + v 22 + v 23 + v 24 + v 26) + (v 6 + v 8 + v 12 + v 13 + v 15 + v 22 + v 23 + v 24 + v 26) = v 8
    ring_nf
    simp [show (6:K) = 0 by decide +kernel, show (8:K) = 0 by decide +kernel, show (9:K) = 1 by decide +kernel]
  · change (v 9) = v 9
    rfl
  · change (v 10) = v 10
    rfl
  · change (v 11) = v 11
    rfl
  · change (v 8 + v 12 + v 15 + v 18 + v 23 + v 24 + v 26 + v 27 + v 28) + (v 8 + v 12 + v 15 + v 18 + v 22 + v 24 + v 26 + v 27 + v 28) + (v 6 + v 8 + v 12 + v 13 + v 22 + v 23 + v 24 + v 26 + v 28) + (v 6 + v 8 + v 12 + v 13 + v 22 + v 23 + v 24 + v 26 + v 27) + (v 8 + v 12 + v 13 + v 15 + v 18 + v 24 + v 26 + v 27 + v 28) + (v 6 + v 8 + v 12 + v 15 + v 18 + v 24 + v 26 + v 27 + v 28) + (v 6 + v 12 + v 13 + v 15 + v 18 + v 22 + v 23 + v 27 + v 28) + (v 6 + v 8 + v 12 + v 13 + v 18 + v 22 + v 23 + v 24 + v 26) + (v 6 + v 8 + v 12 + v 13 + v 15 + v 22 + v 23 + v 24 + v 26) = v 12
    ring_nf
    simp [show (6:K) = 0 by decide +kernel, show (8:K) = 0 by decide +kernel, show (9:K) = 1 by decide +kernel]
  · change (v 6 + v 13 + v 15 + v 18 + v 22 + v 23 + v 26 + v 27 + v 28) + (v 6 + v 13 + v 15 + v 18 + v 22 + v 23 + v 24 + v 27 + v 28) + (v 6 + v 8 + v 12 + v 13 + v 22 + v 23 + v 24 + v 26 + v 28) + (v 6 + v 8 + v 12 + v 13 + v 22 + v 23 + v 24 + v 26 + v 27) + (v 8 + v 12 + v 13 + v 15 + v 18 + v 24 + v 26 + v 27 + v 28) + (v 6 + v 12 + v 13 + v 15 + v 18 + v 22 + v 23 + v 27 + v 28) + (v 6 + v 8 + v 13 + v 15 + v 18 + v 22 + v 23 + v 27 + v 28) + (v 6 + v 8 + v 12 + v 13 + v 18 + v 22 + v 23 + v 24 + v 26) + (v 6 + v 8 + v 12 + v 13 + v 15 + v 22 + v 23 + v 24 + v 26) = v 13
    ring_nf
    simp [show (6:K) = 0 by decide +kernel, show (8:K) = 0 by decide +kernel, show (9:K) = 1 by decide +kernel]
  · change (v 14) = v 14
    rfl
  · change (v 8 + v 12 + v 15 + v 18 + v 23 + v 24 + v 26 + v 27 + v 28) + (v 6 + v 13 + v 15 + v 18 + v 22 + v 23 + v 26 + v 27 + v 28) + (v 6 + v 13 + v 15 + v 18 + v 22 + v 23 + v 24 + v 27 + v 28) + (v 8 + v 12 + v 15 + v 18 + v 22 + v 24 + v 26 + v 27 + v 28) + (v 8 + v 12 + v 13 + v 15 + v 18 + v 24 + v 26 + v 27 + v 28) + (v 6 + v 8 + v 12 + v 15 + v 18 + v 24 + v 26 + v 27 + v 28) + (v 6 + v 12 + v 13 + v 15 + v 18 + v 22 + v 23 + v 27 + v 28) + (v 6 + v 8 + v 13 + v 15 + v 18 + v 22 + v 23 + v 27 + v 28) + (v 6 + v 8 + v 12 + v 13 + v 15 + v 22 + v 23 + v 24 + v 26) = v 15
    ring_nf
    simp [show (6:K) = 0 by decide +kernel, show (8:K) = 0 by decide +kernel, show (9:K) = 1 by decide +kernel]
  · change (v 16) = v 16
    rfl
  · change (v 17) = v 17
    rfl
  · change (v 8 + v 12 + v 15 + v 18 + v 23 + v 24 + v 26 + v 27 + v 28) + (v 6 + v 13 + v 15 + v 18 + v 22 + v 23 + v 26 + v 27 + v 28) + (v 6 + v 13 + v 15 + v 18 + v 22 + v 23 + v 24 + v 27 + v 28) + (v 8 + v 12 + v 15 + v 18 + v 22 + v 24 + v 26 + v 27 + v 28) + (v 8 + v 12 + v 13 + v 15 + v 18 + v 24 + v 26 + v 27 + v 28) + (v 6 + v 8 + v 12 + v 15 + v 18 + v 24 + v 26 + v 27 + v 28) + (v 6 + v 12 + v 13 + v 15 + v 18 + v 22 + v 23 + v 27 + v 28) + (v 6 + v 8 + v 13 + v 15 + v 18 + v 22 + v 23 + v 27 + v 28) + (v 6 + v 8 + v 12 + v 13 + v 18 + v 22 + v 23 + v 24 + v 26) = v 18
    ring_nf
    simp [show (6:K) = 0 by decide +kernel, show (8:K) = 0 by decide +kernel, show (9:K) = 1 by decide +kernel]
  · change (v 19) = v 19
    rfl
  · change (v 20) = v 20
    rfl
  · change (v 21) = v 21
    rfl
  · change (v 6 + v 13 + v 15 + v 18 + v 22 + v 23 + v 26 + v 27 + v 28) + (v 6 + v 13 + v 15 + v 18 + v 22 + v 23 + v 24 + v 27 + v 28) + (v 8 + v 12 + v 15 + v 18 + v 22 + v 24 + v 26 + v 27 + v 28) + (v 6 + v 8 + v 12 + v 13 + v 22 + v 23 + v 24 + v 26 + v 28) + (v 6 + v 8 + v 12 + v 13 + v 22 + v 23 + v 24 + v 26 + v 27) + (v 6 + v 12 + v 13 + v 15 + v 18 + v 22 + v 23 + v 27 + v 28) + (v 6 + v 8 + v 13 + v 15 + v 18 + v 22 + v 23 + v 27 + v 28) + (v 6 + v 8 + v 12 + v 13 + v 18 + v 22 + v 23 + v 24 + v 26) + (v 6 + v 8 + v 12 + v 13 + v 15 + v 22 + v 23 + v 24 + v 26) = v 22
    ring_nf
    simp [show (6:K) = 0 by decide +kernel, show (8:K) = 0 by decide +kernel, show (9:K) = 1 by decide +kernel]
  · change (v 8 + v 12 + v 15 + v 18 + v 23 + v 24 + v 26 + v 27 + v 28) + (v 6 + v 13 + v 15 + v 18 + v 22 + v 23 + v 26 + v 27 + v 28) + (v 6 + v 13 + v 15 + v 18 + v 22 + v 23 + v 24 + v 27 + v 28) + (v 6 + v 8 + v 12 + v 13 + v 22 + v 23 + v 24 + v 26 + v 28) + (v 6 + v 8 + v 12 + v 13 + v 22 + v 23 + v 24 + v 26 + v 27) + (v 6 + v 12 + v 13 + v 15 + v 18 + v 22 + v 23 + v 27 + v 28) + (v 6 + v 8 + v 13 + v 15 + v 18 + v 22 + v 23 + v 27 + v 28) + (v 6 + v 8 + v 12 + v 13 + v 18 + v 22 + v 23 + v 24 + v 26) + (v 6 + v 8 + v 12 + v 13 + v 15 + v 22 + v 23 + v 24 + v 26) = v 23
    ring_nf
    simp [show (6:K) = 0 by decide +kernel, show (8:K) = 0 by decide +kernel, show (9:K) = 1 by decide +kernel]
  · change (v 8 + v 12 + v 15 + v 18 + v 23 + v 24 + v 26 + v 27 + v 28) + (v 6 + v 13 + v 15 + v 18 + v 22 + v 23 + v 24 + v 27 + v 28) + (v 8 + v 12 + v 15 + v 18 + v 22 + v 24 + v 26 + v 27 + v 28) + (v 6 + v 8 + v 12 + v 13 + v 22 + v 23 + v 24 + v 26 + v 28) + (v 6 + v 8 + v 12 + v 13 + v 22 + v 23 + v 24 + v 26 + v 27) + (v 8 + v 12 + v 13 + v 15 + v 18 + v 24 + v 26 + v 27 + v 28) + (v 6 + v 8 + v 12 + v 15 + v 18 + v 24 + v 26 + v 27 + v 28) + (v 6 + v 8 + v 12 + v 13 + v 18 + v 22 + v 23 + v 24 + v 26) + (v 6 + v 8 + v 12 + v 13 + v 15 + v 22 + v 23 + v 24 + v 26) = v 24
    ring_nf
    simp [show (6:K) = 0 by decide +kernel, show (8:K) = 0 by decide +kernel, show (9:K) = 1 by decide +kernel]
  · change (v 25) = v 25
    rfl
  · change (v 8 + v 12 + v 15 + v 18 + v 23 + v 24 + v 26 + v 27 + v 28) + (v 6 + v 13 + v 15 + v 18 + v 22 + v 23 + v 26 + v 27 + v 28) + (v 8 + v 12 + v 15 + v 18 + v 22 + v 24 + v 26 + v 27 + v 28) + (v 6 + v 8 + v 12 + v 13 + v 22 + v 23 + v 24 + v 26 + v 28) + (v 6 + v 8 + v 12 + v 13 + v 22 + v 23 + v 24 + v 26 + v 27) + (v 8 + v 12 + v 13 + v 15 + v 18 + v 24 + v 26 + v 27 + v 28) + (v 6 + v 8 + v 12 + v 15 + v 18 + v 24 + v 26 + v 27 + v 28) + (v 6 + v 8 + v 12 + v 13 + v 18 + v 22 + v 23 + v 24 + v 26) + (v 6 + v 8 + v 12 + v 13 + v 15 + v 22 + v 23 + v 24 + v 26) = v 26
    ring_nf
    simp [show (6:K) = 0 by decide +kernel, show (8:K) = 0 by decide +kernel, show (9:K) = 1 by decide +kernel]
  · change (v 8 + v 12 + v 15 + v 18 + v 23 + v 24 + v 26 + v 27 + v 28) + (v 6 + v 13 + v 15 + v 18 + v 22 + v 23 + v 26 + v 27 + v 28) + (v 6 + v 13 + v 15 + v 18 + v 22 + v 23 + v 24 + v 27 + v 28) + (v 8 + v 12 + v 15 + v 18 + v 22 + v 24 + v 26 + v 27 + v 28) + (v 6 + v 8 + v 12 + v 13 + v 22 + v 23 + v 24 + v 26 + v 27) + (v 8 + v 12 + v 13 + v 15 + v 18 + v 24 + v 26 + v 27 + v 28) + (v 6 + v 8 + v 12 + v 15 + v 18 + v 24 + v 26 + v 27 + v 28) + (v 6 + v 12 + v 13 + v 15 + v 18 + v 22 + v 23 + v 27 + v 28) + (v 6 + v 8 + v 13 + v 15 + v 18 + v 22 + v 23 + v 27 + v 28) = v 27
    ring_nf
    simp [show (6:K) = 0 by decide +kernel, show (8:K) = 0 by decide +kernel, show (9:K) = 1 by decide +kernel]
  · change (v 8 + v 12 + v 15 + v 18 + v 23 + v 24 + v 26 + v 27 + v 28) + (v 6 + v 13 + v 15 + v 18 + v 22 + v 23 + v 26 + v 27 + v 28) + (v 6 + v 13 + v 15 + v 18 + v 22 + v 23 + v 24 + v 27 + v 28) + (v 8 + v 12 + v 15 + v 18 + v 22 + v 24 + v 26 + v 27 + v 28) + (v 6 + v 8 + v 12 + v 13 + v 22 + v 23 + v 24 + v 26 + v 28) + (v 8 + v 12 + v 13 + v 15 + v 18 + v 24 + v 26 + v 27 + v 28) + (v 6 + v 8 + v 12 + v 15 + v 18 + v 24 + v 26 + v 27 + v 28) + (v 6 + v 12 + v 13 + v 15 + v 18 + v 22 + v 23 + v 27 + v 28) + (v 6 + v 8 + v 13 + v 15 + v 18 + v 22 + v 23 + v 27 + v 28) = v 28
    ring_nf
    simp [show (6:K) = 0 by decide +kernel, show (8:K) = 0 by decide +kernel, show (9:K) = 1 by decide +kernel]
  · change (v 29) = v 29
    rfl

theorem noMinor (m : I → ℕ) (L : ∀ i, Fin (2*m i) → T →+ K)
    (x y : Fin 30 → T) (q : Fin 30 → Fin 30 → K)
    (hm : mixRows q = minor)
    (h : ∀ i, via (fun j => channel m L (x j) (y j)) (fun j => q j i))
    (u : ℕ) (lo : ∀ i, 2 ≤ m i)
    (hu : 1 ≤ u) (sz : u + ∑ i, (m i-1) ≤ 4) : False := by
  have inj : Function.Injective (mixRows q) := by
    rw [hm]
    exact Function.LeftInverse.injective (g:=minor) involutive
  have e := cap m L x y q h inj u lo hu sz
  rw [Fintype.card_fin] at e
  omega
-- End generated minor

def Res (v : ℤ) (p h : K) := 8 ∣ v - (sg p + 4 * SinkTwo.val h)
theorem resUnique {v w : ℤ} {p h q k : K} (hv : Res v p h) (hw : Res w q k)
    (e : 8 ∣ v-w) : p=q ∧ h=k := by
  unfold Res at *
  rcases bit p with rfl|rfl <;> rcases bit h with rfl|rfl <;>
    rcases bit q with rfl|rfl <;> rcases bit k with rfl|rfl <;>
    simp [sg,SinkTwo.val] at * <;> omega

theorem resAdd {v : ℤ} {p h : K} (e : Res v p h) (b a : K) :
    Res (v + 2 * (sg b * SinkTwo.val a)) (p+a) (h + a*(1+p+b)) := by
  unfold Res at *
  have t : 8 ∣ sg p + 4 * SinkTwo.val h + 2 * (sg b * SinkTwo.val a) -
      (sg (p+a) + 4 * SinkTwo.val (h+a*(1+p+b))) := by
    rcases bit p with rfl|rfl <;> rcases bit h with rfl|rfl <;>
      rcases bit a with rfl|rfl <;> rcases bit b with rfl|rfl <;> decide +kernel
  omega

theorem resFour {v : ℤ} {p h : K} (e : Res v p h) (b a : K) :
    Res (v + 4 * (sg b * SinkTwo.val a)) p (h+a) := by
  unfold Res at *
  have t : 8 ∣ 4 * SinkTwo.val h + 4*(sg b * SinkTwo.val a) - 4*SinkTwo.val (h+a) := by
    rcases bit h with rfl|rfl <;> rcases bit a with rfl|rfl <;>
      rcases bit b with rfl|rfl <;> decide +kernel
  omega

omit [Fintype I] in
theorem pairInsert (s : Finset I) (i : I) (hi : i ∉ s) (a : I → K) :
    (∑ m ∈ (insert i s).powersetCard 2, ∏ j ∈ m, a j) =
      (∑ m ∈ s.powersetCard 2, ∏ j ∈ m, a j) + a i*(∑ j ∈ s, a j) := by
  rw [powersetCard_succ_insert hi 1,sum_union]
  · have inj : Set.InjOn (insert i) (↑(powersetCard 1 s) : Set (Finset I)) := by
      intro t ht u hu eq
      have h1 : i ∉ t := fun h => hi ((mem_powersetCard.mp ht).1 h)
      have h2 : i ∉ u := fun h => hi ((mem_powersetCard.mp hu).1 h)
      simpa [h1,h2] using congrArg (fun x : Finset I => x.erase i) eq
    rw [sum_image inj,powersetCard_one,sum_map,mul_sum]
    congr 1
    exact sum_congr rfl fun j hj => by
      change (∏ k ∈ insert i ({j} : Finset I), a k) = _
      simp [show i ≠ j from fun e => hi (e.symm ▸ hj)]
  · rw [disjoint_left]
    intro m h g
    obtain ⟨t,_,rfl⟩ := mem_image.mp g
    exact hi ((mem_powersetCard.mp h).1 (mem_insert_self i t))

omit [Fintype I] in
theorem singles (s : Finset I) (p : K) (b a : I → K) :
    Res (sg p + 2*∑ i ∈ s, sg (b i)*SinkTwo.val (a i)) (p+∑ i ∈ s, a i)
      ((∑ i ∈ s, a i*(1+p+b i)) + ∑ m ∈ s.powersetCard 2, ∏ j ∈ m, a j) := by
  induction s using Finset.induction_on with
  | empty =>
    have ez : (∅ : Finset I).powersetCard 2 = ∅ := by ext x; simp; rintro rfl; simp
    rw [ez]; simp [Res,SinkTwo.val]
  | @insert i s hi ih =>
    rw [sum_insert hi,sum_insert hi,sum_insert hi,pairInsert s i hi]
    have h := resAdd ih (b i) (a i)
    convert h using 1
    · ring
    · abel
    · ring

omit [Fintype I] in
theorem doubles (s : Finset I) (p h : K) (b a : I → K) (v : ℤ) (e : Res v p h) :
    Res (v+4*∑ i ∈ s, sg (b i)*SinkTwo.val (a i)) p (h+∑ i ∈ s, a i) := by
  induction s using Finset.induction_on with
  | empty => simpa using e
  | @insert i s hi ih =>
    rw [sum_insert hi,sum_insert hi]
    convert resFour ih (b i) (a i) using 1
    · ring
    · abel

variable {n s : ℕ}
def feasible (D : Dag n s) (m : Finset (Fin s)) (v : L s) :=
  ∀ w, D.M v w = Dag.mask m w.2

theorem shifts (D : Dag n s) (l : X n → L s) (top : D.Top l)
    (inj : Function.Injective D.M) (m : Finset (Fin s)) :
    ∃ (v : L s) (c : K), (c=1 ↔ ∃ w, feasible D m w) ∧
    ∀ t, D.layer t m = sg (D.phase (l t+v)) *
      SinkTwo.val (c*∏ i ∈ m, (((l t+v) i).1+1)*(((l t+v) i).2+1)) := by
  by_cases h : ∃ w, feasible D m w
  · obtain ⟨v,hv⟩ := h
    refine ⟨v,1,iff_of_true rfl ⟨v,hv⟩,?_⟩
    intro t
    rw [D.shifted _ _ _ _ inj (top t) hv,one_mul]
    have eq (j : Pair) : (j.1+1)*(j.2+1) = if j=0 then 1 else 0 := by
      rcases j with ⟨a,b⟩
      rcases bit a with rfl|rfl <;> rcases bit b with rfl|rfl <;> decide +kernel
    simp_rw [eq]
    split
    · rename_i yes
      rw [prod_eq_one (fun i hi => by simp [yes i hi])]
      simp [SinkTwo.val]
    · rename_i no
      unfold Dag.passes at no
      push Not at no
      obtain ⟨j,hj,ne⟩ := no
      rw [prod_eq_zero hj (ite_eq_right ne)]
      simp [SinkTwo.val]
  · refine ⟨0,0,by simp [h],?_⟩
    intro t
    simp only [zero_mul,show SinkTwo.val 0=0 by decide +kernel,mul_zero]
    apply sum_eq_zero
    intro k _
    have ne : D.M k ≠ D.rhs t m := by
      intro hk
      apply h
      refine ⟨l t+k,?_⟩
      intro w
      rw [D.MAdd,top,hk,Pi.add_apply]
      simp only [Dag.rhs,Dag.mask,sum_empty,add_zero]
      rw [← add_assoc,two,zero_add]
    simp [Dag.coeff,ne]

def omission (l : X n → L s) (v : Finset (Fin s) → L s)
    (c : Finset (Fin s) → K) (m : Finset (Fin s)) (t : X n) :=
  c m * ∏ i ∈ m, (((l t+v m) i).1+1)*(((l t+v m) i).2+1)

theorem logDigits (D : Dag n s) (l : X n → L s) (top : D.Top l)
    (inj : Function.Injective D.M) :
    ∃ (v : Finset (Fin s) → L s) (c : Finset (Fin s) → K),
    (∀ m, c m=1 ↔ ∃ w, feasible D m w) ∧
    ∀ t, let A := fun i => omission l v c {i} t
         let p := D.phase (l t)
         Res (D.series t) (p + ∑ i, A i)
           ((∑ i, A i*(1+p+D.phase (l t+v {i}))) +
             (∑ m ∈ univ.powersetCard 2, ∏ j ∈ m, A j) +
             ∑ m ∈ univ.powersetCard 2, omission l v c m t) := by
  choose v c hc hv using shifts D l top inj
  refine ⟨v,c,hc,?_⟩
  intro t
  have zer : D.layer t ∅ = sg (D.phase (l t)) := by
    rw [D.layerAt _ _ _ inj (top t)]
    simp [Dag.passes]
  have k := D.logThree t
  rw [zer] at k
  have a := singles univ (D.phase (l t)) (fun i => D.phase (l t+v {i}))
    (fun i => omission l v c {i} t)
  have b := doubles (univ.powersetCard 2) _ _ (fun m => D.phase (l t+v m))
    (fun m => omission l v c m t) _ a
  have he (m : Finset (Fin s)) : D.layer t m =
      sg (D.phase (l t+v m)) * SinkTwo.val (omission l v c m t) := hv m t
  simp_rw [he] at k
  unfold Res at b
  simpa only [Res,sub_add_sub_cancel] using dvd_add k b

omit [Fintype I] in
theorem fourSum (s : Finset I) (f : I → T → K) (x y z w : T) :
    four (fun t => ∑ i ∈ s, f i t) x y z w = ∑ i ∈ s, four (f i) x y z w := by
  simp only [four,diff,sum_add_distrib]

/-- An arbitrary finite sum of translated four-form products, each internal to
one class. Every independent square submatrix of its fourth differences has size ≤ 28. -/
theorem classCap {E : Type} (S : Finset E) (m : I → ℕ)
    (L : ∀ i, Fin (2*m i) → T →+ K) (f : E → T → K)
    (hf : ∀ e ∈ S, ∃ (i : I) (a b c d : Fin (2*m i)) (p q r t : K),
      a < b ∧ b < c ∧ c < d ∧ f e =
        quad (L i a) (L i b) p q * quad (L i c) (L i d) r t)
    (x y z w : B → T)
    (inj : Function.Injective (mixRows (fun j i =>
      four (fun t => ∑ e ∈ S, f e t) (x j) (y j) (z i) (w i))))
    (u : ℕ) (lo : ∀ i, 2 ≤ m i) (hu : 1 ≤ u)
    (sz : u + ∑ i, (m i-1) ≤ 4) : Fintype.card B ≤ 28 := by
  refine cap m L x y _ ?_ inj u lo hu sz
  intro i
  simp only [fourSum]
  refine viaSum S _ (fun e j => four (f e) (x j) (y j) (z i) (w i)) ?_
  intro e he
  obtain ⟨k,a,b,c,d,p,q,r,t,ab,bc,cd,eq⟩ := hf e he
  simp only [eq,pairFormula]
  exact viaMixed m L k a b c d ab bc cd x y (z i) (w i)

theorem fourAdd (r s : T → K) (x y z w : T) :
    four (fun t => r t+s t) x y z w = four r x y z w + four s x y z w := by
  change four (r+s) x y z w = _
  simp only [four,diffAdd,Pi.add_apply]
theorem invariant (f : T → K) (x y z w : T)
    (h : ∀ t, f (t+x) = f t) : four f x y z w = 0 := by
  have e : diff x f = 0 := funext fun t => by simp [diff,h]
  unfold four
  rw [e]
  simp [diff]

def center (D : Dag n s) (l : X n → L s) (top : D.Top l) (inj : Function.Injective D.M) :
    X n →+ L s where
  toFun t := l t + l 0
  map_zero' := by funext i; exact Prod.ext (two _) (two _)
  map_add' := D.centered l top inj

def left (A : X n →+ L s) (i : Fin s) : X n →+ K where
  toFun x := (A x i).1
  map_add' := by intros; simp
  map_zero' := by simp
def right (A : X n →+ L s) (i : Fin s) : X n →+ K where
  toFun x := (A x i).2
  map_add' := by intros; simp
  map_zero' := by simp

theorem testEq (l : X n → L s) (A : X n →+ L s) (e : ∀ t, A t = l t + l 0)
    (v : L s) (i : Fin s) :
    (fun t => (((l t+v) i).1+1)*(((l t+v) i).2+1)) =
    quad (left A i) (right A i) (((l 0+v) i).1+1) (((l 0+v) i).2+1) := by
  funext t
  have r (a b c : K) : a+b+1 = a+c+(c+b+1) := by
    rw [← add_assoc (a+c),← add_assoc (a+c),add_assoc a c c,two,add_zero]
  simp only [quad,left,right,AddMonoidHom.coe_mk,ZeroHom.coe_mk,e,Pi.add_apply,
    Prod.fst_add,Prod.snd_add]
  exact congrArg₂ (· * ·) (r _ _ _) (r _ _ _)

theorem affinePhase (D : Dag n s) (l : X n → L s) (A : X n →+ L s)
    (e : ∀ t, A t = l t + l 0) (v : L s) :
    ∃ (f : X n →+ K) (b : K), ∀ t, 1+D.phase (l t)+D.phase (l t+v) = f t+b := by
  let g (t : L s) := D.phase (t+v)+D.phase t
  let f : X n →+ K := {
    toFun t := g (A t) + g 0
    map_zero' := by simp
    map_add' := by
      intro x y
      rw [map_add,show g (A x+A y)=g (A x)+g (A y)+g 0 by simpa only [g,zero_add] using D.phaseDiff v (A x) (A y)]
      abel }
  refine ⟨f,1+g (l 0),?_⟩
  intro t
  change _ = g (A t) + g 0 + _
  rw [e,show g (l t+l 0)=g (l t)+g (l 0)+g 0 by simpa only [g,zero_add] using D.phaseDiff v (l t) (l 0),
    add_assoc (g (l t)+g (l 0)),two,add_zero,add_add_add_comm,two,add_zero]
  unfold g
  abel

abbrev Masks (s : ℕ) := Finset (Fin s)
def bottom (D : Dag n s) (l : X n → L s) (v : Masks s → L s) (c : Masks s → K)
    (t : X n) := D.phase (l t) + ∑ i, omission l v c {i} t
def upper (D : Dag n s) (l : X n → L s) (v : Masks s → L s) (c : Masks s → K)
    (t : X n) :=
  (∑ i, omission l v c {i} t*(1+D.phase (l t)+D.phase (l t+v {i}))) +
    (∑ m ∈ univ.powersetCard 2, ∏ j ∈ m, omission l v c {j} t) +
    ∑ m ∈ univ.powersetCard 2, omission l v c m t

theorem pairStatus (D : Dag n s) (c : Masks s → K)
    (h : ∀ m, c m=1 ↔ ∃ w, feasible D m w)
    (i j : Fin s) (ne : i ≠ j) (hi : c {i}=1) : c {i,j}=c {j} := by
  obtain ⟨a,ha⟩ := (h _).mp hi
  have r : c {i,j}=1 ↔ c {j}=1 := by
    rw [h,h]
    constructor
    · rintro ⟨b,hb⟩
      refine ⟨a+b,?_⟩
      intro w
      rw [D.MAdd,Pi.add_apply,ha,hb]
      simp only [Dag.mask,sum_pair ne,sum_singleton]
      rw [← add_assoc,two,zero_add]
    · rintro ⟨b,hb⟩
      refine ⟨a+b,?_⟩
      intro w
      rw [D.MAdd,Pi.add_apply,ha,hb]
      simp [Dag.mask,ne]
  rcases bit (c {j}) with e|e
  · exact ((bit _).resolve_right (by simp [r,e])).trans e.symm
  · exact (r.mpr e).trans e.symm

theorem unitRadical (D : Dag n s) (l : X n → L s) (v : Masks s → L s)
    (c : Masks s → K) (h : ∀ m, c m=1 ↔ ∃ w, feasible D m w)
    (A : X n →+ L s) (e : ∀ t, A t=l t+l 0)
    (x : X n) (supp : ∀ i, c {i}=0 → A x i=0) (y z w : X n) :
    four (upper D l v c) x y z w = 0 := by
  have sing (i : Fin s) : four (fun t => omission l v c {i} t *
      (1+D.phase (l t)+D.phase (l t+v {i}))) x y z w = 0 := by
    obtain ⟨f,b,r⟩ := affinePhase D l A e (v {i})
    simp_rw [r]
    rcases bit (c {i}) with hi|hi
    · apply invariant
      simp [omission,hi]
    · simp only [omission,hi,one_mul,prod_singleton]
      have t := testEq l A e (v {i}) i
      have a := cancelSingle (left A i) (right A i) f
        (((l 0+v {i}) i).1+1) (((l 0+v {i}) i).2+1) b x y z w
      rw [← t] at a
      exact a
  let P (m : Masks s) (t : X n) := (∏ i ∈ m, omission l v c {i} t)+omission l v c m t
  have pr (i j : Fin s) (ne : i ≠ j) (hi : c {i}=1) :
      four (P {i,j}) x y z w = 0 := by
    have cp := pairStatus D c h i j ne hi
    rcases bit (c {j}) with hj|hj
    · apply invariant; simp [P,omission,ne,cp,hj]
    · have a := cancelPair (left A i) (right A i) (left A j) (right A j)
        (((l 0+v {i}) i).1+1) (((l 0+v {i}) i).2+1)
        (((l 0+v {j}) j).1+1) (((l 0+v {j}) j).2+1)
        (((l 0+v {i,j}) i).1+1) (((l 0+v {i,j}) i).2+1)
        (((l 0+v {i,j}) j).1+1) (((l 0+v {i,j}) j).2+1) x y z w
      rw [← testEq l A e (v {i}) i,← testEq l A e (v {j}) j,
        ← testEq l A e (v {i,j}) i,← testEq l A e (v {i,j}) j] at a
      simp only [P,omission,hi,hj,cp,one_mul,prod_pair ne,prod_singleton]
      exact a
  have pair (m : Masks s) (hm : m ∈ (univ : Masks s).powersetCard 2) :
      four (P m) x y z w = 0 := by
    obtain ⟨i,j,ne,rfl⟩ := card_eq_two.mp (mem_powersetCard.mp hm).2
    rcases bit (c {i}) with hi|hi
    · rcases bit (c {j}) with hj|hj
      · apply invariant
        intro t
        have q (k : Fin s) (hk : c {k}=0) : l (t+x) k = l t k := by
          have u := congrFun (show A (t+x) = A t+A x from map_add _ _ _) k
          rw [Pi.add_apply,supp k hk,add_zero,e,e,Pi.add_apply,Pi.add_apply] at u
          exact add_right_cancel u
        simp only [P,omission,hi,hj,prod_pair ne,zero_mul,Pi.add_apply,q i hi,q j hj]
      · rw [pair_comm i j]; exact pr j i ne.symm hj
    · exact pr i j ne hi
  have ee : upper D l v c = fun t =>
      (∑ i, omission l v c {i} t*(1+D.phase (l t)+D.phase (l t+v {i}))) +
      ∑ m ∈ (univ : Masks s).powersetCard 2, P m t := by
    funext t
    simp only [upper,P,sum_add_distrib,add_assoc]
  rw [ee,fourAdd,fourSum,fourSum,sum_eq_zero (fun i _ => sing i),sum_eq_zero pair,zero_add]

def proj (A : X n →+ L s) (c : Masks s → K) : X n →+ L s where
  toFun x i := if c {i}=0 then A x i else 0
  map_zero' := by funext i; simp
  map_add' := by intro x y; funext i; split <;> simp_all

def sp (x y : L s) := ∑ i, ((x i).1*(y i).2+(y i).1*(x i).2)

theorem phasePol (D : Dag n s) (l : X n → L s) (A : X n →+ L s)
    (e : ∀ t, A t=l t+l 0) (x y : X n) :
    pol (fun t => D.phase (l t)) x y = sp (A x) (A y) := by
  have r (t : X n) : l t = A t + l 0 := by
    rw [e,add_assoc,show l 0+l 0=0 from by funext i;exact Prod.ext (two _) (two _),add_zero]
  have p (u w : L s) : D.phase (u+w) + D.phase u =
      D.phase w + D.phase 0 + sp u w := by
    simp only [Dag.phase,sp,inner,Pi.add_apply,Prod.fst_add,Prod.snd_add,Pi.zero_apply,
      Prod.fst_zero,Prod.snd_zero,zero_mul,add_mul,mul_add,sum_add_distrib,sum_const_zero,add_zero]
    ring_nf
    simp [show (2:K)=0 by decide +kernel]
  simp only [pol]
  rw [r (x+y),r x,r y,map_add,add_right_comm (A x) (A y) (l 0),p,add_comm (A y),
    add_assoc _ (D.phase (l 0 + A y)) (D.phase (l 0)),p]
  simp only [sp,Pi.add_apply,Prod.fst_add,Prod.snd_add,add_mul,mul_add,sum_add_distrib]
  abel_nf
  simp [show (2:K)=0 by decide +kernel]

theorem bottomPol (D : Dag n s) (l : X n → L s) (v : Masks s → L s)
    (c : Masks s → K) (A : X n →+ L s) (e : ∀ t, A t=l t+l 0) (x y : X n) :
    pol (bottom D l v c) x y = sp (proj A c x) (proj A c y) := by
  have a (i : Fin s) :
      pol (omission l v c {i}) x y =
      c {i} * ((A x i).1*(A y i).2+(A y i).1*(A x i).2) := by
    have t := testEq l A e (v {i}) i
    have h := prodPol (left A i) (right A i) (((l 0+v {i}) i).1+1)
      (((l 0+v {i}) i).2+1) x y
    change pol (quad _ _ _ _) x y = _ at h
    rw [← t] at h
    simp only [pol,omission,prod_singleton,← mul_add]
    exact congrArg (fun z => c {i}*z) h
  have b : pol (bottom D l v c) x y =
      pol (fun t => D.phase (l t)) x y + ∑ i, pol (omission l v c {i}) x y := by
    simp only [pol,bottom,sum_add_distrib]
    abel
  rw [b,phasePol D l A e]
  simp only [sp,← sum_add_distrib]
  apply sum_congr rfl
  intro i _
  rw [a]
  rcases bit (c {i}) with h|h <;> simp [proj,h]

theorem spAdd (a b c : L s) : sp (a+b) c = sp a c + sp b c := by
  simp only [sp,Pi.add_apply,Prod.fst_add,Prod.snd_add,add_mul,mul_add,sum_add_distrib]
  abel

theorem spOrt (x : L s) (ne : x ≠ 0) : ∑ y, sg (sp x y) = 0 := by
  have comm (a b : L s) : sp a b = sp b a := by
    unfold sp; exact sum_congr rfl fun _ _ => add_comm _ _
  rw [SinkTwo.orth (sp x) (fun a b => by rw [comm,spAdd,comm a,comm b])]
  split
  · rename_i eq
    exfalso
    apply ne
    funext i
    have h (p : Pair) := congrFun eq (fun j => if i=j then p else 0)
    have l := h (0,1)
    have r := h (1,0)
    simp [sp,apply_ite,ite_mul] at l r
    exact Prod.ext l r
  · rfl

theorem tooLarge (B : X 12 →+ L 8) (inj : Function.Injective B)
    (g : X 6 →+ X 12) (gi : Function.Injective g)
    (iso : ∀ x y, sp (B (g x)) (B y) = 0) : False := by
  let f (w : L 8) := ∑ x : X 6, sg (sp (B (g x)) w)
  have pos (w : L 8) : 0 ≤ f w := by
    unfold f
    rw [SinkTwo.orth (fun x => sp (B (g x)) w) (fun x y => by rw [map_add,map_add,spAdd])]
    split <;> simp
  have tot : (∑ w, f w) = 65536 := by
    unfold f
    rw [sum_comm,sum_eq_single (0 : X 6)]
    · simp [sp,sg,L,Pair,K,ZMod.card]
    · intro x _ hx
      exact spOrt _ (fun he => hx (gi (inj (by simpa using he))))
    · simp
  have r : (∑ y : X 12, f (B y)) ≤ ∑ w, f w := by
    rw [← sum_image inj.injOn]
    exact sum_le_sum_of_subset_of_nonneg (subset_univ _) (fun w _ _ => pos w)
  rw [tot] at r
  have e (y : X 12) : f (B y) = 64 := by simp [f,iso,sg,X,K,ZMod.card]
  simp [e,X,K,ZMod.card] at r

theorem fail (D : Dag 12 8) (p h : X 12 → K)
    (spec : ∀ t, Res (D.series t) (p t) (h t))
    (g : X 6 →+ X 12) (gi : Function.Injective g) (iso : ∀ x y, pol p (g x) y = 0)
    (detect : ∀ x, (∀ y, pol p x y=0) → (∀ y z w, four h x y z w=0) → x=0) :
    False := by
  have st (t : X 12) := D.singleton t (by
    have a := spec t
    unfold Res at a
    rcases Dag.sgUnit (p t) with e|e <;> omega)
  have inj := (st 0).1
  choose l hl using fun t => (st t).2
  obtain ⟨v,c,hc,r⟩ := logDigits D l hl inj
  have eq (t : X 12) : p t=bottom D l v c t ∧ h t=upper D l v c t :=
    resUnique (spec t) (r t) (by simp)
  have ep := funext (fun t => (eq t).1)
  have eh := funext (fun t => (eq t).2)
  let A := center D l hl inj
  have e (t : X 12) : A t = l t + l 0 := rfl
  let B := proj A c
  have b (x y : X 12) : pol p x y = sp (B x) (B y) := by
    rw [ep]; exact bottomPol D l v c A e x y
  have ker (x : X 12) (hx : B x=0) : x=0 := by
    apply detect
    · intro y; rw [b,hx]; simp [sp]
    · rw [eh]
      apply unitRadical D l v c hc A e
      intro i hi
      have q := congrFun hx i
      simpa [B,proj,hi] using q
  refine tooLarge B ?_ g gi (fun x y => (b (g x) y).symm.trans (iso x y))
  intro x y he
  have z (u : X 12) : u+u=0 := funext fun _ => two _
  have yy : B y+B y=0 := by rw [← map_add,z,map_zero]
  exact add_right_cancel ((ker (x+y) (by rw [map_add,he,yy])).trans (z y).symm)

namespace Target
abbrev E := X 12
def lit (m : ℕ) (x : E) := ∏ j : Fin 12, if m.testBit j.val then x j else 1
def poly (ms : List ℕ) (x : E) := (ms.map (fun m => lit m x)).sum
def cycles : List ℕ := [785,2145,674,1290,1108,2188]
def hc4 := poly cycles
def flip (x : E) : E := fun i => x i + 1
def cyl (m : ℕ) (x : E) : ℤ := ∏ j : Fin 12, if m.testBit j.val then SinkTwo.val (x j+1) else 1

theorem andBit (a b : K) : SinkTwo.val (a*b) = SinkTwo.val a * SinkTwo.val b := by
  rcases bit a with rfl|rfl <;> rcases bit b with rfl|rfl <;> decide +kernel
omit [Fintype I] in
theorem andProd (s : Finset I) (f : I → K) :
    SinkTwo.val (∏ i ∈ s, f i) = ∏ i ∈ s, SinkTwo.val (f i) := by
  induction s using Finset.induction_on with
  | empty => simp [SinkTwo.val]
  | @insert i s hi ih => rw [prod_insert hi,prod_insert hi,andBit,ih]
theorem signLit (m : ℕ) (x : E) :
    sg (lit m (flip x)) = 1-2*cyl m x := by
  have e (a : K) : sg a=1-2*SinkTwo.val a := by
    rcases bit a with rfl|rfl <;> decide +kernel
  rw [e,lit,andProd,cyl]
  congr 2
  exact prod_congr rfl fun i _ => by split <;> rfl

theorem cylOr (a b : ℕ) (x : E) : cyl (a ||| b) x = cyl a x * cyl b x := by
  unfold cyl
  rw [← prod_mul_distrib]
  apply prod_congr rfl
  intro i _
  rw [Nat.testBit_or]
  cases a.testBit i.val <;> cases b.testBit i.val <;>
    rcases bit (x i+1) with e|e <;> simp [e,SinkTwo.val]

def gf (t : E) (m : ℕ) := ∏ j : Fin 12,
  if m.testBit j.val then (1:ℤ) else 2*SinkTwo.val (t j+1)
def tr (t : E) (a : ℕ) (l : List ℕ) :=
  ∑ x : E, sg (dot t x) * cyl a x * sg (poly l (flip x))
theorem trCons (t : E) (a m : ℕ) (l : List ℕ) :
    tr t a (m::l) = tr t a l - 2*tr t (a ||| m) l := by
  unfold tr
  rw [mul_sum,← sum_sub_distrib]
  apply sum_congr rfl
  intro x _
  rw [show poly (m::l) (flip x) = lit m (flip x)+poly l (flip x) by simp [poly],
    sgAdd,signLit,cylOr]
  ring
theorem trNil (t : E) (a : ℕ) : tr t a [] = gf t a := by
  have localbit (b : Bool) (p : K) :
      (∑ x : K, sg (p*x)*(if b then SinkTwo.val (x+1) else 1)) =
        if b then 1 else 2 * SinkTwo.val (p+1) := by
    cases b <;> rcases bit p with rfl|rfl <;> decide +kernel
  unfold tr gf
  simp only [poly,List.map_nil,List.sum_nil,show sg 0=1 by decide +kernel,mul_one,
    dot,sgSum,cyl,← prod_mul_distrib]
  rw [← Fintype.prod_sum (κ:=fun _ : Fin 12 => K)
    (fun j x => sg (t j*x) * (if a.testBit j.val then SinkTwo.val (x+1) else 1))]
  exact prod_congr rfl fun _ _ => localbit _ _

theorem flipWalsh (D : Dag 12 8) (hcalc : ∀ x, D.e+D.base 0 (x,D.run x) = hc4 x)
    (t : E) : tr t 0 cycles = sg (dot t (fun _ => 1)) * D.walsh t := by
  have eq := Equiv.sum_comp (Equiv.addRight (fun _ : Fin 12 => (1:K)))
    (fun x => sg (D.e + D.base t (x,D.run x)))
  unfold Dag.walsh
  rw [← eq,mul_sum]
  apply sum_congr rfl
  intro x _
  have b (y : E) : D.e + D.base t (y,D.run y) = dot t y + hc4 y := by
    rw [← hcalc y]
    simp only [Dag.base,dotAdd,zero_add]
    abel
  have f : flip x = x + (fun _ => 1) := rfl
  have g : cyl 0 x = 1 := by simp [cyl]
  change _ = _ * sg (D.e+D.base t (flip x,D.run (flip x)))
  rw [g,mul_one,b,sgAdd,f,dotRight,sgAdd]
  rcases Dag.sgUnit (dot t (fun _ => 1)) with h|h <;> rw [h] <;> unfold hc4 <;> ring

def bp (a b c d : K) := (a+b)+(c+d)+(a+b)*(c+d)
def blockValue (a b c d : K) : ℤ :=
  let x := SinkTwo.val (a+1)
  let y := SinkTwo.val (b+1)
  let z := SinkTwo.val (c+1)
  let w := SinkTwo.val (d+1)
  1+2*(x+y+z+w-(x+y)*(z+w))+4*x*y*z*w
theorem blockEq (a b c d : K) : Res (blockValue a b c d) (bp a b c d) (1+a*b*c*d) := by
  rcases bit a with rfl|rfl <;> rcases bit b with rfl|rfl <;>
    rcases bit c with rfl|rfl <;> rcases bit d with rfl|rfl <;> unfold Res <;> decide +kernel
def small (a b c : K) := 1+a+b+c+a*b+a*c+b*c
theorem combine {x y z : ℤ} {a b c h j k : K} (e : Res x a h) (f : Res y b j)
    (g : Res z c k) : Res (x+y+z) (1+a+b+c) (small a b c+h+j+k) := by
  have r : Res ((sg a+4*SinkTwo.val h)+(sg b+4*SinkTwo.val j)+(sg c+4*SinkTwo.val k))
      (1+a+b+c) (small a b c+h+j+k) := by
    rcases bit a with rfl|rfl <;> rcases bit b with rfl|rfl <;>
      rcases bit c with rfl|rfl <;> rcases bit h with rfl|rfl <;>
      rcases bit j with rfl|rfl <;> rcases bit k with rfl|rfl <;> unfold Res <;> decide +kernel
  unfold Res at *
  omega
-- Begin transform certificate
def P0 (t : E) := bp (t 2) (t 9) (t 4) (t 7)
def H0 (t : E) := 1+t 2*t 9*t 4*t 7
def P1 (t : E) := bp (t 0) (t 3) (t 8) (t 11)
def H1 (t : E) := 1+t 0*t 3*t 8*t 11
def P2 (t : E) := bp (t 1) (t 6) (t 5) (t 10)
def H2 (t : E) := 1+t 1*t 6*t 5*t 10
def Cub (t : E) := (t 0+1)*(t 5+1)*(t 9+1) +
  (t 0+1)*(t 4+1)*(t 6+1) +
  (t 1+1)*(t 8+1)*(t 9+1) +
  (t 4+1)*(t 8+1)*(t 10+1) +
  (t 5+1)*(t 7+1)*(t 11+1) +
  (t 2+1)*(t 6+1)*(t 11+1) +
  (t 1+1)*(t 3+1)*(t 7+1) +
  (t 2+1)*(t 3+1)*(t 10+1)
def low (t : E) := 1+P0 t+P1 t+P2 t
def high (t : E) := small (P0 t) (P1 t) (P2 t) + H0 t + H1 t + H2 t + Cub t
def model (t : E) : ℤ := blockValue (t 2) (t 9) (t 4) (t 7) +
  blockValue (t 0) (t 3) (t 8) (t 11) +
  blockValue (t 1) (t 6) (t 5) (t 10) +
  4*(SinkTwo.val (t 0+1)*SinkTwo.val (t 5+1)*SinkTwo.val (t 9+1) +
   SinkTwo.val (t 0+1)*SinkTwo.val (t 4+1)*SinkTwo.val (t 6+1) +
   SinkTwo.val (t 1+1)*SinkTwo.val (t 8+1)*SinkTwo.val (t 9+1) +
   SinkTwo.val (t 4+1)*SinkTwo.val (t 8+1)*SinkTwo.val (t 10+1) +
   SinkTwo.val (t 5+1)*SinkTwo.val (t 7+1)*SinkTwo.val (t 11+1) +
   SinkTwo.val (t 2+1)*SinkTwo.val (t 6+1)*SinkTwo.val (t 11+1) +
   SinkTwo.val (t 1+1)*SinkTwo.val (t 3+1)*SinkTwo.val (t 7+1) +
   SinkTwo.val (t 2+1)*SinkTwo.val (t 3+1)*SinkTwo.val (t 10+1))
theorem modelEq (t : E) : Res (model t) (low t) (high t) := by
  unfold model low high P0 P1 P2 H0 H1 H2 Cub
  have r := combine (blockEq (t 2) (t 9) (t 4) (t 7)) (blockEq (t 0) (t 3) (t 8) (t 11)) (blockEq (t 1) (t 6) (t 5) (t 10))
  have r := resFour r 0 ((t 0+1)*(t 5+1)*(t 9+1))
  have r := resFour r 0 ((t 0+1)*(t 4+1)*(t 6+1))
  have r := resFour r 0 ((t 1+1)*(t 8+1)*(t 9+1))
  have r := resFour r 0 ((t 4+1)*(t 8+1)*(t 10+1))
  have r := resFour r 0 ((t 5+1)*(t 7+1)*(t 11+1))
  have r := resFour r 0 ((t 2+1)*(t 6+1)*(t 11+1))
  have r := resFour r 0 ((t 1+1)*(t 3+1)*(t 7+1))
  have r := resFour r 0 ((t 2+1)*(t 3+1)*(t 10+1))
  simp only [andBit,show sg 0=1 by decide +kernel,one_mul] at r
  convert r using 1
  · ring
  · abel
theorem unroll (t : E) (m : ℕ) :
    gf t m = (if m.testBit 0 then (1:ℤ) else 2*SinkTwo.val (t 0+1)) *
    (if m.testBit 1 then (1:ℤ) else 2*SinkTwo.val (t 1+1)) *
    (if m.testBit 2 then (1:ℤ) else 2*SinkTwo.val (t 2+1)) *
    (if m.testBit 3 then (1:ℤ) else 2*SinkTwo.val (t 3+1)) *
    (if m.testBit 4 then (1:ℤ) else 2*SinkTwo.val (t 4+1)) *
    (if m.testBit 5 then (1:ℤ) else 2*SinkTwo.val (t 5+1)) *
    (if m.testBit 6 then (1:ℤ) else 2*SinkTwo.val (t 6+1)) *
    (if m.testBit 7 then (1:ℤ) else 2*SinkTwo.val (t 7+1)) *
    (if m.testBit 8 then (1:ℤ) else 2*SinkTwo.val (t 8+1)) *
    (if m.testBit 9 then (1:ℤ) else 2*SinkTwo.val (t 9+1)) *
    (if m.testBit 10 then (1:ℤ) else 2*SinkTwo.val (t 10+1)) *
    (if m.testBit 11 then (1:ℤ) else 2*SinkTwo.val (t 11+1)) := by
  unfold gf
  simp only [Fin.prod_univ_succ,Fin.prod_univ_zero,mul_one]
  simp only [mul_assoc]
  rfl
theorem gf0 (t : E) : gf t 0 = 4096*(SinkTwo.val (t 0+1)*SinkTwo.val (t 1+1)*SinkTwo.val (t 2+1)*SinkTwo.val (t 3+1)*SinkTwo.val (t 4+1)*SinkTwo.val (t 5+1)*SinkTwo.val (t 6+1)*SinkTwo.val (t 7+1)*SinkTwo.val (t 8+1)*SinkTwo.val (t 9+1)*SinkTwo.val (t 10+1)*SinkTwo.val (t 11+1)) := by
  rw [unroll]
  change (2*SinkTwo.val (t 0+1))*(2*SinkTwo.val (t 1+1))*(2*SinkTwo.val (t 2+1))*(2*SinkTwo.val (t 3+1))*(2*SinkTwo.val (t 4+1))*(2*SinkTwo.val (t 5+1))*(2*SinkTwo.val (t 6+1))*(2*SinkTwo.val (t 7+1))*(2*SinkTwo.val (t 8+1))*(2*SinkTwo.val (t 9+1))*(2*SinkTwo.val (t 10+1))*(2*SinkTwo.val (t 11+1)) = _
  ring
theorem gf2188 (t : E) : gf t 2188 = 256*(SinkTwo.val (t 0+1)*SinkTwo.val (t 1+1)*SinkTwo.val (t 4+1)*SinkTwo.val (t 5+1)*SinkTwo.val (t 6+1)*SinkTwo.val (t 8+1)*SinkTwo.val (t 9+1)*SinkTwo.val (t 10+1)) := by
  rw [unroll]
  change (2*SinkTwo.val (t 0+1))*(2*SinkTwo.val (t 1+1))*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 4+1))*(2*SinkTwo.val (t 5+1))*(2*SinkTwo.val (t 6+1))*(1:ℤ)*(2*SinkTwo.val (t 8+1))*(2*SinkTwo.val (t 9+1))*(2*SinkTwo.val (t 10+1))*(1:ℤ) = _
  ring
theorem gf1108 (t : E) : gf t 1108 = 256*(SinkTwo.val (t 0+1)*SinkTwo.val (t 1+1)*SinkTwo.val (t 3+1)*SinkTwo.val (t 5+1)*SinkTwo.val (t 7+1)*SinkTwo.val (t 8+1)*SinkTwo.val (t 9+1)*SinkTwo.val (t 11+1)) := by
  rw [unroll]
  change (2*SinkTwo.val (t 0+1))*(2*SinkTwo.val (t 1+1))*(1:ℤ)*(2*SinkTwo.val (t 3+1))*(1:ℤ)*(2*SinkTwo.val (t 5+1))*(1:ℤ)*(2*SinkTwo.val (t 7+1))*(2*SinkTwo.val (t 8+1))*(2*SinkTwo.val (t 9+1))*(1:ℤ)*(2*SinkTwo.val (t 11+1)) = _
  ring
theorem gf3292 (t : E) : gf t 3292 = 32*(SinkTwo.val (t 0+1)*SinkTwo.val (t 1+1)*SinkTwo.val (t 5+1)*SinkTwo.val (t 8+1)*SinkTwo.val (t 9+1)) := by
  rw [unroll]
  change (2*SinkTwo.val (t 0+1))*(2*SinkTwo.val (t 1+1))*(1:ℤ)*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 5+1))*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 8+1))*(2*SinkTwo.val (t 9+1))*(1:ℤ)*(1:ℤ) = _
  ring
theorem gf1290 (t : E) : gf t 1290 = 256*(SinkTwo.val (t 0+1)*SinkTwo.val (t 2+1)*SinkTwo.val (t 4+1)*SinkTwo.val (t 5+1)*SinkTwo.val (t 6+1)*SinkTwo.val (t 7+1)*SinkTwo.val (t 9+1)*SinkTwo.val (t 11+1)) := by
  rw [unroll]
  change (2*SinkTwo.val (t 0+1))*(1:ℤ)*(2*SinkTwo.val (t 2+1))*(1:ℤ)*(2*SinkTwo.val (t 4+1))*(2*SinkTwo.val (t 5+1))*(2*SinkTwo.val (t 6+1))*(2*SinkTwo.val (t 7+1))*(1:ℤ)*(2*SinkTwo.val (t 9+1))*(1:ℤ)*(2*SinkTwo.val (t 11+1)) = _
  ring
theorem gf3470 (t : E) : gf t 3470 = 32*(SinkTwo.val (t 0+1)*SinkTwo.val (t 4+1)*SinkTwo.val (t 5+1)*SinkTwo.val (t 6+1)*SinkTwo.val (t 9+1)) := by
  rw [unroll]
  change (2*SinkTwo.val (t 0+1))*(1:ℤ)*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 4+1))*(2*SinkTwo.val (t 5+1))*(2*SinkTwo.val (t 6+1))*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 9+1))*(1:ℤ)*(1:ℤ) = _
  ring
theorem gf1374 (t : E) : gf t 1374 = 32*(SinkTwo.val (t 0+1)*SinkTwo.val (t 5+1)*SinkTwo.val (t 7+1)*SinkTwo.val (t 9+1)*SinkTwo.val (t 11+1)) := by
  rw [unroll]
  change (2*SinkTwo.val (t 0+1))*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 5+1))*(1:ℤ)*(2*SinkTwo.val (t 7+1))*(1:ℤ)*(2*SinkTwo.val (t 9+1))*(1:ℤ)*(2*SinkTwo.val (t 11+1)) = _
  ring
theorem gf3550 (t : E) : gf t 3550 = 8*(SinkTwo.val (t 0+1)*SinkTwo.val (t 5+1)*SinkTwo.val (t 9+1)) := by
  rw [unroll]
  change (2*SinkTwo.val (t 0+1))*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 5+1))*(1:ℤ)*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 9+1))*(1:ℤ)*(1:ℤ) = _
  ring
theorem gf674 (t : E) : gf t 674 = 256*(SinkTwo.val (t 0+1)*SinkTwo.val (t 2+1)*SinkTwo.val (t 3+1)*SinkTwo.val (t 4+1)*SinkTwo.val (t 6+1)*SinkTwo.val (t 8+1)*SinkTwo.val (t 10+1)*SinkTwo.val (t 11+1)) := by
  rw [unroll]
  change (2*SinkTwo.val (t 0+1))*(1:ℤ)*(2*SinkTwo.val (t 2+1))*(2*SinkTwo.val (t 3+1))*(2*SinkTwo.val (t 4+1))*(1:ℤ)*(2*SinkTwo.val (t 6+1))*(1:ℤ)*(2*SinkTwo.val (t 8+1))*(1:ℤ)*(2*SinkTwo.val (t 10+1))*(2*SinkTwo.val (t 11+1)) = _
  ring
theorem gf2734 (t : E) : gf t 2734 = 32*(SinkTwo.val (t 0+1)*SinkTwo.val (t 4+1)*SinkTwo.val (t 6+1)*SinkTwo.val (t 8+1)*SinkTwo.val (t 10+1)) := by
  rw [unroll]
  change (2*SinkTwo.val (t 0+1))*(1:ℤ)*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 4+1))*(1:ℤ)*(2*SinkTwo.val (t 6+1))*(1:ℤ)*(2*SinkTwo.val (t 8+1))*(1:ℤ)*(2*SinkTwo.val (t 10+1))*(1:ℤ) = _
  ring
theorem gf1782 (t : E) : gf t 1782 = 16*(SinkTwo.val (t 0+1)*SinkTwo.val (t 3+1)*SinkTwo.val (t 8+1)*SinkTwo.val (t 11+1)) := by
  rw [unroll]
  change (2*SinkTwo.val (t 0+1))*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 3+1))*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 8+1))*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 11+1)) = _
  ring
theorem gf3838 (t : E) : gf t 3838 = 4*(SinkTwo.val (t 0+1)*SinkTwo.val (t 8+1)) := by
  rw [unroll]
  change (2*SinkTwo.val (t 0+1))*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 8+1))*(1:ℤ)*(1:ℤ)*(1:ℤ) = _
  ring
theorem gf1962 (t : E) : gf t 1962 = 32*(SinkTwo.val (t 0+1)*SinkTwo.val (t 2+1)*SinkTwo.val (t 4+1)*SinkTwo.val (t 6+1)*SinkTwo.val (t 11+1)) := by
  rw [unroll]
  change (2*SinkTwo.val (t 0+1))*(1:ℤ)*(2*SinkTwo.val (t 2+1))*(1:ℤ)*(2*SinkTwo.val (t 4+1))*(1:ℤ)*(2*SinkTwo.val (t 6+1))*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 11+1)) = _
  ring
theorem gf4014 (t : E) : gf t 4014 = 8*(SinkTwo.val (t 0+1)*SinkTwo.val (t 4+1)*SinkTwo.val (t 6+1)) := by
  rw [unroll]
  change (2*SinkTwo.val (t 0+1))*(1:ℤ)*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 4+1))*(1:ℤ)*(2*SinkTwo.val (t 6+1))*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ) = _
  ring
theorem gf2046 (t : E) : gf t 2046 = 4*(SinkTwo.val (t 0+1)*SinkTwo.val (t 11+1)) := by
  rw [unroll]
  change (2*SinkTwo.val (t 0+1))*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 11+1)) = _
  ring
theorem gf4094 (t : E) : gf t 4094 = 2*(SinkTwo.val (t 0+1)) := by
  rw [unroll]
  change (2*SinkTwo.val (t 0+1))*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ) = _
  ring
theorem gf2145 (t : E) : gf t 2145 = 256*(SinkTwo.val (t 1+1)*SinkTwo.val (t 2+1)*SinkTwo.val (t 3+1)*SinkTwo.val (t 4+1)*SinkTwo.val (t 7+1)*SinkTwo.val (t 8+1)*SinkTwo.val (t 9+1)*SinkTwo.val (t 10+1)) := by
  rw [unroll]
  change (1:ℤ)*(2*SinkTwo.val (t 1+1))*(2*SinkTwo.val (t 2+1))*(2*SinkTwo.val (t 3+1))*(2*SinkTwo.val (t 4+1))*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 7+1))*(2*SinkTwo.val (t 8+1))*(2*SinkTwo.val (t 9+1))*(2*SinkTwo.val (t 10+1))*(1:ℤ) = _
  ring
theorem gf2285 (t : E) : gf t 2285 = 32*(SinkTwo.val (t 1+1)*SinkTwo.val (t 4+1)*SinkTwo.val (t 8+1)*SinkTwo.val (t 9+1)*SinkTwo.val (t 10+1)) := by
  rw [unroll]
  change (1:ℤ)*(2*SinkTwo.val (t 1+1))*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 4+1))*(1:ℤ)*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 8+1))*(2*SinkTwo.val (t 9+1))*(2*SinkTwo.val (t 10+1))*(1:ℤ) = _
  ring
theorem gf3189 (t : E) : gf t 3189 = 32*(SinkTwo.val (t 1+1)*SinkTwo.val (t 3+1)*SinkTwo.val (t 7+1)*SinkTwo.val (t 8+1)*SinkTwo.val (t 9+1)) := by
  rw [unroll]
  change (1:ℤ)*(2*SinkTwo.val (t 1+1))*(1:ℤ)*(2*SinkTwo.val (t 3+1))*(1:ℤ)*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 7+1))*(2*SinkTwo.val (t 8+1))*(2*SinkTwo.val (t 9+1))*(1:ℤ)*(1:ℤ) = _
  ring
theorem gf3325 (t : E) : gf t 3325 = 8*(SinkTwo.val (t 1+1)*SinkTwo.val (t 8+1)*SinkTwo.val (t 9+1)) := by
  rw [unroll]
  change (1:ℤ)*(2*SinkTwo.val (t 1+1))*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 8+1))*(2*SinkTwo.val (t 9+1))*(1:ℤ)*(1:ℤ) = _
  ring
theorem gf3435 (t : E) : gf t 3435 = 16*(SinkTwo.val (t 2+1)*SinkTwo.val (t 4+1)*SinkTwo.val (t 7+1)*SinkTwo.val (t 9+1)) := by
  rw [unroll]
  change (1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 2+1))*(1:ℤ)*(2*SinkTwo.val (t 4+1))*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 7+1))*(1:ℤ)*(2*SinkTwo.val (t 9+1))*(1:ℤ)*(1:ℤ) = _
  ring
theorem gf3567 (t : E) : gf t 3567 = 4*(SinkTwo.val (t 4+1)*SinkTwo.val (t 9+1)) := by
  rw [unroll]
  change (1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 4+1))*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 9+1))*(1:ℤ)*(1:ℤ) = _
  ring
theorem gf3455 (t : E) : gf t 3455 = 4*(SinkTwo.val (t 7+1)*SinkTwo.val (t 9+1)) := by
  rw [unroll]
  change (1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 7+1))*(1:ℤ)*(2*SinkTwo.val (t 9+1))*(1:ℤ)*(1:ℤ) = _
  ring
theorem gf3583 (t : E) : gf t 3583 = 2*(SinkTwo.val (t 9+1)) := by
  rw [unroll]
  change (1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 9+1))*(1:ℤ)*(1:ℤ) = _
  ring
theorem gf2787 (t : E) : gf t 2787 = 32*(SinkTwo.val (t 2+1)*SinkTwo.val (t 3+1)*SinkTwo.val (t 4+1)*SinkTwo.val (t 8+1)*SinkTwo.val (t 10+1)) := by
  rw [unroll]
  change (1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 2+1))*(2*SinkTwo.val (t 3+1))*(2*SinkTwo.val (t 4+1))*(1:ℤ)*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 8+1))*(1:ℤ)*(2*SinkTwo.val (t 10+1))*(1:ℤ) = _
  ring
theorem gf2799 (t : E) : gf t 2799 = 8*(SinkTwo.val (t 4+1)*SinkTwo.val (t 8+1)*SinkTwo.val (t 10+1)) := by
  rw [unroll]
  change (1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 4+1))*(1:ℤ)*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 8+1))*(1:ℤ)*(2*SinkTwo.val (t 10+1))*(1:ℤ) = _
  ring
theorem gf3831 (t : E) : gf t 3831 = 4*(SinkTwo.val (t 3+1)*SinkTwo.val (t 8+1)) := by
  rw [unroll]
  change (1:ℤ)*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 3+1))*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 8+1))*(1:ℤ)*(1:ℤ)*(1:ℤ) = _
  ring
theorem gf3839 (t : E) : gf t 3839 = 2*(SinkTwo.val (t 8+1)) := by
  rw [unroll]
  change (1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 8+1))*(1:ℤ)*(1:ℤ)*(1:ℤ) = _
  ring
theorem gf4075 (t : E) : gf t 4075 = 4*(SinkTwo.val (t 2+1)*SinkTwo.val (t 4+1)) := by
  rw [unroll]
  change (1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 2+1))*(1:ℤ)*(2*SinkTwo.val (t 4+1))*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ) = _
  ring
theorem gf4079 (t : E) : gf t 4079 = 2*(SinkTwo.val (t 4+1)) := by
  rw [unroll]
  change (1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 4+1))*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ) = _
  ring
theorem gf4095 (t : E) : gf t 4095 = 1*(1) := by
  rw [unroll]
  change (1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ) = _
  ring
theorem gf785 (t : E) : gf t 785 = 256*(SinkTwo.val (t 1+1)*SinkTwo.val (t 2+1)*SinkTwo.val (t 3+1)*SinkTwo.val (t 5+1)*SinkTwo.val (t 6+1)*SinkTwo.val (t 7+1)*SinkTwo.val (t 10+1)*SinkTwo.val (t 11+1)) := by
  rw [unroll]
  change (1:ℤ)*(2*SinkTwo.val (t 1+1))*(2*SinkTwo.val (t 2+1))*(2*SinkTwo.val (t 3+1))*(1:ℤ)*(2*SinkTwo.val (t 5+1))*(2*SinkTwo.val (t 6+1))*(2*SinkTwo.val (t 7+1))*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 10+1))*(2*SinkTwo.val (t 11+1)) = _
  ring
theorem gf2973 (t : E) : gf t 2973 = 16*(SinkTwo.val (t 1+1)*SinkTwo.val (t 5+1)*SinkTwo.val (t 6+1)*SinkTwo.val (t 10+1)) := by
  rw [unroll]
  change (1:ℤ)*(2*SinkTwo.val (t 1+1))*(1:ℤ)*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 5+1))*(2*SinkTwo.val (t 6+1))*(1:ℤ)*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 10+1))*(1:ℤ) = _
  ring
theorem gf1877 (t : E) : gf t 1877 = 32*(SinkTwo.val (t 1+1)*SinkTwo.val (t 3+1)*SinkTwo.val (t 5+1)*SinkTwo.val (t 7+1)*SinkTwo.val (t 11+1)) := by
  rw [unroll]
  change (1:ℤ)*(2*SinkTwo.val (t 1+1))*(1:ℤ)*(2*SinkTwo.val (t 3+1))*(1:ℤ)*(2*SinkTwo.val (t 5+1))*(1:ℤ)*(2*SinkTwo.val (t 7+1))*(1:ℤ)*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 11+1)) = _
  ring
theorem gf4061 (t : E) : gf t 4061 = 4*(SinkTwo.val (t 1+1)*SinkTwo.val (t 5+1)) := by
  rw [unroll]
  change (1:ℤ)*(2*SinkTwo.val (t 1+1))*(1:ℤ)*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 5+1))*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ) = _
  ring
theorem gf1819 (t : E) : gf t 1819 = 32*(SinkTwo.val (t 2+1)*SinkTwo.val (t 5+1)*SinkTwo.val (t 6+1)*SinkTwo.val (t 7+1)*SinkTwo.val (t 11+1)) := by
  rw [unroll]
  change (1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 2+1))*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 5+1))*(2*SinkTwo.val (t 6+1))*(2*SinkTwo.val (t 7+1))*(1:ℤ)*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 11+1)) = _
  ring
theorem gf3999 (t : E) : gf t 3999 = 4*(SinkTwo.val (t 5+1)*SinkTwo.val (t 6+1)) := by
  rw [unroll]
  change (1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 5+1))*(2*SinkTwo.val (t 6+1))*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ) = _
  ring
theorem gf1887 (t : E) : gf t 1887 = 8*(SinkTwo.val (t 5+1)*SinkTwo.val (t 7+1)*SinkTwo.val (t 11+1)) := by
  rw [unroll]
  change (1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 5+1))*(1:ℤ)*(2*SinkTwo.val (t 7+1))*(1:ℤ)*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 11+1)) = _
  ring
theorem gf4063 (t : E) : gf t 4063 = 2*(SinkTwo.val (t 5+1)) := by
  rw [unroll]
  change (1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 5+1))*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ) = _
  ring
theorem gf947 (t : E) : gf t 947 = 32*(SinkTwo.val (t 2+1)*SinkTwo.val (t 3+1)*SinkTwo.val (t 6+1)*SinkTwo.val (t 10+1)*SinkTwo.val (t 11+1)) := by
  rw [unroll]
  change (1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 2+1))*(2*SinkTwo.val (t 3+1))*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 6+1))*(1:ℤ)*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 10+1))*(2*SinkTwo.val (t 11+1)) = _
  ring
theorem gf3007 (t : E) : gf t 3007 = 4*(SinkTwo.val (t 6+1)*SinkTwo.val (t 10+1)) := by
  rw [unroll]
  change (1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 6+1))*(1:ℤ)*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 10+1))*(1:ℤ) = _
  ring
theorem gf2039 (t : E) : gf t 2039 = 4*(SinkTwo.val (t 3+1)*SinkTwo.val (t 11+1)) := by
  rw [unroll]
  change (1:ℤ)*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 3+1))*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 11+1)) = _
  ring
theorem gf1979 (t : E) : gf t 1979 = 8*(SinkTwo.val (t 2+1)*SinkTwo.val (t 6+1)*SinkTwo.val (t 11+1)) := by
  rw [unroll]
  change (1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 2+1))*(1:ℤ)*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 6+1))*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 11+1)) = _
  ring
theorem gf4031 (t : E) : gf t 4031 = 2*(SinkTwo.val (t 6+1)) := by
  rw [unroll]
  change (1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 6+1))*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ) = _
  ring
theorem gf2047 (t : E) : gf t 2047 = 2*(SinkTwo.val (t 11+1)) := by
  rw [unroll]
  change (1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 11+1)) = _
  ring
theorem gf2929 (t : E) : gf t 2929 = 32*(SinkTwo.val (t 1+1)*SinkTwo.val (t 2+1)*SinkTwo.val (t 3+1)*SinkTwo.val (t 7+1)*SinkTwo.val (t 10+1)) := by
  rw [unroll]
  change (1:ℤ)*(2*SinkTwo.val (t 1+1))*(2*SinkTwo.val (t 2+1))*(2*SinkTwo.val (t 3+1))*(1:ℤ)*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 7+1))*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 10+1))*(1:ℤ) = _
  ring
theorem gf3069 (t : E) : gf t 3069 = 4*(SinkTwo.val (t 1+1)*SinkTwo.val (t 10+1)) := by
  rw [unroll]
  change (1:ℤ)*(2*SinkTwo.val (t 1+1))*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 10+1))*(1:ℤ) = _
  ring
theorem gf3957 (t : E) : gf t 3957 = 8*(SinkTwo.val (t 1+1)*SinkTwo.val (t 3+1)*SinkTwo.val (t 7+1)) := by
  rw [unroll]
  change (1:ℤ)*(2*SinkTwo.val (t 1+1))*(1:ℤ)*(2*SinkTwo.val (t 3+1))*(1:ℤ)*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 7+1))*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ) = _
  ring
theorem gf4093 (t : E) : gf t 4093 = 2*(SinkTwo.val (t 1+1)) := by
  rw [unroll]
  change (1:ℤ)*(2*SinkTwo.val (t 1+1))*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ) = _
  ring
theorem gf3963 (t : E) : gf t 3963 = 4*(SinkTwo.val (t 2+1)*SinkTwo.val (t 7+1)) := by
  rw [unroll]
  change (1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 2+1))*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 7+1))*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ) = _
  ring
theorem gf3967 (t : E) : gf t 3967 = 2*(SinkTwo.val (t 7+1)) := by
  rw [unroll]
  change (1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 7+1))*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ) = _
  ring
theorem gf3059 (t : E) : gf t 3059 = 8*(SinkTwo.val (t 2+1)*SinkTwo.val (t 3+1)*SinkTwo.val (t 10+1)) := by
  rw [unroll]
  change (1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 2+1))*(2*SinkTwo.val (t 3+1))*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 10+1))*(1:ℤ) = _
  ring
theorem gf3071 (t : E) : gf t 3071 = 2*(SinkTwo.val (t 10+1)) := by
  rw [unroll]
  change (1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 10+1))*(1:ℤ) = _
  ring
theorem gf4087 (t : E) : gf t 4087 = 2*(SinkTwo.val (t 3+1)) := by
  rw [unroll]
  change (1:ℤ)*(1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 3+1))*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ) = _
  ring
theorem gf4091 (t : E) : gf t 4091 = 2*(SinkTwo.val (t 2+1)) := by
  rw [unroll]
  change (1:ℤ)*(1:ℤ)*(2*SinkTwo.val (t 2+1))*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ)*(1:ℤ) = _
  ring
set_option maxHeartbeats 4000000 in
theorem walshCertificate (t : E) : 128 ∣ tr t 0 cycles - 16*model t := by
  simp only [cycles,trCons,trNil]
  change 128 ∣ ((((((gf t 0 - 2*gf t 2188) - 2*(gf t 1108 - 2*gf t 3292)) - 2*((gf t 1290 - 2*gf t 3470) - 2*(gf t 1374 - 2*gf t 3550))) - 2*(((gf t 674 - 2*gf t 2734) - 2*(gf t 1782 - 2*gf t 3838)) - 2*((gf t 1962 - 2*gf t 4014) - 2*(gf t 2046 - 2*gf t 4094)))) - 2*((((gf t 2145 - 2*gf t 2285) - 2*(gf t 3189 - 2*gf t 3325)) - 2*((gf t 3435 - 2*gf t 3567) - 2*(gf t 3455 - 2*gf t 3583))) - 2*(((gf t 2787 - 2*gf t 2799) - 2*(gf t 3831 - 2*gf t 3839)) - 2*((gf t 4075 - 2*gf t 4079) - 2*(gf t 4095 - 2*gf t 4095))))) - 2*(((((gf t 785 - 2*gf t 2973) - 2*(gf t 1877 - 2*gf t 4061)) - 2*((gf t 1819 - 2*gf t 3999) - 2*(gf t 1887 - 2*gf t 4063))) - 2*(((gf t 947 - 2*gf t 3007) - 2*(gf t 2039 - 2*gf t 4095)) - 2*((gf t 1979 - 2*gf t 4031) - 2*(gf t 2047 - 2*gf t 4095)))) - 2*((((gf t 2929 - 2*gf t 3069) - 2*(gf t 3957 - 2*gf t 4093)) - 2*((gf t 3963 - 2*gf t 4095) - 2*(gf t 3967 - 2*gf t 4095))) - 2*(((gf t 3059 - 2*gf t 3071) - 2*(gf t 4087 - 2*gf t 4095)) - 2*((gf t 4091 - 2*gf t 4095) - 2*(gf t 4095 - 2*gf t 4095)))))) - 16*model t
  simp only [gf0,gf2188,gf1108,gf3292,gf1290,gf3470,gf1374,gf3550,gf674,gf2734,gf1782,gf3838,gf1962,gf4014,gf2046,gf4094,gf2145,gf2285,gf3189,gf3325,gf3435,gf3567,gf3455,gf3583,gf2787,gf2799,gf3831,gf3839,gf4075,gf4079,gf4095,gf785,gf2973,gf1877,gf4061,gf1819,gf3999,gf1887,gf4063,gf947,gf3007,gf2039,gf1979,gf4031,gf2047,gf2929,gf3069,gf3957,gf4093,gf3963,gf3967,gf3059,gf3071,gf4087,gf4091,model,blockValue]
  refine ⟨(32:ℤ)*(SinkTwo.val (t 0+1)*SinkTwo.val (t 1+1)*SinkTwo.val (t 2+1)*SinkTwo.val (t 3+1)*SinkTwo.val (t 4+1)*SinkTwo.val (t 5+1)*SinkTwo.val (t 6+1)*SinkTwo.val (t 7+1)*SinkTwo.val (t 8+1)*SinkTwo.val (t 9+1)*SinkTwo.val (t 10+1)*SinkTwo.val (t 11+1)) +
    (-4:ℤ)*(SinkTwo.val (t 0+1)*SinkTwo.val (t 1+1)*SinkTwo.val (t 4+1)*SinkTwo.val (t 5+1)*SinkTwo.val (t 6+1)*SinkTwo.val (t 8+1)*SinkTwo.val (t 9+1)*SinkTwo.val (t 10+1)) +
    (-4:ℤ)*(SinkTwo.val (t 0+1)*SinkTwo.val (t 1+1)*SinkTwo.val (t 3+1)*SinkTwo.val (t 5+1)*SinkTwo.val (t 7+1)*SinkTwo.val (t 8+1)*SinkTwo.val (t 9+1)*SinkTwo.val (t 11+1)) +
    (1:ℤ)*(SinkTwo.val (t 0+1)*SinkTwo.val (t 1+1)*SinkTwo.val (t 5+1)*SinkTwo.val (t 8+1)*SinkTwo.val (t 9+1)) +
    (-4:ℤ)*(SinkTwo.val (t 0+1)*SinkTwo.val (t 2+1)*SinkTwo.val (t 4+1)*SinkTwo.val (t 5+1)*SinkTwo.val (t 6+1)*SinkTwo.val (t 7+1)*SinkTwo.val (t 9+1)*SinkTwo.val (t 11+1)) +
    (1:ℤ)*(SinkTwo.val (t 0+1)*SinkTwo.val (t 4+1)*SinkTwo.val (t 5+1)*SinkTwo.val (t 6+1)*SinkTwo.val (t 9+1)) +
    (1:ℤ)*(SinkTwo.val (t 0+1)*SinkTwo.val (t 5+1)*SinkTwo.val (t 7+1)*SinkTwo.val (t 9+1)*SinkTwo.val (t 11+1)) +
    (-1:ℤ)*(SinkTwo.val (t 0+1)*SinkTwo.val (t 5+1)*SinkTwo.val (t 9+1)) +
    (-4:ℤ)*(SinkTwo.val (t 0+1)*SinkTwo.val (t 2+1)*SinkTwo.val (t 3+1)*SinkTwo.val (t 4+1)*SinkTwo.val (t 6+1)*SinkTwo.val (t 8+1)*SinkTwo.val (t 10+1)*SinkTwo.val (t 11+1)) +
    (1:ℤ)*(SinkTwo.val (t 0+1)*SinkTwo.val (t 4+1)*SinkTwo.val (t 6+1)*SinkTwo.val (t 8+1)*SinkTwo.val (t 10+1)) +
    (1:ℤ)*(SinkTwo.val (t 0+1)*SinkTwo.val (t 2+1)*SinkTwo.val (t 4+1)*SinkTwo.val (t 6+1)*SinkTwo.val (t 11+1)) +
    (-1:ℤ)*(SinkTwo.val (t 0+1)*SinkTwo.val (t 4+1)*SinkTwo.val (t 6+1)) +
    (-4:ℤ)*(SinkTwo.val (t 1+1)*SinkTwo.val (t 2+1)*SinkTwo.val (t 3+1)*SinkTwo.val (t 4+1)*SinkTwo.val (t 7+1)*SinkTwo.val (t 8+1)*SinkTwo.val (t 9+1)*SinkTwo.val (t 10+1)) +
    (1:ℤ)*(SinkTwo.val (t 1+1)*SinkTwo.val (t 4+1)*SinkTwo.val (t 8+1)*SinkTwo.val (t 9+1)*SinkTwo.val (t 10+1)) +
    (1:ℤ)*(SinkTwo.val (t 1+1)*SinkTwo.val (t 3+1)*SinkTwo.val (t 7+1)*SinkTwo.val (t 8+1)*SinkTwo.val (t 9+1)) +
    (-1:ℤ)*(SinkTwo.val (t 1+1)*SinkTwo.val (t 8+1)*SinkTwo.val (t 9+1)) +
    (1:ℤ)*(SinkTwo.val (t 2+1)*SinkTwo.val (t 3+1)*SinkTwo.val (t 4+1)*SinkTwo.val (t 8+1)*SinkTwo.val (t 10+1)) +
    (-1:ℤ)*(SinkTwo.val (t 4+1)*SinkTwo.val (t 8+1)*SinkTwo.val (t 10+1)) +
    (-1:ℤ)*(1) +
    (-4:ℤ)*(SinkTwo.val (t 1+1)*SinkTwo.val (t 2+1)*SinkTwo.val (t 3+1)*SinkTwo.val (t 5+1)*SinkTwo.val (t 6+1)*SinkTwo.val (t 7+1)*SinkTwo.val (t 10+1)*SinkTwo.val (t 11+1)) +
    (1:ℤ)*(SinkTwo.val (t 1+1)*SinkTwo.val (t 3+1)*SinkTwo.val (t 5+1)*SinkTwo.val (t 7+1)*SinkTwo.val (t 11+1)) +
    (1:ℤ)*(SinkTwo.val (t 2+1)*SinkTwo.val (t 5+1)*SinkTwo.val (t 6+1)*SinkTwo.val (t 7+1)*SinkTwo.val (t 11+1)) +
    (-1:ℤ)*(SinkTwo.val (t 5+1)*SinkTwo.val (t 7+1)*SinkTwo.val (t 11+1)) +
    (1:ℤ)*(SinkTwo.val (t 2+1)*SinkTwo.val (t 3+1)*SinkTwo.val (t 6+1)*SinkTwo.val (t 10+1)*SinkTwo.val (t 11+1)) +
    (-1:ℤ)*(SinkTwo.val (t 2+1)*SinkTwo.val (t 6+1)*SinkTwo.val (t 11+1)) +
    (1:ℤ)*(SinkTwo.val (t 1+1)*SinkTwo.val (t 2+1)*SinkTwo.val (t 3+1)*SinkTwo.val (t 7+1)*SinkTwo.val (t 10+1)) +
    (-1:ℤ)*(SinkTwo.val (t 1+1)*SinkTwo.val (t 3+1)*SinkTwo.val (t 7+1)) +
    (-1:ℤ)*(SinkTwo.val (t 2+1)*SinkTwo.val (t 3+1)*SinkTwo.val (t 10+1)),?_⟩
  ring
-- End transform certificate
-- Begin radical
def idx : Fin 12 → Fin 6 := ![2, 4, 0, 2, 1, 5, 4, 1, 3, 0, 5, 3]
def g : X 6 →+ E where
  toFun v i := v (idx i)
  map_add' _ _ := rfl
  map_zero' := rfl

theorem gi : Function.Injective g := by
  intro x y h
  funext i
  have e : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 := by omega
  rcases e with rfl|rfl|rfl|rfl|rfl|rfl

  · exact congrFun h 2
  · exact congrFun h 4
  · exact congrFun h 0
  · exact congrFun h 8
  · exact congrFun h 1
  · exact congrFun h 5

def basis (i : Fin 12) : E := fun j => if j=i then 1 else 0
def parallel (x : E) := x 2=x 9 ∧ x 4=x 7 ∧ x 0=x 3 ∧ x 8=x 11 ∧ x 1=x 6 ∧ x 5=x 10
theorem constP (x : E) (h : parallel x) (t : E) :
    P0 (t+x)=P0 t ∧ P1 (t+x)=P1 t ∧ P2 (t+x)=P2 t := by
  obtain ⟨a,b,c,d,e,f⟩ := h
  have cancel (u v z : K) : u+z+(v+z)=u+v := by rw [add_add_add_comm,two,add_zero]
  simp only [P0,P1,P2,bp,Pi.add_apply,a,b,c,d,e,f,cancel,and_self]

def linear (t : E) := dot t (fun _ => 1)
def phase (t : E) := low t + linear t
theorem pl (x y : E) : pol phase x y = pol low x y := by
  simp only [pol,phase,linear,dotAdd]
  have z : dot (0 : E) (fun _ => 1) = 0 := by simp [dot]
  rw [z]
  abel_nf
  simp [show (2:K)=0 by decide +kernel]
theorem isotropic (x : X 6) (y : E) : pol phase (g x) y = 0 := by
  have h : parallel (g x) := ⟨rfl,rfl,rfl,rfl,rfl,rfl⟩
  have e (t : E) : low (t+g x) = low t := by
    obtain ⟨a,b,c⟩ := constP _ h t
    rw [low,low,a,b,c]
  have z := e 0
  rw [zero_add] at z
  rw [pl,pol,add_comm (g x) y,e,z,add_assoc (low y + low 0),two]
theorem parallelOf (x : E) (h : ∀ y, pol phase x y=0) : parallel x := by
  have e (u v : K) (r : u+v=0) : u=v := add_right_cancel (r.trans (two _).symm)
  unfold parallel
  refine ⟨?_,?_,?_,?_,?_,?_⟩
  · apply e
    have r := h (basis 4)
    rw [pl] at r
    norm_num [pol,low,P0,P1,P2,bp,basis] at r
    ring_nf at r
    simpa [show (2:K)=0 by decide +kernel,show (4:K)=0 by decide +kernel,
      show (3:K)=1 by decide +kernel,add_comm] using r
  · apply e
    have r := h (basis 2)
    rw [pl] at r
    norm_num [pol,low,P0,P1,P2,bp,basis] at r
    ring_nf at r
    simpa [show (2:K)=0 by decide +kernel,show (4:K)=0 by decide +kernel,
      show (3:K)=1 by decide +kernel,add_comm] using r
  · apply e
    have r := h (basis 8)
    rw [pl] at r
    norm_num [pol,low,P0,P1,P2,bp,basis] at r
    ring_nf at r
    simpa [show (2:K)=0 by decide +kernel,show (4:K)=0 by decide +kernel,
      show (3:K)=1 by decide +kernel,add_comm] using r
  · apply e
    have r := h (basis 0)
    rw [pl] at r
    norm_num [pol,low,P0,P1,P2,bp,basis] at r
    ring_nf at r
    simpa [show (2:K)=0 by decide +kernel,show (4:K)=0 by decide +kernel,
      show (3:K)=1 by decide +kernel,add_comm] using r
  · apply e
    have r := h (basis 5)
    rw [pl] at r
    norm_num [pol,low,P0,P1,P2,bp,basis] at r
    ring_nf at r
    simpa [show (2:K)=0 by decide +kernel,show (4:K)=0 by decide +kernel,
      show (3:K)=1 by decide +kernel,add_comm] using r
  · apply e
    have r := h (basis 1)
    rw [pl] at r
    norm_num [pol,low,P0,P1,P2,bp,basis] at r
    ring_nf at r
    simpa [show (2:K)=0 by decide +kernel,show (4:K)=0 by decide +kernel,
      show (3:K)=1 by decide +kernel,add_comm] using r

def ev (i : Fin 12) : E →+ K where
  toFun x := x i
  map_add' _ _ := rfl
  map_zero' := rfl

theorem cub0 (x y z w : E) : four Cub x y z w = 0 := by
  unfold Cub
  simp only [fourAdd]
  have a0_5 := cancelSingle (ev 0) (ev 5) (ev 9) 1 1 1 x y z w
  have a0_4 := cancelSingle (ev 0) (ev 4) (ev 6) 1 1 1 x y z w
  have a1_8 := cancelSingle (ev 1) (ev 8) (ev 9) 1 1 1 x y z w
  have a4_8 := cancelSingle (ev 4) (ev 8) (ev 10) 1 1 1 x y z w
  have a5_7 := cancelSingle (ev 5) (ev 7) (ev 11) 1 1 1 x y z w
  have a2_6 := cancelSingle (ev 2) (ev 6) (ev 11) 1 1 1 x y z w
  have a1_3 := cancelSingle (ev 1) (ev 3) (ev 7) 1 1 1 x y z w
  have a2_3 := cancelSingle (ev 2) (ev 3) (ev 10) 1 1 1 x y z w
  simp only [Pi.mul_def,quad,ev,AddMonoidHom.coe_mk,ZeroHom.coe_mk] at a0_5 a0_4 a1_8 a4_8 a5_7 a2_6 a1_3 a2_3
  simp only [a0_5, a0_4, a1_8, a4_8, a5_7, a2_6, a1_3, a2_3,add_zero]

theorem prod4 (a b c d : Fin 12) (x y z w : E) :
    four (fun t : E => 1+t a*t b*t c*t d) x y z w =
    mixed (ev a) (ev b) (ev c) (ev d) x y z w := by
  have e := pairFormula (ev a) (ev b) (ev c) (ev d) 0 0 0 0 x y z w
  rw [fourAdd,invariant _ _ _ _ _ (by intros; rfl),zero_add]
  simpa only [Pi.mul_def,quad,ev,AddMonoidHom.coe_mk,ZeroHom.coe_mk,add_zero,mul_assoc] using e

theorem detect (x : E) (r : ∀ y, pol phase x y=0)
    (h : ∀ y z w, four high x y z w=0) : x=0 := by
  have eq := parallelOf x r
  have aux (y z w : E) :
    mixed (ev 2) (ev 9) (ev 4) (ev 7) x y z w +
    mixed (ev 0) (ev 3) (ev 8) (ev 11) x y z w +
    mixed (ev 1) (ev 6) (ev 5) (ev 10) x y z w = 0 := by
    have k := h y z w
    have m : four (fun t => small (P0 t) (P1 t) (P2 t)) x y z w=0 := by
      apply invariant
      intro t
      obtain ⟨a,b,c⟩ := constP x eq t
      rw [a,b,c]
    unfold high H0 H1 H2 at k
    rw [fourAdd,fourAdd,fourAdd,fourAdd,m,cub0,zero_add,add_zero,prod4,prod4,prod4] at k
    exact k
  obtain ⟨a,b,c,d,e,f⟩ := eq
  have v00 := aux (basis 9) (basis 4) (basis 7)
  have v02 := aux (basis 2) (basis 9) (basis 7)
  have v10 := aux (basis 3) (basis 8) (basis 11)
  have v12 := aux (basis 0) (basis 3) (basis 11)
  have v20 := aux (basis 6) (basis 5) (basis 10)
  have v22 := aux (basis 1) (basis 6) (basis 10)
  norm_num [mixed,det,ev,basis] at v00 v02 v10 v12 v20 v22
  funext i
  have casesI : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 ∨ i=6 ∨ i=7 ∨ i=8 ∨ i=9 ∨ i=10 ∨ i=11 := by omega
  rcases casesI with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> simp_all only [Pi.zero_apply]
-- End radical

theorem noEight (D : Dag 12 8) (hc : ∀ x, D.e+D.base 0 (x,D.run x) = hc4 x) : False := by
  apply fail D phase high _ g gi isotropic detect
  intro t
  have e := walshCertificate t
  rw [flipWalsh D hc,D.normalized (by decide +kernel),
    show (2:ℤ)^(12-8)=16 by decide +kernel] at e
  have f := modelEq t
  unfold phase linear Res at *
  rw [sgAdd]
  generalize dot t (fun _ => 1) = a at *
  obtain ⟨z,he⟩ := e
  obtain ⟨k,hf⟩ := f
  rcases Dag.sgUnit a with h|h <;> rw [h] at he ⊢ <;> omega

def cut : V 12 8 →+ V 12 7 where
  toFun w := (w.1,fun i => w.2 i.castSucc)
  map_add' _ _ := rfl
  map_zero' := rfl
def lastProd (D : Dag 12 7) (F : V 12 7 →+ Pair) (d : Pair) (x : E) :=
  let z := F (x,D.run x) + d
  z.1*z.2

def appendGate (D : Dag 12 7) (F : V 12 7 →+ Pair) (d : Pair) (e : K) : Dag 12 8 where
  row := Fin.snoc (fun i => (D.row i).comp cut) (F.comp cut)
  d := Fin.snoc D.d d
  p := 0
  b := SinkTwo.unit (Fin.last 7)
  e := e
  run x := Fin.snoc (D.run x) (lastProd D F d x)
  tri := by
    intro i x y z h
    induction i using Fin.lastCases with
    | last =>
      have q : cut (x,y)=cut (x,z) := Prod.ext rfl (funext fun j =>
        h j.castSucc (Fin.castSucc_lt_last j))
      simp only [Fin.snoc_last,AddMonoidHom.comp_apply,q]
    | cast j =>
      simp only [Fin.snoc_castSucc,AddMonoidHom.comp_apply]
      exact D.tri j x _ _ fun i hi => h i.castSucc (Fin.castSucc_lt_castSucc_iff.mpr hi)
  ok := by
    intro x i
    have q : cut (x,Fin.snoc (D.run x) (lastProd D F d x))=(x,D.run x) :=
      Prod.ext rfl (funext fun j => by simp [cut])
    induction i using Fin.lastCases with
    | last => simp only [Fin.snoc_last,AddMonoidHom.comp_apply,q]; rfl
    | cast j =>
      simp only [Fin.snoc_castSucc,AddMonoidHom.comp_apply,q]
      exact D.ok x j

theorem noLast (D : Dag 12 7) (F : V 12 7 →+ Pair) (d : Pair) (e : K)
    (h : ∀ x, e+lastProd D F d x=hc4 x) : False := by
  apply noEight (appendGate D F d e)
  intro x
  have e1 : (Fin.snoc (α:=fun _ : Fin 8 => K) (D.run x) (lastProd D F d x)) (7 : Fin 8) = lastProd D F d x := by change Fin.snoc (α:=fun _ : Fin 8 => K) (D.run x) (lastProd D F d x) (Fin.last 7) = _; rw [Fin.snoc_last]
  simpa [appendGate,Dag.base,dot,SinkTwo.unit,ite_mul,e1] using h x

/-- Any decoder, including affine and constant functions, is a shifted product
    of affine combinations of the two supplied wires, up to an output bit. -/
theorem decoder (f : Pair → K) :
    ∃ (L : Pair →+ Pair) (d : Pair) (e : K),
    ∀ u, f u = e+(L u+d).1*(L u+d).2 := by
  let e := f 0
  let a := f (1,0)+e
  let b := f (0,1)+e
  let c := f (1,1)+a+b+e
  have anf (u : Pair) : f u = e+a*u.1+b*u.2+c*(u.1*u.2) := by
    rcases u with ⟨x,y⟩
    rcases bit x with rfl|rfl <;> rcases bit y with rfl|rfl <;>
      simp only [c,mul_zero,mul_one,add_zero]
    · rfl
    · unfold b; rw [add_comm (f (0,1)),← add_assoc,two,zero_add]
    · unfold a; rw [add_comm (f (1,0)),← add_assoc,two,zero_add]
    · abel_nf
      simp [show (2:K)=0 by decide +kernel]
  rcases bit c with hc|hc
  · let L : Pair →+ Pair := {
      toFun u := (a*u.1+b*u.2,0)
      map_zero' := by simp
      map_add' := by intros; simp [mul_add]; abel }
    refine ⟨L,(0,1),e,fun u => ?_⟩
    rw [anf u,hc]
    simp [L,add_assoc]
  · refine ⟨AddMonoidHom.id Pair,(b,a),e+b*a,fun u => ?_⟩
    rw [anf u,hc]
    simp only [AddMonoidHom.id_apply,Prod.fst_add,Prod.snd_add]
    ring_nf
    simp [show (2:K)=0 by decide +kernel]

theorem noSevenTwo (D : Dag 12 7) (out : V 12 7 →+ Pair) (bias : Pair)
    (f : Pair → K) (h : ∀ x, f (out (x,D.run x)+bias) = hc4 x) : False := by
  obtain ⟨L,d,e,g⟩ := decoder f
  apply noLast D (L.comp out) (L bias+d) e
  intro x
  rw [← h,g,map_add,add_assoc]
  rfl

end Target
#print axioms SinkTwo.Dag.expansion
#print axioms SinkTwo.Dag.logThree
#print axioms SinkTwo.Dag.shifted
#print axioms SinkTwo.Dag.phaseDiff
#print axioms carry
#print axioms logDigits
#print axioms cancelSingle
#print axioms cancelPair
#print axioms pairFormula
#print axioms slotsBound
#print axioms viaMixed
#print axioms cap
#print axioms classCap
#print axioms involutive
#print axioms noMinor
#print axioms unitRadical
#print axioms bottomPol
#print axioms tooLarge
#print axioms fail
#print axioms Target.walshCertificate
#print axioms Target.modelEq
#print axioms Target.detect
#print axioms Target.noEight
#print axioms Target.decoder
#print axioms Target.noSevenTwo
end Nine
end
