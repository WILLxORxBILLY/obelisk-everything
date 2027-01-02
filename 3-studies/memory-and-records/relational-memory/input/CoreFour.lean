import Fifth

/-! Two tests separate the four native futures. Any realization of their
complete change law therefore projects onto the native dynamics. -/
namespace Physical
open ChangeQuestion Return Record Layer
set_option autoImplicit false

abbrev Q := Fin 3
abbrev P := Option Q
abbrev N := Sharp.native
abbrev Word := List Q
abbrev Probe := Word × Word
variable {S : Type} (M : Machine Q S) (s : S)

def rep : P → Word
  | none => []
  | some i => [i]

def state (u : Word) := go N none u
def Law := ∀ w, Agrees M N s none w
def Exact := ∀ w i, M.answer i (go M s w) = N.answer i (state w)
def live := ∀ p, ∃ w, go M s w = p
def small := ∀ u, ∃ p, go M s u = start M s p
def meet (u v : Word) := go M s u = go M s v
def Match (t : Probe) := meet M s t.1 t.2 ↔ state t.1 = state t.2
def tag (x : S) := (diff M x 0 1, diff M x 1 2)

theorem base (p : P) : state (rep p) = p := by cases p <;> rfl
theorem init (p : P) : go M s (rep p) = start M s p := by cases p <;> rfl
theorem back : ∀ i p, N.step i (N.step i p) = p := by
  simp only [Option.forall]; decide +kernel

theorem exact_law (e : Exact M s) : Law M s := by
  intro w u i j _ _
  have f := e (u ++ [i]) j
  unfold state at *
  rw [Return.append, Return.append] at f
  exact (congrArg (fun b => xor b (M.answer j (M.step i (go M s u)))) (e u i)).trans (congrArg (xor _) f)

theorem inputs (h : Law M s) : Data M s := by
  have a (u : Word) (i j : Q) : diff M (go M s u) i j = diff N (state u) i j :=
    h _ u i j [] rfl
  constructor
  · intro i
    exact (a [] i i).trans (Fifth.both.1.twice i)
  · intro i j k x y z
    obtain ⟨e,f,g⟩ := Fifth.both.1.cycle i j k x y z
    exact ⟨(a [] i j).trans e,(a [i] j k).trans f,(a [i,j] k i).trans g⟩

theorem separate : ∀ p q, tag N p = tag N q → p = q := by
  simp only [Option.forall]; decide +kernel

def decode (x : S) : P :=
  if tag M x = tag N none then none
  else if tag M x = tag N (some 0) then some 0
  else if tag M x = tag N (some 1) then some 1 else some 2

theorem project (h : Law M s) (u : Word) : decode M (go M s u) = state u := by
  have eq : tag M (go M s u) = tag N (state u) :=
    Prod.ext (h _ u 0 1 [] rfl) (h _ u 1 2 [] rfl)
  have inv : ∀ p, decode N p = p := by simp only [Option.forall]; decide +kernel
  unfold decode; rw [eq]; exact inv _

theorem onto (h : Law M s) (p : P) : ∃ u, decode M (go M s u) = p :=
  ⟨rep p,(project M s h _).trans (base p)⟩

theorem update (h : Law M s) (u : Word) (i : Q) :
    decode M (M.step i (go M s u)) = N.step i (decode M (go M s u)) := by
  rw [project M s h]
  have e := project M s h (u ++ [i])
  unfold state at *
  rw [Return.append, Return.append] at e
  exact e

theorem kernel (h : Law M s) (u v : Word) :
    Same M (go M s u) (go M s v) ↔ state u = state v := by
  constructor
  · intro eq
    have e : tag M (go M s u) = tag M (go M s v) :=
      Prod.ext (eq _ [] 0 1 [] rfl) (eq _ [] 1 2 [] rfl)
    rw [← project M s h u, ← project M s h v]
    unfold decode; rw [e]
  · intro eq w
    have a := (cut u w (h _)).2
    have b := (cut v w (h _)).2
    unfold state at eq
    rw [eq] at a
    exact fun t i j r f => (a t i j r f).trans (b t i j r f).symm

def check (i j : Q) : Probe := ([i,j], rep (state [i,j]))

theorem first_layer : small M s ↔ Filled M s := by
  constructor
  · intro h i j; exact h [i,j]
  · intro h u; exact ⟨_,Layer.path h none u⟩

theorem test (d : Data M s) : small M s ↔ ∀ i j, Match M s (check i j) := by
  have expected (i j : Q) : Match M s (check i j) ↔
      two M s i j = start M s (state [i,j]) := by
    simp only [Match, check, base, meet, init, iff_true]
    rfl
  rw [first_layer]
  constructor
  · intro full i j
    apply (expected i j).2
    by_cases e : i = j
    · subst j
      have z : state [i,i] = none := back i none
      rw [z]; exact Layer.exit d (x := 0) (y := 1) (z := 2) (by decide) (by decide) (by decide) full i
    · have rule : ∀ a b : Q, a ≠ b → a ≠ Sharp.third b a ∧ b ≠ Sharp.third b a ∧
          state [a,b] = some (Sharp.third b a) := by decide +kernel
      obtain ⟨a,b,c⟩ := rule i j e
      rw [c]; exact Layer.cross d full e b a
  · intro h i j
    exact ⟨_,(expected i j).1 (h i j)⟩

theorem four (d : Data M s) : Function.Injective (start M s) ∧
    (∀ p, ∃ w, go M s w = start M s p) := Fifth.at_least_four d

end Physical
#print axioms Physical.exact_law
#print axioms Physical.inputs
#print axioms Physical.project
#print axioms Physical.onto
#print axioms Physical.update
#print axioms Physical.kernel
#print axioms Physical.first_layer
#print axioms Physical.test
#print axioms Physical.four
