import Std
set_option autoImplicit false
namespace Relay54

-- A single positive turn. The other bit represents the OR of the untouched slots.
theorem shared : ∀ a b rest : Bool, (a || b || rest) = true →
    (a || (b && (b ^^ a)) || rest) = true := by decide +kernel

variable {I : Type} [DecidableEq I] (E : I → I → Prop)
def Fed (s : List I) : Prop := s.Nodup ∧ 0 < s.length ∧
    ∀ j ∈ s, ∃ i ∈ s, E i j

-- Choose a source-free subset of smallest cardinality.
omit [DecidableEq I] in
theorem smallest (s : List I) (h : Fed E s) :
    ∃ t : List I, Fed E t ∧ t.length ≤ s.length ∧
      ∀ v, Fed E v → t.length ≤ v.length := by
  generalize eq : s.length = k
  induction k using Nat.strongRecOn generalizing s with
  | ind k ih =>
    by_cases m : ∀ v, Fed E v → k ≤ v.length
    · exact ⟨s,h,by omega,by rw [eq]; exact m⟩
    · apply Classical.byContradiction
      intro nope
      exact m fun v hv => by
        apply Nat.le_of_not_lt
        intro lt
        obtain ⟨t,ht,u,w⟩ := ih v.length lt v hv rfl
        exact nope ⟨t,ht,by omega,w⟩

-- Every vertex in a minimum source-free set has exactly one predecessor there.
theorem unique_source (s : List I) (h : Fed E s)
    (m : ∀ v, Fed E v → s.length ≤ v.length) (j : I) (hj : j ∈ s)
    (a b : I) (ha : a ∈ s) (hb : b ∈ s) (ea : E a j) (eb : E b j) :
    a = b := by
  apply Classical.byContradiction
  intro ab
  have claim : ∀ i : I, ∃ z : I, i ∈ s → z ∈ s.erase j ∧ E i z ∧
      ∀ x ∈ s, E x z → x = i := by
    intro i
    by_cases hi : i ∈ s
    · have pos : 0 < (s.erase i).length := by
        by_cases e : a = i
        · subst i; exact List.length_pos_of_mem ((List.mem_erase_of_ne (Ne.symm ab)).mpr hb)
        · exact List.length_pos_of_mem ((List.mem_erase_of_ne e).mpr ha)
      have bad : ¬ ∀ z ∈ s.erase i, ∃ x ∈ s.erase i, E x z := by
        intro all
        have le := m (s.erase i) ⟨h.1.erase i,pos,all⟩
        rw [List.length_erase,ite_eq_left hi] at le
        have := h.2.1
        omega
      apply Classical.byContradiction
      intro no
      apply bad
      intro z hz
      apply Classical.byContradiction
      intro none
      have hz' := List.mem_of_mem_erase hz
      have only : ∀ x ∈ s, E x z → x = i := by
        intro x hx ex
        exact Classical.byContradiction fun ne =>
          none ⟨x,(List.mem_erase_of_ne ne).mpr hx,ex⟩
      have diff : z ≠ j := by
        intro e
        subst z
        exact ab ((only a ha ea).trans (only b hb eb).symm)
      obtain ⟨x,hx,ex⟩ := h.2.2 z hz'
      rw [only x hx ex] at ex
      exact no ⟨z,fun _ => ⟨(List.mem_erase_of_ne diff).mpr hz',ex,only⟩⟩
    · exact ⟨j,fun e => False.elim (hi e)⟩
  let f := fun i => Classical.choose (claim i)
  have spec := fun i => Classical.choose_spec (claim i)
  have nodup : (s.map f).Nodup := by
    apply List.pairwise_map.mpr
    apply List.Pairwise.imp_of_mem _ h.1
    intro u v hu hv ne eq
    have edge : E u (f u) := (spec u hu).2.1
    rw [eq] at edge
    exact ne ((spec v hv).2.2 u hu edge)
  have sub : s.map f ⊆ s.erase j := by
    intro x hx
    obtain ⟨i,hi,rfl⟩ := List.mem_map.mp hx
    exact (spec i hi).1
  have le := nodup.length_le_of_subset sub
  rw [List.length_map,List.length_erase,ite_eq_left hj] at le
  have := h.2.1
  omega

-- Toggle s j means at least one hit into j has odd overlap with the
-- initial support s. Only the empty and singleton parity laws are needed.
variable (Toggle : List I → I → Prop)
def Lost (s : List I) : Prop := s.Nodup ∧ 0 < s.length ∧ ∀ j ∈ s, Toggle s j

theorem girth (k : Nat)
    (edge : ∀ s j, Toggle s j → ∃ i ∈ s, E i j)
    (one : ∀ s j i, i ∈ s → E i j → (∀ x ∈ s, E x j → x = i) → Toggle s j) :
    (∃ s : List I, Lost Toggle s ∧ s.length ≤ k) ↔
    (∃ s : List I, Fed E s ∧ s.length ≤ k) := by
  constructor
  · rintro ⟨s,⟨nd,pos,h⟩,b⟩
    exact ⟨s,⟨nd,pos,fun j hj => edge s j (h j hj)⟩,b⟩
  · rintro ⟨s,h,b⟩
    obtain ⟨t,ht,le,m⟩ := smallest E s h
    refine ⟨t,⟨ht.1,ht.2.1,?_⟩,by omega⟩
    intro j hj
    obtain ⟨i,hi,e⟩ := ht.2.2 j hj
    exact one t j i hi e fun x hx ex => unique_source E t ht m j hj x i hx hi ex e

-- Four alternating hits lose all permanent responders on this pair.
-- Six restore the pair. Lists describe the two responses at every cut.
def alt : Nat → Bool → Bool → List (Bool × Bool)
  | 0,a,b => [(a,b)]
  | n+1,a,b => (a,b) :: (alt n (b ^^ a) a).map Prod.swap
theorem matched : ∀ a b : Bool,
    ((alt 4 a b).any (fun r => !r.1) && (alt 4 a b).any (fun r => !r.2)) = true ∧
    (alt 6 a b).getLast? = some (a,b) := by decide +kernel
#print axioms shared
#print axioms smallest
#print axioms unique_source
#print axioms girth
#print axioms matched
end Relay54
