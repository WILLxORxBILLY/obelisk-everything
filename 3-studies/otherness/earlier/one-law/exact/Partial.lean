/-!
One partial function, with no specified inverse or distinguished point.
The law rules out a second step. The converse lives in relations, so no
injectivity of the partial function is required. Products act right to left.
Closure under composition and converse here does not adjoin a global identity.
-/
namespace OneLaw.Partial

abbrev Rel (B : Type) := B → B → Prop
variable {B : Type} (d : Rel B)

def RightUnique : Prop := ∀ ⦃x y z⦄, d x y → d x z → y = z
def rev : Rel B := fun x y => d y x
def mul (f : Rel B) : Rel B := fun x y => ∃ z, f x z ∧ d z y
def zero : Rel B := fun _ _ => False

def Law : Prop := mul d d = zero

theorem no_second : Law d ↔ ∀ ⦃x y z⦄, d x y → d y z → False := by
  constructor
  · intro h x y z hxy hyz
    have p : mul d d x z := ⟨y, hxy, hyz⟩
    rw [show mul d d = zero from h] at p
    exact p
  · intro h
    funext x z
    exact propext ⟨fun ⟨_, p, q⟩ => h p q, False.elim⟩

/-- A source is labeled by its target. A target is labeled by itself. -/
def arm : Bool → Rel B
  | false => d
  | true => fun t y => t = y ∧ ∃ x, d x y

def E (i j : Bool) : Rel B := fun x y => ∃ t, arm d j x t ∧ arm d i y t

theorem forward : E d true false = d := by
  funext x y
  apply propext
  constructor
  · rintro ⟨t, h, e, _⟩
    exact e.symm ▸ h
  · intro h
    exact ⟨y, h, rfl, x, h⟩

theorem dagger (i j : Bool) : rev (E d i j) = E d j i := by
  funext x y
  exact propext ⟨fun ⟨t, p, q⟩ => ⟨t, q, p⟩, fun ⟨t, p, q⟩ => ⟨t, q, p⟩⟩

theorem backward : E d false true = rev d := by
  rw [← dagger d true false, forward]

private theorem same_side (h : Law d) {i j : Bool} {x t u : B}
    (p : arm d i x t) (q : arm d j x u) : i = j := by
  cases i <;> cases j
  · rfl
  · obtain ⟨rfl, a, ha⟩ := q
    exact False.elim ((no_second d).mp h ha p)
  · obtain ⟨rfl, a, ha⟩ := p
    exact False.elim ((no_second d).mp h ha q)
  · rfl

private theorem same_label (f : RightUnique d) {i : Bool} {x t u : B}
    (p : arm d i x t) (q : arm d i x u) : t = u := by
  cases i
  · exact f p q
  · exact p.1.symm.trans q.1

private theorem other_side (i j : Bool) {x t : B} (p : arm d i x t) :
    ∃ z, arm d j z t := by
  have ht : ∃ z, d z t := by
    cases i
    · exact ⟨x,p⟩
    · exact p.2
  cases j
  · exact ht
  · exact ⟨t, rfl, ht⟩

/-- All sixteen products, including all mismatched pairs. -/
theorem product (f : RightUnique d) (h : Law d) (i j k l : Bool) :
    mul (E d i j) (E d k l) = if j = k then E d i l else zero := by
  by_cases e : j = k
  · subst k
    rw [ite_eq_left rfl]
    funext x y
    apply propext
    constructor
    · rintro ⟨z, ⟨t, p, q⟩, ⟨u, r, s⟩⟩
      obtain rfl := same_label d f q r
      exact ⟨t, p, s⟩
    · rintro ⟨t, p, s⟩
      obtain ⟨z, q⟩ := other_side d l j p
      exact ⟨z, ⟨t, p, q⟩, ⟨t, q, s⟩⟩
  · rw [ite_eq_right e]
    funext x y
    apply propext
    constructor
    · rintro ⟨z, ⟨_, _, q⟩, ⟨_, r, _⟩⟩
      exact e (same_side d h r q)
    · exact False.elim

theorem diagonal (f : RightUnique d) (h : Law d) :
    E d false false = mul (rev d) d ∧ E d true true = mul d (rev d) := by
  constructor
  · simpa only [backward, forward, ite_true] using
      (product d f h false true true false).symm
  · simpa only [backward, forward, ite_true] using
      (product d f h true false false true).symm

theorem nonzero (ne : d ≠ zero) (i j : Bool) : E d i j ≠ zero := by
  intro eq
  apply ne
  funext x y
  apply propext
  constructor
  · intro h
    obtain ⟨u,p⟩ := other_side d false j (x := x) (t := y) h
    obtain ⟨v,q⟩ := other_side d false i (x := x) (t := y) h
    have r : E d i j u v := ⟨y,p,q⟩
    rw [eq] at r
    exact r
  · exact False.elim

theorem distinct (h : Law d) (ne : d ≠ zero) (i j k l : Bool) :
    E d i j = E d k l ↔ i = k ∧ j = l := by
  constructor
  · intro eq
    by_cases miss : i = k ∧ j = l
    · exact miss
    exfalso
    apply nonzero d ne i j
    funext x y
    apply propext
    constructor
    · intro r
      have s : E d k l x y := eq ▸ r
      obtain ⟨_, p, q⟩ := r
      obtain ⟨_, u, v⟩ := s
      exact miss ⟨same_side d h q v, same_side d h p u⟩
    · exact False.elim
  · rintro ⟨rfl,rfl⟩
    rfl

theorem noncommuting (f : RightUnique d) (h : Law d) (ne : d ≠ zero) :
    mul d (rev d) ≠ mul (rev d) d := by
  rw [← (diagonal d f h).1, ← (diagonal d f h).2, ne_eq, distinct d h ne]
  decide

/-- Nonempty words in the given relation and its converse. -/
inductive Generated (d : Rel B) : Rel B → Prop
  | start : Generated d d
  | converse {a} : Generated d a → Generated d (rev a)
  | comp {a b} : Generated d a → Generated d b → Generated d (mul a b)

theorem closure (f : RightUnique d) (h : Law d) (r : Rel B) :
    Generated d r ↔ r = zero ∨ ∃ i j, r = E d i j := by
  constructor
  · intro g
    induction g with
    | start => exact .inr ⟨true,false,(forward d).symm⟩
    | converse _ ih =>
      rcases ih with rfl | ⟨i,j,rfl⟩
      · exact .inl rfl
      · exact .inr ⟨j,i,dagger d i j⟩
    | comp _ _ a b =>
      rcases a with rfl | ⟨i,j,rfl⟩
      · left; funext x y; simp [mul, zero]
      rcases b with rfl | ⟨k,l,rfl⟩
      · left; funext x y; simp [mul, zero]
      rw [product d f h]
      split
      · exact .inr ⟨i,l,rfl⟩
      · exact .inl rfl
  · rintro (rfl | ⟨i,j,rfl⟩)
    · rw [← show mul d d = zero from h]
      exact .comp .start .start
    · cases i <;> cases j
      · rw [(diagonal d f h).1]; exact .comp (.converse .start) .start
      · rw [backward]; exact .converse .start
      · rw [forward]; exact .start
      · rw [(diagonal d f h).2]; exact .comp .start (.converse .start)

theorem empty_case (r : Rel B) : Generated (zero : Rel B) r ↔ r = zero := by
  constructor
  · intro g
    induction g with
    | start => rfl
    | converse _ ih => rw [ih]; rfl
    | comp _ _ ih _ => rw [ih]; funext x y; simp [mul, zero]
  · rintro rfl; exact .start

/-- States from which one step is available. -/
def dom : B → Prop := fun x => ∃ y, d x y

/-- Retain exactly the steps whose target has no outgoing step. -/
def terminal : Rel B := fun x y => d x y ∧ ¬dom d y

theorem terminal_unique (f : RightUnique d) : RightUnique (terminal d) :=
  fun _ _ _ p q => f p.1 q.1

theorem terminal_law : Law (terminal d) :=
  (no_second _).mpr fun _ _ z p q => p.2 ⟨z,q.1⟩

/-- The converse uses determinism. If one branch could stop while another
continues, the source could lie in both domains. -/
theorem available (f : RightUnique d) :
    dom (mul d d) ≠ dom d ↔ terminal d ≠ zero := by
  constructor
  · intro ne e
    apply ne
    funext x
    apply propext
    constructor
    · rintro ⟨_, y, p, _⟩
      exact ⟨y,p⟩
    · rintro ⟨y,p⟩
      by_cases next : dom d y
      · obtain ⟨z,q⟩ := next
        exact ⟨z,y,p,q⟩
      · have t : terminal d x y := ⟨p,next⟩
        rw [e] at t
        exact False.elim t
  · intro ne e
    apply ne
    funext x y
    apply propext
    constructor
    · rintro ⟨p,n⟩
      have t : dom (mul d d) x := e.symm ▸ (show dom d x from ⟨y,p⟩)
      obtain ⟨z,u,pu,q⟩ := t
      obtain rfl := f pu p
      exact n ⟨z,q⟩
    · exact False.elim

theorem restriction (f : RightUnique d) :
    dom (mul d d) ≠ dom d ↔
    terminal d ≠ zero ∧ RightUnique (terminal d) ∧ Law (terminal d) := by
  rw [available d f]
  exact ⟨fun ne => ⟨ne,terminal_unique d f,terminal_law d⟩,fun h => h.1⟩

theorem terminal_product (f : RightUnique d) (i j k l : Bool) :
    mul (E (terminal d) i j) (E (terminal d) k l) =
      if j = k then E (terminal d) i l else zero :=
  product _ (terminal_unique d f) (terminal_law d) i j k l

theorem terminal_distinct (f : RightUnique d) (h : dom (mul d d) ≠ dom d)
    (i j k l : Bool) :
    E (terminal d) i j = E (terminal d) k l ↔ i = k ∧ j = l :=
  distinct _ (terminal_law d) ((available d f).mp h) i j k l

theorem terminal_closure (f : RightUnique d) (r : Rel B) :
    Generated (terminal d) r ↔ r = zero ∨ ∃ i j, r = E (terminal d) i j :=
  closure _ (terminal_unique d f) (terminal_law d) r

theorem terminal_noncommuting (f : RightUnique d) :
    dom (mul d d) ≠ dom d ↔
      mul (terminal d) (rev (terminal d)) ≠ mul (rev (terminal d)) (terminal d) := by
  rw [available d f]
  constructor
  · exact noncommuting _ (terminal_unique d f) (terminal_law d)
  · intro h e
    rw [e] at h
    exact h rfl

#print axioms restriction
#print axioms terminal_product
#print axioms terminal_distinct
#print axioms terminal_closure
#print axioms terminal_noncommuting
#print axioms product
#print axioms distinct
#print axioms noncommuting
#print axioms closure
#print axioms empty_case

end OneLaw.Partial
