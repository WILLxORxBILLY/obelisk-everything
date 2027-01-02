import Transport

/-! Unary maps on n address bits and a phase in ℤ/4.
Each address bit has its own flip and its own sign control.
No linearity or reversibility of the tested function is assumed. -/
set_option autoImplicit false
namespace Frontier.Registers

abbrev Register (n : Nat) := (Fin n → Bool) × Fin 4
variable {n : Nat}

def origin : Register n := (fun _ => false, 0)
def phase (c : Fin 4) (t : Register n) : Register n := (t.1,t.2 + c)
def I : Register n → Register n := phase 1
def J : Register n → Register n := phase 2
def conjugate (t : Register n) : Register n := (t.1,-t.2)
def X (i : Fin n) (t : Register n) : Register n :=
  (fun j => if j = i then !t.1 j else t.1 j, t.2)
def Z (i : Fin n) (t : Register n) : Register n := if t.1 i then J t else t

def Comm (f g : Register n → Register n) : Prop := ∀ t, f (g t) = g (f t)

structure Tests (f : Register n → Register n) : Prop where
  flip : ∀ i, Comm f (X i)
  sign : ∀ i, Comm f (Z i)
  turn : Comm f I

/-- Starting from the zero record, local flips write all address bits
and at most three turns supply the specified phase. -/
theorem reach (P : Register n → Prop) (start : P origin)
    (flip : ∀ i t, P t → P (X i t)) (turn : ∀ t, P t → P (I t))
    (t : Register n) : P t := by
  let write (l : List (Fin n)) : Register n :=
    (fun j => if j ∈ l then t.1 j else false, 0)
  have build (l : List (Fin n)) (nd : l.Nodup) : P (write l) := by
    induction l with
    | nil => exact start
    | cons i l ih =>
      obtain ⟨fresh,rest⟩ := List.nodup_cons.mp nd
      cases bit : t.1 i
      · have same : write (i :: l) = write l := by
          refine Prod.ext ?_ rfl
          funext j
          by_cases e : j = i
          · subst j
            simp [write,bit,fresh]
          · simp [write,e]
        rw [same]
        exact ih rest
      · have changeBit : write (i :: l) = X i (write l) := by
          refine Prod.ext ?_ rfl
          funext j
          by_cases e : j = i
          · subst j
            simp [write,X,bit,fresh]
          · simp [write,X,e]
        rw [changeBit]
        exact flip _ _ (ih rest)
  have zero : P (t.1,0) := by
    simpa only [write,List.mem_finRange,ite_true] using build _ (List.nodup_finRange n)
  have four : ∀ p : Fin 4, p = 0 ∨ p = 1 ∨ p = 2 ∨ p = 3 := by decide
  have all (p : Fin 4) : P (t.1,p) := by
    rcases four p with rfl|rfl|rfl|rfl
    · exact zero
    · exact turn _ zero
    · exact turn _ (turn _ zero)
    · exact turn _ (turn _ (turn _ zero))
  exact all t.2

theorem phase_tests (c : Fin 4) : Tests (phase (n := n) c) := by
  have add : ∀ p a b : Fin 4, (p + a) + b = (p + b) + a := by decide
  constructor
  · intro i t
    rfl
  · intro i t
    cases e : t.1 i <;> simp [Z,J,phase,e,add t.2 2 c]
  · intro t
    exact Prod.ext rfl (add t.2 1 c)

/-- Every control fixes the origin, so they must fix its image.
This rules out all nonzero output addresses at that point. -/
theorem Tests.at_origin {f : Register n → Register n} (h : Tests f) :
    f origin = phase (f origin).2 origin := by
  apply Prod.ext
  · funext i
    change (f origin).1 i = false
    have fixed : f origin = Z i (f origin) := h.sign i origin
    cases e : (f origin).1 i
    · rfl
    · rw [Z,e] at fixed
      change f origin = J (f origin) at fixed
      have ne : ∀ p : Fin 4, p ≠ p + 2 := by decide
      exact False.elim (ne _ (congrArg Prod.snd fixed))
  · exact (show ∀ p : Fin 4, p = 0 + p from by decide) _

/-- The full centralizer in all unary functions consists of the four
constant phase shifts. -/
theorem centralizer (f : Register n → Register n) :
    Tests f ↔ ∃ c, f = phase c := by
  constructor
  · intro h
    let c := (f origin).2
    have k : Tests (phase (n := n) c) := phase_tests c
    refine ⟨c,funext (reach (fun t => f t = phase c t) h.at_origin ?_ ?_)⟩
    · intro i t same
      rw [h.flip i t,same,k.flip i t]
    · intro t same
      rw [h.turn t,same,k.turn t]
  · rintro ⟨c,rfl⟩
    exact phase_tests c

/-- Requiring commutation with phase conjugation leaves two shifts. -/
theorem real_centralizer (f : Register n → Register n) :
    Tests f ∧ Comm f conjugate ↔ f = id ∨ f = J := by
  constructor
  · rintro ⟨h,conj⟩
    obtain ⟨c,rfl⟩ := (centralizer f).mp h
    have eq : (-(0 : Fin 4)) + c = -(0 + c) := congrArg Prod.snd (conj origin)
    have even : ∀ u : Fin 4, -0 + u = -(0 + u) → u = 0 ∨ u = 2 := by decide
    rcases even c eq with rfl|rfl
    · left
      funext t
      exact Prod.ext rfl ((show ∀ p : Fin 4, p + 0 = p from by decide) t.2)
    · exact .inr rfl
  · rintro (rfl | rfl)
    · exact ⟨⟨fun _ _ => rfl,fun _ _ => rfl,fun _ => rfl⟩,fun _ => rfl⟩
    · have eq : ∀ p : Fin 4, -p + 2 = -(p + 2) := by decide
      exact ⟨phase_tests 2,fun t => Prod.ext rfl (eq t.2)⟩

structure HasGates (T : Test (Register n)) : Prop where
  flip : ∀ i, T.gate (X i)
  sign : ∀ i, T.gate (Z i)
  turn : T.gate I

variable {T : Test (Register n)} {f : Register n → Register n}

theorem HasGates.transfer (g : HasGates T) (h : T.Moves f) : ∃ c, f = phase c :=
  (centralizer f).mp ⟨fun i => T.central h _ (g.flip i),
    fun i => T.central h _ (g.sign i),T.central h _ g.turn⟩

theorem HasGates.real_transfer (g : HasGates T) (conj : T.gate conjugate)
    (h : T.Moves f) : f = id ∨ f = J :=
  (real_centralizer f).mp ⟨(centralizer f).mpr (g.transfer h),T.central h _ conj⟩

private theorem phase_zero : phase (n := n) 0 = id := by
  funext t
  exact Prod.ext rfl ((show ∀ p : Fin 4, p + 0 = p from by decide) t.2)

private theorem add_phase {a b : Fin 4}
    (ha : T.Moves (phase a)) (hb : T.Moves (phase b)) : T.Moves (phase (a+b)) := by
  have eq : phase (n := n) (a+b) = phase b ∘ phase a := by
    funext t
    have add : ∀ x y z : Fin 4, x + (y + z) = x + y + z := by decide
    exact Prod.ext rfl (add t.2 a b)
  rw [eq]
  exact T.product hb ha

/-- Transfer sets are subgroups of the phase shifts. The three possibilities
are identity alone, identity and partner, or all four phase shifts. -/
theorem HasGates.trichotomy (g : HasGates T) :
    (∀ f, T.Moves f ↔ f = id) ∨
    (∀ f, T.Moves f ↔ f = id ∨ f = J) ∨
    (∀ f, T.Moves f ↔ ∃ c, f = phase c) := by
  have unit : T.Moves id := fun x y => T.refl _
  have four : ∀ p : Fin 4, p = 0 ∨ p = 1 ∨ p = 2 ∨ p = 3 := by decide
  by_cases one : T.Moves (phase 1)
  · right
    right
    intro f
    refine ⟨g.transfer,?_⟩
    rintro ⟨c,rfl⟩
    rcases four c with rfl|rfl|rfl|rfl
    · rw [phase_zero]
      exact unit
    · exact one
    · exact add_phase one one
    · exact add_phase (add_phase one one) one
  have even (f) (hf : T.Moves f) : f = id ∨ f = J := by
    obtain ⟨c,rfl⟩ := g.transfer hf
    rcases four c with rfl|rfl|rfl|rfl
    · exact .inl phase_zero
    · exact (one hf).elim
    · exact .inr rfl
    · exact (one (add_phase (add_phase hf hf) hf)).elim
  by_cases two : T.Moves J
  · refine .inr (.inl (fun f => ⟨even f,?_⟩))
    rintro (rfl|rfl)
    · exact unit
    · exact two
  · left
    intro f
    constructor
    · intro hf
      exact (even f hf).resolve_right (fun eq => two (eq ▸ hf))
    · rintro rfl
      exact unit

/-- For two registers, the first difference and the compensation in the
second register are the very same permitted shift. -/
theorem HasGates.pair (g : HasGates T) (x a y b : Register n) :
    T.eqv [x,a] [y,b] ↔
      ∃ c, T.Moves (phase c) ∧ phase c x = y ∧ phase c b = a := by
  rw [T.reduce x y a b [] []]
  constructor
  · rintro ⟨f,hf,hx,hb⟩
    obtain ⟨c,rfl⟩ := g.transfer hf
    exact ⟨c,hf,hx,(T.single hb).symm⟩
  · rintro ⟨c,hc,hx,rfl⟩
    exact ⟨phase c,hc,hx,T.refl _⟩

end Frontier.Registers
#print axioms Frontier.Registers.reach
#print axioms Frontier.Registers.centralizer
#print axioms Frontier.Registers.real_centralizer
#print axioms Frontier.Registers.HasGates.transfer
#print axioms Frontier.Registers.HasGates.real_transfer
#print axioms Frontier.Registers.HasGates.trichotomy
#print axioms Frontier.Registers.HasGates.pair
