import Three

/-! The Unbounded Irreducibility Theorem. Fix the nine short trials.
The state count can be arbitrarily large even if every attempted
identification makes the trials impossible, allowing all answers to
be chosen anew on the quotient. -/
namespace ChangeQuestion.Ladder
open Return Record Layer
set_option autoImplicit false

abbrev Q := Fin 3
abbrev S := Nat ⊕ Bool
abbrev r (n : Nat) : S := Sum.inl n
abbrev side (b : Bool) : S := Sum.inr b
abbrev X : Q := 0
abbrev Z : Q := 1
abbrev Y : Q := 2

def valid (n : Nat) : S → Prop
  | .inl k => k ≤ n
  | .inr _ => True

def read (q : Q) : S → Bool
  | .inl k => decide (k=1 ∧ q≠X)
  | .inr b => decide (q ≠ if b then Y else Z)

def step (n : Nat) (q : Q) : S → S
  | .inl k =>
    if q=X then r (min n (k+1))
    else if q=Z then
      if k=0 then side false else if k=1 then side true else
        if k=n then side false else r 0
    else if k=0 then side true else if k=1 then side false else r 0
  | .inr b =>
    if q=X then side (!b)
    else if q=Z then r (if b then 1 else 0)
    else r (if b then 0 else 1)

def machine (n : Nat) : Machine Q S := ⟨step n,read⟩

variable {n : Nat} (hn : 3 ≤ n)
theorem cases3 (i : Q) : i=X ∨ i=Z ∨ i=Y := by revert i; decide

include hn
theorem entry :
    one (machine n) (r 0) X = r 1 ∧ one (machine n) (r 0) Z = side false ∧
    one (machine n) (r 0) Y = side true := by
  have l : min n 1 = 1 := by omega
  exact ⟨congrArg r l,rfl,rfl⟩

theorem data : Data (machine n) (r 0) := by
  have l : min n 1 = 1 := by omega
  constructor
  · intro i
    rcases cases3 i with h|h|h <;> subst i <;>
      simp [diff,machine,step,read,r,side,l,X,Y,Z] <;> decide
  · intro i j k a b c
    rcases cases3 i with h|h|h <;> subst i <;>
      rcases cases3 j with h|h|h <;> subst j <;>
      rcases cases3 k with h|h|h <;> subst k <;> try contradiction
    all_goals
      simp [diff,machine,step,read,one,two,r,side,l,X,Y,Z,show min n 2 = 2 by omega] <;> decide

omit hn in
theorem repeats (p : S) (i : Q) :
    (machine n).answer i ((machine n).step i p) = (machine n).answer i p := by
  rcases cases3 i with e|e|e <;> subst i <;> rcases p with k|(_|_)
  all_goals simp [machine,read,step,r,side,X,Y,Z] <;> try decide
  all_goals by_cases a : k=0 <;> by_cases b : k=1 <;> by_cases c : k=n <;> simp_all

omit hn in
theorem clock (k t : Nat) :
    go (machine n) (r k) (List.replicate t X) = r (min n (k+t)) ∨ (t=0 ∧ n<k) := by
  induction t generalizing k with
  | zero =>
    by_cases h : k ≤ n
    · exact .inl (by simp [go,Nat.min_eq_right h])
    · exact .inr ⟨rfl,by omega⟩
  | succ t ih =>
    rw [List.replicate_succ,go]
    rcases ih (min n (k+1)) with f|f
    · exact .inl (f.trans (congrArg r (by omega)))
    · omega

omit hn in
theorem advance {k : Nat} (v : k ≤ n) (t : Nat) :
    go (machine n) (r k) (List.replicate t X) = r (min n (k+t)) :=
  (clock _ _).resolve_right (fun h => (Nat.not_lt.mpr v h.2))

theorem closed (i : Q) (p : S) : valid n ((machine n).step i p) := by
  rcases p with k|(_|_) <;> simp only [machine,step] <;>
    repeat' first | assumption | (apply Nat.min_le_left) | (apply Nat.zero_le) | (apply True.intro) | split
  all_goals simp [valid]; omega

theorem reached (p : S) : (∃ w, go (machine n) (r 0) w = p) ↔ valid n p := by
  constructor
  · rintro ⟨u,rfl⟩
    have move (a : S) (b : valid n a) (w : List Q) : valid n (go (machine n) a w) := by
      induction w generalizing a with
      | nil => exact b
      | cons i w ih => exact ih _ (closed hn i _)
    exact move _ (Nat.zero_le _) _
  · intro v
    rcases p with k|(_|_)
    · change k ≤ n at v
      exact ⟨List.replicate k X,(advance (Nat.zero_le n) k).trans (congrArg r (by omega))⟩
    · exact ⟨[Z],(entry hn).2.1⟩
    · exact ⟨[Y],(entry hn).2.2⟩

/-- A proposed identification has to work for all common next inputs.
We require no preservation of the old answers. -/
structure Admissible (n : Nat) (R : S → S → Prop) : Prop where
  sym : ∀ {p t}, R p t → R t p
  next : ∀ {p t}, R p t → ∀ i, R (step n i p) (step n i t)
  root : ∀ i, ¬ R (r 0) (one (machine n) (r 0) i)

variable {R : S → S → Prop} (h : Admissible n R)
include h

omit hn in
theorem push {p t : S} (e : R p t) (w : List Q) :
    R (go (machine n) p w) (go (machine n) t w) := by
  induction w generalizing p t with
  | nil => exact e
  | cons i w ih => exact ih (h.next e i)

theorem chain {i j : Nat} (ij : i < j) (jv : j ≤ n) : ¬ R (r i) (r j) := by
  intro e
  have p := push h e (List.replicate (n-1-i) X)
  rw [advance (Nat.le_trans (Nat.le_of_lt ij) jv),advance jv,
      show min n (i+(n-1-i)) = n-1 by omega,show min n (j+(n-1-i)) = n by omega] at p
  have q := h.next p Z
  have l : step n Z (r (n-1)) = r 0 := by
    simp [step,r,X,Z,show n-1≠0 by omega,show n-1≠1 by omega,show n-1≠n by omega]
  have t : step n Z (r n) = side false := by
    simp [step,X,Z,show n≠0 by omega,show n≠1 by omega]
  rw [l,t] at q
  exact h.root Z q

theorem cross {i : Nat} (v : i ≤ n) (b : Bool) : ¬ R (r i) (side b) := by
  intro e
  have p := push h e (List.replicate n X)
  rw [advance v,show min n (i+n) = n by omega] at p
  have toggle (m : Nat) (a : Bool) :
      ∃ t, go (machine n) (side a) (List.replicate m X) = side t := by
    induction m generalizing a with
    | zero => exact ⟨a,rfl⟩
    | succ m ih =>
      rw [List.replicate_succ,go]
      exact ih (!a)
  obtain ⟨a,ea⟩ := toggle n b
  rw [ea] at p
  have z : R (r n) (side false) := by
    cases a with
    | false => exact p
    | true =>
      have q : R (r (min n (n+1))) (side false) := h.next p X
      rwa [show min n (n+1)=n by omega] at q
  have last : step n Y (r n) = r 0 := by
    simp [step,r,X,Y,Z,show n≠0 by omega,show n≠1 by omega]
  have q := h.next z Y
  rw [last] at q
  exact chain hn h (i:=0) (j:=1) (by decide) (by omega) q

theorem irreducible {p t : S} (vp : valid n p) (vt : valid n t) (e : R p t) : p = t := by
  rcases p with i|a <;> rcases t with j|b
  · rcases Nat.lt_trichotomy i j with l|l|l
    · exact (chain hn h l vt e).elim
    · exact congrArg r l
    · exact (chain hn h l vp (h.sym e)).elim
  · exact (cross hn h vp b e).elim
  · exact (cross hn h vt a (h.sym e)).elim
  · cases a <;> cases b <;> try rfl
    · exact (chain hn h (i:=0) (j:=1) (by decide) (by omega) (h.next e Z)).elim
    · exact (chain hn h (i:=0) (j:=1) (by decide) (by omega) (h.next (h.sym e) Z)).elim

omit h

/-- An arbitrary target may emit completely different bits outside
the nine trials. Even allowing update compatibility only up to agreement
of future records, the map must separate every pair of reachable states. -/
theorem no_fold {T : Type} (N : Machine Q T) (f : S → T)
    (ok : Data N (f (r 0)))
    (comm : ∀ i p, valid n p → Same N (f (step n i p)) (N.step i (f p)))
    {p t : S} (vp : valid n p) (vt : valid n t) (e : Same N (f p) (f t)) : p = t := by
  let rel : S → S → Prop := fun a b => valid n a ∧ valid n b ∧ Same N (f a) (f b)
  have a : Admissible n rel := by
    refine ⟨fun ⟨v,w,l⟩ => ⟨w,v,same_symm N l⟩,?_,?_⟩
    · intro x y z i
      exact ⟨closed hn i x,closed hn i y,same_trans N (comm i x z.1)
        (same_trans N (stable N z.2.2 [i]) (same_symm N (comm i y z.2.1)))⟩
    · intro i u
      exact Three.first ok i (same_trans N u.2.2 (comm i _ u.1))
  exact irreducible hn a vp vt ⟨vp,vt,e⟩

theorem distinct {p t : S} (vp : valid n p) (vt : valid n t) :
    Same (machine n) p t ↔ p = t := by
  constructor
  · exact no_fold hn _ id (data hn) (fun _ _ _ => same_refl _ _) vp vt
  · rintro rfl
    exact same_refl _ _

end ChangeQuestion.Ladder
#print axioms ChangeQuestion.Ladder.cases3
#print axioms ChangeQuestion.Ladder.entry
#print axioms ChangeQuestion.Ladder.data
#print axioms ChangeQuestion.Ladder.repeats
#print axioms ChangeQuestion.Ladder.clock
#print axioms ChangeQuestion.Ladder.advance
#print axioms ChangeQuestion.Ladder.closed
#print axioms ChangeQuestion.Ladder.reached
#print axioms ChangeQuestion.Ladder.push
#print axioms ChangeQuestion.Ladder.chain
#print axioms ChangeQuestion.Ladder.cross
#print axioms ChangeQuestion.Ladder.irreducible
#print axioms ChangeQuestion.Ladder.no_fold
#print axioms ChangeQuestion.Ladder.distinct
