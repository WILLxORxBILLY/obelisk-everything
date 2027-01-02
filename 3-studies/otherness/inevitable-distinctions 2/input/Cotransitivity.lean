import Conflict
import Parity
import Three

/-! The Cotransitivity Theorem. An intrinsic criterion for the existence
of a coarsest observable partition using only forced distinctions. -/
namespace ChangeQuestion.Boundary
open Return Record Merge Conflict
set_option autoImplicit false
variable {Q : Type} (E : Data Q)

def Can (u v : List Q) : Prop :=
  ∃ (S : Type) (M : Machine Q S) (s : S), Reads E M s ∧ Same M (go M s u) (go M s v)

def Apart (u v : List Q) := ¬ Can E u v
def Co := ∀ u v w, Apart E u w → Apart E u v ∨ Apart E v w

def Greatest : Prop :=
  ∃ (S : Type) (M : Machine Q S) (s : S), Reads E M s ∧
    ∀ u v, Same M (go M s u) (go M s v) ↔ Can E u v

theorem forced_by_data (u v : List Q) :
    Apart E u v ↔ Clash E (fun p q => p = u ∧ q = v) := by
  rw [← forced E u v]
  exact ⟨fun no S M s r e => no ⟨S,M,s,r,e⟩,
    by rintro f ⟨S,M,s,r,e⟩; exact f S M s r e⟩

theorem fold (consistent : ∃ (S : Type) (M : Machine Q S) (s : S), Reads E M s)
    (co : Co E) {u v : List Q} (h : Close (Can E) u v) : Can E u v := by
  induction h with
  | base h => exact h
  | refl u =>
    obtain ⟨S,M,s,r⟩ := consistent
    exact ⟨_,M,s,r,same_refl _ _⟩
  | symm _ ih =>
    obtain ⟨S,M,s,r,e⟩ := ih
    exact ⟨_,M,s,r,same_symm _ e⟩
  | trans _ _ a b =>
    apply Classical.byContradiction
    intro no
    exact (co _ _ _ no).elim (fun h => h a) (fun h => h b)
  | step i _ ih =>
    obtain ⟨S,M,s,r,e⟩ := ih
    refine ⟨_,M,s,r,?_⟩
    rw [Return.append,Return.append]
    exact stable _ e _

theorem exists_iff (consistent : ∃ (S : Type) (M : Machine Q S) (s : S), Reads E M s) :
    Greatest E ↔ Co E := by
  constructor
  · rintro ⟨S,M,s,r,f⟩ u v w no
    by_cases h : Can E u v
    · exact .inr (fun e => no ((f u w).mp (same_trans M ((f u v).mpr h) ((f v w).mpr e))))
    · exact .inl h
  · intro co
    have safe : ¬ Clash E (Can E) := by
      rintro ⟨u,v,i,j,c,a,b⟩
      obtain ⟨S,M,s,r,e⟩ := fold E consistent co c
      have d := e [i,j] [] i j [] rfl
      rw [go,go,r _ _ _ _ a,r _ _ _ _ b] at d
      contradiction
    obtain ⟨S,M,s,r,h⟩ := (criterion E (Can E)).mpr safe
    exact ⟨_,M,s,r,fun u v => ⟨fun e => ⟨_,M,s,r,e⟩,h _ _⟩⟩

/-- Every failure has finite support, even if the evidence and requested
mergers are specified by infinite predicates. -/
theorem finite_obstruction (H : Links Q) :
    ¬ Fits E H ↔ Parity.Supported E H (fun F G => ¬ Fits F G) := by
  constructor
  · intro fail
    have bad := Classical.byContradiction (mt (criterion E H).mpr fail)
    obtain ⟨u,v,i,j,h,t,f⟩ := bad
    obtain ⟨xs,a,b⟩ := Parity.support_raw (E := E) h
    refine ⟨.read u i j true :: .read v i j false :: xs,?_,?_⟩
    · intro x hx
      rcases List.mem_cons.mp hx with e|e
      · subst x; exact t
      rcases List.mem_cons.mp e with e|e
      · subst x; exact f
      exact a x e
    · intro F G k ok
      exact necessary F G ok ⟨u,v,i,j,b F G (fun l m =>
        k l (List.mem_cons_of_mem _ (List.mem_cons_of_mem _ m))),k _ List.mem_cons_self,
        k _ (List.mem_cons_of_mem _ List.mem_cons_self)⟩
  · rintro ⟨_,a,b⟩
    exact b E H a

abbrev I := Fin 3
abbrev X : I := 0
inductive Nine : Data I where
  | twice (i : I) : Nine [] i i false
  | first (i j k : I) : i ≠ j → j ≠ k → i ≠ k → Nine [] i j true
  | mid (i j k : I) : i ≠ j → j ≠ k → i ≠ k → Nine [i] j k true
  | last (i j k : I) : i ≠ j → j ≠ k → i ≠ k → Nine [i,j] k i false

theorem given {S : Type} (M : Machine I S) (s : S) :
    Reads Nine M s ↔ Layer.Data M s := by
  constructor
  · intro r
    exact ⟨fun i => r _ _ _ _ (.twice i),fun i j k a b c =>
      ⟨r _ _ _ _ (.first i j k a b c),r _ _ _ _ (.mid i j k a b c),
        r _ _ _ _ (.last i j k a b c)⟩⟩
  · intro d u i j t h
    cases h with
    | twice => exact d.twice _
    | first i j k a b c => exact (d.cycle i j k a b c).1
    | mid i j k a b c => exact (d.cycle _ _ _ a b c).2.1
    | last i j k a b c => exact (d.cycle _ _ _ a b c).2.2

/-- The first X visits a separate copy. Repeating X there keeps that
copy. A crossing into ordinary X still uses the original return rule. -/
def split : Machine I (Option (Option I)) where
  answer i p := Sharp.read i (p.getD (some X))
  step i p := match p with
    | none => if i=X then none else some (Sharp.native.step i (some X))
    | some none => if i=X then none else some (some i)
    | some (some j) => some (Sharp.native.step i (some j))

theorem split_ok : Reads Nine split (some none) ∧
    ∀ i p, split.answer i (split.step i p) = split.answer i p := by
  rw [given]
  constructor
  · constructor <;> decide +kernel
  · simp only [Option.forall]; decide +kernel

theorem fork : Can Nine [] [X,X] ∧ Can Nine [X,X] [X] ∧ Apart Nine [] [X] := by
  refine ⟨⟨_,Sharp.native,none,(given _ _).mpr Fifth.both.1,?_⟩,
    ⟨_,split,some none,split_ok.1,?_⟩,?_⟩
  · exact same_refl _ _
  · exact same_refl _ _
  · rintro ⟨S,M,s,r,e⟩
    exact Three.first ((given M s).mp r) X e

theorem no_greatest : ¬ Greatest Nine := by
  intro ok
  have d := (exists_iff Nine ⟨_,_,_,split_ok.1⟩).mp ok [] [X,X] [X] fork.2.2
  exact d.elim (fun f => f fork.1) (fun f => f fork.2.1)

end ChangeQuestion.Boundary
#print axioms ChangeQuestion.Boundary.forced_by_data
#print axioms ChangeQuestion.Boundary.fold
#print axioms ChangeQuestion.Boundary.exists_iff
#print axioms ChangeQuestion.Boundary.finite_obstruction
#print axioms ChangeQuestion.Boundary.given
#print axioms ChangeQuestion.Boundary.split_ok
#print axioms ChangeQuestion.Boundary.fork
#print axioms ChangeQuestion.Boundary.no_greatest
