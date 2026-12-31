import Std
namespace Stars
variable {V I : Type}

def End (a b i : V) := i=a ∨ i=b
def Enabled (G : I → V → V → Prop) (a : V) (x : I → V) (i : I) (u v : V) :=
  G i u v ∧ x i = u ∧ v ≠ a

-- Joint observations consist of endpoint membership and all one-letter permissions.
def Same (G : I → V → V → Prop) (a b : V) (x y : I → V) :=
  (∀ i t, End a (x i) t ↔ End b (y i) t) ∧
  (∀ i u v, Enabled G a x i u v ↔ Enabled G b y i u v)

def Trap (G : I → V → V → Prop) (a b : V) (x y : I → V) :=
  ∀ i, x i = b ∧ y i = a ∧ (∀ v, G i b v → v = a) ∧ (∀ v, G i a v → v = b)

theorem obstruction (G : I → V → V → Prop) {a b : V} (ne : a ≠ b) (x y : I → V) :
    Same G a b x y ↔ Trap G a b x y := by
  constructor
  · rintro ⟨inc,allow⟩ i
    have hx := (inc i b).mpr (.inl rfl) |>.resolve_left (Ne.symm ne)
    have hy := (inc i a).mp (.inl rfl) |>.resolve_left ne
    refine ⟨hx.symm,hy.symm,?_,?_⟩
    · intro v h
      apply Classical.byContradiction
      intro p
      have e := (allow i b v).mp ⟨h,hx.symm,p⟩
      exact ne (hy.trans e.2.1)
    · intro v h
      apply Classical.byContradiction
      intro p
      have e := (allow i a v).mpr ⟨h,hy.symm,p⟩
      exact ne (e.2.1.symm.trans hx.symm)
  · intro t
    constructor
    · intro i j
      obtain ⟨p,q,_⟩ := t i
      simp [End,p,q,or_comm]
    · intro i u v
      obtain ⟨p,q,h,k⟩ := t i
      constructor
      · rintro ⟨g,s,l⟩
        rw [← s,p] at g
        exact False.elim (l (h v g))
      · rintro ⟨g,s,l⟩
        rw [← s,q] at g
        exact False.elim (l (k v g))

theorem twoArms {a x y i : V} (h : x ≠ y) :
    (End a x i ∧ End a y i) ↔ i = a := by
  constructor
  · rintro ⟨p,q⟩
    exact p.elim id (fun u => q.elim id (fun v => False.elim (h (u.symm.trans v))))
  · exact fun e => ⟨.inl e,.inl e⟩

-- A probe to a noncandidate breaks the obstruction at either end.
theorem outlet {G : I → V → V → Prop} {a b z : V} (ne : a ≠ b)
    (safe : z ≠ b) {i : I} (g : G i a z) (x y : I → V) : ¬Same G a b x y := by
  intro h
  exact safe (((obstruction G ne x y).mp h i).2.2.2 z g)

#print axioms obstruction
#print axioms twoArms
#print axioms outlet
end Stars
