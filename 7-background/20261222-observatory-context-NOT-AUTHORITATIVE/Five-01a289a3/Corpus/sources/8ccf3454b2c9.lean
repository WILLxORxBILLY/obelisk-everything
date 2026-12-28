import LivePolicy

/-! No handoff is built into the local two-output device. Both outputs
are arbitrary finite expressions. Observe whether one output changes
with each argument while holding the other fixed on active pairs.
Separating four input cases by the two outputs suffices to derive the
next comparison, even without assuming an injective device. -/
namespace TwistStudy.Memory.React.Formation.Handoff
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096

variable {g : Moves} {x y : Point} {i j k s : Label} {w : Word} {b c : Bool}

abbrev Row := Label → Bool → Field
def output (t : Term) : Row := fun i b => result t i b 0
def Sensitive (f : Row) :=
  (∃ i b j c, pick i b = pick j c ∧ f i b ≠ f j c) ∧
  (∃ i b j c, pick i (!b) = pick j (!c) ∧ f i b ≠ f j c)
def Rich (f h : Row) :=
  ¬∃ code : Label → Bool → Label, ∀ i b j c,
      code i b = code j c → f i b = f j c ∧ h i b = h j c
def compare (f h : Row) : Row := fun i b => mix (f i b) (h i b)

theorem forms (t : Term) : output t = fun i b => frame i b (run 1 2 0 t) :=
  funext fun i => funext fun b => normal t i b 0

theorem depends_on_both (t : Term) : Sensitive (output t) ↔ run 1 2 0 t = 3 := by
  rw [forms]
  generalize run 1 2 0 t = a
  revert a
  unfold Sensitive
  decide +kernel

theorem loss (u v : Term) (a : run 1 2 0 u = 3) (b : run 1 2 0 v = 0 ∨ run 1 2 0 v = 3) :
    ¬Rich (output u) (output v) := by
  intro h
  apply h
  refine ⟨fun i _ => i,?_⟩
  rintro i l j r (e : i = j)
  subst j
  rw [forms,forms,a]
  rcases b with q|q <;> rw [q] <;> exact ⟨rfl,rfl⟩

theorem left_mixed (u v : Term) (h : Rich (output u) (output v)) (a : Sensitive (output u)) :
    ∃ d, ∀ i b, compare (output u) (output v) i b = symbol (answer i b d) := by
  have k := (depends_on_both u).mp a
  have n : ¬(run 1 2 0 v = 0 ∨ run 1 2 0 v = 3) := fun p => loss u v k p h
  unfold compare; rw [forms,forms,k]
  generalize run 1 2 0 v = t at *
  exact (by decide +kernel : ∀ t, ¬(t = 0 ∨ t = 3) → ∃ d, ∀ i b,
    mix (frame i b 3) (frame i b t) = symbol (answer i b d)) t n

theorem compulsory (u v : Term) (h : Rich (output u) (output v))
    (a : Sensitive (output u) ∨ Sensitive (output v)) :
    ∃ d, ∀ i b, compare (output u) (output v) i b = symbol (answer i b d) := by
  rcases a with l|r
  · exact left_mixed u v h l
  · have t : Rich (output v) (output u) := by
      rintro ⟨code,k⟩
      exact h ⟨code,fun i b j c e => (k i b j c e).symm⟩
    obtain ⟨d,q⟩ := left_mixed v u t r
    exact ⟨d,fun i b => ((by decide : ∀ x y, mix x y = mix y x) _ _).trans (q i b)⟩

theorem faithful_rich (f h : Row)
    (inj : ∀ i b j c, f i b = f j c → h i b = h j c → i = j ∧ b = c) :
    Rich f h := by
  rintro ⟨code,q⟩
  have sep (i b j c) (e : code i b = code j c) := inj i b j c (q _ _ _ _ e).1 (q _ _ _ _ e).2
  have no : ∀ a b c d : Label, a = b ∨ a = c ∨ a = d ∨ b = c ∨ b = d ∨ c = d := by decide
  rcases no (code 0 false) (code 0 true) (code 1 false) (code 1 true) with e|e|e|e|e|e <;>
    have k := sep _ _ _ _ e <;> revert k <;> decide

def productTerm := Term.mul .first .second
theorem exists_device :
    Rich (output productTerm) (output .second) ∧ Sensitive (output productTerm) ∧
    Rich (output .first) (output productTerm) := by
  exact ⟨faithful_rich _ _ (by decide +kernel),(depends_on_both _).mpr rfl,
    faithful_rich _ _ (by decide +kernel)⟩

-- Retaining too little lets a coupled update destroy the live pair.
-- Mere input separation also allows an uncoupled exchange.
theorem controls :
    (Sensitive (output productTerm) ∧ ¬Rich (output productTerm) (output .zero) ∧
      ∀ i b, compare (output productTerm) (output .zero) i b = 0) ∧
    (Rich (output .second) (output .first) ∧ ¬Sensitive (output .second) ∧
      ¬Sensitive (output .first) ∧ ∀ i b, compare (output .second) (output .first) i b = symbol i) :=
  ⟨⟨exists_device.2.1,loss _ _ rfl (.inl rfl),by decide +kernel⟩,
    faithful_rich _ _ (by decide +kernel),mt (depends_on_both _).mp (by decide),
    mt (depends_on_both _).mp (by decide),by decide +kernel⟩

#print axioms forms
#print axioms depends_on_both
#print axioms loss
#print axioms left_mixed
#print axioms compulsory
#print axioms faithful_rich
#print axioms exists_device
#print axioms controls
end TwistStudy.Memory.React.Formation.Handoff
