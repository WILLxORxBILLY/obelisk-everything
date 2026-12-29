import Criterion
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry
namespace SelfView
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
local notation "B" => pairD D
local notation "T" => turnProfile D
local infixl:65 " +ₒ " => otherProfile
local notation "Z" => (fun _ : Fin n => false)
variable (p : P n) (H : P n → Prop)
variable {a t x y z w : P n}

-- 'a' is the actual second slot, not an extra named mark.
def Separates (a : P n) := ∀ z, Quiet D p H z → B a z = false → Row D z Z

theorem zeroSum : Row D (x +ₒ y) Z ↔ Row D x y := by
  have f (r : P n) : B r (x +ₒ y) = B r Z ↔ B r x = B r y := by
    rw [Routing.addR,zero_read]; cases B r x <;> cases B r y <;> decide
  exact forall_congr' f

theorem quietAdd (i : Quiet D p H x) (j : Quiet D p H y) :
    Quiet D p H (x +ₒ y) :=
  ⟨by rw [Routing.addR,i.1,j.1];rfl,fun r e => by rw [Routing.addR,i.2 _ e,j.2 _ e];rfl⟩

theorem oneBit (s : Separates D p H a) (i : Quiet D p H x) (j : Quiet D p H y)
    (e : B a x = B a y) : Row D x y :=
  (zeroSum D).mp (s _ (quietAdd D p H i j) (by rw [Routing.addR,e,Bool.xor_self]))

include sym diag
theorem identify (hit : B p a = true) : Identity D p H a ↔ Separates D p H a := by
  constructor
  · intro id z q l
    have f : B (p +ₒ z) a = true := by rw [Routing.add,pairD_symm D sym z a,l,hit];rfl
    have g : Gram D p H p a (p +ₒ z) a :=
      ⟨hit.trans f.symm,⟨by rw [Routing.addR,q.1,Bool.xor_false],
      fun m h => by rw [Routing.addR,q.2 _ h,Bool.xor_false]⟩,rfl,fun _ _ => rfl⟩
    have w := id _ _ f ((exact D sym diag p H).mpr g)
    intro r
    have u := w r
    rw [Routing.addR] at u
    rw [zero_read]
    cases i : B r p <;> cases j : B r z <;> simp [i,j] at u ⊢
  · intro s t y e v
    have g := (exact D sym diag p H).mp v
    have xq := (quietPairs D p H).mp g.2.1
    have yq := (quietPairs D p H).mp g.2.2
    have f : B (p +ₒ t) y = false := by rw [Routing.add,← g.2.2.1,hit,e];rfl
    have l : B a (p +ₒ t) = false := by
      cases u : B a (p +ₒ t) with
      | false => rfl
      | true =>
        have k : B (a +ₒ y) (p +ₒ t) = false := by
          cases w : B a (a +ₒ y) with
          | false =>
            have r := s _ yq w
            rw [pairD_symm D sym (a +ₒ y) _,r,zero_read]
          | true =>
            have r := oneBit D p H s xq yq (u.trans w.symm)
            rw [r,pairD_self D sym diag]
        rw [Routing.add,u,pairD_symm D sym y (p +ₒ t),f] at k
        contradiction
    have r := (zeroSum D).mp (s _ xq l)
    exact fun m => (r m).symm

-- Among all compatible second slots, a single outside reading B(a,-)
-- resolves every profile. It need not be an available inside reading.
theorem cap (hit : B p a = true) (id : Identity D p H a)
    (v : SameView D p H p a t y) (v' : SameView D p H p a w z) :
    Row D y z ↔ B a y = B a z := by
  refine ⟨fun e => e _,fun e => ?_⟩
  have i := (quietPairs D p H).mp ((exact D sym diag p H).mp v).2.2
  have j := (quietPairs D p H).mp ((exact D sym diag p H).mp v').2.2
  have r := oneBit D p H ((identify D sym diag p H hit).mp id) i j
    (by rw [Routing.addR,Routing.addR,e])
  intro m
  have s := r m
  rw [Routing.addR,Routing.addR] at s
  cases l : B m a <;> cases k : B m y <;> cases u : B m z <;> simp [l,k,u] at s ⊢

theorem forced (hit : B p a = true) (id : Identity D p H a)
    (v : SameView D p H p a t y) (diff : ¬ Row D y a) :
    Row D t p ∧ B a y = true ∧ Quiet D p H (a +ₒ y) ∧ T (a +ₒ y) a = y ∧
    (∀ w z, SameView D p H p a w z → Row D z a ∨ Row D z y) := by
  have eq : SameView D p H p a p a :=
    (exact D sym diag p H).mpr ⟨rfl,⟨rfl,fun _ _ => rfl⟩,rfl,fun _ _ => rfl⟩
  have g := (exact D sym diag p H).mp v
  have l : B a y = true := by
    cases i : B a y with
    | true => rfl
    | false => exact (diff ((cap D sym diag p H hit id v eq).mpr
        (i.trans (pairD_self D sym diag a).symm))).elim
  have h : B (a +ₒ y) a = true := by
    rw [pairD_symm D sym _ a,Routing.addR,pairD_self D sym diag,l];rfl
  refine ⟨id _ _ (g.1.symm.trans hit) v,l,(quietPairs D p H).mp g.2.2,
    by simp [turnProfile,h,Activity.cancel],?_⟩
  intro w z e
  cases k : B a z with
  | false => exact .inl ((cap D sym diag p H hit id e eq).mpr (k.trans (pairD_self D sym diag a).symm))
  | true => exact .inr ((cap D sym diag p H hit id e v).mpr (k.trans l.symm))

end SelfView
#print axioms SelfView.zeroSum
#print axioms SelfView.quietAdd
#print axioms SelfView.oneBit
#print axioms SelfView.identify
#print axioms SelfView.cap
#print axioms SelfView.forced
