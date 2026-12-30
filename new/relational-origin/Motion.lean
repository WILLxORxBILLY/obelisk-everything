import Origin
open Origin
namespace Motion
variable {V : Type} (M : Rows V)
def Pres (f : V → V) := ∀ a b, M.B (f a) (f b) = M.B a b
def Acts (f : V → V) := ∃ x, f x ≠ x
def Within (f g : V → V) := ∀ x, g x = x → f x = x
def Minimal (f : V → V) := Pres M f ∧ Acts f ∧
  ∀ g, Pres M g → Acts g → Within g f → Within f g

theorem cancel (x y : V) : M.add x y = M.z ↔ x = y := by
  constructor
  · intro h
    apply M.sep
    intro w
    have e := M.lin x y w
    rw [h, M.empty] at e
    revert e
    cases M.B x w <;> cases M.B y w <;> decide
  · intro h
    apply M.sep
    intro w
    simp [M.lin, M.empty, h]

theorem hit (q : V) (hn : q ≠ M.z) : ∃ x, M.B x q = true := by
  apply Classical.byContradiction
  intro h
  apply hn
  apply M.sep
  intro x
  rw [M.sym, M.empty]
  cases e : M.B x q with
  | false => rfl
  | true => exact (h ⟨x,e⟩).elim

theorem fixed (q x : V) : turn M q x = x ↔ M.B x q = false := by
  unfold turn
  cases e : M.B x q with
  | false => simp
  | true =>
    simp only [ite_true, Bool.true_eq_false, iff_false]
    intro h
    have g := M.lin x q x
    rw [h, M.sym q x, M.alt, e] at g
    contradiction

theorem acts (q : V) (hn : q ≠ M.z) : Acts (turn M q) := by
  obtain ⟨x,h⟩ := hit M q hn
  exact ⟨x,fun e => by have g := (fixed M q x).mp e; simp [h] at g⟩

-- Nested nonempty supports of linear binary questions coincide.
theorem nested (p q : V) (hp : p ≠ M.z) (le : Within (turn M p) (turn M q)) : p = q := by
  have h (x : V) (g : M.B x q = false) : M.B x p = false :=
    (fixed M p x).mp (le x ((fixed M q x).mpr g))
  obtain ⟨w,hw⟩ := hit M p hp
  have tw : M.B w q = true := by
    cases e : M.B w q with
    | false => exact (by simpa [hw] using h w e)
    | true => rfl
  apply M.sep
  intro x
  rw [M.sym p x, M.sym q x]
  cases e : M.B x q with
  | false => exact h x e
  | true =>
    have g := h (M.add x w) (by simp [M.lin, e, tw])
    simpa [M.lin, hw] using g

theorem below (f : V → V) (hf : Pres M f) (x : V) :
    Within (turn M (M.add x (f x))) f := by
  intro w hw
  rw [fixed, M.sym, M.lin]
  have e := hf x w
  rw [hw] at e
  simp [e]

theorem rigid (q : V) (f : V → V) (hf : Pres M f) (ha : Acts f)
    (le : Within f (turn M q)) : f = turn M q := by
  have delta (x : V) (hx : f x ≠ x) : M.add x (f x) = q :=
    nested M _ _ (fun g => hx ((cancel M x (f x)).mp g).symm)
      (fun w h => below M f hf x w (le w h))
  obtain ⟨w,hw⟩ := ha
  have rev := below M f hf w
  rw [delta w hw] at rev
  funext x
  by_cases eq : f x = x
  · exact eq.trans (rev x eq).symm
  have pos : M.B x q = true := by
    cases e : M.B x q with
    | false => exact (eq (le x ((fixed M q x).mpr e))).elim
    | true => rfl
  unfold turn
  rw [ite_eq_left pos, ← delta x eq]
  apply M.sep
  intro v
  simp [M.lin]

theorem classification (f : V → V) :
    Minimal M f ↔ ∃ q, q ≠ M.z ∧ f = turn M q := by
  constructor
  · rintro ⟨hf,⟨x,hx⟩,hmin⟩
    have ne : M.add x (f x) ≠ M.z := fun h => hx ((cancel M _ _).mp h).symm
    exact ⟨_,ne,rigid M _ f hf ⟨x,hx⟩
      (hmin _ (preserves M _) (acts M _ ne) (below M f hf x))⟩
  · rintro ⟨q,hq,rfl⟩
    refine ⟨preserves M _,acts M q hq,?_⟩
    intro g hg ga le
    rw [rigid M q g hg ga le]
    exact fun _ h => h

def Distinguishes (x y z : V) := ∀ f, Minimal M f →
  (f z ≠ z ↔ ((f x ≠ x ∧ f y = y) ∨ (f x = x ∧ f y ≠ y)))

theorem fusion (x y z : V) : Distinguishes M x y z ↔ z = M.add x y := by
  constructor
  · intro h
    apply M.sep
    intro q
    by_cases eq : q = M.z
    · rw [eq, M.sym, M.empty, M.sym, M.empty]
    have g := h (turn M q) ((classification M _).mpr ⟨q,eq,rfl⟩)
    simp only [ne_eq, fixed] at g
    rw [M.lin]
    revert g
    cases M.B z q <;> cases M.B x q <;> cases M.B y q <;> decide
  · rintro rfl f hf
    obtain ⟨q,_,rfl⟩ := (classification M f).mp hf
    simp only [ne_eq, fixed, M.lin]
    cases M.B x q <;> cases M.B y q <;> decide

-- An observed motion identifies its port from any changed pair.
theorem name (f : V → V) (hf : Minimal M f) (x : V) (hx : f x ≠ x) :
    ∀ z, Distinguishes M x (f x) z ↔ f = turn M z := by
  obtain ⟨q,hq,rfl⟩ := (classification M f).mp hf
  have d : M.add x (turn M q x) = q :=
    nested M _ _ (fun h => hx ((cancel M _ _).mp h).symm) (below M _ (preserves M q) x)
  intro z
  rw [fusion,d]
  constructor
  · rintro rfl
    rfl
  · intro e
    exact (nested M _ _ hq (fun _ g => by rw [e]; exact g)).symm

-- This recipe queries only the given family of maps, application and equality.
def Different (q y : V) := ∃ f x, Minimal M f ∧ f x ≠ x ∧
    Distinguishes M x (f x) q ∧ f y ≠ y

theorem otherness (q y : V) : Different M q y ↔ M.B q y = true := by
  rw [M.sym q y]
  constructor
  · rintro ⟨f,x,hf,hx,d,hy⟩
    rw [(name M f hf x hx q).mp d] at hy
    cases eq : M.B y q with
    | false => exact (hy ((fixed M q y).mpr eq)).elim
    | true => rfl
  · intro b
    have ne : q ≠ M.z := by
      intro e
      rw [e, M.sym, M.empty] at b
      contradiction
    have hy : turn M q y ≠ y := fun e => by
      have g := (fixed M q y).mp e
      rw [b] at g
      contradiction
    have h := (classification M _).mpr ⟨q,ne,rfl⟩
    exact ⟨turn M q, y, h, hy, (name M _ h y hy q).mpr rfl, hy⟩

def Commute (f g : V → V) := ∀ u, f (g u) = g (f u)

theorem commutation (p q : V) : Commute (turn M p) (turn M q) ↔ M.B p q = false := by
  constructor
  · intro h
    cases e : M.B p q with
    | false => rfl
    | true =>
      have g := h p
      rw [(fixed M p p).mpr (M.alt p)] at g
      have s := (fixed M p (turn M q p)).mp g
      simp [turn, M.lin, M.alt, e, M.sym q p] at s
  · intro h v
    have same (w x y : V) (hs : M.B y x = false) :
        M.B (turn M y w) x = M.B w x := by
      unfold turn
      split <;> simp [M.lin, hs]
    unfold turn
    have left := same v p q ((M.sym q p).trans h)
    have rightSide := same v q p h
    unfold turn at left rightSide
    rw [left,rightSide]
    apply M.sep
    intro x
    cases a : M.B v p <;> cases b : M.B v q <;> simp [M.lin, Bool.xor_comm, Bool.xor_left_comm]

#print axioms commutation
#print axioms otherness
#print axioms classification
#print axioms fusion
#print axioms name
end Motion
