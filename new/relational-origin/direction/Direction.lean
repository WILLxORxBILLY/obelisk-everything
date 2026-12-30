import Local
namespace Local.Law
variable {L : Type} (C : Law L)
def power (f : L → L) : Nat → L → L
  | 0, x => x
  | n+1, x => f (power f n x)
theorem powerAdd (f : L → L) (m n : Nat) (x : L) :
    power f (m+n) x = power f n (power f m x) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Nat.add_succ,power,ih,power]
theorem powerStep (f : L → L) (n : Nat) (x : L) :
    power f (n+1) x = power f n (f x) := by
  rw [Nat.add_comm,powerAdd];rfl
theorem powerInv (f g : L → L) (fg : ∀ x, f (g x) = x) (n : Nat) (x : L) :
    power f n (power g n x) = x := by
  induction n with
  | zero => rfl
  | succ n ih => rw [powerStep f,power,fg,ih]

-- One reciprocal value gives a return at twice the duration.
theorem returnTwice (p a : L) (n : Nat)
    (e : power (C.F p p) n a = power (C.G p p) n a) :
    power (C.F p p) (n+n) a = a ∧ power (C.G p p) (n+n) a = a := by
  constructor
  · rw [powerAdd,e,powerInv _ _ (C.fg p p)]
  · rw [powerAdd,← e,powerInv _ _ (C.gf p p)]

-- The two non-pivot links in the plane start at zero and p.
def Blank (p : L) (n : Nat) :=
  ∀ a, a=C.z ∨ a=p → power (C.F p p) n a = a ∧ power (C.G p p) n a = a
theorem asymmetry (p : L) (n : Nat) (faith : ¬ C.Blank p (n+n)) :
    ∃ a, (a=C.z ∨ a=p) ∧ power (C.F p p) n a ≠ power (C.G p p) n a := by
  by_cases e : power (C.F p p) n C.z = power (C.G p p) n C.z
  · refine ⟨p,Or.inr rfl,?_⟩
    intro h
    apply faith
    intro a k
    rcases k with rfl|rfl
    · exact C.returnTwice _ _ _ e
    · exact C.returnTwice _ _ _ h
  · exact ⟨C.z,Or.inl rfl,e⟩
#print axioms returnTwice
#print axioms asymmetry
end Local.Law
