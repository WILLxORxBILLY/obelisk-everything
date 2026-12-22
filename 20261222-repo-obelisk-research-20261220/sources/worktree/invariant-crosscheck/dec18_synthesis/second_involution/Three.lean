import Two
namespace Second
open Obelisk.One PortPairs PortChoice Blind Classical
noncomputable section
variable {P : Type} {H : Op P} {a b : P}

def base (h : Axiom H) (m : Room P) (ab : a ≠ b) : View (OrderFree (H := H)) :=
  ⟨one,P,H,h,m,⟨a,b,ab⟩,Equiv.refl _,fun _ _ => Iff.rfl,fun _ _ => Iff.rfl⟩

theorem base_spin (h : Axiom H) (m : Room P) (ab : a ≠ b) :
    spin (base h m ab) = Anonymous.turn h := by
  let _ : Nontrivial P := ⟨a,b,ab⟩
  rw [spin_rule h m (base h m ab) (Equiv.refl _) (fun _ _ => Iff.rfl) (fun _ _ => Iff.rfl)]
  rfl

def endTest (h : Axiom H) (x : Act H) (p : P) :=
  ∀ v, IsMirror OrderFree x v → ∀ y : Act H, y.val p = p → v y = Anonymous.turn h x y

theorem either_end (h : Axiom H) (m : Room P) (ab : a ≠ b)
    (k : endTest h (pair H ab) a) : endTest h (pair H ab) b := by
  let x := pair H ab
  obtain ⟨z,adj⟩ := commute_exists h m x
  let f := Anonymous.turn h z
  have g : Aut OrderFree f := Anonymous.permute_iso (Anonymous.acts h z)
  have fx : f x = x := (Anonymous.turn_fixed h _ _).mpr (.inr ((PortChoice.reverse _ _).mp adj))
  have zb : z.val b = a := by
    have za := (switch h m z ab).mp ((PortChoice.reverse _ _).mp adj)
    rw [← za,twice h z]
  intro v t y yb
  have t' : IsMirror OrderFree (f x) v := fx.symm ▸ (show IsMirror OrderFree x v from t)
  have fixed : (f y).val a = a := by
    have e := image_fix h z y yb
    rwa [zb] at e
  have e := k _ (transport_mirror _ g t') _ fixed
  change f.symm (v (f (f y))) = Anonymous.turn h x (f y) at e
  rw [Equiv.symm_apply_eq,show f (f y) = y from turn_twice h _ _] at e
  have eq := reflection (base h m ab) z x y
  rw [base_spin] at eq
  change Anonymous.turn h (f x) y = f (Anonymous.turn h x (f y)) at eq
  rw [fx] at eq
  exact e.trans eq.symm

theorem one_end (h : Axiom H) (m : Room P) (ab : a ≠ b) :
    Exact (OrderFree (H := H)) ↔ endTest h (pair H ab) a := by
  let r := base h m ab
  rw [two_mirrors r.property (pair H ab)]
  constructor
  · intro e v k y _
    have eq := e.unique k (mirror r (pair H ab))
    rw [eq,show spin r = _ from base_spin h m ab]
  intro t
  apply (touch_test r _).mpr
  intro v k y hit
  rw [show spin r = _ from base_spin h m ab]
  obtain ⟨p,xp,yp,_⟩ := stationary h (pair H ab) y hit
  rcases (fixed h m ab _).mp xp with rfl|rfl
  · exact t _ k y yp
  exact either_end h m ab t _ k y yp

def Wrong (H : Op P) (a b c : P) (F : MapPair P) :=
  a ≠ c ∧ b ≠ c ∧ ¬ same (F a c) a (s H a b c)

theorem three_constants (h : Axiom H) (m : Room P) (ab : a ≠ b) :
    (¬ Exact (OrderFree (H := H))) ↔ ∃ c F, Test H a b F ∧ Wrong H a b c F := by
  constructor
  · intro bad
    have k := mt (one_end h m ab).mpr bad
    unfold endTest at k
    push Not at k
    obtain ⟨v,⟨g,inv,fixedSet⟩,y,ya,no⟩ := k
    obtain ⟨c,ac,rfl⟩ := rebase h m y ya
    have bc : b ≠ c := by
      intro e
      subst c
      exact no (((fixedSet _).mpr (.inl rfl)).trans
        ((Anonymous.turn_fixed h _ _).mpr (.inl rfl)).symm)
    obtain ⟨f,tr,o⟩ := rep_of_map h m v
    refine ⟨c,f,(equations h m ab tr).mpr ⟨o,inv,fixedSet,g⟩,ac,bc,?_⟩
    obtain ⟨d,eq⟩ := tr a c ac
    intro yes
    apply no
    rw [eq,Anonymous.turn_pair,pair_eq h m]
    change same (f a c) (s H a b a) (s H a b c)
    rwa [((axiom_iff H).mp h).anchor m a b ab]
  · rintro ⟨c,F,t,ac,_,no⟩ good
    obtain ⟨v,tr⟩ := map_of_rep h m F t.distinct t.order
    obtain ⟨_,inv,k,g⟩ := (equations h m ab tr).mp t
    obtain ⟨d,eq⟩ := tr a c ac
    have f := (one_end h m ab).mp good inv.toPerm ⟨g,inv,k⟩ (pair H ac)
      ((fixed h m ac a).mpr (.inl rfl))
    change v _ = _ at f
    rw [eq,Anonymous.turn_pair,pair_eq h m] at f
    change same (F a c) (s H a b a) (s H a b c) at f
    rw [((axiom_iff H).mp h).anchor m a b ab] at f
    exact no f

theorem search_iff (h : Axiom H) (m : Room P) (ab : a ≠ b) :
    (¬ ∃ d : {g // ∃ w, rec (OrderFree (H := H)) w = g} → Graph (Act H),
       ∀ w, d ⟨rec OrderFree w,w,rfl⟩ = goal OrderFree w) ↔
      ∃ c F, Test H a b F ∧ Wrong H a b c F := by
  rw [Obelisk.recovery_iff_constant_on_fibres (rec _) (goal _),← three_constants h m ab]
  apply not_congr
  rw [criterion (base h m ab).property,← all_cases (forget (base h m ab).property)]
  exact ⟨fun f _ _ p q => f ⟨_,p⟩ ⟨_,q⟩ rfl,fun f u v _ => f _ _ u.property v.property⟩
end
end Second
#print axioms Obelisk.recovery_iff_constant_on_fibres
-- AUDIT
#print axioms Second.base_spin
#print axioms Second.either_end
#print axioms Second.one_end
#print axioms Second.three_constants
#print axioms Second.search_iff
