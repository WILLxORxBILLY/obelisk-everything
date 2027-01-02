import LiveTransport

/-! A passive record window contains the most recent endpoint and label
at each write, equivalent to the corresponding unordered observations.
With no elapsed time or control log, arbitrary finite windows all admit
the same ambiguity. One common side intervention separates it. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096
open Privilege
variable {m : Return.Machine} {x y : Point} {s i j k : Label} {b d : Bool}

variable {g : Moves}

def window (g : Moves) (x : Point) : Nat → Word → List (Point × Label)
  | 0,_ => []
  | _+1,[] => []
  | n+1,i::w => (eval g x (i::w),i)::window g x n w

theorem starts (h : Hist s) (g : Moves) (x : Point) (n : Nat) :
    window g x (n+1) h.path = edge g x h :: window g x n h.path.tail := by
  rcases h with ⟨_,_,p⟩
  cases p <;> rfl

theorem common (p : Base g x) (a : Double g x) (s : Label) (b : Bool) (n : Nat) :
    ∃ u v : Hist s, edge g x u = edge g x v ∧
      window g x n u.path = window g x n v.path ∧
      n ≤ u.path.length ∧ n ≤ v.path.length ∧
      color b u.path ≠ color b v.path := by
  induction n with
  | zero =>
    obtain ⟨u,l,z⟩ := all_fibres p a s b x s false
    obtain ⟨v,r,t⟩ := all_fibres p a s b x s true
    exact ⟨u,v,l.trans r.symm,rfl,Nat.zero_le _,Nat.zero_le _,by rw [z,t]; decide⟩
  | succ n ih =>
    obtain ⟨u,v,e,k,l,h,q⟩ := ih
    have j : u.last = v.last := congrArg Prod.snd e
    have same : eval g x u.path = eval g x v.path := congrArg Prod.fst e
    let i := pick u.last false
    have ne : i ≠ u.last := (distinct u.last false).1
    let U : Hist s := ⟨i,i::u.path,u.allowed.append _ ne⟩
    let V : Hist s := ⟨i,i::v.path,v.allowed.append _ (j ▸ ne : i ≠ v.last)⟩
    have eq : edge g x U = edge g x V := Prod.ext (congrArg (g i) same) rfl
    refine ⟨U,V,eq,?_,Nat.succ_le_succ l,Nat.succ_le_succ h,?_⟩
    · rw [starts U,starts V,eq]; exact congrArg (List.cons _) k
    · change color b (i::u.path) ≠ color b (i::v.path)
      rw [change_color,change_color]
      exact fun h => q (by simpa using congrArg Bool.not h)

theorem intervention (p : Base g x) (a : Double g x) (s : Label) (b d : Bool) (n : Nat) :
    ∃ u v : Hist s, window g x n u.path = window g x n v.path ∧
      observe g x u = observe g x v ∧
      observe g x (advance b d u) ≠ observe g x (advance b d v) := by
  obtain ⟨u,v,e,h,_,_,q⟩ := common p a s b n
  have eq := (observed p _ _).mpr e
  refine ⟨u,v,h,eq,?_⟩
  rw [ne_eq,successor p _ _ _ _ eq]
  have ij : u.last = v.last := congrArg Prod.snd e
  unfold reply follow
  rw [ij,unique_color]; exact q

theorem every_window (r : Reuse m x) (s : Label) (b d : Bool) (n : Nat) :
    Recovers (fun h : Hist s => window (moves m) x (n+1) h.path)
      (reply (follow d) b) ↔ m.Regular := by
  constructor
  · intro f
    apply Classical.byContradiction
    intro bad
    obtain ⟨u,v,e,q,h⟩ := intervention (abc r) (doubled r bad) s b d (n+1)
    exact h ((successor (abc r) _ _ _ _ q).mpr (criterion.mp f _ _ e))
  · intro a
    apply criterion.mpr
    intro u v e
    rw [starts u,starts v] at e
    exact criterion.mp ((key_results r s b d).1.mpr a) _ _
      ((observed (abc r) _ _).mpr (List.cons.inj e).1)

-- Two requests of the same side restore the active pair, but the
-- persistent endpoint has advanced. Repeat this block to undo it too.
def twiceRun (b d : Bool) (h : Hist s) : Nat → Hist s
  | 0 => h
  | n+1 => advance b d (advance b d (twiceRun b d h n))

theorem square_push (g : Moves) (d : Bool) (a : Full) :
    push g d (push g d a) =
    ((g a.1.2 (g (answer a.1.2 a.2 d) a.1.1),a.1.2),a.2) := by
  simp only [push,ans_twice,Bool.not_not]

def block (g : Moves) (d : Bool) (i : Label) (c : Bool) :=
  fun y => g i (g (answer i c d) y)

theorem repeated (g : Moves) (x : Point) (b d : Bool) (h : Hist s) (n : Nat) :
    edgePlus g x b (twiceRun b d h n) =
      ((power (block g d h.last (color b h.path)) (eval g x h.path) n,h.last),color b h.path) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [twiceRun,push_ok,push_ok,square_push,ih]; rfl

theorem multiples (f : Point → Point) (x : Point) (n : Nat) (p : power f x n = x) (k : Nat) :
    power f x (n*k) = x := by
  have add (l j : Nat) : power f x (l+j) = power f (power f x l) j := by
    induction j with
    | zero => rfl
    | succ j ih => rw [Nat.add_succ,power,ih,power]
  induction k with
  | zero => rfl
  | succ k ih => rw [Nat.mul_succ,add,ih,p]

theorem restore_both (p : Base g x) (b d : Bool) (u v : Hist s) :
    ∃ n : Nat, 0 < n ∧ edgePlus g x b (twiceRun b d u n) = edgePlus g x b u ∧
      edgePlus g x b (twiceRun b d v n) = edgePlus g x b v := by
  have cycle (h : Hist s) : ∃ n : Nat, ∀ k,
      edgePlus g x b (twiceRun b d h ((n+1)*k)) = edgePlus g x b h := by
    obtain ⟨n,t⟩ := periodic (block g d h.last (color b h.path))
      (fun _ _ e => p.cancel _ _ _ (p.cancel _ _ _ e)) (eval g x h.path)
    exact ⟨n,fun k => by rw [repeated,multiples _ _ _ t]; rfl⟩
  obtain ⟨n,l⟩ := cycle u
  obtain ⟨m,h⟩ := cycle v
  exact ⟨(n+1)*(m+1),Nat.mul_pos (by omega) (by omega),l _,by rw [Nat.mul_comm]; exact h _⟩

#print axioms starts
#print axioms common
#print axioms intervention
#print axioms every_window
#print axioms square_push
#print axioms repeated
#print axioms multiples
#print axioms restore_both
end TwistStudy.Memory.React.Formation.Handoff
