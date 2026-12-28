import PairedHistories

/-! A short collision makes the extra move independently available over
every original endpoint. This costs two choices if it is a central
involution and all four hidden values otherwise. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React
open Joint Return Privilege Auxiliary Circuit
variable {m : Machine} {x y z : X} {d u v : Path} {i j k : Key}
set_option synthInstance.maxSize 4096
set_option maxHeartbeats 6000000

def CentralTwo (m : Machine) (d : Path) :=
  (∀ y, act m d (act m d y) = y) ∧
  ∀ a y, act m d (step m a y) = step m a (act m d y)

theorem short (r : Reuse m x) (bad : ¬m.Regular) :
    ∃ a b c, ∀ y, step m a y = step m b (step m c y) := by
  apply Classical.byContradiction
  intro no
  have miss (a b c : Key) (e : step m a x = step m b (step m c x)) : False :=
    no ⟨a,b,c,unif r [a] [b,c] x e⟩
  have pass (a b c : Key) : Pass m x a b c :=
    (decode _ _ _ _).mpr ⟨miss a b c,miss a c b⟩
  exact bad ((classification r).2.1.mp ⟨pass _ _ _,pass _ _ _,pass _ _ _⟩)

theorem independent (r : Reuse m x) (bad : ¬m.Regular) (y z : X) :
    Pair m x d y (act m d z) ↔ Pair m x d y z := by
  obtain ⟨a,b,c,e⟩ := short r bad
  obtain ⟨s,rfl⟩ := letterOn m c y
  obtain ⟨t,rfl⟩ := letterOn m c z
  rw [cancel_step c,← cancel_step (m := m) (x := x) (d := d) (y := s) (z := t) a,e,e,cancel_step b]

theorem together (r : Reuse m x) (bad : ¬m.Regular) (w : Path) (y z : X) :
    Pair m x d (act m w y) (act m w z) ↔ Pair m x d y z := by
  induction w with
  | nil => rfl
  | cons a w ih =>
    change Pair m x d (step m a (act m w y)) (step m a (act m w z)) ↔ _
    rw [← independent r bad,cancel_step,ih]

theorem diagonal (r : Reuse m x) (bad : ¬m.Regular) (d : Path) (y : X) :
    Pair m x d y y := by
  obtain ⟨w,rfl⟩ := onto r x y
  exact (together r bad w _ _).mpr ⟨[],rfl,rfl⟩

theorem thin (r : Reuse m x) (bad : ¬m.Regular) (c : CentralTwo m d) (y z : X) :
    Pair m x d y z ↔ z = y ∨ z = act m d y := by
  constructor
  · rintro ⟨w,rfl,rfl⟩
    induction w with
    | nil => exact Or.inl rfl
    | cons a w ih =>
      change act m (change d (a::w)) x = step m a (act m w x) ∨
        act m (change d (a::w)) x = act m d (step m a (act m w x))
      rw [next]
      rcases ih with e|e
      · exact Or.inr (by rw [e])
      · exact Or.inl (by rw [e,← c.2,c.1])
  · rintro (rfl|rfl)
    · exact diagonal r bad _ _
    · exact (independent r bad _ _).mpr (diagonal r bad _ _)

theorem forced_two (r : Reuse m x) (bad : ¬m.Regular) (h : Swap m i j d)
    (limit : ∀ y z, Pair m x d y z → z = y ∨ z = act m d y) : CentralTwo m d := by
  have pair (y) := (independent (d := d) r bad y y).mpr (diagonal r bad _ _)
  constructor
  · intro y
    exact (limit _ _ ((independent r bad _ _).mpr (pair y))).resolve_right (free h _)
  · intro a y
    have p : Pair m x d (step m a y) (step m a (act m d y)) :=
      (together r bad [a] _ _).mpr (pair y)
    exact ((limit _ _ p).resolve_left (fun e => free h _ (inj m a _ _ e))).symm

theorem fill (r : Reuse m x) (bad : ¬m.Regular) (h : Swap m i j d)
    (p : Pair m x d y z) (l : z ≠ y) (k : z ≠ act m d y) (u : X) (e : u.1 = y.1) :
    Pair m x d y u := by
  have a := diagonal r bad d y
  have b := (independent r bad _ _).mpr a
  have cover (s : X) (es : s.1 = y.1) (n : ¬ Pair m x d y s) (q : X)
      (eq : q.1 = y.1) (m0 : ¬ Pair m x d y q) : s = q := by
    have ds : s ≠ y ∧ s ≠ act m d y ∧ s ≠ z := by grind
    have dq : q ≠ y ∧ q ≠ act m d y ∧ q ≠ z := by grind
    have ne := free h y
    have hz := same_view h p
    have hd := hidden h y
    simp only [ne_eq,Prod.ext_iff,es,eq,hz,hd,true_and] at ds dq ne l k ⊢
    exact (by decide +kernel : ∀ a b c s q : V, b ≠ a → c ≠ a → c ≠ b →
      (s ≠ a ∧ s ≠ b ∧ s ≠ c) → (q ≠ a ∧ q ≠ b ∧ q ≠ c) → s = q) _ _ _ _ _ ne l k ds dq
  apply Classical.byContradiction
  intro n
  exact free h u (cover _ ((hidden h u).trans e) (fun o => n ((independent r bad y u).mp o)) u e n)

theorem thick (r : Reuse m x) (bad : ¬m.Regular) (h : Swap m i j d)
    (c : ¬CentralTwo m d) (y z : X) : Pair m x d y z ↔ z.1 = y.1 := by
  refine ⟨same_view h,fun eq => ?_⟩
  have witness : ∃ a b, Pair m x d a b ∧ b ≠ a ∧ b ≠ act m d a := by
    apply Classical.byContradiction
    intro no
    exact c (forced_two r bad h (fun a b p => Classical.byContradiction fun n =>
      no ⟨a,b,p,fun e => n (.inl e),fun e => n (.inr e)⟩))
  obtain ⟨a,b,p,l,k⟩ := witness
  obtain ⟨w,rfl⟩ := onto r y a
  apply (together r bad w _ _).mp
  apply fill r bad h p l k
  clear p l k
  induction w with
  | nil => exact eq
  | cons a w ih =>
    change (step m a (act m w z)).1 = (step m a (act m w y)).1
    rw [visible,visible,ih]

#print axioms short
#print axioms independent
#print axioms diagonal
#print axioms thin
#print axioms forced_two
#print axioms thick
#print axioms together
#print axioms fill
end TwistStudy.Memory.React
