import Std
namespace Shared
variable {V : Type} (G : V → V → Prop)

-- A word lists successive destinations. The current head specifies each source.
inductive Walk : V → List V → V → Prop where
  | nil (x) : Walk x [] x
  | step {x y z w} : G x y → Walk y w z → Walk x (y :: w) z

def R (x z : V) := ∃ w, Walk G x w z
def Can (j x z : V) := ∃ w, Walk G x w z ∧ j ∉ w
def Accept (x j : V) (w : List V) := ∃ z, Walk G x w z ∧ j ∉ w
def Apart (x j k : V) := ∃ w, Accept G x j w ∧ ¬ Accept G x k w

variable {G} {x y z j k : V} {w u : List V}

theorem join (a : Walk G x w y) (b : Walk G y u z) : Walk G x (w ++ u) z := by
  induction a with
  | nil => exact b
  | step e _ ih => exact .step e (ih b)

theorem trans (a : R G x y) (b : R G y z) : R G x z := by
  obtain ⟨_,a⟩ := a
  obtain ⟨_,b⟩ := b
  exact ⟨_,join a b⟩

theorem visits (a : Walk G x w z) (h : j ∈ w) : R G x j := by
  induction a with
  | nil => simp at h
  | @step x y z w e _ ih =>
    rcases List.mem_cons.mp h with rfl|m
    · exact ⟨_,.step e (.nil _)⟩
    · obtain ⟨_,p⟩ := ih m
      exact ⟨_,.step e p⟩

theorem first (d : j ≠ k) (a : Walk G x w z) (m : j ∈ w ∨ k ∈ w) :
    Apart G x j k ∨ Apart G x k j := by
  induction a with
  | nil => simp at m
  | @step x y z w e _ ih =>
    by_cases p : j = y
    · subst y
      right
      exact ⟨[j], ⟨_,.step e (.nil _),by simp [Ne.symm d]⟩,
        fun ⟨_,_,bad⟩ => bad (by simp)⟩
    by_cases q : k = y
    · subst y
      left
      exact ⟨[k], ⟨_,.step e (.nil _),by simp [d]⟩,
        fun ⟨_,_,bad⟩ => bad (by simp)⟩
    have lift : ∀ i l, i ≠ y → Apart G y i l → Apart G x i l := by
      rintro i l ne ⟨t,⟨v,b,h⟩,no⟩
      refine ⟨y :: t,⟨v,.step e b,by simp [ne,h]⟩,?_⟩
      rintro ⟨v',_,hl⟩
      exact no ⟨v,b,fun a => hl (List.mem_cons_of_mem _ a)⟩
    simp [p,q] at m
    exact (ih m).imp (lift _ _ p) (lift _ _ q)

theorem seen (a : Walk G x w z) (h : x ≠ z) : z ∈ w := by
  induction a with
  | nil => exact False.elim (h rfl)
  | @step x y z w e b ih =>
    by_cases s : y = z
    · simp [s]
    · exact List.mem_cons_of_mem _ (ih s)

theorem detects (a : Apart G x j k) : R G x k := by
  obtain ⟨_,⟨_,p,_⟩,n⟩ := a
  exact visits p (Classical.byContradiction fun h => n ⟨_,p,h⟩)

theorem atCut (d : j ≠ k) (a : x ≠ j) (b : x ≠ k) :
    (Apart G x j k ∨ Apart G x k j) ↔ R G x j ∨ R G x k := by
  constructor
  · exact fun t => t.elim (fun h => .inr (detects h)) (fun h => .inl (detects h))
  · rintro (⟨w,p⟩|⟨w,p⟩)
    · exact first d p (.inl (seen p a))
    · exact first d p (.inr (seen p b))

def Bottom (G : V → V → Prop) (z : V) := ∀ y, R G z y → R G y z

-- A bottom component exists below every vertex in a finite graph.
theorem down (xs : List V) (x : V) :
    ∃ z, R G x z ∧ ∀ y ∈ xs, R G z y → R G y z := by
  induction xs generalizing x with
  | nil => exact ⟨x,⟨[],.nil x⟩,by simp⟩
  | cons i is ih =>
    obtain ⟨v,p,h⟩ := ih x
    by_cases m : R G v i
    · obtain ⟨z,b,t⟩ := ih i
      refine ⟨z,trans (trans p m) b,?_⟩
      intro y e
      rcases List.mem_cons.mp e with rfl|e
      · exact fun _ => b
      · exact t _ e
    · refine ⟨v,p,?_⟩
      intro y e
      rcases List.mem_cons.mp e with rfl|e
      · exact fun u => False.elim (m u)
      · exact h _ e

theorem extend (a : Can G j x y) (b : R G y z) (h : ¬R G y j) : Can G j x z := by
  obtain ⟨_,p,m⟩ := a
  obtain ⟨_,q⟩ := b
  refine ⟨_,join p q,?_⟩
  intro bad
  exact (List.mem_append.mp bad).elim m (fun t => h (visits q t))

-- The two paths to the later cut may differ. No path is retained.
theorem allCuts (xs : List V) (all : ∀ i, i ∈ xs) (a : x ≠ j) (b : x ≠ k)
    (d : j ≠ k) :
    (∀ v, Can G j x v → Can G k x v → Apart G v j k ∨ Apart G v k j) ↔
    (∀ z, Bottom G z → Can G j x z → Can G k x z → R G z j ∨ R G z k) := by
  have safe : ∀ {i v}, x ≠ i → Can G i x v → v ≠ i := by
    rintro i v n ⟨_,p,h⟩ rfl
    exact h (seen p n)
  constructor
  · intro h z _ u v
    exact (atCut d (safe a u) (safe b v)).mp (h z u v)
  · intro h v u w
    apply (atCut d (safe a u) (safe b w)).mpr
    apply Classical.byContradiction
    intro bad
    obtain ⟨z,p,m⟩ := down (G := G) xs v
    have s := h z (fun i => m i (all i))
      (extend u p (fun e => bad (.inl e))) (extend w p (fun e => bad (.inr e)))
    exact bad (s.imp (trans p) (trans p))

#print axioms atCut
#print axioms allCuts
end Shared
