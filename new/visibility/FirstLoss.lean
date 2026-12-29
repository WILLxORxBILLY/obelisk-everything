import Visibility
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry
namespace Visibility
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable {A G H : P n → Prop} {x y a b : P n}
local notation "B" => pairD D
local notation "T" => turnProfile D
local notation "F" => produceProfile D
local notation "Z" => (fun _ : Fin n => false)
variable {w : List (Label A G)}

theorem turns_equal (e : Agree D (Lit D A G H) x y) (m : A a) :
    Agree D (Lit D A G H) (T a x) (T a y) := by
  intro r p
  rw [shift,shift,e r p]
  cases h : B r a with
  | false => simp
  | true => rw [e a (.next p (.inl m) h)]

theorem prod_equal (e : Agree D (Lit D A G H) x y)
    (h : B a x = B a y) : Agree D (Lit D A G H) (F a x) (F a y) := by
  intro r p
  rw [produceProfile,produceProfile,h]
  split
  · rw [Routing.addR,Routing.addR,e r p]
  · rfl

-- With equal lit readings, a separating word must contain this event:
-- a non-lit production with different hit bits, the loser going to zero.
theorem forced (e : Agree D (Lit D A G H) x y) {r : P n} (p : H r)
    (q : B r (runMix D x w) = true) (z : B r (runMix D y w) = false) :
    ∃ (u v : List (Label A G)) (a : P n) (m : G a),
      w = u ++ .prod a m :: v ∧ ¬ Lit D A G H a ∧
      Agree D (Lit D A G H) (runMix D x u) (runMix D y u) ∧
      B a (runMix D x u) = true ∧ B a (runMix D y u) = false ∧
      runMix D y (u ++ [.prod a m]) = Z ∧ runMix D y w = Z := by
  induction w generalizing x y with
  | nil =>
    have h : B r (runMix D x ([] : List (Label A G))) = B r (runMix D y ([] : List (Label A G))) := e r (.root p)
    rw [q,z] at h;contradiction
  | cons i w ih =>
    have go (f : Agree D (Lit D A G H) (step D x i) (step D y i)) :
        ∃ (u v : List (Label A G)) (a : P n) (m : G a),
        i::w = u ++ .prod a m :: v ∧ ¬ Lit D A G H a ∧
        Agree D (Lit D A G H) (runMix D x u) (runMix D y u) ∧
        B a (runMix D x u) = true ∧ B a (runMix D y u) = false ∧
        runMix D y (u ++ [.prod a m]) = Z ∧ runMix D y (i::w) = Z := by
      obtain ⟨u,v,b,g,k,j,l,s,t,h1,h2⟩ := ih f q z
      exact ⟨i::u,v,b,g,by rw [k];rfl,j,l,s,t,h1,h2⟩
    cases i with
    | turn a m => exact go (turns_equal D e m)
    | prod a m =>
      cases hx : B a x with
      | false =>
        rw [runMix,step,produceProfile,ite_eq_right (by simp [hx]),zero,zero_read] at q
        contradiction
      | true =>
        cases hy : B a y with
        | true => exact go (prod_equal D e (hx.trans hy.symm))
        | false =>
          refine ⟨[],w,a,m,rfl,?_,e,hx,hy,?_,?_⟩
          · intro l
            have bad := e a l
            rw [hx,hy] at bad;contradiction
          · simp [runMix,step,produceProfile,hy]
          · simp [runMix,step,produceProfile,hy,zero]

-- When the probe is already on, a single supplied production reads its
-- actor immediately exactly if the actor is silent to the lit probe.
theorem direct (r a : P n) (u : B r x = true) (s : B r a = false) :
    B r (F a x) = B a x := by
  cases h : B a x <;> simp [produceProfile,zero_read,h,Routing.addR,s,u]

end Visibility
#print axioms Visibility.turns_equal
#print axioms Visibility.prod_equal
#print axioms Visibility.forced
#print axioms Visibility.direct
