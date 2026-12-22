import Obelisk.Recovery

namespace Applicability
variable {X : Type} (D : X → X → Bool)

inductive Query (X : Type)
| leaf (x y : X)
| join (p q : Query X)

def answer : Query X → Bool
| .leaf x y => D x y
| .join p q => answer p != answer q

-- No choice of which original item is the zero answer.
def step (bit : Bool) (i : Bool) := if bit then !i else i
def transport : Query X → Bool → Bool
| .leaf x y, i => step (D x y) i
| .join p q, i => transport q (transport p i)

theorem collapse (t : Query X) (i : Bool) :
    transport D t i = step (answer D t) i := by
  induction t generalizing i with
  | leaf => rfl
  | join p q hp hq =>
    rw [transport, hq, hp, answer]
    cases answer D p <;> cases answer D q <;> cases i <;> rfl

def pin (a b : X) (i : Bool) := if i then b else a

theorem pair (diag : ∀ x, D x x = false) (sym : ∀ x y, D x y = D y x)
    {a b} (e : D a b = true) (i j : Bool) :
    D (pin a b i) (pin a b j) = (i != j) := by
  have g := (sym b a).trans e
  cases i <;> cases j <;> simp [pin,diag,e,g]

theorem uniqueEnd (diag : ∀ x, D x x = false) (sym : ∀ x y, D x y = D y x)
    {a b} (e : D a b = true) (i j bit : Bool) :
    D (pin a b i) (pin a b j) = bit ↔ j = step bit i := by
  rw [pair D diag sym e]
  cases i <;> cases j <;> cases bit <;> decide

theorem readBack (diag : ∀ x, D x x = false) (sym : ∀ x y, D x y = D y x)
    {a b} (e : D a b = true) (t : Query X) (i : Bool) :
    D (pin a b i) (pin a b (transport D t i)) = answer D t :=
  (uniqueEnd D diag sym e i _ _).mpr (collapse D t i)

theorem feedback (diag : ∀ x, D x x = false) (sym : ∀ x y, D x y = D y x)
    {a b} (e : D a b = true) (p q : Query X) (i : Bool) :
    D (pin a b (transport D p i)) (pin a b (transport D q i)) =
      answer D (.join p q) := by
  rw [pair D diag sym e,collapse,collapse,answer]
  cases answer D p <;> cases answer D q <;> cases i <;> rfl

-- Exact boundary when the only way back is a fixed code g.
theorem code (diag : ∀ x, D x x = false) (sym : ∀ x y, D x y = D y x)
    (g : Bool → X) :
    (∀ i j : Bool, D (g i) (g j) = (i != j)) ↔ D (g false) (g true) = true := by
  constructor
  · intro h
    exact h false true
  · intro h i j
    have u := (sym (g true) (g false)).trans h
    cases i <;> cases j <;> simp [diag,h,u]

-- With no way back a final primitive comparison can read only two bare inputs.
theorem flatImpossible (i j : Fin 4) :
    ¬ ∀ v : Fin 4 → Bool, (v i != v j) =
      ((v 0 != v 1) != (v 2 != v 3)) := by
  intro h
  have a := h (fun u => decide (u = 0))
  have b := h (fun u => decide (u = 1))
  have c := h (fun u => decide (u = 2))
  have d := h (fun u => decide (u = 3))
  revert a b c d
  clear h
  revert i j
  decide

def Recovers {Y Z W : Type} (read : Y → Z) (target : Y → W) :=
  ∃ decode : {z // ∃ y, read y = z} → W, ∀ y, decode ⟨read y, y, rfl⟩ = target y

def relative (x : Bool × Bool) := x.1 != x.2

theorem noOrigin : ¬ Recovers relative id := by
  intro h
  have bad := (Obelisk.recovery_iff_constant_on_fibres relative id).mp h
    (false,false) (true,true) rfl
  contradiction

theorem bitRepair {Z : Type} (extra : Bool × Bool → Z) :
    Recovers (fun x => (relative x, extra x)) id ↔
      ∀ i j, extra (i,j) ≠ extra (!i,!j) := by
  unfold Recovers
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h i j e
    have same : relative (i,j) = relative (!i,!j) := by cases i <;> cases j <;> rfl
    have bad := h (i,j) (!i,!j) (Prod.ext same e)
    cases i <;> cases j <;> contradiction
  · rintro h ⟨i,j⟩ ⟨u,v⟩ he
    have s : relative (i,j) = relative (u,v) := congrArg Prod.fst he
    have e : extra (i,j) = extra (u,v) := congrArg Prod.snd he
    cases i <;> cases j <;> cases u <;> cases v <;>
      first | rfl | contradiction | exact False.elim (h _ _ e)

theorem repair : Recovers (fun x => (relative x, x.1)) id :=
  (bitRepair Prod.fst).mpr (by intro i j; cases i <;> decide +revert)
end Applicability

namespace Applicability
variable {X : Type} (D : X → X → Bool)

theorem whole (sym : ∀ x y, D x y = D y x) (p : X) :
    (∀ x y z, D x z = (D x y != D y z)) ↔
    ∃ c : X → Bool, ∀ x y, D x y = (c x != c y) := by
  constructor
  · intro h
    refine ⟨D p,fun x y => ?_⟩
    exact (h x p y).trans (by rw [sym x p])
  · rintro ⟨c,h⟩ x y z
    simp only [h]
    cases c x <;> cases c y <;> cases c z <;> rfl

theorem evenTriangle (diag : ∀ x, D x x = false) (sym : ∀ x y, D x y = D y x)
    (p : X) :
    (∀ x y z u v w, D x y = D u v → D y z = D v w → D x z = D u w) ↔
    ∀ x y z, D x z = (D x y != D y z) := by
  constructor
  · intro h x y z
    cases i : D x y <;> cases j : D y z
    · exact (h x y z p p p (i.trans (diag p).symm) (j.trans (diag p).symm)).trans (diag p)
    · exact (h x y z y y z (i.trans (diag y).symm) rfl).trans j
    · exact (h x y z x y y rfl (j.trans (diag y).symm)).trans i
    · exact (h x y z x y x rfl (j.trans ((sym y x).trans i).symm)).trans (diag x)
  · intro h x y z u v w a b
    rw [h x y z,h u v w,a,b]

theorem triangleRecovery (diag : ∀ x, D x x = false) (sym : ∀ x y, D x y = D y x)
    (p : X) :
    Recovers (fun t : X × X × X => (D t.1 t.2.1,D t.2.1 t.2.2))
      (fun t => D t.1 t.2.2) ↔ ∃ c : X → Bool, ∀ x y, D x y = (c x != c y) := by
  unfold Recovers
  rw [Obelisk.recovery_iff_constant_on_fibres, ← whole D sym p, ← evenTriangle D diag sym p]
  constructor
  · intro h x y z u v w a b
    exact h (x,y,z) (u,v,w) (Prod.ext a b)
  · rintro h ⟨x,y,z⟩ ⟨u,v,w⟩ eq
    exact h x y z u v w (congrArg Prod.fst eq) (congrArg Prod.snd eq)

def defect (t : X × X × X) := (D t.1 t.2.1 != D t.2.1 t.2.2) != D t.1 t.2.2

theorem repaired :
    Recovers (fun t : X × X × X => ((D t.1 t.2.1,D t.2.1 t.2.2),defect D t))
      (fun t => D t.1 t.2.2) := by
  unfold Recovers
  rw [Obelisk.recovery_iff_constant_on_fibres]
  rintro ⟨x,y,z⟩ ⟨u,v,w⟩ eq
  have a : D x y = D u v := congrArg (fun t => t.1.1) eq
  have b : D y z = D v w := congrArg (fun t => t.1.2) eq
  have e : defect D (x,y,z) = defect D (u,v,w) := congrArg Prod.snd eq
  simp only [defect,a,b] at e
  change D x z = D u w
  cases i : D u v <;> cases j : D v w <;> cases k : D x z <;> cases l : D u w <;>
    simp_all
end Applicability
