import RelationalBoundary
#print axioms Obelisk.recovery_iff_constant_on_fibres

section
namespace Domino
abbrev Site := ℤ × Bool
def pair (b : Bool) (x : Site) : Site :=
  (if b then x.1 else if x.2 then x.1+1 else x.1-1, !x.2)
theorem inv : Return.involutions pair := by
  rintro b ⟨i,t⟩;cases b <;> cases t <;> simp [pair]
theorem perfect (b : Bool) (x : Site) : pair b x ≠ x := by
  rcases x with ⟨i,t⟩;cases t <;> simp [pair]
def mirror (z : ℤ) (x : Site) : Site := (-1-2*z-x.1,!x.2)
theorem refl (z : ℤ) : Function.Involutive (mirror z) := by
  rintro ⟨i,t⟩;simp [mirror]
theorem commute (z : ℤ) (b : Bool) (x : Site) :
    pair b (mirror z x) = mirror z (pair b x) := by
  rcases x with ⟨i,t⟩;cases b <;> cases t <;> simp [pair,mirror] <;> omega
def test (a : Option Bool) (x : Site) : Site :=
  match a with
  | none => x
  | some b => pair b x
theorem localFixed (z : ℤ) (a : Option Bool) (x y : Site) :
    test a (mirror z x) = mirror z y ↔ test a x = y := by
  cases a with
  | none => exact (refl z).injective.eq_iff
  | some b => simp only [test,commute,(refl z).injective.eq_iff]
theorem reciprocal (a : Option Bool) (x y : Site) : test a x = y ↔ test a y = x := by
  have h : Function.Involutive (test a) := by cases a with
    | none => exact fun _ => rfl
    | some b => exact inv b
  exact ⟨fun e => e ▸ h x, fun e => e ▸ h y⟩
def leftRoot : Site := (0,false)
def rightRoot (z : ℤ) := mirror z leftRoot
theorem contact (z : ℤ) : (∃ b, pair b leftRoot = rightRoot z) ↔ z=0 := by
  constructor
  · rintro ⟨b,e⟩;cases b <;> simp [pair,leftRoot,rightRoot,mirror] at e <;> omega
  · rintro rfl;exact ⟨false,rfl⟩
def heads (z : ℤ) := (leftRoot,rightRoot z)
def common (b : Bool) (p : Site × Site) := (pair b p.1,pair b p.2)
def slide (i : ℤ) (x : Site) : Site := (x.1+i,x.2)
theorem sliding (i : ℤ) :
    Function.Bijective (slide i) ∧ ∀ b x, slide i (pair b x) = pair b (slide i x) := by
  have a (j : ℤ) (x : Site) : slide (-j) (slide j x) = x := by simp [slide]
  refine ⟨⟨(show Function.LeftInverse (slide (-i)) (slide i) from a i).injective,
    fun x => ⟨slide (-i) x,by simpa using a (-i) x⟩⟩,?_⟩
  rintro b ⟨k,t⟩;cases b <;> cases t <;> simp [slide,pair] <;> omega
theorem moving (z : ℤ) (b : Bool) :
    common (!b) (heads z) = Prod.map (slide (if b then -2*z else -1-2*z))
      (slide (if b then -2*z else -1-2*z)) ((heads (RelationLine.step b z)).swap) := by
  cases b <;> simp [common,heads,leftRoot,rightRoot,mirror,slide,pair,RelationLine.step,Prod.map] <;> omega
theorem trim (z : ℤ) (x : Site) :
    mirror z (slide 1 x) = slide 1 (mirror (z+1) x) := by
  simp [mirror,slide];omega
theorem turn (z : ℤ) :
    common false (common true (heads z)) =
      Prod.map (slide 1) (slide 1) (heads (z+1)) := by
  simp [common,heads,leftRoot,rightRoot,mirror,slide,pair,Prod.map];omega
#print axioms inv
#print axioms perfect
#print axioms refl
#print axioms commute
#print axioms localFixed
#print axioms reciprocal
#print axioms contact
#print axioms sliding
#print axioms moving
#print axioms trim
#print axioms turn
end Domino
end

section
namespace Incidence
open Domino
abbrev Domain := ℤ → Prop
def hasRay (P : Domain) := ∀ i, 0 ≤ i → P i
def room (P : Domain) (x : Site) := P x.1
-- The two internal tables never depend on z. Include them anyway.
def chart (P Q : Domain) (z : ℤ) (side : Bool) (x : Site) :=
  if side then (Q x.1, mirror z x) else (P x.1, x)
def whole (P Q : Domain) (z : ℤ) (s t : Bool) (x y : Site) (a : Option Bool) :=
  (chart P Q z s x).1 ∧ (chart P Q z t y).1 ∧ test a (chart P Q z s x).2 = (chart P Q z t y).2
def sees (P Q : Domain) (z : ℤ) :=
  ∃ i j : ℤ, P i ∧ Q j ∧ -2 ≤ 2*z+i+j ∧ 2*z+i+j ≤ 0
theorem window (z : ℤ) (i j : ℤ) :
    (∃ s t a, test a (i,s) = mirror z (j,t)) ↔ -2 ≤ 2*z+i+j ∧ 2*z+i+j ≤ 0 := by
  constructor
  · rintro ⟨s,t,_|b,e⟩
    · simp [test,mirror] at e;omega
    · cases b <;> cases s <;> simp [test,pair,mirror] at e <;> omega
  · intro h
    by_cases q : 2*z+i+j=0
    · exact ⟨false,false,some false,by simp [test,pair,mirror];omega⟩
    by_cases r : 2*z+i+j= -1
    · exact ⟨false,true,none,by simp [test,mirror];omega⟩
    exact ⟨true,true,some false,by simp [test,pair,mirror];omega⟩
theorem cross (P Q : Domain) (z : ℤ) :
    sees P Q z ↔ ∃ x y a, whole P Q z false true x y a := by
  constructor
  · rintro ⟨i,j,l,r,g⟩
    obtain ⟨s,t,a,e⟩ := (window z i j).mpr g
    exact ⟨(i,s),(j,t),a,l,r,e⟩
  · rintro ⟨⟨i,s⟩,⟨j,t⟩,a,l,r,e⟩
    exact ⟨i,j,l,r,(window z i j).mp ⟨s,t,a,e⟩⟩
theorem pin {P Q : Domain} {z w : ℤ} (e : whole P Q z = whole P Q w)
    (p : sees P Q z) : z=w := by
  obtain ⟨x,y,a,l⟩ := (cross P Q z).mp p
  have g := l.2.2
  rw [e] at l
  have r := l.2.2
  change test a x = mirror z y at g
  change test a x = mirror w y at r
  have j := congrArg Prod.fst (g.symm.trans r)
  simp only [mirror] at j;omega
theorem silent {P Q : Domain} {z : ℤ} (p : ¬sees P Q z) (x y : Site) (a : Option Bool) :
    ¬whole P Q z true false x y a :=
  fun ⟨l,r,e⟩ => p ((cross P Q z).mpr ⟨y,x,a,r,l,(reciprocal _ _ _).mp e⟩)
theorem fibres (P Q : Domain) (z w : ℤ) :
    whole P Q z = whole P Q w ↔ z=w ∨ (¬sees P Q z ∧ ¬sees P Q w) := by
  constructor
  · intro e;by_cases p : z=w
    · exact Or.inl p
    · exact Or.inr ⟨fun l => p (pin e l),fun l => p (pin e.symm l).symm⟩
  · rintro (rfl|⟨p,q⟩)
    · rfl
    funext s t x y a;apply propext
    cases s <;> cases t
    · rfl
    · exact iff_of_false (fun h => p ((cross _ _ _).mpr ⟨x,y,a,h⟩))
        (fun h => q ((cross _ _ _).mpr ⟨x,y,a,h⟩))
    · exact iff_of_false (silent p _ _ _) (silent q _ _ _)
    · simp only [whole,chart,ite_true,localFixed]
#print axioms window
#print axioms cross
#print axioms pin
#print axioms silent
#print axioms fibres
end Incidence
end

section
namespace Separation
open Incidence
def bounded (P : Domain) := ∃ k : ℤ, ∀ i, P i → k ≤ i
def throughout (P : Domain) := ∀ i, P i
def connected (P : Domain) := ∀ a b c, P a → a ≤ b → b ≤ c → P c → P b
def split (P Q : Domain) := ∃ z, ¬sees P Q z
variable (P Q : Domain)
theorem noCross (z : ℤ) (p : ¬sees P Q z) :
    ¬∃ x y a, whole P Q z false true x y a := mt (cross _ _ _).mpr p
theorem swap (z : ℤ) : sees P Q z ↔ sees Q P z := by
  constructor <;> rintro ⟨i,j,u,v,l,h⟩ <;> exact ⟨j,i,v,u,by omega,by omega⟩
theorem anchored (q : hasRay Q) (z : ℤ) (s : ¬sees P Q z) :
    ∀ i, P i → -2*z < i := by
  intro i a
  by_contra! e
  exact s ⟨i,-2*z-i,a,q _ (by omega),by omega,by omega⟩
theorem far (p : bounded P) (q : bounded Q) :
    ∃ k : ℤ, ∀ z, k ≤ z → ¬sees P Q z := by
  obtain ⟨a,u⟩ := p;obtain ⟨b,v⟩ := q
  refine ⟨max 0 (1-a-b),?_⟩
  rintro z t ⟨i,j,l,r,_,g⟩
  have := u i l;have := v j r;omega
theorem equivalent (p : hasRay P) (q : hasRay Q) :
    split P Q ↔ bounded P ∧ bounded Q := by
  constructor
  · rintro ⟨z,e⟩
    exact ⟨⟨-2*z,fun i h => (anchored P Q q z e i h).le⟩,
      ⟨-2*z,fun i h => (anchored Q P p z (mt (swap P Q z).mpr e) i h).le⟩⟩
  · rintro ⟨a,b⟩
    obtain ⟨k,t⟩ := far P Q a b;exact ⟨k,t k le_rfl⟩
theorem infiniteFibre (p : hasRay P) (q : hasRay Q) (s : split P Q) :
    ∃ k : ℤ, ∀ i j : ℕ, whole P Q (k+i) = whole P Q (k+j) := by
  obtain ⟨a,b⟩ := (equivalent P Q p q).mp s
  obtain ⟨k,t⟩ := far P Q a b
  exact ⟨k,fun i j => (fibres _ _ _ _).mpr (Or.inr ⟨t _ (by omega),t _ (by omega)⟩)⟩
theorem recovery (p : hasRay P) (q : hasRay Q) :
    Return.solve (whole P Q) id ↔ ¬split P Q := by
  unfold Return.solve;rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro r a
    obtain ⟨k,e⟩ := infiniteFibre P Q p q a
    have x : k+(0:ℕ) = k+(1:ℕ) := r _ _ (e 0 1)
    omega
  · intro a z w e
    exact pin e (by by_contra n;exact a ⟨z,n⟩)
theorem proper (p : hasRay P) (u : connected P) :
    bounded P ↔ ¬throughout P := by
  constructor
  · rintro ⟨i,h⟩ e;have := h (i-1) (e _);omega
  · intro h
    unfold throughout at h;push Not at h
    obtain ⟨i,b⟩ := h
    refine ⟨i,fun k r => ?_⟩
    by_contra! j
    exact b (u k i (max i 0) r j.le (by omega) (p _ (by omega)))
theorem complete (p : hasRay P) (q : hasRay Q) (u : connected P) (v : connected Q) :
    Return.solve (whole P Q) id ↔ throughout P ∨ throughout Q := by
  rw [recovery P Q p q,equivalent P Q p q,proper P p u,proper Q q v]
  tauto
theorem anyDecoder {Y : Type} (p : hasRay P) (q : hasRay Q) (s : split P Q)
    (r : ℤ → Y) (legit : Return.solve (whole P Q) r) :
    ¬Return.solve r id := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at legit ⊢
  intro f
  apply (recovery P Q p q).mp _ s
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  exact fun _ _ e => f _ _ (legit _ _ e)
theorem repair {Y : Type} (r : ℤ → Y) :
    Return.solve (fun z => (whole P Q z,r z)) id ↔
    ∀ z w, ¬sees P Q z → ¬sees P Q w → r z = r w → z=w := by
  unfold Return.solve;rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun h z w a b e => h _ _ (Prod.ext ((fibres _ _ _ _).mpr (Or.inr ⟨a,b⟩)) e)
  · intro h z w e
    obtain ⟨m,g⟩ := Prod.mk.inj e
    rcases (fibres _ _ _ _).mp m with l|⟨l,t⟩
    · exact l
    · exact h _ _ l t g
theorem noFiniteRepair {Y : Type} [Finite Y] (p : hasRay P) (q : hasRay Q)
    (s : split P Q) (r : ℤ → Y) : ¬Return.solve (fun z => (whole P Q z,r z)) id := by
  intro f
  obtain ⟨k,e⟩ := infiniteFibre P Q p q s
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at f
  have h : Function.Injective (fun i : ℕ => r (k+i)) := by
    intro i j a
    have l : k+i=k+j := f _ _ (Prod.ext (e i j) a)
    omega
  have : Finite ℕ := Finite.of_injective _ h
  exact not_finite ℕ
theorem countableRepair : Return.solve (fun z => (whole P Q z,z)) id :=
  (repair P Q id).mpr fun _ _ _ _ e => e
#print axioms noCross
#print axioms swap
#print axioms anchored
#print axioms far
#print axioms equivalent
#print axioms infiniteFibre
#print axioms recovery
#print axioms proper
#print axioms complete
#print axioms anyDecoder
#print axioms repair
#print axioms noFiniteRepair
#print axioms countableRepair
end Separation
end

section
namespace Interval
open Incidence Separation Factor
def rooted (P : Domain) := P 0 ∧ connected P
def up (P : Domain) := ∀ k, ∃ i, P i ∧ k ≤ i
def down (P : Domain) := ∀ k, ∃ i, P i ∧ i ≤ k
variable {P Q : Domain}
theorem towards (p : rooted P) {i t : ℤ} (x : P i)
    (a : min 0 i ≤ t) (b : t ≤ max 0 i) : P t := by
  by_cases h : i ≤ 0
  · exact p.2 i t 0 x (by omega) (by omega) p.1
  · exact p.2 0 t i p.1 (by omega) (by omega) x
theorem interpolate (p : rooted P) (q : rooted Q) {i j t : ℤ} (x : P i) (y : Q j)
    (a : min 0 (i+j) ≤ t) (b : t ≤ max 0 (i+j)) : ∃ u v, P u ∧ Q v ∧ u+v=t := by
  let u := max (min 0 i) (t-max 0 j)
  exact ⟨u,t-u,towards p x (by unfold u;omega) (by unfold u;omega),
    towards q y (by unfold u;omega) (by unfold u;omega),by omega⟩
theorem above (p : rooted P) (q : rooted Q) (z : ℤ) (h : 0 ≤ z) :
    sees P Q z ↔ ∃ i j, P i ∧ Q j ∧ i+j ≤ -2*z := by
  constructor
  · rintro ⟨i,j,x,y,_,t⟩;exact ⟨i,j,x,y,by omega⟩
  · rintro ⟨i,j,x,y,t⟩
    obtain ⟨u,v,w,d,e⟩ := interpolate (t:= -2*z) p q x y (by omega) (by omega)
    exact ⟨u,v,w,d,by omega,by omega⟩
theorem below (p : rooted P) (q : rooted Q) (z : ℤ) (h : z < 0) :
    sees P Q z ↔ ∃ i j, P i ∧ Q j ∧ -2*z-2 ≤ i+j := by
  constructor
  · rintro ⟨i,j,x,y,t,_⟩;exact ⟨i,j,x,y,by omega⟩
  · rintro ⟨i,j,x,y,t⟩
    obtain ⟨u,v,w,d,e⟩ := interpolate (t:= -2*z-2) p q x y (by omega) (by omega)
    exact ⟨u,v,w,d,by omega,by omega⟩
theorem rightAll (p : rooted P) (q : rooted Q) (h : down P ∨ down Q)
    (z : ℤ) (t : 0 ≤ z) : sees P Q z := by
  rw [above p q z t]
  rcases h with a|b
  · obtain ⟨i,l,e⟩ := a (-2*z);exact ⟨i,0,l,q.1,by omega⟩
  · obtain ⟨i,l,e⟩ := b (-2*z);exact ⟨0,i,p.1,l,by omega⟩
theorem leftAll (p : rooted P) (q : rooted Q) (h : up P ∨ up Q)
    (z : ℤ) (t : z < 0) : sees P Q z := by
  rw [below p q z t]
  rcases h with a|b
  · obtain ⟨i,l,e⟩ := a (-2*z);exact ⟨i,0,l,q.1,by omega⟩
  · obtain ⟨i,l,e⟩ := b (-2*z);exact ⟨0,i,p.1,l,by omega⟩
theorem lowerFail (h : ¬(down P ∨ down Q)) :
    ∃ k : ℤ, 0 ≤ k ∧ ∀ z, k ≤ z → ¬sees P Q z := by
  unfold down at h;push Not at h
  obtain ⟨⟨a,u⟩,⟨b,v⟩⟩ := h
  refine ⟨max 0 (1-a-b),by omega,?_⟩
  rintro z e ⟨i,j,x,y,_,r⟩
  have := u i x;have := v j y;omega
theorem upperFail (h : ¬(up P ∨ up Q)) :
    ∃ k : ℤ, 0 ≤ k ∧ ∀ z, z ≤ -k → ¬sees P Q z := by
  unfold up at h;push Not at h
  obtain ⟨⟨a,u⟩,⟨b,v⟩⟩ := h
  refine ⟨max 0 (3+a+b),by omega,?_⟩
  rintro z e ⟨i,j,x,y,r,_⟩
  have := u i x;have := v j y;omega
theorem knows (p : rooted P) (q : rooted Q) : Boundary.knows (whole P Q) := by
  have t : sees P Q 0 := ⟨0,0,p.1,q.1,by decide +kernel,by decide +kernel⟩
  unfold Boundary.knows Return.solve;rw [Obelisk.recovery_iff_constant_on_fibres]
  intro x y e;apply propext
  constructor
  · rintro rfl;exact (pin e t).symm
  · rintro rfl;exact (pin e.symm t).symm
theorem towardsRight (p : rooted P) (q : rooted Q) :
    descends (whole P Q) (shift 1) ↔ up P ∨ up Q := by
  constructor
  · intro d;by_contra n
    obtain ⟨k,h,t⟩ := upperFail n
    have e := (Incidence.fibres P Q (-k) (-k-1)).mpr (Or.inr ⟨t _ le_rfl,t _ (by omega)⟩)
    have u := carry _ d e k h
    rw [neg_add_cancel,show -k-1+k= -1 by omega] at u
    have g := pin u ⟨0,0,p.1,q.1,by decide +kernel,by decide +kernel⟩
    omega
  · intro d;rw [Factor.fibres]
    have m (z : ℤ) (b : ¬sees P Q z) : ¬sees P Q (shift 1 z) := by
      have k : 0 ≤ z := le_of_not_gt (fun t => b (leftAll p q d z t))
      unfold shift;rw [above p q _ (by omega)];rw [above p q _ k] at b
      rintro ⟨i,j,x,y,e⟩;exact b ⟨i,j,x,y,by omega⟩
    intro x y e
    rcases (Incidence.fibres _ _ _ _).mp e with rfl|⟨a,b⟩
    · rfl
    · exact (Incidence.fibres _ _ _ _).mpr (Or.inr ⟨m _ a,m _ b⟩)
theorem towardsLeft (p : rooted P) (q : rooted Q) :
    descends (whole P Q) (shift (-1)) ↔ down P ∨ down Q := by
  constructor
  · intro d;by_contra n
    obtain ⟨k,h,t⟩ := lowerFail n
    have e := (Incidence.fibres P Q k (k+1)).mpr (Or.inr ⟨t _ le_rfl,t _ (by omega)⟩)
    have l (n : ℕ) : whole P Q (k-n) = whole P Q (k+1-n) := by
      induction n with
      | zero => simpa using e
      | succ n ih =>
        rw [Nat.cast_succ,← sub_sub,← sub_sub]
        simpa [shift,sub_eq_add_neg] using (Factor.fibres _ _).mp d _ _ ih
    have u := l k.toNat
    rw [Int.toNat_of_nonneg h,sub_self,show k+1-k=1 by omega] at u
    have g := pin u ⟨0,0,p.1,q.1,by decide +kernel,by decide +kernel⟩
    omega
  · intro d;rw [Factor.fibres]
    have m (z : ℤ) (b : ¬sees P Q z) : ¬sees P Q (shift (-1) z) := by
      have k : z < 0 := lt_of_not_ge (fun t => b (rightAll p q d z t))
      unfold shift;rw [below p q _ (by omega)];rw [below p q _ k] at b
      rintro ⟨i,j,x,y,e⟩;exact b ⟨i,j,x,y,by omega⟩
    intro x y e
    rcases (Incidence.fibres _ _ _ _).mp e with rfl|⟨a,b⟩
    · rfl
    · exact (Incidence.fibres _ _ _ _).mpr (Or.inr ⟨m _ a,m _ b⟩)
theorem retention (p : rooted P) (q : rooted Q) :
    Return.solve (whole P Q) id ↔ (up P ∨ up Q) ∧ (down P ∨ down Q) := by
  unfold Return.solve;rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro d
    have i : Function.Injective (whole P Q) := d
    have g (k : ℤ) : descends (whole P Q) (shift k) :=
      (Factor.fibres _ _).mpr fun _ _ e => congrArg (fun z => whole P Q (shift k z)) (i e)
    exact ⟨(towardsRight p q).mp (g 1),(towardsLeft p q).mp (g (-1))⟩
  · rintro ⟨r,l⟩ z w e
    rcases le_or_gt 0 z with h|h
    · exact pin e (rightAll p q l _ h)
    · exact pin e (leftAll p q r _ h)
theorem full (p : rooted P) : throughout P ↔ up P ∧ down P := by
  constructor
  · exact fun g => ⟨fun z => ⟨z,g _,le_rfl⟩,fun z => ⟨z,g _,le_rfl⟩⟩
  · rintro ⟨r,l⟩ z
    obtain ⟨i,a,b⟩ := l z;obtain ⟨j,c,d⟩ := r z
    exact p.2 i z j a b d c
theorem identical (p : rooted P) : Return.solve (whole P P) id ↔ throughout P := by
  rw [retention p p,full p];simp
theorem distinctViews (p : rooted P) (q : rooted Q)
    (a : ¬throughout P) (b : ¬throughout Q) :
    Return.solve (whole P Q) id ↔ (up P ∧ down Q) ∨ (up Q ∧ down P) := by
  rw [retention p q];rw [full p] at a;rw [full q] at b;tauto
theorem twins (p : rooted P) (a : ¬throughout P) :
    ∃ g : ℕ → ℤ, Function.Injective g ∧ ∀ i j, whole P P (g i) = whole P P (g j) := by
  by_cases h : down P
  · have fail : ¬(up P ∨ up P) := fun d => a ((full p).mpr ⟨d.elim id id,h⟩)
    obtain ⟨k,_,t⟩ := upperFail fail
    refine ⟨fun i => -k-(i:ℤ),?_,?_⟩
    · intro i j e;dsimp at e;omega
    · exact fun i j => (Incidence.fibres _ _ _ _).mpr (Or.inr ⟨t _ (by dsimp;omega),t _ (by dsimp;omega)⟩)
  · obtain ⟨k,_,t⟩ := lowerFail (show ¬(down P ∨ down P) from fun d => d.elim h h)
    refine ⟨fun i => k+(i:ℤ),?_,?_⟩
    · intro i j e;dsimp at e;omega
    · exact fun i j => (Incidence.fibres _ _ _ _).mpr (Or.inr ⟨t _ (by dsimp;omega),t _ (by dsimp;omega)⟩)
theorem unlimited {Y : Type} [Finite Y] (p : rooted P) (a : ¬throughout P)
    (tag : ℤ → Y) : ¬Return.solve (fun z => (whole P P z,tag z)) id := by
  intro s;rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at s
  obtain ⟨g,b,e⟩ := twins p a
  have j : Function.Injective (tag ∘ g) := fun i k h => b (s _ _ (Prod.ext (e i k) h))
  have : Finite ℕ := Finite.of_injective _ j
  exact not_finite ℕ
#print axioms towards
#print axioms interpolate
#print axioms above
#print axioms below
#print axioms rightAll
#print axioms leftAll
#print axioms lowerFail
#print axioms upperFail
#print axioms knows
#print axioms towardsRight
#print axioms towardsLeft
#print axioms retention
#print axioms full
#print axioms identical
#print axioms distinctViews
#print axioms twins
#print axioms unlimited
end Interval
end

section
namespace Persistence
open Incidence Separation Interval Factor RelationLine Dihedral
def region (a i : ℤ) := -a ≤ i
def cap (a b : ℤ) := (a+b)/2
def read (a b : ℤ) := whole (region a) (region b)
theorem outward {a : ℤ} (h : 0 ≤ a) : rooted (region a) ∧ up (region a) ∧ ¬down (region a) := by
  refine ⟨⟨by unfold region;omega,fun i j k u l _ _ => le_trans u l⟩,?_,?_⟩
  · exact fun z => ⟨max z (-a),by unfold region;omega,by omega⟩
  · intro t;obtain ⟨i,c,d⟩ := t (-a-1);unfold region at c;omega
theorem aperture (a b z : ℤ) :
    sees (region a) (region b) z ↔ z ≤ cap a b := by
  unfold region cap sees
  constructor
  · rintro ⟨i,j,x,y,_,h⟩;omega
  · intro h;exact ⟨-a,a-2*z,le_rfl,by omega,by omega,by omega⟩
def label (a b z : ℤ) := Boundary.read (z-cap a b)
theorem labels (a b x y : ℤ) : read a b x = read a b y ↔ label a b x = label a b y := by
  rw [read,Incidence.fibres,aperture,aperture];unfold label Boundary.read;omega
theorem lag (a b z : ℤ) : label a b (z+1) = label a b z - 1 := by
  unfold label Boundary.read;omega
theorem forward (a b : ℤ) : descends (read a b) (shift 1) := by
  rw [Factor.fibres];intro x y e;unfold shift
  rw [labels,lag,lag,(labels _ _ _ _).mp e]
theorem clash (a b : ℤ) : broken (read a b) (cap a b) (cap a b + 1) := by
  unfold broken Ne;rw [labels,labels];unfold label Boundary.read;omega
theorem strict (a b : ℤ) : forwardOnly (read a b) :=
  ⟨forward a b,(collision _).mpr ⟨_,_,clash a b⟩⟩
theorem onset (a b z : ℤ) :
    recurrent (read a b) z ↔ ¬sees (region a) (region b) z := by
  rw [start _ (forward a b) (clash a b),aperture];omega
theorem menuLaw (a b : ℤ) (w : List Bool) :
    (descends (read a b) (eval step inv w) ↔
       Direction.safe (fun z => ¬sees (region a) (region b) z) (eval step inv w)) ∧
    (descends (read a b) (eval step inv w) ↔
       ∃ k : ℤ, 0 ≤ k ∧ eval step inv w = rot step inv ^ k) := by
  have same : recurrent (read a b) = fun z => ¬sees (region a) (region b) z :=
    funext fun z => propext (onset a b z)
  rw [← same];exact ⟨zeroReset _ (strict _ _) _,Factor.menu _ (strict _ _) _⟩
theorem atRoot (z w : ℤ) : read 0 0 z = read 0 0 w ↔ Boundary.read z = Boundary.read w := by
  rw [labels];simp [label,cap]
theorem canonical (z w : ℤ) :
    read 0 0 z = read 0 0 w ↔ Boundary.asks z = Boundary.asks w :=
  (atRoot z w).trans (Boundary.profile z w)
theorem minimal {Y : Type} (r : ℤ → Y) (p : Boundary.knows r) (d : descends r (shift 1)) :
    Return.solve r (read 0 0) := by
  have u := Boundary.minimal r p d
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at u ⊢
  exact fun x y e => (atRoot x y).mpr (u _ _ e)
-- No access to any extra datum beyond the full induced table.
theorem squeeze {Y : Type} (r : ℤ → Y) (legit : Return.solve (read 0 0) r)
    (p : Boundary.knows r) (d : descends r (shift 1)) :
    (∀ z w, r z = r w ↔ Boundary.read z = Boundary.read w) ∧
    forwardOnly r ∧ (∀ z, recurrent r z ↔ 0 < z) := by
  have l := minimal r p d
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at legit l
  have g (x y : ℤ) : r x = r y ↔ Boundary.read x = Boundary.read y :=
    ⟨fun a => (atRoot x y).mp (l x y a),fun a => legit x y ((atRoot x y).mpr a)⟩
  have h : broken r 0 1 := by unfold broken Ne;rw [g,g];unfold Boundary.read;omega
  exact ⟨g,⟨d,(collision _).mpr ⟨0,1,h⟩⟩,start r d h⟩
-- Two proper views with opposite extensions can retain the entire displacement.
def inward (i : ℤ) := i ≤ 0
theorem rival :
    ¬throughout (region 0) ∧ ¬throughout inward ∧
      Return.solve (whole (region 0) inward) id := by
  have t := outward (a:=0) (by decide +kernel)
  have s : rooted inward := ⟨le_refl _,fun _ _ _ _ _ a b => le_trans a b⟩
  refine ⟨fun h => ?_,fun h => ?_,(retention t.1 s).mpr ⟨Or.inl t.2.1,Or.inr ?_⟩⟩
  · have := h (-1);unfold region at this;omega
  · have := h 1;unfold inward at this;omega
  · exact fun k => ⟨min k 0,by unfold inward;omega,by omega⟩
theorem orientation {P : Domain} (p : rooted P) (a : ¬throughout P)
    (d : descends (whole P P) (shift 1)) :
    forwardOnly (whole P P) ∧ ∃! z, ¬recurrent (whole P P) z ∧ recurrent (whole P P) (z+1) := by
  have h : forwardOnly (whole P P) :=
    ⟨d,fun r => a ((identical p).mp ((retention p p).mpr
      ⟨(towardsRight p p).mp d,(towardsLeft p p).mp r⟩))⟩
  exact ⟨h,(endogenous _ h).2.2⟩
#print axioms outward
#print axioms aperture
#print axioms labels
#print axioms lag
#print axioms forward
#print axioms clash
#print axioms strict
#print axioms onset
#print axioms menuLaw
#print axioms atRoot
#print axioms canonical
#print axioms minimal
#print axioms squeeze
#print axioms rival
#print axioms orientation
end Persistence
end

section
namespace Defect
open Incidence Interval Persistence Separation Factor
-- Internal closure under both mates would recover every integer position.
def sealedView (P : Domain) := ∀ x : Domino.Site, P x.1 → ∀ b, P (Domino.pair b x).1
theorem closed {P : Domain} (h : P 0) :
    sealedView P ↔ throughout P := by
  refine ⟨fun s => ?_,fun p x _ b => p _⟩
  intro i;induction i using Int.induction_on with
  | zero => exact h
  | succ n ih => exact s (n,true) ih false
  | pred n ih => exact s (-(n:ℤ),false) ih false
-- Only the interface at the root lacks its A partner inside this system.
def onePort (P : Domain) := P 0 ∧ ∀ x : Domino.Site, P x.1 →
    (P (Domino.pair false x).1 ↔ x ≠ Domino.leftRoot)
theorem cut {P : Domain} (c : connected P) : onePort P ↔ P=region 0 := by
  constructor
  · rintro ⟨e,t⟩
    have r : ¬P (-1) := fun a => (t Domino.leftRoot e).mp a rfl
    have l (i : ℕ) : P i := by
      induction i with
      | zero => simpa using e
      | succ i ih =>
        rw [Nat.cast_succ]
        exact (t (i,true) ih).mpr (by simp [Domino.leftRoot])
    funext i;apply propext
    unfold region
    constructor
    · intro j;by_contra! a
      exact r (c i (-1) 0 j (by omega) (by omega) e)
    · intro a;simpa [Int.toNat_of_nonneg (show 0 ≤ i by omega)] using l i.toNat
  · rintro rfl
    refine ⟨by unfold region;omega,?_⟩
    rintro ⟨i,b⟩ h
    change -0 ≤ i at h
    cases b <;> simp [Domino.pair,region,Domino.leftRoot] <;> omega
theorem inhabited : onePort (region 0) :=
  (cut (outward (a:=0) (by decide +kernel)).1.2).mpr rfl
theorem force {P Q : Domain} (p : connected P) (q : connected Q)
    (l : onePort P) (r : onePort Q) :
    ¬Return.solve (whole P Q) id ∧ forwardOnly (whole P Q) ∧
      (∀ z w, whole P Q z = whole P Q w ↔ Boundary.asks z = Boundary.asks w) ∧
      (∀ z, recurrent (whole P Q) z ↔ 0 < z) := by
  rw [(cut p).mp l,(cut q).mp r]
  refine ⟨?_,strict 0 0,canonical,?_⟩
  · rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
    intro j;exact (by decide +kernel : (1:ℤ) ≠ 2) (j _ _ ((atRoot 1 2).mpr Boundary.forbidden.1))
  · exact start _ (forward 0 0) (clash 0 0)
def extra (i : ℤ) := 0 ≤ i ∨ i= -6
theorem single (z : ℤ) : sees extra (region 0) z ↔ z ≤ 3 := by
  unfold sees extra region
  constructor
  · rintro ⟨i,j,h,g,_,e⟩;omega
  · intro h;exact ⟨-6,6-2*z,Or.inr rfl,by omega,by omega,by omega⟩
theorem alone : descends (whole extra (region 0)) (shift 1) ∧
    descends (whole (region 0) extra) (shift 1) := by
  rw [Factor.fibres,Factor.fibres]
  constructor <;> intro x y e <;> rw [Incidence.fibres] at e ⊢
  · simp only [single,shift] at e ⊢;omega
  · simp only [Separation.swap (region 0) extra,single,shift] at e ⊢;omega
theorem together : whole extra extra 4 = whole extra extra 7 ∧
    whole extra extra 5 ≠ whole extra extra 8 ∧
    ¬descends (whole extra extra) (shift 1) := by
  have m : whole extra extra 4 = whole extra extra 7 := by
    rw [Incidence.fibres];right
    unfold sees extra;constructor <;> rintro ⟨i,j,a,b,l,r⟩ <;> omega
  have k : whole extra extra 5 ≠ whole extra extra 8 := by
    intro g
    have := pin g ⟨-6,-6,Or.inr rfl,Or.inr rfl,by decide +kernel,by decide +kernel⟩
    omega
  exact ⟨m,k,fun d => k ((Factor.fibres _ _).mp d _ _ m)⟩
#print axioms closed
#print axioms cut
#print axioms inhabited
#print axioms force
#print axioms single
#print axioms alone
#print axioms together
end Defect
end

section
namespace Capacity
open Persistence
def request (a b : ℤ) (n : ℕ) (z : ℤ) (i : Budget.Window n) := read a b (z+i.val)
def classOf (a b : ℤ) (n : ℕ) (z : ℤ) := Budget.tag n (z-cap a b)
theorem minimum (a b : ℤ) (n : ℕ) {Y : Type} [Fintype Y] (r : ℤ → Y)
    (h : Return.solve (fun z => (read a b z,r z)) (request a b n)) :
    n+1 ≤ Fintype.card Y := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at h
  apply Budget.cost (n:=n) (fun t => r (t+cap a b))
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro x y e;obtain ⟨u,v⟩ := Prod.mk.inj e
  have g : read a b (x+cap a b) = read a b (y+cap a b) := by
    rw [labels];simpa [label] using u
  funext i
  have q := congrFun (h _ _ (Prod.ext g v)) i
  unfold request at q;rw [labels] at q
  unfold label at q;unfold Budget.requests
  rwa [show x+cap a b+i.val-cap a b=x+i.val by omega,
    show y+cap a b+i.val-cap a b=y+i.val by omega] at q
theorem attains (a b : ℤ) (n : ℕ) :
    Return.solve (fun z => (read a b z,classOf a b n z)) (request a b n) := by
  have h := Budget.exact n
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at h ⊢
  intro x y e;obtain ⟨u,v⟩ := Prod.mk.inj e
  rw [labels] at u;unfold label at u
  funext i
  have t := congrFun (h _ _ (Prod.ext u v)) i
  unfold request;rw [labels];unfold label
  unfold Budget.requests at t
  rwa [show x-cap a b+i.val=x+i.val-cap a b by omega,
    show y-cap a b+i.val=y+i.val-cap a b by omega] at t
theorem distributed (a b p q : ℤ) (n : ℕ) :
    Return.solve (read p q) (request a b n) ↔ cap a b+n ≤ cap p q := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h
    have t : read p q (cap p q+1) = read p q (cap p q+2) := by
      rw [labels];unfold label Boundary.read;omega
    have g := congrFun (h _ _ t) (Budget.atLimit n)
    unfold request at g;rw [labels] at g
    unfold label Boundary.read Budget.atLimit at g;dsimp only at g;omega
  · intro h x y e;funext i;unfold request
    rw [labels] at e ⊢
    have := i.property
    unfold label Boundary.read at e ⊢;omega
theorem allocation (p q : ℤ) (n : ℕ) :
    Return.solve (read p q) (request 0 0 n) ↔ 2*(n:ℤ) ≤ p+q := by
  rw [distributed];unfold cap;omega
#print axioms minimum
#print axioms attains
#print axioms distributed
#print axioms allocation
end Capacity
end

section
namespace Universal
open Dihedral Domino Incidence
variable {X : Type} (F : Bool → X → X) (h : Return.involutions F) (x : X)
def base (i : ℤ) := (rot F h ^ (-i)) x
def place (v : Site) := if v.2 then F true (base F h x v.1) else base F h x v.1
theorem horizontal (i : ℤ) :
    base F h x (i-1) = F true (F false (base F h x i)) := by
  unfold base
  rw [show -(i-1)=1+ -i by omega,zpow_add,zpow_one,Equiv.Perm.mul_apply];rfl
theorem edge (b : Bool) (v : Site) : place F h x (pair b v) = F b (place F h x v) := by
  rcases v with ⟨i,c⟩
  cases b <;> cases c
  · change F true (base F h x (i-1)) = F false (base F h x i)
    rw [horizontal,h true _]
  · change base F h x (i+1) = F false (F true (base F h x i))
    have a := horizontal F h x (i+1)
    rw [show i+1-1=i by omega] at a
    rw [a,h true _,h false _]
  · rfl
  · exact (h true _).symm
theorem ordered (p : Endpoint.infiniteTrack F h) : Function.Injective (base F h x) := by
  intro i j e
  have a : -i = -j := p x e
  omega
theorem embedded (f : ∀ b v, F b v ≠ v) (p : Endpoint.infiniteTrack F h) :
    Function.Injective (place F h x) := by
  have disjoint (i j : ℤ) : F true (base F h x i) ≠ base F h x j := by
    intro e
    apply Flow.separate F h f x (base F h x i) ⟨-i,rfl⟩
    apply (Flow.cross F h x _ true).mp
    exact ⟨-j,e.symm⟩
  rintro ⟨i,b⟩ ⟨j,c⟩ e
  cases b <;> cases c
  · exact Prod.ext (ordered F h x p e) rfl
  · exact (disjoint j i e.symm).elim
  · exact (disjoint i j e).elim
  · exact Prod.ext (ordered F h x p ((h true).injective e)) rfl
theorem rooted (z : ℤ) : place F h x leftRoot = x ∧
    place F h x (rightRoot z) = Endpoint.mate F h x false z := by
  constructor
  · change (rot F h ^ (-(0:ℤ))) x = x;simp
  · change F true ((rot F h ^ (-(-1-2*z-0))) x) = (rot F h ^ (-2*z)) (F false x)
    rw [show -(-1-2*z-0)=1+2*z by omega,zpow_add,zpow_one,Equiv.Perm.mul_apply]
    change F true (F true (F false ((rot F h ^ (2*z)) x))) = _
    rw [h true _,Flow.reflectApply F h false,neg_mul]
theorem rightChart (z : ℤ) (v : Site) :
    place F h x (mirror z v) = place F h (place F h x (rightRoot z)) v := by
  let root := place F h x (rightRoot z)
  have i (n : ℤ) : place F h x (mirror z (n,false)) = base F h root n := by
    change F true ((rot F h ^ (-(-1-2*z-n))) x) = (rot F h ^ (-n)) (F true ((rot F h ^ (-(-1-2*z-0))) x))
    rw [show -(-1-2*z-n)=n+ -(-1-2*z-0) by omega,zpow_add,Equiv.Perm.mul_apply,Flow.reflectApply F h true]
  rcases v with ⟨n,c⟩
  cases c
  · exact i n
  · change place F h x (mirror z (pair true (n,false))) = F true (base F h root n)
    rw [← commute,edge,i]
def raw (P Q : Domain) (z : ℤ) (s t : Bool) (u v : Site) (a : Option Bool) :=
  let i := chart P Q z s u
  let j := chart P Q z t v
  i.1 ∧ j.1 ∧
    (match a with
     | none => place F h x i.2
     | some b => F b (place F h x i.2)) = place F h x j.2
theorem table (f : ∀ b v, F b v ≠ v) (p : Endpoint.infiniteTrack F h)
    (P Q : Domain) : raw F h x P Q = whole P Q := by
  funext z s t u v a
  have j := embedded F h x f p
  cases a <;> simp only [raw,whole,test,← edge F h x,j.eq_iff]
theorem twoProper (f : ∀ b v, F b v ≠ v) (p : Endpoint.infiniteTrack F h)
    (P : Domain) (r : Interval.rooted P) :
    Return.solve (raw F h x P P) id ↔ Separation.throughout P := by
  rw [table F h x f p];exact Interval.identical r
theorem enforced (f : ∀ b v, F b v ≠ v) (p : Endpoint.infiniteTrack F h)
    {P Q : Domain} (s : Separation.connected P) (t : Separation.connected Q)
    (l : Defect.onePort P) (r : Defect.onePort Q) :
    ¬Return.solve (raw F h x P Q) id ∧ Factor.forwardOnly (raw F h x P Q) ∧
    (∀ z w, raw F h x P Q z = raw F h x P Q w ↔ Boundary.asks z = Boundary.asks w) ∧
    (∀ z, Factor.recurrent (raw F h x P Q) z ↔ 0 < z) := by
  rw [table F h x f p];exact Defect.force s t l r
theorem witness :
    let D := raw Line.pair Realization.instanceInv (0,false) (Persistence.region 0) (Persistence.region 0)
    D 1 = D 2 ∧ D 0 ≠ D 1 ∧ Factor.forwardOnly D := by
  dsimp only
  rw [table Line.pair Realization.instanceInv (0,false) (fun b => (Line.perfect b).2) Realization.exampleTrack]
  exact ⟨(Persistence.atRoot _ _).mpr Boundary.forbidden.1,
    (Persistence.clash 0 0).2.1,Persistence.strict 0 0⟩
#print axioms horizontal
#print axioms edge
#print axioms ordered
#print axioms embedded
#print axioms rooted
#print axioms rightChart
#print axioms table
#print axioms twoProper
#print axioms enforced
#print axioms witness
end Universal
end

section
namespace Shape
open Interval Incidence Separation Factor Direction
def oriented {Y : Type} (r : ℤ → Y) (b : Bool) (z : ℤ) := r (if b then -z else z)
theorem flip {Y : Type} (r : ℤ → Y) (k : ℤ) :
    descends (oriented r true) (shift k) ↔ descends r (shift (-k)) := by
  rw [Factor.fibres,Factor.fibres]
  simp only [oriented,ite_true,shift]
  constructor
  · intro h x y e
    have t := h (-x) (-y) (by simpa using e)
    rwa [show -(-x+k)=x+ -k by omega,show -(-y+k)=y+ -k by omega] at t
  · intro h x y e
    rw [show -(x+k)= -x+ -k by omega,show -(y+k)= -y+ -k by omega]
    exact h _ _ e
def distinguished {Y : Type} (r : ℤ → Y) :=
  forwardOnly r ∧ Return.solve r (recurrent r) ∧ arrow (recurrent r) (shift 1) ∧
    ∃! a, ¬recurrent r a ∧ recurrent r (a+1)
theorem criterion {Y : Type} (r : ℤ → Y) : distinguished r ↔ forwardOnly r :=
  ⟨fun a => a.1,fun h => ⟨h,endogenous _ h⟩⟩
theorem unique {P : Domain} (p : rooted P) (a : ¬throughout P) (i : up P ∨ down P) :
    ∃! b, distinguished (oriented (whole P P) b) := by
  have u : distinguished (oriented (whole P P) false) ↔ up P ∧ ¬down P := by
    change distinguished (whole P P) ↔ _
    rw [criterion,forwardOnly,towardsRight p p,towardsLeft p p];tauto
  have d : distinguished (oriented (whole P P) true) ↔ down P ∧ ¬up P := by
    rw [criterion,forwardOnly,flip,flip,neg_neg,towardsRight p p,towardsLeft p p];tauto
  rw [full p] at a
  rcases i with h|h
  · refine ⟨false,u.mpr (by tauto),?_⟩
    rintro (_|_) e
    · rfl
    · exact ((d.mp e).2 h).elim
  · refine ⟨true,d.mpr (by tauto),?_⟩
    rintro (_|_) e
    · exact ((u.mp e).2 h).elim
    · rfl
theorem intrinsic {X : Type} (F : Bool → X → X) (h : Return.involutions F) (x : X)
    (f : ∀ b v, F b v ≠ v) (t : Endpoint.infiniteTrack F h)
    {P : Domain} (p : rooted P) (a : ¬throughout P) (i : up P ∨ down P) :
    ¬Return.solve (Universal.raw F h x P P) id ∧
    ∃! b, distinguished (oriented (Universal.raw F h x P P) b) := by
  rw [Universal.table F h x f t,Interval.identical p]
  exact ⟨a,unique p a i⟩
#print axioms flip
#print axioms criterion
#print axioms unique
#print axioms intrinsic
end Shape
end

section
namespace Gate
open Domino Persistence Incidence Factor
abbrev View := Site → Prop
-- Only the two involutions, a root and a set of internally available endpoints.
inductive Walk (L : View) : Site → Prop
  | start : L leftRoot → Walk L leftRoot
  | hop {x : Site} (b : Bool) : Walk L x → L (pair b x) → Walk L (pair b x)
def internal (L : View) := L leftRoot ∧ ∀ x, L x → Walk L x
def separate (L : View) := ¬L (pair false leftRoot)
def outer (x : Site) := 0 ≤ x.1
theorem crossing {x : Site} (h : outer x) (b : Bool) :
    outer (pair b x) ∨ pair b x = pair false leftRoot := by
  rcases x with ⟨i,s⟩
  cases s <;> cases b <;> simp [outer,pair,leftRoot] at h ⊢ <;> omega
theorem bound {L : View} (s : separate L) {x : Site} (w : Walk L x) : outer x := by
  induction w with
  | start _ => exact le_rfl
  | hop b _ e ih =>
    rcases crossing ih b with a|a
    · exact a
    · rw [a] at e;exact (s e).elim
theorem largest : internal outer ∧ separate outer ∧
    ∀ L : View, internal L → separate L → ∀ x, L x → outer x := by
  refine ⟨⟨le_rfl,?_⟩,by simp [separate,outer,pair,leftRoot],
    fun _ l s x e => bound s (l.2 x e)⟩
  have k (n : ℕ) : Walk outer (n,false) := by
    induction n with
    | zero => exact Walk.start le_rfl
    | succ n ih =>
      rw [Nat.cast_succ]
      exact Walk.hop false (Walk.hop true ih (by simp [outer,pair])) (by simp [outer,pair];omega)
  rintro ⟨i,s⟩ h
  have t := k i.toNat
  rw [Int.toNat_of_nonneg (show 0 ≤ i from h)] at t
  cases s
  · exact t
  · exact Walk.hop true t h
def apart (L R : View) := ∀ x y, L x → R y → x ≠ mirror 0 y
theorem exclusion {L R : View} (l : internal L) (r : internal R) :
    apart L R ↔ separate L ∧ separate R := by
  have k : mirror 0 leftRoot = pair false leftRoot := by simp [mirror,leftRoot,pair]
  constructor
  · intro d
    refine ⟨fun a => d _ _ a r.1 k.symm,fun a => d _ _ l.1 a ?_⟩
    rw [← k,refl 0 leftRoot]
  · rintro ⟨u,v⟩ x y i j e
    have a := bound u (l.2 _ i)
    have b := bound v (r.2 _ j)
    rw [e] at a;unfold outer at a b;simp only [mirror] at a;omega
def active (L R : View) (b : Bool) (x : Site) := if b then R x else L x
def atSide (z : ℤ) (b : Bool) (x : Site) := if b then mirror z x else x
def joint (L R : View) (z : ℤ) (s t : Bool) (x y : Site) (a : Option Bool) :=
  active L R s x ∧ active L R t y ∧ test a (atSide z s x) = atSide z t y
theorem ceiling {L R : View} (l : internal L) (r : internal R) (d : apart L R) :
    Return.solve (read 0 0) (joint L R) := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  obtain ⟨u,v⟩ := (exclusion l r).mp d
  have k (b : Bool) (x : Site) (a : active L R b x) (z : ℤ) :
      (chart (region 0) (region 0) z b x).1 := by
    cases b
    · simpa [chart,region] using (show 0 ≤ x.1 from bound u (l.2 x a))
    · simpa [chart,region] using (show 0 ≤ x.1 from bound v (r.2 x a))
  have m (z : ℤ) (s t : Bool) (x y : Site) (a : Option Bool) :
      joint L R z s t x y a ↔ active L R s x ∧ active L R t y ∧ read 0 0 z s t x y a := by
    have f (b : Bool) (w : Site) : (chart (region 0) (region 0) z b w).2 = atSide z b w := by
      cases b <;> rfl
    unfold joint Persistence.read whole;rw [f,f]
    exact ⟨fun ⟨i,j,e⟩ => ⟨i,j,k _ _ i _,k _ _ j _,e⟩,fun ⟨i,j,_,_,e⟩ => ⟨i,j,e⟩⟩
  intro z w e;funext s t x y a;apply propext;rw [m,m,e]
theorem contact {L R : View} (l : internal L) (r : internal R) :
    Boundary.knows (joint L R) := by
  have k (z : ℤ) : joint L R z false true leftRoot leftRoot (some false) ↔ z=0 := by
    change L leftRoot ∧ R leftRoot ∧ pair false leftRoot = mirror z leftRoot ↔ z=0
    simp only [l.1,r.1,true_and];simp [pair,leftRoot,mirror];omega
  rw [Boundary.knows,Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro z w e;rw [← k,← k,e]
theorem collapse {L R : View} (l : internal L) (r : internal R) (d : apart L R) :
    (∀ z w : ℤ, 0 < z → 0 < w → joint L R z = joint L R w) ∧
    joint L R 0 ≠ joint L R 1 ∧ ¬descends (joint L R) (shift (-1)) := by
  have a := ceiling l r d
  have c := contact l r
  rw [Boundary.knows] at c
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at a c
  have t (z w : ℤ) (i : 0 < z) (j : 0 < w) : joint L R z = joint L R w := by
    apply a;rw [atRoot];unfold Boundary.read;omega
  have h : joint L R 0 ≠ joint L R 1 := fun e => by have := c _ _ e;simp at this
  refine ⟨t,h,?_⟩
  rw [Factor.fibres]
  intro u
  have y := u 1 2 (t 1 2 (by omega) (by omega))
  rw [shift,shift,show (1:ℤ)+ -1=0 by omega,show (2:ℤ)+ -1=1 by omega] at y
  exact h y
theorem exactRecord {L R : View} (l : internal L) (r : internal R) (d : apart L R)
    (u : descends (joint L R) (shift 1)) :
    (∀ z w, joint L R z = joint L R w ↔ Boundary.read z = Boundary.read w) ∧
    forwardOnly (joint L R) ∧ (∀ z, recurrent (joint L R) z ↔ 0 < z) :=
  squeeze _ (ceiling l r d) (contact l r) u
theorem tight : apart outer outer ∧ joint outer outer = read 0 0 := by
  refine ⟨(exclusion largest.1 largest.1).mpr ⟨largest.2.1,largest.2.1⟩,?_⟩
  funext z s t x y a
  cases s <;> cases t <;> simp [joint,active,outer,atSide,Persistence.read,whole,chart,region]
theorem noFinite {L R : View} (l : internal L) (r : internal R) (d : apart L R)
    {Y : Type} [Finite Y] (tag : ℤ → Y) :
    ¬Return.solve (fun z => (joint L R z,tag z)) id := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro h
  have j : Function.Injective (fun n : ℕ => tag (n+1)) := by
    intro a b e
    have k : (a:ℤ)+1=(b:ℤ)+1 := h _ _ (Prod.ext ((collapse l r d).1 _ _ (by omega) (by omega)) e)
    omega
  have : Finite ℕ := Finite.of_injective _ j
  exact not_finite ℕ
-- Express both charts independently using their own actual roots.
variable {X : Type} (F : Bool → X → X) (h : Return.involutions F) (x : X)
def pointAt (z : ℤ) (s : Bool) (u : Site) :=
  Universal.place F h (if s then Endpoint.mate F h x false z else x) u
theorem align (z : ℤ) (s : Bool) (u : Site) :
    pointAt F h x z s u = Universal.place F h x (atSide z s u) := by
  cases s
  · rfl
  · simp only [pointAt,atSide,ite_true,Universal.rightChart,(Universal.rooted F h x z).2]
def actual (L R : View) (z : ℤ) (s t : Bool) (u v : Site) (a : Option Bool) :=
  active L R s u ∧ active L R t v ∧
  (match a with
   | none => pointAt F h x z s u
   | some b => F b (pointAt F h x z s u)) = pointAt F h x z t v
def independent (L R : View) :=
  ∀ u v, L u → R v → pointAt F h x 0 false u ≠ pointAt F h x 0 true v
theorem actualTable (f : ∀ b v, F b v ≠ v) (p : Endpoint.infiniteTrack F h) (L R : View) :
    actual F h x L R = joint L R := by
  funext z s t u v a
  have j := Universal.embedded F h x f p
  cases a <;> simp only [actual,joint,align,test,← Universal.edge F h x,j.eq_iff]
theorem consequence (f : ∀ b v, F b v ≠ v) (p : Endpoint.infiniteTrack F h)
    {L R : View} (l : internal L) (r : internal R) (d : independent F h x L R) :
    let T := actual F h x L R
    (∀ z w : ℤ, 0 < z → 0 < w → T z = T w) ∧
    T 0 ≠ T 1 ∧ ¬descends T (shift (-1)) ∧
    (∀ (Y : Type) [Finite Y] (tag : ℤ → Y), ¬Return.solve (fun z => (T z,tag z)) id) ∧
    (descends T (shift 1) → ∀ z w, T z = T w ↔ Boundary.asks z = Boundary.asks w) := by
  dsimp only
  rw [actualTable F h x f p]
  have a : apart L R := by
    intro u v i j e
    apply d u v i j
    simp only [align,atSide,ite_true,Bool.false_eq_true,ite_false,e]
  have c := collapse l r a
  exact ⟨c.1,c.2.1,c.2.2,fun _ _ tag => noFinite l r a tag,
    fun k z w => ((exactRecord l r a k).1 z w).trans (Boundary.profile z w)⟩
#print axioms crossing
#print axioms bound
#print axioms largest
#print axioms exclusion
#print axioms ceiling
#print axioms contact
#print axioms collapse
#print axioms exactRecord
#print axioms tight
#print axioms noFinite
#print axioms align
#print axioms actualTable
#print axioms consequence
end Gate
end

section
namespace Partition
open Incidence Separation Interval Persistence Domino
def disjoint (P Q : Domain) (z : ℤ) := ∀ i j, P i → Q j → i+j ≠ -1-2*z
def divide (P : Domain) (z : ℤ) := ∀ i, P i ↔ ¬P (-1-2*z-i)
def near (z i : ℤ) := if 0 ≤ z then -z ≤ i else i < -z
def table (P Q : ℤ → Domain) (z : ℤ) := whole (P z) (Q z) z
theorem root (z : ℤ) : rooted (near z) := by
  constructor
  · unfold near;split <;> omega
  · intro i j k a b c d
    by_cases e : 0 ≤ z <;> simp [near,e] at a d ⊢ <;> omega
theorem covers (z : ℤ) : divide (near z) z := by
  intro i;unfold near;split <;> omega
theorem privateSides {P : Domain} {z : ℤ} (d : divide P z) : disjoint P P z := by
  intro i j x y e;apply (d i).mp x;rwa [show -1-2*z-i=j by omega]
theorem unique {P : Domain} {z : ℤ} (p : rooted P) (d : divide P z) : P=near z := by
  have m (i : ℤ) (e : P i) : near z i := by
    by_cases h : 0 ≤ z
    · simp only [near,h,ite_true];by_contra! k
      have a := p.2 i (-z-1) 0 e (by omega) (by omega) p.1
      have b := p.2 i (-z) 0 e (by omega) (by omega) p.1
      exact privateSides d _ _ a b (by omega)
    · simp only [near,h,ite_false];by_contra! k
      have a := p.2 0 (-z-1) i p.1 (by omega) (by omega) e
      have b := p.2 0 (-z) i p.1 (by omega) (by omega) e
      exact privateSides d _ _ a b (by omega)
  funext i;apply propext
  exact ⟨m i,fun h => (d i).mpr (fun a => (covers z i).mp h (m _ a))⟩
theorem recovered : Return.solve (table near near) id := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro z w h
  have k : sees (near z) (near z) z := by
    by_cases e : 0 ≤ z
    · exact ⟨-z,-z,by simp [near,e],by simp [near,e],by omega,by omega⟩
    · exact ⟨-z-1,-z-1,by simp [near,e],by simp [near,e],by omega,by omega⟩
  obtain ⟨x,y,a,g⟩ := (cross _ _ _).mp k
  change table near near z false true x y a at g
  have u := g.2.2
  rw [h] at g
  have v := g.2.2
  change test a x = mirror z y at u
  change test a x = mirror w y at v
  have j := congrArg Prod.fst (u.symm.trans v)
  simp only [mirror] at j;change z=w;omega
-- Disjoint support plus a mixed comparison pins the placement for this shape.
theorem gap {P Q : Domain} (p : rooted P) (q : rooted Q) {z : ℤ} (e : 0 ≤ z)
    (d : disjoint P Q z) {i j : ℤ} (a : P i) (b : Q j) : -2*z ≤ i+j := by
  by_contra! k
  obtain ⟨u,v,l,r,t⟩ := interpolate (t:= -1-2*z) p q a b (by omega) (by omega)
  exact d _ _ l r t
theorem binary {P Q : Domain} (p : rooted P) (q : rooted Q) {z w : ℤ} (e : 0 ≤ z) (f : 0 ≤ w)
    (d : disjoint P Q z) (g : disjoint P Q w) (b : sees P Q z ↔ sees P Q w) :
    whole P Q z = whole P Q w := by
  rw [Incidence.fibres]
  by_cases t : sees P Q z
  · obtain ⟨i,j,l,r,_,u⟩ := b.mp t
    obtain ⟨m,n,h,k,_,v⟩ := t
    have := gap p q e d l r
    have := gap p q f g h k
    left;omega
  · exact Or.inr ⟨t,mt b.mpr t⟩
variable {n : ℕ} {S : Type}
def adaptive (L R : S → Domain) (a : Fin n → S) (i : Fin n) :=
  whole (L (a i)) (R (a i)) i.val
theorem minimum [Fintype S] (L R : S → Domain) (a : Fin n → S)
    (l : ∀ s, rooted (L s)) (r : ∀ s, rooted (R s))
    (d : ∀ i, disjoint (L (a i)) (R (a i)) i.val)
    (h : Return.solve (adaptive L R a) id) : (n+1)/2 ≤ Fintype.card S := by
  classical
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at h
  let code := fun i : Fin n => (a i,decide (sees (L (a i)) (R (a i)) i.val))
  have k : Function.Injective code := by
    intro i j e;apply h
    obtain ⟨u,v⟩ := Prod.mk.inj e
    have m := d i
    unfold adaptive
    rw [u] at m v ⊢
    apply binary (l _) (r _) (by omega) (by omega) m (d j)
    simpa using v
  have t := Fintype.card_le_of_injective code k
  simp only [Fintype.card_fin,Fintype.card_prod,Fintype.card_bool] at t;omega
def shape (n : ℕ) (s : Fin ((n+1)/2)) := region (2*s.val)
def choose (i : Fin n) : Fin ((n+1)/2) := ⟨i.val/2,by omega⟩
theorem optimal (n : ℕ) :
    (∀ s, rooted (shape n s)) ∧
    (∀ i : Fin n, disjoint (shape n (choose i)) (shape n (choose i)) i.val) ∧
    Return.solve (adaptive (shape n) (shape n) choose) id := by
  refine ⟨fun s => (outward (a:=2*(s.val:ℤ)) (by omega)).1,?_,?_⟩
  · intro i u v a b;unfold shape choose region at a b;dsimp only at a b;omega
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro i j e
  have own (k : Fin n) (t : ℤ) :
      adaptive (shape n) (shape n) choose k false false (t,false) (t,false) none ↔
      -(2*((k.val/2:ℕ):ℤ)) ≤ t := by
    simp [adaptive,whole,chart,shape,choose,region,test]
  have same (t : ℤ) := (own i t).symm.trans ((congrFun (congrFun (congrFun
    (congrFun (congrFun e false) false) (t,false)) (t,false)) none).to_iff.trans (own j t))
  have c := same (-(2*((i.val/2:ℕ):ℤ)))
  have g := same (-(2*((j.val/2:ℕ):ℤ)))
  have k : choose i = choose j := Fin.ext (by simp only [choose];omega)
  unfold adaptive at e;rw [k] at e
  rw [Incidence.fibres] at e
  change i=j
  apply Fin.ext
  rcases e with b|⟨b,t⟩
  · omega
  · unfold shape at b t;rw [aperture] at b t;unfold cap choose at b t;dsimp only at b t;omega
#print axioms root
#print axioms covers
#print axioms privateSides
#print axioms unique
#print axioms recovered
#print axioms gap
#print axioms binary
#print axioms minimum
#print axioms optimal
end Partition
end

section
namespace Search
open Incidence Interval Partition Persistence
abbrev Rule := ℕ → ℕ → Domain
def history (L R : Rule) (t z : ℕ) := fun i : Fin t => whole (L i.val z) (R i.val z) z
def legal (L R : Rule) :=
  (∀ t z, rooted (L t z) ∧ rooted (R t z) ∧ disjoint (L t z) (R t z) z) ∧
  ∀ t, Return.solve (history L R t) (fun z => (L t z,R t z))
theorem later {P Q : Domain} (p : rooted P) (q : rooted Q) {t z : ℕ}
    (d : disjoint P Q t) (e : t < z) : ¬sees P Q z := by
  rintro ⟨i,j,a,b,_,k⟩
  have := gap p q (by omega) d a b
  omega
theorem indistinguishable {L R : Rule} (h : legal L R) (t : ℕ) :
    ∀ z w, t ≤ z → t ≤ w → history L R t z = history L R t w := by
  induction t with
  | zero => intro z w _ _;funext i;exact Fin.elim0 i
  | succ t ih =>
    intro z w hz hw
    have c := h.2 t
    rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at c
    obtain ⟨a,b⟩ := Prod.mk.inj (c z t (ih z t (by omega) le_rfl))
    obtain ⟨u,v⟩ := Prod.mk.inj (c w t (ih w t (by omega) le_rfl))
    obtain ⟨p,q,d⟩ := h.1 t t
    funext i
    by_cases j : i.val < t
    · exact congrFun (ih z w (by omega) (by omega)) ⟨i.val,j⟩
    unfold history
    rw [show i.val=t by omega,a,b,u,v,Incidence.fibres]
    exact Or.inr ⟨later p q d hz,later p q d hw⟩
theorem lower {L R : Rule} (h : legal L R) {t n : ℕ}
    (s : Return.solve (history L R t) (fun z => min n z)) : n ≤ t := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at s
  have k := s _ _ (indistinguishable h t t (t+1) le_rfl (by omega))
  omega
def scan (i z : ℕ) := region (↑(min i z : ℕ))
theorem resolves (n : ℕ) : Return.solve (history scan scan n) (fun z => min n z) := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  have k (z w : ℕ) (a : z < n) (b : z < w) (e : history scan scan n z = history scan scan n w) :
      False := by
    have r := congrFun e ⟨z,a⟩
    change Persistence.read (↑(min z z : ℕ)) (↑(min z z : ℕ)) z = Persistence.read (↑(min z w : ℕ)) (↑(min z w : ℕ)) w at r
    rw [min_self,min_eq_left b.le,labels] at r
    unfold label cap Boundary.read at r;omega
  intro z w e
  by_cases a : z < n ∧ z < w
  · exact (k z w a.1 a.2 e).elim
  by_cases b : w < n ∧ w < z
  · exact (k w z b.1 b.2 e.symm).elim
  omega
theorem causal : legal scan scan := by
  constructor
  · intro t z
    have r : rooted (scan t z) := (outward (a:=↑(min t z)) (by omega)).1
    refine ⟨r,r,?_⟩
    intro i j a b;unfold scan region at a b;omega
  · intro t
    have k := resolves t
    rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at k ⊢
    intro z w e
    unfold scan;rw [k z w e]
theorem exactTime (n t : ℕ) :
    (∃ L R, legal L R ∧ Return.solve (history L R t) (fun z => min n z)) ↔ n ≤ t := by
  constructor
  · rintro ⟨_,_,h,s⟩;exact lower h s
  · intro u
    refine ⟨scan,scan,causal,?_⟩
    have h := resolves t
    rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at h ⊢
    intro z w e;have := h z w e;omega
#print axioms later
#print axioms indistinguishable
#print axioms lower
#print axioms resolves
#print axioms causal
#print axioms exactTime
end Search
end
