import Authority
set_option autoImplicit false
noncomputable section
namespace Interior.Transmission
open Interior.Consequence Interior.Renewal Interior.Revision Interior.Mutual Interior.Witness Interior.Authority
open Interior.TraceResponse Interior.Protection Interior.Attribution
variable {V : Type} [AddCommGroup V] [Module F V]
variable (B : LinearMap.BilinForm F V) (alt : ∀ v, B v v = 0)

-- A joint turn on the link, expressed back relative to its original centre.
def link (x y w : V) := joint B x y (w+x)+x
theorem linearTurn (u w z : V) :
    turn B u (w+z)=turn B u w + turn B u z := by
  simp only [turn,map_add B,LinearMap.add_apply,add_smul]
  ac_rfl

include alt in
theorem expanded (x y w : V) (h : B x y=1) :
    link B x y w = joint B x y w + (x+y) := by
  unfold link Consequence.joint
  rw [linearTurn,(exchange B alt x y h).1]
  ac_rfl

include alt in
theorem symmetric (x y w : V) (h : B x y=1) :
    link B x y w = link B y x w := by
  rw [expanded B alt x y w h,expanded B alt y x w ((sym B alt y x).trans h)]
  unfold Consequence.joint
  rw [add_comm y x]

include alt in
theorem involution (x y w : V) : link B x y (link B x y w)=w := by
  unfold link Consequence.joint
  rw [add_assoc _ x x,twice,add_zero,twiceTurn B alt,add_assoc,twice,add_zero]

include alt in
theorem link_view (x y w : V) (h : B x y=1) :
    view B x y (link B x y w) = rev (view B x y w).swap := by
  have p := reflected B alt x y w h
  unfold view at p
  have l := congrArg Prod.fst p
  have r := congrArg Prod.snd p
  simp only at l r
  rw [expanded B alt x y w h]
  simp only [view,rev,Prod.swap,map_add B,LinearMap.add_apply,l,r,alt,h,sym B alt y x,
    zero_add,add_zero]

include alt in
theorem link_acts (x y w : V) (h : B x y=1) :
    link B x y w ≠ w ↔ B w x=B w y := by
  have e : link B x y w ≠ w ↔ joint B x y (w+x) ≠ w+x := by
    unfold link
    constructor
    · intro n d
      exact n (by rw [d,add_assoc,twice,add_zero])
    · intro n d
      have k := congrArg (fun z => z+x) d
      simp only [add_assoc,twice,add_zero] at k
      exact n k
  rw [e,joint_iff B alt x y (w+x) h,map_add B,LinearMap.add_apply,LinearMap.add_apply,
    alt,h,add_zero]
  exact (by decide +kernel : ∀ i j : F, i ≠ j+1 ↔ i=j) _ _

def change (v : View) := (rev v.swap).1+v.1
theorem complement : ∀ v : View, change v=1+motion v := by decide +kernel

theorem link_effect (v : View) (k : Fin 5) (hk : k≠0) (t : Pair) :
    answer (change v • mask k) t ≠ update t ↔ v.1=v.2 ∧ gate t=true := by
  have e := (by decide +kernel : ∀ p : View, change p = if p.1=p.2 then 1 else 0) v
  by_cases h : v.1=v.2
  · rw [e,ite_eq_left h,one_smul,← (routes k hk t).2.1]
    simp [h]
  · rw [e,ite_eq_right h,zero_smul]
    simp [answer,h]

-- Every repeated turn of the unshifted wing about the two centres or
-- any binary sum of them fixes a wing orthogonal to both.
theorem quiet_word (x y w : V) (l : B w x=0) (r : B w y=0) (qs : List V)
    (span : ∀ q ∈ qs, q=0 ∨ q=x ∨ q=y ∨ q=x+y) :
    qs.foldl (fun z q => turn B q z) w = w := by
  induction qs with
  | nil => rfl
  | cons a rest ih =>
    have z : B w a=0 := by
      rcases span a (by simp) with e|e|e|e <;> rw [e] <;> simp [l,r]
    rw [List.foldl_cons,show turn B a w=w by rw [turn,z,zero_smul,add_zero]]
    exact ih (fun q h => span q (by simp [h]))

#print axioms symmetric
#print axioms involution
#print axioms link_view
#print axioms link_acts
#print axioms link_effect
#print axioms quiet_word
end Interior.Transmission

namespace Interior.Transmission
open Interior.Consequence Interior.Authority
-- A directed signal has two output channels exchanged with the two inputs.
-- The codomain can contain much more than one bit.
theorem directed {D : Type} (send : View → D × D)
    (law : ∀ v, send v.swap = (send v).swap)
    (nontrivial : ∃ v, (send v).1 ≠ (send v).2) (p : View) :
    (send p).1 ≠ (send p).2 ↔ p.1 ≠ p.2 := by
  have fixed (v : View) (h : v.1=v.2) : (send v).1=(send v).2 := by
    have e := law v
    rw [show v.swap = v from Prod.ext h.symm h] at e
    exact congrArg Prod.fst e
  constructor
  · exact fun ne h => ne (fixed p h)
  · intro d
    obtain ⟨v,h⟩ := nontrivial
    have dv : v.1≠v.2 := fun k => h (fixed v k)
    have orb : ∀ i j : View, i.1≠i.2 → j.1≠j.2 → i=j ∨ i=j.swap := by decide +kernel
    rcases orb p v d dv with e|e
    · rw [e]; exact h
    · rw [e,law]; exact Ne.symm h

-- Fixing zero and respecting exchange force the only nonidentity
-- reversible view dynamics to be a swap. No polarity axiom required.
theorem anchored (f : View → View) (inj : Function.Injective f)
    (law : ∀ v, f v.swap=(f v).swap) (zero : f 0=0) (moves : ∃ v, f v ≠ v) :
    f=Prod.swap := by
  have odd : (f (0,1)).1 ≠ (f (0,1)).2 := by
    intro e
    have d := law (0,1)
    exact (by decide : ((0,1) : View).swap ≠ (0,1)) (inj (d.trans (Prod.ext e.symm e)))
  have fix := law (1,1)
  have a : f (1,1)=(1,1) := by
    have ne : f (1,1)≠0 := fun h => (by decide : ((1,1) : View) ≠ 0) (inj (h.trans zero.symm))
    exact (by decide +kernel : ∀ p : View, p≠0 → p=p.swap → p=(1,1)) _ ne fix
  have all : ∀ p : View, p=0 ∨ p=(1,1) ∨ p=(0,1) ∨ p=((0,1) : View).swap := by decide +kernel
  rcases (by decide +kernel : ∀ p : View, p.1≠p.2 → p=(0,1) ∨ p=(1,0)) _ odd with b|b
  · obtain ⟨p,h⟩ := moves
    exfalso
    apply h
    rcases all p with e|e|e|e <;> rw [e]
    · exact zero
    · exact a
    · exact b
    · rw [law,b]
  · funext p
    rcases all p with e|e|e|e <;> rw [e]
    · exact zero
    · exact a
    · exact b
    · rw [law,b]; rfl

-- Either activity bit recovers the predicate of separation, even for
-- the link construction where the active states are precisely the equal ones.
theorem transmits (g : View → F) (h : g=motion ∨ g=change) :
    Recovers g sees := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro p q e
  apply propext
  unfold sees
  rcases h with rfl|rfl
  · exact (by decide +kernel : ∀ i j : View, motion i=motion j → (i.1≠i.2 ↔ j.1≠j.2)) _ _ e
  · exact (by decide +kernel : ∀ i j : View, change i=change j → (i.1≠i.2 ↔ j.1≠j.2)) _ _ e
#print axioms directed
#print axioms anchored
#print axioms transmits
end Interior.Transmission

namespace Interior.Transmission
open Interior.Consequence Interior.Authority
def orientations (b : Bool) : View := if b then (1,0) else (0,1)
theorem orientation_min {M : Type} [Fintype M] (g : View → F) (h : g=motion ∨ g=change) :
    (∃ save : Bool → M, Recovers (fun b => (g (orientations b),save b)) id) ↔
    2 ≤ Fintype.card M := by
  constructor
  · rintro ⟨f,d⟩
    have eq : g (orientations false)=g (orientations true) := by
      rcases h with rfl|rfl <;> decide
    have ne : f false ≠ f true := by
      intro e
      exact Bool.false_ne_true ((Obelisk.recovery_iff_constant_on_fibres _ _).mp d false true
        (Prod.ext eq e))
    exact Fintype.one_lt_card_iff.mpr ⟨_,_,ne⟩
  · intro h
    obtain ⟨f⟩ := Function.Embedding.nonempty_of_card_le
      (show Fintype.card Bool ≤ Fintype.card M by simpa using h)
    exact ⟨f,(Obelisk.recovery_iff_constant_on_fibres _ _).mpr
      (fun _ _ e => f.injective (congrArg Prod.snd e))⟩
#print axioms orientation_min
end Interior.Transmission
