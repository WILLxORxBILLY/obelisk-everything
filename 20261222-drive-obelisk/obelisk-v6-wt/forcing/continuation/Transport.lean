import Shear

namespace Obelisk.Continuation
open Obelisk.Frontier Obelisk.Grouping.CountFromContrast
noncomputable section

variable (k : ℤ)
theorem zero_chart : chart k 0 = 0 := turn_zero k
theorem plus_chart (x y : Bag) :
    chart k (next k x y) = chart k x + chart k y := (chart k).apply_symm_apply _
theorem neg_chart (x : Bag) : chart k (-x) = -(chart k x) := by
  have h := plus_chart k x (-x)
  rw [match_add k (.inl (dark_law.neg (dark_law.self x))),add_neg_cancel,zero_chart] at h
  exact eq_neg_of_add_eq_zero_left (by rw [add_comm]; exact h.symm)

theorem diff_chart (x y : Bag) :
    chart k (next k x (-y)) = chart k x - chart k y := by
  rw [plus_chart,neg_chart,sub_eq_add_neg]

def permitted (F : Bag → Bag) :=
  F 0 = 0 ∧ ∀ x y, dark (next k x (-y)) (next k (F x) (-(F y)))
def attainable (z v w : Bag) :=
  ∃ F G, permitted k F ∧ permitted k G ∧ next k (F z) (G v) = w

theorem moves {F G : Bag → Bag} (e : ∀ x, chart k (F x) = G (chart k x)) :
    permitted k F ↔ Move dark G := by
  have z : F 0 = 0 ↔ G 0 = 0 := by
    rw [← (chart k).injective.eq_iff,e,zero_chart]
  unfold permitted Move
  rw [z]
  apply and_congr_right
  intro _
  constructor
  · intro h a b
    obtain ⟨x,rfl⟩ := (chart k).surjective a
    obtain ⟨y,rfl⟩ := (chart k).surjective b
    have d := (silence k _ _).mpr (h x y)
    rwa [diff_chart,diff_chart,e,e] at d
  · intro h x y
    rw [← silence k,diff_chart,diff_chart,e,e]
    exact h _ _

theorem reach_chart (z v w : Bag) :
    attainable k z v w ↔ Reach dark (chart k z) (chart k v) (chart k w) := by
  constructor
  · rintro ⟨F,G,p,q,rfl⟩
    let lift := fun (f : Bag → Bag) u => chart k (f ((chart k).symm u))
    have e (f : Bag → Bag) (x : Bag) : chart k (f x) = lift f (chart k x) := by simp [lift]
    exact ⟨lift F,lift G,(moves k (e F)).mp p,(moves k (e G)).mp q,by
      rw [plus_chart,e F,e G]⟩
  · rintro ⟨F,G,p,q,h⟩
    let pull := fun (f : Bag → Bag) u => (chart k).symm (f (chart k u))
    have e (f : Bag → Bag) (x : Bag) : chart k (pull f x) = f (chart k x) := by simp [pull]
    exact ⟨pull F,pull G,(moves k (e F)).mpr p,(moves k (e G)).mpr q,
      (chart k).injective (by rw [plus_chart,e F,e G,h])⟩

def replies (z v x : Bag) := fun w => attainable k z v (next k x w)
def repeatStep (w : Bag) : ℕ → Bag
  | 0 => 0
  | n+1 => next k (repeatStep w n) w
def recurrent (z v x : Bag) :=
  ∀ w, ∃ n : ℕ, 0 < n ∧ replies k z v (next k x (repeatStep k w n)) = replies k z v x
def answers (z v : Bag) :=
  {p : Bag → Prop // ∃ x, replies k z v x = p ∧ recurrent k z v x}

theorem repeat_chart (w : Bag) (n : ℕ) : chart k (repeatStep k w n) = n • chart k w := by
  induction n with
  | zero => simp [repeatStep,zero_chart]
  | succ n ih => rw [repeatStep,plus_chart,ih,succ_nsmul]

theorem replies_chart (z v x w : Bag) :
    replies k z v x w = profile dark (chart k z) (chart k v) (chart k x) (chart k w) := by
  unfold replies profile
  exact propext (by rw [reach_chart,plus_chart])

theorem recurrent_chart (z v x : Bag) :
    recurrent k z v x ↔ Active dark (chart k z) (chart k v) (chart k x) := by
  unfold recurrent Active
  conv_rhs => rw [(chart k).surjective.forall]
  simp only [funext_iff,replies_chart,plus_chart,repeat_chart]
  exact forall_congr' fun w => exists_congr fun n =>
    and_congr_right fun _ => by conv_rhs => rw [(chart k).surjective.forall]

theorem true_count :
    (Nat.card (answers k A (V 2)) : ℤ) = 1+2*(2+k)^2 := by
  let g : Observable dark (chart k A) (chart k (V 2)) → answers k A (V 2) := fun p =>
    ⟨fun w => p.val (chart k w),by
      obtain ⟨y,e,h⟩ := p.property
      obtain ⟨x,rfl⟩ := (chart k).surjective y
      exact ⟨x,by funext w; rw [replies_chart,e], (recurrent_chart k _ _ _).mpr h⟩⟩
  have inj : Function.Injective g := by
    intro p q h
    apply Subtype.ext
    funext w
    obtain ⟨u,rfl⟩ := (chart k).surjective w
    exact congrFun (congrArg Subtype.val h) u
  have sur : Function.Surjective g := by
    rintro ⟨_,x,rfl,h⟩
    exact ⟨⟨_,chart k x,rfl,(recurrent_chart k _ _ _).mp h⟩,Subtype.ext
      (funext fun w => (replies_chart k _ _ _ w).symm)⟩
  rw [← Nat.card_congr (Equiv.ofBijective g ⟨inj,sur⟩),spectrum]
end
end Obelisk.Continuation
#print axioms Obelisk.Continuation.true_count
