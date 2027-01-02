import Seven
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.IntervalCases

/-! An information lower bound for a fixed schedule, using probes which
can change only when the corresponding edge is used. -/
set_option autoImplicit false
namespace Otherness.Price
open Finset Otherness.Seven
variable {X A : Type} [DecidableEq A] (S : A → X → X) (f : X → Bool)

def tail : List A → X → List Bool
 | [], _ => []
 | a :: w, x => f (S a x) :: tail w (S a x)

def readings (w : List A) (x : X) := f x :: tail S f w x

def keep (b : A) : List A → X → List Bool
 | [], _ => []
 | a :: w, x => if a=b then f (S a x) :: keep b w (S a x) else keep b w (S a x)

theorem len (b : A) (w : List A) (x : X) : (keep S f b w x).length = w.count b := by
  induction w generalizing x with
  | nil => simp [keep]
  | cons a w ih =>
    by_cases h : a=b
    · simp [keep,h,ih]
    · simp [keep,h,ih,List.count_cons_of_ne]

theorem restore (b : A) (quiet : ∀ a, a ≠ b → ∀ x, f (S a x) = f x)
    (w : List A) (x y : X) (e : f x = f y)
    (k : keep S f b w x = keep S f b w y) : readings S f w x = readings S f w y := by
  induction w generalizing x y with
  | nil => simp [readings,tail,e]
  | cons a w ih =>
    unfold readings
    rw [e,tail,tail]
    congr 1
    by_cases h : a=b
    · simp only [keep,ite_eq_left h,List.cons.injEq] at k
      exact ih _ _ k.1 k.2
    · simp only [keep,ite_eq_right h] at k
      exact ih _ _ (by rw [quiet a h,quiet a h,e]) k

theorem oneEdge [Fintype X] (b : A) (quiet : ∀ a, a ≠ b → ∀ x, f (S a x) = f x)
    (w : List A) (ok : Function.Injective (readings S f w)) :
    Fintype.card X ≤ 2 ^ (w.count b + 1) := by
  let pack (x : X) := f x :: keep S f b w x
  have l (x : X) : (pack x).length = w.count b + 1 := by simp [pack,len]
  let code (x : X) (i : Fin (w.count b + 1)) :=
    (pack x).get ⟨i.val,by rw [l]; exact i.isLt⟩
  have inj : Function.Injective code := by
    intro x y e
    have eq : pack x = pack y := by
      refine List.ext_get (by rw [l,l]) ?_
      intro i hi _
      exact congrFun e ⟨i,by rwa [l] at hi⟩
    obtain ⟨a,c⟩ := List.cons.inj eq
    exact ok (restore S f b quiet w x y a c)
  simpa only [Fintype.card_fun,Fintype.card_bool,Fintype.card_fin] using
    Fintype.card_le_of_injective code inj

theorem totals [Fintype A] (w : List A) : ∑ a, w.count a = w.length := by
  induction w with
  | nil => simp
  | cons b w ih =>
    simp only [List.count_cons,beq_iff_eq,sum_add_distrib,sum_ite_eq,mem_univ,ite_true,
      ih,List.length_cons]

def action (i : Fin 6) (x : Fin 64) : Fin 64 := Fin.ofNat 64 (swap i.val (bits x))
def probe (q x : Fin 64) : Bool := parity (bits q &&& bits x) == 1
def cut (b : Fin 6) : Fin 64 :=
  match b.val with
  | 0 => 62
  | 1 => 3
  | 2 => 56
  | 3 => 15
  | 4 => 32
  | _ => 63

theorem quietCuts : ∀ a b : Fin 6, a ≠ b → ∀ x,
    probe (cut b) (action a x) = probe (cut b) x := by decide +kernel

theorem thirty (w : List (Fin 6))
    (ok : ∀ q : Fin 64, q ≠ 0 → Function.Injective (readings action (probe q) w)) :
    30 ≤ w.length := by
  have each (b : Fin 6) : 5 ≤ w.count b := by
    have nz : ∀ i : Fin 6, cut i ≠ 0 := by decide +kernel
    have h := oneEdge action (probe (cut b)) b (fun a e => quietCuts a b e) w (ok _ (nz b))
    rw [Fintype.card_fin] at h
    generalize w.count b = n at *
    by_contra! small
    interval_cases n <;> contradiction
  have s := sum_le_sum (s:=univ) (fun b _ => each b)
  simpa [totals] using s
end Otherness.Price
