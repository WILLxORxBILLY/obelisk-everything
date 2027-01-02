import OrbitBlocks

/-! Determine possible blocks from the route alone, before choosing
an output face. The four matrix units going around an identified orbit
would telescope to a unit, even if none of their individual lines were
invariant under the central return. -/
namespace Resolve
open Cross Cross.Phases Junction Med
variable {X : Type} {R : Obj} {d : K4 → K4 → Arrow}

theorem around {f : K4 → X} (a : Algebra R f d) (k : ∀ i, f i = f 0) :
    d 0 1 0 1 + d 0 1 1 2 + d 0 1 2 3 + d 0 1 3 0 = 0 := by
  have e (i j) := (k i).trans (k j).symm
  have b := congrFun (congrFun (a.add 0 1 2 (e _ _) (e _ _)) 0) 1
  have c := congrFun (congrFun (a.add 0 2 3 (e _ _) (e _ _)) 0) 1
  have g := congrFun (congrFun (a.add 0 3 0 (e _ _) (e _ _)) 0) 1
  have h : d 1 2 = rotL (d 0 1) := a.move 0 1
  have i : d 2 3 = rotL (d 1 2) := a.move 1 2
  have j : d 3 0 = rotL (d 2 3) := a.move 2 3
  rw [i,h] at c
  rw [j,i,h,a.unit] at g
  rw [h] at b
  change d 0 1 0 1 + d 0 1 1 2 = d 0 2 0 1 at b
  change d 0 2 0 1 + d 0 1 2 3 = d 0 3 0 1 at c
  change d 0 3 0 1 + d 0 1 3 0 = 0 at g
  omega

variable {t : Fin 2} (B : Box t) (s r : Bool)

theorem singleBlock {f : K4 → X} (a : Algebra (route B s r) f d) (k : ∀ i, f i = f 0) :
    t = 0 := by
  have eq : ArrowLaw (route B s r) (rotF (route B s r)) (d 0 1) :=
    a.entry 0 1 (k 1).symm
  obtain ⟨p,e⟩ := (square B s r).1
  let S := clock16
  have q : law S (route B s r) (fun i j => S.f (d 0 1 i j)) := by
    intro i j u
    have v := S.turns _ (eq i j u)
    simp only [Phases.sub,S.add,rotF,pull] at v
    dsimp only
    grind
  have w := fourSum S (fixedHalf B s r) e q
  have z := congrArg S.f (around a k)
  simp only [S.add] at z
  rw [(square B s r).2 p e,z,S.turns 0 rfl] at w
  by_cases m : t = 1
  · exact ((detected S).mpr m w.symm).elim
  · omega

variable (T : X → X) (x : X)
theorem fixed (k : T x = x) (i : K4) : act T x i = x := by
  simp [act,k]

theorem orbitBit (a : Fourth T) (k : T x ≠ x) {i j : K4}
    (w : act T x i = act T x j) : bit i = bit j := by
  have b : T (T x) ≠ T x := by
    intro q
    have z := a x
    rw [q,q,q] at z
    exact k z
  have c : T (T (T x)) ≠ x := by
    intro q
    have z := a x
    rw [q] at z
    exact k z
  have e : T (T (T x)) ≠ T (T x) := by
    intro q
    have z := a x
    rw [q,q] at z
    rw [z] at q
    exact k q
  have all : ∀ u : K4, u = 0 ∨ u = 1 ∨ u = 2 ∨ u = 3 := by decide
  rcases all i with u|u|u|u <;> rcases all j with v|v|v|v <;>
    subst i <;> subst j <;> first | rfl | (simp [act] at w; grind)

theorem movingBlock (a : Fourth T) (k : T x ≠ x) :
    Algebra R (act T x) (fun _ _ => nil) := by
  refine ⟨?_,fun _ _ => rfl, fun _ => rfl,fun _ _ _ _ _ => rfl,turnEquiv T x a,bitNext⟩
  intro i j h
  unfold row
  rw [orbitBit T x a k h]
  exact (Cross.unit _).1

/-- Which support relations on the *input* support a separable algebra
of matrix units with strict scalar composition? -/
theorem classify (a : Fourth T) :
    ((∃ d, Algebra (route B s r) (act T x) d) ∧ Separable (act T x)) ↔
    t = 0 ∨ T x ≠ x := by
  constructor
  · rintro ⟨⟨u,h⟩,_⟩
    by_cases k : T x = x
    · exact Or.inl (singleBlock B s r h (fun i => (fixed T x k i).trans (fixed T x k 0).symm))
    · exact Or.inr k
  · intro v
    refine ⟨?_,separable T x a⟩
    by_cases k : T x = x
    · obtain ⟨p,_,_,h,_⟩ := (build B s r).mpr (v.resolve_right (fun ne => ne k))
      let F := fun _ : X => folded (route B s r) p
      have l : Realized B s T F := ⟨fun _ => h.1 (),fun _ => h.2 ()⟩
      exact ⟨_,(allOrbits T x B s r a F l).units⟩
    · exact ⟨_,movingBlock T x a k⟩

end Resolve
#print axioms Resolve.around
#print axioms Resolve.singleBlock
#print axioms Resolve.fixed
#print axioms Resolve.orbitBit
#print axioms Resolve.movingBlock
#print axioms Resolve.classify
