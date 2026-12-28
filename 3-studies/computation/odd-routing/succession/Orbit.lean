import Contact
namespace Succession
open Separate (Law)
open Obelisk.Readings.MixedWrites.Persistent (V F xor)
open ObeliskV6.Bridges.ExchangeSelectors.Return (X Reads)

def hop (k : Law) (i : Bool) (s : Meet) := fire k i (fire k i s)
def Triangle (s : Meet) := Joint s ∧ s.l.1 ≠ s.r.1
def Facing (k : Law) (p : Meet → Bool) :=
  ∀ s, Triangle s → ∀ i, p (hop k i s) = !(p s)
def next (p : Meet → Bool) (s : Meet) :=
  if s.l.1 = 0 then true else if s.r.1 = 0 then false else p s
def advance (k : Law) (p : Meet → Bool) (s : Meet) := fire k (next p s) s
def two (k : Law) (p : Meet → Bool) (s : Meet) := advance k p (advance k p s)

theorem sameFace (k : Law) (i : Bool) {s : Meet} (t : Triangle s) :
    Triangle (hop k i s) := by
  have e := square k s i
  simp only [see,Prod.mk.injEq] at e
  unfold hop Triangle Joint Full
  rw [e.1,e.2.1,e.2.2]
  exact t

theorem fullNext (p : Meet → Bool) {s : Meet} (h : Joint s) :
    next p s = p s := by simp [next,h.1.1,h.1.2.1]

theorem refills (k : Law) (p : Meet → Bool) {s : Meet} (h : Joint s) (i : Bool) :
    next p (fire k i s) = i := by
  have m := (fork k h i).2.1.1
  cases i
  · change (right k s).r.1 = 0 at m
    change next p (right k s) = false
    unfold next
    rw [ite_eq_right (show (right k s).l.1 ≠ 0 from h.1.1),ite_eq_left m]
  · change (left k s).l.1 = 0 at m
    change next p (left k s) = true
    unfold next;rw [ite_eq_left m]

theorem pair (k : Law) (p : Meet → Bool) {s : Meet} (t : Triangle s) :
    two k p s = hop k (p s) s := by
  unfold two advance
  rw [fullNext p t.1,refills k p t.1]
  rfl

theorem commute (k : Law) (i : Bool) (s : Meet) :
    hop k (!i) (hop k i s) = hop k i (hop k (!i) s) := by
  have e : ∀ a b : V, xor (xor a b) b = a := by decide
  cases i <;> simp [hop,fire,left,right,k.showAdd,e]

-- No counter is an argument to 'advance'. Four visits of two
-- productive writes each suffice for exact return.
theorem orbit {k : Law} {p : Meet → Bool} (f : Facing k p)
    {s : Meet} (t : Triangle s) :
    Triangle (two k p s) ∧ next p (two k p s) = !(next p s) ∧
      two k p (two k p (two k p (two k p s))) = s := by
  have twice (x : Meet) (a : Triangle x) :
      two k p (two k p x) = hop k (!(p x)) (hop k (p x) x) := by
    rw [pair k p a,pair k p (sameFace k _ a),f x a]
  have u := sameFace k (p s) t
  have v := sameFace k (!(p s)) u
  refine ⟨by rw [pair k p t];exact u,?_,?_⟩
  · rw [pair k p t,fullNext p u.1,fullNext p t.1,f s t]
  · rw [twice s t,twice _ v,f _ u,f s t,Bool.not_not,Bool.not_not,← commute k (p s)]
    simp only [hop,retrace]

theorem noVisible (k : Law) (p : Meet → Bool)
    (h : ∀ x y, see x = see y → p x = p y)
    {s : Meet} (t : Triangle s) :
    next p (two k p s) = next p s := by
  rw [pair k p t,fullNext p (sameFace k _ t).1,fullNext p t.1]
  exact h _ _ (square k s (p s))

-- At each full board the two possible predecessor vacancies are
-- distinguished by the policy. Exactly one is transmitted.
def Aligned (k : Law) (p : Meet → Bool) (s : Meet) (i : Bool) :=
  next p (fire k i (previous k s i)) = !i
theorem half (k : Law) (p : Meet → Bool) {s : Meet} (h : Joint s) (i : Bool) :
    Aligned k p s i ↔ i = !(p s) := by
  unfold Aligned
  rw [(predecessor k h i).2,fullNext p h]
  cases i <;> cases p s <;> decide
