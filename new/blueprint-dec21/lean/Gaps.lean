import Init

/- The same latent length may be tested at many absolute origins.
   "Stable" means that no declared threshold separates the two lengths. -/
namespace Blueprint.Gaps

def toggled (j x l : Nat) : Bool := decide (l ≤ x ∧ x < l+j)
def mask (j x : Nat) (origins : List Nat) : Bool :=
  (origins.map (toggled j x)).foldr Bool.xor false
def Stable (sites : List Nat) (uses : List (List Nat)) (a b : Nat) : Prop :=
  ∀ x ∈ sites, ∀ origins ∈ uses, ∀ l ∈ origins, l ≤ x →
    (x-l+1 ≤ a ↔ x-l+1 ≤ b)

theorem thresholds {x l a b : Nat} (h : l ≤ x → (x-l+1 ≤ a ↔ x-l+1 ≤ b)) :
    toggled a x l = toggled b x l := by
  unfold toggled
  have : (l ≤ x ∧ x < l+a) ↔ (l ≤ x ∧ x < l+b) := by omega
  simp only [propext this]

theorem shared {sites : List Nat} {uses : List (List Nat)} {a b x : Nat}
    {origins : List Nat} (h : Stable sites uses a b)
    (hx : x ∈ sites) (ho : origins ∈ uses) : mask a x origins = mask b x origins := by
  have he : origins.map (toggled a x) = origins.map (toggled b x) := by
    apply List.map_congr_left
    intro l hl
    exact thresholds (h x hx origins ho l hl)
  unfold mask
  rw [he]

/-- Each step emits one observed bit and keeps its new value for the next step. -/
def traceAt (j x : Nat) (initial : Bool) : List (List Nat) → List Bool
  | [] => []
  | u :: us =>
    let now := initial ^^ mask j x u
    now :: traceAt j x now us

theorem replay {sites : List Nat} {uses : List (List Nat)} {a b x : Nat}
    (h : Stable sites uses a b) (hx : x ∈ sites) (moves : List (List Nat))
    (allowed : ∀ u ∈ moves, u ∈ uses) (initial : Bool) :
    traceAt a x initial moves = traceAt b x initial moves := by
  induction moves generalizing initial with
  | nil => rfl
  | cons u us ih =>
    have hu := shared h hx (allowed u (by simp))
    have ht : ∀ v ∈ us, v ∈ uses := fun v hv => allowed v (by simp [hv])
    simp only [traceAt, hu, ih ht]

/-- Filters may test any of the declared intermediate readings. -/
theorem filters {sites : List Nat} {uses : List (List Nat)} {a b : Nat}
    (h : Stable sites uses a b) (moves : List (List Nat))
    (allowed : ∀ u ∈ moves, u ∈ uses) (initial : Nat → Bool)
    (test : List (List Bool) → Bool) :
    test (sites.map fun x => traceAt a x (initial x) moves) =
    test (sites.map fun x => traceAt b x (initial x) moves) := by
  apply congrArg test
  apply List.map_congr_left
  intro x hx
  exact replay h hx moves allowed (initial x)

/-- Each new stop contributes one witness per old witness, with its own weight.
    When future answers agree inside a gap the two coefficients suffice. -/
theorem grouped (stops : List Nat) (w : Nat → Nat) (oldCount oldMass : Nat) :
    ((stops.map fun _ => oldCount).sum, (stops.map fun j => oldMass * w j).sum) =
    (oldCount * stops.length, oldMass * (stops.map w).sum) := by
  induction stops with
  | nil => simp
  | cons j js ih =>
    have hh := Prod.mk.inj ih
    simp only [List.map_cons, List.sum_cons, List.length_cons, hh.1, hh.2,
      Nat.mul_succ, Nat.mul_add]
    rw [Nat.add_comm oldCount]

#print axioms thresholds
#print axioms shared
#print axioms replay
#print axioms filters
#print axioms grouped
end Blueprint.Gaps
