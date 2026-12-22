import PairProgram

/-! Compare two lifted histories. An allowed first row can be unknown
and must be preserved. The full second-row maps must work for every
such row with a single common circuit. -/
namespace Halfway
open Junction Cross
abbrev Pool := I → Prop
def oriented (U : Pool) := ∀ x, U x → ¬ U (halfTurn x)
def withReference (p : Arrow) (U : Pool) :=
  ∀ i j : I, ∃ f, Build p f ∧ ∀ x, U x → ∀ (v : PairVec) (y : I),
    f v x y = if y = i then v x j else 0

variable {F : Obj} {p : Arrow} {U : Pool}
theorem needsBoth (e : Hom F F p) (h : ∃ x, U x)
    (g : withReference p U) : odd p ∧ oriented U := by
  obtain ⟨f,c,m⟩ := g 0 0
  have test (x d : I) (a : U x) (u : U (x+d))
      (z : d = 0 ∧ (2:I) = 2 ∧ ¬ odd p ∨ d = 2 ∧ (2:I) = 2) : False := by
    have k := congrFun (congrFun (passes p e d 2 z c (fun _ _ => 1)) x) 0
    change f (shift d 2 (fun _ _ => 1)) x 0 = f (fun _ _ => 1) (x+d) 2 at k
    rw [m x a,m _ u] at k
    exact (by decide : (1 : Rat) ≠ 0) k
  constructor
  · obtain ⟨x,u⟩ := h
    apply Classical.byContradiction
    intro n
    exact test x 0 u (by simpa using u) (.inl ⟨rfl,rfl,n⟩)
  · exact fun x a b => test x 2 a b (.inr ⟨rfl,rfl⟩)

theorem chooseRow (h : oriented U) (c : Fin 2) :
    ∃ z : I, ∀ x, U x → parity x = c → z = x := by
  by_cases e : ∃ x, U x ∧ parity x = c
  · obtain ⟨z,a,b⟩ := e
    refine ⟨z,fun x u w => ?_⟩
    rcases (alternatives z x).mp (b.trans w.symm) with f|f
    · exact f.symm
    · exact (h z a (f ▸ u)).elim
  exact ⟨0,fun x u w => (e ⟨x,u,w⟩).elim⟩

def pick (z i j : I) := rel (i-z) (j-z)
theorem target (x i j y : I) (v : PairVec) :
    pick x i j v x y = if y = i then v x j else 0 := by
  have a : ∀ l m : I, l+(m-l)=m := by decide
  simp only [pick,rel,a]

theorem sufficesBoth (e : Hom F F p) (o : odd p) (h : oriented U) : withReference p U := by
  intro i j
  obtain ⟨l,a⟩ := chooseRow h 0
  obtain ⟨r,b⟩ := chooseRow h 1
  have use (z : I) (d : Fin 2) : Build p
      (fun v => screen (fun u _ => if u=d then 1 else 0) (pick z i j v)) :=
    .chain (construct e o _ _) (.mask _)
  refine ⟨_,.add (use l 0) (use r 1),?_⟩
  intro x u v y
  rcases (by decide : ∀ t : Fin 2, t=0 ∨ t=1) (parity x) with w|w
  · simp [screen,w,a x u w,target] <;> grind
  · simp [screen,w,b x u w,target] <;> grind

theorem price (e : Hom F F p) (h : ∃ x, U x) :
    withReference p U ↔ odd p ∧ oriented U :=
  ⟨needsBoth e h,fun m => sufficesBoth e m.1 m.2⟩

theorem referenceBit (U : Pool) :
    oriented U ↔ ∃ decode : Fin 2 → I, ∀ x, U x → decode (parity x) = x := by
  constructor
  · intro h
    obtain ⟨l,a⟩ := chooseRow h 0
    obtain ⟨r,b⟩ := chooseRow h 1
    refine ⟨fun t => if t=0 then l else r,fun x u => ?_⟩
    rcases (by decide : ∀ t : Fin 2, t=0 ∨ t=1) (parity x) with w|w
    · simp [w,a x u w]
    · simp [w,b x u w]
  · rintro ⟨f,h⟩ x a b
    have w : parity (halfTurn x) = parity x :=
      ((alternatives x _).mpr (.inr rfl) : parity x = parity (halfTurn x)).symm
    have z := h _ b
    rw [w,h x a] at z
    exact (changes x).1 z.symm

theorem noSelfSeed {X : Type} (Z : X → X) (source : X → I)
    (u : ∀ x, source (Z x) = halfTurn (source x)) (x : X) :
    ¬ oriented (fun i => ∃ y, source y = i) :=
  fun d => d (source x) ⟨x,rfl⟩ ⟨Z x,u x⟩
end Halfway
#print axioms Halfway.needsBoth
#print axioms Halfway.chooseRow
#print axioms Halfway.target
#print axioms Halfway.sufficesBoth
#print axioms Halfway.price
#print axioms Halfway.referenceBit
#print axioms Halfway.noSelfSeed
