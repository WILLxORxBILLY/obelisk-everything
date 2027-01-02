import Reuse
import Composition
namespace Positive
open Persistent Arbitrary Reuse BoundaryTransport

set_option maxRecDepth 20000
attribute [local instance] Arbitrary.allPair
set_option synthInstance.maxSize 4096
set_option maxHeartbeats 20000000
def model : Memory Pair where
  see := Prod.fst
  write := push
  idle := by decide +kernel
  covers := by decide +kernel
  cancel := by decide +kernel
  order := by decide +kernel
theorem tests : returns model := by unfold returns; decide +kernel

def row (y : V) := word.map (fun o => (o,y))
theorem liftWord (x r d : H) (y : V) (l : List Op) :
    let v := l.foldl step (x,r,d,(y,0))
    (l.map (fun o => (o,y))).foldl (step3 model) (x,r,d) = (v.1,v.2.1,v.2.2.1) := by
  induction l generalizing x r d with
  | nil => rfl
  | cons o l ih =>
    cases o <;> simp only [List.map_cons,List.foldl_cons,step3,model,step] <;> apply ih
theorem rowLaw (y : V) (x r d : H) :
    (row y).foldl (step3 model) (x,r,d) = ((route y x.1,x.2),r,d) :=
  (liftWord x r d y word).trans (runRow x r d (y,0))

theorem permitted : allows model rot := by
  refine ⟨cycle,⟨row 2 ++ row 1,?_⟩,?_,fun _ => rfl⟩
  · intro x r d
    rw [List.foldl_append,rowLaw,rowLaw]
    have h : ∀ t : V, route 1 (route 2 t) = rot t := by decide +kernel
    exact Prod.ext (Prod.ext (h x.1) rfl) rfl
  · unfold respects
    decide +kernel

theorem compose (b : H) (w : W) :
    record model b w = join b (record model origin w) := by
  have unit : ∀ p : H, join p origin = p := by decide +kernel
  have assoc (p q t : H) : join (join p q) t = join p (join q t) :=
    associative p.1 q.1 t.1 p.2 q.2 t.2
  have elem (p : H) (a : V) : model.write p a = join p (atom a) :=
    (elementary p.1 p.2 a).symm
  have aux (u v : H) : record model (join u v) w = join u (record model v w) := by
    induction w generalizing v with
    | nil => rfl
    | cons a w ih =>
      change record model (model.write (join u v) a) w = join u (record model (model.write v a) w)
      rw [elem,assoc,elem,ih]
  exact (congrArg (fun p => record model p w) (unit b).symm).trans (aux b origin)

theorem reusable : productOn model origin := by
  refine ⟨join,fun u v => ?_⟩
  unfold record
  rw [List.foldl_append]
  exact compose _ _

#print axioms tests
#print axioms permitted
#print axioms reusable
end Positive
