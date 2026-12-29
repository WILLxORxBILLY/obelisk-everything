import Recover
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

include sym diag
-- First classify global updates extending a single witnessed positive edge.
-- No requirement to act on the original plane alone is assumed.
theorem forward (h : B a b = true) (k : Keeps D U) (ok : PositiveChange D U)
    (edge : Row D (U b) (a +ₒ b)) :
    Same D U (T a) ∨
      (B a (U a) = true ∧ B b (U a) = false ∧ Same D U (R a (U a))) := by
  have eb : B b (U b) = true := by
    rw [edge,Routing.addR,pairD_symm D sym b a,h,pairD_self D sym diag];rfl
  cases g : B a (U a) with
  | false =>
    exact .inl (Extension.one_event D sym diag k ok h (ok _ g) (by rwa [Activity.comm b a]))
  | true =>
    have l : B b (U a) = false := by
      have r := k b a
      rw [side D sym edge,Routing.add,g,pairD_symm D sym b a,h] at r
      cases x : B b (U a) <;> simp [x] at r ⊢
    have z : Row D (delta U b) a := by
      intro r
      rw [delta,Routing.addR,edge,Routing.addR]
      cases B r a <;> cases B r b <;> rfl
    have q : B (delta U b) (delta U a) = true := by
      rw [side D sym z,delta,Routing.addR,pairD_self D sym diag,g];rfl
    have j : B (delta U a) b = true := by
      rw [delta,Routing.add,h,pairD_symm D sym (U a) b,l];rfl
    have w := Classification.ordered D sym diag k ok eb g q j
    have f : T a (U a) = delta U a := by rw [turnProfile,ite_eq_left g,delta,Activity.comm]
    refine .inr ⟨rfl,l,fun x r => ?_⟩
    rw [w,rot,cross D sym diag a (U a),f]
    exact congrTurn D sym (fun _ => rfl) (congrTurn D sym z (fun _ => rfl)) r

theorem extension_iff (h : B a b = true) :
    (Keeps D U ∧ PositiveChange D U ∧ Row D (U b) (a +ₒ b)) ↔
    Same D U (T a) ∨
    ∃ z, B a z = false ∧ B b z = false ∧ Same D U (R a (b +ₒ z)) := by
  have r := (pairD_symm D sym b a).trans h
  constructor
  · rintro ⟨k,ok,e⟩
    rcases forward D sym diag h k ok e with w|⟨g,l,w⟩
    · exact .inl w
    · exact .inr ⟨b +ₒ U a,by rw [Routing.addR,h,g];rfl,
        by rw [Routing.addR,l,pairD_self D sym diag];rfl,by rw [Activity.cancel];exact w⟩
  · rintro (w|⟨z,i,j,w⟩)
    · refine ⟨Selection.same_keeps D sym w (Turns.invariant D sym diag a),?_,?_⟩
      · intro x g t
        rw [w,turnProfile]
        split
        · rename_i y
          rw [w,turnProfile,ite_eq_left y,Routing.addR,pairD_self D sym diag,
            pairD_symm D sym x a,y] at g
          contradiction
        · rfl
      · simpa only [turnProfile,ite_eq_left h,Activity.comm b a] using w b
    · have c : B (b +ₒ z) a = true := by rw [Routing.add,r,pairD_symm D sym z a,i];rfl
      have d : B (b +ₒ z) b = false := by
        rw [Routing.add,pairD_self D sym diag,pairD_symm D sym z b,j];rfl
      refine ⟨Selection.same_keeps D sym w (keepsRot D sym diag _ _),?_,?_⟩
      · intro x g
        obtain ⟨_,_,_,hit,fix⟩ := Consequences.plane D sym diag _ _ c
        rw [w] at g
        change B x (T a (T (b +ₒ z) x)) = false at g
        rw [hit,Bool.or_eq_false_iff] at g
        exact fun t => (w x t).trans (congrArg (B t) (fix x g.1 g.2))
      · simpa [rot,turnProfile,d,h,Activity.comm b a] using w b

theorem conjugate (k : Keeps D U) (a b : P n) :
    Same D (R (U a) (U b)) (R a b) ↔
    ∀ x, Row D (U (R a b x)) (R a b (U x)) := by
  have slide (t x) : Row D (U (T t x)) (T (U t) (U x)) := by
    simp only [turnProfile,k t x]
    split
    · exact linear D sym k x t
    · intro;rfl
  have twice (x) : Row D (U (R a b x)) (R (U a) (U b) (U x)) :=
    fun t => (slide a (T b x) t).trans (congrTurn D sym (fun _ => rfl) (slide b x) t)
  constructor
  · exact fun e x t => (twice x t).trans (e _ t)
  · intro e y t
    obtain ⟨x,l⟩ := onto D k y
    exact (respects D sym (keepsRot D sym diag _ _) l t).trans
      ((twice x t).symm.trans ((e x t).trans (respects D sym (keepsRot D sym diag _ _) l t).symm))

-- One directed edge forces the whole map if the ordered operator is transported.
theorem directed (h : B a b = true) (k : Keeps D U) (ok : PositiveChange D U)
    (edge : Row D (U b) (a +ₒ b)) (op : Same D (R (U a) (U b)) (R a b)) :
    Same D U (R a b) := by
  have ua := ((recover D sym diag h op).2.2.mp edge).1
  rcases forward D sym diag h k ok edge with w|⟨_,_,w⟩
  · have x : Row D (U a) a := by simpa [turnProfile,pairD_self D sym diag] using w a
    exact False.elim (apart D sym diag h (fun t => (x t).symm.trans (ua t)))
  · exact fun y t => (w y t).trans (congrPair D sym (u:=a) (v:=U a) (a:=a) (b:=b)
      ⟨fun _ => rfl,ua⟩ y t)

theorem transport_cases (h : B a b = true) (k : Keeps D U) (ok : PositiveChange D U)
    (op : Same D (R (U a) (U b)) (R a b)) :
    slots D (U a) (U b) a b ∨ Same D U (R b a) ∨ Same D U (R a b) := by
  rcases (factors D sym diag h).mp op with e|e|e
  · exact .inl e
  · have op' : Same D (R (U b) (U a)) (R b a) := by
      apply (factors D sym diag ((pairD_symm D sym _ _).trans h)).mpr
      rw [Activity.comm b a]
      exact .inr (.inr ⟨e.2,e.1⟩)
    exact .inr (.inl (directed D sym diag ((pairD_symm D sym _ _).trans h)
      k ok (by rw [Activity.comm b a];exact e.1) op'))
  · exact .inr (.inr (directed D sym diag h k ok e.2 op))
end Oriented
#print axioms Oriented.forward
#print axioms Oriented.extension_iff
#print axioms Oriented.conjugate
#print axioms Oriented.directed
#print axioms Oriented.transport_cases
