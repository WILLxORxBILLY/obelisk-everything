import Obelisk
import Panel
import Mathlib.Data.Fintype.Pigeonhole

namespace PortGap
open Obelisk.One PortPairs PortChoice Second Blind FixedTests Classical Anonymous
noncomputable section
variable {P : Type} {H : Op P} {x y z : Act H}

theorem move_profile {V : Type} {G : Blind.Graph V} {f : Equiv.Perm V} (aut : Aut G f)
    {x : V} (fx : f x = x) (y w : V) :
    profile G x (f y) (f w) ↔ profile G x y w := by
  have e := aut x w
  rw [fx] at e
  apply and_congr e
  constructor
  · rintro ⟨p,a,b⟩
    obtain ⟨q,rfl⟩ := f.surjective p
    exact ⟨q,(aut _ _).mp a,(aut _ _).mp b⟩
  rintro ⟨p,a,b⟩
  exact ⟨f p,(aut _ _).mpr a,(aut _ _).mpr b⟩

theorem four_patterns (h : Axiom H) (m : Room P) (t : one x y) :
    ∃ l r u v w, OrderFree x l ∧ OrderFree x r ∧ one x u ∧ one x v ∧ one x w ∧
    ¬ profile OrderFree x u l ∧ ¬ profile OrderFree x u r ∧
    ¬ profile OrderFree x v l ∧ profile OrderFree x v r ∧
    profile OrderFree x w l ∧ ¬ profile OrderFree x w r ∧
    profile OrderFree x y l ∧ profile OrderFree x y r := by
  obtain ⟨a,xa,ya,d⟩ := stationary h x y t
  obtain ⟨b,ab,rfl⟩ := rebase h m x xa
  obtain ⟨c,ac,rfl⟩ := rebase h m y ya
  have bc : b ≠ c := by rintro rfl; exact d rfl
  obtain ⟨u,inj,e0,ec,out,step,mul⟩ := grid h ab ac bc 3510 (by decide)
  let q : Rail H a := ⟨u,inj,out,step,mul⟩
  have x0 : pair H ab = q.ray 0 := Subtype.ext (congrArg (s H a) e0.symm)
  have y0 : pair H ac = q.ray 3510 := Subtype.ext (congrArg (s H a) ec.symm)
  rw [x0,y0]
  have pos (i : ℕ) (p : 0 < i) : one (q.ray 0) (q.ray i) :=
    corner h m (q.out 0) (q.out i) (q.inj.ne (Nat.ne_of_lt p))
  let l := q.w h 3024 (by decide)
  let r := q.w h 3402 (by decide)
  let f := turn h l
  have el : OrderFree (q.ray 0) l := q.pin h m _
  have er : OrderFree (q.ray 0) r := q.pin h m _
  have fx : f (q.ray 0) = q.ray 0 :=
    (turn_fixed h _ _).mpr (.inr ((PortChoice.reverse _ _).mp el))
  have fl : f l = l := (turn_fixed h _ _).mpr (.inl rfl)
  have fr : f (q.w h 2688 (by decide)) = r :=
    q.swap h m _ _ 3024 (by decide) (by decide) (by decide) rfl
  have iso : Aut OrderFree f := permute_iso (acts h l)
  have dd : one (q.ray 0) (f (q.ray 2800)) := by
    have e := (shared h m _ _).mp (pos 2800 (by decide))
    obtain ⟨⟨p,xp,yp⟩,ne⟩ := e
    have uu : (f (q.ray 0)).val (l.val p) = l.val p := image_fix h l _ xp
    rw [fx] at uu
    exact (shared h m _ _).mpr ⟨⟨_,uu,image_fix h l _ yp⟩,
      fun d => ne (f.injective (fx.trans d))⟩
  refine ⟨l,r,q.ray 3024,f (q.ray 2800),q.ray 3150,el,er,pos _ (by decide),dd,
    pos _ (by decide),q.blocked h m _ _,?_,?_,?_,?_,?_,?_,?_⟩
  · exact q.no h m 3024 3402 1512 (by decide) (by decide) (by decide)
      (by decide) (by decide) rfl rfl
  · have g := move_profile iso fx (q.ray 2800) l
    rw [fl] at g
    exact mt g.mp (q.no h m 2800 3024 1120 (by decide) (by decide) (by decide)
      (by decide) (by decide) rfl rfl)
  · have g := move_profile iso fx (q.ray 2800) (q.w h 2688 (by decide))
    rw [fr] at g
    exact g.mpr (q.yes h m 2800 2688 2016 3584 (by decide) (by decide) (by decide) rfl rfl)
  · exact q.yes h m 3150 3024 2268 4032 (by decide) (by decide) (by decide) rfl rfl
  · exact q.no h m 3150 3402 1260 (by decide) (by decide) (by decide)
      (by decide) (by decide) rfl rfl
  · exact q.yes h m 3510 3024 1728 5292 (by decide) (by decide) (by decide) rfl rfl
  · exact q.yes h m 3510 3402 2646 4374 (by decide) (by decide) (by decide) rfl rfl

theorem finite_record (h : Axiom H) (m : Room P) (x : Act H) {B : Type} [Finite B]
    (f : Act H → B) : ∃ b, {y | one x y ∧ f y = b}.Infinite := by
  obtain ⟨a,b,ab,e⟩ := x.property
  have eq : x = pair H ab := Subtype.ext e
  subst x
  obtain ⟨c,ac,bc⟩ := m a b ab
  obtain ⟨u,inj,e0,_,out,_,_⟩ := grid h ab ac bc 1 (by decide)
  let g (n : ℕ) := pair H (out (n+1))
  have gi : Function.Injective g := by
    intro i j same
    have fp : (g i).val (u (i+1)) = u (i+1) := (fixed h m _ _).mpr (.inr rfl)
    rw [same] at fp
    exact Nat.succ.inj (inj (((fixed h m (out (j+1)) _).mp fp).resolve_left (out _).symm))
  obtain ⟨b',e'⟩ := Finite.exists_infinite_fiber (f ∘ g)
  refine ⟨b',?_⟩
  have inf : Set.Infinite ((f ∘ g) ⁻¹' {b'}) := Set.infinite_coe_iff.mp e'
  apply (inf.image gi.injOn).mono
  rintro _ ⟨i,hi,rfl⟩
  exact ⟨corner h m ab (out (i+1)) (by rw [← e0]; exact inj.ne (by omega)),hi⟩
end
end PortGap
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.One.Axiom.fourth
#print axioms PortGap.move_profile
#print axioms PortGap.four_patterns
#print axioms PortGap.finite_record
namespace PortGap
open Obelisk.One PortPairs PortChoice Second Blind FixedTests Classical Anonymous
noncomputable section
variable {P : Type} {H : Op P} {x y z : Act H}

theorem genuine (h : Axiom H) (x : Act H) : IsMirror OrderFree x (turn h x) :=
  ⟨permute_iso (acts h x), turn_twice h x, fun _ => turn_fixed h _ _⟩

theorem split (h : Axiom H) (m : Room P) (hit : one x y) :
    crowded OrderFree x y ↔
      ∃ z, profile OrderFree x z = profile OrderFree x y ∧ z ≠ y ∧ z ≠ turn h x y := by
  let u := turn h x
  have k : IsMirror OrderFree x u := genuine h x
  constructor
  · rintro ⟨a,b,_,ya,yb,_,ab,_,_,pa,pb,_⟩
    by_cases d : a = u y
    · exact ⟨b,pb,yb.symm,fun t => ab (d.trans t.symm)⟩
    exact ⟨a,pa,ya.symm,d⟩
  rintro ⟨z,pz,zy,zu⟩
  have dy : u y ≠ y := fun e => outside h m hit rfl ((k.2.2 y).mp e)
  have dz : u z ≠ z := fun e => outside h m hit pz ((k.2.2 z).mp e)
  exact ⟨u y,z,u z,dy.symm,zy.symm,fun d => zu ((k.2.1 z).symm.trans (congrArg u d.symm)),
    zu.symm,u.injective.ne zy.symm,dz.symm,preserved k _,pz,(preserved k _).trans pz⟩

theorem exact_question (h : Axiom H) (m : Room P) (hit : one x y) :
    let R := profile OrderFree x
    let target := fun z => z = y ∨ z = turn h x y
    (∃ d : {r // ∃ w, R w = r} → Prop, ∀ z, d ⟨R z,z,rfl⟩ = target z) ↔
      ¬ crowded OrderFree x y := by
  intro R target
  rw [Obelisk.recovery_iff_constant_on_fibres R target,split h m hit]
  constructor
  · rintro k ⟨z,e,ne,np⟩
    exact ((k y z e.symm) ▸ (show target y from .inl rfl) : target z).elim ne np
  intro n
  have same (v w) (e : R v = R w) (t : target v) : target w := by
    have q : R v = R y := by
      rcases t with rfl | rfl
      · rfl
      exact preserved (genuine h x) _
    by_contra bad
    exact n ⟨w,e.symm.trans q,fun r => bad (.inl r),fun r => bad (.inr r)⟩
  exact fun v w e => propext ⟨same v w e,same w v e.symm⟩

theorem binary_minimum {B : Type} (f : Bool × Bool → B) :
    (∃ d : {r // ∃ w, f w = r} → Bool × Bool, ∀ w, d ⟨f w,w,rfl⟩ = id w) ↔
      Function.Injective f := by
  rw [Obelisk.recovery_iff_constant_on_fibres f id]
  exact ⟨fun k _ _ e => k _ _ e,fun k _ _ e => k e⟩

theorem exact_price :
    let sum := fun q : Bool × Bool => q.1.toNat + q.2.toNat
    let recovers := fun {B : Type} (f : Bool × Bool → B) =>
      ∃ d : {r // ∃ w, f w = r} → Bool × Bool, ∀ w, d ⟨f w,w,rfl⟩ = id w
    (¬ recovers sum) ∧ recovers (fun q => (sum q,q.1)) ∧
      recovers (fun q => (sum q,q.2)) ∧ recovers id ∧
      ∀ f : Bool × Bool → Bool, ¬ recovers f := by
  intro total R
  have k : ∀ {B : Type} (f : Bool × Bool → B), R f ↔ Function.Injective f :=
    fun f => binary_minimum f
  refine ⟨mt (k _).mp (fun i => ?_), (k _).mpr ?_,(k _).mpr ?_, (k _).mpr Function.injective_id,?_⟩
  · have a := @i (false,true) (true,false) rfl
    contradiction
  · rintro ⟨a,b⟩ ⟨c,d⟩
    cases a <;> cases b <;> cases c <;> cases d <;> decide
  · rintro ⟨a,b⟩ ⟨c,d⟩
    cases a <;> cases b <;> cases c <;> cases d <;> decide
  · intro f e
    have z := Fintype.card_le_of_injective f ((k f).mp e)
    simp at z
end
end PortGap
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms PortGap.genuine
#print axioms PortGap.split
#print axioms PortGap.exact_question
#print axioms PortGap.binary_minimum
#print axioms PortGap.exact_price
