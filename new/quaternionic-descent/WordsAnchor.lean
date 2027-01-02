import Std

/-! Acquisition semantics. All table computations (including least-index
    computations) are allowed in the controller. Only the actual row's live
    observation and transition can supply information on its identity. -/
namespace WordsAnchor

structure Device (X A O : Type) where
  observe : X → O
  step : X → A → X

-- Arbitrary deterministic or pre-seeded interactive policy. A refusal
-- can be reported in the next observation. Trace includes initial readout.
def trace {X A O : Type} (d : Device X A O) (policy : List O → A) :
    Nat → X → List O → List O
  | 0, x, h => d.observe x :: h
  | n+1, x, h =>
    let h' := d.observe x :: h
    trace d policy n (d.step x (policy h')) h'

variable {X A O : Type}

theorem noncreation (d : Device X A O) (R : X → X → Prop)
    (same : ∀ x y, R x y → d.observe x = d.observe y)
    (closed : ∀ x y, R x y → ∀ a, R (d.step x a) (d.step y a))
    (policy : List O → A) (n : Nat) (h : List O) (x y : X) (hxy : R x y) :
    trace d policy n x h = trace d policy n y h := by
  induction n generalizing x y h with
  | zero => simp only [trace, same x y hxy]
  | succ n ih =>
    simp only [trace, same x y hxy]
    apply ih
    exact closed x y hxy _

def lift (d : Device X A O) (tag : X → Bool → A → Bool) :
    Device (X × Bool) A O where
  observe s := d.observe s.1
  step s a := (d.step s.1 a, tag s.1 s.2 a)

theorem no_tail_decoder (d : Device X A O) (tag : X → Bool → A → Bool)
    (policy : List O → A) (x : X) (decode : (Nat → List O) → Bool) :
    ¬ ∀ b, decode (fun n => trace (lift d tag) policy n (x,b) []) = b := by
  intro h
  have e : (fun n => trace (lift d tag) policy n (x,false) []) =
           (fun n => trace (lift d tag) policy n (x,true) []) := by
    funext n
    apply noncreation _ (fun a b => a.1 = b.1) _ _ _ _ _ _ _ rfl
    · exact fun a b e => congrArg d.observe e
    · exact fun a b e u => congrArg (fun z => d.step z u) e
  have f := h false
  rw [e, h true] at f
  contradiction

-- Reachable distinguishing points exactly characterize a stationary
-- binary exposure, with known visible label and unmodified owner.
def path (step : X → A → X) (x : X) (w : List A) := w.foldl step x

theorem reach_iff (step : X → A → X) (tap : X → Bool → Bool) (x : X) :
    (∃ w, ∃ f : Bool → Bool, ∀ b, f (tap (path step x w) b) = b) ↔
    (∃ w, tap (path step x w) false ≠ tap (path step x w) true) := by
  constructor
  · rintro ⟨w,f,h⟩
    refine ⟨w, fun e => ?_⟩
    have a := h false
    rw [e, h true] at a
    contradiction
  · rintro ⟨w,h⟩
    refine ⟨w,fun y => decide (y = tap (path step x w) true),?_⟩
    intro b
    cases b <;> simp [h]

-- Singletons and directed pairs. x is the unique address bringing the
-- unknown signed command to the identity. P is right multiplication by a.
def hit (P : X → X) (x : X) (b : Bool) (u : X) : Prop :=
  u = x ∨ (b = true ∧ u = P x)

theorem three_separate (P : X → X) (order : ∀ x, P (P x) ≠ x)
    (x y : X) (b c : Bool) (eq : ∀ u, hit P x b u ↔ hit P y c u) :
    x = y ∧ b = c := by
  have nod : ∀ u, P u ≠ u := by
    intro u h
    exact order u (by rw [h,h])
  have ex := (eq x).mp (Or.inl rfl)
  have ey := (eq y).mpr (Or.inl rfl)
  have z : x = y := by
    rcases ex with z | ⟨_,z⟩
    · exact z
    rcases ey with e | ⟨_,e⟩
    · exact e.symm
    exact False.elim (order x (by calc
      P (P x) = P y := congrArg P e.symm
      _ = x := z.symm))
  subst y
  have h := eq (P x)
  simp only [hit, nod x] at h
  cases b <;> cases c <;> simp_all

theorem split_collision (P : X → X) (x : X) (e : P (P x) = x) (u : X) :
    hit P x true u ↔ hit P (P x) true u := by
  simp [hit,e,or_comm]

-- No fixed deletion is safe, even if only the owner is wanted.
theorem deletion (P : X → X) (x u : X) (e : u ≠ P x) :
    hit P x true u ↔ hit P x false u := by simp [hit,e]

#print axioms noncreation
#print axioms no_tail_decoder
#print axioms reach_iff
#print axioms three_separate
#print axioms split_collision
#print axioms deletion
end WordsAnchor
