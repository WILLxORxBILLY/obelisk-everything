import Std
namespace Guard
variable {I : Type} [DecidableEq I]
abbrev Table (I : Type) := I → I → Bool
structure Valid (b : Table I) : Prop where
  sym : ∀ i j, b i j = b j i
  alt : ∀ i, b i i = false

def write (b : Table I) (i j : I) : Table I := fun u v =>
  if u = v then false else
  if u = j then b u v ^^ b i v else
  if v = j then b u v ^^ b u i else b u v

def keep (w : I) (b t : Table I) : Prop := ∀ r, b w r = false → t w r = false
def seen (w a : I) (b : Table I) : Prop :=
  ∃ c, c ≠ w ∧ b w c = false ∧ b a c = true

theorem stable {b : Table I} (h : Valid b) {w a i j : I}
    (vis : seen w a b) (hot : b w a = true)
    (survive : write b i j w a = true) (hit : b i j = true) (k : keep w b (write b i j)) :
    seen w a (write b i j) := by
  obtain ⟨c,cw,wc,ac⟩ := vis
  have ca : c ≠ a := by intro e; rw [e, h.alt] at ac; contradiction
  have ij : i ≠ j := by intro e; rw [e,h.alt] at hit; contradiction
  by_cases aj : a = j
  · subst j
    have wi : b w i = false := by
      cases e : b w i with
      | false => rfl
      | true =>
        have wa : w ≠ a := by intro u; rw [u,h.alt] at hot; contradiction
        simp [write,wa,e,hot] at survive
    by_cases iw : i = w
    · subst i
      exact ⟨c,cw,k c wc,by simp [write,Ne.symm ca,wc,ac]⟩
    exact ⟨i,iw,k i wi,by simp [write,Ne.symm ij,h.sym a i,hit,h.alt]⟩
  by_cases cj : c = j
  · subst j
    have wi : b w i = false := by
      have z := k c wc
      simpa [write,Ne.symm cw,wc] using z
    cases e : b a i with
    | false => exact ⟨c,cw,k c wc,by simp [write,Ne.symm ca,aj,ac,e]⟩
    | true =>
      have ai : a ≠ i := by intro eq; rw [eq,h.alt] at e; contradiction
      have iw : i ≠ w := by intro eq; rw [eq,wc] at hit; contradiction
      exact ⟨i,iw,k i wi,by simp [write,ai,aj,ij,e]⟩
  exact ⟨c,cw,k c wc,by simp [write,Ne.symm ca,aj,cj,ac]⟩

theorem onlyDrop {b : Table I} (_h : Valid b) {w a j : I}
    (vis : seen w a b) (hot : b w a = true) (hit : b a j = true)
    (k : keep w b (write b a j)) :
    j ≠ w ∧ b w j = true ∧ write b a j w j = false := by
  have jw : j ≠ w := by
    intro eq
    subst j
    obtain ⟨c,cw,wc,ac⟩ := vis
    have z := k c wc
    simp [write,wc,ac,Ne.symm cw] at z
  cases e : b w j with
  | false =>
    have z := k j e
    simp [write,Ne.symm jw,e,hot] at z
  | true => exact ⟨jw,rfl,by simp [write,Ne.symm jw,e,hot]⟩

-- Even if every prefix is admitted, preservation of the current row can allow a W write.
theorem hidden {b : Table I} (h : Valid b) {w a : I} (hot : b w a = true) :
    keep w b (write b a w) ↔ ¬seen w a b := by
  constructor
  · intro k vis
    exact (onlyDrop h vis hot (by rw [h.sym,hot]) k).1 rfl
  · intro no c hc
    by_cases eq : c = w
    · simp [write,eq]
    have f : b a c = false := by
      cases e : b a c with
      | true => exact False.elim (no ⟨c,eq,hc,e⟩)
      | false => rfl
    simp [write,Ne.symm eq,hc,f]
#print axioms stable
#print axioms onlyDrop
#print axioms hidden

-- The live set can only shrink. No data path into a surviving member
-- comes from a position outside the previous live set.
def live (w : I) (b : Table I) (x : I) : Prop :=
  x = w ∨ (b w x = true ∧ ¬ seen w x b)

theorem shrink {b : Table I} (h : Valid b) {w i j x : I}
    (hit : b i j = true) (k : keep w b (write b i j))
    (hx : live w (write b i j) x) : live w b x := by
  rcases hx with e | ⟨hot,no⟩
  · exact Or.inl e
  have prev : b w x = true := by
    cases a : b w x with
    | true => rfl
    | false => rw [k x a] at hot; contradiction
  exact Or.inr ⟨prev,fun vis => no (stable h vis prev hot hit k)⟩

theorem closed {b : Table I} (h : Valid b) {w i j : I}
    (hit : b i j = true) (k : keep w b (write b i j))
    (hj : live w (write b i j) j) : live w b i := by
  by_cases e : j = w
  · subst j
    have hot : b w i = true := by rw [h.sym,hit]
    exact Or.inr ⟨hot,(hidden h hot).mp k⟩
  by_cases eq : i = w
  · exact Or.inl eq
  obtain ⟨old,_⟩ := (shrink h hit k hj).resolve_left e
  obtain ⟨hot,no⟩ := hj.resolve_left e
  have ij : i ≠ j := by intro a; rw [a,h.alt] at hit; contradiction
  cases wi : b w i with
  | true => simp [write,Ne.symm e,old,wi] at hot
  | false =>
    exact False.elim (no ⟨i,eq,k i wi,by simp [write,Ne.symm ij,h.sym j i,hit,h.alt]⟩)

-- An existential, time-respecting path starting at x and ending at W.
-- The first step either retains x or follows an actual write from x.
inductive Feeds (w : I) : Table I → I → Prop where
  | here {b : Table I} : Feeds w b w
  | retain {b : Table I} {i j x : I} : Valid b → b i j = true →
      keep w b (write b i j) → Feeds w (write b i j) x → Feeds w b x
  | cross {b : Table I} {i j : I} : Valid b → b i j = true →
      keep w b (write b i j) → Feeds w (write b i j) j → Feeds w b i

theorem exactInputs {b : Table I} (h : Valid b) {w x : I} :
    Feeds w b x ↔ live w b x := by
  constructor
  · intro path
    clear h
    induction path with
    | here => exact Or.inl rfl
    | retain v hit k _ ih => exact shrink v hit k ih
    | cross v hit k _ ih => exact closed v hit k ih
  · rintro (e | ⟨hot,no⟩)
    · subst x; exact .here
    · exact .cross h (by rw [h.sym x w,hot]) ((hidden h hot).mpr no) .here

#print axioms exactInputs
end Guard
