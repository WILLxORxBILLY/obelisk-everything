import Perspective
set_option autoImplicit false
noncomputable section
namespace Interior.Consequence
open Interior.Revision Interior.Mutual Interior.Witness
variable {V : Type} [AddCommGroup V] [Module F V]
variable (B : LinearMap.BilinForm F V) (alt : ∀ v, B v v = 0)

def view (x y w : V) := (B w x,B w y)
def joint (x y w : V) := turn B (x+y) w
def feedback (x y w : V) := turn B x (turn B y w)

include alt in
theorem joint_iff (x y w : V) (h : B x y = 1) :
    joint B x y w ≠ w ↔ B w x ≠ B w y := by
  have n : x+y ≠ 0 := by
    intro e
    have k : B x (x+y) = 1 := by rw [map_add,alt,zero_add,h]
    rw [e,map_zero] at k
    exact zero_ne_one k
  have k : ∀ i j : F, i+j=0 ↔ i=j := by decide +kernel
  unfold joint turn
  rw [map_add]
  rcases (by decide +kernel : ∀ t : F, t=0 ∨ t=1) (B w x+B w y) with e|e
  · rw [e,zero_smul,add_zero,(k _ _).mp e]; simp
  · rw [e,one_smul]
    have ne : B w x ≠ B w y := by
      intro p
      exact zero_ne_one (((k _ _).mpr p).symm.trans e)
    exact iff_of_true (fun eq => n (add_left_cancel (eq.trans (add_zero _).symm))) ne

include alt in
theorem reflected (x y w : V) (h : B x y = 1) :
    view B x y (joint B x y w) = (B w y,B w x) := by
  have p := exchange B alt x y h
  have l := common_turn B alt w y (x+y)
  have r := common_turn B alt w x (x+y)
  rw [p.2] at l
  rw [p.1] at r
  exact Prod.ext l r

include alt in
theorem triggering (x y w : V) (h : B x y = 1) :
    B (turn B y w) x = B w x+B w y := by
  rw [response,sym B alt y x,h,mul_one]

include alt in
theorem feedback_view (x y w : V) (h : B x y = 1) :
    view B x y (feedback B x y w) = (B w x+B w y,B w x) := by
  unfold view feedback
  rw [same_probe B alt,response B (turn B y w) y x,same_probe B alt,
    triggering B alt x y w h,h,mul_one,add_left_comm,twice,add_zero]

include alt in
theorem second_acts (x y w : V) (h : B x y = 1) :
    feedback B x y w ≠ turn B y w ↔ B w x ≠ B w y := by
  have n : x ≠ 0 := by
    intro e
    rw [e,map_zero B,LinearMap.zero_apply] at h
    exact zero_ne_one h
  have k : ∀ i j : F, i+j=0 ↔ i=j := by decide +kernel
  unfold feedback
  have d (u v : V) : turn B u v = v+B v u • u := rfl
  rw [d x,triggering B alt x y w h]
  rcases (by decide +kernel : ∀ t : F, t=0 ∨ t=1) (B w x+B w y) with e|e
  · rw [e,zero_smul,add_zero,(k _ _).mp e]; simp
  · rw [e,one_smul]
    have ne : B w x ≠ B w y := by
      intro p
      exact zero_ne_one (((k _ _).mpr p).symm.trans e)
    exact iff_of_true (fun eq => n (add_left_cancel (eq.trans (add_zero _).symm))) ne

include alt in
theorem trajectory (x y w : V) (h : B x y=1) (l : B w x=1) (r : B w y=1) :
    let f := feedback B x y
    f w = turn B y w ∧ f w = w+y ∧ f (f w) = w+x ∧ f (f (f w)) = w := by
  have first : feedback B x y w = turn B y w :=
    not_not.mp (fun e => (second_acts B alt x y w h).mp e (l.trans r.symm))
  have a : turn B y w = w+y := by rw [turn,r,one_smul]
  have b : turn B x w = w+x := by rw [turn,l,one_smul]
  have second : feedback B x y (feedback B x y w) = w+x := by
    rw [first,feedback,twiceTurn B alt,b]
  have last : feedback B x y (w+x) = w := by
    have e : turn B y (w+x) = w+x := by
      rw [turn,map_add B,LinearMap.add_apply,r,h,show (1:F)+1=0 by decide,zero_smul,add_zero]
    rw [feedback,e,← b,twiceTurn B alt]
  exact ⟨first,first.trans a,second,by rw [second,last]⟩

#print axioms joint_iff
#print axioms reflected
#print axioms triggering
#print axioms second_acts
#print axioms feedback_view
#print axioms trajectory
end Interior.Consequence

namespace Interior.Consequence
-- If a reversible finite update preserves every state satisfying P,
-- then the update cannot create P in a state lacking it.
theorem cannot_enter {X : Type} [Finite X] (f : X → X) (inj : Function.Injective f)
    (P : X → Prop) (closed : ∀ x, P x → P (f x)) (x : X) :
    P (f x) ↔ P x := by
  let g : {a // P a} → {a // P a} := fun a => ⟨f a,closed _ a.property⟩
  have hi : Function.Injective g := fun _ _ h =>
    Subtype.ext (inj (congrArg Subtype.val h))
  have hs : Function.Surjective g := Finite.surjective_of_injective hi
  refine ⟨fun h => ?_,closed x⟩
  obtain ⟨a,ha⟩ := hs ⟨f x,h⟩
  have e : a.val = x := inj (congrArg Subtype.val ha)
  exact e ▸ a.property

-- Only two distinct binary views separate the two candidates.
abbrev View := F × F
def sees (p : View) : Prop := p.1 ≠ p.2
theorem at_most_two (f : View → View) (inj : Function.Injective f)
    (p : View) (start : ¬ sees p) (first : sees (f p)) (second : sees (f (f p))) :
    ¬ sees (f (f (f p))) := by
  have ne : p ≠ f p := by intro e; exact start (e.symm ▸ first)
  have l := fun h : f p = f (f p) => ne (inj h)
  have k : p ≠ f (f p) := by intro e; exact start (e.symm ▸ second)
  intro third
  have rep : ∀ a b c : View, sees a → sees b → sees c → a = b ∨ a = c ∨ b = c := by
    unfold sees
    decide +kernel
  rcases rep _ _ _ first second third with h|h|h
  · exact l h
  · exact k (inj h)
  · exact l (inj h)

#print axioms cannot_enter
#print axioms at_most_two
end Interior.Consequence

namespace Interior.Consequence
theorem must_exit {X : Type} [Finite X] (f : X → X) (inj : Function.Injective f)
    (P : X → Prop) (x : X) (off : ¬ P x) : ∃ n : Nat, ¬ P (f^[n] (f x)) := by
  let always := fun z => ∀ n : Nat, P (f^[n] z)
  have k : ∀ z, always z → always (f z) := by
    intro z h n
    exact h (n+1)
  by_contra! h
  exact off ((cannot_enter f inj always k x).mp h 0)

def respond (b : Bool) (p : View) : View :=
  if b then (p.1+p.2,p.1) else (p.1+p.2,p.2)

theorem classify (f : View → View) (inj : Function.Injective f)
    (fix : f (0,0) = (0,0)) (first : f (1,1) = (0,1)) :
    f = respond false ∨ f = respond true := by
  have four : ∀ p : View, p=(0,0) ∨ p=(0,1) ∨ p=(1,0) ∨ p=(1,1) := by decide +kernel
  have rem (p : View) (ne : p ≠ (0,0)) (ne' : p ≠ (1,1)) :
      f p = (1,0) ∨ f p = (1,1) := by
    rcases four (f p) with h|h|h|h
    · exact (ne (inj (h.trans fix.symm))).elim
    · exact (ne' (inj (h.trans first.symm))).elim
    · exact Or.inl h
    · exact Or.inr h
  have l := rem (0,1) (by decide) (by decide)
  have r := rem (1,0) (by decide) (by decide)
  have diff : f (0,1) ≠ f (1,0) := fun e => (by decide : ((0,1) : View) ≠ (1,0)) (inj e)
  rcases l with a|a <;> rcases r with b|b
  · exact (diff (a.trans b.symm)).elim
  · right; funext p
    rcases four p with h|h|h|h <;> rw [h] <;> simp only [fix,first,a,b] <;> decide
  · left; funext p
    rcases four p with h|h|h|h <;> rw [h] <;> simp only [fix,first,a,b] <;> decide
  · exact (diff (a.trans b.symm)).elim

-- At the common first endpoint, one additional distinction identifies
-- which response law will be used next.
theorem laws {M : Type} [Fintype M] :
    (∃ save : Bool → M, Recovers (fun b => (respond b (1,1),save b))
        (fun b => respond b (0,1))) ↔ 2 ≤ Fintype.card M := by
  constructor
  · rintro ⟨f,h⟩
    have ne : f false ≠ f true := by
      intro e
      have d := (Obelisk.recovery_iff_constant_on_fibres _ _).mp h false true
        (Prod.ext (by rfl) e)
      exact (by decide : respond false (0,1) ≠ respond true (0,1)) d
    exact Fintype.one_lt_card_iff.mpr ⟨_,_,ne⟩
  · intro h
    obtain ⟨f⟩ := Function.Embedding.nonempty_of_card_le
      (show Fintype.card Bool ≤ Fintype.card M by simpa using h)
    exact ⟨f,(Obelisk.recovery_iff_constant_on_fibres _ _).mpr
      (fun _ _ e => congrArg (fun b => respond b (0,1)) (f.injective (congrArg Prod.snd e)))⟩
#print axioms must_exit
#print axioms classify
#print axioms laws
end Interior.Consequence
