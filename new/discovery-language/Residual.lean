import Locality
namespace Discovery
variable {X : Type}
abbrev W (X : Type) := X → Bool
def Line (A : W X → Prop) : Nat → W X → Prop
  | 0, t => A t
  | k+1, t => ∃ a b u, A a ∧ A b ∧ Line A k u ∧
      ∀ x, t x = xor (a x) (b x && u x)
def Fit (A : W X → Prop) (k : Nat) (P : X → Prop) (t : W X) :=
  ∃ u, Line A k u ∧ ∀ x, P x → u x = t x

variable (A : W X → Prop)
variable (add : ∀ a b, A a → A b → A (fun x => xor (a x) (b x)))
include add
theorem shift (k : Nat) (v w : W X) (hv : Line A k v) (hw : A w) :
    Line A k (fun x => xor (w x) (v x)) := by
  cases k with
  | zero => exact add _ _ hw hv
  | succ k =>
    obtain ⟨a,b,u,ha,hb,hu,e⟩ := hv
    exact ⟨_,b,u,add _ _ hw ha,hb,hu, fun x => by simp only [e, Bool.xor_assoc]⟩

theorem residual (k : Nat) (P : X → Prop) (t : W X) :
    Fit A (k+1) P t ↔
    ∃ b, A b ∧ Fit A 0 (fun x => P x ∧ b x = false) t ∧
              Fit A k (fun x => P x ∧ b x = true) t := by
  constructor
  · rintro ⟨v,hv,eq⟩
    obtain ⟨a,b,u,ha,hb,hu,e⟩ := hv
    have h := (pull P a b u t).mp (fun x hx => (e x).symm.trans (eq x hx))
    exact ⟨b,hb,⟨a,ha,fun x hx => h.1 x hx.1 hx.2⟩,
      ⟨_,shift A add k u a hu ha,fun x hx => by simp [h.2 x hx.1 hx.2]⟩⟩
  · rintro ⟨b,hb,⟨a,ha,f⟩,⟨v,hv,g⟩⟩
    refine ⟨_,⟨a,b,_,ha,hb,shift A add k v a hv ha,fun _ => rfl⟩,?_⟩
    apply (pull P a b _ t).mpr
    exact ⟨fun x hx h => f x ⟨hx,h⟩,fun x hx h => by rw [g x ⟨hx,h⟩]⟩
end Discovery
#print axioms Discovery.residual
