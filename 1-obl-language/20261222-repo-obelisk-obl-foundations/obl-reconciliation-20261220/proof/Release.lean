import Init
set_option autoImplicit false
namespace Release
variable {X D V Q E K : Type}
structure Contract (X D V Q E : Type) where
  knows : X → E
  view : D → X → V
  ask : D → X → Q
variable (p : Contract X D V Q E)
-- An encoder cannot distinguish some worlds. Each audience also imposes equalities.
inductive Together : X → X → Prop where
  | encoder {x y} : p.knows x = p.knows y → Together x y
  | allowed {d x y} : p.view d x = p.view d y → p.ask d x = p.ask d y → Together x y
  | flip {x y} : Together x y → Together y x
  | join {x y z} : Together x y → Together y z → Together x z
def Legal (f : X → K) : Prop :=
  (∀ x y, p.knows x = p.knows y → f x = f y) ∧
  (∀ d x y, p.view d x = p.view d y → p.ask d x = p.ask d y → f x = f y) ∧
  (∀ d x y, p.view d x = p.view d y → f x = f y → p.ask d x = p.ask d y)
def Safe : Prop := ∀ d x y, p.view d x = p.view d y → Together p x y → p.ask d x = p.ask d y
theorem forced {f : X → K} (h : Legal p f) {x y} (e : Together p x y) : f x = f y := by
  induction e with
  | encoder v => exact h.1 _ _ v
  | allowed v a => exact h.2.1 _ _ _ v a
  | flip _ ih => exact ih.symm
  | join _ _ l r => exact l.trans r
theorem necessary {f : X → K} (h : Legal p f) : Safe p :=
  fun d x y hv e => h.2.2 d x y hv (forced p h e)
def label (x : X) := fun y => Together p x y
theorem same {x y} : label p x = label p y ↔ Together p x y := by
  constructor
  · intro h
    have hh : label p y y := Together.encoder rfl
    rw [← h] at hh
    exact hh
  · intro h
    funext z
    exact propext ⟨fun e => Together.join (Together.flip h) e, fun e => Together.join h e⟩
theorem sufficient (h : Safe p) : Legal p (label p) := by
  refine ⟨?_, ?_, ?_⟩
  · exact fun _ _ e => (same p).mpr (.encoder e)
  · exact fun _ _ _ v a => (same p).mpr (.allowed v a)
  · exact fun d x y v e => h d x y v ((same p).mp e)
theorem characterization : (∃ f : X → (X → Prop), Legal p f) ↔ Safe p :=
  ⟨fun ⟨_,h⟩ => necessary p h, fun h => ⟨label p, sufficient p h⟩⟩
-- An exact fixed alphabet additionally requires a proper coloring.
def Coloring (f : X → K) : Prop :=
  (∀ x y, Together p x y → f x = f y) ∧
  (∀ d x y, p.view d x = p.view d y → p.ask d x ≠ p.ask d y → f x ≠ f y)
theorem exact_alphabet (f : X → K) : Legal p f ↔ Coloring p f := by
  constructor
  · intro h
    exact ⟨fun _ _ e => forced p h e, fun d x y v n e => n (h.2.2 d x y v e)⟩
  · intro h
    refine ⟨fun _ _ e => h.1 _ _ (.encoder e), fun _ _ _ v a => h.1 _ _ (.allowed v a), ?_⟩
    exact fun d x y v e => Classical.byContradiction fun n => h.2 d x y v n e
end Release
#print axioms Release.necessary
#print axioms Release.sufficient
#print axioms Release.characterization
#print axioms Release.exact_alphabet
