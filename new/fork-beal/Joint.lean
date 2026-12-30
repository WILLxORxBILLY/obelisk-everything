import Expansion

namespace Passage
open ForkBeal
set_option autoImplicit false
variable {X I : Type} {A : Bank X} {s w : Nat}

/-- Positive width lets us spend every change on combining two factors. -/
theorem compress (pos : 0 < w) {l : List (Wire X)} (r : Ready A l) (len : l.length = w+s) :
    ∃ q : List (Wire X), q.length = w ∧ Can A s q.get ∧ mask q = mask l := by
  induction s generalizing A l with
  | zero => exact ⟨l,len,.done (fun i => r _ (List.get_mem ..)),rfl⟩
  | succ s ih =>
    match l with
    | [] => simp at len
    | [_] => simp at len; omega
    | a::b::t =>
      have x := r a (by simp)
      have y := r b (by simp)
      have rt : Ready (adjoin A (change a b)) t :=
        fun c h => (r c (by simp [h])).extend
      obtain ⟨q,lq,pr,eq⟩ := ih (pushReady (.raw (.inr rfl)) rt)
        (by simp only [List.length_cons] at *; omega)
      refine ⟨q,lq,.pay x y pr,eq.trans ?_⟩
      funext x; simp [mask,change,Bool.and_assoc]

theorem expandPanel {q : List (Wire X)} (p : Can A s q.get) :
    Expansion A s q.length (mask q) := by
  have aux : (List.finRange q.length).map q.get = q := by
    apply List.ext_getElem <;> simp
  simpa only [List.length_finRange,aux] using tree p (List.finRange q.length)

variable [Fintype X]

/-- All tests share the same panel, record and list of affine forms.
    Negating any selection of actual outputs is free, so the positive
    product can designate any specified record. A nonzero answer entails
    that this record is attained. -/
theorem jointIff (pos : 0 < w) (g : I → X → K) (b : I → K)
    (low : ∀ i d, d < w+s → Silent A d (g i)) :
    (∃ q : List (Wire X), q.length = w ∧ Can A s q.get ∧
      ∀ i, answer (g i) (mask q) = b i) ↔
    (∃ l : List (Wire X), l.length = w+s ∧ Ready A l ∧
      ∀ i, answer (g i) (mask l) = b i) := by
  constructor
  · rintro ⟨q,rfl,pr,ok⟩
    obtain ⟨l,r,len,eq⟩ := frontier (expandPanel pr)
    exact ⟨l,len,r,fun i => (eq _ (low i)).symm.trans (ok i)⟩
  · rintro ⟨l,len,r,ok⟩
    obtain ⟨q,lq,p,eq⟩ := compress pos r len
    exact ⟨q,lq,p,by rw [eq];exact ok⟩

theorem attainedOne (g : X → K) (v : Wire X) (a : answer g v = 1) :
    ∃ x, g x = 1 ∧ v x = true := by
  by_contra! h
  have z : answer g v = 0 := by
    apply Finset.sum_eq_zero
    intro x _
    rcases bit (g x) with e|e
    · simp [cut,e]
    · simp [cut,e,h x e,value]
  exact zero_ne_one (z.symm.trans a)

def minor (a b c d : Bool) := (a && d) ^^ (b && c)
theorem relation (a b c d e f g h : Bool) :
    (((minor a b e f && minor c d g h) ^^ (minor a c e g && minor b d f h)) ^^
      (minor a d e h && minor b c f g)) = false := by decide +kernel +revert

theorem blocked (a b c d e f g h : Bool)
    (p : minor a b e f = true) (q : minor c d g h = true)
    (r : minor a c e g = false) (s : minor a d e h = false) : False := by
  have y := relation a b c d e f g h
  simp [p,q,r,s] at y

#print axioms compress
#print axioms expandPanel
#print axioms jointIff
#print axioms attainedOne
#print axioms relation
#print axioms blocked
end Passage
