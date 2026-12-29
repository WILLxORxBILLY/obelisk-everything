import Extension
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry
namespace Selection
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable {U : P n → P n} {a b : P n} {M : P n → Prop}
local notation "B" => pairD D
local infixl:65 " +ₒ " => otherProfile
local notation "T" => turnProfile D

-- A feasibility question about the existing total update. Staying is
-- equality of rows, never a new action in the language.
def Offered (M : P n → Prop) (a : P n) := ∃ c, M c ∧ Row D c a
def Possible (M : P n → Prop) (U : P n → P n) :=
  ∀ x, Row D (U x) x ∨ ∃ c, M c ∧ B c x = true ∧ Row D (U x) (T c x)

include sym diag
theorem active_step (x y a : P n) :
    (B a x = true ∧ Row D y (T a x)) ↔
    (B x y = true ∧ Row D a (x +ₒ y)) := by
  constructor
  · rintro ⟨e,h⟩
    rw [turnProfile,ite_eq_left e] at h
    refine ⟨by rw [h,Routing.addR,pairD_self D sym diag,pairD_symm D sym x a,e];rfl,?_⟩
    intro r
    rw [Routing.addR,h,Routing.addR]
    cases B r x <;> cases B r a <;> rfl
  · rintro ⟨e,h⟩
    have k : B a x = true := by
      rw [side D sym h,Routing.add,pairD_self D sym diag,pairD_symm D sym y x,e];rfl
    refine ⟨k,fun r => ?_⟩
    rw [turnProfile,ite_eq_left k,Routing.addR,h,Routing.addR]
    cases B r x <;> cases B r y <;> rfl

theorem possible_iff :
    Possible D M U ↔ PositiveChange D U ∧
      ∀ z, B z (U z) = true → Offered D M (delta U z) := by
  constructor
  · intro h
    constructor
    · intro z q
      rcases h z with same|⟨a,_,e,l⟩
      · exact same
      · have := ((active_step D sym diag _ _ _).mp ⟨e,l⟩).1
        exact Bool.noConfusion (q.symm.trans this)
    · intro z q
      rcases h z with same|⟨a,i,e,l⟩
      · rw [same,pairD_self D sym diag] at q; contradiction
      · exact ⟨a,i,((active_step D sym diag _ _ _).mp ⟨e,l⟩).2⟩
  · rintro ⟨h,k⟩ z
    cases q : B z (U z) with
    | false => exact .inl (h z q)
    | true =>
      obtain ⟨a,i,e⟩ := k z q
      exact .inr ⟨a,i,(active_step D sym diag _ _ _).mpr ⟨q,e⟩⟩

-- The menu needs each displacement of a changed target.
theorem need (can : Possible D M U) {x c} (hit : B c x = true)
    (step : Row D (U x) (x +ₒ c)) : Offered D M c := by
  have e : B x (U x) = true := by
    rw [step,Routing.addR,pairD_self D sym diag,pairD_symm D sym x c,hit];rfl
  obtain ⟨r,m,d⟩ := (possible_iff D sym diag |>.mp can).2 x e
  refine ⟨r,m,fun z => ?_⟩
  rw [d,delta,Routing.addR,step,Routing.addR]
  cases B z x <;> cases B z c <;> rfl

omit diag in
theorem use_direction {x c} (ready : Offered D M c) (hit : B c x = true)
    (step : Row D (U x) (x +ₒ c)) :
    ∃ r, M r ∧ B r x = true ∧ Row D (U x) (T r x) := by
  obtain ⟨r,m,e⟩ := ready
  have q := (side D sym e x).trans hit
  refine ⟨r,m,q,fun z => ?_⟩
  rw [step,turnProfile,ite_eq_left q,Routing.addR,Routing.addR,e]

theorem plane_iff (q : B a b = true) (w : Same D U (fun z => T b (T a z))) :
    Possible D M U ↔ Offered D M a ∧ Offered D M b ∧ Offered D M (a +ₒ b) := by
  have rev := (pairD_symm D sym b a).trans q
  have l : B a (a +ₒ b) = true := by rw [Routing.addR,pairD_self D sym diag,q];rfl
  have j : B b (a +ₒ b) = true := by rw [Routing.addR,pairD_self D sym diag,rev];rfl
  have f (x : P n) : Row D (U x) (T b (T a x)) := w x
  constructor
  · intro can
    refine ⟨need D sym diag can l ?_,need D sym diag can rev ?_,
      need D sym diag can (x:=b) (by rw [Routing.add,q,pairD_self D sym diag];rfl) ?_⟩
    · have h := f (a +ₒ b)
      simpa only [turnProfile,l,↓reduceIte,Routing.addR,j,rev,Bool.xor_self,
        Bool.false_eq_true] using h
    · simpa [turnProfile,pairD_self D sym diag,rev] using f a
    · have e : (b +ₒ a) +ₒ b = b +ₒ (a +ₒ b) := by
        funext i; exact Bool.xor_assoc _ _ _
      simpa only [turnProfile,q,↓reduceIte,Routing.addR,pairD_self D sym diag,rev,
        Bool.false_xor,e] using f b
  · rintro ⟨sa,sb,sc⟩ x
    have h := f x
    cases i : B a x <;> cases m : B b x
    · left; simpa [turnProfile,i,m] using h
    · right; apply use_direction D sym sb m
      simpa [turnProfile,i,m] using h
    · right; apply use_direction D sym sc (by rw [Routing.add,i,m];rfl)
      have e : (x +ₒ a) +ₒ b = x +ₒ (a +ₒ b) := by
        funext r; exact Bool.xor_assoc _ _ _
      simpa only [turnProfile,i,↓reduceIte,Routing.addR,m,rev,Bool.false_xor,e] using h
    · right; apply use_direction D sym sa i
      simpa only [turnProfile,i,↓reduceIte,Routing.addR,m,rev,Bool.xor_self,
        Bool.false_eq_true] using h

omit diag in
theorem same_keeps {V} (e : Same D U V) (v : Keeps D V) : Keeps D U := by
  intro x y
  rw [side D sym (e x),e y,v]

theorem menu :
    (Keeps D U ∧ Possible D M U) ↔
      Same D U id ∨
      (∃ a, Activity.Active D a ∧ Offered D M a ∧ Same D U (T a)) ∨
      ∃ a b, B a b = true ∧ Offered D M a ∧ Offered D M b ∧ Offered D M (a +ₒ b) ∧
        Same D U (fun x => T b (T a x)) := by
  constructor
  · rintro ⟨k,c⟩
    rcases Classification.classify D sym diag k ((possible_iff D sym diag).mp c).1 with
      i|⟨a,v,g⟩|⟨a,b,q,w⟩
    · exact .inl i
    · refine .inr (.inl ⟨a,v,?_,g⟩)
      obtain ⟨x,e⟩ := v
      apply need D sym diag c e
      simpa [turnProfile,e] using g x
    · obtain ⟨r,s,t⟩ := (plane_iff D sym diag q w).mp c
      exact .inr (.inr ⟨a,b,q,r,s,t,w⟩)
  · rintro (i|⟨a,_,m,g⟩|⟨a,b,q,r,s,t,w⟩)
    · exact ⟨same_keeps D sym i (fun _ _ => rfl),fun x => .inl (i x)⟩
    · refine ⟨same_keeps D sym g (Turns.invariant D sym diag a),fun x => ?_⟩
      cases e : B a x with
      | false => left;simpa [turnProfile,e] using g x
      | true =>
        right;apply use_direction D sym m e
        simpa [turnProfile,e] using g x
    · refine ⟨same_keeps D sym w ?_,(plane_iff D sym diag q w).mpr ⟨r,s,t⟩⟩
      intro x y
      rw [Turns.invariant D sym diag,Turns.invariant D sym diag]

end Selection
#print axioms Selection.active_step
#print axioms Selection.possible_iff
#print axioms Selection.need
#print axioms Selection.use_direction
#print axioms Selection.plane_iff
#print axioms Selection.same_keeps
#print axioms Selection.menu
