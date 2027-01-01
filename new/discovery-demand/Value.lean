import Chain
namespace DemandValue
variable {X A B C : Type}
def Covers (r : X → A) (s : X → B) := ∀ x y, r x = r y → s x = s y
def Can (r : X → A) (t : X → C) (M : Type) :=
  ∃ u : X → M, ∀ x y, r x = r y → u x = u y → t x = t y

theorem dominance (r : X → A) (s : X → B) :
    Covers r s ↔ (∀ (t : X → B) (M : Type), Can s t M → Can r t M) := by
  constructor
  · rintro h t M ⟨u,k⟩
    exact ⟨u,fun x y hr => k x y (h x y hr)⟩
  · intro h
    obtain ⟨u,e⟩ := h s Unit ⟨fun _ => (),fun _ _ h _ => h⟩
    exact fun x y hr => e x y hr (Subsingleton.elim _ _)

theorem binary_values (r : X → A) (s : X → B) :
    Covers r s ↔ (∀ t : X → Bool, Covers s t → Covers r t) := by
  classical
  constructor
  · exact fun h _ k x y hr => k x y (h x y hr)
  · intro h x y hr
    have k := h (fun z => decide (s x = s z)) (fun a b e => by simp [e]) x y hr
    simpa using k

theorem compose (r : X → A) (s : X → B) (t : X → C) (M N : Type)
    (a : Can r s M) (b : Can s t N) : Can r t (M × N) := by
  obtain ⟨u,p⟩ := a
  obtain ⟨v,q⟩ := b
  exact ⟨fun x => (u x,v x),fun x y hr e => q x y (p x y hr (congrArg Prod.fst e))
    (congrArg Prod.snd e)⟩

-- Three strict refinements. Each has exactly the same repair alphabet (two).
abbrev Four := Bool × Bool
def coarse (x : Four) := x.1
def mid (x : Four) := (x.1,x.1 && x.2)
def Binary (r : Four → A) (s : Four → B) :=
  Can r s Bool ∧ ¬ Covers r s

theorem triangle :
    Binary coarse mid ∧ Binary mid id ∧ Binary coarse id := by
  have a : Can coarse (id : Four → Four) Bool := by
    exact ⟨Prod.snd,fun _ _ h e => Prod.ext h e⟩
  have b : Can mid (id : Four → Four) Bool := by
    exact ⟨Prod.snd,fun x y h e => Prod.ext (show (mid x).1 = (mid y).1 from congrArg Prod.fst h) e⟩
  exact ⟨⟨⟨Prod.snd,fun _ _ h e => congrArg mid (Prod.ext h e)⟩,
      fun h => by have z := h (true,false) (true,true) rfl; contradiction⟩,
    ⟨b, fun h => by have z := h (false,false) (false,true) rfl; contradiction⟩,
    ⟨a, fun h => by have z := h (false,false) (false,true) rfl; contradiction⟩⟩

theorem no_unit_potential (v : (Four → Four) → Nat)
    (law : ∀ r s, Binary r s → v s = v r + 1) : False := by
  let r : Four → Four := fun x => (coarse x,false)
  have liftR : ∀ s : Four → Four, Binary coarse s → Binary r s := by
    rintro s ⟨⟨u,p⟩,h⟩
    exact ⟨⟨u,fun x y e => p x y (show (r x).1 = (r y).1 from congrArg Prod.fst e)⟩,
      fun f => h (fun x y e => f x y (Prod.ext e rfl))⟩
  have h := law r mid (liftR mid triangle.1)
  have k := law mid id triangle.2.1
  have t := law r id (liftR id triangle.2.2)
  omega
end DemandValue
#print axioms DemandValue.dominance
#print axioms DemandValue.binary_values
#print axioms DemandValue.compose
#print axioms DemandValue.triangle
#print axioms DemandValue.no_unit_potential
