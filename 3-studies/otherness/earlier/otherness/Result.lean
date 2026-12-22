import Ten
import TenExamples

/-! Join the upper and lower arguments on a single type of fiber. -/
namespace Otherness.Nine.Ten

def inThree (s : Row × Row) := {g : Grid // Representable g ∧ record g = s}

theorem inThree_legal (g : Grid) (h : Representable g) : legal g := by
  obtain ⟨⟨x,y,z⟩,⟨a,b,c⟩,rfl⟩ := h
  exact allowed x y z a b c

theorem sharpTen :
    (∀ s, ∃ f : inThree s → Fin 10, Function.Injective f) ∧
    (∃ f : Fin 10 → inThree (const true,const true), Function.Injective f) := by
  constructor
  · intro s
    obtain ⟨code,h⟩ := atMostTen s
    refine ⟨fun g => code ⟨g.val, inThree_legal _ g.property.1, g.property.2⟩, ?_⟩
    intro a b eq
    exact Subtype.ext (congrArg (fun t : {g : Grid // legal g ∧ record g = s} => t.val) (h eq))
  · refine ⟨fun i => ⟨witness i,representable i,all_odd i⟩, ?_⟩
    intro i j e
    exact injective (congrArg Subtype.val e)

end Otherness.Nine.Ten
#print axioms Otherness.Nine.Ten.inThree_legal
#print axioms Otherness.Nine.Ten.sharpTen
