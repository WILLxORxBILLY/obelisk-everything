import Std
set_option autoImplicit false

namespace Reversal

/-- A closed class of admissible cases, with deterministic future including
    the current reading.  An exact record covers every continuation. -/
structure System (X C : Type) where
  q : X → Nat → Bool
  tail : X → Nat → X
  shifted : ∀ x i j, q (tail x i) j = q x (i+j)
  R : X → C
  exactR : ∀ x y, R x = R y → ∀ j, q x j = q y j
  codes : List C
  covers : ∀ x, R x ∈ codes

variable {X C : Type} {m : Nat}

/-- Realized runs of length m with a change at the end. -/
structure Runs (s : System X C) (m : Nat) where
  pos : 0 < m
  w : Bool → X
  inside : ∀ b i, i < m → s.q (w b) i = b
  after : ∀ b, s.q (w b) m = !b

variable {s : System X C} (h : Runs s m)

def Runs.row (b : Bool) (i : Nat) := s.R (s.tail (h.w b) i)

def Runs.table :=
  (List.range m).map (h.row false) ++ (List.range m).map (h.row true)

theorem separate {a b : Bool} {i j : Nat} (hi : i < m) (hj : j < m)
    (e : h.row a i = h.row b j) : a = b ∧ j ≤ i := by
  have eq (n) := s.exactR _ _ e n
  simp only [s.shifted] at eq
  have same := eq 0
  simp only [Nat.add_zero, h.inside a i hi, h.inside b j hj] at same
  subst b
  refine ⟨rfl, ?_⟩
  apply Classical.byContradiction
  intro bad
  have cut := eq (m-j)
  rw [show j + (m-j) = m by omega, h.after, h.inside a _ (by omega)] at cut
  cases a <;> contradiction

theorem distinct : h.table.Nodup := by
  have part (a) : ((List.range m).map (h.row a)).Nodup := by
    rw [List.nodup_iff_pairwise_ne, List.pairwise_map]
    apply List.Pairwise.imp_of_mem _ (List.nodup_iff_pairwise_ne.mp List.nodup_range)
    intro i j hi hj ne e
    have u := (separate h (List.mem_range.mp hi) (List.mem_range.mp hj) e).2
    have v := (separate h (List.mem_range.mp hj) (List.mem_range.mp hi) e.symm).2
    exact ne (by omega)
  refine List.nodup_append.mpr ⟨part _, part _, ?_⟩
  intro a ha b hb e
  obtain ⟨i,hi,rfl⟩ := List.mem_map.mp ha
  obtain ⟨j,hj,rfl⟩ := List.mem_map.mp hb
  have := (separate h (List.mem_range.mp hi) (List.mem_range.mp hj) e).1
  contradiction

theorem of_table (c : C) (hc : c ∈ h.table) :
    ∃ b i, i < m ∧ h.row b i = c := by
  rcases List.mem_append.mp hc with h0 | h1
  · obtain ⟨i,hi,e⟩ := List.mem_map.mp h0
    exact ⟨false,i,List.mem_range.mp hi,e⟩
  · obtain ⟨i,hi,e⟩ := List.mem_map.mp h1
    exact ⟨true,i,List.mem_range.mp hi,e⟩

theorem subset : h.table ⊆ s.codes := by
  intro c hc
  obtain ⟨b,i,_,rfl⟩ := of_table h c hc
  exact s.covers _

include h in
theorem minimum : 2*m ≤ s.codes.length := by
  have u := (distinct h).length_le_of_subset (subset h)
  simp [Runs.table] at u
  omega

theorem classify (cap : s.codes.length ≤ 2*m) (x : X) :
    ∃ b i, i < m ∧ ∀ j, s.q x j = s.q (h.w b) (i+j) := by
  have inside : s.R x ∈ h.table := by
    apply Classical.byContradiction
    intro bad
    have nd := List.nodup_cons.mpr ⟨bad,distinct h⟩
    have small : s.R x :: h.table ⊆ s.codes := by
      intro c hc
      rcases List.mem_cons.mp hc with rfl | inT
      · exact s.covers _
      · exact subset h inT
    have u := nd.length_le_of_subset small
    simp [Runs.table] at u
    omega
  obtain ⟨b,i,hi,e⟩ := of_table h _ inside
  refine ⟨b,i,hi,fun j => ?_⟩
  exact (s.exactR _ _ e.symm j).trans (s.shifted _ _ _)

/-- Each realized run has a predecessor of opposite color. -/
def Entered : Prop :=
  ∀ b, ∃ y, s.q y 0 = (!b) ∧ ∀ i, s.q y (1+i) = s.q (h.w b) i

theorem reversal (cap : s.codes.length ≤ 2*m) (start : Entered h) (x : X) :
    s.q x m = !(s.q x 0) := by
  have pos := h.pos
  obtain ⟨b,i,hi,look⟩ := classify h cap x
  obtain ⟨y,hy,rest⟩ := start (!b)
  simp only [Bool.not_not] at hy
  obtain ⟨c,j,hj,view⟩ := classify h cap y
  have e := view 0
  rw [hy,Nat.add_zero,h.inside c _ hj] at e
  subst c
  have ends : j+1=m := by
    apply Classical.byContradiction
    intro notEnd
    have d := view (1+0)
    rw [rest, h.inside (!b) 0 pos, h.inside b _ (by omega)] at d
    cases b <;> contradiction
  have d := view (1+i)
  rw [rest, h.inside (!b) i hi, show j+(1+i)=i+m by omega] at d
  rw [look,look,Nat.add_zero,h.inside b i hi,d]

theorem restore (cap : s.codes.length ≤ 2*m) (start : Entered h) (x : X) :
    s.q x (2*m) = s.q x 0 := by
  have u := reversal h cap start (s.tail x m)
  rw [s.shifted,s.shifted,Nat.add_zero,reversal h cap start x,Bool.not_not] at u
  rwa [show 2*m=m+m by omega]

end Reversal
#print axioms Reversal.minimum
#print axioms Reversal.classify
#print axioms Reversal.reversal
#print axioms Reversal.restore
