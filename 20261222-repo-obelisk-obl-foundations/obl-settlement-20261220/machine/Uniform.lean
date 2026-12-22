import Init
set_option autoImplicit false

/- A separate realization with a fresh blank on demand and one active head.
   No import of any archived theorem, executable or Obelisk project. -/
namespace Uniform
variable {n : Nat}

inductive Query (n : Nat) where
  | unit | head | here (q : Fin n)
  | other (p q : Query n) | change (p q : Query n)
open Query

def eval (s : Fin n) (b : Bool) : Query n → Bool
  | unit => true
  | head => b
  | here q => decide (s = q)
  | other x y => eval s b x ^^ eval s b y
  | change x y => eval s b x && eval s b y

def constQ (b : Bool) : Query n := if b then unit else other unit unit

def term (f : Fin n → Bool → Bool) (q : Fin n) : Query n :=
  change (here q)
    (other (change head (constQ (f q true)))
           (change (other unit head) (constQ (f q false))))

def sumQ (f : Fin n → Bool → Bool) : List (Fin n) → Query n
  | [] => other unit unit
  | i :: is => other (term f i) (sumQ f is)

def emit (f : Fin n → Bool → Bool) := sumQ f (List.finRange n)

theorem const_ok (s : Fin n) (b a : Bool) : eval s b (constQ a) = a := by
  cases a <;> rfl
theorem term_ok (f : Fin n → Bool → Bool) (s i : Fin n) (b : Bool) :
    eval s b (term f i) = if s = i then f s b else false := by
  by_cases h : s = i
  · subst i; cases b <;> simp [term, eval, const_ok]
  · simp [term, eval, h]
theorem sum_ok (f : Fin n → Bool → Bool) (s : Fin n) (b : Bool)
    (l : List (Fin n)) (h : l.Nodup) :
    eval s b (sumQ f l) = if s ∈ l then f s b else false := by
  induction l with
  | nil => simp [sumQ, eval]
  | cons i is ih =>
    have h' := List.nodup_cons.mp h
    rw [sumQ, eval, term_ok, ih h'.2]
    by_cases e : s = i
    · subst i; simp [h'.1]
    · simp [e]
theorem emit_ok (f : Fin n → Bool → Bool) (s : Fin n) (b : Bool) :
    eval s b (emit f) = f s b := by
  rw [emit, sum_ok _ _ _ _ (List.nodup_finRange n)]
  simp

structure Rule (n : Nat) where
  next : Fin n
  write : Bool
  right : Bool
abbrev Machine (n : Nat) := Fin n → Bool → Option (Rule n)
structure Bank (n : Nat) where
  run : Query n
  write : Query n
  right : Query n
  target : Fin n → Query n

def compile (m : Machine n) : Bank n :=
  ⟨emit fun s b => (m s b).isSome,
   emit fun s b => ((m s b).map Rule.write).getD false,
   emit fun s b => ((m s b).map Rule.right).getD false,
   fun j => emit fun s b => ((m s b).map (fun r => decide (r.next = j))).getD false⟩

-- Decoder uses only the bank and the local preparation.
def read (c : Bank n) (s : Fin n) (b : Bool) : Option (Rule n) :=
  if eval s b c.run then
    ((List.finRange n).find? (fun j => eval s b (c.target j))).map
      (fun j => ⟨j, eval s b c.write, eval s b c.right⟩)
  else none

theorem locate (q : Fin n) (l : List (Fin n)) (h : q ∈ l) :
    l.find? (fun j => decide (q = j)) = some q := by
  induction l with
  | nil => contradiction
  | cons i is ih =>
    by_cases e : q = i
    · subst i; simp
    · simp [e, ih (by simpa [e] using h)]

theorem control (m : Machine n) (s : Fin n) (b : Bool) :
    read (compile m) s b = m s b := by
  cases e : m s b with
  | none => simp [compile, read, emit_ok, e]
  | some r =>
    have h := locate r.next (List.finRange n) (List.mem_finRange r.next)
    simp [compile, read, emit_ok, e, h]

-- Source tape is the current symbol and two total half-lines.
structure Tape (α : Type) (n : Nat) where
  q : Fin n
  b : Bool
  lefts : α
  rights : α
abbrev Source (n : Nat) := Tape (Nat → Bool) n
abbrev Store (n : Nat) := Tape (List Bool) n

def expose (l : List Bool) (i : Nat) : Bool := l.getD i false
def decode (x : Store n) : Source n :=
  ⟨x.q,x.b,expose x.lefts,expose x.rights⟩

def push (b : Bool) (l : Nat → Bool) : Nat → Bool
  | 0 => b
  | i+1 => l i

def move (x : Source n) (r : Rule n) : Source n :=
  if r.right then ⟨r.next,x.rights 0,push r.write x.lefts,fun i => x.rights (i+1)⟩
  else ⟨r.next,x.lefts 0,fun i => x.lefts (i+1),push r.write x.rights⟩

def pass (x : Store n) (r : Rule n) : Store n :=
  if r.right then ⟨r.next,x.rights.headD false,r.write :: x.lefts,x.rights.tail⟩
  else ⟨r.next,x.lefts.headD false,x.lefts.tail,r.write :: x.rights⟩

theorem head_ok (l : List Bool) : l.head?.getD false = expose l 0 := by cases l <;> rfl
theorem tail_ok (l : List Bool) :
    expose l.tail = fun i => expose l (i+1) := by
  funext i; cases l <;> simp [expose]
theorem push_ok (l : List Bool) (b : Bool) :
    expose (b::l) = push b (expose l) := by
  funext i; cases i <;> simp [expose,push]
theorem pass_ok (x : Store n) (r : Rule n) :
    decode (pass x r) = move (decode x) r := by
  cases e : r.right <;> simp [decode,pass,move,e,head_ok,tail_ok,push_ok]

def original (m : Machine n) (x : Source n) := (m x.q x.b).map (move x)
def compiled (c : Bank n) (x : Store n) := (read c x.q x.b).map (pass x)
theorem one_step (m : Machine n) (x : Store n) :
    (compiled (compile m) x).map decode = original m (decode x) := by
  unfold compiled original
  rw [control]
  change _ = (m x.q x.b).map (move (decode x))
  cases m x.q x.b <;> simp [pass_ok]

def after {α : Type} (step : α → Option α) : Nat → α → Option α
  | 0, x => some x
  | k+1, x => (step x).bind (after step k)

theorem every_prefix (m : Machine n) (k : Nat) (x : Store n) :
    (after (compiled (compile m)) k x).map decode = after (original m) k (decode x) := by
  induction k generalizing x with
  | zero => rfl
  | succ k ih =>
    rw [after, after, ← one_step]
    cases compiled (compile m) x with
    | none => rfl
    | some y => exact ih y

theorem halt_iff (m : Machine n) (x : Store n) (k : Nat) :
    after (compiled (compile m)) k x = none ↔ after (original m) k (decode x) = none := by
  rw [← every_prefix]; simp

theorem growth (x : Store n) (r : Rule n) :
    (pass x r).lefts.length + (pass x r).rights.length ≤
    x.lefts.length + x.rights.length + 1 := by
  cases e : r.right <;> simp [pass,e] <;> omega
end Uniform
#print axioms Uniform.control
#print axioms Uniform.one_step
#print axioms Uniform.every_prefix
#print axioms Uniform.halt_iff
#print axioms Uniform.growth

