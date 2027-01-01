import Limit
/-! Departure charges under reversible menus. No probability or measure. -/
namespace R44
open scoped Classical
variable {X M O I : Type*} [AddCommGroup M]

def Depart (R : X → X → Prop) (q : X → M) (x y : X) (a : M) :=
  R x y ∧ a = q x

theorem backtrack {R : X → X → Prop} {q : X → M}
    (h : Closed (Depart R q)) {x y : X} (e : R x y) (v : R y x) : q x + q y = 0 :=
  h x _ _ ((one (E:=Depart R q) (a:=q x) (y:=y) ⟨e,rfl⟩).snoc ⟨v,rfl⟩)

/-- The two possible partial sums are exact, regardless of which move is taken. -/
theorem alternate {R : X → X → Prop} {q : X → M}
    (h : ∀ x y, R x y → q x + q y = 0)
    {x y : X} {l : List X} {a : M} (w : Walk (Depart R q) x l y a) :
    (a = 0 ∧ q y = q x) ∨ (a = q x ∧ q x + q y = 0) := by
  induction w with
  | nil => exact .inl ⟨rfl,rfl⟩
  | @snoc y t _ u v _ e ih =>
    obtain ⟨g,rfl⟩ := e
    have kill := h _ _ g
    rcases ih with ⟨rfl,eq⟩|⟨rfl,eq⟩
    · exact .inr ⟨by simp [eq],by rw [← eq];exact kill⟩
    · exact .inl ⟨eq,add_right_cancel ((add_comm _ _).trans (kill.trans eq.symm))⟩

theorem edge_test {R : X → X → Prop} {q : X → M}
    (sym : ∀ x y, R x y → R y x) (nt : ∀ a : M, a + a = 0 → a = 0) :
    Closed (Depart R q) ↔ ∀ x y, R x y → q x + q y = 0 := by
  refine ⟨fun h x y e => backtrack h e (sym _ _ e), fun h x l a w => ?_⟩
  rcases alternate h w with he|ho
  · exact he.1
  · exact ho.1.trans (nt _ ho.2)

/-- One coordinate per required fibre. -/
noncomputable def charge (r : X → O) (s : X → ℤ) (x : X) (u : O) : ℤ :=
  if r x = u then s x else 0

theorem no_two (a : O → ℤ) (h : a + a = 0) : a = 0 := by
  funext i
  have t := congrFun h i
  change a i + a i = 0 at t
  change a i = 0
  omega

theorem edge_charge {r : X → O} {s : X → ℤ} {x y : X} (ne : s x ≠ 0) :
    charge r s x + charge r s y = 0 ↔ r x = r y ∧ s x + s y = 0 := by
  constructor
  · intro h
    have v := congrFun h (r x)
    by_cases eq : r x = r y
    · exact ⟨eq,by simpa [charge,eq] using v⟩
    · exact (ne (by simpa [charge,Ne.symm eq] using v)).elim
  · rintro ⟨g,h⟩
    funext i
    by_cases eq : r y = i <;> simp [charge,g,eq,h]

theorem fibre_test (R : X → X → Prop) (r : X → O) (s : X → ℤ)
    (sym : ∀ x y, R x y → R y x) (nz : ∀ x, s x ≠ 0) :
    Closed (Depart R (charge r s)) ↔
      ∀ x y, R x y → r x = r y ∧ s x + s y = 0 := by
  rw [edge_test sym no_two]
  exact ⟨fun h x y e => (edge_charge (nz x)).mp (h x y e),
    fun h x y e => (edge_charge (nz x)).mpr (h x y e)⟩

def Menu (f : I → X → X) (x y : X) := ∃ i, f i x = y

theorem menu_test (f : I → X → X) (inv : ∀ i, Function.Involutive (f i))
    (r : X → O) (s : X → ℤ) (nz : ∀ x, s x ≠ 0) :
    Closed (Depart (Menu f) (charge r s)) ↔
      ∀ i x, r (f i x) = r x ∧ s (f i x) = -s x := by
  have sym : ∀ x y, Menu f x y → Menu f y x := by
    rintro x _ ⟨i,rfl⟩
    exact ⟨i,inv i x⟩
  rw [fibre_test _ _ _ sym nz]
  constructor
  · intro h i x
    obtain ⟨hr,hs⟩ := h x _ ⟨i,rfl⟩
    exact ⟨hr.symm,by omega⟩
  · rintro h x _ ⟨i,rfl⟩
    obtain ⟨hr,hs⟩ := h i x
    exact ⟨hr.symm,by omega⟩

theorem stationary_obstruction (R : X → X → Prop) (r : X → O) (s : X → ℤ)
    {x : X} (miss : R x x) (nz : s x ≠ 0) :
    ¬ Closed (Depart R (charge r s)) := by
  intro h
  have e := h _ _ _ (one (E:=Depart R (charge r s)) (a:=charge r s x) (y:=x) ⟨miss,rfl⟩)
  exact nz (by simpa [charge] using congrFun e (r x))

theorem frozen {R : X → X → Prop} {r : X → O} {s : X → ℤ}
    (h : Closed (Depart R (charge r s)))
    (sym : ∀ x y, R x y → R y x) (nz : ∀ x, s x ≠ 0)
    {x y : X} {l : List X} {a : O → ℤ}
    (w : Walk (Depart R (charge r s)) x l y a) : r x = r y := by
  induction w with
  | nil => rfl
  | snoc _ e ih => exact ih.trans (((fibre_test R r s sym nz).mp h _ _ e.1).1)

def binary (x : Bool) : ℤ := if x then -1 else 1

theorem alternating_control :
    Closed (Depart (Menu (fun (_ : Unit) (x : Bool) => !x))
      (charge (fun _ => ()) binary)) := by
  apply (menu_test _ (by intro i x; simp) _ _ (by intro x; cases x <;> decide)).mpr
  intro i x
  cases x <;> decide

theorem same_hit_control :
    ¬ Closed (Depart (Menu (fun (_ : Unit) (x : Bool) => !x))
      (charge (fun _ => ()) (fun _ => 1))) := by
  intro h
  have t := (menu_test _ (by intro i x; simp) _ _ (by intro x; decide)).mp h () false
  exact (by decide : ¬ ((1:ℤ) = -1)) t.2

theorem retained_control :
    ¬ Closed (Depart (Menu (fun (_ : Unit) (x : Bool) => !x))
      (charge id binary)) := by
  intro h
  have t := (menu_test _ (by intro i x; simp) _ _ (by intro x; cases x <;> decide)).mp h () false
  exact (by decide : true ≠ false) t.1

/-- Any two cancelling integer readings on a reversible graph have
constant product on each component. Take one reading to be the bipartition. -/
theorem product_rigid {R : X → X → Prop} (sym : ∀ x y, R x y → R y x)
    {s t : X → ℤ} (ok : Closed (Depart R s))
    (alt : ∀ x y, R x y → t x + t y = 0)
    {x y : X} {l : List X} {a : M} {E : X → X → M → Prop}
    (proj : ∀ u v b, E u v b → R u v)
    (w : Walk E x l y a) : s x * t x = s y * t y := by
  induction w with
  | nil => rfl
  | @snoc y z _ _ _ _ e ih =>
    have f := proj _ _ _ e
    have hs := backtrack ok f (sym _ _ f)
    have ht := alt _ _ f
    rw [ih, show s z = -s y by omega, show t z = -t y by omega, neg_mul_neg]

theorem even_reversal {R : X → X → Prop} (sym : ∀ x y, R x y → R y x)
    {s t : X → ℤ} (alt : ∀ x y, R x y → t x + t y = 0)
    {x y : X} {l : List X} {a : M} {E : X → X → M → Prop}
    (proj : ∀ u v b, E u v b → R u v)
    (w : Walk E x l y a) (same : t y = t x) (nt : t x ≠ 0)
    (flip : s y = -s x) (ns : s x ≠ 0) : ¬ Closed (Depart R s) := by
  intro ok
  have h := product_rigid sym ok alt proj w
  rw [same, flip, neg_mul] at h
  exact (mul_ne_zero ns nt) (by omega)

end R44

#print axioms R44.backtrack
#print axioms R44.alternate
#print axioms R44.edge_test
#print axioms R44.no_two
#print axioms R44.edge_charge
#print axioms R44.fibre_test
#print axioms R44.menu_test
#print axioms R44.stationary_obstruction
#print axioms R44.frozen
#print axioms R44.alternating_control
#print axioms R44.same_hit_control
#print axioms R44.retained_control
#print axioms R44.product_rigid
#print axioms R44.even_reversal
