import Init
namespace Replace
set_option autoImplicit false
variable {A : Type}
def score (tests : List (A → Bool)) (sign : A → Bool) (a : A) : Int :=
  if tests.all (fun p => p a) then (if sign a then -1 else 1) else 0

def total (tests : List (A → Bool)) (sign : A → Bool) : List A → Int
  | [] => 0
  | a::xs => score tests sign a + total tests sign xs

def flip (s p : A → Bool) (x : A) := s x ^^ !(p x)
def off : A → Bool := fun _ => false

theorem step (ts : List (A → Bool)) (p s : A → Bool) (xs : List A) :
    2 * total (p::ts) s xs = total ts s xs + total ts (flip s p) xs := by
  induction xs with
  | nil => rfl
  | cons a as ih =>
    have ind : 2 * score (p :: ts) s a = score ts s a + score ts (flip s p) a := by
      simp only [score,List.all_cons,flip]
      by_cases e : p a = true <;> by_cases z : s a = true <;> by_cases t : ts.all (fun f => f a) = true <;> simp_all <;> split <;> decide
    simp only [total]
    omega

def gap (u v : List A) (ts : List (A → Bool)) (s : A → Bool) :=
  (v.length : Int) * total ts s u - (u.length : Int) * total ts s v

theorem half (u v : List A) (ts : List (A → Bool)) (p s : A → Bool) :
    2 * gap u v (p::ts) s = gap u v ts s + gap u v ts (flip s p) := by
  unfold gap
  rw [Int.mul_sub,Int.mul_left_comm 2 (v.length : Int),Int.mul_left_comm 2 (u.length : Int),
    step,step, Int.mul_add, Int.mul_add]
  omega

theorem transfer {P : (A → Bool) → Prop} {u v : List A} {B : Int}
    (closed : ∀ s p, P s → P p → P (flip s p))
    (small : ∀ s, P s → gap u v [] s ≤ B)
    (ts : List (A → Bool)) (allowed : ∀ p ∈ ts, P p)
    (s : A → Bool) (hs : P s) : gap u v ts s ≤ B := by
  induction ts generalizing s with
  | nil => exact small s hs
  | cons p ts ih =>
    have a : ∀ q ∈ ts, P q := fun q h => allowed q (List.mem_cons_of_mem p h)
    have h := half u v ts p s
    have x := ih a s hs
    have y := ih a (flip s p) (closed s p hs (allowed p (by simp)))
    omega

theorem mass (ts : List (A → Bool)) (xs : List A) :
    total ts off xs = ((xs.filter fun a => ts.all fun p => p a).length : Int) := by
  induction xs with
  | nil => rfl
  | cons a as ih =>
    simp only [total,ih,score,off,List.filter_cons]
    cases ts.all (fun p => p a) <;> simp <;> omega

theorem finds {P : (A → Bool) → Prop} {u v : List A} {B : Int}
    (zero : P off) (closed : ∀ s p, P s → P p → P (flip s p))
    (small : ∀ s, P s → gap u v [] s ≤ B)
    (ts : List (A → Bool)) (allowed : ∀ p ∈ ts, P p)
    (large : B < (v.length : Int) * total ts off u) :
    ∃ a ∈ v, ts.all (fun p => p a) = true := by
  have le := transfer closed small ts allowed _ zero
  unfold gap at le
  have h : (v.filter fun a => ts.all fun p => p a) ≠ [] := by
    intro e
    rw [mass ts v,e] at le
    simp at le
    exact Int.not_le.mpr large le
  obtain ⟨a,ha⟩ := List.exists_mem_of_ne_nil _ h
  exact ⟨a,List.mem_filter.mp ha⟩

theorem verified {P : (A → Bool) → Prop} {u v : List A} {B : Int}
    (zero : P off) (closed : ∀ s p, P s → P p → P (flip s p))
    (small : ∀ s, P s → gap u v [] s ≤ B)
    (ts : List (A → Bool)) (allowed : ∀ p ∈ ts, P p)
    (large : B < (v.length : Int) * total ts off u)
    {X : Type} (out : A → List X) (check : X → Bool) (good : X → Prop)
    (sound : ∀ x, check x = true → good x)
    (works : ∀ a, ts.all (fun p => p a) = true → ∃ x ∈ out a, check x = true) :
    ∃ x, (v.flatMap out).find? check = some x ∧ good x := by
  obtain ⟨a,ha,t⟩ := finds zero closed small ts allowed large
  obtain ⟨x,hx,hc⟩ := works a t
  cases e : (v.flatMap out).find? check with
  | none => exact False.elim (List.find?_eq_none.mp e x
      (List.mem_flatMap.mpr ⟨a,ha,hx⟩) hc)
  | some w => exact ⟨w,rfl,sound _ (List.find?_some e)⟩

#print axioms step
#print axioms half
#print axioms transfer
#print axioms mass
#print axioms finds
#print axioms verified
end Replace
