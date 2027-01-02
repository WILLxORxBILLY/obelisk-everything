import Std
set_option autoImplicit false
namespace Endure54

-- Only consequences of the binary alternating carrier used in the line proof.
structure Form (V : Type) where
  sum : V → V → V
  B : V → V → Bool
  comm : ∀ x y, sum x y = sum y x
  back : ∀ x y, sum x (sum x y) = y
  sym : ∀ x y, B x y = B y x
  alt : ∀ x, B x x = false
  lin : ∀ x y z, B x (sum y z) = (B x y ^^ B x z)

variable {V : Type} (A : Form V)
def turn (a b : V) := if A.B a b then A.sum a b else b
theorem left (a b : V) : A.B a (A.sum a b) = A.B a b := by
  rw [A.lin, A.alt]; simp
theorem undo (a b : V) : turn A a (turn A a b) = b := by
  cases h : A.B a b <;> simp [turn, h, left, A.back]
theorem fixed (a b : V) : turn A a b = b ↔ A.B a b = false := by
  cases h : A.B a b
  · simp [turn,h]
  · have e : A.B b (A.sum a b) = true := by rw [A.lin, A.alt, A.sym b a, h]; rfl
    have ne : A.sum a b ≠ b := fun q => by rw [q,A.alt] at e; contradiction
    simp [turn,h,ne]

def Line (a b c : V) : Prop :=
  (a = b ∧ b = c) ∨ (A.B a b = true ∧ A.sum a b = c)
theorem two_hits (a b c : V) :
    (turn A a b = c ∧ turn A c a = b) ↔ Line A a b c := by
  constructor
  · rintro ⟨e,f⟩
    cases h : A.B a b
    · simp [turn,h] at e
      subst c
      rw [A.sym] at h
      simp [turn,h] at f
      exact Or.inl ⟨f,rfl⟩
    · exact Or.inr ⟨h, by simpa [turn,h] using e⟩
  · rintro (⟨rfl,rfl⟩ | ⟨h,rfl⟩)
    · simp [turn,A.alt]
    · have t : A.B (A.sum a b) a = true := by rw [A.sym,left,h]
      simp [turn,h,t,A.comm (A.sum a b) a,A.back]

theorem swap (a b c : V) (p : Line A a b c) : Line A b a c := by
  rcases p with ⟨rfl,rfl⟩|⟨e,f⟩
  · exact Or.inl ⟨rfl,rfl⟩
  · exact Or.inr ⟨(A.sym b a).trans e,(A.comm b a).trans f⟩
theorem rotate (a b c : V) (p : Line A a b c) : Line A a c b := by
  rcases p with ⟨rfl,rfl⟩|⟨e,rfl⟩
  · exact Or.inl ⟨rfl,rfl⟩
  · exact Or.inr ⟨(left A a b).trans e,A.back a b⟩

def Closed (R : V → Prop) := ∀ x y, R x → R y → R (turn A x y)
theorem exchange (a b : V) (R : V → Prop) (h : Closed A R) (u : R a) :
    R b ↔ R (turn A a b) := by
  exact ⟨h a b u, fun w => (undo A a b) ▸ h a (turn A a b) u w⟩
theorem every_closed_test (a b : V) (rest : V → Prop) (R : V → Prop)
    (h : Closed A R) :
    (R a ∧ R b ∧ ∀ x, rest x → R x) ↔
    (R a ∧ R (turn A a b) ∧ ∀ x, rest x → R x) := by
  exact ⟨fun ⟨p,q,t⟩ => ⟨p,(exchange A a b R h p).mp q,t⟩,
         fun ⟨p,q,t⟩ => ⟨p,(exchange A a b R h p).mpr q,t⟩⟩

-- Once one interpretation is isometric on the installation, the live product
-- equations make it agree on every generated value, including repeated values.
variable {W : Type} (C : Form W)
theorem force_step (L f : V → W)
    (plus : ∀ x y, L (A.sum x y) = C.sum (L x) (L y))
    (isom : ∀ x y, C.B (L x) (L y) = A.B x y)
    (a b : V) (ha : f a = L a) (hb : f b = L b)
    (exec : f (turn A a b) = turn C (f a) (f b)) :
    f (turn A a b) = L (turn A a b) := by
  rw [exec,ha,hb]
  cases h : A.B a b <;> simp [turn,isom,h,plus]

theorem injective (L : V → W)
    (separates : ∀ x y, (∀ z, A.B x z = A.B y z) → x = y)
    (isom : ∀ x y, C.B (L x) (L y) = A.B x y)
    (x y : V) (h : L x = L y) : x = y := by
  apply separates x y
  intro z; rw [← isom, ← isom y, h]

-- Sums here refer only to selected labels. No output target is part of a turn.
def plane (x y : Fin 3) : Fin 3 :=
  if x = y then y else ⟨(6 - x.val - y.val) % 3, Nat.mod_lt _ (by decide)⟩
theorem rival : ∀ a b c : Fin 3,
    (plane a b = c ∧ plane c a = b) ↔ (a.val+b.val+c.val)%3=0 := by decide +kernel
theorem bound (n pairs inputs fresh repeated silent : Nat)
    (rank : pairs ≤ fresh + silent) (links : n ≤ repeated+1)
    (work : inputs = fresh + repeated + silent) : pairs+n ≤ inputs+1 := by omega
theorem lines_bound (points lines generators directions : Nat)
    (ordinary : generators + directions ≤ points)
    (ternary : points ≤ lines + 1) : generators + directions ≤ lines + 1 := by omega

-- A shared silent and positive input class forces the actor to vanish.
theorem silent_alias {X Y : Type} (f : X → Y) (op add : Y → Y → Y) (zero : Y)
    (cancel : ∀ p q, add p q = q → p = zero)
    (x y z w : X) (p : f x = f z) (q : f y = f w)
    (s : op (f x) (f y) = f y) (t : op (f z) (f w) = add (f z) (f w)) :
    f x = zero := by
  rw [← p,← q] at t
  exact cancel _ _ (t.symm.trans s)

#print axioms left
#print axioms undo
#print axioms fixed
#print axioms two_hits
#print axioms swap
#print axioms rotate
#print axioms exchange
#print axioms every_closed_test
#print axioms force_step
#print axioms injective
#print axioms rival
#print axioms bound
#print axioms lines_bound
#print axioms silent_alias
end Endure54
