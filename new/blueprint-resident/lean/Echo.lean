import Init

/- F18 in comparison (row) coordinates. No extra gate for a resident lookup. -/
namespace Resident
set_option autoImplicit false

variable {V : Type}
abbrev Profile (V : Type) := V → Bool

/-- A row m represents z ↦ B(z,y). F18 acting by v adds B(v,y)B(z,v). -/
def turn (B : V → V → Bool) (v : V) (m : Profile V) : Profile V :=
  fun z => m z ^^ (m v && B z v)

def echo (B : V → V → Bool) (v x : V) (m : Profile V) :=
  turn B v (turn B x (turn B v m))

theorem involutive (B : V → V → Bool) (alt : ∀ u, B u u = false)
    (v : V) (m : Profile V) : turn B v (turn B v m) = m := by
  funext z
  simp [turn,alt]

theorem restored (B : V → V → Bool) (alt : ∀ u, B u u = false)
    (v x : V) (m : Profile V) : echo B v x (echo B v x m) = m := by
  simp only [echo,involutive B alt]

def mid (a b c : Bool) := c ^^ (a && b)
def last (a b c : Bool) := b ^^ (a && mid a b c)
def hits (a b c : Bool) := (b, mid a b c, last a b c)

theorem hit_formula (B : V → V → Bool) (alt : ∀ u, B u u = false)
    (sym : ∀ i j, B i j = B j i) (v x : V) (m : Profile V) :
    (m v,turn B v m x,turn B x (turn B v m) v) = hits (B v x) (m v) (m x) := by
  simp only [turn,alt,hits,mid,last,sym x v]
  generalize B v x = a
  cases a <;> simp

private theorem localCorrection : ∀ a b c s u : Bool,
    ((b && u) ^^ (mid a b c && s) ^^ (last a b c && u)) =
      ((c && s) ^^ (a && b && s) ^^ (c && a && u) ^^ (a && b && u)) := by decide

/-- The fourth term is the measured meet. The first three sum to the known
    parity, B(Lx,y)x and B(x,y)Lx corrections at a public reader z. -/
theorem echo_delta (B : V → V → Bool) (alt : ∀ u, B u u = false)
    (sym : ∀ i j, B i j = B j i) (v x : V) (m : Profile V) (z : V) :
    (echo B v x m z ^^ m z) =
    ((m x && B z x) ^^ (B v x && m v && B z x) ^^
      (m x && B v x && B z v) ^^ (B v x && m v && B z v)) := by
  rw [← localCorrection]
  have h := hit_formula B alt sym v x m
  have h₁ := congrArg (fun t => t.2.1) h
  have h₂ := congrArg (fun t => t.2.2) h
  change turn B v m x = mid _ _ _ at h₁
  change turn B x (turn B v m) v = last _ _ _ at h₂
  change (((m z ^^ (m v && B z v)) ^^ (turn B v m x && B z x)) ^^
    (turn B x (turn B v m) v && B z v) ^^ m z) = _
  rw [h₁,h₂]
  exact (by decide : ∀ a b c d : Bool, (a ^^ b ^^ c ^^ d ^^ a) = (b ^^ c ^^ d)) _ _ _ _

/-- Parity of a bank, including the empty bank. -/
def parity (vs : List V) (f : V → Bool) : Bool :=
  vs.foldr (fun v acc => f v ^^ acc) false

theorem parity_add (vs : List V) (f g : V → Bool) :
    parity vs (fun i => f i ^^ g i) = (parity vs f ^^ parity vs g) := by
  induction vs with
  | nil => rfl
  | cons v vs ih =>
    unfold parity at *
    simp only [List.foldr_cons, ih]
    exact (by decide : ∀ a b c d : Bool,
      ((a ^^ b) ^^ (c ^^ d)) = ((a ^^ c) ^^ (b ^^ d))) _ _ _ _

theorem parity_gate (vs : List V) (f : V → Bool) (k : Bool) :
    parity vs (fun i => f i && k) = (parity vs f && k) := by
  cases k
  · induction vs with
    | nil => rfl
    | cons v vs ih =>
      simp [parity] at ih ⊢
      exact ih
  · simp

def joinDelta (B : V → V → Bool) (vs : List V) (x : V) (m : Profile V) (z : V) :=
  parity vs (fun i => echo B i x m z ^^ m z)
def measured (B : V → V → Bool) (vs : List V) (x : V) (m : Profile V) (z : V) :=
  parity vs (fun i => B i x && m i && B z i)

theorem aggregate (B : V → V → Bool) (alt : ∀ u, B u u = false)
    (sym : ∀ i j, B i j = B j i) (vs : List V) (x : V) (m : Profile V) (z : V) :
    joinDelta B vs x m z =
     ((parity vs (fun _ => m x) && B z x) ^^
      (parity vs (fun i => B i x && m i) && B z x) ^^
      (parity vs (fun i => B i x && B z i) && m x) ^^ measured B vs x m z) := by
  unfold joinDelta measured
  have h : ∀ a b c : Bool, (a && b && c) = (b && c && a) := by decide
  simp only [echo_delta B alt sym,parity_add]
  simp only [← parity_gate]
  simp only [h (m x)]

#print axioms involutive
#print axioms restored
#print axioms hit_formula
#print axioms echo_delta
#print axioms aggregate
end Resident
