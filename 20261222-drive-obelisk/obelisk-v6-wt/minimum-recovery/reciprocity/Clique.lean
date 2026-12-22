import Dual
import Parity

/-! Ordinary inequality on any finite family of distinct original profiles.
This special case imposes every possible positive comparison. -/
set_option autoImplicit false
namespace Response.Algebra
variable {W : Type} (B : Algebra W) {s : List W} {x : W}

private theorem parity_succ (n : Nat) :
    decide ((n+1)%2=1) = !decide (n%2=1) := by
  by_cases h : n%2=1
  · have h' : (n+1)%2 ≠ 1 := by omega
    simp [h,h']
  · have h' : (n+1)%2 = 1 := by omega
    simp [h,h']

private theorem at_probe [DecidableEq W] (w t : W) (fresh : s.Nodup)
    (full : ∀ a ∈ s, a ≠ t → B.test a t = true) :
    B.test (B.total w s) t = xor (decide (s.length%2=1)) (decide (t ∈ s)) := by
  induction s with
  | nil => simp [total,B.law]
  | cons a s ih =>
    obtain ⟨out,d⟩ := List.nodup_cons.mp fresh
    rw [total,B.law,ih d (fun z m => full z (.tail _ m)),List.length_cons,parity_succ]
    by_cases e : a = t
    · subst a
      simp [B.diag t,out]
    · simp [full a (.head _) e,Ne.symm e]

def CompleteOn (s : List W) :=
  ∀ a ∈ s, ∀ b ∈ s, a ≠ b → B.test a b = true

/-- Even number of originals: the XOR of all survivors is the dual.
Odd number: the very same expression reconstructs the deleted original. -/
theorem clique_cases (span : ∀ t, B.InSpan (x :: s) t)
    (d : (x :: s).Nodup) (edges : B.CompleteOn (x :: s)) :
    (s.length%2=1 → ¬ B.InSpan s x ∧ B.Silent s (B.total x s) ∧
      B.test x (B.total x s) = true) ∧
    (s.length%2=0 → B.InSpan s x ∧ B.total x s = x) := by
  classical
  obtain ⟨out,fresh⟩ := List.nodup_cons.mp d
  have readings (t : W) (m : t ∈ x :: s) :
      B.test t (B.total x s) = xor (decide (s.length%2=1)) (decide (t ∈ s)) := by
    rw [B.sym]
    exact B.at_probe x t fresh (fun a ha => edges a (.tail _ ha) t m)
  have hit := readings x (.head _)
  constructor
  · intro odd
    have hu : B.Silent s (B.total x s) := by
      intro a m
      simpa [odd,m] using readings a (.tail _ m)
    have xu : B.test x (B.total x s) = true := by simpa [odd,out] using hit
    exact ⟨fun yes => Bool.noConfusion (((B.double_perp s x).mpr yes _ hu).symm.trans xu),hu,xu⟩
  · intro even
    have eq : B.total x s = x := by
      apply B.spanning_sep span
      intro t m
      rw [readings t m]
      rcases List.mem_cons.mp m with rfl|mt
      · simp [even,out,B.diag t]
      · have ne : t ≠ x := by rintro rfl; exact out mt
        simp [even,mt,edges t (.tail _ mt) x (.head _) ne]
    refine ⟨?_,eq⟩
    apply (B.double_perp s x).mp
    intro u silent
    have sum_off (l : List W) (off : B.Silent l u) : B.test (B.total x l) u = false := by
      induction l with
      | nil => simp [total,B.law]
      | cons a l ih =>
        rw [total,B.law,off a (.head _),ih (fun t m => off t (.tail _ m))]
        rfl
    exact eq ▸ sum_off s silent

end Response.Algebra
#print axioms Response.Algebra.clique_cases
