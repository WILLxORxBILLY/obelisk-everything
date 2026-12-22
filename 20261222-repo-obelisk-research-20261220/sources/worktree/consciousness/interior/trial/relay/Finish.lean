import Witness
namespace Witness
open Persistent Arbitrary
def add (k : V) (x : Pair) : Pair := (x.1,x.2+k)
def offset3 (h : V × V × V) (p : State3 Pair) : State3 Pair :=
  (add h.1 p.1, add h.2.1 p.2.1, add h.2.2 p.2.2)

theorem stable (h : V × V × V) (p : State3 Pair) (g : Op × V) :
    step3 ring (offset3 h p) g = offset3 h (step3 ring p g) := by
  have ex : ∀ a b c : V, (a+b)+c = (a+c)+b := by decide +kernel
  rcases g with ⟨o,y⟩
  cases o <;> simp only [step3,offset3,add,ring,advance,ex]

theorem pass (h : V × V × V) (p : State3 Pair) (l : Script) :
    l.foldl (step3 ring) (offset3 h p) = offset3 h (l.foldl (step3 ring) p) := by
  induction l generalizing p with
  | nil => rfl
  | cons g l ih => simp only [List.foldl_cons,stable,ih]

theorem attainable : allows ring rot := by
  refine ⟨fun p => (rot p.1,p.2),⟨program,?_⟩,ringLaw,fun p => rfl⟩
  intro x r d
  have z := pass (x.2,r.2,d.2) (start x.1 r.1 d.1) program
  have e : ∀ a : V, 0 + a = a := by decide +kernel
  rw [cert x.1 r.1 d.1] at z
  simpa only [offset3,add,start,e] using z
#print axioms attainable
end Witness
