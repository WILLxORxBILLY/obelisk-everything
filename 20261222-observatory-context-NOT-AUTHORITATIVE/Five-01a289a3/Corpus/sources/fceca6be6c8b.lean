import Obelisk.Recovery

namespace Variation
variable {V : Type} (D : V → V → Bool)

def Square (p q : V) : Prop := ∀ a b : Bool, ∃ x, D p x = a ∧ D q x = b
def Below (p q : V) : Prop :=
  (∀ x, D p x = true → D q x = true) ∧ ∃ y, D p y = false ∧ D q y = true
def Fork (p q : V) : Prop :=
  D p q = false ∧ (∃ z, D p z = true ∧ D q z = true) ∧ D p ≠ D q

theorem localChoice (silent : ∀ x, D x x = false) {p q : V} (f : Fork D p q) :
    Square D p q ∨ Below D p q ∨ Below D q p := by
  classical
  obtain ⟨hp,⟨z,hz,hz'⟩,ne⟩ := f
  by_cases a : ∃ x, D p x = true ∧ D q x = false
  · by_cases b : ∃ y, D p y = false ∧ D q y = true
    · left
      intro i j
      cases i <;> cases j
      · exact ⟨q,hp,silent q⟩
      · exact b
      · exact a
      · exact ⟨z,hz,hz'⟩
    · right; right
      obtain ⟨x, hx, hx'⟩ := a
      refine ⟨?_,x,hx',hx⟩
      intro y hy
      cases h : D p y with
      | true => rfl
      | false => exact False.elim (b ⟨y,h,hy⟩)
  · right; left
    refine ⟨?_,?_⟩
    · intro y hy
      cases h : D q y with
      | true => rfl
      | false => exact False.elim (a ⟨y,hy,h⟩)
    · apply Classical.byContradiction
      intro b
      apply ne
      funext y
      cases h : D p y <;> cases k : D q y
      · rfl
      · exact False.elim (b ⟨y,h,k⟩)
      · exact False.elim (a ⟨y,h,k⟩)
      · rfl

theorem exclusive {p q : V} (s : Square D p q) :
    ¬ Below D p q ∧ ¬ Below D q p := by
  obtain ⟨x,h,k⟩ := s true false
  obtain ⟨y,i,j⟩ := s false true
  exact ⟨fun b => Bool.noConfusion (k.symm.trans (b.1 x h)),
         fun b => Bool.noConfusion (i.symm.trans (b.1 y j))⟩

inductive Walk (p : V) : V → Prop where
  | start : Walk p p
  | step {u v} : Walk p u → D u v = true → Walk p v

theorem findFork (symm : ∀ u v, D u v = D v u)
    {p q : V} (walk : Walk D p q) (neg : D p q = false) (ne : D p ≠ D q) :
    ∃ u v, Fork D u v := by
  induction walk with
  | start => exact False.elim (ne rfl)
  | @step u v _ edge ih =>
    cases h : D p u with
    | true => exact ⟨p,v,neg,⟨u,h,by rw [symm v u]; assumption⟩,ne⟩
    | false =>
      apply ih h
      intro eq
      rw [eq] at neg
      exact Bool.noConfusion (neg.symm.trans edge)

def Moves (p q : V) :=
  ∃ f : V → V, (∀ u v, D (f u) (f v) = D u v) ∧ f p = q ∧ f q = p

theorem noSwap {p q : V} (h : Below D p q) (m : Moves D p q) : False := by
  obtain ⟨f,preserve,hp,hq⟩ := m
  obtain ⟨inc,x,hx,kx⟩ := h
  have i := preserve q x
  have j := preserve p x
  rw [hq,kx] at i
  rw [hp,hx] at j
  exact Bool.noConfusion (j.symm.trans (inc _ i))

theorem symmetricFork (silent : ∀ x, D x x = false)
    {p q : V} (f : Fork D p q) (m : Moves D p q) : Square D p q := by
  rcases localChoice D silent f with s | h | h
  · exact s
  · exact False.elim (noSwap D h m)
  · obtain ⟨g,r,i,j⟩ := m
    exact False.elim (noSwap D h ⟨g,r,j,i⟩)
end Variation

namespace Variation
-- Worlds are two marks. Observations contain the entire support of pairwise
-- disagreement. The restricted family removes only the corner (true,true).
def allowed (full a b : Bool) : Prop := full = true ∨ a = false ∨ b = false
def observed (full d : Bool) : Prop :=
  ∃ a b, allowed full a b ∧ (a ^^ b) = d
def free (full : Bool) : Prop := ∀ a b, allowed full a b

theorem same : observed false = observed true := by
  funext d
  apply propext
  constructor
  · intro _
    exact ⟨false,d,Or.inl rfl,by cases d <;> rfl⟩
  · intro _
    exact ⟨false,d,Or.inr (Or.inl rfl),by cases d <;> rfl⟩

theorem distinct : free false ≠ free true := by
  intro h
  have p : free true := fun _ _ => Or.inl rfl
  rw [← h] at p
  have bad := p true true
  simp [allowed] at bad

def Recovers {X Y Z : Type} (read : X → Y) (target : X → Z) :=
  ∃ decode : {y // ∃ x, read x = y} → Z, ∀ x, decode ⟨read x, x, rfl⟩ = target x

theorem missingCorner :
    ¬ Recovers observed free :=
  fun h => distinct ((Obelisk.recovery_iff_constant_on_fibres observed free).mp h
    false true same)

theorem cornerRepair {Y : Type} (extra : Bool → Y) :
    Recovers (fun s => (observed s, extra s)) free ↔ extra false ≠ extra true := by
  unfold Recovers
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h e
    exact distinct (h false true (Prod.ext same e))
  · intro h x y e
    have a := congrArg Prod.snd e
    change extra x = extra y at a
    cases x <;> cases y <;> first | rfl | exact False.elim (h a) | exact False.elim (h a.symm)
end Variation

namespace Variation
-- Pair variation needs only a global exchange of the two marks.
theorem exchangeSquare {X : Type} (a b : X → Bool)
    (exchange : ∀ x, ∃ y, a y = !(a x) ∧ b y = !(b x))
    (agree : ∃ x, a x = b x) (differ : ∃ x, a x ≠ b x) :
    ∀ i j, ∃ x, a x = i ∧ b x = j := by
  obtain ⟨x,hx⟩ := agree
  obtain ⟨y,hy⟩ := differ
  obtain ⟨u,hu,ku⟩ := exchange x
  obtain ⟨v,hv,kv⟩ := exchange y
  have diag : ∀ i, ∃ z, a z = i ∧ b z = i := by
    intro i
    by_cases h : a x = i
    · exact ⟨x,h,hx.symm.trans h⟩
    · refine ⟨u,?_,?_⟩ <;> cases i <;> cases ha : a x <;> simp_all
  have off : ∀ i, ∃ z, a z = i ∧ b z = !i := by
    intro i
    by_cases h : a y = i
    · exact ⟨y,h,by cases i <;> cases ha : a y <;> cases hb : b y <;> simp_all⟩
    · refine ⟨v,?_,?_⟩ <;> cases i <;> cases ha : a y <;> cases hb : b y <;> simp_all
  intro i j
  cases i <;> cases j
  · exact diag false
  · exact off false
  · exact off true
  · exact diag true
end Variation
