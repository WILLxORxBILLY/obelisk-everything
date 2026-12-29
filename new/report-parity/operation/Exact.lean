import Walk
namespace Distance
open OnlyThoseTwo OnlyThoseTwo.Thing Together
set_option autoImplicit false
variable {V : Type} {F : Frame V} {L : Law V} {r t : Rec V}
variable {ρ : Nat → V → V} {s : Nat → Thing V} {d : Nat}

theorem climb (start : Fresh r) (w : Walk F r s d) (y : Thing V) (i j : Nat)
    (le : i ≤ j) (top : j ≤ d) :
    level F r d y (s j) + i ≤ level F r d y (s i) + j := by
  induction j with
  | zero => have : i = 0 := by omega
            simp [this]
  | succ j ih =>
    by_cases a : i = j+1
    · simp [a]
    have h := ih (by omega) (by omega)
    have e := nearby F start d y _ (w.1 (j+1) top) _ (w.1 j (by omega))
      ((F.symm _ _).trans (w.2 j (by omega)))
    rw [(on_leaf start _ _ (w.1 (j+1) top)).1,(on_leaf start _ _ (w.1 j (by omega))).2] at e
    omega

theorem route (start : Fresh r) (w : Walk F r s d) (dis : Diff F ρ (s 0) (s d))
    (bound : ∀ i, Gap F ρ r i → d ≤ i) : Route F s d := by
  obtain ⟨a,l,h⟩ := distant start bound _ (w.1 0 (by omega)) _ (w.1 d (by omega)) dis
  rw [(on_leaf start _ _ (w.1 0 (by omega))).1] at l
  rw [(on_leaf start _ _ (w.1 d (by omega))).2] at h
  intro n lt
  refine ⟨w.2 n lt, ?_⟩
  intro i p
  cases eq : F.B (mean F (s i)) (mean F (s (n+1))) with
  | false => rfl
  | true =>
    have u := climb start w a 0 i (by omega) (by omega)
    have v := climb start w a (n+1) d (by omega) (by omega)
    have e := nearby F start d a _ (w.1 (n+1) lt) _ (w.1 i (by omega))
      ((F.symm _ _).trans eq)
    rw [(on_leaf start _ _ (w.1 (n+1) lt)).1,(on_leaf start _ _ (w.1 i (by omega))).2] at e
    omega

theorem suffix (w : Walk F r s d) (bound : ∀ i, Gap F ρ r i → d ≤ i)
    (i : Nat) (p : 0 < i) (q : i ≤ d) :
    F.B (mean F (s i)) (mean F (s d)) =
      F.B (mean F (swap ρ (s i))) (mean F (swap ρ (s d))) := by
  apply Classical.byContradiction
  intro neq
  have h : Walk F r (fun j => s (i+j)) (d-i) :=
    ⟨fun j l => w.1 _ (by omega),fun j l => w.2 (i+j) (by omega)⟩
  have z := bound (d-i) ⟨_,h,by rw [Nat.add_sub_of_le q];exact neq⟩
  omega

theorem still_fresh (ρ : Nat → V → V) (start : Fresh r) : Fresh (r.map (swap ρ)) := by
  intro u v m
  obtain ⟨x,w,e⟩ := List.mem_map.mp m
  cases x with
  | start => cases e
  | made a b => exact start a b w

theorem impossible (L : Law V) (start : Fresh r) (w : Walk F r s d)
    (dis : Diff F ρ (s 0) (s d)) (bound : ∀ i, Gap F ρ r i → d ≤ i) :
    ¬ Makeable F L (r.map (swap ρ)) (swap ρ (path s d)) := by
  have g := route start w dis bound
  have f := still_fresh ρ start
  rw [swap_path]
  cases d with
  | zero => exact False.elim (dis ((F.self _).trans (F.self _).symm))
  | succ m =>
    cases m with
    | zero =>
      apply absent f
      intro b
      exact dis ((w.2 0 (by omega)).trans (Eq.symm b))
    | succ n =>
      have first := (g (n+1) (by omega)).2 0 (by omega)
      apply blocked L f n
      · change F.B (mean F (swap ρ (s 0))) (mean F (swap ρ (s (n+2)))) = true
        cases p : F.B (mean F (swap ρ (s 0))) (mean F (swap ρ (s (n+2)))) with
        | true => rfl
        | false => exact False.elim (dis (first.trans p.symm))
      · intro i a b
        exact (suffix w bound i a (by omega)).symm.trans ((g (n+1) (by omega)).2 i (by omega))
      · exact (suffix w bound (n+1) (by omega) (by omega)).symm.trans (w.2 _ (by omega))

#print axioms climb
#print axioms route
#print axioms suffix
#print axioms still_fresh
#print axioms impossible
end Distance

namespace Distance
open OnlyThoseTwo OnlyThoseTwo.Thing Together
set_option autoImplicit false
variable {V : Type} {F : Frame V} {L : Law V} {r : Rec V}
variable {ρ : Nat → V → V} {n : Nat}
variable (two : OnlyTwo L) (mg : ByMeaning F L) (nn : NoNames F L) (act : Acts F L)
include two mg nn act

/-- A single fixed tree remains within the same budget after every prefix. -/
theorem persist (start : Fresh r) (ex : ∃ i ≤ n, Gap F ρ r i) :
    ∃ u, ¬ Makeable F L (r.map (swap ρ)) (swap ρ u) ∧
      ∀ t, Later F L r t → ∃ z, Later F L t z ∧ u ∈ z ∧ z.length ≤ t.length + n := by
  obtain ⟨i,l,e⟩ := ex
  obtain ⟨d,⟨s,w,dis⟩,b⟩ := least (P := Gap F ρ r) ⟨i,e⟩
  have le := b i e
  refine ⟨path s d,impossible L start w dis b,?_⟩
  intro t h
  obtain ⟨z,h',m,k⟩ := available two mg nn act
    (fun j a => h.sub F _ (w.1 j a)) (route start w dis b)
  exact ⟨z,h',m,by omega⟩

/-- Exact cost in successful new acts, including replay of all earlier ordered products. -/
theorem cost_iff (inv : Same ρ) (start : Fresh r) :
    (∃ t, Later F L r t ∧ t.length ≤ r.length + n ∧
      ¬ Later F L (r.map (swap ρ)) (t.map (swap ρ))) ↔
    ∃ i ≤ n, Gap F ρ r i := by
  constructor
  · rintro ⟨t,h,l,bad⟩
    apply Classical.byContradiction
    intro no
    have bound : ∀ i, Gap F ρ r i → n+1 ≤ i := by
      intro i g
      by_cases le : i ≤ n
      · exact False.elim (no ⟨i,le,g⟩)
      · omega
    exact bad (replay two mg nn act inv start bound h (by omega))
  · intro ex
    obtain ⟨u,no,h⟩ := persist two mg nn act start ex
    obtain ⟨z,l,m,k⟩ := h r .refl
    exact ⟨z,l,k,fun bad => no ⟨_,bad,List.mem_map_of_mem m⟩⟩

#print axioms persist
#print axioms cost_iff
end Distance
