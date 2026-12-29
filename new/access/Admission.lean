import Choices
open WhatIsCounted Suffix Past Bridge Preservation Frontier Choices
namespace Admission

-- A word needs q's item from its starting state if some step uses it
-- before any occurrence of q in that word. Either operand counts.
def Needs (w : List Act) (q : Act) : Prop :=
  ∃ a p b, w = a ++ p :: b ∧ q ∉ a ∧ (p.1 = result q ∨ p.2 = result q)

def full (h : List Act) := extended h (fun _ => true)
variable {S : Nat → Prop} {ok : Act → Prop} {h w : List Act} {f : Act → Bool}

theorem sub_full (h : List Act) (f : Act → Bool) : extended h f ⊆ full h := by
  intro q m
  rw [full, Choices.mem]
  exact ((Choices.mem f q).mp m).imp_right (fun u => ⟨u.1,rfl⟩)

theorem necessity (x : Runs S ok (extended h f) w) {q : Act}
    (m : q ∈ openActs h) (need : Needs w q) : f q = true := by
  obtain ⟨a,p,b,e,early,operand⟩ := need
  have atStep := x a p b e
  have used : present S (extended h f ++ a) (result q) := by
    rcases operand with u|u
    · rw [← u]; exact atStep.1
    · rw [← u]; exact atStep.2.1
  have act : q ∈ extended h f ++ a := used
  have seen := (List.mem_append.mp act).resolve_right early
  exact (((Choices.mem f q).mp seen).resolve_left ((exact_set _ _).mp m).2).2

-- Given a decomposition of w, transport one operand from the full state.
theorem operand {a b : List Act} {p : Act} {i : Item}
    (mask : ∀ q ∈ openActs h, Needs w q → f q = true)
    (e : w = a ++ p :: b) (which : p.1 = i ∨ p.2 = i)
    (x : present S (full h ++ a) i) : present S (extended h f ++ a) i := by
  cases i with
  | start _ => exact x
  | made u v =>
    change (u,v) ∈ full h ++ a at x
    change (u,v) ∈ extended h f ++ a
    by_cases early : (u,v) ∈ a
    · exact List.mem_append.mpr (.inr early)
    have y := (List.mem_append.mp x).resolve_right early
    apply List.mem_append.mpr
    apply Or.inl
    rw [Choices.mem]
    rcases (Choices.mem _ _).mp y with old|m
    · exact .inl old
    · exact .inr ⟨m.1,mask _ m.1 ⟨a,p,b,e,early,which⟩⟩

-- No positivity or legality of the prefix is needed for this equality.
-- Failure at the full state means failure at every mask. Otherwise the
-- permission is precisely a conjunction of positive input coordinates.
theorem exact_iff :
    Runs S ok (extended h f) w ↔ Runs S ok (full h) w ∧
      ∀ q ∈ openActs h, Needs w q → f q = true := by
  constructor
  · intro x
    exact ⟨runs_mono (fun _ m => sub_full h f m) x,fun _ m => necessity x m⟩
  · rintro ⟨x,mask⟩ a p b e
    have r := x a p b e
    exact ⟨operand mask e (.inl rfl) r.1,operand mask e (.inr rfl) r.2.1,r.2.2⟩

variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable (seed : Nat → P n)
local notation "pos" => positive D seed
include sym diag

-- Each act already taken at any vertex was ready even at the base.
theorem at_base (r : Allowed S pos h) {q : Act} (m : q ∈ extended h f) :
    ready S pos h q := by
  rcases (Choices.mem _ _).mp m with old|fresh
  · exact old_ready r old
  · exact (ready_unseen D sym diag seed r fresh.1).1

theorem preserving (r : Allowed S pos h)
    (x : Runs S pos (extended h f) w)
    (e : SameFuture S pos (extended h f) (extended h f ++ w)) :
    ∀ g, Runs S pos (extended h g) w := by
  have seen := (same_after_iff (available D sym diag seed)
    (possible D sym diag seed r f).1 x).mp e
  intro g a p b eq
  have m : p ∈ w := by rw [eq]; simp
  have base := at_base D sym diag seed r (seen p m)
  exact ready_mono (fun z u => List.mem_append.mpr
    (.inl ((Choices.mem g z).mpr (.inl u)))) base

-- A word rejected at one vertex must change the exact class at every
-- vertex where it can actually be performed.
theorem distinguishes (r : Allowed S pos h)
    (x : Runs S pos (extended h f) w) {g : Act → Bool}
    (y : ¬ Runs S pos (extended h g) w) :
    ¬ SameFuture S pos (extended h f) (extended h f ++ w) :=
  fun e => y (preserving D sym diag seed r x e g)

-- Conversely, any finite conjunction can be queried by a single word.
-- The test of q never inserts another pending act. Its right operand would
-- have had to be present at the base for that to be possible.
def probe (q : Act) : Act := (q.1,result q)

theorem outside (r : Allowed S pos h) {q : Act} (m : q ∈ openActs h) :
    probe q ∉ openActs h := by
  intro u
  have v : q ∈ h := (ready_unseen D sym diag seed r u).1.2.1
  exact ((exact_set _ _).mp m).2 v

theorem conjunction (r : Allowed S pos h) (t : List Act) (sub : t ⊆ openActs h) :
    Runs S pos (extended h f) (t.map probe) ↔ ∀ q ∈ t, f q = true := by
  constructor
  · intro x q m
    have u : probe q ∈ t.map probe := List.mem_map.mpr ⟨q,m,rfl⟩
    obtain ⟨a,b,e⟩ := List.append_of_mem u
    have early : q ∉ a := by
      intro z
      have v : q ∈ t.map probe := by rw [e]; exact List.mem_append.mpr (.inl z)
      obtain ⟨k,n,eq⟩ := List.mem_map.mp v
      exact outside D sym diag seed r (sub n) (eq.symm ▸ sub m)
    exact necessity x (sub m) ⟨a,probe q,b,e,early,.inr rfl⟩
  · intro mask a p b e
    have u : p ∈ t.map probe := by rw [e]; simp
    obtain ⟨q,m,eq⟩ := List.mem_map.mp u
    subst p
    have z : q ∈ extended h f := (Choices.mem f q).mpr (.inr ⟨sub m,mask q m⟩)
    have act : ready S pos (extended h f) (probe q) :=
      (detect (available D sym diag seed) (possible D sym diag seed r f).1 q.1 q.2).mpr z
    exact ready_mono (fun _ i => List.mem_append.mpr (.inl i)) act

end Admission
#print axioms Admission.sub_full
#print axioms Admission.necessity
#print axioms Admission.operand
#print axioms Admission.exact_iff
#print axioms Admission.at_base
#print axioms Admission.preserving
#print axioms Admission.distinguishes
#print axioms Admission.outside
#print axioms Admission.conjunction
