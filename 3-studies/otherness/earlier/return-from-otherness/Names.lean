import Order

/-! Ordinary inequality on the entire state set. "No distinguished
names" is expressed as closure of the question family under renaming.
There is no restriction on the state count, question count, arity of
a question, number of states merged, or size of a history. -/
namespace ChangeQuestion.Names
open Return Order
set_option autoImplicit false
variable {S Q : Type} {D : S → S → Bool} {M : Machine Q S}

def Inequality (D : S → S → Bool) := ∀ p t, D p t = false ↔ p = t

open scoped Classical
private noncomputable def swap (a b x : S) : S :=
  if x = a then b else if x = b then a else x

private theorem twice (a b x : S) : swap a b (swap a b x) = x := by
  by_cases e : a = b
  · subst b
    by_cases i : x = a <;> simp [swap,i]
  by_cases i : x = a
  · subst x; simp [swap,Ne.symm e]
  by_cases j : x = b
  · subst x; simp [swap,i]
  simp [swap,i,j]

noncomputable def exchange (law : Inequality D) (a b : S) : Symmetry D where
  act := swap a b
  undo := swap a b
  left := twice a b
  right := twice a b
  keep p t := by
    have eq : swap a b p = swap a b t ↔ p = t :=
      ⟨fun e => (twice a b p).symm.trans ((congrArg (swap a b) e).trans (twice a b t)),
        fun e => congrArg (swap a b) e⟩
    have h : D (swap a b p) (swap a b t) = false ↔ D p t = false := by
      rw [law,law,eq]
    cases u : D (swap a b p) (swap a b t) <;> cases v : D p t <;> simp_all

/-- No two distinct ordered pairs of names can be distinguished by
any invariant relation. The two transpositions need only be renamings. -/
theorem align (law : Inequality D) {a b p t : S} (e : a ≠ b) (d : p ≠ t) :
    ∃ g : Symmetry D, g.act a = p ∧ g.act b = t := by
  let u := exchange law a p
  let v := exchange law (u.act b) t
  have ua : u.act a = p := by simp [u,exchange,swap]
  have ub : p ≠ u.act b := by
    intro h
    exact e ((u.left a).symm.trans ((congrArg u.undo (ua.trans h)).trans (u.left b)))
  have vp : v.act p = p := by simp [v,exchange,swap,ub,d]
  have vt : v.act (u.act b) = t := by simp [v,exchange,swap]
  exact ⟨v.comp u, (congrArg v.act ua).trans vp,vt⟩

theorem no_order (law : Inequality D) : NoOrder D := by
  intro R inv st a b e
  have ne : a ≠ b := fun h => st.1 b (h ▸ e)
  obtain ⟨g,k,l⟩ := align law ne (Ne.symm ne)
  have rev := inv g a b e
  rw [k,l] at rev
  exact st.1 a (st.2 a b a e rev)

/-- If any question moves any state, every distinct target is accessible
in a single step. This is state-dependent controllability. -/
theorem complete (law : Inequality D) (cov : Covariant D M)
    {a : S} {i : Q} (moves : M.step i a ≠ a) {p t : S} (ne : p ≠ t) :
    ∃ q, M.step q p = t := by
  obtain ⟨g,k,l⟩ := align law (Ne.symm moves) ne
  obtain ⟨q,h⟩ := cov g i
  exact ⟨q,by rw [← k,(h a).1,l]⟩

/-- A return requires at most one question even after an arbitrarily
long word. The return can depend on the start and the word. -/
theorem one (law : Inequality D) (cov : Covariant D M) (s : S) (w : List Q) :
    ∃ r : List Q, r.length ≤ 1 ∧ go M s (w ++ r) = s := by
  by_cases e : go M s w = s
  · exact ⟨[],by simp,by simp [e]⟩
  have active : ∃ i a, M.step i a ≠ a := by
    apply Classical.byContradiction
    intro h
    have frozen (i a) : M.step i a = a :=
      Classical.byContradiction fun ne => h ⟨i,a,ne⟩
    apply e
    clear e
    induction w with
    | nil => rfl
    | cons i w ih => rw [go,frozen,ih]
  obtain ⟨i,a,m⟩ := active
  obtain ⟨q,k⟩ := complete law cov m e
  exact ⟨[q],by simp,by rw [Return.append,go,go,k]⟩

theorem returns (law : Inequality D) (cov : Covariant D M) (s : S) : Returns M s :=
  fun w => let ⟨r,_,back⟩ := one law cov s w; ⟨r,back⟩

/-- Supply the exact missing input of the previous Return.fixed result. -/
theorem shared {C : Type} (law : Inequality D) (cov : Covariant D M)
    (ref : Machine Q C) (pool : List C) (s : S)
    (closed : ∀ q c, c ∈ pool → ref.step q c ∈ pool)
    (fits : ∀ w, ∃ c ∈ pool, Agrees M ref s c w) :
    ∃ c ∈ pool, ∀ w, Agrees M ref s c w :=
  Return.fixed M ref s pool (returns law cov s) closed fits

/-- Even repeatable questions merging states fit these assumptions.
Question (i,j) sends i to j. For distinct i,j, both give a zero. -/
noncomputable def merge (D : S → S → Bool) := Order.witness D (fun _ _ => True)

theorem permitted (D : S → S → Bool) :
    Covariant D (merge D) ∧ Local (merge D) :=
  ⟨witness_covariant (fun _ _ _ _ => trivial),witness_local ..⟩

theorem no_uniform_inverse (D : S → S → Bool) {a b : S} (e : a ≠ b) :
    (merge D).step (a,b) a = (merge D).step (a,b) b ∧
    ¬ ∃ r, ∀ p, go (merge D) p ([(a,b)] ++ r) = p := by
  have erased : (merge D).step (a,b) a = (merge D).step (a,b) b := by
    simp [merge,witness,Ne.symm e]
  refine ⟨erased,?_⟩
  rintro ⟨r,back⟩
  apply e
  exact (back a).symm.trans ((congrArg (fun t => go (merge D) t r) erased).trans (back b))

end ChangeQuestion.Names
#print axioms ChangeQuestion.Names.align
#print axioms ChangeQuestion.Names.no_order
#print axioms ChangeQuestion.Names.complete
#print axioms ChangeQuestion.Names.one
#print axioms ChangeQuestion.Names.returns
#print axioms ChangeQuestion.Names.shared
#print axioms ChangeQuestion.Names.permitted
#print axioms ChangeQuestion.Names.no_uniform_inverse
