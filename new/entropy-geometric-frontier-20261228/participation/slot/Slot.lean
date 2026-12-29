import Std

/-!
A product of turns acts rightmost first. Independence means uniqueness
of subset sums indexed by positions. The proof does not require that
the acting list span the space, or that the pairing be nondegenerate.
-/
set_option autoImplicit false

namespace TurnSlot
variable {V : Type}

/-- The additive laws used from a binary vector space. -/
structure Space (V : Type) where
  zero : V
  add : V → V → V
  zero_add : ∀ x, add zero x = x
  add_assoc : ∀ a b c, add (add a b) c = add a (add b c)
  add_self : ∀ x, add x x = zero
  add_zero : ∀ x, add x zero = x
  B : V → V → Bool

variable (P : Space V)

def turn (a x : V) : V := if P.B a x then P.add a x else x

def run (w : List V) (x : V) : V := w.foldr (turn P) x

def coeff : List V → V → List Bool
  | [], _ => []
  | a::r, x => P.B a (run P r x) :: coeff r x

def combination : List V → List Bool → V
  | a::r, b::d =>
    if b then P.add a (combination r d) else combination r d
  | _, _ => P.zero

def Independent (w : List V) : Prop :=
  ∀ b d : List Bool, b.length = w.length → d.length = w.length →
    combination P w b = combination P w d → b = d

def off (w : List V) : List Bool := List.replicate w.length false

theorem coeff_length (w : List V) (x : V) :
    (coeff P w x).length = w.length := by
  induction w <;> simp_all [coeff]

theorem displacement (w : List V) (x : V) :
    P.add (run P w x) x = combination P w (coeff P w x) := by
  induction w with
  | nil => exact P.add_self x
  | cons a r ih =>
    change P.add (turn P a (run P r x)) x = _
    rw [coeff,combination]
    cases e : P.B a (run P r x) <;> simp [turn,e,P.add_assoc,ih]

theorem off_zero (r : List V) :
    combination P r (off r) = P.zero := by
  induction r <;> simp_all [combination,off,List.replicate_succ]

theorem singleton (l : List V) (a : V) (r : List V) :
    combination P (l ++ a::r) (off l ++ true::off r) = a := by
  induction l with
  | nil =>
    change P.add a (combination P r (off r)) = a
    rw [off_zero,P.add_zero]
  | cons b l ih =>
    change combination P (l ++ a::r) (off l ++ true::off r) = a
    exact ih

/-- The unique one-hot command pattern whenever the displacement is a slot. -/
theorem forced (l : List V) (a : V) (r : List V) (x : V)
    (ind : Independent P (l ++ a::r))
    (h : P.add (run P (l ++ a::r) x) x = a) :
    coeff P (l ++ a::r) x = off l ++ true::off r := by
  apply ind
  · exact coeff_length P _ _
  · simp [off]
  rw [← displacement,h,singleton]

theorem silent (r : List V) (x : V) (h : coeff P r x = off r) :
    run P r x = x ∧ ∀ b ∈ r, P.B b x = false := by
  induction r with
  | nil => exact ⟨rfl,by simp⟩
  | cons a r ih =>
    change P.B a (run P r x) :: coeff P r x = false :: off r at h
    obtain ⟨ha,hr⟩ := List.cons.inj h
    obtain ⟨he,hb⟩ := ih hr
    rw [he] at ha
    constructor
    · change turn P a (run P r x) = x
      simp [turn,he,ha]
    · intro b hmem
      rcases List.mem_cons.mp hmem with h|h
      · exact h ▸ ha
      · exact hb b h

theorem expose (l : List V) (a : V) (r : List V) (x : V)
    (h : coeff P (l ++ a::r) x = off l ++ true::off r) :
    P.B a x = true ∧ ∀ b ∈ r, P.B b x = false := by
  induction l with
  | nil =>
    change P.B a (run P r x) :: coeff P r x = true :: off r at h
    obtain ⟨ha,hr⟩ := List.cons.inj h
    obtain ⟨he,hb⟩ := silent P r x hr
    rw [he] at ha
    exact ⟨ha,hb⟩
  | cons b l ih =>
    rw [List.cons_append,coeff] at h
    exact ih (List.cons.inj h).2

/-- If (I+G)x = a_j, the jth comparison is one and every
    comparison with a later actor (greater row index) vanishes. -/
theorem column (l : List V) (a : V) (r : List V) (x : V)
    (ind : Independent P (l ++ a::r))
    (h : P.add (run P (l ++ a::r) x) x = a) :
    P.B a x = true ∧ ∀ b ∈ r, P.B b x = false :=
  expose P l a r x (forced P l a r x ind h)

def UnitUpper (w : List V) (L : V → V → Bool) : Prop :=
  ∀ l a r, w = l ++ a::r → L a a = true ∧ ∀ b ∈ r, L b a = false

/-- For G the product of turns and G² + G = I, the form L(u,v) = B(u,Gv)
    is upper triangular with unit diagonal in the acting list. -/
theorem triangular (w : List V) (ind : Independent P w)
    (poly : ∀ y, P.add (run P w (run P w y)) (run P w y) = y) :
    UnitUpper w (fun u v => P.B u (run P w v)) := by
  intro l a r hw
  subst w
  exact column P l a r _ ind (poly a)

#print axioms displacement
#print axioms forced
#print axioms silent
#print axioms expose
#print axioms column
#print axioms triangular

/-- Additional standard binary-space laws for the converse. -/
structure LinearData (K : V → V) : Prop where
  comm : ∀ x y, P.add x y = P.add y x
  symm : ∀ x y, P.B x y = P.B y x
  right : ∀ a x y, P.B a (P.add x y) = (P.B a x ^^ P.B a y)
  linear : ∀ x y, K (P.add x y) = P.add (K x) (K y)
  isometry : ∀ x y, P.B (K x) (K y) = P.B x y
  poly : ∀ x, P.add (K (K x)) (K x) = x

def Spans (w : List V) : Prop :=
  ∀ C : V → Prop, C P.zero → (∀ a ∈ w, C a) →
    (∀ x y, C x → C y → C (P.add x y)) → ∀ x, C x

theorem untouched (w : List V) (x : V) (h : ∀ a ∈ w, P.B a x = false) :
    run P w x = x := by
  induction w with
  | nil => rfl
  | cons a w ih =>
    change turn P a (run P w x) = x
    rw [ih (fun b hb => h b (List.mem_cons_of_mem _ hb))]
    simp [turn,h a (List.mem_cons_self ..)]

variable {K : V → V} (D : LinearData P K)
include D

theorem square (x : V) : P.add x (K x) = K (K x) := by
  calc
    _ = P.add (P.add (K (K x)) (K x)) (K x) := by rw [D.poly]
    _ = _ := by rw [P.add_assoc,P.add_self,P.add_zero]

theorem cube (x : V) : K (K (K x)) = x := by
  rw [← square P D,D.comm,D.poly]

theorem dual (a b : V) : P.B b (K (K a)) = P.B a (K b) := by
  rw [← D.isometry b (K (K a)),cube P D,D.symm]

theorem run_add (w : List V) (x y : V) :
    run P w (P.add x y) = P.add (run P w x) (run P w y) := by
  have swap (a b c : V) : P.add a (P.add b c) = P.add b (P.add a c) := by
    rw [← P.add_assoc,D.comm a b,P.add_assoc]
  have addTurn (a p q : V) :
      turn P a (P.add p q) = P.add (turn P a p) (turn P a q) := by
    unfold turn
    rw [D.right]
    cases hp : P.B a p <;> cases hq : P.B a q <;> simp
    · exact swap _ _ _
    · exact (P.add_assoc _ _ _).symm
    · rw [P.add_assoc,← swap a p q,← P.add_assoc,P.add_self,P.zero_add]
  induction w with
  | nil => rfl
  | cons a w ih =>
    change turn P a (run P w (P.add x y)) =
      P.add (turn P a (run P w x)) (turn P a (run P w y))
    rw [ih,addTurn]

theorem generator (w : List V)
    (up : UnitUpper w (fun u v => P.B u (K v))) (a : V) (ha : a ∈ w) :
    run P w (K a) = K (K a) := by
  obtain ⟨l,r,rfl⟩ := List.append_of_mem ha
  obtain ⟨diag,tail⟩ := up l a r rfl
  have head : ∀ b ∈ l, P.B b (K (K a)) = false := by
    intro b hb
    obtain ⟨p,q,rfl⟩ := List.append_of_mem hb
    rw [dual P D]
    exact (up p b (q ++ a::r) (by simp)).2 a (by simp)
  have app (x : V) : run P (l ++ a::r) x = run P l (turn P a (run P r x)) := by
    simp [run,List.foldr_append]
  rw [app,untouched P r _ tail]
  have step : turn P a (K a) = K (K a) := by
    simp [turn,diag,square P D]
  rw [step,untouched P l _ head]

theorem factor (w : List V) (span : Spans P w)
    (up : UnitUpper w (fun u v => P.B u (K v))) : run P w = K := by
  have all : ∀ x, run P w (K x) = K (K x) := by
    apply span (fun x => run P w (K x) = K (K x))
    · have kz : K P.zero = P.zero := by
        calc
          _ = K (P.add P.zero P.zero) := by rw [P.add_self]
          _ = _ := by rw [D.linear,P.add_self]
      have rz : run P w P.zero = P.zero := by
        calc
          _ = run P w (P.add P.zero P.zero) := by rw [P.add_self]
          _ = _ := by rw [run_add P D,P.add_self]
      rw [kz,kz,rz]
    · exact generator P D w up
    · intro x y hx hy
      rw [D.linear,D.linear,run_add P D,hx,hy]
  funext x
  simpa only [cube P D] using all (K (K x))

theorem factor_iff (w : List V) (ind : Independent P w) (span : Spans P w) :
    run P w = K ↔ UnitUpper w (fun u v => P.B u (K v)) := by
  constructor
  · intro eq
    subst K
    exact triangular P w ind D.poly
  · exact factor P D w span

#print axioms run_add
#print axioms generator
#print axioms factor
#print axioms factor_iff

end TurnSlot
