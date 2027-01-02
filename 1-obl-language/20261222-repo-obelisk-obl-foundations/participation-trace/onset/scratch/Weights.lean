import Futures
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
namespace Weights
open Futures
set_option autoImplicit false
abbrev Word := List Bool
abbrev W := Word → ℝ

-- Coherence on all finite observations. No time homogeneity or Markov law.
structure Law (u : W) : Prop where
  unit : u [] = 1
  nonneg : ∀ h, 0 ≤ u h
  split : ∀ h, u h = u (h ++ [false]) + u (h ++ [true])
  dead : ∀ h, ¬ lang false h → u h = 0

def price (p : ℝ) (t c : Bool) : ℝ :=
  if t then (if c then 1 else 0) else (if c then p else 1-p)
def run (p : ℝ) : Bool → W
  | _,[] => 1
  | t,c::w => price p t c * run p (next t c) w
theorem chain (p : ℝ) (t : Bool) (h k : Word) :
    run p t (h++k) = run p t h * run p (finish t h) k := by
  induction h generalizing t with
  | nil => simp [run,finish]
  | cons c h ih => simp [run,finish,ih,mul_assoc]
theorem extend (p : ℝ) (h : Word) (c : Bool) :
    run p false (h++[c]) = run p false h * price p (finish false h) c := by
  rw [chain,run,run,mul_one]

variable {p : ℝ}
theorem bounds (lo : 0 < p) (hi : p < 1) (t : Bool) (w : Word) :
    0 ≤ run p t w ∧ (0 < run p t w ↔ lang t w) := by
  induction w generalizing t with
  | nil => simp [run,lang]
  | cons c w ih =>
    have pos : 0 < 1-p := by linarith
    cases t <;> cases c <;> simp [run,price,lang,admissible,next,ih,
      mul_pos_iff_of_pos_left lo,mul_pos_iff_of_pos_left pos] <;>
      exact mul_nonneg (by linarith) (ih _).1

theorem lawful (lo : 0 < p) (hi : p < 1) : Law (run p false) := by
  refine ⟨rfl,fun h => (bounds lo hi false h).1,?_,?_⟩
  · intro h
    rw [extend,extend,← mul_add]
    cases finish false h <;> simp [price]
  · intro h n
    have b := bounds lo hi false h
    exact le_antisymm (le_of_not_gt (fun k => n (b.2.mp k))) b.1

theorem predicts (lo : 0 < p) (hi : p < 1) {h k : Word}
    (a : lang false h) (b : lang false k) (e : future h = future k) (w : Word) :
    run p false (h++w) / run p false h = run p false (k++w) / run p false k := by
  have u := ((bounds lo hi _ h).2.mpr a).ne'
  have v := ((bounds lo hi _ k).2.mpr b).ne'
  rw [chain,chain,(histories a b).mp e]
  field_simp

-- Three pairs of disjoint cylinders with exactly the same future.
theorem noTimeless {u : W} (l : Law u)
    (e : ∀ h k, future (false::h) = future (true::k) → u (false::h) = u (true::k)) :
    False := by
  have a : u [false] = u [true,true] := e [] [true] ((histories (by simp [lang,admissible]) (by simp [lang,admissible,next])).mpr rfl)
  have b : u [false] = u [true,true,false] :=
    e [] [true,false] ((histories (by simp [lang,admissible]) (by simp [lang,admissible,next])).mpr rfl)
  have c : u [false] = u [true,true,true,true] :=
    e [] [true,true,true] ((histories (by simp [lang,admissible]) (by simp [lang,admissible,next])).mpr rfl)
  have x := l.split []
  have y := l.split [true]
  have z := l.split [true,true]
  have t := l.split [true,true,true]
  have m := l.dead [true,false] (by simp [lang,admissible,next])
  have n := l.dead [true,true,true,false] (by simp [lang,admissible,next])
  simp only [List.cons_append,List.nil_append] at x y z t
  linarith [l.unit]

def balance (u : W) :=
  ∀ h, finish false h = false → u (h ++ [false,false]) = u (h ++ [true,true])

variable {u : W}
theorem forcedStep (l : Law u) (h : Word) (e : finish false h = true) :
    u (h ++ [false]) = 0 ∧ u (h ++ [true]) = u h := by
  have z := l.dead (h ++ [false]) (by simp [concat,e,lang,admissible])
  exact ⟨z,by linarith [l.split h]⟩

theorem returnEq (l : Law u) (b : balance u) (h : Word) (e : finish false h = false) :
    u h = u (h ++ [false]) + u (h ++ [false,false]) := by
  have endEq (t : Bool) (a x : Word) : finish t (a++x) = finish (finish t a) x := by
    induction a generalizing t with
    | nil => rfl
    | cons _ _ ih => simp only [List.cons_append,finish,ih]
  have z := (forcedStep l (h++[true]) (by rw [endEq,e]; rfl)).2
  rw [List.append_assoc] at z
  change u (h++[true,true]) = _ at z
  rw [b h e,z]
  exact l.split h

-- A local equality after each path history rules out any residual
-- dependence on the past. A nonzero deviation would grow without bound.
def hold (h : Word) : ℕ → Word
  | 0 => h
  | n+1 => hold h n ++ [false]
theorem proportional (l : Law u) (b : balance u) {r : ℝ} (hr : 0 < r)
    (sq : r*r + r = 1) (h : Word) (e : finish false h = false) :
    u (h ++ [false]) = r*u h := by
  let f := fun n => u (hold h n)
  have endEq (t : Bool) (a x : Word) : finish t (a++x) = finish (finish t a) x := by
    induction a generalizing t with
    | nil => rfl
    | cons _ _ ih => simp only [List.cons_append,finish,ih]
  have zero (n) : finish false (hold h n) = false := by
    induction n with
    | zero => exact e
    | succ n ih => rw [hold,endEq,ih]; rfl
  have recu (n) : f n = f (n+1) + f (n+2) := by
    simpa only [f,hold,List.append_assoc,List.cons_append,List.nil_append] using
      returnEq l b (hold h n) (zero n)
  have pos (n) : 0 ≤ f n := l.nonneg _
  have cap (n) : f n ≤ f 0 := by
    induction n with
    | zero => exact le_rfl
    | succ n ih => linarith [recu n,pos (n+2)]
  let d := fun n => f (n+1) - r*f n
  have growth (n : ℕ) : d n = (-(1+r))^n * d 0 := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [pow_succ',mul_assoc,← ih]
      unfold d
      linarith [recu n,congrArg (fun x : ℝ => x * f n) sq]
  change f 1 = r*f 0
  by_contra ne
  have a : 0 < |d 0| := abs_pos.mpr (sub_ne_zero.mpr ne)
  obtain ⟨n,g⟩ := pow_unbounded_of_one_lt (f 0 / |d 0|) (show 1 < 1+r by linarith)
  have low := (div_lt_iff₀ a).mp g
  have rr : r ≤ 1 := by nlinarith
  have high : |d n| ≤ f 0 := by
    unfold d
    rw [abs_le]
    constructor <;> nlinarith [pos n,pos (n+1),cap n,cap (n+1)]
  rw [growth,abs_mul,abs_pow,abs_neg,abs_of_pos (by linarith : 0 < 1+r)] at high
  exact (not_lt_of_ge high) low

theorem forcedLaw (l : Law u) (b : balance u) {r : ℝ} (hr : 0 < r)
    (sq : r*r + r = 1) : u = run (1-r) false := by
  funext h
  induction h using List.reverseRecOn with
  | nil => exact l.unit
  | append_singleton h c ih =>
    rw [extend,← ih]
    cases e : finish false h with
    | false =>
      have x := proportional l b hr sq h e
      cases c <;> simp [price] <;> linarith [l.split h]
    | true =>
      have x := forcedStep l h e
      cases c <;> simp [price,x]

noncomputable def golden : ℝ := (Real.sqrt 5 - 1)/2
theorem root : 0 < golden ∧ golden < 1 ∧ golden*golden + golden = 1 := by
  have a := Real.sq_sqrt (show (0:ℝ) ≤ 5 by norm_num)
  have c := Real.sqrt_nonneg 5
  unfold golden
  refine ⟨?_,?_,?_⟩ <;> nlinarith

theorem characterization :
    (Law u ∧ balance u) ↔ u = run (1-golden) false := by
  constructor
  · rintro ⟨l,b⟩
    exact forcedLaw l b root.1 root.2.2
  intro e
  subst u
  obtain ⟨a,b,c⟩ := root
  refine ⟨lawful (by linarith) (by linarith),?_⟩
  intro h f
  rw [chain,chain,f]
  congr 1
  simp [run,price,next]
  nlinarith

theorem distinct {q : ℝ} (e : p ≠ q) : run p false ≠ run q false := by
  intro h
  have eq := congrFun h [true]
  exact e (by simpa [run,price] using eq)

#print axioms bounds
#print axioms lawful
#print axioms predicts
#print axioms distinct
#print axioms noTimeless
#print axioms characterization
end Weights

namespace Weights
open Futures
set_option autoImplicit false

-- Conditional distributions cannot distinguish equal continuation languages.
def predictive (u : W) : Prop :=
  ∀ h k, lang false h → lang false k → future h = future k → ∀ w,
  u (h++w)*u k = u (k++w)*u h
def faithful (u : W) := ∀ h, 0 < u h ↔ lang false h

theorem freeParameter (u : W) :
    (Law u ∧ faithful u ∧ predictive u) ↔
    ∃ p : ℝ, 0 < p ∧ p < 1 ∧ u = run p false := by
  constructor
  · rintro ⟨l,full,e⟩
    let p := u [true]
    have x : 0 < u [false] := (full _).mpr (by simp [lang,admissible])
    have y : 0 < u [true] := (full _).mpr (by simp [lang,admissible])
    have z : u [false] + u [true] = 1 := (l.split []).symm.trans l.unit
    refine ⟨p,y,by unfold p; linarith,?_⟩
    funext w
    induction w using List.reverseRecOn with
    | nil => exact l.unit
    | append_singleton h c ih =>
      rw [extend,← ih]
      cases a : finish false h with
      | true =>
        have b := forcedStep l h a
        cases c <;> simp [price,b]
      | false =>
        by_cases ok : lang false h
        · have nil : lang false [] := trivial
          have v := e h [] ok nil ((histories ok nil).mpr a) [c]
          rw [l.unit,mul_one,List.nil_append] at v
          rw [v,mul_comm]
          have eq : u [false] = 1-p := by unfold p; linarith
          cases c <;> simp [price,eq,p]
        · have ne : ¬ lang false (h++[c]) := fun b => ok ((concat _ _ _).mp b).1
          rw [l.dead _ ne,l.dead _ ok,zero_mul]
  · rintro ⟨p,lo,hi,rfl⟩
    refine ⟨lawful lo hi,fun h => (bounds lo hi _ h).2,?_⟩
    intro h k a b e w
    rw [chain,chain,(histories a b).mp e]
    ring

#print axioms freeParameter
end Weights
