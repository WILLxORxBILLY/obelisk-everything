import Obelisk.Recovery
namespace Opposite

-- Each field has two binary distinctions.  No other storage.
abbrev Field := Bool × Bool
abbrev World := Field × Field
abbrev Source := Bool × Bool × Bool
def read (w : World) : Source := (w.1.1, w.2.1, w.1.2)
def traceBit (w : World) := w.2.2
def a (w : World) : World :=
  ((!w.1.1, (w.1.2 ^^ w.1.1) ^^ w.2.1), w.2)
def b (live : Bool) (w : World) : World :=
  ((w.1.1, w.1.2 ^^ w.2.1), (!w.2.1, w.2.2 ^^ (live && w.2.1)))
def z (w : World) : World := ((w.1.1, !w.1.2), w.2)
def tick (live : Bool) (w : World) : World :=
  (w.1, (w.2.1, w.2.2 ^^ live))
def ab (l : Bool) (w : World) := b l (a w)
def ba (l : Bool) (w : World) := a (b l w)
def pair (l : Bool) (w : World) := ba l (ab l w)

theorem relations : ∀ (l : Bool) (w : World),
    a (a w) = z w ∧ b l (b l w) = tick l (z w) ∧
    ab l w = z (ba l w) ∧ read (ab l w) ≠ read (ba l w) ∧
    pair l w = tick l w ∧ ab l (ba l w) = tick l w ∧
    read (pair l w) = read w ∧
    a (a (a (a w))) = w ∧ b l (b l (b l (b l w))) = w := by
  rintro (_|_) ⟨⟨_|_, _|_⟩, ⟨_|_, _|_⟩⟩ <;> decide

theorem sameSource : ∀ (l m : Bool) (w v : World), read w = read v →
    read (a w) = read (a v) ∧ read (b l w) = read (b m v) := by
  rintro l m ⟨⟨x,s⟩,⟨y,t⟩⟩ ⟨⟨u,r⟩,⟨v,k⟩⟩
  simp [read, a, b]
  rintro rfl rfl rfl
  simp

def run (l : Bool) : List Bool → World → World
  | [], w => w
  | c :: cs, w => run l cs (if c then a w else b l w)

theorem allWords (l m : Bool) (cs : List Bool) (w v : World) (h : read w = read v) :
    read (run l cs w) = read (run m cs v) := by
  induction cs generalizing w v with
  | nil => exact h
  | cons c cs ih =>
    cases c
    · exact ih _ _ (sameSource l m w v h).2
    · exact ih _ _ (sameSource l m w v h).1

def Recovers {X Y Z : Type} (r : X → Y) (t : X → Z) :=
  ∃ d : {y // ∃ x, r x = y} → Z, ∀ x, d ⟨r x, x, rfl⟩ = t x

-- Promise: the two alternatives start at the same preparation.
def endAt (w : World) (p : Bool) := if p then pair true w else w
def seen (w : World) (p : Bool) := read (endAt w p)
def extra (w : World) (p : Bool) := traceBit (endAt w p)

theorem collision (w : World) : ¬ Recovers (seen w) (id : Bool → Bool) := by
  intro d
  have h := (Obelisk.recovery_iff_constant_on_fibres _ _).mp d false true
  have e : seen w false = seen w true := by
    change read w = read (pair true w)
    exact (relations true w).2.2.2.2.2.2.1.symm
  exact Bool.false_ne_true (h e)

theorem minimum (w : World) {R : Type} (f : Bool → R) :
    Recovers (fun p => (seen w p, f p)) (id : Bool → Bool) ↔ f false ≠ f true := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  have e : seen w false = seen w true := (relations true w).2.2.2.2.2.2.1.symm
  constructor
  · intro h eq
    exact Bool.false_ne_true (h false true (Prod.ext e eq))
  · intro h p q eq
    have v : f p = f q := congrArg Prod.snd eq
    cases p <;> cases q <;> simp_all

theorem attained (w : World) :
    Recovers (fun p => (seen w p, extra w p)) (id : Bool → Bool) := by
  apply (minimum w (extra w)).mpr
  rcases w with ⟨⟨_|_, _|_⟩, ⟨_|_, _|_⟩⟩ <;> decide
-- A third permitted encounter lets the second field act back on the first.
def probe (w : World) : World := ((w.1.1 ^^ w.2.2, w.1.2), w.2)
theorem feedback (w : World) :
    probe (probe w) = w ∧ read (probe (pair true w)) ≠ read (probe w) := by
  rcases w with ⟨⟨_|_, _|_⟩, ⟨_|_, _|_⟩⟩ <;> decide

theorem viaProbe (w : World) :
    Recovers (fun p => read (probe (endAt w p))) (id : Bool → Bool) := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  intro p q h
  cases p <;> cases q
  · rfl
  · exact False.elim ((feedback w).2 h.symm)
  · exact False.elim ((feedback w).2 h)
  · rfl

-- Every source value is consistent with both trace values.
theorem fullMinimum {R : Type} (f : World → R) :
    Recovers (fun w => (read w, f w)) (id : World → World) ↔
    ∀ w, f w ≠ f (pair true w) := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h w eq
    have e : w = pair true w := h w (pair true w)
      (Prod.ext (relations true w).2.2.2.2.2.2.1.symm eq)
    exact (feedback w).2 (congrArg (fun v => read (probe v)) e.symm)
  · rintro h ⟨⟨x,s⟩,⟨y,t⟩⟩ ⟨⟨u,r⟩,⟨v,k⟩⟩ eq
    have e := congrArg Prod.fst eq
    have g := congrArg Prod.snd eq
    simp only [read, Prod.mk.injEq] at e
    obtain ⟨rfl,rfl,rfl⟩ := e
    specialize h ((x,s),(y,t))
    rw [(relations true _).2.2.2.2.1] at h
    cases t <;> cases k
    · rfl
    · exact False.elim (h g)
    · exact False.elim (h g)
    · rfl

theorem fullAttained :
    Recovers (fun w => (read w, traceBit w)) (id : World → World) := by
  rw [fullMinimum]
  rintro ⟨⟨_|_, _|_⟩, ⟨_|_, _|_⟩⟩ <;> decide

#print axioms fullMinimum
#print axioms fullAttained
#print axioms viaProbe
#print axioms feedback
#print axioms relations
#print axioms allWords
#print axioms collision
#print axioms minimum
#print axioms attained
end Opposite

namespace Pool
-- Two order channels, each implemented by one internal two-valued field.
-- Finite batches are represented by lists. The commuting action ignores order.
abbrev Fields := Bool × Bool
def receive (c : Bool) (w : Fields) : Fields :=
  if c then (w.1,!w.2) else (!w.1,w.2)
def observe (w : Fields) := w.1 || w.2
theorem internal (w : Fields) (c d : Bool) :
    receive c (receive c w) = w ∧
    receive c (receive d w) = receive d (receive c w) ∧
    (receive c w).swap = receive (!c) w.swap ∧
    observe w.swap = observe w ∧
    receive false (receive true w) ≠ w := by
  rcases w with ⟨_|_, _|_⟩ <;> cases c <;> cases d <;> decide

theorem blank :
    observe (false,false) = false ∧
    observe (receive false (receive true (false,false))) = true := by decide

-- Invariance upon insertion in every context is equivalent to the two
-- actions undoing one another on all future-answer profiles.
def run {S : Type} (act : Bool → S → S) : List Bool → S → S
  | [], w => w
  | c :: cs, w => run act cs (act c w)
def same {S Y : Type} (act : Bool → S → S) (out : S → Y) (x y : S) :=
  ∀ cs, out (run act cs x) = out (run act cs y)
theorem criterion {S Y : Type} (act : Bool → S → S) (out : S → Y)
    (comm : ∀ w, act true (act false w) = act false (act true w)) :
    (∀ w cs, out (run act (false :: true :: cs) w) = out (run act cs w)) ↔
    (∀ w, same act out (act true (act false w)) w ∧
          same act out (act false (act true w)) w) := by
  constructor
  · intro h w
    rw [← comm]
    exact ⟨h w, h w⟩
  · intro h w
    exact (h w).1

#print axioms internal
#print axioms blank
#print axioms criterion
end Pool

namespace Pool
-- For involutive writes, cancellation has a test using single inputs alone.
theorem singleTest {S Y : Type} (act : Bool → S → S) (out : S → Y)
    (undo : ∀ w, act false (act false w) = w) :
    (∀ w, same act out (act true (act false w)) w) ↔
    (∀ w, same act out (act true w) (act false w)) := by
  constructor
  · intro h w
    have e := h (act false w)
    rw [undo] at e
    exact e
  · intro h w
    have e := h (act false w)
    rw [undo] at e
    exact e

-- Even when the immediate display agrees, a common future can separate them.
theorem delayed :
    observe (receive true (false,false)) = observe (receive false (false,false)) ∧
    ¬ same receive observe (receive true (false,false)) (receive false (false,false)) := by
  refine ⟨rfl, fun h => ?_⟩
  exact Bool.false_ne_true (h [false]).symm
#print axioms singleTest
#print axioms delayed
end Pool
