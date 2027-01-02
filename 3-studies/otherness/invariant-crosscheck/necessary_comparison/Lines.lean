import Obelisk.Recovery
import Mathlib.Algebra.Field.Rat
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace Lines

abbrev P := Option ℚ

def H (x y z : P) : P :=
  if x = y then z else
  match x,y,z with
  | none, some b, some t => some (2*b-t)
  | some a, none, some t => some (2*a-t)
  | some a, some b, none => some ((a+b)/2)
  | some a, some b, some t =>
      if 2*t-a-b = 0 then none else some (((a+b)*t-2*a*b)/(2*t-a-b))
  | _, _, _ => none

def F (r s : ℚ) : P → P := Option.map (fun t => r+s*t)

theorem faithful (r s : ℚ) (hs : s ≠ 0) : Function.Injective (F r s) := by
  intro x y
  cases x <;> cases y <;> simp [F,hs]

theorem frac (a b t r s : ℚ) (hs : s ≠ 0) :
    F r s (if 2*t-a-b = 0 then none else some (((a+b)*t-2*a*b)/(2*t-a-b))) =
    (if 2*(r+s*t)-(r+s*a)-(r+s*b) = 0 then none else
      some ((((r+s*a)+(r+s*b))*(r+s*t)-2*(r+s*a)*(r+s*b))/(2*(r+s*t)-(r+s*a)-(r+s*b)))) := by
  rw [show 2*(r+s*t)-(r+s*a)-(r+s*b) = s*(2*t-a-b) by ring]
  by_cases h : 2*t-a-b = 0
  · simp [h,F]
  simp only [mul_eq_zero,hs,h,false_or,↓reduceIte,F,Option.map_some,Option.some.injEq]
  generalize hu : 2*t-a-b = u at h ⊢
  field_simp [h,hs]
  rw [←hu]
  ring

theorem covariance (r s : ℚ) (hs : s ≠ 0) (x y z : P) :
    H (F r s x) (F r s y) (F r s z) = F r s (H x y z) := by
  unfold H
  simp only [(faithful r s hs).eq_iff]
  by_cases e : x = y
  · simp only [e,↓reduceIte]
  simp only [e,↓reduceIte]
  cases x <;> cases y <;> cases z <;>
    simp only [F,Option.map_none,Option.map_some,Option.some.injEq]
  all_goals first | exact (frac _ _ _ r s hs).symm | ring

inductive Word where
  | atom (i : ℕ)
  | pole
  | gate (x y z : Word)
open Word

def eval (f : ℕ → P) : Word → P
 | atom i => f i
 | pole => none
 | gate x y z => H (eval f x) (eval f y) (eval f z)

theorem transport (f : ℕ → P) (r s : ℚ) (hs : s ≠ 0) (w : Word) :
    eval (F r s ∘ f) w = F r s (eval f w) := by
  induction w with
  | atom i => rfl
  | pole => rfl
  | gate x y z hx hy hz => simp only [eval,hx,hy,hz,covariance r s hs]

-- The observation includes every comparison of words of arbitrary length
-- in a row OR a column, including the pole and every natural continuation.
def profile (f : ℕ → P) (v w : Word) := eval f v = eval f w

theorem invariant (f : ℕ → P) (r s : ℚ) (hs : s ≠ 0) :
    profile (F r s ∘ f) = profile f := by
  funext v w
  exact propext (by simp only [profile,transport f r s hs,(faithful r s hs).eq_iff])

def point (d i q : ℕ) : P := some (19*(i:ℚ)+(1+(d:ℚ)*i)*q)
def base (i : ℕ) : P := some i

theorem across (d q : ℕ) : profile (fun i => point d i q) = profile base := by
  have e : (fun i => point d i q) = F q (19+(d:ℚ)*q) ∘ base := by
    funext i
    simp only [point,F,Function.comp_apply,base,Option.map_some,Option.some.injEq]
    ring
  rw [e]
  exact invariant base _ _ (by positivity)

theorem along (d i : ℕ) : profile (point d i) = profile base := by
  have e : point d i = F (19*(i:ℚ)) (1+(d:ℚ)*i) ∘ base := by
    funext q
    rfl
  rw [e]
  exact invariant base _ _ (by positivity)

def read (d : ℕ) := ((fun q => profile (fun i => point d i q)),fun i => profile (point d i))

theorem blind (d e : ℕ) : read d = read e := by
  simp only [read,across,along]

-- At any positive stride the advances of columns zero and one agree iff d=0.
def velocity (d i k : ℕ) := (1+d*i)*k
def uniform (d : ℕ) := ∀ i j, velocity d i 1 = velocity d j 1
theorem criterion (d : ℕ) : uniform d ↔ d = 0 := by
  constructor
  · intro h
    have e := h 0 1
    simp [velocity] at e
    omega
  · rintro rfl i j
    simp [velocity]

def Recovers {W Y Z : Type} (r : W → Y) (target : W → Z) : Prop :=
  ∃ f : {y // ∃ w, r w = y} → Z, ∀ w, f ⟨r w, w, rfl⟩ = target w

theorem collision : ¬ Recovers read uniform := by
  intro a
  have e := (Obelisk.recovery_iff_constant_on_fibres read uniform).mp a 0 1 (blind 0 1)
  have h := (criterion 1).mp (e ▸ ((criterion 0).mpr rfl) : uniform 1)
  omega

-- A nonconstant extra bit is necessary. No augmentation is used by the controller.
theorem lower {Y : Type} (extra : ℕ → Y)
    (h : Recovers (fun d => (read d,extra d)) uniform) (d : ℕ) (hd : 0 < d) :
    extra 0 ≠ extra d := by
  intro e
  have t := (Obelisk.recovery_iff_constant_on_fibres _ uniform).mp h 0 d
    (Prod.ext (blind 0 d) e)
  exact (Nat.ne_of_gt hd) ((criterion d).mp (t ▸ ((criterion 0).mpr rfl) : uniform d))

-- A single cross-direction comparison of two midpoints with a derived pole.
def poleOf (d : ℕ) := H (point d 0 0) (point d 0 2) (point d 0 1)

def crossed (d : ℕ) := decide
  (H (point d 0 0) (point d 1 1) (poleOf d) = H (point d 1 0) (point d 0 1) (poleOf d))

theorem crossed_spec (d : ℕ) : crossed d = true ↔ d = 0 := by
  have top : (19:ℚ)+(1+d) ≠ 0 := by positivity
  have p : poleOf d = none := by norm_num [point,H,poleOf]
  unfold crossed
  rw [decide_eq_true_eq,p]
  norm_num [H,point,Ne.symm top]
  constructor
  · intro h
    have hd : (d:ℚ) = 0 := by linarith
    exact_mod_cast hd
  · rintro rfl
    norm_num

theorem upper : Recovers (fun d => (read d,crossed d)) uniform := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ uniform).mpr
  intro a b e
  have h : crossed a = crossed b := congrArg Prod.snd e
  exact propext (by rw [criterion,criterion,← crossed_spec,← crossed_spec,h])

-- Even an arbitrary operation homomorphism would carry every continuation.
-- Three old ports and one horizontal neighbor already obstruct a common map.
theorem pole_AP (x : ℚ) : H (some x) (some (x+2)) (some (x+1)) = none := by
  have hn : x ≠ x+2 := by linarith
  have eq : 2*(x+1)-x-(x+2) = 0 := by ring
  simp [H,hn,eq]

theorem next_AP (x : ℚ) : H none (some (x+1)) (some x) = some (x+2) := by
  simp [H]
  ring

theorem continuation {f : P → P} (hf : ∀ a b z, f (H a b z) = H (f a) (f b) (f z))
    {x y : ℚ} (a : f (some x) = some y) (b : f (some (x+1)) = some (y+1))
    (c : f (some (x+2)) = some (y+2)) :
    ∀ n : ℕ, f (some (x+n)) = some (y+n) := by
  have pole : f none = none := by
    have h := hf (some x) (some (x+2)) (some (x+1))
    rw [pole_AP,a,b,c,pole_AP] at h
    exact h
  have go : ∀ n : ℕ, f (some (x+n)) = some (y+n) ∧
      f (some (x+n+1)) = some (y+n+1) := by
    intro n
    induction n with
    | zero => simpa using And.intro a b
    | succ n ih =>
      have u := hf none (some (x+n+1)) (some (x+n))
      rw [next_AP,pole,ih.1,ih.2,next_AP] at u
      simp only [Nat.cast_succ,←add_assoc]
      refine ⟨ih.2, ?_⟩
      rw [show x+n+1+1 = x+n+2 by ring,show y+n+1+1 = y+n+2 by ring]
      exact u
  exact fun n => (go n).1

theorem no_common {f : P → P} (hf : ∀ a b z, f (H a b z) = H (f a) (f b) (f z))
    (t d k : ℕ) (hd : d ≠ 0) (hk : k ≠ 0)
    (a : f (point d 0 t) = point d 0 (t+k))
    (b : f (point d 0 (t+1)) = point d 0 (t+k+1))
    (c : f (point d 0 (t+2)) = point d 0 (t+k+2)) :
    f (point d 1 t) ≠ point d 1 (t+k) := by
  simp [point] at a b c
  have h := continuation hf a b c (19+d*t)
  push_cast at h
  intro e
  simp [point] at e
  rw [show (19:ℚ)+(1+d)*t = t+(19+d*t : ℚ) by ring,h,Option.some.injEq] at e
  have z : (d:ℚ)*k = 0 := by linarith
  exact (mul_ne_zero (by exact_mod_cast hd) (by exact_mod_cast hk)) z

#print axioms Lines.continuation
#print axioms Lines.no_common
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Lines.covariance
#print axioms Lines.transport
#print axioms Lines.invariant
#print axioms Lines.across
#print axioms Lines.along
#print axioms Lines.blind
#print axioms Lines.criterion
#print axioms Lines.collision
#print axioms Lines.lower
#print axioms Lines.crossed_spec
#print axioms Lines.upper
end Lines
