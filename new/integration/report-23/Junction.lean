import Std
namespace Junction
-- Agreement before and after a cut has opposite implications.
theorem obstruction (r : X → R) (answer : X → A) (i j : X)
    (h : r i = r j) (bad : answer i ≠ answer j) :
    ¬ ∃ f : R → A, ∀ x, f (r x) = answer x := by
  rintro ⟨f, h'⟩
  exact bad ((h' i).symm.trans ((congrArg f h).trans (h' j)))

theorem cancelSuffix (u : X → Y) (inj : ∀ a b, u a = u b → a = b)
    (a b : X) (h : u a = u b) : a = b := inj _ _ h

-- Two singleton probes of a conjunction. The second sees a common bad input.
theorem noRectangle (s : Bool → X) (last : Bool → X → X)
    (inj : ∀ a b, last false a = last false b → a = b)
    (bad : last false (s false) = last false (s true)) :
    last true (s false) = last true (s true) :=
  congrArg _ (inj _ _ bad)

theorem overlap (d n i j : Nat) (a : n+n ≤ d+i) (b : n+n ≤ d+j)
    (c : i+j ≤ n) : 3*n ≤ 2*d := by omega

def source (u t b c : Bool) := t && !(if u then b else c)
theorem verdict : ∀ tag a r m : Bool,
    source (tag ^^ a) (!r) (if tag then m else true) (if tag then true else m)
      = !(a || r || m) := by decide

-- Central comparison and signed inverse. k is the birth cocycle bit.
theorem phase : ∀ x a k p f q : Bool,
    let w := x ^^ a ^^ k
    let y := x ^^ p ^^ f
    let t := (w ^^ q) ^^ (y ^^ a ^^ k) ^^ q
    t = (p ^^ f) ∧ (y ^^ t) = x := by decide

def cross (s : Bool) (n : Nat) (odd : Bool) := odd ^^ (s && (n/2%2 == 1))
theorem repair : ∀ s : Bool,
    cross s 2 false = s ∧ cross s 6 true = !s ∧ cross s 8 true = true := by decide

theorem stale (t : Fin 6 → X) (separate : ∀ a b, a ≠ b → t a ≠ t b) :
    ∀ a b, t a = t b → a = b := by
  intro a b h
  by_cases e : a = b
  · exact e
  · exact False.elim (separate a b e h)

def R := 1+2+6+6+7+12+22+88
theorem clock :
    5+2+6+2*R+6*176 = 1357 ∧
    17+2*R+8*176+88 = 1801 ∧
    17+R+9*176+88 = 1833 := by decide
theorem originalTotals :
    17+2*94+2*(6+10+22+44)+2+3+5+8*832+416 = 7451 ∧
    17+94+6+10+22+44+1+2+3+9*832+416 = 8103 := by decide
#print axioms originalTotals
#print axioms obstruction
#print axioms cancelSuffix
#print axioms noRectangle
#print axioms overlap
#print axioms verdict
#print axioms phase
#print axioms repair
#print axioms stale
#print axioms clock
end Junction
