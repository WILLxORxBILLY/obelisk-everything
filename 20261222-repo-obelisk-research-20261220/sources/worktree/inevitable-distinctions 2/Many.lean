import Flat

/-! The First Name Theorem. For a menu containing four different
questions, every ordered crossing ij with i ≠ j has the same forced
distinctions as all crossings beginning with i. Singles other than i
separate from it. The resulting rows support online updates. -/
namespace ChangeQuestion.Many
open Return Record Conflict Boundary Overlap
set_option autoImplicit false

variable {Q : Type}
inductive Trials : Data Q where
  | twice (i : Q) : Trials [] i i false
  | first (i j k : Q) : i ≠ j → j ≠ k → i ≠ k → Trials [] i j true
  | mid (i j k : Q) : i ≠ j → j ≠ k → i ≠ k → Trials [i] j k true
  | last (i j k : Q) : i ≠ j → j ≠ k → i ≠ k → Trials [i,j] k i false

theorem given {S : Type} (M : Machine Q S) (s : S) :
    Reads Trials M s ↔ Layer.Data M s := by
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

inductive Forward : List Q → List Q → Prop where
  | first (i : Q) : Forward [] [i]
  | second {i j : Q} : i ≠ j → Forward [] [i,j]
  | side {r i j : Q} : i ≠ j → r ≠ i → Forward [r] [i,j]

def Edge (u v : List Q) := Forward u v ∨ Forward v u

variable {u v w r : List Q}
theorem reverse (h : Edge u v) : Edge v u := Or.symm h

variable {f : Fin 4 → Q} (inj : Function.Injective f)

include inj in
theorem outside (i j r : Q) : ∃ k, i ≠ k ∧ j ≠ k ∧ r ≠ k := by
  have z01 : f 0 ≠ f 1 := fun h => (by decide : (0 : Fin 4) ≠ 1) (inj h)
  have z02 : f 0 ≠ f 2 := fun h => (by decide : (0 : Fin 4) ≠ 2) (inj h)
  have z03 : f 0 ≠ f 3 := fun h => (by decide : (0 : Fin 4) ≠ 3) (inj h)
  have z12 : f 1 ≠ f 2 := fun h => (by decide : (1 : Fin 4) ≠ 2) (inj h)
  have z13 : f 1 ≠ f 3 := fun h => (by decide : (1 : Fin 4) ≠ 3) (inj h)
  have z23 : f 2 ≠ f 3 := fun h => (by decide : (2 : Fin 4) ≠ 3) (inj h)
  by_cases a : i ≠ f 0 ∧ j ≠ f 0 ∧ r ≠ f 0
  · exact ⟨_,a⟩
  by_cases b : i ≠ f 1 ∧ j ≠ f 1 ∧ r ≠ f 1
  · exact ⟨_,b⟩
  by_cases c : i ≠ f 2 ∧ j ≠ f 2 ∧ r ≠ f 2
  · exact ⟨_,c⟩
  exact ⟨f 3,by grind⟩

include inj in
theorem direct (h : Forward u v) : Apart Trials u v := by
  cases h with
  | first i =>
    obtain ⟨j,a,_,_⟩ := outside inj i i i
    obtain ⟨k,b,c,_⟩ := outside inj i j j
    exact Overlap.forced Trials (move [] [i] [j]) ⟨k,i,.inl
      ⟨.mid j k i c (Ne.symm b) (Ne.symm a),.last i j k a c b⟩⟩
  | @second i j a =>
    obtain ⟨k,b,c,_⟩ := outside inj i j j
    exact Overlap.forced Trials (.base ⟨rfl,rfl⟩) ⟨k,i,.inl
      ⟨.first k i j (Ne.symm b) a (Ne.symm c),.last i j k a c b⟩⟩
  | @side p i j a d =>
    obtain ⟨k,b,c,e⟩ := outside inj i j p
    exact Overlap.forced Trials (.base ⟨rfl,rfl⟩) ⟨k,i,.inl
      ⟨.mid p k i e (Ne.symm b) d,.last i j k a c b⟩⟩

theorem sign {i j : Q} (a : Trials u i j true) (b : Trials v i j false) :
    ∃ k, j ≠ k ∧ v = [j,k] ∧ (u=[] ∨ ∃ p, p ≠ j ∧ u=[p]) := by
  cases b with
  | twice =>
    cases a with
    | first _ _ _ h _ _ => contradiction
    | mid _ _ _ _ h _ => contradiction
  | last l k p e f g =>
    refine ⟨k,e,rfl,?_⟩
    cases a with
    | first => exact .inl rfl
    | mid q _ _ _ _ d => exact .inr ⟨q,d,rfl⟩

theorem shape (a : Opposite Trials u v) :
    (∃ i j, i ≠ j ∧ v=[i,j] ∧ (u=[] ∨ ∃ p, p ≠ i ∧ u=[p])) ∨
    (∃ i j, i ≠ j ∧ u=[i,j] ∧ (v=[] ∨ ∃ p, p ≠ i ∧ v=[p])) := by
  obtain ⟨i,j,⟨a,b⟩|⟨a,b⟩⟩ := a
  · exact .inl ⟨j,sign a b⟩
  · exact .inr ⟨j,sign b a⟩

theorem ends {i j : Q} (d : i ≠ j) (a : v ++ w = [i,j])
    (b : u ++ w = [] ∨ ∃ p, p ≠ i ∧ u ++ w = [p]) : Forward u v := by
  cases w with
  | nil =>
    simp only [List.append_nil] at a b
    subst v
    rcases b with rfl|⟨p,e,rfl⟩
    · exact .second d
    · exact .side d e
  | cons t w =>
    have h := congrArg List.length a
    simp only [List.length_append,List.length_cons,List.length_nil] at h
    obtain ⟨p,_,e⟩ := b.resolve_left (by simp)
    have l := congrArg List.length e
    simp only [List.length_append,List.length_cons,List.length_nil] at l
    obtain rfl : u = [] := List.length_eq_zero_iff.mp (by omega)
    obtain rfl : w = [] := List.length_eq_zero_iff.mp (by omega)
    cases v with
    | nil => simp at a
    | cons k v =>
      obtain rfl : v = [] := List.length_eq_zero_iff.mp (by simp only [List.length_cons,List.length_nil] at h; omega)
      exact .first k

theorem shift (a : Opposite Trials (u ++ w) (v ++ w)) : Edge u v := by
  rcases shape a with ⟨_,_,d,e,f⟩|⟨_,_,d,e,f⟩
  · exact .inl (ends d e f)
  · exact .inr (ends d e f)

theorem nested (n : Nat) (a : Opposite Trials (u ++ w) (u ++ power r n ++ w)) :
    Edge u (u ++ r) := by
  cases n with
  | zero =>
    simp only [power_zero,List.append_nil] at a
    rcases shape a with ⟨_,_,_,e,f⟩|⟨_,_,_,e,f⟩ <;> simp [e] at f
  | succ n =>
    rw [power_succ,← List.append_assoc] at a
    have l : (u ++ w).length ≤ (u ++ r ++ power r n ++ w).length := by
      simp only [List.length_append]; omega
    rcases shape a with ⟨i,j,d,e,f⟩|⟨i,j,d,e,f⟩
    · rw [List.append_assoc] at e
      have pre : (u ++ r ++ power r n ++ w) = [i,j] := by simpa [List.append_assoc] using e
      have un : u=[] := by
        cases u with
        | nil => rfl
        | cons k u =>
          rcases f with e|⟨p,h,e⟩
          · simp at e
          · simp only [List.cons_append,List.cons.injEq] at e pre
            exact (h (e.1.symm.trans pre.1)).elim
      subst u
      have nz : r ≠ [] := by
        intro eq
        subst r
        have z : power ([] : List Q) n = [] := List.length_eq_zero_iff.mp (by simp)
        rw [z] at pre
        simp at pre f
        simp [pre] at f
      cases r with
      | nil => contradiction
      | cons x r =>
        cases r with
        | nil => exact .inl (.first x)
        | cons y r =>
          simp at pre
          obtain ⟨rfl,rfl,rfl,_⟩ := pre
          exact .inl (.second d)
    · rw [e] at l
      rcases f with eq|⟨_,_,eq⟩ <;> rw [eq] at l <;> simp at l

theorem consistent : ∀ (w : List Q) i j, Trials w i j true → ¬ Trials w i j false := by
  intro w i j a b
  obtain ⟨k,_,rfl,h⟩ := sign a b
  rcases h with e|⟨_,_,e⟩ <;> contradiction

include inj in
theorem exactly (u v : List Q) : Apart Trials u v ↔ Edge u v := by
  constructor
  · intro a
    by_cases e : List.IsPrefix u v
    · obtain ⟨r,rfl⟩ := e
      obtain ⟨w,n,_,h⟩ := (nested_apart Trials consistent u r).mp a
      exact nested n h
    by_cases f : List.IsPrefix v u
    · obtain ⟨r,rfl⟩ := f
      obtain ⟨w,n,_,h⟩ := (nested_apart Trials consistent v r).mp (apart_reverse Trials a)
      exact reverse (nested n h)
    obtain ⟨w,h⟩ := (incomparable_apart Trials consistent e f).mp a
    exact shift h
  · rintro (h|h)
    · exact direct inj h
    · exact apart_reverse Trials (direct inj h)

/-- On a q-name finite menu the rows consist of two copies of the
menu, one root and one empty row. -/
inductive State (Q : Type) where
  | root
  | first (i : Q)
  | cross (i : Q)
  | empty
  deriving DecidableEq

def relation : State Q → State Q → Prop
  | .root, .first _ | .first _, .root => True
  | .root, .cross _ | .cross _, .root => True
  | .first i, .cross j | .cross j, .first i => i ≠ j
  | _, _ => False

theorem symm (p q : State Q) : relation p q → relation q p := by
  cases p <;> cases q <;> simp [relation]

include inj in
theorem rows (p q : State Q) (h : ∀ t, relation p t ↔ relation q t) : p=q := by
  have a := h .root
  have b := h (.first (f 0))
  cases p <;> cases q <;> try rfl
  all_goals try simp [relation] at a b
  all_goals
    rename_i i j
    obtain ⟨k,d,e,_⟩ := outside inj i j i
    have x := h (.first i)
    have y := h (.cross i)
    have z := h (.cross k)
    simp [relation,d,e] at x y z <;> grind

variable [DecidableEq Q]
def code : List Q → State Q
  | [] => .root
  | [i] => .first i
  | [i,j] => if i=j then .empty else .cross i
  | _ => .empty

def next (p : State Q) (i : Q) : State Q :=
  match p with
  | .root => .first i
  | .first j => if j=i then .empty else .cross j
  | _ => .empty

theorem advance (u : List Q) (i : Q) : code (u ++ [i]) = next (code u) i := by
  rcases u with _|⟨j,_|⟨k,_|⟨l,u⟩⟩⟩
  · rfl
  · rfl
  · simp only [List.cons_append,List.nil_append,code]; split <;> rfl
  · rfl

def other (f : Fin 4 → Q) (i : Q) := if i=f 0 then f 1 else f 0

include inj in
theorem different (i : Q) : i ≠ other f i := by
  unfold other
  split
  · subst i
    exact fun h => (by decide : (0 : Fin 4) ≠ 1) (inj h)
  · assumption

def rep (f : Fin 4 → Q) : State Q → List Q
  | .root => []
  | .first i => [i]
  | .cross i => [i,other f i]
  | .empty => [f 0,f 0]

include inj in
theorem section_code (p : State Q) : code (rep f p) = p := by
  cases p <;> simp [rep,code,different inj]

theorem allows (h : Forward u v) : relation (code u) (code v) := by
  cases h with
  | first => trivial
  | second d => simp [code,d,relation]
  | side d e => simp [code,d,e,relation]

theorem at_root (w : List Q) (r : relation .root (code w)) : Edge [] w := by
  rcases w with _|⟨j,_|⟨k,_|⟨l,u⟩⟩⟩
  · exact False.elim r
  · exact .inl (.first _)
  · by_cases d : j=k
    · simp [code,d,relation] at r
    · exact .inl (.second d)
  · exact False.elim r

theorem at_first (i : Q) (w : List Q) (r : relation (.first i) (code w)) : Edge [i] w := by
  rcases w with _|⟨j,_|⟨k,_|⟨l,u⟩⟩⟩
  · exact .inr (.first _)
  · exact False.elim r
  · by_cases d : j=k
    · simp [code,d,relation] at r
    simp [code,d,relation] at r
    exact .inl (.side d r)
  · exact False.elim r

theorem at_cross (i j : Q) (a : i ≠ j) (w : List Q) (r : relation (.cross i) (code w)) :
    Edge [i,j] w := by
  rcases w with _|⟨k,_|⟨l,_|⟨m,u⟩⟩⟩
  · exact .inr (.second a)
  · exact .inr (.side a r)
  · by_cases e : k=l <;> simp [relation,code,e] at r
  · exact False.elim r

include inj
theorem lookup (u v : List Q) : Apart Trials u v ↔ relation (code u) (code v) := by
  rw [exactly inj]
  constructor
  · rintro (h|h)
    · exact allows h
    · exact symm _ _ (allows h)
  intro r
  rcases u with _|⟨i,_|⟨j,_|⟨k,w⟩⟩⟩
  · exact at_root _ r
  · exact at_first _ _ r
  · by_cases d : i=j
    · simp [code,d,relation] at r
    · rw [code,ite_eq_right d] at r
      exact at_cross _ _ d _ r
  · exact False.elim r

theorem equal_iff (u v : List Q) :
    code u = code v ↔ ∀ w, Apart Trials u w ↔ Apart Trials v w := by
  constructor
  · intro h w; rw [lookup inj,lookup inj,h]
  · intro h
    apply rows inj
    intro t
    simpa only [lookup inj,section_code inj] using h (rep f t)

theorem lower {C : Type} (store : List Q → C) (read : C → C → Prop)
    (exact : ∀ u v, Apart Trials u v ↔ read (store u) (store v)) :
    Function.Injective (fun p => store (rep f p)) := by
  intro p q h
  change store (rep f p) = store (rep f q) at h
  have d : code (rep f p) = code (rep f q) := by
    apply (equal_iff inj _ _).mpr
    intro w
    rw [exact,exact,h]
  simpa [section_code inj] using d

/- A fourth name turns the three-name end-letter test into
a comparison against the first letter of a crossing. -/
omit [DecidableEq Q] in
theorem side_iff (a i j : Q) :
    Apart Trials [a] [i,j] ↔ i ≠ j ∧ a ≠ i := by
  classical
  rw [lookup inj]
  by_cases e : i=j <;> simp [code,relation,e]

omit [DecidableEq Q] in
theorem first_name {i j k l : Q} (ij : i ≠ j) (kl : k ≠ l) :
    (∀ w, Apart Trials [i,j] w ↔ Apart Trials [k,l] w) ↔ i = k := by
  classical
  rw [← equal_iff inj]
  simp [code,ij,kl]

end ChangeQuestion.Many
#print axioms ChangeQuestion.Many.given
#print axioms ChangeQuestion.Many.reverse
#print axioms ChangeQuestion.Many.outside
#print axioms ChangeQuestion.Many.direct
#print axioms ChangeQuestion.Many.sign
#print axioms ChangeQuestion.Many.shape
#print axioms ChangeQuestion.Many.ends
#print axioms ChangeQuestion.Many.shift
#print axioms ChangeQuestion.Many.nested
#print axioms ChangeQuestion.Many.consistent
#print axioms ChangeQuestion.Many.exactly
#print axioms ChangeQuestion.Many.symm
#print axioms ChangeQuestion.Many.rows
#print axioms ChangeQuestion.Many.advance
#print axioms ChangeQuestion.Many.different
#print axioms ChangeQuestion.Many.section_code
#print axioms ChangeQuestion.Many.allows
#print axioms ChangeQuestion.Many.at_root
#print axioms ChangeQuestion.Many.at_first
#print axioms ChangeQuestion.Many.at_cross
#print axioms ChangeQuestion.Many.lookup
#print axioms ChangeQuestion.Many.equal_iff
#print axioms ChangeQuestion.Many.lower
#print axioms ChangeQuestion.Many.side_iff
#print axioms ChangeQuestion.Many.first_name
