import MediationResult

/-! Smallest site refinement retaining an arbitrary old transition.
One extra site per fixed point. The lower bound is an injection over
the old set of sites, with no equivariance required of that injection. -/
namespace Med
open Cross Cross.Phases Junction Lean.Grind
variable {X Y : Type} (T : X → X)
abbrev Split := Sum X {x // T x = x}
def down : Split T → X
  | .inl x => x
  | .inr x => x.val

open Classical in
noncomputable def lift : Split T → Split T
  | .inl x => if h : T x = x then .inr ⟨x,h⟩ else .inl (T x)
  | .inr x => .inl x.val

theorem onto (x : X) : ∃ y, down T y = x := ⟨.inl x,rfl⟩

theorem projects (x : Split T) : down T (lift T x) = T (down T x) := by
  cases x with
  | inl x => by_cases h : T x = x <;> simp [lift,down,h]
  | inr x => exact x.property.symm

theorem liftFourth (a : Fourth T) : Fourth (lift T) := by
  have k : ∀ x, T (T x) = T x → T x = x := by
    intro x h
    have d := a x
    rw [h,h,h] at d
    exact d
  have b (x : X) (z : T x = x) : lift T (lift T (.inl x)) = .inl x := by
    simp [lift,z]
  intro y
  cases y with
  | inr x =>
    change lift T (lift T (lift T (.inl x.val))) = _
    rw [b _ x.property]
    simp [lift,x.property]
  | inl x =>
    by_cases q : T x = x
    · rw [b x q,b x q]
    · have r := mt (k x) q
      have s := mt (k (T x)) r
      have t := mt (k (T (T x))) s
      have move (u : X) (d : T u ≠ u) : lift T (.inl u) = .inl (T u) := by simp [lift,d]
      rw [move _ q,move _ r,move _ s,move _ t,a]

theorem lifted (a : Fourth T) : Marks (lift T) := by
  rw [mark_iff _ (liftFourth T a)]
  intro y h
  have k := projects T y
  rw [h] at k
  cases y with
  | inl x =>
    change x = T x at k
    simp [lift,k.symm] at h
  | inr x => contradiction

theorem lower (U : Y → Y) (p : Y → X)
    (o : ∀ x, ∃ y, p y = x) (k : ∀ y, p (U y) = T (p y)) (m : Marks U) :
    ∃ e : Split T → Y, (∀ x, p (e x) = down T x) ∧ ∀ x y, e x = e y → x = y := by
  let j := fun x => Classical.choose (o x)
  have h (x) : p (j x) = x := Classical.choose_spec (o x)
  let e : Split T → Y := Sum.elim j (fun x => U (j x.val))
  have eq (x) : p (e x) = down T x := by
    cases x with
    | inl x => exact h x
    | inr x => exact (k _).trans ((congrArg T (h _)).trans x.property)
  refine ⟨e,eq,?_⟩
  intro a b g
  have f := (eq a).symm.trans ((congrArg p g).trans (eq b))
  cases a <;> cases b <;> simp only [down,e,Sum.elim_inl,Sum.elim_inr] at f g
  · exact congrArg Sum.inl f
  · rw [f] at g
    exact (noSection m _ g.symm).elim
  · rw [← f] at g
    exact (noSection m _ g).elim
  · exact congrArg Sum.inr (Subtype.ext f)

variable {M : Type} [IntModule M] (S : Scale M) {t : Fin 2} (B : Box t) (s r : Bool)

theorem pullback (a : Allowed S B s r T) : Allowed S B s r (lift T) := by
  obtain ⟨F,h,k⟩ := a
  exact ⟨fun y => F (down T y),fun y => h _,fun y =>
    (congrArg F (projects T y)).trans (k _)⟩

theorem quotient (a : Fourth T) :
    Allowed S B s r (lift T) ∧
    (Allowed S B s r T ↔ t = 0 ∨ Marks T) ∧
    ((∃ j : X → Split T, (∀ x, down T (j x) = x) ∧
       ∀ x, lift T (j x) = j (T x)) ↔ Marks T) := by
  refine ⟨allowedByMark S B s r _ (lifted T a),
    (support S B s r T a).trans (by rw [mark_iff T a]),?_⟩
  constructor
  · rintro ⟨j,_,k⟩
    exact subobject (lifted T a) j (fun x => (k x).symm)
  · intro m
    exact ⟨Sum.inl,fun _ => rfl,fun x => by simp [lift,noSection m x]⟩
end Med
#print axioms Med.onto
#print axioms Med.projects
#print axioms Med.liftFourth
#print axioms Med.lifted
#print axioms Med.lower
#print axioms Med.pullback
#print axioms Med.quotient
