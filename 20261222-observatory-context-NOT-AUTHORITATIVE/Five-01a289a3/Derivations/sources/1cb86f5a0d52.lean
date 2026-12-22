import MediationTrace

/-! Arbitrary sets of sites with the outside C4 action. A scalar face
at each site must transform with the homogeneous origin. The support
may have any number of orbits. -/
namespace Med
open Cross Cross.Phases Junction Lean.Grind
variable {M : Type} [IntModule M] (S : Scale M) {t : Fin 2} (B : Box t) (s r : Bool)
variable {X : Type} (T : X → X)

def Fourth := ∀ x, T (T (T (T x))) = x
def Marks := ∃ m : X → Bool, ∀ x, m (T x) = !m x
def Allowed := ∃ F : X → Tri M, (∀ x, Compatible S B s r (F x)) ∧
    ∀ x, F (T x) = shift (F x)

theorem mark_iff (h : Fourth T) : Marks T ↔ ∀ x, T x ≠ x := by
  constructor
  · rintro ⟨m,k⟩ x e
    have i := k x
    rw [e] at i
    cases q : m x <;> simp [q] at i
  · intro no
    classical
    let orb := fun x y => y = x ∨ y = T x ∨ y = T (T x) ∨ y = T (T (T x))
    have inhabited (x) : ∃ y, orb x y := ⟨x,Or.inl rfl⟩
    let pick := fun (p : X → Prop) (a : ∃ y, p y) => Classical.choose a
    let root := fun x => pick (orb x) (inhabited x)
    have same (x) : root (T x) = root x := by
      have i : orb (T x) = orb x := by
        funext y
        apply propext
        unfold orb
        simp only [h x]
        grind
      simp only [root,i]
    refine ⟨fun x => decide (root x = x ∨ root x = T (T x)),?_⟩
    intro x
    have z : orb x (root x) := Classical.choose_spec (inhabited x)
    have i := no x
    have j := no (T x)
    have k := no (T (T x))
    have l := no (T (T (T x)))
    rw [h] at l
    unfold orb at z
    simp only [same]
    grind

omit [IntModule M] in
theorem flip2 (F : Tri M) (h : ∀ a b c, F (halfTurn a) (halfTurn b) (halfTurn c) = F a b c) :
    shift (shift F) = F := by
  funext a b c
  have k : ∀ x, turn (turn x) = halfTurn x := by decide
  simp only [shift,k,h]

theorem allowedByMark (m : Marks T) : Allowed S B s r T := by
  obtain ⟨u,h⟩ := m
  let F := cast S (route B s r)
  have a : Compatible S B s r F := fun _ _ _ _ => rfl
  have b := shiftOK S B s r a
  have v : shift (shift F) = F := flip2 F (by
    intro x y z
    simp only [F,cast,fixedHalf B s r x y z])
  refine ⟨fun x => if u x then shift F else F,?_,?_⟩
  · intro x
    dsimp only
    split
    · exact b
    · exact a
  · intro x
    simp only [h x]
    cases u x <;> simp [v]

theorem zeroAll (z : t = 0) : Allowed S B s r T := by
  obtain ⟨D,p,h⟩ := (forget_iff B s r).mpr z
  let F := cast S (onSteps D)
  refine ⟨fun _ => F,?_,?_⟩
  · intro x a b c d
    have i := h.1 a b c
    have j := h.1 b c d
    have k := h.1 a c d
    have l := h.1 a b d
    unfold F
    rw [castDelta,castDelta]
    apply eqMap
    unfold Cross.Zero df
    omega
  · intro x
    funext a b c
    have k : ∀ i j, turn i - turn j = i-j := by decide
    simp only [F,shift,cast,onSteps,k]

theorem support (h : Fourth T) :
    Allowed S B s r T ↔ t = 0 ∨ ∀ x, T x ≠ x := by
  constructor
  · rintro ⟨F,a,k⟩
    by_cases v : t = 0
    · exact Or.inl v
    right
    intro x e
    have i := forced S B s r (a x)
    rw [← k,e] at i
    exact (detected S).mpr (by omega : t = 1) (by grind)
  · rintro (z|m)
    · exact zeroAll S B s r T z
    · exact allowedByMark S B s r T ((mark_iff T h).mpr m)

theorem twoSite : Allowed S B s r (!·) :=
  allowedByMark S B s r _ ⟨id,fun _ => rfl⟩

theorem singleton : Allowed S B s r (id : Unit → Unit) ↔ t = 0 := by
  rw [support S B s r _ (fun _ => rfl)]
  simp

theorem universalMark :
    (∀ (Y : Type) (u : Y → Y), Fourth u → Allowed S B s r u → Marks u) ↔ t = 1 := by
  constructor
  · intro k
    by_cases z : t = 0
    · have a := k Unit id (fun _ => rfl) ((singleton S B s r).mpr z)
      exact ((mark_iff _ (fun _ => rfl)).mp a () rfl).elim
    · omega
  · intro k Y u h a
    rw [mark_iff _ h]
    exact ((support S B s r u h).mp a).resolve_left (by omega)
end Med
#print axioms Med.mark_iff
#print axioms Med.flip2
#print axioms Med.allowedByMark
#print axioms Med.zeroAll
#print axioms Med.support
#print axioms Med.twoSite
#print axioms Med.singleton
#print axioms Med.universalMark
