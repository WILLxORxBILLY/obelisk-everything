import Profile

/-! The Eight Futures Theorem. The canonical eight profiles are the
observable futures of one repeatable instrument. This construction
fills in unmeasured bits. The evidence alone leaves those bits open. -/
namespace ChangeQuestion.Realize
open Return Record Conflict Boundary Graph Profile
set_option autoImplicit false

def table (p : State) (i j : I) := match p with
  | .root => decide (i ≠ j)
  | .first k => decide (i ≠ j ∧ i ≠ k ∧ j ≠ k)
  | .last k => decide (i ≠ j ∧ i = k)
  | .empty => false

abbrev Point := State × (I → Bool)
def initial : Point := (.root,fun _ => false)

def machine : Machine I Point where
  answer i p := p.2 i
  step i p := (Profile.next p.1 i,fun j => xor (p.2 i) (table p.1 i j))

theorem measured (p : Point) (i j : I) : diff machine p i j = table p.1 i j := by
  change xor (p.2 i) (xor (p.2 i) _) = _
  simp

theorem repeats (i : I) (p : Point) : machine.answer i (machine.step i p) = machine.answer i p := by
  have h : table p.1 i i = false := by cases p.1 <;> simp [table]
  change xor (p.2 i) (table p.1 i i) = p.2 i
  rw [h,Bool.xor_false]

theorem path (u w : Word) (p : Point) (h : p.1 = code u) :
    (go machine p w).1 = code (u ++ w) := by
  induction w generalizing u p with
  | nil => simpa [go] using h
  | cons i w ih =>
    have e : (machine.step i p).1 = code (u ++ [i]) := by rw [advance,← h]; rfl
    simpa [go] using ih _ _ e

theorem reaches (w : Word) : (go machine initial w).1 = code w :=
  path [] w initial rfl

theorem reads : Reads Nine machine initial := by
  intro u i j b e
  rw [measured,reaches]
  cases e with
  | twice => simp [code,table]
  | first _ _ _ a _ _ => simp [code,table,a]
  | mid _ _ _ a b c => simp [code,table,b,Ne.symm a,Ne.symm c]
  | last _ _ _ a b _ => simp [code,table,a,Ne.symm b]

/-- Each pair of profiles is separated by some two-letter test. -/
theorem separates (p t : State) : p ≠ t → ∃ i j, table p i j ≠ table t i j := by
  cases p <;> cases t <;> decide +revert +kernel

theorem identified (u v : Word) :
    Same machine (go machine initial u) (go machine initial v) ↔ code u = code v := by
  constructor
  · intro h
    by_cases e : code u = code v
    · exact e
    obtain ⟨i,j,d⟩ := separates _ _ e
    have c := h [i,j] [] i j [] rfl
    rw [go,go,measured,measured,reaches,reaches] at c
    exact (d c).elim
  · intro e w z i j _ _
    rw [measured,measured,path _ _ _ (reaches u),path _ _ _ (reaches v)]
    suffices (code (u ++ z)) = code (v ++ z) by rw [this]
    let p : Point := (code u,fun _ => false)
    exact (path _ z p rfl).symm.trans (path _ _ p e)

/-- Explicit certificate for the 000 initial row and the table above. -/
def word : Fin 15 → Word
  | 0 => []
  | 1 => [0]
  | 2 => [1]
  | 3 => [2]
  | 4 => [0,0]
  | 5 => [0,1]
  | 6 => [0,2]
  | 7 => [1,0]
  | 8 => [1,2]
  | 9 => [2,0]
  | 10 => [2,1]
  | 11 => [0,1,0]
  | 12 => [0,1,1]
  | 13 => [0,2,2]
  | _ => [1,0,0]

def label (a : Fin 15) := go machine initial (word a)
def key (p : Point) := (p.1,p.2 0,p.2 1,p.2 2)

theorem reflects {p t : Point} (e : key p = key t) : p = t := by
  simp only [key,Prod.mk.injEq] at e
  apply Prod.ext e.1
  funext i
  have f : ∀ k : I, k=0 ∨ k=1 ∨ k=2 := by decide
  rcases f i with rfl|rfl|rfl
  · exact e.2.1
  · exact e.2.2.1
  · exact e.2.2.2

set_option maxHeartbeats 2000000 in
theorem fifteen : Function.Injective label ∧
    ∀ p, (∃ w, go machine initial w = p) ↔ ∃ i, label i = p := by
  have unique : ∀ a b : Fin 15, key (label a) = key (label b) → a = b := by decide +kernel
  have stop : ∀ a : Fin 15, ∀ i, ∃ b, key (machine.step i (label a)) = key (label b) := by
    decide +kernel
  have closed (w : Word) (a : Fin 15) : ∃ b, label b = go machine (label a) w := by
    induction w generalizing a with
    | nil => exact ⟨a,rfl⟩
    | cons i w ih =>
      obtain ⟨b,e⟩ := stop a i
      rw [go,reflects e]
      exact ih b
  refine ⟨fun a b e => unique a b (congrArg _ e),fun p => ⟨?_,?_⟩⟩
  · rintro ⟨w,rfl⟩
    exact closed w 0
  · rintro ⟨i,rfl⟩
    exact ⟨word i,rfl⟩

end ChangeQuestion.Realize
#print axioms ChangeQuestion.Realize.measured
#print axioms ChangeQuestion.Realize.repeats
#print axioms ChangeQuestion.Realize.path
#print axioms ChangeQuestion.Realize.reaches
#print axioms ChangeQuestion.Realize.reads
#print axioms ChangeQuestion.Realize.separates
#print axioms ChangeQuestion.Realize.identified
#print axioms ChangeQuestion.Realize.reflects
#print axioms ChangeQuestion.Realize.fifteen
