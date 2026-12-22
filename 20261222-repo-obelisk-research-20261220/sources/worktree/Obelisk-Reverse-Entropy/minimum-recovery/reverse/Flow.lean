import Rigidity

namespace Reverse
open Real Balance
noncomputable section

private theorem linear_time (g : ℝ → ℝ)
    (pos : ∀ t, 0 ≤ t → 0 ≤ g t)
    (sum : ∀ s t, 0 ≤ s → 0 ≤ t → g (s+t) = g s + g t)
    (t : ℝ) (ht : 0 ≤ t) : g t = t*g 1 := by
  have mono (x y : ℝ) (hx : 0 ≤ x) (h : x ≤ y) : g x ≤ g y := by
    have a := sum x (y-x) hx (by linarith)
    rw [add_sub_cancel] at a
    linarith [pos (y-x) (by linarith)]
  have mul (x : ℝ) (hx : 0 ≤ x) (n : ℕ) : g (↑n*x) = ↑n*g x := by
    induction n with
    | zero =>
      have a := sum 0 0 le_rfl le_rfl
      simp at a
      simp [a]
    | succ n ih =>
      rw [Nat.cast_succ,add_mul,one_mul,sum _ _ (by positivity) hx,ih,add_mul,one_mul]
  have one (n : ℕ) : g n = ↑n*g 1 := by simpa using mul 1 (by norm_num) n
  have h1 := pos 1 (by norm_num)
  have bound (n : ℕ) : ↑n * |g t - t*g 1| ≤ g 1 := by
    let k := ⌊(n:ℝ)*t⌋₊
    have lo : (k:ℝ) ≤ n*t := Nat.floor_le (by positivity)
    have hi : (n:ℝ)*t < k+1 := Nat.lt_floor_add_one _
    have a := mono k (n*t) (by positivity) lo
    have b := mono (n*t) (↑(k+1 : ℕ)) (by positivity) (by push_cast; exact hi.le)
    rw [one k,mul t ht n] at a
    rw [one (k+1),mul t ht n,Nat.cast_succ] at b
    rw [← abs_of_nonneg (Nat.cast_nonneg n : (0:ℝ) ≤ n),← abs_mul,abs_le]
    constructor <;> linarith only [a,b,mul_le_mul_of_nonneg_right lo h1,
      mul_le_mul_of_nonneg_right hi.le h1]
  by_contra ne
  have h := abs_pos.mpr (sub_ne_zero.mpr ne)
  obtain ⟨n,hn⟩ := exists_nat_gt (g 1 / |g t - t*g 1|)
  exact (not_lt_of_ge (bound n)) ((div_lt_iff₀ h).mp hn)

theorem scalar_time (f : ℝ → ℝ) (start : f 0 = 1)
    (bd : ∀ t, 0 ≤ t → |f t| ≤ 1)
    (prod : ∀ s t, 0 ≤ s → 0 ≤ t → f (s+t) = f s * f t) :
    (∀ t, 0 < t → f t = 0) ∨
    (∃ γ : ℝ, 0 ≤ γ ∧ ∀ t, 0 ≤ t → f t = exp (-γ*t)) := by
  have nn (t : ℝ) (ht : 0 ≤ t) : 0 ≤ f t := by
    have h := prod (t/2) (t/2) (by linarith) (by linarith)
    rw [add_halves] at h
    rw [h]
    exact mul_self_nonneg _
  by_cases hz : ∃ s, 0 < s ∧ f s = 0
  · left
    obtain ⟨s,hs,e⟩ := hz
    intro t ht
    obtain ⟨n,hn⟩ := exists_nat_gt (s/t)
    have lt := (div_lt_iff₀ ht).mp hn
    have iter (k : ℕ) : f (↑k*t) = f t ^ k := by
      induction k with
      | zero => simp [start]
      | succ k ih =>
        rw [Nat.cast_succ,add_mul,one_mul,prod _ _ (by positivity) ht.le,ih,pow_succ]
    have h := prod s (n*t-s) hs.le (by linarith)
    rw [add_sub_cancel,iter,e,zero_mul] at h
    exact (eq_zero_of_pow_eq_zero h)
  · right
    have pos (t : ℝ) (ht : 0 ≤ t) : 0 < f t := by
      rcases ht.eq_or_lt with h|h
      · rw [← h,start]; norm_num
      · exact (nn t ht).lt_of_ne (fun e => hz ⟨t,h,e.symm⟩)
    have nnlog (t : ℝ) (ht : 0 ≤ t) : 0 ≤ -log (f t) :=
      neg_nonneg.mpr (log_nonpos (nn t ht) (abs_le.mp (bd t ht)).2)
    refine ⟨-log (f 1),nnlog 1 (by norm_num),?_⟩
    intro t ht
    have h := linear_time (fun x => -log (f x)) nnlog (by
      intro x y hx hy
      rw [prod x y hx hy,log_mul (pos x hx).ne' (pos y hy).ne',neg_add]) t ht
    change -log (f t) = t * -log (f 1) at h
    rw [show - -log (f 1)*t = log (f t) by linarith,exp_log (pos t ht)]

theorem flow (F : ℝ → Map3)
    (start : act (F 0) = id)
    (ball : ∀ t, 0 ≤ t → ∀ v, legal v → legal (act (F t) v))
    (tests : ∀ t, 0 ≤ t → checks (act (F t)))
    (prod : ∀ s t, 0 ≤ s → 0 ≤ t → act (F (s+t)) ex = act (F s) (act (F t) ex)) :
    (∀ t, 0 < t → act (F t) = scale 0) ∨
    (∃ γ : ℝ, 0 ≤ γ ∧ ∀ t, 0 ≤ t → act (F t) = scale (exp (-γ*t))) := by
  let f := fun t => (F t).a.x
  have eq (t : ℝ) (ht : 0 ≤ t) : act (F t) = scale (f t) := (rigidity _).mp (tests t ht)
  have a : f 0 = 1 := by
    rw [eq 0 le_rfl] at start
    simpa [scale,ex] using congrArg Raw.x (congrFun start ex)
  have b (s t : ℝ) (hs : 0 ≤ s) (ht : 0 ≤ t) : f (s+t) = f s * f t := by
    have e := prod s t hs ht
    rw [eq _ (add_nonneg hs ht),eq s hs,eq t ht] at e
    simpa [scale,ex] using congrArg Raw.x e
  rcases scalar_time f a (fun t ht => bounded _ (tests t ht) (ball t ht)) b with h|⟨γ,hγ,h⟩
  · left; intro t ht; rw [eq t ht.le,h t ht]
  · right; refine ⟨γ,hγ,?_⟩; intro t ht; rw [eq t ht,h t ht]

theorem pair_rate (a b t : ℝ) (v w : Raw) :
    dot (scale (exp (-a*t)) v) (scale (exp (-b*t)) w) =
      exp (-(a+b)*t) * dot v w := by
  rw [show -(a+b)*t = -a*t + -b*t by ring,exp_add]
  unfold scale dot
  ring

end
end Reverse
#print axioms Reverse.scalar_time
#print axioms Reverse.flow
#print axioms Reverse.pair_rate
