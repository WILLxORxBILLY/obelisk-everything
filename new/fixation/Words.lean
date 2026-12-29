import Moving
import RetainOrUse
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry
open WhatIsCounted Bridge Fixation Cert_RetainOrUse
namespace RoleWords
local notation "B" => pairD modelD
local notation "F" => produceProfile modelD
local notation "T" => turnProfile modelD
abbrev a := LinksSelf.a
abbrev b := LinksSelf.b
abbrev p := LinksSelf.p
abbrev H := LinksSelf.noneNamed

theorem native :
    alg_p = p ∧ alg_qa = b ∧ alg_qb = a ∧
    case_next = case_inputRole.map (F alg_p) ∧
    case_step = case_targets.map (F alg_p) ∧ case_twice = case_step.map (F alg_p) ∧
    read_hit = [1,1,1,1] ∧ read_changed = [0,0,1,1] ∧
    read_changed = List.zipWith (fun x y => (B x y).toNat) case_last case_next ∧
    read_differentInput = List.zipWith (fun x y => (B x y).toNat) case_last case_inputRole := by
  exact ⟨by funext i;revert i;decide,by funext i;revert i;decide,by funext i;revert i;decide,
    rfl,rfl,rfl,by decide,by decide,by decide,by decide⟩

-- The two seed names are roles. Their absolute assignment is unknown.
def target (s : Bool) := if s then b else a
def seed (s : Bool) (i : Nat) := if i = 0 then target s else target (!s)
def avail (i : Nat) := i < 2
abbrev u : Item := .start 0
abbrev v : Item := .start 1
abbrev birth : Act := (u,v)
abbrev actor : Item := Suffix.result birth
def useRole (r : Bool) : Act := (actor,if r then u else v)
def prefixActs : List Act := [birth,useRole true,useRole false]
abbrev act (s : Bool) := positive modelD (seed s)
abbrev val (s : Bool) := meaning modelD (seed s)
abbrev output (s : Bool) := out modelD (seed s)

theorem values (s r : Bool) :
    val s actor = p ∧ output s (useRole r) = target (xor s r) ∧
    B (target s) (target r) = xor s r := by
  cases s <;> cases r <;> exact
    ⟨by funext i;revert i;decide,by funext i;revert i;decide,by decide⟩

theorem valid (s : Bool) : Allowed avail (act s) prefixActs := by
  have fired : act s birth := by unfold act positive;cases s <;> decide
  have first : ready avail (act s) [] birth :=
    ⟨Nat.zero_lt_succ _,Nat.lt_succ_self _,fired⟩
  have second : ready avail (act s) [birth] (useRole true) :=
    ⟨List.mem_cons_self,Nat.zero_lt_succ _,by unfold act positive;cases s <;> decide⟩
  have third : ready avail (act s) [birth,useRole true] (useRole false) :=
    ⟨List.mem_cons_self,Nat.lt_succ_self _,by unfold act positive;cases s <;> decide⟩
  exact (runs_cons _ _ _).mpr ⟨first,(runs_cons _ _ _).mpr ⟨second,
    (runs_cons _ _ _).mpr ⟨third,Past.nilRuns _⟩⟩⟩

-- Any bit list indexes tests of already available acts. No generator,
-- random bit, fairness rule, clock, or chooser is assigned to the system.
theorem allWords (s : Bool) (w : List Bool) :
    Allowed avail (act s) (prefixActs ++ w.map useRole) ∧
    Past.SameFuture avail (act s) prefixActs (prefixActs ++ w.map useRole) ∧
    (w.map useRole).map (output s) = w.map (fun r => target (xor s r)) := by
  have old : ∀ e ∈ w.map useRole, e ∈ prefixActs := by
    intro e k
    obtain ⟨r,_,rfl⟩ := List.mem_map.mp k
    cases r <;> simp [prefixActs]
  have l : Runs avail (act s) prefixActs (w.map useRole) := by
    intro i e j h
    have m := old e (by rw [h];simp)
    exact ready_mono (fun _ k => List.mem_append.mpr (.inl k)) (Past.old_ready (valid s) m)
  refine ⟨(Past.suffix_iff (valid s) _).mpr l,
    (Past.same_after_iff (available modelD modelD_valid.1 modelD_valid.2 (seed s)) (valid s) l).mpr old,?_⟩
  rw [List.map_map]
  exact List.map_congr_left (fun r _ => (values s r).2.1)

theorem fixed (s : Bool) (k : Nat) :
    Allowed avail (act s) (prefixActs ++ List.replicate k (useRole false)) ∧
    Flat modelD (seed s) (output s (useRole false)) (List.replicate k (useRole false)) ∧
    Past.SameFuture avail (act s) prefixActs (prefixActs ++ List.replicate k (useRole false)) := by
  apply (permission modelD modelD_valid.1 modelD_valid.2 (seed s) (valid s)).mpr
  intro e m
  have eq := (List.mem_replicate.mp m).2
  subst e
  exact ⟨by simp [prefixActs],fun _ => rfl⟩

theorem transition (s i j : Bool) :
    B (output s (useRole i)) (output s (useRole j)) = xor i j := by
  rw [(values s i).2.1,(values s j).2.1,(values (xor s i) (xor s j)).2.2]
  cases s <;> cases i <;> cases j <;> rfl

-- The absolute orientation remains hidden even with the names of ALL
-- retained roles. No absolute mark a or b occurs in this interface.
theorem paired (item : Item) :
    SelfView.Built modelD p H p a p b (val false item) (val true item) := by
  induction item with
  | start j =>
    by_cases z : j = 0
    · subst j;exact .second
    · have right : SelfView.Built modelD p H p a p b b a := by
        have h : SelfView.Built modelD p H p a p b (T p a) (T p b) := .own .second
        rw [show T p a = b from LinksSelf.cycle.2.2.2.2.1,
            show T p b = a from LinksSelf.cycle.2.2.2.2.2.1] at h
        exact h
      simpa [val,meaning,seed,z,target] using right
  | made _ _ l r => exact .produce l r

theorem allTests (l r : Item) : B (val false l) (val false r) = B (val true l) (val true r) :=
  LinksSelf.same.2 _ _ _ _ (paired l) (paired r)

theorem allPermissions (h t : List Act) :
    Runs avail (act false) h t ↔ Runs avail (act true) h t := by
  have eq : act false = act true := by
    funext e
    apply propext
    change (B (val false e.1) (val false e.2) = true) ↔ (B (val true e.1) (val true e.2) = true)
    rw [allTests]
  rw [eq]

theorem localState (s r : Bool) :
    Local modelD p H a (output s (useRole r)) := by
  rw [(values s r).2.1]
  cases xor s r with
  | true => exact LinksSelf.same.2
  | false => exact (SelfView.exact modelD modelD_valid.1 modelD_valid.2 p H).mpr ⟨rfl,⟨rfl,fun _ _ => rfl⟩,rfl,fun _ _ => rfl⟩

end RoleWords
#print axioms RoleWords.native
#print axioms RoleWords.values
#print axioms RoleWords.valid
#print axioms RoleWords.allWords
#print axioms RoleWords.fixed
#print axioms RoleWords.transition
#print axioms RoleWords.paired
#print axioms RoleWords.allTests
#print axioms RoleWords.allPermissions
#print axioms RoleWords.localState
