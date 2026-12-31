import Reverse

/-! Exact finite interval code for any nonempty full-state fibre.
A fixed representative can be found from the terminal table by finite search. -/
namespace PF
set_option autoImplicit false
set_option maxRecDepth 8000

abbrev Slot (g : Block) := Fin ((width g).toNat + 1)
def offset (g : Block) (i : Slot g) : Int := (i.val : Int) - lo g

theorem legal (g : Block) (s : 0 ≤ width g) (i : Slot g) : allowed g (offset g i) := by
  have e := i.isLt
  unfold allowed offset
  unfold width at s e
  omega

theorem locate (g : Block) (a : Int) (s : allowed g a) : ∃ i : Slot g, offset g i = a := by
  unfold allowed at s
  refine ⟨⟨(a + lo g).toNat, ?_⟩, ?_⟩
  · unfold width
    omega
  · simp only [offset]
    omega

theorem noAlias (g : Block) (i j : Slot g) (h : offset g i = offset g j) : i = j := by
  unfold offset at h
  apply Fin.ext
  omega

abbrev Code (x : Table) := Slot (ga x) × Slot (gb x) × Slot (gc x)

def recover (x : Table) (p : Code x) : Table :=
  plus x (kernel (offset (ga x) p.1) (offset (gb x) p.2.1) (offset (gc x) p.2.2))

theorem total (x : Table) (h : nonnegative x) (p : Code x) :
    finalTable (recover x p) = finalTable x ∧ nonnegative (recover x p) := by
  obtain ⟨a,b,c⟩ := sizes x h
  exact (fibre _ _).mpr ⟨_,_,_,rfl,legal _ a p.1,legal _ b p.2.1,legal _ c p.2.2⟩

theorem onto (x y : Table) (h : finalTable y = finalTable x ∧ nonnegative y) :
    ∃ p : Code x, recover x p = y := by
  obtain ⟨a,b,c,k,u,v,w⟩ := (fibre _ _).mp h
  obtain ⟨i,e⟩ := locate _ _ u
  obtain ⟨j,f⟩ := locate _ _ v
  obtain ⟨l,g⟩ := locate _ _ w
  refine ⟨(i,j,l), ?_⟩
  simp only [recover,e,f,g,k]

theorem oneToOne (x : Table) (p q : Code x) (h : recover x p = recover x q) : p = q := by
  obtain ⟨a,b,c⟩ := unique x _ _ _ _ _ _ h
  exact Prod.ext (noAlias _ _ _ a) (Prod.ext (noAlias _ _ _ b) (noAlias _ _ _ c))

theorem sameMass (x y : Table) (h : finalTable y = finalTable x) : mass y = mass x := by
  have s := congrArg mass ((same y x).mp h)
  rw [conservation,conservation] at s
  omega

#print axioms total
#print axioms onto
#print axioms oneToOne
#print axioms sameMass
end PF
