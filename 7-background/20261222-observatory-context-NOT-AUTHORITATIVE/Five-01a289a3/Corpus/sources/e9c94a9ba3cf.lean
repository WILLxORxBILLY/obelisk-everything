import Obelisk.Recovery
namespace Bridge
abbrev Point := Bool × Bool × Bool
def flip (x : Point) : Point := (!x.1, !x.2.1, !x.2.2)
def mask (x y : Point) : Point := (xor x.1 y.1, xor x.2.1 y.2.1, xor x.2.2 y.2.2)

-- Collision, decoding, and the minimum number of auxiliary values.
def Rec {X Y Z : Type} (r : X → Y) (t : X → Z) :=
  ∃ d : {y // ∃ x, r x = y} → Z, ∀ x, d ⟨r x,x,rfl⟩ = t x

def target (x : Point) := xor x.1 x.2.1
def mark (x : Point) := x.2.2
def partner (k : Bool) (x : Point) := xor (mark x) (xor k (target x))

theorem blind (k : Bool) : ¬ Rec (partner k) target := by
  intro e
  have r := (Obelisk.recovery_iff_constant_on_fibres _ _).mp e
  have eq : partner k (false,false,false) = partner k (true,false,true) := by cases k <;> rfl
  exact Bool.false_ne_true (r _ _ eq)

theorem repaired (k : Bool) : Rec (fun x => xor (mark x) (partner k x)) target := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  have h (x : Point) : xor (mark x) (partner k x) = xor k (target x) := by
    unfold partner
    cases mark x <;> cases k <;> cases target x <;> rfl
  intro x y e
  rw [h,h] at e
  cases k <;> simpa using e

theorem minimal (k : Bool) {Y : Type} (extra : Point → Y)
    (ok : Rec (fun x => (partner k x, extra x)) target) :
    extra (false,false,false) ≠ extra (true,false,true) := by
  intro e
  have eq : partner k (false,false,false) = partner k (true,false,true) := by cases k <;> rfl
  exact Bool.false_ne_true ((Obelisk.recovery_iff_constant_on_fibres _ _).mp ok
    (false,false,false) (true,false,true) (Prod.ext eq e))

theorem withMark (k : Bool) : Rec (fun x => (partner k x, mark x)) target := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro x y e
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mp (repaired k)
  exact congrArg (fun p : Bool × Bool => xor p.2 p.1) e

-- Every site is locally cancellative with the other selected ends fixed.
def localRule (f : Bool → Bool → Bool → Bool) :=
  (∀ a b c, f (!a) b c = !(f a b c)) ∧
  (∀ a b c, f (!a) (!b) (!c) = !(f a b c))
def form (k u a b c : Bool) := xor a (xor k (u && xor b c))

theorem normal (f : Bool → Bool → Bool → Bool) (h : localRule f) :
    ∃ k u, ∀ a b c, f a b c = form k u a b c := by
  refine ⟨f false false false, xor (f false false false) (f false false true), ?_⟩
  have op (a b c : Bool) : f a (!b) (!c) = f a b c := by
    have e := h.2 a b c
    rw [h.1] at e
    simpa using e
  have o := op false false false
  have p := op false false true
  simp only [Bool.not_false,Bool.not_true] at o p
  have r (a b c : Bool) : f a b c = xor a (f false b c) := by
    cases a
    · simp
    · simpa using h.1 false b c
  intro a b c
  rw [r]
  cases b <;> cases c <;> simp only [o,p,form] <;>
    cases f false false false <;> cases f false false true <;> cases a <;> rfl

def map3 (k u x : Point) : Point :=
  (form k.1 u.1 x.1 x.2.1 x.2.2, form k.2.1 u.2.1 x.2.1 x.2.2 x.1,
   form k.2.2 u.2.2 x.2.2 x.1 x.2.1)
def sparse (u : Point) : Bool :=
  !((u.1 && u.2.1) || (u.1 && u.2.2) || (u.2.1 && u.2.2))

theorem twoSites (f : Bool → Bool → Bool)
    (localFlip : ∀ a b, f (!a) b = !(f a b))
    (symm : ∀ a b, f (!a) (!b) = !(f a b)) :
    ∀ a b, f a b = f a false := by
  intro a b
  cases b
  · rfl
  have e := symm a false
  rw [localFlip] at e
  simpa using e

set_option maxHeartbeats 4000000 in
theorem singular : ∀ u : Point, sparse u = false →
    ∃ x : Point, x ≠ (false,false,false) ∧ map3 (false,false,false) u x = (false,false,false) := by
  simp only [Prod.forall,Prod.exists]; decide +kernel

theorem translate : ∀ k u x, map3 k u x = mask k (map3 (false,false,false) u x) := by
  simp only [Prod.forall]; decide +kernel

theorem complete (k u : Point) (h : Function.Injective (map3 k u)) : sparse u = true := by
  cases e : sparse u with
  | true => rfl
  | false =>
    obtain ⟨x,d,t⟩ := singular u e
    exact False.elim (d (h (by rw [translate, t, translate k u (false,false,false)]; simp [map3,form])))

def pick (s x y : Point) : Point :=
  (if s.1 then y.1 else x.1, if s.2.1 then y.2.1 else x.2.1, if s.2.2 then y.2.2 else x.2.2)
def mix (s k u x : Point) := pick s x (map3 k u x)

set_option maxHeartbeats 5000000 in
theorem everyCut : ∀ s k u x : Point, sparse u = true →
    mix s k u (mix s k u (mix s k u (mix s k u x))) = x := by
  simp only [Prod.forall]; decide +kernel

theorem noOrientation : ∀ x : Point,
    map3 (false,false,false) (false,false,true)
      (map3 (false,false,false) (false,false,true) x) = x := by simp only [Prod.forall]; decide +kernel

#print axioms normal
#print axioms complete
#print axioms everyCut
#print axioms blind
#print axioms repaired
#print axioms minimal
#print axioms withMark
#print axioms twoSites
#print axioms noOrientation
end Bridge

namespace Bridge
-- Replace any two selected same-role marks, holding the surroundings fixed.
-- A change in the helper value swaps both equal pairs onto the same observed pair.
theorem identicalRoles {C : Type} (g : C → Bool → Bool)
    (free : ∀ c : C, Function.Injective (fun t : Bool × Bool =>
      (xor t.1 (g c t.2),xor t.2 (g c t.1)))) (c : C) :
    g c false = g c true := by
  apply Classical.byContradiction; intro h
  have clash : (xor false (g c false),xor false (g c false)) =
      (xor true (g c true),xor true (g c true)) := by
    cases e : g c false <;> cases d : g c true <;> simp_all
  have ne : (false,false) ≠ (true,true) := by decide
  exact ne (free c clash)

-- A fixed shared charge and two independent partners can have all four answers.
theorem freePair (s : Bool) (a b : Bool) :
    xor s (xor s a) = a ∧ xor s (xor s b) = b := by
  cases s <;> cases a <;> cases b <;> decide

-- One contact alone cannot read the other report, even keeping the shared mark.
theorem isolated (s : Bool) :
    ¬ Rec (fun p : Bool × Bool => (s, xor s p.2)) (fun p => xor s p.1) := by
  intro e
  have h := (Obelisk.recovery_iff_constant_on_fibres _ _).mp e
    (false,false) (true,false) rfl
  cases s <;> cases h

-- Either end of the third line is an equally valid starting mark.
theorem reflection : ∀ (k a b c : Bool),
    partner k (a,b,partner k (a,b,c)) = c := by decide +kernel

-- If a selector is free, the direction-free comparison passes or opposes.
theorem route : ∀ a b c : Bool, xor c (partner false (a,b,c)) =
    (if b then !a else a) := by decide +kernel

#print axioms freePair
#print axioms isolated
#print axioms identicalRoles
#print axioms reflection
#print axioms route
end Bridge

namespace Bridge
abbrev Ends := Bool × Bool
def delta (p : Ends) := xor p.1 p.2
def reverseNames (p : Ends) : Ends := (!p.1,!p.2)
def join {Z : Type} (L R : Ends → Z → Prop) (k : Bool) :=
  ∀ x y, (∃ z, L x z ∧ R y z) ↔ delta y = xor k (delta x)

-- Only the separator z is shared, with all compatible recombinations allowed.
theorem separator {Z : Type} {L R : Ends → Z → Prop} {k : Bool} (j : join L R k)
    {W : Type} (x y : W → Ends) (z : W → Z) (l : ∀ w, L (x w) (z w))
    (r : ∀ w, R (y w) (z w)) :
    Rec z (fun w => delta (x w)) ∧ Rec z (fun w => delta (y w)) := by
  constructor
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro a b e
    have h := (j (x a) (y a)).mp ⟨_,l a,r a⟩
    have g := (j (x b) (y a)).mp ⟨z b,l b,e ▸ r a⟩
    have u := h.symm.trans g
    cases k <;> simpa using u
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro a b e
    have h := (j (x a) (y a)).mp ⟨_,l a,r a⟩
    have g := (j (x a) (y b)).mp ⟨z a,l a,e.symm ▸ r b⟩
    exact h.trans g.symm

theorem realizes (k : Bool) :
    join (fun x z => delta x = z) (fun y z => delta y = xor k z) k := by
  intro x y
  exact ⟨fun ⟨_,e,f⟩ => by rw [e]; exact f,fun h => ⟨_,rfl,h⟩⟩

theorem excludesOneMark {L R : Ends → Bool → Prop} {k : Bool}
    (inv : ∀ x z, L x z → L (reverseNames x) (!z)) (j : join L R k) : False := by
  obtain ⟨a,h,_⟩ := (j (false,false) (false,k)).mpr (by cases k <;> rfl)
  obtain ⟨b,_,g⟩ := (j (false,true) (false,!k)).mpr (by cases k <;> rfl)
  have bad : ∀ x, delta x = false → L x b → False := by
    intro x e p
    have d := (j x (false,!k)).mp ⟨b,p,g⟩
    rw [e] at d
    cases k <;> cases d
  have t : a = b ∨ (!a) = b := by cases a <;> cases b <;> decide
  rcases t with e|e
  · exact bad (false,false) rfl (e ▸ h)
  · exact bad (true,true) rfl (e ▸ inv _ _ h)

theorem twoMarks (k : Bool) :
    join (fun x z => delta x = delta z) (fun y z => delta y = xor k (delta z)) k := by
  intro x y
  exact ⟨fun ⟨_,e,f⟩ => by rw [e]; exact f,fun h => ⟨x,rfl,h⟩⟩

theorem parityInvariant : ∀ x, delta (reverseNames x) = delta x := by
  simp only [Prod.forall]
  decide +kernel

#print axioms separator
#print axioms realizes
#print axioms excludesOneMark
#print axioms twoMarks
#print axioms parityInvariant
end Bridge
namespace Bridge
-- Logical minimum for a bit that is the same on all crossings.
theorem atLeastTwo {W Z : Type} {L R : Ends → Z → Prop} {k : Bool}
    (j : join L R k) (x y : W → Ends) (z : W → Z)
    (l : ∀ w, L (x w) (z w)) (r : ∀ w, R (y w) (z w))
    (a b : W) (d : delta (x a) ≠ delta (x b)) : z a ≠ z b := by
  intro e
  exact d ((Obelisk.recovery_iff_constant_on_fibres _ _).mp
    (separator j x y z l r).1 a b e)

theorem bitRepair (k : Bool) :
    Rec delta (fun p => xor k (delta p)) := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro x y h
  exact congrArg (xor k) h

-- Even without any required relation, every individually possible pair of
-- readings is jointly possible if the middle alphabet is a free binary mark.
theorem allPairs {L R : Ends → Bool → Prop}
    (inv : ∀ x z, L x z → L (reverseNames x) (!z))
    {x y : Ends} {a b : Bool} (l : L x a) (r : R y b) :
    ∃ w, delta w = delta x ∧ L w b ∧ R y b := by
  have t : a = b ∨ (!a) = b := by cases a <;> cases b <;> decide
  rcases t with e|e
  · exact ⟨x,rfl,e ▸ l,r⟩
  · exact ⟨reverseNames x,parityInvariant x,e ▸ inv _ _ l,r⟩

-- Every decoder of an invariant target on a symmetric family must be constant
-- on any pair of carrier states related by reversal of the names.
theorem noRawDecoder :
    ¬ Rec (fun x : Ends => x.1) delta := by
  intro h
  exact Bool.false_ne_true ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h
    (false,false) (false,true) rfl)

theorem fullDecoder :
    Rec (fun x : Ends => (x.1,x.2)) delta := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro x y h
  exact congrArg delta h

#print axioms atLeastTwo
#print axioms bitRepair
#print axioms allPairs
#print axioms noRawDecoder
#print axioms fullDecoder
end Bridge
