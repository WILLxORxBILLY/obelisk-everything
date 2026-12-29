import WitnessLaw
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry
namespace Relations
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable (K : P n → Prop)
local infixl:65 " +ₒ " => otherProfile
local notation "Z" => (fun _ : Fin n => false)

-- The coefficients refer to formal sums of the original n roles.
-- K says which of those sums vanish against every ambient probe.
def LinearBit (f : P n → Bool) :=
  ∀ a b, f (a +ₒ b) = (f a ^^ f b)

structure Allowed : Prop where
  zero : K Z
  plus : ∀ a b, K a → K b → K (a +ₒ b)
  silent : ∀ a, K a → ∀ b, pairD D a b = false

-- An embedding of the formal sums as names in a bigger table. Only
-- their rows must add. The names themselves can have coincident rows.
structure Realizes (U : Type) (B : U → U → Bool) (e : P n → U) : Prop where
  symmetric : ∀ i j, B i j = B j i
  diagonal : ∀ i, B i i = false
  restrict : ∀ i j, B (e i) (e j) = pairD D i j
  linear : ∀ t, LinearBit (fun x => B (e x) t)
  kernel : ∀ a, K a ↔ ∀ t, B (e a) t = false

theorem necessary {U : Type} {B : U → U → Bool} {e : P n → U}
    (h : Realizes D K U B e) : Allowed D K := by
  constructor
  · apply (h.kernel _).mpr
    intro t
    have g := h.linear t Z Z
    change B (e Z) t = (B (e Z) t ^^ B (e Z) t) at g
    simpa using g
  · intro a b x y
    apply (h.kernel _).mpr
    intro t
    rw [show B (e (a +ₒ b)) t = (B (e a) t ^^ B (e b) t) from h.linear t a b,
      (h.kernel _).mp x t,(h.kernel _).mp y t]
    rfl
  · intro a x b
    rw [← h.restrict]
    exact (h.kernel _).mp x (e b)

-- Finite elimination on mask coordinates, adapting Encounter.eliminate.
theorem separate (s : Allowed D K) (xs : List (P n)) (i : ∀ w ∈ xs, K w)
    {a : P n} (m : ¬ K a) :
    ∃ f, LinearBit f ∧ f a = true ∧ ∀ w ∈ xs, f w = false := by
  induction xs generalizing a with
  | nil =>
    have l : ¬ ∀ j, a j = false := fun h => m ((funext h : a = Z).symm ▸ s.zero)
    obtain ⟨j,p⟩ := Classical.not_forall.mp l
    exact ⟨fun w => w j,fun _ _ => rfl,by simpa using p,by simp⟩
  | cons w t ih =>
    have v := i w List.mem_cons_self
    have j : ∀ u ∈ t, K u := fun _ k => i _ (List.mem_cons_of_mem _ k)
    have q : ¬ K (w +ₒ a) := by
      intro h
      have b := s.plus _ _ v h
      rw [Activity.cancel] at b
      exact m b
    obtain ⟨f,l,p,e⟩ := ih j m
    obtain ⟨g,k,r,d⟩ := ih j q
    rw [k] at r
    cases b : f w with
    | false => exact ⟨f,l,p,by simpa using And.intro b e⟩
    | true =>
      cases c : g w with
      | false => exact ⟨g,k,by simpa [c] using r,by simpa using And.intro c d⟩
      | true =>
        have y : g a = false := by simpa [c] using r
        refine ⟨fun z => f z ^^ g z,?_,by simp [p,y],?_⟩
        · intro x z
          simp only [l x z,k x z]
          cases f x <;> cases f z <;> cases g x <;> cases g z <;> rfl
        · intro x h
          rcases List.mem_cons.mp h with rfl|u
          · simp [b,c]
          · simp [e x u,d x u]

def Test := {f : P n → Bool // LinearBit f ∧ ∀ w, K w → f w = false}
abbrev Ambient := Sum (P n) (Test K)

-- Attach exterior probes only for the existence proof. Their values
-- on the old labels are linear. No access to these is presumed.
def table : Ambient K → Ambient K → Bool
  | .inl i, .inl j => pairD D i j
  | .inl i, .inr f => f.val i
  | .inr f, .inl i => f.val i
  | .inr _, .inr _ => false

include sym diag
theorem realization (s : Allowed D K) :
    Realizes D K (Ambient K) (table D K) Sum.inl := by
  constructor
  · intro i j
    cases i <;> cases j
    · exact pairD_symm D sym _ _
    all_goals rfl
  · intro i
    cases i
    · exact pairD_self D sym diag _
    · rfl
  · intro i j
    rfl
  · intro t
    cases t with
    | inl i => exact fun x y => Routing.add D x y i
    | inr f => exact f.property.1
  · intro a
    constructor
    · intro m t
      cases t with
      | inl i => exact s.silent _ m i
      | inr f => exact f.property.2 _ m
    · intro h
      classical
      apply Classical.byContradiction
      intro m
      obtain ⟨xs,g⟩ := all_profiles n
      obtain ⟨f,l,p,e⟩ := separate D K s (xs.filter (fun w => decide (K w)))
        (fun _ v => of_decide_eq_true (List.mem_filter.mp v).2) m
      let y : Test K := ⟨f,l,fun w v => e w (List.mem_filter.mpr ⟨g w,decide_eq_true v⟩)⟩
      have b : f a = false := h (.inr y)
      rw [p] at b
      contradiction

theorem classification :
    Allowed D K ↔ ∃ (U : Type) (B : U → U → Bool) (e : P n → U), Realizes D K U B e :=
  ⟨fun s => ⟨_,_,_,realization D sym diag K s⟩,
   fun ⟨_,_,_,h⟩ => necessary D K h⟩

end Relations
#print axioms Relations.necessary
#print axioms Relations.separate
#print axioms Relations.realization
#print axioms Relations.classification
