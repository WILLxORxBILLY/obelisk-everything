import Single
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified
namespace Bit
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
local notation "B" => pairD D
local notation "F" => produceProfile D
local notation "O" => (fun _ : Fin n => false)
local infixl:65 " +ₒ " => otherProfile

-- Quantify over any two already available actors. Test what one could
-- distinguish *if* called repeatedly with only the current bit as record.
variable (p r s : P n)
def reply (x : P n) : Nat → Bool
  | 0 => B p x
  | k+1 => if B p x then reply (F r x) k else reply (F s x) k
local notation "Q" => reply D p r s

theorem dead (k : Nat) : Q O k = false := by
  induction k with
  | zero => exact zero_read D p
  | succ k ih => simp [reply,zero_read,produceProfile,ih]

theorem stuck {x} (e : B p x = false) (q : B p s = false) (k : Nat) :
    Q x k = false := by
  induction k generalizing x with
  | zero => exact e
  | succ k ih =>
    rw [reply,e]
    apply ih (x:=F s x)
    unfold produceProfile
    split
    · rw [Routing.addR,q,e];rfl
    · exact zero_read D p

theorem same {x y} (e : B p x = B p y) (u : B r x = B r y) (v : B s x = B s y)
    (k : Nat) : Q x k = Q y k := by
  induction k generalizing x y with
  | zero => exact e
  | succ k ih =>
    have step (a : P n) (hit : B a x = B a y) (z : P n) (h : B z x = B z y) :
        B z (F a x) = B z (F a y) := by
      simp only [produceProfile,hit]
      split
      · rw [Routing.addR,Routing.addR,h]
      · rfl
    rw [reply,reply,e]
    split
    · exact ih (step r u p e) (step r u r u) (step r u s v)
    · exact ih (step s v p e) (step s v r u) (step s v s v)

include sym diag in
theorem quiet {x} (e : B p x = true) (q : B p r = false) (k : Nat) :
    Q x (k+1) = B r x := by
  induction k generalizing x with
  | zero =>
    simp only [reply,e,↓reduceIte,produceProfile]
    cases a : B r x <;> simp [Routing.addR,q,e,zero_read]
  | succ k ih =>
    rw [reply,e,ite_eq_left rfl]
    cases a : B r x with
    | false => simp [produceProfile,a,dead]
    | true =>
      have g : B p (F r x) = true := by simp [produceProfile,a,Routing.addR,q,e]
      rw [ih g]
      simp [produceProfile,a,Routing.addR,pairD_self D sym diag]

theorem split_one {x} (e : B p x = true) (q : B p r = true) :
    B p (F r x) = false := by
  unfold produceProfile
  split
  · rw [Routing.addR,q,e]; rfl
  · exact zero_read D p

theorem next_one {x} (e : B p x = true) (q : B p r = true) (w : B p s = true) :
    Q x 2 = B s (F r x) := by
  have u := split_one D p r e q
  rw [reply,e,ite_eq_left rfl,reply,u,ite_eq_right (by decide),reply]
  cases h : B s (F r x) with
  | true => rw [produceProfile,ite_eq_left h,Routing.addR,w,u];rfl
  | false => rw [produceProfile,ite_eq_right (by simp [h]),zero_read]

theorem surviving {x y} (ex : B s (F r x) = true) (ey : B s (F r y) = true) :
    B r x = B r y ∧ B s x = B s y := by
  have hit (v) (h : B s (F r v) = true) : B r v = true := by
    cases z : B r v with
    | true => rfl
    | false => simp [produceProfile,z,zero_read] at h
  have l := hit _ ex
  have m := hit _ ey
  refine ⟨l.trans m.symm,?_⟩
  rw [produceProfile,ite_eq_left l,Routing.addR] at ex
  rw [produceProfile,ite_eq_left m,Routing.addR] at ey
  cases a : B s r <;> cases b : B s x <;> cases c : B s y <;> simp [a,b,c] at ex ey ⊢

-- All finite prefixes combined carry no more information than the second bit.
include sym diag in
theorem ceiling {x y} (e : B p x = true) (g : B p y = true) :
    (∀ k, Q x k = Q y k) ↔ Q x 2 = Q y 2 := by
  refine ⟨fun h => h 2,fun h k => ?_⟩
  cases a : B p r with
  | false =>
    cases k with
    | zero => exact e.trans g.symm
    | succ k =>
      rw [quiet D sym diag p r s e a,quiet D sym diag p r s g a] at h ⊢
      exact h
  | true =>
    have m := split_one D p r e a
    have l := split_one D p r g a
    cases b : B p s with
    | false =>
      cases k with
      | zero => exact e.trans g.symm
      | succ k =>
        rw [reply,reply,e,g,ite_eq_left rfl,ite_eq_left rfl,
          stuck D p r s m b,stuck D p r s l b]
    | true =>
      rw [next_one D p r s e a b,next_one D p r s g a b] at h
      cases i : B s (F r x) with
      | true =>
        obtain ⟨u,v⟩ := surviving D r s i (h.symm.trans i)
        exact same D p r s (e.trans g.symm) u v k
      | false =>
        have j := h.symm.trans i
        cases k with
        | zero => exact e.trans g.symm
        | succ k =>
          rw [reply,reply,e,g,ite_eq_left rfl,ite_eq_left rfl]
          cases k with
          | zero => exact m.trans l.symm
          | succ k =>
            rw [reply,reply,m,l]
            simp only [Bool.false_eq_true,↓reduceIte]
            have kill (z) (f : B s z = false) : F s z = O := by simp [produceProfile,f]
            rw [kill _ i,kill _ j]
end Bit
#print axioms Bit.dead
#print axioms Bit.stuck
#print axioms Bit.same
#print axioms Bit.quiet
#print axioms Bit.split_one
#print axioms Bit.next_one
#print axioms Bit.surviving
#print axioms Bit.ceiling
