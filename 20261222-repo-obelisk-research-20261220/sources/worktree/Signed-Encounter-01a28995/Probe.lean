import Obelisk

namespace SignedEncounter
variable {C : Type} (m : C → C → C)
def Apart (a b : C) := m a b ≠ m b a
def Quiet (z : C) := ∀ t, m z t = m t z
def Grouping := ∀ a b c, m (m a b) c = m a (m b c)
def Reflects := ∀ a b z, Quiet m z → Apart m a b → Apart m a (m b z)
def Squares := ∀ x, Quiet m (m x x)
def Carry := ∀ a b, Apart m a b →
  (∀ t, m (m a b) t ≠ m (m b a) t) ∧
  (∀ t, m t (m a b) ≠ m t (m b a)) ∧
  (∀ l r, m (m l (m a b)) r ≠ m (m l (m b a)) r)

theorem parent (g : Grouping m) (a b : C) :
    Apart m a (m a b) ↔ m a (m a b) ≠ m a (m b a) := by
  unfold Apart
  rw [g a b a]

theorem splice (g : Grouping m) (a b c : C) (h : Apart m (m a b) c) :
    m a (m b c) ≠ m a (m c b) ∨ m (m a c) b ≠ m (m c a) b := by
  by_cases e : m a (m b c) = m a (m c b)
  · right
    intro f
    exact h ((g a b c).trans (e.trans ((g a c b).symm.trans (f.trans (g c a b)))))
  · exact Or.inl e

theorem quiet_test (g : Grouping m) (a b z : C) (q : Quiet m z) :
    Apart m a (m b z) ↔ m (m a b) z ≠ m (m b a) z := by
  unfold Apart
  rw [g a b z, g b a z, g b z a, q a]

theorem transport (g : Grouping m) (s : Squares m) : Carry m ↔ Reflects m := by
  constructor
  · intro h a b z q ab
    exact (quiet_test m g a b z q).mpr ((h a b ab).1 z)
  · intro h a b ab
    have keep (z : C) (q : Quiet m z) : m (m a b) z ≠ m (m b a) z :=
      (quiet_test m g a b z q).mp (h a b z q ab)
    constructor
    · intro t e
      apply keep (m t t) (s t)
      rw [← g, ← g (m b a), e]
    constructor
    · intro t e
      apply keep (m t t) (s t)
      rw [← s t (m a b), ← s t (m b a), g t t, g t t, e]
    · intro l r e
      have q : Quiet m (m (m l l) (m r r)) := by
        intro t
        rw [g, s r t, ← g, s l t, g]
      have pad (x : C) :
          m x (m (m l l) (m r r)) = m l (m (m (m l x) r) r) := by
        rw [← g, ← s l x, g l l, ← g _ r r, g l, g l]
      apply keep _ q
      rw [pad, pad, e]

-- The comparison law can be supplied independently of any representation by matrices.
def Disagree := ∀ a b c, Apart m a (m b c) ↔
    (Apart m a b ∧ ¬ Apart m a c) ∨ (¬ Apart m a b ∧ Apart m a c)

theorem from_disagreement (g : Grouping m) (d : Disagree m) : Carry m := by
  have s : Squares m := by
    intro t a
    apply Classical.byContradiction
    intro e
    have h : Apart m a (m t t) := fun eq => e eq.symm
    rcases (d a t t).mp h with h | h
    · exact h.2 h.1
    · exact h.1 h.2
  apply (transport m g s).mpr
  intro a b z q h
  exact (d a b z).mpr (Or.inl ⟨h,fun bad => bad (q a).symm⟩)

theorem hidden (d : Disagree m) (a b t : C) :
    Apart m t (m a b) ↔ Apart m t (m b a) := by
  rw [d, d t b a]
  exact ⟨fun h => h.elim (fun v => .inr v.symm) (fun v => .inl v.symm),
         fun h => h.elim (fun v => .inr v.symm) (fun v => .inl v.symm)⟩

theorem obstruction {X Y : Type} (read : X → Y) (u v : X)
    (same : read u = read v) (diff : u ≠ v) :
    ¬ ∃ f : {y // ∃ x, read x = y} → X, ∀ x, f ⟨read x,x,rfl⟩ = x := by
  intro dec
  exact diff ((Obelisk.recovery_iff_constant_on_fibres read id).mp dec u v same)

end SignedEncounter
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.BinarySign.compiled_action
#print axioms Obelisk.BinarySign.grouping
#print axioms ObeliskV6.Bridges.LiveRelay.Participation.delay
#print axioms SignedEncounter.parent
#print axioms SignedEncounter.splice
#print axioms SignedEncounter.quiet_test
#print axioms SignedEncounter.transport
#print axioms SignedEncounter.from_disagreement
#print axioms SignedEncounter.hidden
#print axioms SignedEncounter.obstruction

namespace Three
abbrev V := Fin 3 × Bool
def neg (x : V) : V := (x.1, !x.2)
def apart (x y : V) := x.1 != y.1
def orient (x y : V) := (x.1.val + 1) % 3 != y.1.val
def step (pass : Bool) (x y : V) : V :=
  if apart x y then
   (⟨(3 - x.1.val - y.1.val) % 3, Nat.mod_lt _ (by decide)⟩,
      orient x y ^^ (pass && (x.2 ^^ y.2)))
  else y

set_option maxHeartbeats 4000000

theorem bothLaws : ∀ p x y, apart x y = true →
    step p y x = neg (step p x y) ∧
    apart (step p x y) x = true ∧ apart (step p x y) y = true ∧
    (step p x y).1 = (step (!p) x y).1 := by simp only [V, Prod.forall]; decide +kernel

theorem transmission : ∀ x y, apart x y = true →
    step true (step true x y) x = y ∧
    step true (step true y x) x = neg y ∧
    step true (step true x y) y = neg x ∧
    step true (step true y x) y = x := by simp only [V, Prod.forall]; decide +kernel

theorem loss : ∀ x y, apart x y = true →
    ∀ t, apart (step false x y) t = true →
      step false (step false x y) t = step false (step false y x) t := by
  simp only [V, Prod.forall]
  decide +kernel

theorem exactBlind : ∀ x y, apart x y = true →
    ∀ t, apart (step true x y) t = apart (step true y x) t := by simp only [V, Prod.forall]; decide +kernel

-- A symmetry of the whole law, fixing the partner, moves the two outputs together.
theorem partner {X : Type} (F : X → X → X) (swap : X → X) (negate : X → X)
    (x y : X) (sym : ∀ a b, swap (F a b) = F (swap a) (swap b))
    (fix : swap y = y) (rev : swap x = negate x) (out : swap (F x y) = negate (F x y)) :
    F (negate x) y = negate (F x y) := by
  calc F (negate x) y = swap (F x y) := by rw [sym,rev,fix]
       _ = negate (F x y) := out
end Three
#print axioms Three.bothLaws
#print axioms Three.transmission
#print axioms Three.loss
#print axioms Three.exactBlind
#print axioms Three.partner
