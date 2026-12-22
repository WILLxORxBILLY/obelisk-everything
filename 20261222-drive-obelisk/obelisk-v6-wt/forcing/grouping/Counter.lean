import Orbit
import Boundary
import CopyScale
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Module.Pi

/-! Same record table, symmetries and signs. No combination of the
partial replies can work even at one fixed reference. -/
namespace Obelisk.Grouping.Bags
open Obelisk.Grouping.Orbit

abbrev Bag := Fin 4 → ℤ
def B (x y : Bag) : ℤ :=
  x 0 * H y 0 + x 1 * H y 1 + x 2 * H y 2 + x 3 * H y 3

def swap (x : Bag) : Bag := ![x 1,x 0,x 2,-x 3]
def second (x : Bag) : Bag := ![x 0,-x 1,x 3,x 2]

/-- At least one of the two single-slot types is absent in both bags. -/
def Thin (x y : Bag) : Prop := (x 0 = 0 ∧ y 0 = 0) ∨ (x 1 = 0 ∧ y 1 = 0)
instance (x y : Bag) : Decidable (Thin x y) := by unfold Thin; infer_instance
def K (x y : Bag) := if Thin x y then B x y else 2 * B x y

theorem skewB (x y : Bag) : B x y = -B y x := by simp [B,H]; ring

theorem skew (x y : Bag) : K x y = -K y x := by
  have t : Thin x y ↔ Thin y x := by simp [Thin,and_comm]
  unfold K
  simp only [t,skewB x y]
  split <;> omega

theorem self (x : Bag) : K x x = 0 := by have e := skew x x; omega

theorem silent (x y : Bag) : K (x+y) y = K x y := by
  have t : Thin (x+y) y ↔ Thin x y := by simp only [Thin,Pi.add_apply]; omega
  have d : B (x+y) y = B x y := by simp [B,H]; ring
  simp only [K,t,d]

theorem symmetries (x y : Bag) :
    K (swap x) (swap y) = K x y ∧ K (second x) (second y) = K x y := by
  have t : Thin (swap x) (swap y) ↔ Thin x y := by simp [Thin,swap,or_comm]
  have u : Thin (second x) (second y) ↔ Thin x y := by simp [Thin,second]
  have p : B (swap x) (swap y) = B x y := by simp [B,H,swap]; ring
  have q : B (second x) (second y) = B x y := by simp [B,H,second]; ring
  simp only [K,t,u,p,q,and_self]

theorem scaling (y : Bag) : CopyScale.Calibrated (fun x => K x y) := by
  intro n x
  change K (n • x) y = n * K x y
  by_cases hn : n = 0
  · simp [hn,K,B]
  have thin : Thin (n • x) y ↔ Thin x y := by
    simp [Thin,Pi.smul_apply,hn]
  have hom : B (n • x) y = n * B x y := by simp [B,Pi.smul_apply]; ring
  unfold K
  simp only [thin,hom]
  split <;> ring

theorem scale_both (x y : Bag) (m n : ℤ) : K (m • x) (n • y) = m * n * K x y := by
  rw [show K (m • x) (n • y) = m * K x (n • y) from scaling _ _ _,
    skew x,show K (n • y) x = n * K y x from scaling _ _ _,skew y]
  ring

theorem signs (x y : Bag) :
    (K x y = 0 ↔ B x y = 0) ∧ (0 < K x y ↔ 0 < B x y) ∧
    (K x y < 0 ↔ B x y < 0) := by
  unfold K
  split <;> omega

def a : Bag := ![1,0,0,0]
def b : Bag := ![0,1,0,0]
def s : Bag := ![0,0,1,0]
def t : Bag := ![0,0,0,1]
def unit : Basis → Bag
  | .a => a
  | .b => b
  | .s => s
  | .t => t
def record (p : Atom) : Bag := if p.2 then -unit p.1 else unit p.1

set_option maxHeartbeats 1500000 in
theorem atoms (p q : Atom) :
    K (record p) (record q) = B (record p) (record q) ∧
    B (record p) (record q) = form (1:ℤ) 0 0 p q := by
  obtain ⟨i,j⟩ := p
  obtain ⟨k,l⟩ := q
  cases i <;> cases j <;> cases k <;> cases l <;> decide

theorem separates {x y : Bag} (eq : ∀ p, K x p = K y p) : x = y := by
  have e := eq ![1,1,0,0]
  have f := eq ![1,-1,0,0]
  have g := eq ![1,1,1,0]
  have h := eq ![1,1,0,1]
  simp [K,Thin,B,H] at e f g h
  funext i
  fin_cases i <;> simp <;> omega

theorem surjects : Function.Surjective (fun x => K x a) := by
  intro n
  exact ⟨![0,0,n,0],by simp [K,Thin,B,H,a]⟩

theorem trials :
    K a a = 0 ∧ K b a = 0 ∧ K s a = 1 ∧ K (a+s) a = 1 ∧ K (b+s) a = 2 := by
  decide

theorem impossible : ¬∃ f : ℤ → ℤ → ℤ, ∀ x y, K (x+y) a = f (K x a) (K y a) := by
  rintro ⟨f,ok⟩
  obtain ⟨aa,ba,sa,as',bs⟩ := trials
  rw [ok,aa,sa] at as'
  rw [ok,ba,sa] at bs
  omega

open Replies
def readout (x y : Multiplicative Bag) : ℤ := K x.toAdd y.toAdd

theorem obstruction : Packed readout ∧ Tests readout 0 ∧ ¬Determines readout := by
  have snd (x y : Bag) : K x (x+y) = K x y := by rw [skew,add_comm x y,silent,skew y,neg_neg]
  refine ⟨pack (p := Multiplicative.ofAdd a) (fun n => ?_),?_,?_⟩
  · obtain ⟨x,h⟩ := surjects n
    exact ⟨Multiplicative.ofAdd x,h⟩
  · constructor
    · exact fun x => self _
    · exact fun x y => by simp [readout,add_comm x.toAdd,silent]
    · exact fun x y => silent _ _
    · exact fun x y => snd _ _
    · exact fun x y => by simp [readout,add_comm y.toAdd,snd]
    · exact fun x y w p => by rw [mul_assoc]
  · intro det
    apply impossible
    let m := @Multiplicative.ofAdd Bag
    obtain ⟨f,ok,_⟩ := (unique (K := readout) (pack (p := m a)
      (fun n => by obtain ⟨x,h⟩ := surjects n; exact ⟨m x,h⟩))).mp det
    exact ⟨f,fun x y => ok (m x) (m y) (m a)⟩

end Obelisk.Grouping.Bags
#print axioms Obelisk.Grouping.Bags.silent
#print axioms Obelisk.Grouping.Bags.symmetries
#print axioms Obelisk.Grouping.Bags.scale_both
#print axioms Obelisk.Grouping.Bags.signs
#print axioms Obelisk.Grouping.Bags.atoms
#print axioms Obelisk.Grouping.Bags.separates
#print axioms Obelisk.Grouping.Bags.impossible
#print axioms Obelisk.Grouping.Bags.obstruction
