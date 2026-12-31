import OnlyThoseTwo
namespace Mark
open OnlyThoseTwo
variable {V : Type} (F : Frame V)
def Safe (X : V → Prop) := ∀ a y, X a → X y → F.B a y = true → ¬ X (F.add y a)
def Offer (a y : V) (issue : Bool) := if issue then turn F a y else y

theorem detection (X : V → Prop) :
    Safe F X ↔ ∀ a y, X a → X y → ∀ i, (¬ X (Offer F a y i)) ↔
      (i = true ∧ F.B a y = true) := by
  constructor
  · intro h a y p q i
    cases i with
    | false => simp [Offer,q]
    | true =>
      cases e : F.B a y with
      | false => simp [Offer,turn,e,q]
      | true => simp [Offer,turn,e,h a y p q e]
  · intro h a y p q e
    have m := (h a y p q true).mpr ⟨rfl,e⟩
    simpa [Offer,turn,e] using m

def Polar (Q : V → Bool) := ∀ x y, Q (F.add x y) = ((Q x ^^ Q y) ^^ F.B x y)

theorem marked (Q : V → Bool) (q : Polar F Q) : Safe F (fun x => Q x = false) := by
  intro a y p m e
  simp only at p m ⊢
  rw [q,p,m,F.symm y a,e]
  decide

theorem transport (Q : V → Bool) (q : Polar F Q) (x z : V) :
    Q (turn F x z) = (Q z ^^ (F.B x z && !Q x)) := by
  unfold turn
  cases e : F.B x z <;> cases a : Q x <;> cases b : Q z <;>
    simp [q z x,e,F.symm z x,a,b]

theorem defect (a x z : V) :
    F.B a (turn F x z) = (F.B a z ^^ (F.B a x && F.B x z)) := by
  unfold turn
  cases e : F.B x z <;> simp [F.B_add,e]

-- An arbitrary later context can be hidden. Equal observations then need
-- disjoint reachable classes, even for paths of different lengths.
variable {S O : Type}
def Separate (fresh used : O → Prop) :=
  ∃ d : O → Bool, (∀ o, fresh o → d o = false) ∧ (∀ o, used o → d o = true)

theorem distinguish (fresh used : O → Prop) :
    Separate fresh used ↔ ∀ o, fresh o → ¬used o := by
  classical
  constructor
  · rintro ⟨d,l,r⟩ o a b
    have z := l o a
    rw [r o b] at z
    contradiction
  · intro h
    exact ⟨fun o => if used o then true else false,
      fun o g => by simp [h o g], fun o g => by simp [g]⟩

#print axioms detection
#print axioms marked
#print axioms transport
#print axioms defect
#print axioms distinguish
end Mark
