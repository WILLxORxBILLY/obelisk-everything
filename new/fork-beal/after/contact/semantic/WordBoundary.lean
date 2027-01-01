import ForceDictionary

/- The native word-valued fragment after substituting constants for all but
   one operand. This imports the original n-site signed word operations. -/
open ObeliskDictionary
namespace WordBoundary
variable {n : Nat}

inductive Term (n : Nat) where
  | lit (v : SignedWord n)
  | target
  | pair (u v : Term n)
  | swap (u : Term n)
  | inverse (u : Term n)

def eval : Term n → SignedWord n → SignedWord n
  | .lit c, _ => c
  | .target, w => w
  | .pair a b, w => ((eval a w).mul (eval b w))
  | .swap a, w => (eval a w).dual
  | .inverse a, w => (eval a w).inv

abbrev Cell := Bool × Bool
private instance (p : Cell → Prop) [inst : DecidablePred p] : Decidable (∀ a, p a) :=
  if h : ∀ x y : Bool, p (x,y) then isTrue (fun a => h a.1 a.2)
  else isFalse (fun g => h (fun x y => g (x,y)))
def add (a b : Cell) : Cell := (a.1 ^^ b.1, a.2 ^^ b.2)
def act (m a : Cell) : Cell :=
  ((m.1 && a.1) ^^ (m.2 && a.2), (m.1 && a.2) ^^ (m.2 && a.1))
def cell (w : SignedWord n) (i : Fin n) : Cell := (w.x i, w.z i)
def delta (u v : SignedWord n) (i : Fin n) : Cell := add (cell u i) (cell v i)

private theorem exchange : ∀ a b c d : Cell,
    add (add a b) (add c d) = add (add a c) (add b d) := by decide
private theorem linear : ∀ a b d : Cell,
    add (act a d) (act b d) = act (add a b) d := by decide
private theorem flip : ∀ a b : Cell, (act a b).swap = act a.swap b := by decide
private theorem vanish : ∀ a b : Cell, add a a = act (false,false) b := by decide
private theorem ident : ∀ a : Cell, a = act (true,false) a := by decide

/-- Every site sees the same grade-difference matrix, even with arbitrarily
    many uses of the target. Parameter-dependent phases are permitted. -/
theorem uniform (t : Term n) :
    ∃ m : Cell, ∀ u v i, delta (eval t u) (eval t v) i = act m (delta u v i) := by
  induction t with
  | lit c => exact ⟨(false,false), fun _ _ i => vanish (cell c i) _⟩
  | target => exact ⟨(true,false), fun u v i => ident (delta u v i)⟩
  | pair a b ha hb =>
    obtain ⟨p,hp⟩ := ha
    obtain ⟨q,hq⟩ := hb
    refine ⟨add p q, fun u v i => ?_⟩
    change add (add (cell (eval a u) i) (cell (eval b u) i))
      (add (cell (eval a v) i) (cell (eval b v) i)) = _
    rw [exchange]
    exact (congr (congrArg add (hp u v i)) (hq u v i)).trans (linear _ _ _)
  | swap a ha =>
    obtain ⟨p,hp⟩ := ha
    refine ⟨p.swap, fun u v i => ?_⟩
    exact (congrArg Prod.swap (hp u v i)).trans (flip _ _)
  | inverse _ ha => exact ha

def zero : Cell := (false,false)
def scale (b : Bool) (a : Cell) : Cell := (b && a.1, b && a.2)
def probe (n : Nat) (j : Fin n) (d : Cell) : SignedWord n :=
  ⟨fun i => if i = j then d.1 else false,
   fun i => if i = j then d.2 else false, 0⟩
def symp (a b : Cell) : Bool := (a.1 && b.2) ^^ (a.2 && b.1)
def effect (a b d v : Cell) : Cell := add v (scale (symp b d) a)


private theorem twoSites : ∀ m a b : Cell,
    (∀ d, act m d = effect a a d d) →
    (∀ d, act m d = effect b b d d) →
    (∀ d, act m zero = effect a b d zero) → a = zero := by decide

private theorem probe_delta (j i : Fin n) (d : Cell) :
    delta (probe n j d) (.one n) i = if i = j then d else zero := by
  by_cases h : i = j <;> simp [h,delta,probe,cell,SignedWord.one,zero,add]

/-- Basis test of the F18 response at each site against the empty profile.
    A genuine transvection of the full symplectic space must pass this test.
    It gives the attempted compiler even a free output translation. -/
def Passes (t : Term n) (a : Fin n → Cell) : Prop :=
  ∀ i j d, delta (eval t (probe n j d)) (eval t (.one n)) i =
    effect (a i) (a j) d (if i = j then d else zero)

theorem obstruction (t : Term n) (a : Fin n → Cell) (h : Passes t a)
    (i j : Fin n) (ne : i ≠ j) : a i = zero := by
  obtain ⟨m,hm⟩ := uniform t
  have eq (k l : Fin n) (d : Cell) :
      act m (if k = l then d else zero) = effect (a k) (a l) d (if k = l then d else zero) := by
    have hx := h k l d
    rw [hm, probe_delta] at hx
    exact hx
  apply twoSites m (a i) (a j)
  · intro d
    simpa using eq i i d
  · intro d
    simpa using eq j j d
  · intro d
    simpa [ne] using eq i j d

/-- n=1 exception. The grade action of dual realizes the transvection for XZ. -/
theorem exception : Passes (.swap .target : Term 1) (fun _ => (true,true)) := by
  intro i j d
  have hij : i = j := Subsingleton.elim _ _
  subst j
  change (delta (probe 1 i d) (.one 1) i).swap = _
  rw [probe_delta, ite_eq_left rfl]
  exact (show ∀ v : Cell, v.swap = effect (true,true) (true,true) v v by decide) d

def shift (n : Nat) : SignedWord n := ⟨fun _ => false,fun _ => false,1⟩
def phaseProbes (w : SignedWord n) : Cell := (w.signBit,(w.mul (shift n)).signBit)
def observe (p : Fin 4) (b : Bool) : Cell :=
  (decide (2 ≤ p.val), decide (2 ≤ (p.val + 1 + (if b then 2 else 0)) % 4))

private theorem foldZero (xs : List (Fin n)) :
    xs.foldl (fun (acc : Bool) _ => acc) false = false := by
  induction xs with
  | nil => rfl
  | cons _ _ ih => simpa using ih

theorem phaseExact (u v : SignedWord n) :
    phaseProbes u = phaseProbes v ↔ u.phase = v.phase := by
  have h : ∀ p q : Fin 4, observe p false = observe q false ↔ p = q := by decide
  simpa [phaseProbes,observe,SignedWord.signBit,SignedWord.mul,
    shift,SignedWord.dotBits,foldZero] using h u.phase v.phase

/-- The symplectic comparison of two grade differences, relative to a common root. -/
def meet (u v : Fin n → Cell) : Bool :=
  (List.finRange n).foldl (fun acc i => acc ^^ symp (u i) (v i)) false

private theorem fixedCell : ∀ m a b : Cell, act m a = a → act m b = b →
    m ≠ (true,false) → symp a b = false := by decide

/-- Any two positive fixed differences force the identity on every difference.
    No linear encoding assumption and no surjectivity onto the installed chart. -/
theorem rigidity (t : Term n) (root u v : SignedWord n)
    (hu : ∀ i, delta (eval t u) (eval t root) i = delta u root i)
    (hv : ∀ i, delta (eval t v) (eval t root) i = delta v root i)
    (positive : meet (delta u root) (delta v root) = true) :
    ∀ p q i, delta (eval t p) (eval t q) i = delta p q i := by
  obtain ⟨m,hm⟩ := uniform t
  have h : m = (true,false) := by
    by_cases h : m = (true,false)
    · exact h
    have hz (i : Fin n) : symp (delta u root i) (delta v root i) = false :=
      fixedCell m _ _ ((hm u root i).symm.trans (hu i))
        ((hm v root i).symm.trans (hv i)) h
    simp [meet, hz, foldZero] at positive
  subst m
  exact fun p q i => (hm p q i).trans (ident _).symm

#print axioms rigidity
#print axioms uniform
#print axioms obstruction
#print axioms exception
#print axioms phaseExact
end WordBoundary
