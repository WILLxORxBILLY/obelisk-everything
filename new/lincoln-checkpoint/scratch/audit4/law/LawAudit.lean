/-
LawAudit.lean -- audit 4, part 2. What L1 to L3 rest on. Lean 4.15.0 core only. No `sorry`, no axioms of its own.
The grammar `Q` and `eval` are copied from LawReads.lean.
-/
namespace LawAudit
inductive Q (K : Type) | input (a b : K) | other (p q : Q K) | change (p q : Q K)
def eval {K I : Type} (D : I → I → Bool) (at_ : K → I) : Q K → Bool
  | .input a b => D (at_ a) (at_ b)
  | .other p q => xor (eval D at_ p) (eval D at_ q)
  | .change p q => eval D at_ p && eval D at_ q
def pair {I : Type} (i j : I) : Bool → I := fun b => if b then j else i
/-- a law of performing, in general: a function of the state (how many items, their comparisons) and the pair -/
abbrev Rule := (I : Type) → (I → I → Bool) → I → I → Bool

/-- **A. A family of expressions, one for each state, can read the state in any way at all.**
"Perform the other pairs, but only in states that pass the test P" is written with two expressions of the grammar. -/
def fam {S : Type} (P : S → Bool) (s : S) : Q Bool := if P s then .input false true else .other (.input false true) (.input false true)
theorem family_reads_state {S : Type} (P : S → Bool) (s : S) {I : Type} (D : I → I → Bool) (i j : I) :
    eval D (pair i j) (fam P s) = (P s && D i j) := by
  unfold fam
  cases P s
  · show xor (D i j) (D i j) = false; cases D i j <;> rfl
  · rfl
/-- so "only while fewer than four are present" is such a family, over states given by their list of items -/
theorem family_counts {I : Type} (D : I → I → Bool) (present : List I) (i j : I) :
    eval D (pair i j) (fam (fun s : List I => decide (s.length < 4)) present) = (decide (present.length < 4) && D i j) :=
  family_reads_state (fun s : List I => decide (s.length < 4)) present D i j

/-- **B. "Does not see the company" and "is a law of the pair alone" are the same statement.** No grammar is used.
If a rule gives the pair the same answer in any company as it gives the two alone, then it is one of four: a yes or no for silent pairs, a yes or no for other pairs. -/
def Unseen (R : Rule) : Prop := ∀ (I : Type) (D : I → I → Bool) (i j : I), R I D i j = R Bool (fun a b => D (pair i j a) (pair i j b)) false true
theorem unseen_is_pair_law (R : Rule) (u : Unseen R) : ∃ onOther onSilent : Bool, ∀ (I : Type) (D : I → I → Bool), (∀ i, D i i = false) → (∀ i j, D i j = D j i) →
    ∀ i j, R I D i j = if D i j then onOther else onSilent := by
  refine ⟨R Bool (fun a b => a != b) false true, R Bool (fun _ _ => false) false true, fun I D s y i j => ?_⟩
  rw [u I D i j]
  cases o : D i j
  · have : (fun a b => D (pair i j a) (pair i j b)) = fun _ _ => false := by
      funext a b; cases a <;> cases b <;> simp [pair, s, o, y j i]
    rw [this]; rfl
  · have : (fun a b => D (pair i j a) (pair i j b)) = fun a b => a != b := by
      funext a b; cases a <;> cases b <;> simp [pair, s, o, y j i]
    rw [this]; rfl
/-- and every law of the grammar in the pair's own anchors is unseen, so the two say the same -/
theorem pair_law_is_unseen (q : Q Bool) : Unseen (fun _ D i j => eval D (pair i j) q) := by
  intro I D i j
  show eval D (pair i j) q = eval (fun a b => D (pair i j a) (pair i j b)) (pair false true) q
  induction q with
  | input a b => cases a <;> cases b <;> rfl
  | other p q x y => simp only [eval, x, y]
  | change p q x y => simp only [eval, x, y]

/-- **C. With the constant 1 (a word of the language: `bit`), "a step happens" no longer gives any positive comparison.** -/
inductive Q1 (K : Type) | input (a b : K) | bit (b : Bool) | other (p q : Q1 K) | change (p q : Q1 K)
def eval1 {K I : Type} (D : I → I → Bool) (at_ : K → I) : Q1 K → Bool
  | .input a b => D (at_ a) (at_ b)
  | .bit b => b
  | .other p q => xor (eval1 D at_ p) (eval1 D at_ q)
  | .change p q => eval1 D at_ p && eval1 D at_ q
theorem silent_law {I : Type} (D : I → I → Bool) (i j : I) : eval1 D (pair i j) (.other (.bit true) (.input false true)) = !D i j := by
  show xor true (D i j) = _; cases D i j <;> rfl

/-- **D. The project's own judgment `covers` runs over everything present, so it sees company.**
`covers` over a list of items: any two present items that a reads alike, b reads alike. -/
def covers {I : Type} (D : I → I → Bool) (present : List I) (a b : I) : Bool :=
  present.all fun x => present.all fun y => !(D a x == D a y) || (D b x == D b y)
def two (i j : Fin 2) : Bool := i != j
def four (i j : Fin 4) : Bool := (if i.val < 2 then i.val else 2) != (if j.val < 2 then j.val else 2)
theorem covers_sees_company : covers two [0, 1] 0 1 = true ∧ covers four [0, 1, 2, 3] 0 1 = false := by decide

/-- **E. "Meaning" already looks at the company.** F3: an item's profile is its answers over all probes. "Same meaning" can change when company comes. -/
def sameMeaning {I : Type} (D : I → I → Bool) (present : List I) (i j : I) : Bool := present.all fun x => D i x == D j x
def three (i j : Fin 3) : Bool := (i.val = 0 && j.val = 2) || (i.val = 2 && j.val = 0)
theorem meaning_sees_company : sameMeaning three [0, 1] 0 1 = true ∧ sameMeaning three [0, 1, 2] 0 1 = false := by decide
#print axioms family_counts
#print axioms unseen_is_pair_law
#print axioms pair_law_is_unseen
#print axioms silent_law
#print axioms covers_sees_company
#print axioms meaning_sees_company
end LawAudit
