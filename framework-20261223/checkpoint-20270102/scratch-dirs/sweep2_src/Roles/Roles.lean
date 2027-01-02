import Reuse
namespace Roles
open Persistent Arbitrary Reuse
attribute [local instance] Arbitrary.allPair
set_option maxHeartbeats 20000000
set_option synthInstance.maxSize 4096
variable {X : Type}

-- Exchanging two occupied source ports, not naming an action on their labels.
def encounter (M : Memory X) (s : X × X × X) : X × X × X :=
  (s.1,s.2.1,M.write s.2.2 (F (M.see s.1) (M.see s.2.1)))
def exchange (s : X × X × X) : X × X × X := (s.2.1,s.1,s.2.2)
theorem ports (M : Memory X) (s : X × X × X) :
    exchange (exchange s) = s ∧
    encounter M (exchange s) = exchange (encounter M s) := by
  have sym : ∀ a b : V, F a b = F b a := by decide +kernel
  exact ⟨rfl,Prod.ext rfl (Prod.ext rfl (congrArg (M.write s.2.2) (sym _ _)))⟩

-- Chronological multiplication of the earlier rigid rival.
def prod (p q : Pair) : Pair :=
  (if q.2.val % 2 = 0 then q.1 + p.1 else q.1 - p.1,q.2+p.2)
theorem compose (x : Pair) (w : W) : record rival x w = prod x (record rival origin w) := by
  have unit : ∀ t : Pair, prod t origin = t := by decide +kernel
  have eq : ∀ p q : Pair, ∀ a : V, act (prod p q) a = prod p (act q a) := by decide +kernel
  have aux (u v : Pair) : record rival (prod u v) w = prod u (record rival v w) := by
    induction w generalizing v with
    | nil => rfl
    | cons a l ih =>
      change record rival (act (prod u v) a) l = prod u (record rival (act v a) l)
      rw [eq,ih]
  exact (congrArg (fun p => record rival p w) (unit x).symm).trans (aux x origin)
theorem reusable : productOn rival origin := by
  refine ⟨prod,fun u v => ?_⟩
  unfold record
  rw [List.foldl_append]
  exact compose _ _

-- On this device, even an arbitrary implementation cannot relabel the letters.
theorem rigid (T : Pair → Pair) (f : V → V)
    (inj : ∀ a b, f a = f b → a = b) (law : respects rival T f) : f = id := by
  have fe := fresh rival law
  have z : f 0 = 0 := by
    have test : ∀ p : Pair, ∀ a : V, act p a = p → a = 0 := by decide +kernel
    exact test (T origin) (f 0) ((fe origin 0).symm.trans (congrArg T (rival.idle _)))
  have ne {a b : V} (e : a ≠ b) : f a ≠ f b := fun q => e (inj a b q)
  have nz {a : V} (e : a ≠ 0) : f a ≠ 0 := z ▸ ne e
  have carry (a b c : V) (h : act (act origin a) b = act origin c) :
      act (act (T origin) (f a)) (f b) = act (T origin) (f c) := by
    change rival.write (rival.write (T origin) (f a)) (f b) = rival.write (T origin) (f c)
    rw [← fe,← fe,← fe]
    exact congrArg T h
  have test : ∀ p : Pair, ∀ a b c : V, a ≠ 0 → b ≠ 0 → c ≠ 0 →
      a ≠ b → a ≠ c → b ≠ c → act (act p b) a = act p c →
      act (act p a) c = act p b → a = 1 ∧ b = 2 ∧ c = 3 := by decide +kernel
  obtain ⟨a,b,c⟩ := test (T origin) (f 1) (f 2) (f 3) (nz (by decide))
    (nz (by decide)) (nz (by decide)) (ne (by decide)) (ne (by decide))
    (ne (by decide)) (carry 2 1 3 (by decide)) (carry 1 3 2 (by decide))
  have four : ∀ i : V, i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by decide +kernel
  funext i
  rcases four i with rfl|rfl|rfl|rfl <;> simp [z,a,b,c]

-- Two binary readouts separating the four visible labels. The three nonblank
-- profiles name A,B,C without postulating an action on names.
def profile (a : V) : Bool × Bool := (decide (a = 1 ∨ a = 3),decide (a = 2 ∨ a = 3))
def flip (a : V) : V := route 3 a
theorem forced (a b : V) : profile b = (profile a).swap ↔ b = flip a := by
  revert a b
  decide +kernel
theorem marked (M : Memory X) (T : X → X) (f : V → V)
    (portsMoved : ∀ a, profile (f a) = (profile a).swap)
    (coherent : ∀ p a b, T (M.write p (F a b)) = M.write (T p) (F (f b) (f a))) :
    ∀ p a, T (M.write p a) = M.write (T p) (flip a) := by
  have d : ∀ t : V, F t t = t := by decide +kernel
  intro p a
  simpa only [d,(forced a (f a)).mp (portsMoved a)] using coherent p a a

#print axioms ports
#print axioms reusable
#print axioms rigid
#print axioms forced
#print axioms marked
end Roles

namespace Roles
open Persistent Arbitrary
attribute [local instance] Arbitrary.allPair
-- Exchanging the two readings (B,C) can even preserve the entire product.
-- It takes A to its inverse, which is not the fresh A.
def mirror (p : Pair) : Pair :=
  ((if p.2.val % 2 = 0 then 0 else 1) - p.1,p.2)
def readings (i : V) := profile (rot (rot i))
theorem unmarked :
    (∀ p : Pair, mirror (mirror p) = p ∧
      readings (look (mirror p)) = (readings (look p)).swap) ∧
    (∀ p q : Pair, mirror (prod p q) = prod (mirror p) (mirror q)) ∧
    mirror (letter 1) ≠ letter 1 := by decide +kernel
#print axioms unmarked
end Roles
