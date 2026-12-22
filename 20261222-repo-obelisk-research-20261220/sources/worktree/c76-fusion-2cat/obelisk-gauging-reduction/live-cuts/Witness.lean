import Obelisk
import Mathlib.Tactic

set_option autoImplicit false
set_option maxHeartbeats 3000000
namespace Live
abbrev B := ZMod 2
variable {G : Type} [AddCommGroup G]

def diff (f : G → B) (a x : G) := f (x+a) - f x
def Low : ℕ → (G → B) → Prop
  | 0, f => ∀ x y, f x = f y
  | n+1, f => ∀ a, Low n (diff f a)

theorem constant (c : B) (n : ℕ) : Low n (fun _ : G => c) := by
  induction n generalizing c with
  | zero => exact fun _ _ => rfl
  | succ n ih =>
    intro a
    have e : diff (fun _ : G => c) a = fun _ => 0 := by funext x; simp [diff]
    rw [e]; exact ih 0

theorem plus {n : ℕ} {f g : G → B} (h : Low n f) (k : Low n g) :
    Low n (fun x => f x + g x) := by
  induction n generalizing f g with
  | zero => exact fun x y => congrArg₂ (· + ·) (h x y) (k x y)
  | succ n ih =>
    intro a
    have e : diff (fun x => f x + g x) a = fun x => diff f a x + diff g a x := by
      funext x
      simp only [diff]
      ring
    rw [e]
    exact ih (h a) (k a)

theorem shift {n : ℕ} {f : G → B} (h : Low n f) (a : G) :
    Low n (fun x => f (x+a)) := by
  induction n generalizing f with
  | zero => exact fun x y => h (x+a) (y+a)
  | succ n ih =>
    intro b
    have e : diff (fun x => f (x+a)) b = fun x => diff f b (x+a) := by
      funext x; simp only [diff,add_right_comm _ a b]
    rw [e]; exact ih (h b)

theorem times {m n : ℕ} {f g : G → B} (h : Low m f) (k : Low n g) :
    Low (m+n) (fun x => f x * g x) := by
  induction m generalizing f n g with
  | zero =>
    rw [zero_add]
    induction n generalizing g with
    | zero => exact fun x y => congrArg₂ (· * ·) (h x y) (k x y)
    | succ n ih =>
      intro a
      have e : diff (fun x => f x * g x) a = fun x => f x * diff g a x := by
        funext x
        simp only [diff,h (x+a) x,mul_sub]
      rw [e]
      exact ih (k a)
  | succ m ih =>
    induction n generalizing g with
    | zero =>
      rw [Nat.add_zero]
      intro a
      have e : diff (fun x => f x * g x) a = fun x => diff f a x * g x := by
        funext x
        simp only [diff,k (x+a) x,sub_mul]
      rw [e]
      exact ih (h a) k
    | succ n j =>
      rw [Nat.succ_add]
      intro a
      have e : diff (fun x => f x * g x) a =
          fun x => diff f a x * g (x+a) + f x * diff g a x := by
        funext x
        simp only [diff]
        ring
      rw [e]
      exact plus (ih (h a) (shift k a)) (by rw [Nat.add_succ, ← Nat.succ_add]; exact j (k a))

theorem linear (f : G →+ B) : Low 1 (fun x => f x) := by
  intro a x y
  simp [diff]

variable [Fintype G]
def wt (f : G → B) : ℕ := ∑ x : G, if f x = 0 then 0 else 1

theorem weightDiff (f : G → B) (a : G) : wt (diff f a) ≤ wt f + wt f := by
  let score := fun x : G => if f x = 0 then (0 : ℕ) else 1
  calc
    _ ≤ ∑ x : G, (score (x+a) + score x) := by
      apply Finset.sum_le_sum
      intro x _
      simp only [score,diff]
      by_cases u : f x = 0 <;> by_cases v : f (x+a) = 0 <;> simp [u,v]
      by_cases h : f (x+a) - f x = 0 <;> simp [h]
    _ = _ := by
      rw [Finset.sum_add_distrib]
      exact congrArg (· + wt f) (Equiv.sum_comp (Equiv.addRight a) score)

theorem density {n : ℕ} {f : G → B} (h : Low n f) (u : ∃ x, f x ≠ 0) :
    Fintype.card G ≤ 2^n * wt f := by
  induction n generalizing f with
  | zero =>
    obtain ⟨x,hx⟩ := u
    have k : ∀ y, f y ≠ 0 := fun y => by rw [h y x]; exact hx
    simp [wt,k]
  | succ n ih =>
    by_cases v : ∀ x, f x ≠ 0
    · simp only [wt,ite_eq_right (v _),Finset.sum_const,Finset.card_univ,smul_eq_mul,mul_one]
      exact Nat.le_mul_of_pos_left _ (by positivity)
    push Not at v
    obtain ⟨x,hx⟩ := v
    obtain ⟨y,hy⟩ := u
    have e : diff f (y-x) x ≠ 0 := by simp [diff,hx,hy]
    calc
      _ ≤ _ := ih (h (y-x)) ⟨x,e⟩
      _ ≤ 2^n * (wt f + wt f) := Nat.mul_le_mul_left _ (weightDiff _ _)
      _ = _ := by ring
end Live
namespace Live
structure Total (G : Type) where
  x : G → B
  z : G → B
  carry : G → B

def empty (G : Type) : Total G := ⟨fun _ => 0,fun _ => 0,fun _ => 0⟩
variable {G : Type} [AddCommGroup G]
def advance (t : Total G) (a b : G →+ B) : Total G :=
  ⟨fun u => t.x u + a u, fun u => t.z u + b u,fun u => t.carry u + t.x u * a u⟩

structure Good (t : Total G) : Prop where
  lx : Low 1 t.x
  lz : Low 1 t.z
  lc : Low 2 t.carry
  zero : t.x 0 = 0 ∧ t.z 0 = 0 ∧ t.carry 0 = 0

def total (w : List ((G →+ B) × (G →+ B))) : Total G :=
  w.foldr (fun ab t => advance t ab.1 ab.2) (empty G)

theorem good (w : List ((G →+ B) × (G →+ B))) : Good (total w) := by
  induction w with
  | nil => exact ⟨constant _ _,constant _ _,constant _ _,by simp [total,empty]⟩
  | cons p w ih =>
    change Good (advance (total w) p.1 p.2)
    refine ⟨plus ih.lx (linear _),plus ih.lz (linear _),
      plus ih.lc (times ih.lx (linear _)),?_⟩
    simp [advance,ih.zero.1,ih.zero.2.1,ih.zero.2.2]

def same (s t : Total G) (u : G) : B :=
  (1 + (s.x u + t.x u)) * (1 + (s.z u + t.z u)) * (1 + (s.carry u + t.carry u))
theorem four {s t : Total G} (a : Good s) (b : Good t) : Low 4 (same s t) :=
  times (times (plus (constant _ _) (plus a.lx b.lx))
    (plus (constant _ _) (plus a.lz b.lz))) (plus (constant _ _) (plus a.lc b.lc))

theorem eqBit : ∀ a b : B, 1 + (a+b) ≠ 0 ↔ a = b := by decide +kernel
omit [AddCommGroup G] in
theorem same_iff (s t : Total G) (u : G) : same s t u ≠ 0 ↔
    (s.x u = t.x u ∧ s.z u = t.z u) ∧ s.carry u = t.carry u := by
  simp only [same,mul_ne_zero_iff,eqBit]

abbrev Route (G : Type) [AddCommGroup G] := List ((G →+ B) × (G →+ B))
def aligned (a b c d : Route G) (u : G) : B :=
  same (total a) (total b) u * same (total a) (total c) u * same (total a) (total d) u

theorem alignDensity [Fintype G] (a b c d : Route G) :
    Fintype.card G ≤ 4096 * wt (aligned a b c d) := by
  have h : Low 12 (aligned a b c d) := times (times (four (good a) (good b))
    (four (good a) (good c))) (four (good a) (good d))
  refine density h ⟨0,?_⟩
  simp only [aligned,mul_ne_zero_iff,same_iff]
  simp [(good a).zero,(good b).zero,(good c).zero,(good d).zero]
end Live
