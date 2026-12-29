import Suffix
open WhatIsCounted Bridge Projection ObeliskDictionary ObeliskBridge Preservation
namespace Trap

-- These predicates test an already supplied trace. They impose no requirement
-- to call the selector, or to continue the trace after its last action.
variable {C : Type}
def Follows (name : Act → C) (pick : List Act → Option C) (h t : List Act) :=
  ∀ a p b, t = a ++ p :: b → pick (h ++ a) = some (name p)

variable {S : Nat → Prop} {ok : Act → Prop} {h t : List Act} {q : Act}
variable {name : Act → C} {pick : List Act → Option C}

-- If every realization of the selected output at the same observation
-- leaves that observation unchanged, no later invocation can deviate.
theorem lock (same : List Act → Prop)
    (initial : same h) (constant : ∀ k, same k → pick k = some (name q))
    (step : ∀ k p, same k → ready S ok k p → name p = name q → same (k ++ [p]))
    (l : Runs S ok h t) (f : Follows name pick h t) :
    same (h ++ t) ∧ pick (h ++ t) = some (name q) ∧ ∀ p ∈ t, name p = name q := by
  induction t generalizing h with
  | nil => exact ⟨by simpa,by simpa using constant h initial,by simp⟩
  | cons p t ih =>
    obtain ⟨a,b⟩ := (runs_cons _ _ _).mp l
    have e : name p = name q := Option.some.inj
      ((by simpa using (f [] p t rfl).symm : some (name p) = pick h).trans (constant h initial))
    have g : Follows name pick (h ++ [p]) t := by
      intro u v w d
      simpa only [List.append_assoc,List.singleton_append] using
        f (p::u) v w (by rw [d];rfl)
    obtain ⟨i,j,k⟩ := ih (step _ _ initial a e) b g
    rw [List.append_cons]
    exact ⟨i,j,List.forall_mem_cons.mpr ⟨e,k⟩⟩

-- Named permissions. Repeating an old act leaves every future permission
-- unchanged. The selector cannot subsequently switch or announce a halt.
theorem exactLock {sel : List Act → Option Act}
    (reads : ∀ k, Allowed S ok k → Past.SameFuture S ok h k → sel h = sel k)
    (old : q ∈ h) (chosen : sel h = some q)
    (l : Runs S ok h t) (f : Follows id sel h t) (r : Allowed S ok h) :
    Past.SameFuture S ok h (h ++ t) ∧ sel (h ++ t) = some q ∧
      t = List.replicate t.length q := by
  let same := fun k => Allowed S ok k ∧ ∀ z : Act, z ∈ h ↔ z ∈ k
  have agree : ∀ k, same k → sel k = some q :=
    fun k e => (reads k e.1 (fun w => runs_congr e.2 w)).symm.trans chosen
  have step : ∀ k p, same k → ready S ok k p → p = q → same (k ++ [p]) := by
    rintro k p u a rfl
    refine ⟨(Past.next_iff u.1 p).mpr a,fun z => ?_⟩
    rw [List.mem_append,List.mem_singleton]
    exact ⟨fun m => Or.inl ((u.2 z).mp m),fun m => m.elim (u.2 z).mpr (fun e => e ▸ old)⟩
  obtain ⟨i,j,k⟩ := lock (q:=q) same ⟨r,fun _ => Iff.rfl⟩ agree step l f
  exact ⟨fun w => runs_congr i.2 w,j,List.eq_replicate_iff.mpr ⟨rfl,k⟩⟩

variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable (seed : Nat → P n)
local notation "M" => meaning D seed
local notation "H" => holds D seed S
local notation "X" => label D seed
local notation "pos" => positive D seed

-- The selector may output exact names, or only the two meanings.
-- In the latter case the theorem allows any realization by named items.
theorem projectedLock
    (reads : ∀ k, H h = H k → pick h = pick k)
    (refines : ∀ p, name p = name q → X p = X q)
    (old : H h (M (Suffix.result q))) (chosen : pick h = some (name q))
    (l : Runs S pos h t) (f : Follows name pick h t) :
    H h = H (h ++ t) ∧ pick (h ++ t) = some (name q) ∧ ∀ p ∈ t, name p = name q := by
  refine lock (q:=q) (fun k => H h = H k) rfl
    (fun k e => (reads k e).symm.trans chosen) ?_ l f
  intro k p e _ ne
  funext v
  apply propext
  rw [added,← e,refines p ne]
  exact ⟨Or.inl,fun m => m.elim id (fun d => d ▸ old)⟩

include sym diag
-- A positive child act always returns an old meaning, for any seed set.
-- Even seeing the entire domain of projected permissions cannot prevent lock.
theorem noSibling {e : Act} {sel : List Act → Option (P n × P n)}
    (r : Allowed S pos h) (past : e ∈ h)
    (reads : ∀ k, domain D seed S h = domain D seed S k → sel h = sel k)
    (chosen : sel h = some (X (Suffix.left e)))
    (l : Runs S pos h t) (f : Follows X sel h t) :
    Suffix.right e ∉ t := by
  have old := (Suffix.opportunity D sym diag seed r past (q:=Suffix.left e) (.inl rfl)).2
  have m := projectedLock D seed (fun _ eq => reads _ (all_words _ _ _ eq))
    (fun _ x => x) old chosen l f
  intro a
  have eq : M e.2 = M e.1 := congrArg Prod.snd (m.2.2 _ a)
  have hit := (Past.old_ready r past).2.2
  unfold positive at hit
  rw [eq,pairD_self D sym diag] at hit
  contradiction


-- A complete positive triangle is closed under every admitted ordered pair.
-- The surrounding dimension need not be two.
local infixl:65 " +ₒ " => otherProfile
omit sym diag in
def Triangle (u v w : P n) := w = u ∨ w = v ∨ w = u +ₒ v

theorem closed (u v x y : P n) (a : Triangle u v x) (b : Triangle u v y)
    (hit : pairD D x y = true) : Triangle u v (produceProfile D x y) := by
  rw [produceProfile,ite_eq_left hit]
  rcases a with rfl|rfl|rfl <;> rcases b with rfl|rfl|rfl
  · rw [pairD_self D sym diag] at hit; contradiction
  · exact .inr (.inr rfl)
  · exact .inr (.inl (Activity.cancel _ _))
  · exact .inr (.inr (Activity.comm _ _))
  · rw [pairD_self D sym diag] at hit; contradiction
  · exact .inl (by rw [Activity.comm u x,Activity.cancel])
  · exact .inr (.inl (by rw [Activity.comm _ y,Activity.cancel]))
  · exact .inl (by rw [Activity.comm _ y,Activity.comm u y,Activity.cancel])
  · rw [pairD_self D sym diag] at hit; contradiction

theorem triangleLock (u v : P n) (three : H h = Triangle u v)
    (reads : ∀ k, H h = H k → pick h = pick k)
    (l : Runs S pos h t) (f : Follows name pick h t) :
    H h = H (h ++ t) ∧ pick (h ++ t) = pick h ∧
    ∀ p ∈ t, some (name p) = pick h := by
  cases t with
  | nil => simp
  | cons q t =>
    have chosen : pick h = some (name q) := by simpa using f [] q t rfl
    have step : ∀ k p, H h = H k → ready S pos k p → name p = name q → H h = H (k ++ [p]) := by
      intro k p eq hp _
      have left : H k (M p.1) := ⟨p.1,hp.1,rfl⟩
      have right : H k (M p.2) := ⟨p.2,hp.2.1,rfl⟩
      have old : H k (M (Suffix.result p)) := by
        rw [←eq,three] at left right ⊢
        exact closed D sym diag u v _ _ left right hp.2.2
      funext w
      apply propext
      rw [added,eq]
      exact ⟨Or.inl,fun m => m.elim id (fun d => d ▸ old)⟩
    obtain ⟨a,b,c⟩ := lock (q:=q) (fun k => H h = H k) rfl
      (fun k eq => (reads k eq).symm.trans chosen) step l f
    exact ⟨a,b.trans chosen.symm,fun p m => (congrArg some (c p m)).trans chosen.symm⟩

open Exhibits Cert_Retained in
omit sym diag in
theorem nativeTriangle :
    holds modelD anchor start Exhibits.h = Triangle (val a) (val b) := by
  have pval : val p = val a +ₒ val b := by
    funext i; revert i; decide
  funext w
  apply propext
  constructor
  · rintro ⟨i,m,rfl⟩
    cases i with
    | start i =>
      change i < 2 at m
      have c : i = 0 ∨ i = 1 := by omega
      rcases c with rfl|rfl
      · exact .inl rfl
      · exact .inr (.inl rfl)
    | made i j =>
      have c : (i,j) = (a,b) := List.mem_singleton.mp m
      cases c
      exact .inr (.inr pval)
  · rintro (rfl|rfl|rfl)
    · exact ⟨a,Nat.zero_lt_succ _,rfl⟩
    · exact ⟨b,Nat.lt_succ_self _,rfl⟩
    · exact ⟨p,List.mem_cons_self,pval⟩

end Trap
#print axioms Trap.lock
#print axioms Trap.exactLock
#print axioms Trap.projectedLock
#print axioms Trap.noSibling
#print axioms Trap.closed
#print axioms Trap.triangleLock
#print axioms Trap.nativeTriangle
