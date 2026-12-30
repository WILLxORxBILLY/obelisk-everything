import Uniform

/- Pairwise hidden answers can coexist with a permanent missing word. -/
namespace Passage.Omission
set_option autoImplicit false

/-- r names the excluded word, y is the actual word. -/
structure Case (Y : Type) where
  r : Y
  y : Y
  ne : y ≠ r
  n : Nat

variable {Y R : Type}

def Allowed (Q : Case Y → R) :=
  ∃ N : Nat, ∃ d : Y → R, ∀ x, N ≤ x.n → Q x = d x.r

theorem labelAllowed : Allowed (Case.r (Y:=Y)) :=
  ⟨0,id,fun _ _ => rfl⟩

theorem noFull : ¬ Full (Case.r (Y:=Y)) Case.y := by
  intro e
  exact (noAvoid _ _).mp e ⟨id,fun x => x.ne⟩

theorem combine {S : Type} {P : Case Y → R} {Q : Case Y → S}
    (a : Allowed P) (b : Allowed Q) : Allowed (fun x => (P x,Q x)) := by
  obtain ⟨m,d,p⟩ := a
  obtain ⟨n,e,q⟩ := b
  exact ⟨max m n,fun r => (d r,e r),fun x h =>
    Prod.ext (p x (le_trans (le_max_left ..) h)) (q x (le_trans (le_max_right ..) h))⟩

/-- Every prescribed proper subset is simultaneously present, with all
    sufficiently large indices, for each allowed panel. -/
theorem proper {Q : Case Y → R} (a : Allowed Q) (S : Y → Prop)
    (miss : ∃ i, ¬ S i) :
    ∃ r N, ∀ y, S y → ∀ n : Nat, N ≤ n → ∃ x, Q x = r ∧ Case.y x = y ∧ x.n = n := by
  obtain ⟨i,h⟩ := miss
  obtain ⟨N,d,p⟩ := a
  refine ⟨d i,N,fun y hy n hn => ?_⟩
  let x : Case Y := ⟨i,y,fun e => h (e ▸ hy),n⟩
  exact ⟨x,p x hn,rfl,rfl⟩

theorem pair {Q : Case Y → R} (a : Allowed Q)
    (many : ∀ b c : Y, ∃ i, i ≠ b ∧ i ≠ c) (b c : Y) :
    ∃ r N, ∀ n : Nat, N ≤ n → ∃ x z, Q x = r ∧ Q z = r ∧
      Case.y x = b ∧ Case.y z = c ∧ x.n = n ∧ z.n = n := by
  obtain ⟨i,p,q⟩ := many b c
  obtain ⟨r,N,t⟩ := proper a (fun y => y = b ∨ y = c)
    ⟨i,fun m => m.elim p q⟩
  refine ⟨r,N,fun n hn => ?_⟩
  obtain ⟨x,h,k,l⟩ := t b (.inl rfl) n hn
  obtain ⟨z,u,v,w⟩ := t c (.inr rfl) n hn
  exact ⟨x,z,h,u,k,v,l,w⟩

#print axioms labelAllowed
#print axioms noFull
#print axioms combine
#print axioms proper
#print axioms pair
end Passage.Omission
