import Mathlib.Tactic

/-!
The first coordinate x denotes a real occurrence or a whole real history.
The second y supplies the observable transcript. Which (x,y) can coexist is
part of the contract. The diagonal is an explicit hypothesis where used.
All decoders here are mathematical functions, with no asserted enactment.
-/
namespace Binding53
variable {X Y V T R K S : Type*}

/-- Exact determination on a possibly partial physical relation. -/
def Exact (E : X → Y → Prop) (f : Y → V) (t : X → T) : Prop :=
  ∃ d : V → T, ∀ x y, E x y → d (f y) = t x

/-- Empty observation fibres are immaterial; the inhabitant extends the decoder. -/
theorem fibres [Nonempty T] (E : X → Y → Prop) (f : Y → V) (t : X → T) :
    Exact E f t ↔ ∀ x y u v, E x y → E u v → f y = f v → t x = t u := by
  classical
  constructor
  · rintro ⟨d,hd⟩ x y u v ex eu eq
    exact (hd x y ex).symm.trans ((congrArg d eq).trans (hd u v eu))
  · intro h
    let holds (z : V) (x : X) := ∃ y, E x y ∧ f y = z
    let d (z : V) :=
      if hz : ∃ x, holds z x then t hz.choose else Classical.arbitrary T
    refine ⟨d, fun x y e => ?_⟩
    have hz : ∃ u, holds (f y) u := ⟨x, y, e, rfl⟩
    obtain ⟨v, ev, eq⟩ := hz.choose_spec
    dsimp [d]
    rw [dite_eq_left hz]
    exact h _ v x y ev e eq

/-- Under diagonal legality, a decoder must be correct when honestly bound
    and the target must be invariant under every admitted reassignment. -/
theorem split (E : X → X → Prop) (honest : ∀ x, E x x) (f : X → V) (t : X → T) :
    Exact E f t ↔
    (∃ d : V → T, ∀ x, d (f x) = t x) ∧ (∀ x y, E x y → t x = t y) := by
  constructor
  · rintro ⟨d,h⟩
    exact ⟨⟨d,fun x => h x x (honest x)⟩,
      fun x y e => (h x y e).symm.trans (h y y (honest y))⟩
  · rintro ⟨⟨d,h⟩,a⟩
    exact ⟨d, fun x y e => (h y).trans (a x y e).symm⟩

/-- Even a complete shadow trace cannot certify a varying target if a
    single common shadow is compatible with all real histories. -/
theorem commonShadow [Nonempty T] (E : X → Y → Prop) (z : Y) (allowed : ∀ x, E x z)
    (f : Y → V) (t : X → T) :
    Exact E f t ↔ ∀ x u, t x = t u := by
  rw [fibres]
  exact ⟨fun h x u => h x z u z (allowed x) (allowed u) rfl,
    fun h x _ u _ _ _ _ => h x u⟩

/-- A true supplemental observation r is needed exactly across those pairs
    of conflicting real rows with a common possible presented reading. -/
theorem supplement [Nonempty T] (E : X → Y → Prop) (f : Y → V) (t : X → T)
    (r : X → R) :
    (∃ d : V × R → T, ∀ x y, E x y → d (f y, r x) = t x) ↔
    ∀ x y u v, E x y → E u v → f y = f v → t x ≠ t u → r x ≠ r u := by
  let P (x : X) (p : Y × X) := E x p.1 ∧ x = p.2
  let g (p : Y × X) := (f p.1, r p.2)
  constructor
  · rintro ⟨d,h⟩ x y u v e e' eq bad hr
    apply bad
    rw [← h x y e, ← h u v e', eq, hr]
  · intro h
    have ex : Exact P g t := by
      apply (fibres P g t).mpr
      rintro x ⟨y,a⟩ u ⟨v,b⟩ ⟨e,rfl⟩ ⟨e',rfl⟩ eq
      by_contra bad
      exact h _ y _ v e e' (congrArg Prod.fst eq) bad (congrArg Prod.snd eq)
    obtain ⟨d,hd⟩ := ex
    exact ⟨d, fun x y e => hd x (y,x) ⟨e,rfl⟩⟩

/-- Actual target values attained under one shared context. -/
def Values (k : X → K) (t : X → T) (c : K) :=
  {v : T // ∃ x, k x = c ∧ t x = v}

/-- If the shared context is readable but all reassignments within context
    are allowed, any true supplement needs room for every distinct target in
    a context. This also suffices, reusing the alphabet across contexts. -/
theorem capacity [Nonempty T] (k : X → K) (f : X → V) (t : X → T)
    (readable : ∀ x y, f x = f y → k x = k y) (R : Type*) :
    (∃ r : X → R, ∃ d : V × R → T, ∀ x y, k x = k y → d (f y, r x) = t x) ↔
      ∀ c, Nonempty (Values k t c ↪ R) := by
  classical
  constructor
  · rintro ⟨r,d,h⟩ c
    let rep (a : Values k t c) := a.property.choose
    have witness (a : Values k t c) : k (rep a) = c ∧ t (rep a) = a.val :=
      a.property.choose_spec
    refine ⟨⟨r ∘ rep, fun a b eq => Subtype.ext ?_⟩⟩
    change r (rep a) = r (rep b) at eq
    have same := (witness a).1.trans (witness b).1.symm
    rw [← (witness a).2, ← (witness b).2,
      ← h (rep a) (rep b) same, ← h (rep b) (rep b) rfl, eq]
  · intro h
    let enc (c : K) := Classical.choice (h c)
    let code (x : X) (c : K) (eq : k x = c) : Values k t c := ⟨t x, x, eq, rfl⟩
    let r (x : X) := enc (k x) (code x (k x) rfl)
    refine ⟨r,(supplement (fun a b => k a = k b) f t r).mpr ?_⟩
    intro x y u v ex eu eq bad same
    have key : k x = k u := ex.trans ((readable y v eq).trans eu.symm)
    have recode (c : K) (hc : k x = c) : r x = enc c (code x c hc) := by
      subst c
      rfl
    rw [recode _ key] at same
    exact bad (congrArg Subtype.val ((enc (k u)).injective same))

/-- Natural-number version for finite target fibres and finite receipt alphabet. -/
theorem capacityFinite [Nonempty T] (k : X → K) (f : X → V) (t : X → T)
    (readable : ∀ x y, f x = f y → k x = k y)
    (R : Type*) [Finite R] [∀ c, Finite (Values k t c)] :
    (∃ r : X → R, ∃ d : V × R → T, ∀ x y, k x = k y → d (f y, r x) = t x) ↔
      ∀ c, Nat.card (Values k t c) ≤ Nat.card R := by
  classical
  rw [capacity k f t readable R]
  apply forall_congr'
  intro c
  let := Fintype.ofFinite R
  let := Fintype.ofFinite (Values k t c)
  rw [Nat.card_eq_fintype_card, Nat.card_eq_fintype_card]
  exact Function.Embedding.nonempty_iff_card_le

/- A guarded change of the very state that determines availability. No
   unobserved copy, other consumer, restoring operation or progress premise
   is inferred. The following model counts the actual enabled changes. -/
def step (ready : S → Bool) (move : S → S) (s : S) :=
  if ready s then move s else s

def uses (ready : S → Bool) (move : S → S) : ℕ → S → ℕ
  | 0, _ => 0
  | n+1, s => (if ready s then 1 else 0) + uses ready move n (step ready move s)

/-- One initially ready presentation may be served once and only once
    under every positive number of identical attempts, exactly when the
    same act closes readiness. Zero attempts are not a positive number. -/
theorem singleUse (ready : S → Bool) (move : S → S) :
    (∀ n s, uses ready move (n+1) s = if ready s then 1 else 0) ↔
      ∀ s, ready s = true → ready (move s) = false := by
  constructor
  · intro h s hs
    have q := h 1 s
    cases ht : ready (move s) <;> simp [uses,step,hs,ht] at q ⊢
  · intro close n
    induction n with
    | zero => intro s; simp [uses]
    | succ n ih =>
      intro s
      rw [uses, ih]
      cases hs : ready s with
      | false => simp [step,hs]
      | true => simp [step,hs,close s hs]

/-- A nontrivial guarded change which closes readiness cannot itself be an
    injective map on the same closed carrier. Keeping a receipt elsewhere
    changes the carrier. -/
theorem guardedNoninjective (ready : S → Bool) (move : S → S)
    (close : ∀ s, ready s = true → ready (move s) = false)
    (s : S) (hs : ready s = true) : ¬ Function.Injective (step ready move) := by
  intro inj
  have eq : s = move s := inj (by simp [step,hs,close s hs])
  have bad := close s hs
  rw [← eq, hs] at bad
  contradiction

end Binding53
#print axioms Binding53.fibres
#print axioms Binding53.split
#print axioms Binding53.commonShadow
#print axioms Binding53.supplement
#print axioms Binding53.capacity
#print axioms Binding53.capacityFinite
#print axioms Binding53.singleUse
#print axioms Binding53.guardedNoninjective

namespace Binding53
variable {S I : Type*} [Add S]

/-- The F18 total turn, written with a Boolean comparison and additive otherness. -/
def turn (B : S → S → Bool) (a s : S) := if B a s then s + a else s

/-- An actor's own comparison cannot retire its target. -/
theorem hitStays (B : S → S → Bool)
    (lin : ∀ p x y, B p (x+y) = Bool.xor (B p x) (B p y))
    (a : S) (alt : B a a = false) (s : S) :
    B a (turn B a s) = B a s := by
  cases h : B a s <;> simp [turn, h, lin, alt]

/-- A sharp guard criterion. The supplied stable probes test the same mutable
    recipient at every attempt. The guard may be calibrated to one prepared hit.
    The conclusion is uniform over starts for this guard, with no reset operation. -/
theorem probeIff (B : S → S → Bool)
    (lin : ∀ p x y, B p (x+y) = Bool.xor (B p x) (B p y))
    (a : S) (alt : B a a = false) (p : I → S) (s : S) (hs : B a s = true) :
    let guard (g : (I → Bool) → Bool) (x : S) := B a x && g (fun i => B (p i) x)
    (∃ g, guard g s = true ∧ ∀ n x,
      uses (guard g) (turn B a) (n+1) x = if guard g x then 1 else 0) ↔
      ∃ i, B (p i) a = true := by
  intro guard
  constructor
  · rintro ⟨g, openAt, once⟩
    by_contra no
    have same : (fun i => B (p i) (turn B a s)) = (fun i => B (p i) s) := by
      funext i
      have silent : B (p i) a = false := by
        cases eq : B (p i) a with
        | false => rfl
        | true => exact (no ⟨i, eq⟩).elim
      simp [turn, hs, lin, silent]
    have bad := (singleUse _ _).mp once s openAt
    have eq : guard g (turn B a s) = guard g s := by
      unfold guard
      rw [hitStays B lin a alt s, same]
    rw [eq, openAt] at bad
    contradiction
  · rintro ⟨i, detect⟩
    let g (v : I → Bool) := v i == B (p i) s
    refine ⟨g, by simp [guard, g, hs], (singleUse _ _).mpr ?_⟩
    intro x h
    obtain ⟨hx, matchAt⟩ := Bool.and_eq_true_iff.mp h
    have eq : B (p i) x = B (p i) s := by simpa [g] using matchAt
    cases bit : B (p i) s <;> simp [guard, g, turn, lin, hx, detect, eq, bit, alt]
end Binding53

#print axioms Binding53.hitStays
#print axioms Binding53.probeIff
