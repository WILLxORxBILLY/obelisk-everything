import HistoryControls

/-! What the machine really forces without extra hypotheses. Reuse
lets stored records act by conjugation on one another. All words, even
the one specifying the conjugator, can be forgotten. This action changes
an ordered history but preserves all comparisons inside each reading. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React
open Joint Return Privilege Auxiliary Circuit
variable {m : Machine} {x y z : X} {d u v : Path} {i j k : Key}
set_option maxHeartbeats 6000000
open Circuit.Routes
variable {c : Kit} {t : Bool} {s : Send} {A : Dec}
set_option synthInstance.maxSize 4096

theorem comp (r : Reuse m x) (a b p q : Path)
    (e : act m a x = act m p x) (f : act m b x = act m q x) :
    act m (a ++ b) x = act m (p ++ q) x :=
  (fibres _ _).mp r (a,b) (p,q) (Prod.ext e f)

theorem inverse (r : Reuse m x) (w : Path) :
    ∃ q, (∀ y, act m q (act m w y) = y) ∧ ∀ y, act m w (act m q y) = y := by
  obtain ⟨q,e⟩ := onto r (act m w x) x
  have left (y : X) : act m q (act m w y) = y := by
    have h := unif r (q ++ w) [] x (by rw [at_append]; exact e) y
    rw [at_append] at h
    exact h
  refine ⟨q,left,fun y => ?_⟩
  obtain ⟨s,rfl⟩ := wordOn m w y
  rw [left]

def Inner (m : Machine) (x : X) (f : X → Move) :=
  ∀ u v, ∀ q : Path, act m (q ++ u) x = x →
    f (act m u x) (act m v x) = act m (u ++ v ++ q) x

theorem inner_exists (r : Reuse m x) : ∃ f, Inner m x f := by
  let rep := fun y => Classical.choose (onto r x y)
  have hit (y) : act m (rep y) x = y := Classical.choose_spec (onto r x y)
  let undo := fun y => Classical.choose (inverse r (rep y))
  have both (y) := Classical.choose_spec (inverse r (rep y))
  refine ⟨fun y z => act m (rep y ++ rep z ++ undo y) x,fun u v q e => ?_⟩
  apply comp r _ _ _ _ (comp r _ _ _ _ (hit _) (hit _))
  let y := act m u x
  have back : act m q y = x := (at_append m x q u).symm.trans e
  have l : act m (undo y) y = x := by
    exact (congrArg (act m (undo y)) (hit y).symm).trans ((both y).1 x)
  exact unif r _ _ y (l.trans back.symm) x

theorem inner_changes (r : Reuse m x) (h : Swap m i j d) {f : X → Move} (p : Inner m x f) :
    f (step m i x) (act m [j,i] x) = act m [i,j] x ∧ act m [i,j] x ≠ act m [j,i] x := by
  obtain ⟨q,l,k⟩ := inverse r [i]
  constructor
  · have w := p [i] [j,i] q ((at_append _ _ _ _).trans (l x))
    apply w.trans
    change Joint.actual m x ([i,j] ++ [i] ++ q) = _
    rw [at_append,at_append]
    exact congrArg (act m [i,j]) (k x)
  · rw [← show act m d (act m [j,i] x) = act m [i,j] x from h.2 x]
    exact free h _

theorem inner_preserves (p : Models c t s) (a b u v : Path) :
    Equivalent c (a ++ u ++ b) (a ++ v ++ b) ↔ Equivalent c u v := by
  rw [p,p,(Joint.append _ _ _ _).2,(Joint.append _ _ _ _).2,
    (Joint.append _ _ _ _).2,(Joint.append _ _ _ _).2]
  exact (by decide +kernel : ∀ t a b u v,
    prod t (prod t a u) b = prod t (prod t a v) b ↔ u = v) _ _ _ _ _

theorem internal (r : Reuse m x) (ne : i ≠ j) :
    ∃ f d, Inner m x f ∧ Swap m i j d ∧
      f (step m i x) (act m [j,i] x) = act m [i,j] x ∧ act m [i,j] x ≠ act m [j,i] x := by
  obtain ⟨f,p⟩ := inner_exists r
  obtain ⟨d,h⟩ := exists_swap r ne
  exact ⟨f,d,p,h,inner_changes r h p⟩

#print axioms inverse
#print axioms inner_exists
#print axioms inner_changes
#print axioms inner_preserves
#print axioms internal
#print axioms comp
end TwistStudy.Memory.React
