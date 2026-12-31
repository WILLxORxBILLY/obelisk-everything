import Init
/- Single-edge verification and progress. Lists are stacks, newest entry first. -/
namespace Blueprint18.Walk
set_option autoImplicit false
variable {A : Type} [DecidableEq A]

/- The true infinite answer branch, including a continuation beyond its leaf. -/
variable (target : Nat → A)

def extend (t : Nat → A) (a : A) (p : Nat × Nat) : Nat × Nat :=
  if p.2 = 0 ∧ a = t p.1 then (p.1+1,0) else (p.1,p.2+1)

def split : List A → Nat × Nat
  | [] => (0,0)
  | a::w => extend target a (split w)

/-- A clean verification extends the true path or backtracks one bad symbol. -/
def ordinary (w : List A) :=
  if (split target w).2 = 0 then target (split target w).1 :: w else w.tail

/-- One bad step may push any symbol, pop or hold. -/
inductive Adj : List A → List A → Prop
  | stay (w : List A) : Adj w w
  | push (w : List A) (a : A) : Adj w (a::w)
  | pop (w : List A) (a : A) : Adj (a::w) w

theorem good (w : List A) :
    (split target (ordinary target w)).1 + (split target w).2 =
      (split target w).1 + (split target (ordinary target w)).2 + 1 := by
  unfold ordinary
  split
  · rename_i h
    simp [split,extend,h]
  · rename_i h
    cases w with
    | nil => simp [split] at h
    | cons a w =>
      simp only [List.tail_cons,split,extend] at *
      split
      · rename_i g
        rw [ite_eq_left g] at h
        exact False.elim (h rfl)
      · simp; omega

theorem step (w v : List A) (h : Adj w v) :
    (split target w).1 + (split target v).2 ≤
      (split target v).1 + (split target w).2 + 1 := by
  cases h with
  | stay => omega
  | push w a => simp only [split,extend]; split <;> simp <;> omega
  | pop w a => simp only [split,extend]; split <;> simp <;> omega

inductive Trace : Nat → Nat → List A → Prop
  | start : Trace 0 0 []
  | clean {t f : Nat} {w : List A} : Trace t f w → Trace (t+1) f (ordinary target w)
  | fault {t f : Nat} {w v : List A} : Trace t f w → Adj w v → Trace (t+1) (f+1) v

theorem progress (t f : Nat) (w : List A) (h : Trace target t f w) :
    t + (split target w).2 ≤ (split target w).1 + 2*f := by
  induction h with
  | start => simp [split]
  | @clean t f w _ ih => have := good target w; omega
  | fault _ h ih => have := step target _ _ h; omega

/-- Prefix in chronological order. -/
def prefixPath : Nat → List A
  | 0 => []
  | n+1 => prefixPath n ++ [target n]

theorem lengths (w : List A) : (split target w).1 + (split target w).2 = w.length := by
  induction w with
  | nil => rfl
  | cons a w ih =>
    simp only [split,extend,List.length_cons]
    split <;> simp <;> omega

theorem agrees (w : List A) (n : Nat) (h : n ≤ (split target w).1) :
    w.reverse.take n = prefixPath target n := by
  induction w generalizing n with
  | nil =>
    simp only [split] at h
    have : n = 0 := by omega
    simp [this,prefixPath]
  | cons a w ih =>
    have len := lengths target w
    rw [List.reverse_cons]
    by_cases e : n ≤ (split target w).1
    · rw [List.take_append_of_le_length (by rw [List.length_reverse];omega)]
      exact ih n e
    simp only [split,extend] at h
    split at h
    · rename_i ok
      have hlen : w.length = (split target w).1 := by omega
      have hn : n = (split target w).1+1 := by omega
      have old := ih (split target w).1 (by omega)
      rw [List.take_of_length_le (by rw [List.length_reverse];omega)] at old
      rw [List.take_of_length_le (by simp;omega),hn,prefixPath,old,ok.2]
    · simp at h; contradiction

theorem finish (t f q : Nat) (w : List A) (h : Trace target t f w) (margin : q+2*f < t) :
    q < (split target w).1 ∧ w.reverse.take q = prefixPath target q := by
  have := progress target t f w h
  exact ⟨by omega,agrees target w q (by omega)⟩

/-- The answer comes from the first confirmed leaf extension. An erroneous
    suffix can still exist above it, so we make no claim about the top symbol. -/
theorem answer (t f q : Nat) (w : List A) (h : Trace target t f w)
    (margin : q+2*f < t) (result : A) (receipt : target q = result) :
    w.reverse.take (q+1) = prefixPath target q ++ [result] := by
  have deep := (finish target t f q w h margin).1
  rw [agrees target w (q+1) deep,prefixPath,receipt]

variable {M : Type}

/-- A completed stack can only be extended by a copy of that same decision.
    This condition is needed when reading at the top instead of depth q. -/
inductive Stable (read : List A → Option M) : List A → Prop
  | root : Stable read []
  | push {w : List A} {a : A} : Stable read w →
      (∀ m, read w = some m → read (a::w) = some m) → Stable read (a::w)

theorem top (t f q : Nat) (w : List A) (h : Trace target t f w) (margin : q+2*f < t)
    (read : List A → Option M) (stable : Stable read w) (result : M)
    (leaf : read (prefixPath target q).reverse = some result) : read w = some result := by
  have hgood := (finish target t f q w h margin).1
  clear h
  induction stable with
  | root => simp [split] at hgood
  | @push w a stable inherit ih =>
    apply inherit
    have hq : q ≤ (split target w).1 := by
      simp only [split,extend] at hgood
      split at hgood <;> simp at hgood <;> omega
    by_cases done : q < (split target w).1
    · exact ih done
    have e : q = (split target w).1 := by omega
    have clean : (split target w).2 = 0 := by
      simp only [split,extend] at hgood
      split at hgood
      · exact ‹_ ∧ _›.1
      · simp at hgood; omega
    have len := lengths target w
    have pref := agrees target w q hq
    rw [List.take_of_length_le (by rw [List.length_reverse];omega)] at pref
    rw [← pref,List.reverse_reverse] at leaf
    exact leaf

#print axioms good
#print axioms step
#print axioms progress
#print axioms agrees
#print axioms finish
#print axioms answer
#print axioms top
end Blueprint18.Walk
