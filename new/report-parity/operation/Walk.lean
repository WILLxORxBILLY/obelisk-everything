import PathCost
namespace Distance
open OnlyThoseTwo OnlyThoseTwo.Thing Together
set_option autoImplicit false
variable {V : Type} {F : Frame V} {L : Law V} {r t : Rec V}
variable {ρ : Nat → V → V} {s : Nat → Thing V} {d : Nat}

theorem least {P : Nat → Prop} (ex : ∃ n, P n) : ∃ n, P n ∧ ∀ i, P i → n ≤ i := by
  obtain ⟨n,h⟩ := ex
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases b : ∃ i, P i ∧ i < n
    · obtain ⟨i,p,l⟩ := b
      exact ih i l p
    · exact ⟨n,h,fun i p => Nat.le_of_not_gt (fun l => b ⟨i,p,l⟩)⟩

def Walk (F : Frame V) (r : Rec V) (s : Nat → Thing V) (d : Nat) :=
  (∀ i ≤ d, s i ∈ r) ∧ ∀ i < d, hit F (s i) (s (i+1))

def Reach (F : Frame V) (r : Rec V) (a b : Thing V) (n : Nat) :=
  ∃ s, Walk F r s n ∧ s 0 = a ∧ s n = b

def Gap (F : Frame V) (ρ : Nat → V → V) (r : Rec V) (d : Nat) :=
  ∃ s, Walk F r s d ∧ Diff F ρ (s 0) (s d)

theorem extend {a b c : Thing V} (h : Reach F r a b d) (m : c ∈ r) (p : hit F b c) :
    Reach F r a c (d+1) := by
  obtain ⟨s,⟨all,pos⟩,rfl,rfl⟩ := h
  refine ⟨fun i => if i ≤ d then s i else c,⟨?_,?_⟩,by simp,by simp [show ¬ d + 1 ≤ d by omega]⟩
  · intro i _
    dsimp only
    split
    · exact all i (by assumption)
    · exact m
  · intro i le
    dsimp only
    rw [ite_eq_left (show i ≤ d by omega)]
    split
    · exact pos _ (by omega)
    · have : i = d := by omega
      exact this.symm ▸ p

/-- Cap distances at the candidate lower bound. This also handles
vertices in different connected components. -/
theorem levels (F : Frame V) (r : Rec V) (d : Nat) (a b : Thing V) :
    ∃ n, (Reach F r a b n ∨ n = d) ∧
      ∀ i, (Reach F r a b i ∨ i = d) → n ≤ i :=
  least ⟨d,Or.inr rfl⟩

noncomputable def level (F : Frame V) (r : Rec V) (d : Nat) (a b : Thing V) :=
  Classical.choose (levels F r d a b)

theorem spec (F : Frame V) (r : Rec V) (d : Nat) (a b : Thing V) :
    (Reach F r a b (level F r d a b) ∨ level F r d a b = d) ∧
      ∀ i, (Reach F r a b i ∨ i = d) → level F r d a b ≤ i :=
  Classical.choose_spec (levels F r d a b)

theorem on_leaf (start : Fresh r) (k : Thing V → Nat) (x) (m : x ∈ r) :
    lo k x = k x ∧ hi k x = k x := by
  cases x with
  | start => exact ⟨rfl,rfl⟩
  | made u v => exact False.elim (start u v m)

theorem nearby (F : Frame V) (start : Fresh r) (d : Nat) (a : Thing V) :
    Near F (level F r d a) r := by
  intro x m y _ p
  rw [(on_leaf start _ x m).1,(on_leaf start _ y (by assumption)).2]
  have l := (spec F r d a x).2
  rcases (spec F r d a y).1 with h|e
  · exact l _ (Or.inl (extend h m ((F.symm _ _).trans p)))
  · rw [e];exact Nat.le_succ_of_le (l d (Or.inr rfl))

theorem distant (start : Fresh r) (bound : ∀ i, Gap F ρ r i → d ≤ i) :
    Far F ρ (level F r d) d r := by
  intro a m b w p
  refine ⟨a,?_,?_⟩
  · rw [(on_leaf start _ a m).1]
    exact Nat.eq_zero_of_le_zero ((spec F r d a a).2 0
      (.inl ⟨fun _ => a,⟨fun _ _ => m,fun _ h => by omega⟩,rfl,rfl⟩))
  · rw [(on_leaf start _ b w).2]
    rcases (spec F r d a b).1 with ⟨s,h,e,f⟩|g
    · exact bound _ ⟨s,h,by rw [e,f];exact p⟩
    · omega

theorem replay (two : OnlyTwo L) (mg : ByMeaning F L) (nn : NoNames F L) (act : Acts F L)
    (inv : Same ρ) (start : Fresh r) (bound : ∀ i, Gap F ρ r i → d ≤ i)
    (run : Later F L r t) (len : t.length < d + r.length) :
    Later F L (r.map (swap ρ)) (t.map (swap ρ)) := by
  apply short two mg nn act inv (distant start bound) (nearby F start d) _ run len
  intro i x m
  have h := on_leaf start (level F r d i) x m
  exact h.1.trans h.2.symm

#print axioms least
#print axioms extend
#print axioms levels
#print axioms spec
#print axioms on_leaf
#print axioms nearby
#print axioms distant
#print axioms replay
end Distance
