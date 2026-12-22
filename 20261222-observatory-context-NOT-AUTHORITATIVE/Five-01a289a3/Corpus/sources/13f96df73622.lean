import Identity
import Lean

/-! Profiles and comparison records. The input table is the existing
Response.Algebra. No finiteness condition, choice of basis, loop value,
transport law, or prescribed number of residual states enters the proof. -/
set_option autoImplicit false
namespace Residue
open Response Lean.Grind AddCommMonoid
variable {W R : Type} (B : Algebra W)
local infixl:65 " ⊕ₚ " => B.join

theorem right (x y z : W) :
    B.test x (y ⊕ₚ z) = xor (B.test x y) (B.test x z) := by
  rw [B.sym,B.law,B.sym y x,B.sym z x]

theorem comm (x y : W) : x ⊕ₚ y = y ⊕ₚ x := by
  apply B.sep
  intro t
  rw [B.law,B.law]; cases B.test x t <;> cases B.test y t <;> rfl

theorem assoc (x y z : W) : (x ⊕ₚ y) ⊕ₚ z = x ⊕ₚ (y ⊕ₚ z) := by
  apply B.sep
  intro t
  simp only [B.law]
  cases B.test x t <;> cases B.test y t <;> cases B.test z t <;> rfl

theorem cancel (x y : W) : x ⊕ₚ (x ⊕ₚ y) = y := by
  apply B.sep
  intro t
  rw [B.law,B.law]; cases B.test x t <;> cases B.test y t <;> rfl

theorem silent (x y : W) : x ⊕ₚ (y ⊕ₚ y) = x := by
  rw [comm B x,assoc,cancel]

theorem zero_test (x y : W) : B.test x (y ⊕ₚ y) = false := by
  rw [right]; cases B.test x y <;> rfl

section Universal
variable [AddCommMonoid R] (dup : ∀ a : R, a + a = 0)
    (f : W → R) (quiet : ∀ x y, B.test x y = false → f (B.join x y) = f x + f y)

def defect (x y : W) := f x + (f y + f (x ⊕ₚ y))

include dup in
theorem paircancel (a b c : R) : (a+c)+(b+c)=a+b := by
  rw [add_assoc,add_left_comm c b,dup,add_zero]

theorem flip (x y : W) : defect B f x y = defect B f y x := by
  unfold defect
  rw [comm B y x, add_left_comm]

include dup quiet in
theorem near {x y z : W} (a : B.test x y = true) (b : B.test x z = true)
    (h : B.test y z = false) : defect B f x y = defect B f x z := by
  have p : f z = f y + f (y ⊕ₚ z) := by
    have t := quiet y (y ⊕ₚ z) (by rw [right,B.diag,h]; rfl)
    rw [cancel] at t
    exact t
  have q : f (x ⊕ₚ z) = f (x ⊕ₚ y) + f (y ⊕ₚ z) := by
    have t := quiet (x ⊕ₚ y) (y ⊕ₚ z) (by rw [B.law,right,right,a,b,B.diag,h]; rfl)
    rw [assoc,cancel] at t
    exact t
  unfold defect
  rw [q,p,paircancel dup]

include dup quiet in
theorem fan {x y z : W} (a : B.test x y = true) (b : B.test x z = true) :
    defect B f x y = defect B f x z := by
  cases h : B.test y z with
  | false => exact near B dup f quiet a b h
  | true =>
    have c : B.test x (x ⊕ₚ z) = true := by rw [right,B.diag,b]; rfl
    have e : B.test y (x ⊕ₚ z) = false := by rw [right,B.sym y x,a,h]; rfl
    rw [near B dup f quiet a c e]
    unfold defect
    rw [cancel,add_comm (f (x ⊕ₚ z)) (f z)]

include dup quiet in
theorem one_defect {x y u v : W} (a : B.test x y = true) (b : B.test u v = true) :
    defect B f x y = defect B f u v := by
  have common : ∃ w, B.test x w = true ∧ B.test u w = true := by
    cases c : B.test x v with
    | true => exact ⟨v,c,b⟩
    | false =>
      cases d : B.test u y with
      | true => exact ⟨y,a,d⟩
      | false =>
        refine ⟨y ⊕ₚ v,?_,?_⟩ <;> rw [right]
        · rw [a,c]; rfl
        · rw [d,b]; rfl
  obtain ⟨w,p,q⟩ := common
  calc
    _ = defect B f x w := fan B dup f quiet a p
    _ = defect B f w x := flip B f _ _
    _ = defect B f w u := fan B dup f quiet ((B.sym w x).trans p) ((B.sym w u).trans q)
    _ = defect B f u w := flip B f _ _
    _ = defect B f u v := fan B dup f quiet q b

include dup quiet in
theorem merge {u v : W} (hit : B.test u v = true) (x y : W) :
    f x + f y = f (x ⊕ₚ y) + (if B.test x y then defect B f u v else 0) := by
  cases h : B.test x y with
  | false => rw [quiet _ _ h]; exact (add_zero _).symm
  | true =>
    simp only [ite_true,← one_defect B dup f quiet h hit]
    unfold defect
    rw [← add_assoc (f x) (f y), add_left_comm,dup,add_zero]

end Universal
#print axioms one_defect
#print axioms merge
end Residue

namespace Residue
open Response Lean.Grind AddCommMonoid
variable {W R : Type} (B : Algebra W)
local infixl:65 " ⊕ₚ " => B.join

-- A separating model for the record laws, after deriving the upper bound.
def fuse (s t : W × Bool) : W × Bool :=
  (s.1 ⊕ₚ t.1, xor (xor s.2 t.2) (B.test s.1 t.1))
def fresh (x : W) := (x,false)

theorem fuse_assoc (a b c : W × Bool) :
    fuse B (fuse B a b) c = fuse B a (fuse B b c) := by
  simp only [fuse,assoc,B.law,right]
  cases a.2 <;> cases b.2 <;> cases c.2 <;> cases B.test a.1 b.1 <;>
    cases B.test a.1 c.1 <;> cases B.test b.1 c.1 <;> rfl

theorem fuse_comm (a b : W × Bool) : fuse B a b = fuse B b a := by
  unfold fuse
  rw [comm B a.1,B.sym a.1]
  cases a.2 <;> cases b.2 <;> rfl

theorem fuse_zero (a : W × Bool) (u : W) : fuse B a (fresh (u ⊕ₚ u)) = a := by
  simp only [fuse,fresh,silent,zero_test]
  cases a with | mk x b => cases b <;> rfl

theorem fuse_dup (a : W × Bool) (u : W) : fuse B a a = fresh (u ⊕ₚ u) := by
  have h : a.1 ⊕ₚ a.1 = u ⊕ₚ u := by
    apply B.sep
    intro t
    rw [B.law,B.law]
    cases B.test a.1 t <;> cases B.test u t <;> rfl
  simp only [fuse,fresh,h,B.diag a.1]
  cases a.2 <;> rfl

theorem fuse_quiet {a b : W} (h : B.test a b = false) :
    fuse B (fresh a) (fresh b) = fresh (a ⊕ₚ b) := by simp [fresh,fuse,h]

def record (u : W) : List W → W × Bool
  | [] => fresh (u ⊕ₚ u)
  | x :: xs => fuse B (fresh x) (record u xs)

theorem singleton (u x : W) : record B u [x] = fresh x := by
  simp only [record,fuse_zero]

theorem append (u : W) (xs ys : List W) :
    record B u (xs ++ ys) = fuse B (record B u xs) (record B u ys) := by
  induction xs with
  | nil => simp only [List.nil_append,record]; rw [fuse_comm,fuse_zero]
  | cons a xs ih => simp only [List.cons_append,record,ih,fuse_assoc]

theorem loop {a b : W} (hit : B.test a b = true) :
    record B a [a,b,a ⊕ₚ b] = (a ⊕ₚ a, true) := by
  rw [record,record,singleton]
  simp only [fuse,fresh]
  rw [comm B a b,cancel,right,B.diag b,B.sym b a,hit,B.diag a]
  rfl

theorem both {a b : W} (hit : B.test a b = true) (x : W) :
    record B a [x] = (x,false) ∧ record B a [x,a,b,a ⊕ₚ b] = (x,true) := by
  refine ⟨singleton B a x,?_⟩
  rw [record,loop B hit]
  simp [fuse,fresh,silent,zero_test]

section Universal
variable [AddCommMonoid R] (dup : ∀ a : R, a+a = 0)
  (f : W → R) (quiet : ∀ x y, B.test x y = false → f (B.join x y) = f x + f y)

def evaluate : List W → R
  | [] => 0
  | x :: xs => f x + evaluate xs

include dup quiet in
theorem factor {u v : W} (hit : B.test u v = true) (xs : List W) :
    evaluate f xs = f (record B u xs).1 +
      (if (record B u xs).2 then defect B f u v else 0) := by
  induction xs with
  | nil =>
    simp [record,fresh,evaluate,quiet u u (B.diag u),dup]
  | cons x xs ih =>
    rw [evaluate,ih,← add_assoc,merge B dup f quiet hit]
    rw [record]
    generalize record B u xs = y
    simp only [fuse, fresh]
    by_cases hm : y.2 = true <;> by_cases hb : B.test x y.1 = true <;>
      simp_all [add_assoc,add_zero]
end Universal

/-- Append the actual difference of the current and next question.
    Positive steps flip the derived residual, all others preserve it. -/
theorem advance {s : W × Bool} {x : W} (h : s.1 = x) (y : W) :
    fuse B s (fresh (x ⊕ₚ y)) = (y,xor s.2 (B.test x y)) := by
  simp only [fuse,fresh,h,cancel,right,B.diag x]
  cases s.2 <;> cases B.test x y <;> rfl

def diffs (x : W) : List W → List W
  | [] => []
  | y :: ys => (x ⊕ₚ y) :: diffs y ys
def follow (x : W) (m : Bool) : List W → W × Bool
  | [] => (x,m)
  | y :: ys => follow y (xor m (B.test x y)) ys

theorem walk (u : W) (pre : List W) (x : W) (m : Bool)
    (h : record B u pre = (x,m)) (ys : List W) :
    record B u (pre ++ diffs B x ys) = follow B x m ys := by
  induction ys generalizing pre x m with
  | nil => simpa only [diffs,follow,List.append_nil] using h
  | cons y ys ih =>
    have step : record B u (pre ++ [x ⊕ₚ y]) = (y,xor m (B.test x y)) := by
      rw [append,h,singleton]; exact advance B (s:=(x,m)) rfl y
    simpa only [List.append_assoc,List.cons_append,List.nil_append,diffs,follow] using
       ih (pre ++ [x ⊕ₚ y]) y _ step

#print axioms fuse_assoc
#print axioms fuse_comm
#print axioms fuse_zero
#print axioms fuse_dup
#print axioms fuse_quiet
#print axioms both
#print axioms factor
#print axioms walk
end Residue

namespace Residue
open Response
variable {W : Type} (B : Algebra W)
local infixl:65 " ⊕ₚ " => B.join

def row (x : W) : List W → Bool
  | [] => false
  | y::ys => xor (B.test x y) (row x ys)
def internal : List W → Bool
  | [] => false
  | x::xs => xor (row B x xs) (internal xs)

theorem external (u x : W) (xs : List W) :
    B.test x (record B u xs).1 = row B x xs := by
  induction xs with
  | nil => exact zero_test B x u
  | cons y ys ih => simp only [record,fuse,fresh,right,ih,row]

theorem comparison_only (u : W) (xs : List W) :
    (record B u xs).2 = internal B xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [record,fuse,fresh,ih,external,internal]
    cases Residue.internal B xs <;> cases row B x xs <;> rfl

theorem future {u : W} (xs ys : List W) :
    record B u xs = record B u ys ↔
    ∀ zs, internal B (xs++zs) = internal B (ys++zs) := by
  constructor
  · intro h zs
    rw [← comparison_only B u,← comparison_only B u,append,append,h]
  · intro h
    have h0 := h []
    simp only [List.append_nil,← comparison_only B u] at h0
    apply Prod.ext _ h0
    apply B.sep
    intro t
    have hh := h [t]
    rw [← comparison_only B u,← comparison_only B u,append,append,singleton] at hh
    simp only [fuse,fresh,h0] at hh
    cases (record B u ys).2 <;> simp_all

def T (c t : W) := if B.test t c then t ⊕ₚ c else t
theorem probe (c s t : W) :
    B.test (T B c s) t = xor (B.test s t) (B.test s c && B.test c t) := by
  unfold T
  cases h : B.test s c <;> simp [B.law]

theorem triangle_transport {x y : W} (hit : B.test x y = true) (t : W) :
    T B y (T B x (T B (x ⊕ₚ y) t)) = T B x t := by
  apply B.sep
  intro w
  simp only [probe,right,B.law,B.diag x,B.diag y,B.sym y x,hit]
  cases B.test t x <;> cases B.test t y <;> cases B.test x w <;> cases B.test y w <;> cases B.test t w <;> rfl

theorem read_return {x y p : W} (hit : B.test x y = true) (probeHit : B.test p x = true) :
    let G := fun t => T B y (T B x (T B (x ⊕ₚ y) t))
    G x = x ∧ B.test p (G p) = true ∧ G (G p) = p := by
  dsimp
  simp only [triangle_transport B hit]
  have e : T B x p = p ⊕ₚ x := by simp [T,probeHit]
  rw [e]
  refine ⟨by simp [T,B.diag x],by rw [right,B.diag p,probeHit]; rfl,?_⟩
  unfold T
  rw [B.law,probeHit,B.diag x,comm B p x,comm B (x ⊕ₚ p) x,cancel]
  rfl

#print axioms comparison_only
#print axioms future
#print axioms triangle_transport
#print axioms read_return
end Residue

namespace Residue
open Response
variable {W : Type} (B : Algebra W)

-- If multiplying two labels in the opposite order changes the sign
-- by B, the full product and its reversal differ by the record bit.
def past (s : W → W → Bool) (x : W) : List W → Bool
  | [] => false
  | y :: l => xor (s x y) (past s x l)
def exponent (s : W → W → Bool) : List W → Bool
  | [] => false
  | x::xs => xor (past s x xs) (exponent s xs)

theorem past_flip (s : W → W → Bool)
    (cross : ∀ x y, xor (s x y) (s y x) = B.test x y) (x : W) (l : List W) :
    xor (past s x l) (past (fun a b => s b a) x l) = row B x l := by
  induction l with
  | nil => rfl
  | cons y l ih =>
    rw [past,past,row,← ih,← cross]
    cases s x y <;> cases s y x <;> cases past s x l <;>
      cases past (fun a b => s b a) x l <;> rfl

theorem past_append_one (s : W → W → Bool) (x y : W) (l : List W) :
    past s y (l ++ [x]) = xor (past s y l) (s y x) := by
  induction l with
  | nil => simp [past]
  | cons z l ih =>
    rw [List.cons_append,past,ih,past]
    cases s y z <;> cases past s y l <;> cases s y x <;> rfl

theorem last_sign (s : W → W → Bool) (l : List W) (x : W) :
    exponent s (l ++ [x]) =
    xor (exponent s l) (past (fun a b => s b a) x l) := by
  induction l with
  | nil => rfl
  | cons y l ih =>
    rw [List.cons_append,exponent,ih,exponent,past_append_one,past]
    cases past s y l <;> cases s y x <;> cases exponent s l <;>
      cases past (fun a b => s b a) x l <;> rfl

theorem past_rev (s : W → W → Bool) (x : W) (l : List W) :
    past s x l.reverse = past s x l := by
  induction l with
  | nil => rfl
  | cons y l ih =>
    rw [List.reverse_cons,past_append_one,ih,past]
    cases s x y <;> cases past s x l <;> rfl

theorem reversal (s : W → W → Bool)
    (cross : ∀ x y, xor (s x y) (s y x) = B.test x y) (l : List W) :
    xor (exponent s l) (exponent s l.reverse) = internal B l := by
  induction l with
  | nil => rfl
  | cons x l ih =>
    rw [List.reverse_cons,last_sign,past_rev,exponent,internal,← ih,← past_flip B s cross]
    cases past s x l <;> cases exponent s l <;> cases exponent s l.reverse <;>
      cases past (fun a b => s b a) x l <;> rfl
#print axioms reversal
end Residue
