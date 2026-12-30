import Avoid

/- Only the signs of n unit clauses vary. They are not a prefix of the
   solution. The codebook is fixed before any panel is quantified. -/
namespace Passage.Count
open ForkBeal Promise Promise.Cap
set_option autoImplicit false

variable {a k s w : Nat}

def signs (a : Nat) : List (Wire (Alphabet a)) :=
  List.ofFn fun i => fun x => x i

def face (l : Nat) (f : Alphabet a → Alphabet k) (x : Alphabet a) : Input k (a+1+l) :=
  Wrap.onInput f (sample (l:=l) (w:=0) (m:=0) (fun _ => false) (fun _ => false) x)

theorem solution (l : Nat) (f : Alphabet a → Alphabet k) (x : Alphabet a)
    (y : Alphabet k) (z : Word (a+1+l)) :
    Sat (face l f x).val y z ↔ Wrap.left z = x ∧ y = f x := by
  rw [face,Wrap.onInput,Wrap.exactGraph]
  simp only [sample,sat_code]
  exact and_congr_right (fun h => by rw [h])

theorem label (l : Nat) (f : Alphabet a → Alphabet k) (x : Alphabet a) :
    answer (face l f x) = f x := by
  rw [face,Wrap.word,sample_answer]

theorem distinct (l : Nat) (f : Alphabet a → Alphabet k) :
    Function.Injective (face l f) := by
  intro x y e
  obtain ⟨z,h⟩ := Classical.choose_spec (face l f x).property.exists
  have a := ((solution ..).mp h).1
  rw [e] at h
  exact a.symm.trans ((solution ..).mp h).1

def Survives (a k s w l : Nat) :=
  ∃ f : Alphabet a → Alphabet k,
    ∀ (O : Fin w → Wire (Alphabet a)) (t : Nat), t ≤ s →
      Can (inputs (signs a)) t O → Full (record O) (fun x => answer (face l f x))

theorem survive (l : Nat) (h :
    2 ^ budget (a+2) s w * (2^(k+1))^(2^w) * (2^(k+1)-1)^(2^(a+1)) <
      (2^(k+1))^(2^(a+1))) : Survives a k s w l := by
  obtain ⟨f,hf⟩ := hard (Y:=Alphabet k) (s:=s) (w:=w) (signs a)
    (by rw [fits,fits]; simpa only [signs,List.length_ofFn] using h)
  refine ⟨f,fun O t le g => ?_⟩
  simpa only [label] using hf O t le g

set_option maxRecDepth 2048 in
theorem twelve (l : Nat) : Survives 11 1 28 4 l := by
  apply survive
  decide +kernel

#print axioms solution
#print axioms label
#print axioms distinct
#print axioms survive
#print axioms twelve
end Passage.Count
