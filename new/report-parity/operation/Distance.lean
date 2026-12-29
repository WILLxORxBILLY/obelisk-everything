import Together
namespace Distance
open OnlyThoseTwo OnlyThoseTwo.Thing Together
set_option autoImplicit false
variable {V : Type} {F : Frame V} {L : Law V} {r t : Rec V}

def lo (k : Thing V → Nat) : Thing V → Nat
  | start x i => k (start x i)
  | made a b => min (lo k a) (lo k b)
def hi (k : Thing V → Nat) : Thing V → Nat
  | start x i => k (start x i)
  | made a b => max (hi k a) (hi k b)

def Near (F : Frame V) (k : Thing V → Nat) (r : Rec V) :=
  ∀ a ∈ r, ∀ b ∈ r, hit F a b → lo k a ≤ hi k b + 1

theorem near {k : Thing V → Nat} (init : Near F k r) (run : Later F L r t) :
    Near F k t := by
  induction run with
  | refl => exact init
  | @act z u v _ ok ih =>
    have use (x) (m : x ∈ z) (h : hit F (made u v) x) :
        lo k (made u v) ≤ hi k x + 1 ∧ lo k x ≤ hi k (made u v) + 1 := by
      have pos : hit F u x ∨ hit F v x := by
        unfold hit at *
        rw [mean,B_add'] at h
        cases a : F.B (mean F u) (mean F x) <;> cases b : F.B (mean F v) (mean F x) <;>
          simp [a,b] at h ⊢
      have symm (a b) (p : hit F a b) : hit F b a := (F.symm _ _).trans p
      rw [lo,hi]
      rcases pos with p|p
      · have := ih u ok.1 x m p
        have := ih x m u ok.1 (symm _ _ p)
        omega
      · have := ih v ok.2.1 x m p
        have := ih x m v ok.2.1 (symm _ _ p)
        omega
    intro a ha b hb pos
    rcases List.mem_cons.mp ha with rfl|ma <;> rcases List.mem_cons.mp hb with rfl|mb
    · exact False.elim (Bool.false_ne_true ((F.self _).symm.trans pos))
    · exact (use b mb pos).1
    · exact (use a ma ((F.symm _ _).trans pos)).2
    · exact ih _ ma _ mb pos

def Covers (k : Thing V → Nat) (c : List Nat) (r : Rec V) :=
  ∀ a ∈ r, ∀ j, lo k a ≤ j → j < hi k a → j ∈ c

/-- One merge can cross at most one previously uncrossed level. -/
theorem budget {k : Thing V → Nat} (init : Near F k r) (base : ∀ x ∈ r, lo k x = hi k x)
    (run : Later F L r t) : ∃ c, Covers k c t ∧ c.length + r.length = t.length := by
  induction run with
  | refl =>
    refine ⟨[],?_,by simp⟩
    intro a m j p q
    rw [base a m] at p;omega
  | @act z u v h ok ih =>
    obtain ⟨c,w,len⟩ := ih
    have l := near init h u ok.1 v ok.2.1 ok.2.2.1
    have g := near init h v ok.2.1 u ok.1 ((F.symm _ _).trans ok.2.2.1)
    refine ⟨min (hi k u) (hi k v) :: c,?_,by simp;omega⟩
    intro a ha j p q
    rcases List.mem_cons.mp ha with rfl|m
    · rw [lo] at p
      rw [hi] at q
      by_cases x : lo k u ≤ j ∧ j < hi k u
      · exact List.mem_cons_of_mem _ (w u ok.1 j x.1 x.2)
      by_cases y : lo k v ≤ j ∧ j < hi k v
      · exact List.mem_cons_of_mem _ (w v ok.2.1 j y.1 y.2)
      apply List.mem_cons.mpr
      exact Or.inl (by omega)
    · exact List.mem_cons_of_mem _ (w a m j p q)

theorem count (d : Nat) (c : List Nat) (all : ∀ j < d, j ∈ c) : d ≤ c.length := by
  induction d generalizing c with
  | zero => omega
  | succ d ih =>
    have a := all d (by omega)
    have b := ih (c.erase d) fun j h => (List.mem_erase_of_ne (by omega : j ≠ d)).mpr
      (all _ (by omega))
    rw [List.length_erase_of_mem a] at b
    cases c <;> simp at a ⊢
    simp at b;omega

theorem lower {k : Thing V → Nat} (init : Near F k r) (base : ∀ x ∈ r, lo k x = hi k x)
    (run : Later F L r t) (a : Thing V) (m : a ∈ t) (l : lo k a = 0) :
    hi k a + r.length ≤ t.length := by
  obtain ⟨c,h,g⟩ := budget init base run
  have one := count (hi k a) c fun j z => h a m j (by omega) z
  omega

#print axioms near
#print axioms budget
#print axioms count
#print axioms lower
end Distance

namespace Distance
open OnlyThoseTwo OnlyThoseTwo.Thing Together
set_option autoImplicit false
variable {V I : Type} {F : Frame V} {L : Law V} {r t : Rec V}
variable {ρ : Nat → V → V} {k : I → Thing V → Nat} {d : Nat}

def Diff (F : Frame V) (ρ : Nat → V → V) (a b : Thing V) :=
  F.B (mean F a) (mean F b) ≠ F.B (mean F (swap ρ a)) (mean F (swap ρ b))

def Far (F : Frame V) (ρ : Nat → V → V) (k : I → Thing V → Nat) (d : Nat) (r : Rec V) :=
  ∀ a ∈ r, ∀ b ∈ r, Diff F ρ a b → ∃ i, lo (k i) a = 0 ∧ d ≤ hi (k i) b

theorem far (init : Far F ρ k d r) (run : Later F L r t) : Far F ρ k d t := by
  induction run with
  | refl => exact init
  | @act z u v _ ok ih =>
    intro a ha b hb p
    rcases List.mem_cons.mp ha with rfl|ma <;> rcases List.mem_cons.mp hb with rfl|mb
    · exact False.elim (p ((F.self _).trans (F.self _).symm))
    · have split : Diff F ρ u b ∨ Diff F ρ v b := by
        by_cases h : Diff F ρ u b
        · exact Or.inl h
        refine Or.inr fun eq => p ?_
        rw [mean,swap,mean,B_add',B_add',Classical.not_not.mp h,eq]
      simp only [lo]
      rcases split with q|q
      · obtain ⟨i,w,g⟩ := ih u ok.1 b mb q
        exact ⟨i,by omega,g⟩
      · obtain ⟨i,w,g⟩ := ih v ok.2.1 b mb q
        exact ⟨i,by omega,g⟩
    · have split : Diff F ρ a u ∨ Diff F ρ a v := by
        by_cases h : Diff F ρ a u
        · exact Or.inl h
        refine Or.inr fun eq => p ?_
        rw [mean,swap,mean,F.B_add,F.B_add,Classical.not_not.mp h,eq]
      simp only [hi]
      rcases split with q|q
      · obtain ⟨i,w,g⟩ := ih a ma u ok.1 q
        exact ⟨i,w,by omega⟩
      · obtain ⟨i,w,g⟩ := ih a ma v ok.2.1 q
        exact ⟨i,w,by omega⟩
    · exact ih a ma b mb p

/-- Every shorter record replays in order under the alternative assignment. -/
theorem short (two : OnlyTwo L) (mg : ByMeaning F L) (nn : NoNames F L) (act : Acts F L)
    (inv : Same ρ) (init : Far F ρ k d r) (close : ∀ i, Near F (k i) r)
    (base : ∀ i, ∀ x ∈ r, lo (k i) x = hi (k i) x)
    (run : Later F L r t) (len : t.length < d + r.length) :
    Later F L (r.map (swap ρ)) (t.map (swap ρ)) := by
  induction run with
  | refl => exact .refl
  | @act z u v h ok ih =>
    have eq : ¬ Diff F ρ u v := by
      intro neq
      obtain ⟨i,left,right⟩ := far init h u ok.1 v ok.2.1 neq
      have bound := lower (close i) (base i) (h.act ok) (made u v)
        List.mem_cons_self (by rw [lo]; omega)
      rw [hi] at bound
      omega
    have pos := (Classical.not_not.mp eq).symm.trans ok.2.2.1
    rw [List.map_cons,swap]
    simp only [List.length_cons] at len
    refine Later.act (ih (by omega)) ⟨List.mem_map_of_mem ok.1,List.mem_map_of_mem ok.2.1,
      pos,every_other F two mg nn act _ _ _ pos,?_⟩
    intro bad
    obtain ⟨x,m,e⟩ := List.mem_map.mp bad
    change swap ρ x = swap ρ (made u v) at e
    have w := congrArg (swap ρ) e
    rw [back ρ inv,back ρ inv] at w
    exact ok.2.2.2.2 (w ▸ m)

#print axioms far
#print axioms short
end Distance
