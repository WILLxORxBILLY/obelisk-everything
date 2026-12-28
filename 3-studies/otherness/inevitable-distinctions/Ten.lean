import Realize

/-! The Ten State Theorem. Minimize over repeatable raw instruments
whose complete observable equivalence is equality of the eight profiles.
No particular choice of unmeasured comparison bits is assumed. -/
namespace ChangeQuestion.Ten
open Return Record Conflict Boundary Graph Profile
set_option autoImplicit false

abbrev Id := Fin 10

def phase : Id → State
  | 0 => .root
  | 1 => .first 0
  | 2 => .first 1
  | 3 => .first 2
  | 4 => .last 0
  | 5 => .last 1
  | 6 => .last 2
  | _ => .empty

def select {T : Type} (r : T × T × T) (i : I) := if i=0 then r.1 else if i=1 then r.2.1 else r.2.2

def answers : Id → Bool × Bool × Bool
  | 0 => (false,false,false)
  | 1 => (false,true,true)
  | 2 => (true,false,true)
  | 3 => (true,true,false)
  | 4 => (true,false,false)
  | 5 => (false,true,false)
  | 6 => (false,false,true)
  | 7 => (false,false,false)
  | 8 => (false,false,true)
  | _ => (true,true,false)

def targets : Id → Id × Id × Id
  | 0 => (1,2,3)
  | 1 => (7,5,6)
  | 2 => (4,7,6)
  | 3 => (4,5,7)
  | 4 => (9,7,7)
  | 5 => (7,9,7)
  | 6 => (8,7,8)
  | 7 => (8,8,9)
  | 8 => (8,8,8)
  | _ => (9,9,9)

def machine : Machine I Id where
  answer i p := select (answers p) i
  step i p := select (targets p) i

def reps (a b c : Word) : Id → Word
  | 0 => []
  | 1 => [0]
  | 2 => [1]
  | 3 => [2]
  | 4 => [1,0]
  | 5 => [0,1]
  | 6 => [0,2]
  | 7 => a
  | 8 => b
  | _ => c

theorem reachable : ∀ i, go machine 0 (reps [0,0] [0,2,2] [1,0,0] i) = i := by decide +kernel
theorem reads : Reads Nine machine 0 := by
  rw [given]
  constructor <;> decide +kernel
theorem repeats : ∀ i p, machine.answer i (machine.step i p) = machine.answer i p := by
  decide +kernel
theorem update : ∀ p i, phase (machine.step i p) = Profile.next (phase p) i := by
  decide +kernel

set_option maxHeartbeats 2000000 in
theorem test : ∀ p t, phase p = phase t ↔ ∀ i j, diff machine p i j = diff machine t i j := by
  decide +kernel

theorem move {p t : Id} (h : phase p = phase t) (w : Word) :
    phase (go machine p w) = phase (go machine t w) := by
  induction w generalizing p t with
  | nil => exact h
  | cons i w ih =>
    apply ih
    rw [update,update,h]

theorem same_iff (p t : Id) : Same machine p t ↔ phase p = phase t := by
  refine ⟨fun e => (test p t).mpr (fun i j => e [i,j] [] i j [] rfl),?_⟩
  intro h _ w i j _ _
  exact (test _ _).mp (move h w) i j

theorem reached (u w : Word) (p : Id) (h : phase p = code u) :
    phase (go machine p w) = code (u ++ w) := by
  induction w generalizing u p with
  | nil => simpa [go] using h
  | cons i w ih =>
    have e : phase (machine.step i p) = code (u ++ [i]) := by rw [advance,update,h]
    simpa [go] using ih _ _ e

theorem identified (u v : Word) :
    Same machine (go machine 0 u) (go machine 0 v) ↔ code u = code v := by
  rw [same_iff,reached [] u 0 rfl,reached [] v 0 rfl]
  rfl

variable {S : Type} {M : Machine I S} {s : S}
variable (r : Reads Nine M s)
    (repeated : ∀ i p, M.answer i (M.step i p) = M.answer i p)
    (exactly : ∀ u v, Same M (go M s u) (go M s v) ↔ code u = code v)

include r repeated
/-- In the empty profile, each question has both possible answers.
Use i j q and i q q, with i,j,q pairwise distinct. -/
theorem both (q : I) (b : Bool) :
    ∃ u, code u = .empty ∧ M.answer q (go M s u) = b := by
  have names : ∀ q : I, ∃ i j : I, i ≠ j ∧ j ≠ q ∧ i ≠ q := by decide
  obtain ⟨i,j,a,d,e⟩ := names q
  have h := (given M s).mp r
  have p : M.answer q (go M s [i,j,q]) = M.answer i s := by
    rw [go,go,go,go,repeated]
    exact (Layer.trace h a d e).2.1
  have t : M.answer q (go M s [i,q,q]) = !(M.answer i s) := by
    rw [go,go,go,go,repeated,repeated]
    exact (Layer.trace h e (Ne.symm d) a).1
  by_cases f : M.answer i s = b
  · exact ⟨_,rfl,p.trans f⟩
  · have g : (!M.answer i s) = b := by revert f; cases M.answer i s <;> cases b <;> decide
    exact ⟨_,rfl,t.trans g⟩

include exactly
/-- If the answer to every chosen question identifies the raw state
within the empty profile, then a last profile would match it forever. -/
theorem collision : ∃ q : I, ∃ a b : Word, code a = .empty ∧ code b = .empty ∧
    M.answer q (go M s a) = M.answer q (go M s b) ∧ go M s a ≠ go M s b := by
  apply Classical.byContradiction
  intro no
  have key (q : I) (a b : Word) (f : code a = .empty) (g : code b = .empty)
      (k : M.answer q (go M s a) = M.answer q (go M s b)) : go M s a = go M s b :=
    Classical.byContradiction (fun ne => no ⟨q,a,b,f,g,k,ne⟩)
  have bad : Same M (go M s [0,1]) (go M s [0,0]) := by
    intro _ w q j _ _
    cases w with
    | nil =>
      obtain ⟨v,d,t⟩ := both r repeated q (M.answer q (go M s [0,1]))
      have eq : M.step q (go M s v) = M.step q (go M s [0,1]) := by
        have f : code (v ++ [q]) = .empty := by rw [advance,d]; rfl
        have a := key q (v ++ [q]) ([0,1] ++ [q]) f rfl (by
          rw [Return.append,Return.append,go,go,go,go,repeated,repeated,t])
        rwa [Return.append,Return.append,go,go,go,go] at a
      have known := (exactly v [0,0]).mpr d [q,j] [] q j [] rfl
      rw [go,go,diff,t,eq] at known
      exact known
    | cons i w =>
      have e := (exactly [0,1,i] [0,0,i]).mpr rfl (w ++ [q,j]) w q j [] rfl
      exact e
  have contradictory := (exactly _ _).mp bad
  exact (by decide : code [0,1] ≠ code [0,0]) contradictory

/-- Two terminal states agreeing on q, plus a terminal state giving
the opposite answer, force three distinct terminal states. -/
theorem three : ∃ a b c : Word, code a = .empty ∧ code b = .empty ∧ code c = .empty ∧
    go M s a ≠ go M s b ∧ go M s a ≠ go M s c ∧ go M s b ≠ go M s c := by
  obtain ⟨q,a,b,fa,fb,e,ne⟩ := collision r repeated exactly
  obtain ⟨c,fc,k⟩ := both r repeated q (!M.answer q (go M s a))
  have d : M.answer q (go M s a) ≠ M.answer q (go M s c) := by
    rw [k]; cases M.answer q (go M s a) <;> decide
  exact ⟨a,b,c,fa,fb,fc,ne,fun t => d (congrArg (M.answer q) t),
    fun t => d (e.trans (congrArg (M.answer q) t))⟩

omit r repeated exactly in
theorem names {a b c : Word} (fa : code a = .empty) (fb : code b = .empty) (fc : code c = .empty)
    (i : Id) : code (reps a b c i) = phase i := by
  have cases10 : ∀ j : Id, j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 ∨ j=5 ∨ j=6 ∨ j=7 ∨ j=8 ∨ j=9 := by decide
  rcases cases10 i with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  all_goals first | rfl | exact fa | exact fb | exact fc

/-- Seven separate nonterminal profiles plus three terminal states. -/
theorem lower :
    ∃ f : Id → S, Function.Injective f ∧ ∀ i, ∃ u, go M s u = f i := by
  obtain ⟨a,b,c,fa,fb,fc,ab,ac,bc⟩ := three r repeated exactly
  have pairs : ∀ i j : Id, phase i = phase j →
      i=j ∨ (i=7 ∧ j=8) ∨ (i=7 ∧ j=9) ∨ (i=8 ∧ j=7) ∨
        (i=8 ∧ j=9) ∨ (i=9 ∧ j=7) ∨ (i=9 ∧ j=8) := by decide +kernel
  refine ⟨fun i => go M s (reps a b c i),?_,fun _ => ⟨_,rfl⟩⟩
  intro i j e
  change go M s (reps a b c i) = go M s (reps a b c j) at e
  have h : phase i = phase j := by
    rw [← names fa fb fc i,← names fa fb fc j]
    exact (exactly _ _).mp (e ▸ same_refl M _)
  rcases pairs i j h with t|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩
  · exact t
  · exact (ab e).elim
  · exact (ac e).elim
  · exact (ab e.symm).elim
  · exact (bc e).elim
  · exact (ac e.symm).elim
  · exact (bc e.symm).elim

end ChangeQuestion.Ten
#print axioms ChangeQuestion.Ten.reachable
#print axioms ChangeQuestion.Ten.reads
#print axioms ChangeQuestion.Ten.repeats
#print axioms ChangeQuestion.Ten.update
#print axioms ChangeQuestion.Ten.test
#print axioms ChangeQuestion.Ten.move
#print axioms ChangeQuestion.Ten.same_iff
#print axioms ChangeQuestion.Ten.reached
#print axioms ChangeQuestion.Ten.identified
#print axioms ChangeQuestion.Ten.both
#print axioms ChangeQuestion.Ten.collision
#print axioms ChangeQuestion.Ten.three
#print axioms ChangeQuestion.Ten.names
#print axioms ChangeQuestion.Ten.lower
