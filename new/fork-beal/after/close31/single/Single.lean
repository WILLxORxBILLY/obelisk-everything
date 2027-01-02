import Std

namespace Single31

-- A common downstream displacement exactly reverses the product difference.
def g (u v : Bool) := u && v

theorem alongP (u v : Bool) :
    (g u (!v) ^^ g u v) = u := by
  cases u <;> cases v <;> rfl

theorem alongBoth (u v : Bool) :
    (g (!u) (!v) ^^ g u v) = (!(u ^^ v)) := by
  cases u <;> cases v <;> rfl

theorem feed (u v z m : Bool) :
    ((z ^^ (u && m)) ^^ (g u (!v) && m)) = (z ^^ (g u v && m)) := by
  cases u <;> cases v <;> cases z <;> cases m <;> rfl

-- Flip the second factor and add the first to compensate.
theorem flip (u v : Bool) : (g u (!v) ^^ u) = g u v := by
  cases u <;> cases v <;> rfl

-- On a pair of actual rows differing by s, the two errors are both zero.
theorem decideV (u v c : Bool)
    (h : (g u v && c) = false) (k : (g (!u) v && c) = false) :
    (v && c) = false := by
  cases u
  · exact k
  · exact h

-- Toggle each of three disjoint two-bit blocks between zero and a fixed
-- value. A degree-at-most-two expression has no cubic on that subcube.
def eval2 (w a b c d e f x y z : Bool) : Bool :=
  w ^^ (a && x) ^^ (b && y) ^^ (c && z) ^^ (d && x && y) ^^ (e && x && z) ^^ (f && y && z)

theorem three (w a b c d e f : Bool)
    (h : ∀ x y z, (x && y && z) = false →
      eval2 w a b c d e f x y z = false) :
    eval2 w a b c d e f true true true = false := by
  have h0 := h false false false rfl
  have h1 := h true false false rfl
  have h2 := h false true false rfl
  have h3 := h false false true rfl
  have h4 := h true true false rfl
  have h5 := h true false true rfl
  have h6 := h false true true rfl
  simp [eval2] at h0
  subst w
  simp [eval2] at h1 h2 h3
  subst a; subst b; subst c
  simp [eval2] at h4 h5 h6
  subst d; subst e; subst f
  rfl

end Single31
#print axioms Single31.alongP
#print axioms Single31.alongBoth
#print axioms Single31.feed
#print axioms Single31.flip
#print axioms Single31.decideV
#print axioms Single31.three
