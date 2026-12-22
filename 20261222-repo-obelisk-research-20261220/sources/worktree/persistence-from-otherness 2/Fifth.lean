import Layer
import Sharp

/-! Measure cost with injections into reachable raw states. An extra
state is forced by any actual loss. A five-state machine attains it. -/
namespace ChangeQuestion.Fifth
open Return Record Layer Relative
set_option autoImplicit false
abbrev Q := Fin 3
abbrev Four := Option Q
abbrev Five := Option Four

def Fits {S A : Type} (M : Machine Q S) (s : S) (f : A → S) :=
  Function.Injective f ∧ ∀ a, ∃ w, go M s w = f a

def Loss {S : Type} (M : Machine Q S) (s : S) :=
  ∃ u v w, ¬ Same M (go M s u) (go M s v) ∧
    Same M (go M s (u ++ w)) (go M s (v ++ w))

private theorem xy : (0 : Q) ≠ 1 := by decide
private theorem yz : (1 : Q) ≠ 2 := by decide
private theorem xz : (0 : Q) ≠ 2 := by decide
variable {S : Type} {M : Machine Q S} {s : S} (d : Data M s)
include d

theorem at_least_four : Fits M s (start M s) := by
  refine ⟨lower d xy yz xz,?_⟩
  rintro (_|i)
  · exact ⟨[],rfl⟩
  · exact ⟨[i],rfl⟩

theorem needs_memory (loss : Loss M s) : ¬ Filled M s := by
  rintro full
  obtain ⟨u,v,w,ne,eq⟩ := loss
  obtain ⟨_,sep,pers,_⟩ := persistence d xy yz xz full
  have equal : coord M 0 1 2 (go M s (u ++ w)) = coord M 0 1 2 (go M s (v ++ w)) :=
    Prod.ext (eq [0,1] [] 0 1 [] rfl) (eq [1,2] [] 1 2 [] rfl)
  have inv := pers u v w
  rw [equal] at inv
  have cancel : ∀ a b c, contrast a a = contrast b c → b = c := by
    rintro ⟨_,_⟩ ⟨_,_⟩ ⟨_,_⟩
    simp [contrast]
  have a := (sep u v).mp (cancel _ _ _ inv)
  exact ne (by rw [a]; exact same_refl _ _)

theorem more (fails : ¬ Filled M s) : ∃ f : Five → S, Fits M s f := by
  obtain ⟨i,h⟩ := Classical.not_forall.mp fails
  obtain ⟨j,n⟩ := Classical.not_forall.mp h
  let f : Five → S := fun a => a.elim (two M s i j) (start M s)
  refine ⟨f,?_,?_⟩
  · rintro (_|a) (_|b) e
    · rfl
    · exact (n ⟨b,e⟩).elim
    · exact (n ⟨a,e.symm⟩).elim
    · exact congrArg some ((at_least_four d).1 e)
  · rintro (_|a)
    · exact ⟨[i,j],rfl⟩
    · exact (at_least_four d).2 a

theorem at_least_five (loss : Loss M s) : ∃ f : Five → S, Fits M s f :=
  more d (needs_memory d loss)

theorem incomplete (h : ¬ Cut.Separates M s) : ∃ f : Five → S, Fits M s f :=
  more d (fun full => h (binary_tests d xy yz xz full).2.2)

omit d
def initial : Five := some none

def rival : Machine Q Five where
  answer i p := Sharp.read i p.join
  step i p := match p with
  | none => none
  | some none => some (some i)
  | some (some j) => if i = j then none else some (some (Sharp.third i j))

theorem both : Data Sharp.native none ∧ Data rival initial := by
  constructor <;> constructor <;> decide +kernel

theorem filled : Filled Sharp.native none := by
  intro i j
  cases e : two Sharp.native none i j with
  | none => exact ⟨none,rfl⟩
  | some k => exact ⟨some k,rfl⟩

theorem live : Fits rival initial (fun p => p) := by
  refine ⟨fun _ _ e => e,?_⟩
  rintro (_|(_|i))
  · exact ⟨[0,0],rfl⟩
  · exact ⟨[],rfl⟩
  · exact ⟨[i],rfl⟩

theorem repeatable : ∀ i p, rival.answer i (rival.step i p) = rival.answer i p := by
  simp only [Option.forall]; decide +kernel

def triple (p : Five) := (diff rival p 0 1,diff rival p 1 2,diff rival p 2 0)
theorem identified (p t : Five) : Same rival p t ↔ p = t := by
  constructor
  · intro a
    have sep : ∀ u v, triple u = triple v → u = v := by simp only [Option.forall]; decide +kernel
    exact sep p t (Prod.ext (a [0,1] [] 0 1 [] rfl)
      (Prod.ext (a [1,2] [] 1 2 [] rfl) (a [2,0] [] 2 0 [] rfl)))
  · rintro rfl
    exact same_refl _ _

def reset : List Q := [0,0,1,0]

theorem erased : ∀ p, go rival p reset = none := by simp only [Option.forall]; decide +kernel

theorem loss : Loss rival initial := by
  refine ⟨[],[0,0],reset,?_,?_⟩
  · rw [identified]; decide
  · rw [identified,Return.append,Return.append,erased,erased]

theorem short (w : List Q) (sz : w.length ≤ 3) : Agrees Sharp.native rival none initial w := by
  intro a i j b e
  rw [e,List.length_append,List.length_cons,List.length_cons] at sz
  have t : a.length ≤ 1 := by omega
  cases a with
  | nil =>
    exact (by decide +kernel : ∀ i j, diff Sharp.native none i j = diff rival initial i j) i j
  | cons k u =>
    simp at t
    subst u
    exact (by decide +kernel : ∀ k i j, diff Sharp.native (Sharp.native.step k none) i j =
      diff rival (rival.step k initial) i j) k i j

theorem split :
    diff Sharp.native (go Sharp.native none [0,0]) 1 0 = true ∧
    diff rival (go rival initial [0,0]) 1 0 = false ∧
    go Sharp.native none reset = some 2 := by decide +kernel

end ChangeQuestion.Fifth
#print axioms ChangeQuestion.Fifth.at_least_four
#print axioms ChangeQuestion.Fifth.needs_memory
#print axioms ChangeQuestion.Fifth.at_least_five
#print axioms ChangeQuestion.Fifth.both
#print axioms ChangeQuestion.Fifth.filled
#print axioms ChangeQuestion.Fifth.live
#print axioms ChangeQuestion.Fifth.repeatable
#print axioms ChangeQuestion.Fifth.identified
#print axioms ChangeQuestion.Fifth.erased
#print axioms ChangeQuestion.Fifth.loss
#print axioms ChangeQuestion.Fifth.short
#print axioms ChangeQuestion.Fifth.split
#print axioms ChangeQuestion.Fifth.more
#print axioms ChangeQuestion.Fifth.incomplete
