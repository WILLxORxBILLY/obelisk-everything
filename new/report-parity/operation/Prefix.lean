import Last
import Boundary

namespace Last
open OnlyThoseTwo OnlyThoseTwo.Thing Fair Together FiveSpace
set_option autoImplicit false

-- Splice any finite allowed prefix in front of a given run from its end.
theorem splice {M : Type} {F : Frame M} {L : Law M} {r t : Rec M}
    (h : Later F L r t) {q : Nat → Rec M} (z : q 0 = t) (run : Runs F L q) :
    ∃ p, p 0 = r ∧ Runs F L p ∧ (∀ x, Occurs p x ↔ Occurs q x) ∧
      ∀ n, p (t.length - r.length + n) = q n := by
  induction h generalizing q with
  | refl => exact ⟨q,z,run,fun _ => Iff.rfl,by simp⟩
  | @act s u v h ok ih =>
    let a : Nat → Rec M := fun i => match i with
      | 0 => s
      | j+1 => q j
    have k : Runs F L a := by
      intro n
      cases n with
      | zero => exact ⟨u,v,ok,z⟩
      | succ n => exact run n
    obtain ⟨p,f,g,w,e⟩ := ih (q := a) rfl k
    refine ⟨p,f,g,?_,?_⟩
    · intro x
      rw [w]
      constructor
      · rintro ⟨n,m⟩
        cases n with
        | zero => exact ⟨0,by rw [z];exact List.mem_cons_of_mem _ m⟩
        | succ n => exact ⟨n,m⟩
      · rintro ⟨n,m⟩
        exact ⟨n+1,m⟩
    · have lt : r.length ≤ s.length := by
        clear ih e k z w a ok
        induction h with
        | refl => exact Nat.le_refl _
        | act _ _ ip => exact Nat.le_succ_of_le ip
      intro n
      rw [List.length_cons,show s.length+1-r.length+n = s.length-r.length+(n+1) by omega,e]

inductive Shape
  | leaf (i : Nat)
  | node (x y : Shape)
  deriving DecidableEq

def shape : Thing V → Shape
  | start _ i => .leaf i
  | made u v => .node (shape u) (shape v)

-- The newest act is at the front of a record. The first ten inputs
-- appear in their original order at its end.
def atIndex (r : Rec V) (i : Nat) := r.reverse[if i < 10 then 9-i else i]?

def acts : Rec V → List (Nat × Nat) → Option (Rec V)
  | r, [] => some r
  | r, (i,j)::l =>
    match atIndex r i, atIndex r j with
    | some a, some b =>
      if frame.B (mean frame a) (mean frame b) &&
         frame.B (mean frame (swap Ten.changeAt a)) (mean frame (swap Ten.changeAt b)) &&
         !((r.map shape).contains (shape (made a b)))
      then acts (made a b :: r) l else none
    | _, _ => none

theorem mem {r : Rec V} {i : Nat} {a : Thing V} (h : atIndex r i = some a) : a ∈ r := by
  exact List.mem_reverse.mp (List.mem_of_getElem? h)

theorem legal {r t : Rec V} {l : List (Nat × Nat)} (x : acts r l = some t) :
    Later frame (otherSide frame Ten.changeAt) r t ∧ t.length = r.length + l.length := by
  induction l generalizing r with
  | nil =>
    rw [acts] at x
    cases x
    exact ⟨.refl,rfl⟩
  | cons e l ih =>
    obtain ⟨i,j⟩ := e
    rw [acts] at x
    split at x
    · rename_i a b h g
      split at x
      · rename_i w
        simp only [Bool.and_eq_true,Bool.not_eq_true'] at w
        obtain ⟨k,v⟩ := ih x
        refine ⟨Later.trans frame (.act .refl ⟨mem h,mem g,w.1.1,w.1.2,?_⟩) k,?_⟩
        · intro m
          exact Bool.false_ne_true (w.2.symm.trans (List.contains_iff_mem.mpr (List.mem_map_of_mem m)))
        · simp at v ⊢;omega
      · contradiction
    · contradiction

def recipe : List (Nat × Nat) := [
  (1, 0), (2, 0), (2, 1), (4, 3), (5, 3), (5, 4), (6, 0),
  (6, 3), (6, 4), (7, 2), (7, 6), (8, 0), (8, 1), (8, 4),
  (8, 5), (9, 0), (9, 4), (9, 6), (9, 7), (9, 8), (10, 4),
  (10, 9), (11, 6), (12, 7), (13, 8), (13, 9), (14, 1), (14, 6),
  (14, 10), (14, 12), (15, 1), (15, 12), (16, 3), (17, 10), (17, 11),
  (18, 7), (20, 10), (20, 15), (21, 19), (22, 6), (22, 20), (25, 19),
  (28, 14), (31, 5)]

set_option maxRecDepth 10000
set_option maxHeartbeats 6000000

theorem executable : (acts Ten.first recipe).isSome = true ∧ recipe.length = 44 :=
  by decide +kernel

theorem active_prefix : ∃ p, Ten.Active p ∧ acts Ten.first recipe = some (p 44) := by
  obtain ⟨t,eq⟩ := Option.isSome_iff_exists.mp executable.1
  obtain ⟨h,len⟩ := legal eq
  obtain ⟨a,x,b,y,m⟩ := Ten.common_edge
  have edge := show ∃ u ∈ t, ∃ v ∈ t, both frame Ten.changeAt u v from
    ⟨a,h.sub frame _ x,b,h.sub frame _ y,m⟩
  obtain ⟨q,z,k,f⟩ := schedule (local_test frame Ten.changeAt) (live frame Ten.changeAt edge)
  obtain ⟨p,w,g,occ,past⟩ := splice h z k
  have cl : ClosedBoth frame Ten.changeAt p := by
    intro i j s r pos
    apply (occ _).mpr
    exact (closed_iff (local_test frame Ten.changeAt) k).mp f i j
      ((occ i).mp s) ((occ j).mp r) pos.1 pos.2
  have two : OnlyTwo (fun (_ : Rec V) _ _ => True) := by intro;intros;trivial
  have mg : ByMeaning frame (fun _ _ _ => True) := by intro;intros;trivial
  have nn : NoNames frame (fun _ _ _ => True) := by intro;intros;trivial
  have act : Acts frame (fun _ _ _ => True) :=
    ⟨Ten.first,Ten.left (4,4),Ten.left (8,2),rfl,trivial⟩
  have run := left_run frame Ten.changeAt two mg nn act g
  have rightRun := right_run frame Ten.changeAt two mg nn act Ten.inverse g
  have no : ∀ a b, made a b ∉ p 0 := by
    rw [w];intro a b m
    obtain ⟨v,_,e⟩ := List.mem_map.mp m
    cases e
  refine ⟨p,⟨w,by rw [right,w,Ten.mapped],run,rightRun,Ten.full w cl,?_⟩,?_⟩
  · intro u hu x hx y hy l r n
    exact again run no cl hu (Ten.full w cl _ hx _ hy) l r n
  · have e := past 0
    rw [len,executable.2,Nat.add_sub_cancel_left,Nat.add_zero,z] at e
    rw [e,eq]

#print axioms splice
#print axioms mem
#print axioms legal
#print axioms executable
#print axioms active_prefix
end Last
