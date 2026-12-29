import OrbitRead
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry OrbitRead
namespace OrbitMarks
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (U : P n → P n)
local notation "B" => pairD D
local notation "T" => turnProfile D
local notation "F" => produceProfile D
local infixl:65 " +ₒ " => otherProfile
local notation "M" => power U
variable (H : P n → Prop)

-- Expressions from any number of passive, shared, marked inputs.
inductive Built (x a : P n) : P n → P n → Prop where
  | target : Built x a x x
  | actor : Built x a a (a +ₒ x)
  | mark {m} : H m → Built x a m m
  | plus {u u' v v'} : Built x a u u' → Built x a v v' → Built x a (u +ₒ v) (u' +ₒ v')
  | move {u u'} : Built x a u u' → Built x a (U u) (U u')
  | turn {u u' v v'} : Built x a u u' → Built x a v v' → Built x a (T u v) (T u' v')
  | produce {u u' v v'} : Built x a u u' → Built x a v v' → Built x a (F u v) (F u' v')

def Hidden (x a : P n) := ∀ u u' v v', Built D U H x a u u' → Built D U H x a v v' →
    B u v = B u' v'

-- Pure closure under orbit and fusion.
inductive Linear (x a : P n) : P n → P n → Prop where
  | target : Linear x a x x
  | actor : Linear x a a (a +ₒ x)
  | mark {m} : H m → Linear x a m m
  | plus {u u' v v'} : Linear x a u u' → Linear x a v v' →
      Linear x a (u +ₒ v) (u' +ₒ v')
  | move {u u'} : Linear x a u u' → Linear x a (U u) (U u')

def Quiet (x : P n) := ∀ m, H m → ∀ i, B m (M i x) = false ∧ B x (M i m) = false

variable {x a u u' v v' : P n}

theorem closed (h : Built D U H x a u u') (i) : Built D U H x a (M i u) (M i u') := by
  induction i with
  | zero => exact h
  | succ _ ih => exact .move ih

theorem prior (h : Hidden D U H x a) : Blind D U x a := by
  have p (t : Query) : Built D U H x a (eval D U x a t) (eval D U x (a +ₒ x) t) := by
    induction t with
    | actor => exact .actor
    | target => exact .target
    | plus _ _ i j => exact .plus i j
    | move _ i => exact .move i
    | turn _ _ i j => exact .turn i j
    | produce _ _ i j => exact .produce i j
  exact fun u v => h _ _ _ _ (p u) (p v)

include sym

theorem necessary (k : Keeps D U) (h : Hidden D U H x a) : Quiet D U H x := by
  intro m hm i
  have e := h _ _ _ _ (.mark hm) (closed D U H .actor i)
  have f := h _ _ _ _ .actor (closed D U H (.mark hm) i)
  rw [linear D sym (power_keeps D U k i) a x,Routing.addR] at e
  rw [Routing.add] at f
  have bit : ∀ r t : Bool, r = xor r t → t = false := by decide
  exact ⟨bit _ _ e,bit _ _ f⟩

theorem silent_all (k : Keeps D U) (q : Quiet D U H x) {m} (hm : H m) (i j : Nat) :
    B (M i m) (M j x) = false ∧ B (M i x) (M j m) = false := by
  induction i generalizing j with
  | zero => exact q _ hm j
  | succ i ih =>
    cases j with
    | zero =>
      have g := q _ hm (i+1)
      change B _ x = false ∧ B _ m = false
      rw [pairD_symm D sym _ x,pairD_symm D sym _ m]
      exact g.symm
    | succ j =>
      rw [power,power,k,k]
      exact ih j

theorem extend (k : Keeps D U) (e : Agree D U x x v v') (f : Agree D U a (a +ₒ x) v v')
    (m : ∀ z, H z → Agree D U z z v v')
    (h : Linear U H x a u u') : Agree D U u u' v v' := by
  induction h with
  | target => exact e
  | actor => exact f
  | mark g => exact m _ g
  | plus _ _ i j => exact OrbitRead.add D sym U k i j
  | move _ i => exact OrbitRead.next D U i

theorem aligned (k : Keeps D U) (q : Quiet D U H x) (h : Flat D U x a)
    (e : Linear U H x a u u') (f : Linear U H x a v v') : B u v = B u' v' := by
  have mark (m) (hm : H m) : Agree D U m m a (a +ₒ x) := by
    intro i j
    rw [linear D sym (power_keeps D U k j) a x,Routing.addR,
        (silent_all D sym U H k q hm i j).1,Bool.xor_false]
  have base {p p' z z'} (i : Rel U x a p p') (j : Rel U x a z z') :
      Agree D U p p' z z' := by
    have move {s t} (g : Rel U x a s t) (l) : Rel U x a (M l s) (M l t) := by
      induction l with
      | zero => exact g
      | succ _ ih => exact .move ih
    exact fun l r => OrbitRead.aligned D sym U k h (move i l) (move j r)
  apply extend D sym U H k _ _ _ e 0 0
  · exact reverse D sym U (extend D sym U H k (base .target .target) (base .actor .target)
      (fun _ _ _ _ => rfl) f)
  · exact reverse D sym U (extend D sym U H k (base .target .actor) (base .actor .actor) mark f)
  · intro m hm
    exact reverse D sym U (extend D sym U H k (fun _ _ => rfl)
      (reverse D sym U (mark m hm)) (fun _ _ _ _ => rfl) f)

theorem linearized (k : Keeps D U) (q : Quiet D U H x) (h : Flat D U x a)
    (e : Built D U H x a u u') : Linear U H x a u u' := by
  induction e with
  | actor => exact .actor
  | target => exact .target
  | mark g => exact .mark g
  | plus _ _ i j => exact .plus i j
  | move _ i => exact .move i
  | turn _ _ i j =>
    simp only [turnProfile,aligned D sym U H k q h i j]
    split
    · exact .plus j i
    · exact j
  | produce _ _ i j =>
    simp only [produceProfile,aligned D sym U H k q h i j]
    split
    · exact .plus i j
    · have s : x +ₒ x = (fun _ : Fin n => false) := by funext; simp [otherProfile]
      rw [← s]
      exact .plus .target .target

theorem exact (k : Keeps D U) :
    Hidden D U H x a ↔ Blind D U x a ∧ Quiet D U H x := by
  refine ⟨fun e => ⟨prior D U H e,necessary D sym U H k e⟩,?_⟩
  rintro ⟨p,q⟩ _ _ _ _ i j
  have h := (OrbitRead.exact D sym U k).mp p
  exact aligned D sym U H k q h (linearized D sym U H k q h i) (linearized D sym U H k q h j)

omit sym in
theorem one_mark {m} (hit : B x (delta U m) = true) :
    B a m ≠ B (a +ₒ x) m ∨ B a (U m) ≠ B (a +ₒ x) (U m) := by
  rw [delta,Routing.addR] at hit
  rw [Routing.add,Routing.add]
  have r : ∀ p q t u : Bool, xor t u = true → p ≠ xor p t ∨ q ≠ xor q u := by decide
  exact r _ _ _ _ hit
end OrbitMarks
#print axioms OrbitMarks.closed
#print axioms OrbitMarks.prior
#print axioms OrbitMarks.necessary
#print axioms OrbitMarks.silent_all
#print axioms OrbitMarks.extend
#print axioms OrbitMarks.aligned
#print axioms OrbitMarks.linearized
#print axioms OrbitMarks.exact
#print axioms OrbitMarks.one_mark
