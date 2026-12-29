import Futures
import Direction
open OwnFuture OwnFuture.Op ObeliskUnified
namespace SelfRead
abbrev I := Fin 6
def now (i : I) := (view i).1
def pick (f g : Op) (b : Bool) := if b then g else f
def post (f g : Op) (i : I) := update (pick f g (now i)) (view i)
def tail (f g : Op) (i : I) (n : Nat) := stream (pick f g) (view i) (n+1)
def changed (f g : Op) := ∃ i, (post f g i).1 ≠ now i

-- The two native programs use exactly the same six ordered origins.
open Cert_Direction in
theorem link : ∀ i : I,
    read_u.getD i.val 0 = (view i).1.toNat ∧
    read_v.getD i.val 0 = (view i).2.toNat ∧
    read_w.getD i.val 0 = (xor (view i).1 (view i).2).toNat ∧
    ∀ j : I,
      (r_18 i = r_18 j ↔ post R R i = post R R j) ∧
      (r_19 i = r_19 j ↔ post R L i = post R L j) ∧
      (r_20 i = r_20 j ↔ post L R i = post L R j) ∧
      (r_21 i = r_21 j ↔ post L L i = post L L j) := by decide

-- All mixed choices conflate two origins with opposite first emissions.
theorem collapse (f g : Op) : f ≠ g → ∃ i j, post f g i = post f g j ∧ now i ≠ now j := by
  cases f <;> cases g <;> decide

theorem keep_now (f g : Op) : Covers (post f g) now ↔ f = g := by
  constructor
  · intro ok
    apply Classical.byContradiction
    intro h
    obtain ⟨i,j,e,d⟩ := collapse f g h
    exact d (ok i j e)
  · rintro rfl
    intro i j eq
    simp only [post,pick,ite_self] at eq
    exact congrArg Prod.fst (inject f (view i).1 (view i).2 (view j).1 (view j).2 eq)

-- The tail is the same closed policy's own observable future.
-- In the constant cases it repeats the original bit within 1, 2 or 3 calls.
def delay : Op → Nat | R => 0 | L => 1 | C => 2
theorem repeats (f : Op) : ∀ i, tail f f i (delay f) = now i := by cases f <;> decide

theorem keep_tail (f g : Op) : Covers (tail f g) now ↔ f = g := by
  constructor
  · intro ok
    apply (keep_now f g).mp
    intro i j e
    apply ok
    funext n
    exact congrArg (fun b => stream (pick f g) b n) e
  · rintro rfl i j e
    exact (repeats f i).symm.trans ((congrFun e (delay f)).trans (repeats f j))

-- Equality of the post-interaction streams entails equality of full
-- streams precisely when the first observation can also be recovered.
theorem self_iff (f g : Op) :
    Covers (tail f g) (fun i => stream (pick f g) (view i)) ↔ f = g := by
  rw [← keep_tail]
  constructor
  · exact fun h i j e => congrFun (h i j e) 0
  · intro h i j e
    funext n
    cases n with
    | zero => exact h i j e
    | succ k => exact congrFun e k

theorem change_iff (f : Op) : changed f f ↔ f ≠ R := by
  unfold changed
  cases f <;> decide

theorem selection (f g : Op) :
    Covers (tail f g) now ∧ changed f g ↔ (f = L ∧ g = L) ∨ (f = C ∧ g = C) := by
  rw [keep_tail]
  constructor
  · rintro ⟨rfl,e⟩
    have ne := (change_iff f).mp e
    cases f <;> simp_all
  · rintro (⟨rfl,rfl⟩|⟨rfl,rfl⟩) <;> exact ⟨rfl,(change_iff _).mpr (by decide)⟩

-- With LR even an infinite later stream is identical on all origins.
theorem blank (i : I) (n : Nat) : tail L R i n = true := by
  have e : (post L R i).1 = true := (by decide : ∀ j, (post L R j).1 = true) i
  change stream (pick L R) (post L R i) n = true
  exact (trapped (pick L R) _ (by rw [e];rfl) n).trans e

theorem no_tail_question {X : Type} (q : I → X) (ok : Covers (tail L R) q) (i j : I) :
    q i = q j := ok i j (funext fun n => (blank i n).trans (blank j n).symm)

-- A surviving distinction at each given common depth with both bits
-- available. The LR answer complements, so count parity matters.
def saved (f g : Op) (b : Bits) :=
  if f = R ∧ g = R then b.1 else if f = L ∧ g = R then xor b.1 b.2 else b.2
def evolve (f g : Op) (b : Bits) : Nat → Bits
  | 0 => b
  | n+1 => let s := evolve f g b n; update (pick f g s.1) s
theorem keeps_some (f g : Op) (hf : f ≠ C) (hg : g ≠ C) (n : Nat) :
    (∃ i j, saved f g (view i) ≠ saved f g (view j)) ∧
    Covers (fun i => evolve f g (view i) n) (fun i => saved f g (view i)) := by
  have test : ∀ a b : Bool, a = true ∨ b = true →
      let z := update (pick f g a) (a,b)
      (z.1 = true ∨ z.2 = true) ∧
      saved f g z = xor (saved f g (a,b)) (decide (f = L ∧ g = R)) := by
    cases f <;> cases g <;> first | contradiction | decide
  have h (i : I) (k : Nat) :
      (evolve f g (view i) k).1 = true ∨ (evolve f g (view i) k).2 = true := by
    induction k with
    | zero => exact (by decide : ∀ j, (view j).1 = true ∨ (view j).2 = true) i
    | succ k ih => exact (test _ _ ih).1
  constructor
  · cases f <;> cases g <;> first | contradiction | decide
  · intro i j eq
    have e := congrArg (saved f g) eq
    clear eq
    induction n with
    | zero => exact e
    | succ k ih =>
      apply ih
      exact Bool.xor_left_inj.mp (((test _ _ (h i k)).2).symm.trans
        (e.trans (test _ _ (h j k)).2))

#print axioms link
#print axioms collapse
#print axioms keep_now
#print axioms repeats
#print axioms keep_tail
#print axioms self_iff
#print axioms change_iff
#print axioms selection
#print axioms blank
#print axioms no_tail_question
#print axioms keeps_some
end SelfRead
