import Cross

/-! Dyadic descent for arbitrary unnormalized generated routes. -/
namespace R46
noncomputable section

def S (x : ℝ) := ∃ a b d : ℤ, Odd d ∧ (d:ℝ)*x = a + b*Real.sqrt 3

theorem S_int (a : ℤ) : S a := by
  exact ⟨a,0,1,by decide,by simp⟩

theorem S_sub {x y : ℝ} (hx : S x) (hy : S y) : S (x-y) := by
  obtain ⟨a,b,d,hd,hx⟩ := hx
  obtain ⟨c,f,e,he,hy⟩ := hy
  refine ⟨e*a-d*c,e*b-d*f,d*e,hd.mul he,?_⟩
  push_cast
  linear_combination (e:ℝ)*hx - (d:ℝ)*hy

theorem S_mul {x y : ℝ} (hx : S x) (hy : S y) : S (x*y) := by
  obtain ⟨a,b,d,hd,hx⟩ := hx
  obtain ⟨c,f,e,he,hy⟩ := hy
  refine ⟨a*c+3*b*f,a*f+b*c,d*e,hd.mul he,?_⟩
  push_cast
  linear_combination ((e:ℝ)*y)*hx + ((a:ℝ)+b*Real.sqrt 3)*hy +
    ((b:ℝ)*f)*Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 3)

theorem sq_residue (a : ℤ) : a^2 % 4 = a % 2 := by
  by_cases h : Even a
  · obtain ⟨k,hk⟩ := h
    have h₁ : a^2 = 4*k^2 := by rw [hk]; ring
    omega
  · have ha : Odd a := Int.odd_iff.mpr (by rw [Int.even_iff] at h;omega)
    obtain ⟨k,hk⟩ := ha
    have h₁ : a^2 = 4*(k^2+k)+1 := by rw [hk]; ring
    omega

theorem remove_two (a b : ℤ) (h : a^2+b^2 ≡ 0 [ZMOD 4]) :
    Even a ∧ Even b := by
  change (a^2+b^2)%4 = (0:ℤ)%4 at h
  rw [Int.add_emod,sq_residue,sq_residue] at h
  rw [Int.even_iff,Int.even_iff]
  omega

theorem rational_pair_aux (n : ℕ) (x z : ℝ) (h : x^2+z^2 = 1)
    (a b d : ℤ) (hn : d.natAbs = n) (hd : d ≠ 0)
    (hx : (d:ℝ)*x = a) (hz : (d:ℝ)*z = b) : S x ∧ S z := by
  induction n using Nat.strong_induction_on generalizing a b d with
  | ind n ih =>
    by_cases ho : Odd d
    · exact ⟨⟨a,0,d,ho,by simpa using hx⟩,⟨b,0,d,ho,by simpa using hz⟩⟩
    · have he : Even d := by rw [Int.even_iff];rw [Int.odd_iff] at ho;omega
      have h₁ : (a:ℝ)^2+(b:ℝ)^2 = (d:ℝ)^2 := by
        rw [← hx, ← hz]
        linear_combination (d:ℝ)^2*h
      have h₂ : a^2+b^2 = d^2 := by exact_mod_cast h₁
      obtain ⟨u,hu⟩ := he
      have h₃ : a^2+b^2 = 4*u^2 := by rw [h₂,hu];ring
      obtain ⟨⟨c,hc⟩,⟨f,hf⟩⟩ := remove_two a b (by
        change (a^2+b^2)%4 = (0:ℤ)%4
        rw [h₃];omega)
      refine ih u.natAbs (by omega) c f u rfl (by omega) ?_ ?_
      · rw [hu,hc] at hx
        push_cast at hx
        linear_combination hx/2
      · rw [hu,hf] at hz
        push_cast at hz
        linear_combination hz/2

theorem rational_pair (x z : ℚ) (h : x^2+z^2 = 1) :
    S x ∧ S z := by
  have hd : x.den ≠ 0 := x.den_ne_zero
  have he : z.den ≠ 0 := z.den_ne_zero
  refine rational_pair_aux _ x z (by exact_mod_cast h)
    (x.num*z.den) (z.num*x.den) ((x.den:ℤ)*z.den) rfl (by positivity) ?_ ?_
  · rw [Rat.cast_def]
    push_cast
    field_simp
  · rw [Rat.cast_def]
    push_cast
    field_simp

def Two (n : ℕ) (x : ℝ) := ∃ y : ℝ, S y ∧ x = 2^n*y

theorem two_zero {x : ℝ} : Two 0 x ↔ S x := by simp [Two]

theorem two_sub {x y : ℝ} {n : ℕ} (hx : Two n x) (hy : Two n y) :
    Two n (x-y) := by
  obtain ⟨a,ha,rfl⟩ := hx
  obtain ⟨b,hb,rfl⟩ := hy
  exact ⟨a-b,S_sub ha hb,by ring⟩

theorem two_mul {x y : ℝ} {m n : ℕ} (hx : Two m x) (hy : Two n y) :
    Two (m+n) (x*y) := by
  obtain ⟨a,ha,rfl⟩ := hx
  obtain ⟨b,hb,rfl⟩ := hy
  exact ⟨a*b,S_mul ha hb,by rw [pow_add];ring⟩

theorem two_down {x : ℝ} {n : ℕ} (hx : Two (n+1) x) : Two n x := by
  obtain ⟨a,ha,rfl⟩ := hx
  have ht : S 2 := by simpa using S_int 2
  exact ⟨2*a,S_mul ht ha,by ring⟩

theorem raw_integral : Two 2 4 := by
  exact ⟨1,by simpa using S_int 1,by norm_num⟩

theorem counted_integral : Two 2 (4/Real.sqrt 3) := by
  refine ⟨Real.sqrt 3/3,⟨0,1,3,by decide,by push_cast;ring⟩,?_⟩
  have hp : 0 < Real.sqrt 3 := by positivity
  field_simp
  nlinarith [Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 3)]

theorem even_numerators (a b d : ℤ) (x : ℝ)
    (hx : (d:ℝ)*x = a + b*Real.sqrt 3) (h : Two 1 x) : Even a ∧ Even b := by
  obtain ⟨y,⟨c,f,e,he,hy⟩,rfl⟩ := h
  let u := e*a-2*d*c
  let v := e*b-2*d*f
  have hz : (u:ℝ) = -(v:ℝ)*Real.sqrt 3 := by
    dsimp [u,v]
    push_cast
    linear_combination 2*(d:ℝ)*hy - (e:ℝ)*hx
  have hz₂ : (u:ℝ)^2+(v:ℝ)^2 = 4*(v:ℝ)^2 := by
    rw [hz]
    linear_combination (v:ℝ)^2 * Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 3)
  have hz₃ : u^2 + v^2 = 4*v^2 := by exact_mod_cast hz₂
  obtain ⟨hu,hv⟩ := remove_two u v (by
    change (u^2+v^2)%4 = (0:ℤ)%4
    rw [hz₃];omega)
  have nea : ¬Even e := by rw [Int.odd_iff] at he;rw [Int.even_iff];omega
  have ha : Even (e*a) := by
    unfold u at hu
    rw [Int.even_iff] at hu ⊢
    rw [mul_assoc] at hu
    omega
  have hb : Even (e*b) := by
    unfold v at hv
    rw [Int.even_iff] at hv ⊢
    rw [mul_assoc] at hv
    omega
  exact ⟨(Int.even_mul.mp ha).resolve_left nea,(Int.even_mul.mp hb).resolve_left nea⟩

theorem vanish_aux (n : ℕ) (a b d : ℤ) (x : ℝ) (h : ∀ j, Two j x)
    (hd : Odd d) (hn : a.natAbs+b.natAbs = n)
    (hx : (d:ℝ)*x = a + b*Real.sqrt 3) : x = 0 := by
  induction n using Nat.strong_induction_on generalizing x a b with
  | ind n ih =>
    by_cases hnz : n = 0
    · have ha : a = 0 := by omega
      have hb : b = 0 := by omega
      have hd₀ : (d:ℝ) ≠ 0 := by
        have hu : d ≠ 0 := by rw [Int.odd_iff] at hd;omega
        exact_mod_cast hu
      rw [ha,hb] at hx
      simpa [hd₀] using hx
    · obtain ⟨⟨u,hu⟩,⟨v,hv⟩⟩ := even_numerators a b d x hx (h 1)
      have hy : ∀ j, Two j (x/2) := by
        intro j
        obtain ⟨t,ht,hj⟩ := h (j+1)
        exact ⟨t,ht,by rw [hj];ring⟩
      have hz : x/2 = 0 := by
        refine ih (u.natAbs+v.natAbs) (by omega) u v (x/2) hy rfl ?_
        rw [hu,hv] at hx
        push_cast at hx
        linear_combination hx/2
      linarith

theorem vanish (x : ℝ) (h : ∀ n, Two n x) : x = 0 := by
  obtain ⟨a,b,d,hd,hx⟩ := two_zero.mp (h 0)
  exact vanish_aux _ a b d x h hd rfl hx

def Level (n : ℕ) (A : E) := Two n A.d ∧ Two n A.x ∧ Two n A.z

theorem level_le {m n : ℕ} {A : E} (hle : m ≤ n) (h : Level n A) :
    Level m A := by
  induction hle with
  | refl => exact h
  | step _ ih => exact ih ⟨two_down h.1,two_down h.2.1,two_down h.2.2⟩

theorem level_gain {k : ℝ} {A B : E} {m n : ℕ}
    (hk : Two 2 k) (ha : Level m A) (hb : Level n B) :
    Level (2 + (m+n)) (K k A B) :=
  ⟨two_mul hk (two_sub (two_mul ha.2.2 hb.2.1) (two_mul ha.2.1 hb.2.2)),
   two_mul hk (two_sub (two_mul ha.2.2 hb.1) (two_mul ha.1 hb.2.2)),
   two_mul hk (two_sub (two_mul ha.1 hb.2.1) (two_mul ha.2.1 hb.1))⟩

/-- A deliberately enlarged class. Every legal finite unnormalized tree is covered.
The choice of coefficient may even vary at different nodes. -/
inductive Generated : E → Prop where
  | rim (x z : ℚ) (h : x^2+z^2=1) : Generated ⟨1,x,z⟩
  | node {A B : E} {k : ℝ} (hk : Two 2 k) (ha : Generated A) (hb : Generated B) :
      Generated (K k A B)

theorem level_generated {A : E} (ha : Generated A) : Level 0 A := by
  induction ha with
  | rim x z h =>
    have a := rational_pair x z h
    exact ⟨two_zero.mpr (by simpa using S_int 1),two_zero.mpr a.1,two_zero.mpr a.2⟩
  | node hk _ _ ia ib => exact level_le (Nat.zero_le _) (level_gain hk ia ib)

/-- Follow one occurrence through n successive uses as either input. -/
inductive Route (A : E) : ℕ → E → Prop where
  | start : Route A 0 A
  | left {B C : E} {k : ℝ} {n : ℕ} (hk : Two 2 k) (p : Route A n B)
      (hc : Generated C) : Route A (n+1) (K k B C)
  | right {B C : E} {k : ℝ} {n : ℕ} (hk : Two 2 k) (p : Route A n B)
      (hc : Generated C) : Route A (n+1) (K k C B)

theorem route_cost {A B : E} {n j : ℕ} (h : Route A n B) (ha : Level j A) :
    Level (j+2*n) B := by
  induction h with
  | start => simpa using ha
  | left hk _ hc ih =>
    exact level_le (by omega) (level_gain hk ih (level_generated hc))
  | right hk _ hc ih =>
    exact level_le (by omega) (level_gain hk (level_generated hc) ih)

theorem exact_return_zero {A : E} {n : ℕ} (ha : Generated A) (hn : 0 < n)
    (hr : Route A n A) : A = ⟨0,0,0⟩ := by
  have h : ∀ j : ℕ, Level j A := by
    intro j
    induction j with
    | zero => exact level_generated ha
    | succ _ ih => exact level_le (by omega) (route_cost hr ih)
  ext
  · exact vanish _ (fun j => (h j).1)
  · exact vanish _ (fun j => (h j).2.1)
  · exact vanish _ (fun j => (h j).2.2)

theorem no_legal_cycle {A : E} {n : ℕ} (ha : Generated A) (hl : legal A)
    (hn : 0 < n) : ¬ Route A n A := by
  intro h
  rw [exact_return_zero ha hn h] at hl
  exact (lt_irrefl 0) hl.1

theorem no_middle {A B C : E} {k : ℝ} (hk : Two 2 k)
    (ha : Generated A) (hb : Generated B) (hc : Generated C)
    (hn : B.d ≠ 0 ∨ B.x ≠ 0 ∨ B.z ≠ 0) :
    K k (K k A B) (K k B C) ≠ B := by
  intro h
  have path : Route B 2 (K k (K k A B) (K k B C)) :=
    .left hk (.right hk .start ha) (.node hk hb hc)
  rw [h] at path
  rw [exact_return_zero hb (by decide : 0 < 2) path] at hn
  simp at hn

end
end R46

#print axioms R46.S_int
#print axioms R46.S_sub
#print axioms R46.S_mul
#print axioms R46.sq_residue
#print axioms R46.remove_two
#print axioms R46.rational_pair_aux
#print axioms R46.rational_pair
#print axioms R46.two_zero
#print axioms R46.two_sub
#print axioms R46.two_mul
#print axioms R46.two_down
#print axioms R46.raw_integral
#print axioms R46.counted_integral
#print axioms R46.even_numerators
#print axioms R46.vanish_aux
#print axioms R46.vanish
#print axioms R46.level_le
#print axioms R46.level_gain
#print axioms R46.level_generated
#print axioms R46.route_cost
#print axioms R46.exact_return_zero
#print axioms R46.no_legal_cycle
#print axioms R46.no_middle
