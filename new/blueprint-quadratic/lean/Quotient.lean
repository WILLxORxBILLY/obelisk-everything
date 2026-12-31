import Init
/- The sum is over a private finite frame. The off-diagonal observations
   supplied in the uniqueness theorem contain no index into that frame. -/
namespace Blueprint18
set_option autoImplicit false

variable {V I : Type}

def tally (vs : List I) (f : I → Bool) : Bool :=
  vs.foldr (fun i acc => f i ^^ acc) false

theorem tally_xor (vs : List I) (f g : I → Bool) :
    tally vs (fun i => f i ^^ g i) = (tally vs f ^^ tally vs g) := by
  induction vs with
  | nil => rfl
  | cons i is ih =>
    unfold tally at *
    simp only [List.foldr_cons,ih]
    exact (by decide : ∀ a b c d : Bool, ((a ^^ b) ^^ (c ^^ d)) =
      ((a ^^ c) ^^ (b ^^ d))) _ _ _ _

variable {plus : V → V → V} {metric : V → V → Bool} {c : V}

/-- Sufficient consequences of an orthonormal frame on a cell.
    atBit is a mathematical coordinate, never a supplied probe. -/
structure Chart (I : Type) (plus : V → V → V) (metric : V → V → Bool) (c : V) where
  members : List I
  atBit : I → V → Bool
  linear : ∀ i y z, atBit i (plus y z) = (atBit i y ^^ atBit i z)
  unit : ∀ i, atBit i c = true
  gram : ∀ y z, tally members (fun i => atBit i y && atBit i z) = metric y z

def cubic (F : Chart I plus metric c) (x y z : V) :=
  tally F.members (fun i => F.atBit i x && F.atBit i y && F.atBit i z)

theorem diagonal (F : Chart I plus metric c) (x y : V) :
    cubic F x y y = metric x y := by
  unfold cubic
  rw [← F.gram x y]
  simp only [show ∀ a b : Bool, (a && b && b) = (a && b) by decide]

theorem repetition (F : Chart I plus metric c) (x z : V) :
    cubic F x x z = metric x z := by
  unfold cubic
  rw [← F.gram x z]
  simp only [show ∀ a b : Bool, (a && a && b) = (a && b) by decide]

theorem characteristic (F : Chart I plus metric c) (x z : V) :
    cubic F x c z = metric x z := by
  unfold cubic
  rw [← F.gram x z]
  simp [F.unit]

theorem exchange (F : Chart I plus metric c) (x y z : V) :
    cubic F x y z = cubic F x z y := by
  unfold cubic
  congr 1
  funext i
  exact (by decide : ∀ a b d : Bool, (a && b && d) = (a && d && b)) _ _ _

theorem distribute (F : Chart I plus metric c) (x y z w : V) :
    cubic F x (plus y z) w = (cubic F x y w ^^ cubic F x z w) := by
  unfold cubic
  simp only [F.linear,show ∀ a b d e : Bool,
    (a && (b ^^ d) && e) = ((a && b && e) ^^ (a && d && e)) by decide,tally_xor]

variable {J : Type} (F : Chart I plus metric c) (G : Chart J plus metric c)
def delta (x y z : V) := cubic F x y z ^^ cubic G x y z

theorem alternating (x y : V) : delta F G x y y = false := by
  simp [delta,diagonal]

theorem bothRadicals (x z : V) :
    delta F G x x z = false ∧ delta F G x c z = false := by
  simp [delta,repetition,characteristic]

theorem swap (x y z : V) : delta F G x y z = delta F G x z y := by
  unfold delta
  rw [exchange F x y z, exchange G x y z]

theorem additive (x y z w : V) :
    delta F G x (plus y z) w = (delta F G x y w ^^ delta F G x z w) := by
  unfold delta
  rw [distribute,distribute]
  exact (by decide : ∀ a b d e : Bool, ((a ^^ b) ^^ (d ^^ e)) =
    ((a ^^ d) ^^ (b ^^ e))) _ _ _ _

/-- No independent cell coordinates are assumed by the decoder except for
    its chosen spanning set. The two extra directions are x and c. -/
inductive Span (plus : V → V → V) (x c : V) (b : Nat → V) (m : Nat) : V → Prop
  | first : Span plus x c b m x
  | second : Span plus x c b m c
  | axis (i : Nat) (hi : i < m) : Span plus x c b m (b i)
  | sum {u v : V} : Span plus x c b m u → Span plus x c b m v →
      Span plus x c b m (plus u v)

theorem quotientComplete (x : V) (b : Nat → V) (m : Nat)
    (obs : ∀ i j, i < j → j < m → cubic F x (b i) (b j) = cubic G x (b i) (b j))
    (y z : V) (hy : Span plus x c b m y) (hz : Span plus x c b m z) :
    cubic F x y z = cubic G x y z := by
  have axisZero (i : Nat) (hi : i < m) (v : V) (hv : Span plus x c b m v) :
      delta F G x v (b i) = false := by
    induction hv with
    | first => exact (bothRadicals F G x _).1
    | second => exact (bothRadicals F G x _).2
    | axis j hj =>
      by_cases h : j < i
      · simp [delta,obs j i h hi]
      by_cases h' : i < j
      · rw [swap]
        simp [delta,obs i j h' hj]
      have eq : i = j := by omega
      rw [eq]
      exact alternating F G x _
    | sum _ _ hu hv => rw [additive,hu,hv]; rfl
  have zero : delta F G x y z = false := by
    induction hy with
    | first => exact (bothRadicals F G x _).1
    | second => exact (bothRadicals F G x _).2
    | axis i hi =>
      rw [swap]
      exact axisZero i hi z hz
    | sum _ _ hu hv => rw [additive,hu,hv]; rfl
  exact (by decide : ∀ a b : Bool, (a ^^ b) = false → a = b) _ _ zero

/-- Explicit ordered query schedule for one contraction. -/
def pairs : Nat → List (Nat × Nat)
  | 0 => []
  | m+1 => pairs m ++ (List.range m).map (fun i => (i,m))

theorem covers (m i j : Nat) : (i,j) ∈ pairs m ↔ i < j ∧ j < m := by
  induction m with
  | zero => simp [pairs]
  | succ m ih =>
    simp only [pairs,List.mem_append,ih,List.mem_map,Prod.mk.injEq,List.mem_range]
    constructor
    · rintro (h | ⟨k,hk,rfl,rfl⟩) <;> omega
    · intro h
      by_cases eq : j = m
      · exact Or.inr ⟨i,by omega,rfl,eq.symm⟩
      · left; omega

theorem pairCount (m : Nat) : 2 * (pairs m).length + m = m * m := by
  induction m with
  | zero => rfl
  | succ m ih =>
    simp only [pairs,List.length_append,List.length_map,List.length_range,
      Nat.mul_succ,Nat.succ_mul]
    omega

#print axioms diagonal
#print axioms repetition
#print axioms characteristic
#print axioms alternating
#print axioms bothRadicals
#print axioms additive
#print axioms quotientComplete
#print axioms covers
#print axioms pairCount
end Blueprint18
