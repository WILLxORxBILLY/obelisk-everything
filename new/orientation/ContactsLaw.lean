import Transport
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry
namespace Oriented
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable {a b u v : P n}
local notation "B" => pairD D
local notation "T" => turnProfile D
local infixl:65 " +ₒ " => otherProfile
local notation "R" => rot D
variable {U : P n → P n}

-- A test, not a new rule. Every changed target x must be the SECOND
-- factor of a pair whose product is the specified operator.
def Contact (a b : P n) (U : P n → P n) :=
  ∀ x, Row D (U x) x ∨ ∃ t, Same D (R t x) (R a b) ∧ Row D (U x) (T t x)

def Small (a b : P n) :=
  ∀ x, B a x = false → B b x = false → ∀ z, B z x = false

include sym diag
theorem forced_contact (h : B a b = true) (k : Keeps D U) (c : Contact D a b U)
    (e : ¬ Same D U id) : Same D U (R a b) := by
  have ok : PositiveChange D U := by
    intro x silent
    rcases c x with w|⟨t,f,y⟩
    · exact w
    have q := must_hit D sym diag h f
    rw [y,turnProfile,ite_eq_left q,Routing.addR,pairD_self D sym diag,pairD_symm D sym x t,q] at silent
    contradiction
  obtain ⟨v,ne⟩ := Classical.not_forall.mp e
  obtain ⟨u,w,j⟩ := (c v).resolve_left ne
  have q := must_hit D sym diag h w
  have edge : Row D (U v) (u +ₒ v) := by rwa [turnProfile,ite_eq_left q,Activity.comm] at j
  have notFixed : ¬ Row D (U (u +ₒ v)) (u +ₒ v) := by
    intro i
    exact (both D sym diag q).2.1 (reflects D k (fun r => (i r).trans (edge r).symm))
  obtain ⟨t,g,s⟩ := (c (u +ₒ v)).resolve_left notFixed
  have m : Same D (R t (u +ₒ v)) (R u v) := fun x r => (g x r).trans (w x r).symm
  have tv := ((recover D sym diag q m).2.2.mp (fun _ => rfl)).1
  have im : Row D (U (u +ₒ v)) u := by
    intro r
    rw [s,congrTurn D sym tv (show Row D (u +ₒ v) (u +ₒ v) from fun _ => rfl),
        (lap D sym diag q v).1.2.1]
  have uv : Row D (U u) v := by
    intro r
    have z := linear D sym k u v r
    rw [im,Routing.addR,edge,Routing.addR] at z
    cases i : B r u <;> cases l : B r v <;> cases d : B r (U u) <;> simp [i,l,d] at z ⊢
  have eq := directed D sym diag q k ok edge ((factors D sym diag q).mpr (.inr (.inr ⟨uv,edge⟩)))
  exact fun x r => (eq x r).trans (w x r)

-- A silent spectator z and its translate b+z give a contradiction to
-- moving b, unless z is invisible to *every* probe.
theorem spectator (h : B a b = true) (c : Contact D a b U) (e : Same D U (R a b)) :
    Small D a b := by
  intro z i j r
  have hit : B a (b +ₒ z) = true := by rw [Routing.addR,h,i];rfl
  have stay : B b (b +ₒ z) = false := by rw [Routing.addR,pairD_self D sym diag,j];rfl
  rcases c (b +ₒ z) with l|⟨t,f,_⟩
  · have bad := l b
    rw [e,rot,show T b (b +ₒ z) = b +ₒ z by simp [turnProfile,stay],turnProfile,ite_eq_left hit,
       Routing.addR,stay,pairD_symm D sym b a,h] at bad
    contradiction
  · rcases (factors D sym diag h).mp f with w|w|w
    · have m := w.2 r
      rw [Routing.addR] at m
      cases x : B r b <;> cases y : B r z <;> simp [x,y] at m ⊢
    · rw [w.2,pairD_self D sym diag] at hit
      contradiction
    · rw [w.2,Routing.addR,pairD_self D sym diag,pairD_symm D sym b a,h] at stay
      contradiction

omit sym diag in
theorem by_probes (s : Small D a b) (x y : P n)
    (i : B a x = B a y) (j : B b x = B b y) : Row D x y := by
  intro z
  have l := s (x +ₒ y) (by rw [Routing.addR,i,Bool.xor_self])
    (by rw [Routing.addR,j,Bool.xor_self]) z
  rw [Routing.addR] at l
  cases u : B z x <;> cases v : B z y <;> simp [u,v] at l ⊢

theorem sharp (h : B a b = true) :
    (Keeps D U ∧ Contact D a b U) ↔
      Same D U id ∨ (Small D a b ∧ Same D U (R a b)) := by
  constructor
  · rintro ⟨k,c⟩
    by_cases e : Same D U id
    · exact .inl e
    · have y := forced_contact D sym diag h k c e
      exact .inr ⟨spectator D sym diag h c y,y⟩
  · rintro (w|⟨s,w⟩)
    · exact ⟨Selection.same_keeps D sym w (fun _ _ => rfl),fun x => .inl (w x)⟩
    refine ⟨Selection.same_keeps D sym w (keepsRot D sym diag a b),fun x => ?_⟩
    have g := (pairD_symm D sym b a).trans h
    have lift (t) (q : Same D (R t x) (R a b)) :
        ∃ t, Same D (R t x) (R a b) ∧ Row D (U x) (T t x) := by
      refine ⟨t,q,fun z => ?_⟩
      rw [w,← q,rot,show T x x = x by simp [turnProfile,pairD_self D sym diag]]
    cases i : B a x <;> cases j : B b x
    · left;simpa [rot,turnProfile,i,j] using w x
    · exact .inr (lift (a +ₒ b) ((factors D sym diag h).mpr (.inr (.inl
        ⟨fun _ => rfl,by_probes D s x a (i.trans (pairD_self D sym diag _).symm) (j.trans g.symm)⟩))))
    · exact .inr (lift a ((factors D sym diag h).mpr (.inl
        ⟨fun _ => rfl,by_probes D s x b (i.trans h.symm) (j.trans (pairD_self D sym diag _).symm)⟩)))
    · right; apply lift b
      apply (factors D sym diag h).mpr
      refine .inr (.inr ⟨fun _ => rfl,by_probes D s _ _ ?_ ?_⟩)
      · rw [Routing.addR,i,h,pairD_self D sym diag];rfl
      · rw [Routing.addR,j,g,pairD_self D sym diag];rfl
end Oriented
#print axioms Oriented.forced_contact
#print axioms Oriented.spectator
#print axioms Oriented.by_probes
#print axioms Oriented.sharp
