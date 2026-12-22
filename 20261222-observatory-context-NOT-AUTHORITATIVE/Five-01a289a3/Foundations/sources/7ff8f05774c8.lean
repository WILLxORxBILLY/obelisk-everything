import JunctionActual

/-!
Equivariant line lifts for a free central involution on homogeneous rows.
The face still counts eighths. The line is expressed in sixteenths so the
central return can be halved. Split a regular two-sheet fibre by actual
inclusions and projections after factoring out the common scalar phase.
-/
namespace Junction
set_option maxHeartbeats 4000000
variable {X : Type}

def diff (F H : Face X) : Face X := fun a b c => H a b c - F a b c
def invariant (D : Face X) (z : X → X) := ∀ a b c, D (z a) (z b) (z c) = D a b c
def charge (D : Face X) (z : X → X) (o : X) := D (z o) o (z o) + D (z o) (z o) (z o)
def adjust (D : Face X) (z : X → X) (flag : X → Bool) (o x : X) :=
  if flag x then charge D z o - 2 * D (z o) o (z x) else 0
def liftLine (D : Face X) (z : X → X) (flag : X → Bool) (o : X) : Line X := fun x y =>
  2 * D o x y + adjust D z flag o y - adjust D z flag o x

variable {D : Face X} {z : X → X} {flag : X → Bool}

theorem centralAdjust (cl : ∀ a b c d, df D a b c d % 8 = 0) (iv : invariant D z)
    (sq : ∀ x, z (z x) = x) (flip : ∀ x, flag (z x) = !(flag x)) (o x : X) :
    (adjust D z flag o (z x) - adjust D z flag o x - charge D z o +
      2 * D (z o) o x) % 16 = 0 := by
  have h := cl (z o) o (z o) x
  have k := cl (z o) (z o) (z o) x
  have e : D (z o) o (z x) = D o (z o) x := by simpa only [sq] using iv o (z o) x
  unfold df at h k
  unfold adjust
  rw [flip,sq,e]
  unfold charge
  cases flag x <;> simp <;> omega

theorem lineDescent (cl : ∀ a b c d, df D a b c d % 8 = 0) (iv : invariant D z)
    (sq : ∀ x, z (z x) = x) (flip : ∀ x, flag (z x) = !(flag x)) (o : X) :
    let p := liftLine D z flag o
    (∀ a b c, (p b c - p a c + p a b - 2 * D a b c) % 16 = 0) ∧
    ∀ a b, (p (z a) (z b) - p a b) % 16 = 0 := by
  constructor
  · intro a b c
    have h := cl o a b c
    unfold df at h
    dsimp only [liftLine]
    omega
  · intro a b
    have h := cl (z o) o a b
    have x := centralAdjust cl iv sq flip o a
    have y := centralAdjust cl iv sq flip o b
    have e : D o (z a) (z b) = D (z o) a b := by simpa only [sq] using iv (z o) a b
    unfold df at h
    dsimp only [liftLine]
    rw [e]
    omega

theorem linePossible {F H : Face X} (same : ∀ a b c d,
    (df H a b c d - df F a b c d) % 8 = 0) (iv : invariant (diff F H) z)
    (sq : ∀ x, z (z x) = x) (flip : ∀ x, flag (z x) = !(flag x)) (o : X) :
    ∃ p : Line X, (∀ a b c, (p b c - p a c + p a b - 2 * (H a b c - F a b c)) % 16 = 0) ∧
    ∀ a b, (p (z a) (z b) - p a b) % 16 = 0 := by
  have cl : ∀ a b c d, df (diff F H) a b c d % 8 = 0 := by
    intro a b c d
    have h := same a b c d
    simp only [df,diff] at *
    omega
  exact ⟨_,lineDescent cl iv sq flip o⟩

/-- The two points of the regular object over a coset have coordinates
s and s+2. A translation permutes these by the binary carry. -/
def sheet (s u : Fin 2) : Fin 4 := Fin.ofNat 4 (s.val + 2*u.val)
def swap (s : Fin 2) (g : Fin 4) := (s.val + g.val) % 4 ≥ 2
instance (s : Fin 2) (g : Fin 4) : Decidable (swap s g) := by unfold swap; infer_instance

theorem sheets : ∀ s u g, sheet s u + g =
    sheet (MixedOutput.move s g) (if swap s g then u+1 else u) := by decide

def extra (s : Fin 2) (g : Fin 4) : Int := if swap s g then 4 else 0

theorem second : (∀ s g h,
    (extra s h + extra (MixedOutput.move s h) g - extra s (g+h)) % 8 = 0) ∧
    (∀ s, extra s 2 = 4) ∧ (∀ s, extra s 2 + extra (s+1) 2 = 8) := by decide

abbrev V := Rat × Rat
def inc (minus : Bool) (a : Rat) : V := if minus then (a,-a) else (a,a)
def proj (minus : Bool) (v : V) : Rat :=
  if minus then (v.1-v.2)/2 else (v.1+v.2)/2
def action (s : Fin 2) (g : Fin 4) (x : V) := if swap s g then (x.2,x.1) else x

theorem retract (a b : Bool) (x : Rat) : proj a (inc b x) = if a = b then x else 0 := by
  cases a <;> cases b <;> simp [proj,inc] <;> grind

theorem resolve (x : V) :
    let u := inc false (proj false x)
    let v := inc true (proj true x)
    (u.1+v.1,u.2+v.2) = x := by
  rcases x with ⟨a,b⟩
  simp [inc,proj]
  grind

theorem splitNatural (s : Fin 2) (g : Fin 4) (b : Bool) (x : Rat) (v : V) :
    action s g (inc b x) = inc b (if b ∧ swap s g then -x else x) ∧
    proj b (action s g v) = (if b ∧ swap s g then -proj b v else proj b v) := by
  cases b <;> by_cases h : swap s g <;> simp [inc,proj,action,h] <;> grind

end Junction
#print axioms Junction.centralAdjust
#print axioms Junction.lineDescent
#print axioms Junction.linePossible
#print axioms Junction.sheets
#print axioms Junction.second
#print axioms Junction.retract
#print axioms Junction.resolve
#print axioms Junction.splitNatural
