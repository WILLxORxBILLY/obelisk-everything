import Limit
/-! Lower bounds for retained states. -/
namespace R44
variable {X Y : Type*} {E : X → X → ℤ → Prop} {s : ℕ → X} {a : ℤ} {K : ℕ}

/-- Each segment realizes one more copy of the charged block. Neither the
lengths nor the private endpoints are fixed. -/
def Copies (E : X → X → ℤ → Prop) (s : ℕ → X) (a : ℤ) (K : ℕ) :=
  ∀ i < K, ∃ l, Walk E (s i) l (s (i+1)) a

theorem copies_walk (h : Copies E s a K) (i d : ℕ) (bound : i + d ≤ K) :
    ∃ l, Walk E (s i) l (s (i+d)) (d • a) := by
  induction d with
  | zero => exact ⟨[],by simpa using (Walk.nil (E:=E) (x:=s i))⟩
  | succ d ih =>
    obtain ⟨_,p⟩ := ih (by omega)
    obtain ⟨_,q⟩ := h (i + d) (by omega)
    rw [succ_nsmul]
    exact ⟨_,join p q⟩

theorem copies_distinct (h : Copies E s a K) (ne : a ≠ 0) (bal : Closed E)
    {i j : ℕ} (lt : i < j) (bound : j ≤ K) : s i ≠ s j := by
  intro eq
  obtain ⟨l,w⟩ := copies_walk h i (j-i) (by omega)
  rw [Nat.add_sub_of_le lt.le,← eq] at w
  have b := bal _ _ _ w
  rw [nsmul_eq_mul] at b
  exact mul_ne_zero (by exact_mod_cast Nat.ne_of_gt (Nat.sub_pos_of_lt lt)) ne b

theorem copies_price [Fintype X] (h : Copies E s a K) (ne : a ≠ 0) (bal : Closed E) :
    K + 1 ≤ Fintype.card X := by
  let f : Fin (K + 1) → X := fun i => s i.val
  have inj : Function.Injective f := by
    intro i j e
    apply Fin.ext
    rcases lt_trichotomy i.val j.val with lt | he | gt
    · exact (copies_distinct h ne bal lt (by omega) e).elim
    · exact he
    · exact (copies_distinct h ne bal gt (by omega) e.symm).elim
  simpa using Fintype.card_le_of_injective f inj

/-- Admit every base step from every matched pair, possibly using many
internal steps. Each such successful lift has the required aggregate charge. -/
def AllMoves (A : Y → Y → ℤ → Prop) (E : X → X → ℤ → Prop) (related : Y → X → Prop) :=
  ∀ y x z b, related y x → A y z b → ∃ t l, related z t ∧ Walk E x l t b

theorem lift_walk {A : Y → Y → ℤ → Prop} {r : Y → X → Prop}
    (h : AllMoves A E r) {o y : Y} {u : X} (start : r o u)
    {l : List Y} (w : Walk A o l y a) : ∃ x p, r y x ∧ Walk E u p x a := by
  induction w with
  | nil => exact ⟨_,[],start,.nil⟩
  | snoc _ e ih =>
    obtain ⟨x,_,r₁,v⟩ := ih
    obtain ⟨t,_,r₂,q⟩ := h _ x _ _ r₁ e
    exact ⟨t,_,r₂,join v q⟩

theorem lift_copies {A : Y → Y → ℤ → Prop} {r : Y → X → Prop}
    (h : AllMoves A E r) {o : Y} {u : X} (start : r o u)
    {l : List Y} (w : Walk A o l o a) (k : ℕ) :
    ∃ s, s 0 = u ∧ Copies E s a k := by
  induction k generalizing u with
  | zero => exact ⟨fun _ => u,rfl,fun i h => (Nat.not_lt_zero i h).elim⟩
  | succ k ih =>
    obtain ⟨x,p,rx,v⟩ := lift_walk h start w
    obtain ⟨t,ht,ct⟩ := ih rx
    let u' : ℕ → X := fun i => Nat.casesOn i u t
    refine ⟨u',rfl,?_⟩
    intro i bound
    cases i with
    | zero =>
      change ∃ p, Walk E u p (t 0) a
      rw [ht]
      exact ⟨p,v⟩
    | succ i => exact ct i (by omega)

/-- No cap on execution lengths or internal edge charges is needed.
Finite memory cannot remove a nonzero base cycle if all moves still lift. -/
theorem lift_obstruction [Fintype X] {A : Y → Y → ℤ → Prop} {r : Y → X → Prop}
    (h : AllMoves A E r) {o : Y} {u : X} (start : r o u)
    (bal : Closed E) {y : Y} (reach : Reaches A o y)
    {l : List Y} (cycle : Walk A y l y a) : a = 0 := by
  by_contra ne
  obtain ⟨_,_,v⟩ := reach
  obtain ⟨_,_,ry,_⟩ := lift_walk h start v
  obtain ⟨_,_,hc⟩ := lift_copies h ry cycle (Fintype.card X)
  exact (Nat.not_succ_le_self _) (copies_price hc ne bal)

end R44

#print axioms R44.copies_walk
#print axioms R44.copies_distinct
#print axioms R44.copies_price
#print axioms R44.lift_walk
#print axioms R44.lift_copies
#print axioms R44.lift_obstruction
