-- The sign-reading criterion is a reuse of the Kramers-Wannier concordance,
-- on the live coordinates only. No sign is attached to a zero entry.
abbrev Hit := {i : Fin 64 // W2 false i ≠ 0}
def negative (t : Bool) (i : Hit) := decide (W2 t i.val < 0)
def changed (i : Hit) := negative false i ^^ negative true i
theorem phase_menu (E : Hit → Hit → Prop) (A : Hit → Prop) :
    Concordance.record E A (negative false) ≠ Concordance.record E A (negative true) ↔
    (∃ i j, E i j ∧ changed i ≠ changed j) ∨ (∃ i, A i ∧ changed i ≠ false) := by
  rw [Ne,Concordance.fibre,Concordance.Invisible,not_and_or]
  simp only [changed,not_forall, exists_prop]

theorem phase_edge :
    ∃ i j : Hit, changed i ≠ changed j := by
  exact ⟨⟨1,by decide +kernel⟩,⟨19,by decide +kernel⟩,by decide +kernel⟩

def four : Bool → Prop
 | true => ∃ x : ZMod 4, x+x ≠ 0 ∧ x+x+x+x = 0
 | false => ∃ x : ZMod 2 × ZMod 2, x+x ≠ 0 ∧ x+x+x+x = 0
theorem richer : ¬ ObeliskUnified.Covers (fun t i => W2 t i ^ 2) four ∧
    ObeliskUnified.Covers four (id : Bool → Bool) := by
  obtain ⟨h,e⟩ := Comp18.c76_one_bit_order4_invertible_detector
  have n : ¬ four false := by
    rintro ⟨x,hx,_⟩
    exact hx (h x)
  have d : four false ≠ four true := fun eq => n (eq.mpr e)
  constructor
  · exact fun h' => d (h' false true (funext invisible))
  · intro x y eq
    cases x <;> cases y
    · rfl
    · exact (d eq).elim
    · exact (d eq.symm).elim
    · rfl

abbrev Tag := Bool × Bool × Bool
def mul (a b : Tag) : Tag :=
  (a.1 ^^ b.1, a.2.1 ^^ b.2.1, a.2.2 ^^ b.2.2 ^^ (a.1 && b.1) ^^
    (a.2.1 && b.2.1) ^^ (a.2.1 && b.1))
theorem move : ∀ a b g : Tag, mul g (mul a b) = mul (mul g a) b ∧
    (mul a b).1 = (a.1 ^^ b.1) ∧ (mul a b).2.1 = (a.2.1 ^^ b.2.1) := by decide +kernel

-- Both offset populations inside the active interval have even size.
theorem even_flip (n : ℕ) (e : Finset (Fin n)) (x : Fin n → K) (b : K)
    (h : Even e.card) : (∑ i ∈ e, (x i + b)) = ∑ i ∈ e, x i := by
  obtain ⟨k,hk⟩ := h
  rw [Finset.sum_add_distrib,Finset.sum_const,hk,add_smul,←smul_add,
      show b + b = 0 by rw [←two_mul,show (2:K)=0 by decide +kernel,zero_mul],smul_zero,add_zero]
theorem orbit_count :
    2 * (2 * 128 * 256 / 8) + 126 * (2 * 64 * 256 / 32) = (145408:ℕ) := by decide +kernel
