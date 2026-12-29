import Std

/- Reconstruction.turn with named vertices, and Feedback.After written on a trace.
   Only one orientation of each present edge is needed in the proof. -/
namespace Fresh
variable {V : Type} [DecidableEq V]
abbrev Graph (V : Type) := V → V → Bool
def turn (g : Graph V) (a b i j : V) : Bool :=
  if i = j then false else if i = b then g i j ^^ g a j
  else if j = b then g i j ^^ g a i else g i j

def Clique (g : Graph V) (d : V) :=
  ∀ i j, i ≠ d → j ≠ d → i ≠ j → g i j = true

structure Run (G : Nat → Graph V) (a b : Nat → V) : Prop where
  loop : ∀ n i, G n i i = false
  symm : ∀ n i j, G n i j = G n j i
  legal : ∀ n, G n (a n) (b n) = true
  write : ∀ n, G (n+1) = turn (G n) (a n) (b n)
  fresh : ∀ n, G n (a (n+1)) (b (n+1)) = false

variable {G : Nat → Graph V} {a b : Nat → V}

theorem opens (h : Run G a b) (n : Nat) :
    ∃ x, x ≠ b n ∧ G n (a n) x = true ∧ G n (b n) x = false := by
  have e := h.legal (n+1)
  rw [h.write] at e
  have f := h.fresh n
  unfold turn at e
  split at e
  · contradiction
  next ne =>
    split at e
    next k =>
      rw [k] at f ne e
      rw [f, Bool.false_xor] at e
      exact ⟨_,Ne.symm ne,e,f⟩
    next k =>
      split at e
      next j =>
        rw [j] at f ne e
        rw [f, Bool.false_xor] at e
        exact ⟨_,ne,e,(h.symm _ _ _).trans f⟩
      next => rw [f] at e; contradiction

theorem cannot_send (h : Run G a b) (n : Nat) (d : V) (c : Clique (G n) d) :
    a n ≠ d := by
  intro eq
  obtain ⟨x,ne,p,m⟩ := opens h n
  have f := h.legal n
  rw [eq] at f p
  have xb : b n ≠ d := by intro k; rw [k,h.loop] at f; contradiction
  have xx : x ≠ d := by intro k; rw [k,h.loop] at p; contradiction
  rw [c _ _ xb xx (Ne.symm ne)] at m
  contradiction

theorem locked (h : Run G a b) (c : Clique (G 0) (b 0)) :
    ∀ n, b n = b 0 ∧ Clique (G n) (b 0) := by
  intro n
  induction n with
  | zero => exact ⟨rfl,c⟩
  | succ n ih =>
    have next : Clique (G (n+1)) (b 0) := by
      intro i j id jd ne
      rw [h.write, ih.1]
      simp [turn,ne,id,jd,ih.2 i j id jd ne]
    refine ⟨?_,next⟩
    apply Classical.byContradiction
    intro e
    have f := h.fresh n
    rw [ih.2 _ _ (cannot_send h _ _ next) e (by
      intro k
      have u := h.legal (n+1)
      rw [k,h.loop] at u
      contradiction)] at f
    contradiction

theorem protect (h : Run G a b) (u v : V)
    (missing : ∀ i j, i ≠ j → G 0 i j = false → (i = u ∧ j = v) ∨ (i = v ∧ j = u)) :
    (b 0 = u ∨ b 0 = v) ∧ ∀ n, b n = b 0 ∧ Clique (G n) (b 0) := by
  obtain ⟨x,ne,_,e⟩ := opens h 0
  have sel := missing _ _ (Ne.symm ne) e
  constructor
  · exact sel.imp And.left And.left
  apply locked h
  intro i j id jd ij
  cases m : G 0 i j with
  | true => rfl
  | false =>
    rcases missing _ _ ij m with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;>
      rcases sel with h1 | h2 <;> first | exact (id h1.1.symm).elim | exact (jd h1.1.symm).elim | exact (id h2.1.symm).elim | exact (jd h2.1.symm).elim

#print axioms protect
end Fresh
