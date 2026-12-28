import ContactBoundary

/-! Maximal symmetric deployment under independent offers. A contact
relates two cells [a,b] and [c,d]. Its depth intervals intersect precisely
when a ≤ d and c ≤ b. No topology enters the maximality argument. -/
namespace Contact
open Obelisk Leg

abbrev Relation := Rat → Rat → Rat → Rat → Prop
def Meets (a b c d : Rat) := a ≤ d ∧ c ≤ b
def Valid (a b : Rat) := IsCell (ofPair a b ())
def CanRun (E : Relation) := ∃ L R : Offer,
  (∀ a b, Valid a b → a < b → L (a,b) b ∧ R (a,b) a) ∧
  ∀ a b c d, Valid a b → Valid c d → E a b c d →
    ∀ u v, L (a,c) u → R (b,d) v → Valid u v

theorem maximum (E : Relation) (rev : ∀ a b c d, E a b c d → E c d a b) :
    CanRun E ↔ ∀ a b c d, Valid a b → Valid c d → E a b c d → Meets a b c d := by
  constructor
  · rintro ⟨L,R,f,s⟩
    have left (a b c d : Rat) (x : Valid a b) (y : Valid c d) (k : E a b c d) :
        c ≤ b := by
      have u := (isCell_ofPair_iff ..).mp x
      have v := (isCell_ofPair_iff ..).mp y
      apply Classical.byContradiction
      intro n
      have l := (f a c ((isCell_ofPair_iff ..).mpr (by grind)) (by grind)).1
      have r := (f b d ((isCell_ofPair_iff ..).mpr (by grind)) (by grind)).2
      exact n ((isCell_ofPair_iff ..).mp (s a b c d x y k c b l r)).2.1
    exact fun a b c d x y k => ⟨left c d a b y x (rev a b c d k),left a b c d x y k⟩
  · intro h
    refine ⟨ends,ends,fun a b _ _ => by simp [ends],?_⟩
    intro a b c d x y k u v p q
    have m := h a b c d x y k
    simp only [Valid,isCell_ofPair_iff,ends,Meets] at x y m p q ⊢
    grind

theorem realizable : CanRun Meets :=
  (maximum Meets (fun _ _ _ _ h => ⟨h.2,h.1⟩)).mpr (fun _ _ _ _ _ _ h => h)

variable (w : Window)
def guard (e : Leg) := Meets (X w e).1 (Y w e).1 (X w e).2 (Y w e).2

theorem guarded (p : Patch) (t : Fin 2) (h : Covers p t) (e : Leg) :
    (edge p t e ∧ guard w e) ↔ e ≠ direct := by
  obtain ⟨x,y,z,u,v,q⟩ := read w
  obtain ⟨l,r⟩ := h
  have g := w.gap
  cases e <;> simp only [guard,Meets,v,q,x,y,z,u] <;> grind

def answers (t : Fin 2) (e : Leg) (u v : Rat) :=
  (edge (demo t) t e ∧ guard w e) ∧ ends (X w e) u ∧ ends (Y w e) v

theorem same (s t : Fin 2) : answers w s = answers w t := by
  funext e u v
  unfold answers
  rw [guarded w _ _ (both s),guarded w _ _ (both t)]

/-- Equal transcripts at arbitrary finite depth. Policies
may depend on the full past. Each step probes membership in the guarded
relation and can also update and read both of the earlier registers. -/
abbrev Seen := TwistStudy.Registers × Prop
abbrev Request := TwistStudy.Gate × Leg × Rat × Rat
def probe (t : Fin 2) (r : List Seen → Request) (s : TwistStudy.Registers) :
    Nat → List Seen
  | 0 => [(s,True)]
  | n+1 =>
    let past := probe t r s n
    let (g,e,u,v) := r past
    (TwistStudy.applyGate g (past.headD (s,True)).1,answers w t e u v) :: past

theorem adaptive (r : List Seen → Request) (s : TwistStudy.Registers) (n : Nat) :
    probe w 0 r s n = probe w 1 r s n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [probe,ih,same w 0 1]

theorem impossible (r : List Seen → Request) (s : TwistStudy.Registers) (n : Nat) :
    ¬ ∃ decode : {l // ∃ t, probe w t r s n = l} → Fin 2,
      ∀ t, decode ⟨probe w t r s n,t,rfl⟩ = t := by
  rw [recovery_iff_constant_on_fibres (fun t => probe w t r s n) (fun t => t)]
  exact fun h => (by decide : (0:Fin 2) ≠ 1) (h 0 1 (adaptive w r s n))

end Contact
#print axioms Contact.maximum
#print axioms Contact.realizable
#print axioms Contact.guarded
#print axioms Contact.same
#print axioms Contact.adaptive
#print axioms Contact.impossible
