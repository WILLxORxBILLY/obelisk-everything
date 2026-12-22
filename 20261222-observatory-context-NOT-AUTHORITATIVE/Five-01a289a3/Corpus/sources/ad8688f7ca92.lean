import Obelisk.Recovery
namespace Actual
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192
abbrev V := Fin 7
def edge (i j : V) : Bool := decide (i ≠ j ∧ (i.val < 2 ∨ j.val < 2 ∨
    i.val+1=j.val ∨ j.val+1=i.val ∨ i.val+4=j.val ∨ j.val+4=i.val))
def hub (i : V) := decide (i.val < 2)
def common (i j x : V) := edge i x && edge j x

-- Only positive atoms, conjunction and existential quantification.
def marked (i : V) : Prop := ∃ j a b c d e, edge i j = true ∧
  common i j a = true ∧ common i j b = true ∧ common i j c = true ∧
  common i j d = true ∧ common i j e = true ∧ edge a b = true ∧
  edge b c = true ∧ edge c d = true ∧ edge d e = true ∧ edge e a = true

def Keeps (f : V → V) := ∀ i j, edge i j = true → edge (f i) (f j) = true
theorem transport (f : V → V) (p : Keeps f) (i : V) (h : marked i) : marked (f i) := by
  obtain ⟨j,a,b,c,d,e,u,v,w,x,y,z,r,s,t,l,m⟩ := h
  have aux (k : V) (h : common i j k = true) : common (f i) (f j) (f k) = true := by
    simp only [common,Bool.and_eq_true] at *
    exact ⟨p _ _ h.1,p _ _ h.2⟩
  exact ⟨f j,f a,f b,f c,f d,f e,p _ _ u,aux _ v,aux _ w,aux _ x,aux _ y,aux _ z,
    p _ _ r,p _ _ s,p _ _ t,p _ _ l,p _ _ m⟩

def side (j x : V) := decide (x.val < 2 ∧ (j.val < 2 ∨ x.val = 0))
theorem bip : ∀ i j a b, hub i = false → edge i j = true → common i j a = true →
    common i j b = true → edge a b = true → side j a ≠ side j b := by decide +kernel

theorem exact_mark (i : V) : marked i ↔ hub i = true := by
  constructor
  · rintro ⟨j,a,b,c,d,e,u,v,w,x,y,z,r,s,t,l,m⟩
    cases k : hub i with
    | true => rfl
    | false =>
      have h : ∀ A B C D E : Bool, A ≠ B → B ≠ C → C ≠ D → D ≠ E → E ≠ A → False := by
        intro A B C D E
        cases A <;> cases B <;> cases C <;> cases D <;> cases E <;> simp
      exact (h _ _ _ _ _ (bip i j a b k u v w r) (bip i j b c k u w x s)
        (bip i j c d k u x y t) (bip i j d e k u y z l) (bip i j e a k u z v m)).elim
  · intro h
    have cases2 : ∀ x, hub x = true → x = 0 ∨ x = 1 := by decide
    rcases cases2 i h with rfl|rfl
    · exact ⟨1,2,3,4,5,6,by decide⟩
    · exact ⟨0,2,3,4,5,6,by decide⟩

theorem third : ∀ i, hub i = (edge 0 i ^^ edge 1 i) := by decide
theorem omitted : ¬ ∃ z, ∀ i, edge z i = true ↔ marked i := by
  simp only [exact_mark]
  decide

def plus : Option V → Option V → Bool
  | none, none => false
  | some i, none | none, some i => hub i
  | some i, some j => edge i j
def retract (r : V) : Option V → Option V
  | none => some r
  | some x => some x
theorem represented : ∀ i, plus none (some i) = true ↔ marked i := fun i => (exact_mark i).symm
theorem fold : ∀ r, hub r = false → ∀ x y, plus x y = true →
    plus (retract r x) (retract r y) = true := by
  intro r h x y
  cases x <;> cases y <;> simp only [plus,retract]
  · simp
  · exact (by decide : ∀ a b, hub a = false → hub b = true → edge a b = true) _ _ h
  · exact (by decide : ∀ a b, hub a = false → hub b = true → edge b a = true) _ _ h
  · exact id

def Recover {X Y Z : Type} (R : X → Y) (H : X → Z) :=
  ∃ d : {y // ∃ x, R x = y} → Z, ∀ x, d ⟨R x,x,rfl⟩ = H x
theorem erased : ¬ Recover (fun _ : Bool => edge) id := by
  unfold Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro h
  exact Bool.false_ne_true (h false true rfl)
theorem repair {Y : Type} (b : Bool → Y) :
    Recover (fun s => (edge,b s)) id ↔ b false ≠ b true := by
  unfold Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun h e => Bool.false_ne_true (h false true (Prod.ext rfl e))
  · intro h x y e
    have k := congrArg Prod.snd e
    cases x <;> cases y <;> simp_all

theorem diagonal {X : Type} (R : X → X → Prop) :
    ¬ ∃ z, ∀ i, R z i ↔ ¬ R i i := by
  rintro ⟨z,h⟩
  have n : ¬ R z z := fun p => (h z).mp p p
  exact n ((h z).mpr n)
#print axioms transport
#print axioms bip
#print axioms exact_mark
#print axioms third
#print axioms omitted
#print axioms represented
#print axioms fold
#print axioms erased
#print axioms repair
#print axioms diagonal
end Actual
