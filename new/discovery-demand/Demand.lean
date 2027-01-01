import Chain
open ObeliskChain
namespace Demand
variable {S I : Type} (step : S → I → S)
def run (s : S) : List I → S
  | [] => s
  | i :: w => run (step s i) w

theorem observe {O : Type} (out : S → O) (x : S) (w : List I) :
    future step out x w = out (run step x w) := by
  induction w generalizing x with
  | nil => rfl
  | cons i w ih => exact ih (step x i)

inductive Path (x y : S) : S → S → Prop where
  | edge (w : List I) : Path x y (run step x w) (run step y w)
  | refl (s : S) : Path x y s s
  | rev {u v} : Path x y u v → Path x y v u
  | link {u v t} : Path x y u v → Path x y v t → Path x y u t

theorem collapse {O : Type} (out : S → O) (x y : S) :
    future step out x = future step out y ↔
    ∀ u v, Path step x y u v → out u = out v := by
  constructor
  · intro h u v p
    induction p with
    | edge w => simpa only [observe] using congrFun h w
    | refl => rfl
    | rev _ ih => exact ih.symm
    | link _ _ e f => exact e.trans f
  · intro h
    funext w
    rw [observe,observe]
    exact h _ _ (.edge w)

def Varies {O : Type} (o : S → O) := ∃ a b, o a ≠ o b

theorem force_pair (x y : S) :
    (∀ out : S → Bool, Varies out → future step out x ≠ future step out y) ↔
    ∀ a b, Path step x y a b := by
  classical
  constructor
  · intro h a b
    let f := fun z => decide (Path step x y a z)
    apply Classical.byContradiction
    intro bad
    apply h f ⟨a,b,by simp [f,bad,Path.refl]⟩
    apply (collapse step f x y).mpr
    intro u v e
    have k : Path step x y a u ↔ Path step x y a v :=
      ⟨fun p => .link p e,fun p => .link p (.rev e)⟩
    simp [f,k]
  · rintro h out ⟨a,b,ne⟩ eq
    exact ne ((collapse step out x y).mp eq a b (h a b))

theorem full_memory {O R : Type} (out : S → O) (rec : S → R)
    (connected : ∀ x y, x ≠ y → ∀ a b, Path step x y a b)
    (nonflat : Varies out)
    (readable : ∀ x y, rec x = rec y → out x = out y)
    (stable : ∀ x y i, rec x = rec y → rec (step x i) = rec (step y i)) :
    ∀ x y, rec x = rec y → x = y := by
  intro x y eq
  apply Classical.byContradiction
  intro ne
  obtain ⟨a,b,diff⟩ := nonflat
  have hf := sufficient_record_refines_future step out rec readable stable x y eq
  exact diff ((collapse step out x y).mp hf a b (connected x y ne a b))
end Demand
#print axioms Demand.collapse
#print axioms Demand.force_pair
#print axioms Demand.full_memory
