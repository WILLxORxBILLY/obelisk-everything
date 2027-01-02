import Mathlib.Tactic

namespace R48
noncomputable section

@[ext] structure E where
  a : ℝ
  b : ℝ
  c : ℝ

def K (x y : E) : E := ⟨
  2*((x.a+x.c)*(y.a+y.b)-(x.a+x.b)*(y.a+y.c)),
  2*((x.a+x.b)*(y.b+y.c)-(x.b+x.c)*(y.a+y.b)),
  2*((x.b+x.c)*(y.a+y.c)-(x.a+x.c)*(y.b+y.c))⟩

def P : E := ⟨1,0,0⟩
def Q : E := ⟨20/21,5/21,-4/21⟩
def det3 (x y z : E) : ℝ :=
  x.a*(y.b*z.c-y.c*z.b)+x.b*(y.c*z.a-y.a*z.c)+x.c*(y.a*z.b-y.b*z.a)
def scale (r : ℝ) (b : E) : E := ⟨r*b.a,r*b.b,r*b.c⟩
def R (x : E) : ℝ := x.a^2+x.b^2+x.c^2-x.a*x.b-x.b*x.c-x.c*x.a
def d (x : E) : ℝ := x.a+x.b+x.c
def rot (x : E) : E := ⟨x.b,x.c,x.a⟩

theorem equivariant (x y : E) : K (rot x) (rot y) = rot (K x y) := by
  ext <;> simp only [rot,K] <;> ring

theorem radii (x : E) : R (rot x) = R x ∧ d (rot x) = d x := by
  constructor <;> simp only [rot,d,R] <;> ring

theorem scaled (x : E) (t : ℝ) :
    R (scale t x) = t^2*R x ∧ d (scale t x) = t*d x := by
  constructor <;> simp only [R,scale,d] <;> ring

theorem product (x y : E) (a b : ℝ) :
    K (scale a x) (scale b y) = scale (a*b) (K x y) := by
  ext <;> simp only [K,scale] <;> ring

theorem twoRounds (x y z : E) :
    K (K x y) (K y z) = scale (32*det3 x y z) y := by
  ext <;> simp only [K,scale,det3] <;> ring

theorem doubleScale (x y z : E) (t : ℝ) :
    K (K (scale t x) (scale t y)) (K (scale t y) (scale t z)) =
        scale ((32*det3 x y z)*t^4) y := by
  rw [product, product, product, twoRounds]
  ext <;> simp only [scale] <;> ring

theorem sustained (h f b : ℝ) (s : ℕ → ℝ)
    (hf : 0 < f) (hh : 0 < h) (start : s 0 = 1)
    (step : ∀ n, s (n+1) = h * (s n)^4)
    (bounds : ∀ n, f ≤ s n ∧ s n ≤ b) : h = 1 := by
  rcases lt_trichotomy h 1 with l|e|r
  · have drift : ∀ n : ℕ, s n ≤ 1 - n * (f * (1-h)) := by
      intro n
      induction n with
      | zero => simp [start]
      | succ n ih =>
        have p : 0 ≤ s n := le_trans hf.le (bounds n).1
        have low : s n ≤ 1 := by
          have : 0 ≤ (n:ℝ)*(f*(1-h)) :=
            mul_nonneg (Nat.cast_nonneg n) (mul_nonneg hf.le (by linarith))
          linarith
        have sq : (s n)^2 ≤ s n := by nlinarith
        have quad : (s n)^4 ≤ s n := by nlinarith [sq_nonneg (s n)]
        rw [step, Nat.cast_succ]
        linarith [mul_le_mul_of_nonneg_left quad hh.le,
          mul_le_mul_of_nonneg_right (bounds n).1 (sub_nonneg.mpr l.le)]
    obtain ⟨n, big⟩ := exists_nat_gt (1/(f*(1-h)))
    have pos : 0 < f*(1-h) := mul_pos hf (sub_pos.mpr l)
    linarith [(div_lt_iff₀ pos).mp big, drift n, (bounds n).1]
  · exact e
  · have drift : ∀ n : ℕ, 1 + n * (h-1) ≤ s n := by
      intro n
      induction n with
      | zero => simp [start]
      | succ n ih =>
        have low : 1 ≤ s n := by
          have : 0 ≤ (n:ℝ)*(h-1) := mul_nonneg (Nat.cast_nonneg n) (by linarith)
          linarith
        have sq : s n ≤ (s n)^2 := by nlinarith
        have quad : s n ≤ (s n)^4 := by nlinarith
        rw [step, Nat.cast_succ]
        linarith [mul_le_mul_of_nonneg_left quad hh.le,
          mul_le_mul_of_nonneg_right low (sub_nonneg.mpr r.le)]
    obtain ⟨n, big⟩ := exists_nat_gt (b/(h-1))
    linarith [(div_lt_iff₀ (sub_pos.mpr r)).mp big, drift n, (bounds n).2]

theorem oddDenominator (a b : ℤ) (x : ℝ)
    (odd : Odd b) (repr : x*b = a) : 32*x ≠ 1 := by
  intro bad
  have eq : 32*(a:ℝ) = b := by rw [← repr, ← mul_assoc, bad, one_mul]
  have z : 32 * a = b := by exact_mod_cast eq
  obtain ⟨k,h⟩ := odd
  omega

theorem rationalObstruction (a b : ℤ) (x y z : E)
    (odd : Odd b) (repr : det3 x y z * b = a)
    (f c : ℝ) (s : ℕ → ℝ)
    (hf : 0 < f) (hh : 0 < 32*det3 x y z) (start : s 0 = 1)
    (step : ∀ n, s (n+1) = 32*det3 x y z * (s n)^4)
    (bounds : ∀ n, f ≤ s n ∧ s n ≤ c) : False :=
  oddDenominator a b _ odd repr (sustained _ f c s hf hh start step bounds)

-- All comparisons below use squared spatial radius.
def good (x : E) : Prop := 0 < d x ∧ d x ^ 2 ≤ R x
def top (x : E) : Prop := good x ∧ 1/4 < R x ∧ R x ≤ 1
def seen (x : E) : Prop := good x ∧ 1/64 < R x ∧ R x ≤ 1
def reject (x : E) : Prop := ¬ good x ∨ 1 < R x

theorem scaleGood (x : E) (t : ℝ) (ht : 0 < t) :
    good (scale t x) ↔ good x := by
  unfold good
  rw [(scaled x t).1, (scaled x t).2, mul_pow, mul_le_mul_iff_right₀ (sq_pos_of_pos ht),
    mul_pos_iff_of_pos_left ht]

theorem productRails (x y : E) :
    let a := scale (1/2) x
    let b := scale (1/2) y
    let c := scale (1/4) x
    let e := scale (1/4) y
    let z := K x y
    K x b = scale (1/2) z ∧ K a b = scale (1/4) z ∧
    K a e = scale (1/8) z ∧ K c e = scale (1/16) z := by
  dsimp only
  refine ⟨?_,?_,?_,?_⟩ <;> ext <;> simp only [K,scale] <;> ring

theorem topOutputs (x : E) (hx : top x) :
    seen x ∧ seen (scale (1/2) x) ∧ seen (scale (1/4) x) := by
  rcases hx with ⟨g,l,h⟩
  unfold seen
  rw [scaleGood _ _ (by norm_num), scaleGood _ _ (by norm_num),
    (scaled _ _).1, (scaled _ _).1]
  exact ⟨⟨g,by linarith,h⟩, ⟨g,by linarith,by linarith⟩, ⟨g,by linarith,by linarith⟩⟩

def triple (x y z : E) : Prop :=
  top x ∧ y = scale (1/2) x ∧ z = scale (1/4) x ∧ seen x ∧ seen y ∧ seen z

theorem keepTriple (x : E) (hx : top x) :
    triple x (scale (1/2) x) (scale (1/4) x) :=
  ⟨hx,rfl,rfl,topOutputs x hx⟩

theorem contactRange (x y : E) (hx : top x) (hy : top y) (q : ℝ)
    (low : 4 < q) (high : q ≤ 16) (gain : R (K x y) = q * R x * R y) :
    1/4 < R (K x y) ∧ R (K x y) ≤ 16 := by
  rw [gain]
  have px : 0 < R x := by linarith [hx.2.1]
  have py : 0 < R y := by linarith [hy.2.1]
  have h : 1 < q * R x := by nlinarith [hx.2.1]
  have u : q * R x ≤ 16 := by nlinarith [hx.2.2]
  constructor <;> nlinarith [hy.2.1,hy.2.2]

def response (x y : E) : Prop :=
    let c0 := K x y
    let c1 := K x (scale (1/2) y)
    let c2 := K (scale (1/2) x) (scale (1/2) y)
    let c3 := K (scale (1/2) x) (scale (1/4) y)
    let c4 := K (scale (1/4) x) (scale (1/4) y)
    seen c2 ∧
    ((reject c1 ∧ triple c2 c3 c4) ∨
     (seen c1 ∧ reject c0 ∧ triple c1 c2 c3) ∨
     (seen c1 ∧ seen c0 ∧ triple c0 c1 c2))

theorem tree (x y : E) (hx : top x) (hy : top y)
    (hit : good (K x y)) (q : ℝ) (low : 4 < q) (high : q ≤ 16)
    (gain : R (K x y) = q * R x * R y) :
    response x y := by
  unfold response
  dsimp only
  obtain ⟨r1,r2,r3,r4⟩ := productRails x y
  rw [r1,r2,r3,r4]
  obtain ⟨lo,hi⟩ := contactRange x y hx hy q low high gain
  have g1 := (scaleGood (K x y) (1/2) (by norm_num)).mpr hit
  have g2 := (scaleGood (K x y) (1/4) (by norm_num)).mpr hit
  have a := (scaled (K x y) (1/2)).1
  have b := (scaled (K x y) (1/4)).1
  refine ⟨⟨g2,by linarith,by linarith⟩,?_⟩
  by_cases h1 : 4 < R (K x y)
  · left
    refine ⟨Or.inr (by linarith),?_⟩
    have h := keepTriple (scale (1/4) (K x y)) ⟨g2,by linarith,by linarith⟩
    have u : scale (1/2) (scale (1/4) (K x y)) = scale (1/8) (K x y) := by
      ext <;> simp only [scale] <;> ring
    have v : scale (1/4) (scale (1/4) (K x y)) = scale (1/16) (K x y) := by
      ext <;> simp only [scale] <;> ring
    rw [u,v] at h
    exact h
  · right
    have c : seen (scale (1/2) (K x y)) := ⟨g1,by linarith,by linarith⟩
    by_cases h0 : 1 < R (K x y)
    · left
      refine ⟨c, Or.inr h0,?_⟩
      have h := keepTriple (scale (1/2) (K x y)) ⟨g1,by linarith,by linarith⟩
      have u : scale (1/2) (scale (1/2) (K x y)) = scale (1/4) (K x y) := by
        ext <;> simp only [scale] <;> ring
      have v : scale (1/4) (scale (1/2) (K x y)) = scale (1/8) (K x y) := by
        ext <;> simp only [scale] <;> ring
      rw [u,v] at h
      exact h
    · exact Or.inr ⟨c, ⟨hit,by linarith,by linarith⟩, keepTriple _ ⟨hit,lo,by linarith⟩⟩

theorem miss (x y : E) (h : ¬good (K x y)) :
    reject (K (scale (1/2) x) (scale (1/2) y)) := by
  rw [product]
  exact Or.inl (mt (scaleGood _ _ (by norm_num)).mp h)

theorem charge (D : ℝ) (h : D = 56/120 ∨ D = 64/120) :
    (1-2*D = 1/15 ∨ 1-2*D = -1/15) ∧ 1-(1-2*D)^2 = 224/225 := by
  rcases h with h|h <;> rw [h] <;> norm_num

theorem chargeInverse {ι : Type} [Fintype ι] [DecidableEq ι]
    (A J : Matrix ι ι ℝ)
    (sq : A * A = (32:ℝ) • (1:Matrix ι ι ℝ) + (4:ℝ) • A + (24:ℝ) • J)
    (reg : A * J = (56:ℝ) • J) :
    A * ((1/32:ℝ) • (A - (4:ℝ) • (1:Matrix ι ι ℝ)) - (3/224:ℝ) • J) = 1 := by
  rw [mul_sub, mul_smul_comm, mul_sub, mul_smul_comm, mul_one, sq, mul_smul_comm, reg]
  module

-- The two rows at phases 0,1 generate all 36 tests by cyclic covariance.
def e0 : E := ⟨9,1,-1⟩
def o1 : E := ⟨25,-20,16⟩

theorem signedHits :
    K e0 (rot (rot e0)) = scale 8 (rot (rot o1)) ∧
    K o1 (rot (rot o1)) = scale 378 e0 := by
  constructor <;> ext <;> norm_num [e0,o1,K,rot,scale]

theorem signedGain :
    good (K e0 (rot (rot e0))) ∧
    R (K e0 (rot (rot e0))) = 108/7 * R e0 * R (rot (rot e0)) ∧
    good (K o1 (rot (rot o1))) ∧
    R (K o1 (rot (rot o1))) = 112/27 * R o1 * R (rot (rot o1)) := by
  norm_num [good,e0,o1,K,rot,R,d]

theorem signedMiss :
    ¬good (K e0 e0) ∧ ¬good (K e0 o1) ∧ ¬good (K e0 (rot e0)) ∧
    ¬good (K e0 (rot o1)) ∧ ¬good (K e0 (rot (rot o1))) ∧
    ¬good (K o1 e0) ∧ ¬good (K o1 o1) ∧ ¬good (K o1 (rot e0)) ∧
    ¬good (K o1 (rot o1)) ∧ ¬good (K o1 (rot (rot e0))) := by
  norm_num [good,e0,o1,K,rot,R,d]

theorem packetPair (x y : E) (a b q : ℝ) (ha : 0 < a) (hb : 0 < b)
    (hit : good (K x y)) (low : 4 < q) (high : q ≤ 16)
    (gain : R (K x y) = q * R x * R y)
    (hx : top (scale a x)) (hy : top (scale b y)) :
    response (scale a x) (scale b y) := by
  apply tree _ _ hx hy _ q low high
  · rw [product, (scaled _ _).1, (scaled _ _).1, (scaled _ _).1, gain]
    ring
  · rw [product, scaleGood _ _ (mul_pos ha hb)]
    exact hit

theorem evenSuccess (a b : ℝ) (ha : 0 < a) (hb : 0 < b)
    (hx : top (scale a e0)) (hy : top (scale b (rot (rot e0)))) :
    response (scale a e0) (scale b (rot (rot e0))) :=
  packetPair _ _ a b _ ha hb signedGain.1 (by norm_num) (by norm_num) signedGain.2.1 hx hy

theorem oddSuccess (a b : ℝ) (ha : 0 < a) (hb : 0 < b)
    (hx : top (scale a o1)) (hy : top (scale b (rot (rot o1)))) :
    response (scale a o1) (scale b (rot (rot o1))) :=
  packetPair _ _ a b _ ha hb signedGain.2.2.1 (by norm_num) (by norm_num) signedGain.2.2.2 hx hy

theorem scaledMiss (x y : E) (a b : ℝ) (ha : 0 < a) (hb : 0 < b)
    (h : ¬good (K x y)) :
    reject (K (scale (1/2) (scale a x)) (scale (1/2) (scale b y))) := by
  apply miss
  rw [product, scaleGood _ _ (mul_pos ha hb)]
  exact h

theorem chargeLeftInverse {ι : Type} [Fintype ι] [DecidableEq ι]
    (A J : Matrix ι ι ℝ)
    (sq : A * A = (32:ℝ) • (1:Matrix ι ι ℝ) + (4:ℝ) • A + (24:ℝ) • J)
    (reg : J * A = (56:ℝ) • J) :
    ((1/32:ℝ) • (A - (4:ℝ) • (1:Matrix ι ι ℝ)) - (3/224:ℝ) • J) * A = 1 := by
  rw [sub_mul, smul_mul_assoc, sub_mul, smul_mul_assoc, one_mul, sq, smul_mul_assoc, reg]
  module

-- Rational witnesses for one complete initialization, the others follow by rot.
def gate (x y z : E) : Prop := K x y = z ∧ seen z
set_option maxHeartbeats 2000000 in
theorem initializeBank :
    ∃ B p q pp D H x y j v hi mid lo : E,
      gate P Q B ∧
      gate P B p ∧
      gate B Q q ∧
      gate p B pp ∧
      gate p q D ∧
      gate D (rot (rot P)) H ∧
      gate Q H x ∧
      gate p H y ∧
      gate x (rot (rot pp)) j ∧
      gate y (rot (rot pp)) v ∧
      gate Q j hi ∧
      gate p j mid ∧
      gate p v lo ∧
      triple hi mid lo ∧ hi = scale (256*(8/21)^6*(2/21)) e0 := by
  refine ⟨⟨6/7,2/21,-2/21⟩,
          ⟨8/21,0,0⟩,
          ⟨160/441,40/441,-32/441⟩,
          ⟨64/441,0,0⟩,
          ⟨128/1029,128/9261,-128/9261⟩,
          ⟨2048/9261,2560/9261,-2048/9261⟩,
          ⟨16384/21609,16384/194481,-16384/194481⟩,
          ⟨8192/21609,8192/194481,-8192/194481⟩,
          ⟨16777216/85766121,20971520/85766121,-16777216/85766121⟩,
          ⟨8388608/85766121,10485760/85766121,-8388608/85766121⟩,
          ⟨134217728/200120949,134217728/1801088541,-134217728/1801088541⟩,
          ⟨67108864/200120949,67108864/1801088541,-67108864/1801088541⟩,
          ⟨33554432/200120949,33554432/1801088541,-33554432/1801088541⟩, ?_⟩
  norm_num [gate, K, P, Q, rot, seen, good, top, triple, e0, R, d, scale]

def coarse (x : ℝ) : Prop := ∃ a b : ℤ, Odd b ∧ x*b = a
def oddTriple (x : E) : Prop := coarse x.a ∧ coarse x.b ∧ coarse x.c

theorem coarseAdd {x y : ℝ} (a : coarse x) (b : coarse y) : coarse (x+y) := by
  obtain ⟨j,k,o,m⟩ := a
  obtain ⟨u,v,t,l⟩ := b
  refine ⟨j*v+u*k,k*v,o.mul t,?_⟩
  push_cast
  rw [← m, ← l]
  ring

theorem coarseSub {x y : ℝ} (a : coarse x) (b : coarse y) : coarse (x-y) := by
  obtain ⟨j,k,o,m⟩ := a
  obtain ⟨u,v,t,l⟩ := b
  refine ⟨j*v-u*k,k*v,o.mul t,?_⟩
  push_cast
  rw [← m, ← l]
  ring

theorem coarseMul {x y : ℝ} (a : coarse x) (b : coarse y) : coarse (x*y) := by
  obtain ⟨j,k,o,m⟩ := a
  obtain ⟨u,v,t,l⟩ := b
  refine ⟨j*u,k*v,o.mul t,?_⟩
  push_cast
  rw [← m, ← l]
  ring

theorem oddSeeds : oddTriple P ∧ oddTriple Q := by
  exact ⟨⟨⟨1,1,⟨0,by norm_num⟩,by norm_num [P]⟩,
    ⟨0,1,⟨0,by norm_num⟩,by norm_num [P]⟩,
    ⟨0,1,⟨0,by norm_num⟩,by norm_num [P]⟩⟩,
    ⟨20,21,⟨10,by norm_num⟩,by norm_num [Q]⟩,
    ⟨5,21,⟨10,by norm_num⟩,by norm_num [Q]⟩,
    ⟨-4,21,⟨10,by norm_num⟩,by norm_num [Q]⟩⟩

theorem oddRot (x : E) (a : oddTriple x) : oddTriple (rot x) :=
  ⟨a.2.1,a.2.2,a.1⟩

theorem oddProduct (x y : E) (a : oddTriple x) (b : oddTriple y) : oddTriple (K x y) := by
  have c : coarse 2 := ⟨2,1,⟨0,by norm_num⟩,by norm_num⟩
  rcases a with ⟨e,f,g⟩
  rcases b with ⟨i,j,k⟩
  simp only [oddTriple,K]
  refine ⟨?_,?_,?_⟩ <;>
    repeat' first | assumption | apply coarseMul | apply coarseSub | apply coarseAdd

theorem oddDet (x y z : E) (a : oddTriple x) (b : oddTriple y) (c : oddTriple z) :
    coarse (det3 x y z) := by
  rcases a with ⟨e,f,g⟩
  rcases b with ⟨i,j,k⟩
  rcases c with ⟨u,v,w⟩
  unfold det3
  repeat' first | assumption | apply coarseMul | apply coarseSub | apply coarseAdd

theorem noOddStock (x y z : E) (a : oddTriple x) (b : oddTriple y) (c : oddTriple z)
    (f h : ℝ) (s : ℕ → ℝ)
    (hf : 0 < f) (hh : 0 < 32*det3 x y z) (start : s 0 = 1)
    (step : ∀ n, s (n+1) = 32*det3 x y z * (s n)^4)
    (bounds : ∀ n, f ≤ s n ∧ s n ≤ h) : False := by
  obtain ⟨m,n,o,t⟩ := oddDet x y z a b c
  exact rationalObstruction m n x y z o t f h s hf hh start step bounds

-- A superset of admissible product trees, with no cap tests.
inductive Generated : E → Prop
  | axis : Generated P
  | probe : Generated Q
  | cyclic {x : E} : Generated x → Generated (rot x)
  | pair {x y : E} : Generated x → Generated y → Generated (K x y)

theorem generatedOdd {x : E} (h : Generated x) : oddTriple x := by
  induction h with
  | axis => exact oddSeeds.1
  | probe => exact oddSeeds.2
  | cyclic _ ih => exact oddRot _ ih
  | pair _ _ ix iy => exact oddProduct _ _ ix iy

theorem noGeneratedStock (x y z : E) (a : Generated x) (b : Generated y) (c : Generated z)
    (f h : ℝ) (s : ℕ → ℝ)
    (hf : 0 < f) (hh : 0 < 32*det3 x y z) (start : s 0 = 1)
    (step : ∀ n, s (n+1) = 32*det3 x y z * (s n)^4)
    (bounds : ∀ n, f ≤ s n ∧ s n ≤ h) : False :=
  noOddStock x y z (generatedOdd a) (generatedOdd b) (generatedOdd c) f h s hf hh start step bounds
end
end R48
#print axioms R48.equivariant
#print axioms R48.radii
#print axioms R48.scaled
#print axioms R48.product
#print axioms R48.twoRounds
#print axioms R48.doubleScale
#print axioms R48.sustained
#print axioms R48.oddDenominator
#print axioms R48.rationalObstruction
#print axioms R48.scaleGood
#print axioms R48.productRails
#print axioms R48.topOutputs
#print axioms R48.keepTriple
#print axioms R48.contactRange
#print axioms R48.tree
#print axioms R48.miss
#print axioms R48.charge
#print axioms R48.chargeInverse
#print axioms R48.signedHits
#print axioms R48.signedGain
#print axioms R48.signedMiss
#print axioms R48.packetPair
#print axioms R48.evenSuccess
#print axioms R48.oddSuccess
#print axioms R48.scaledMiss
#print axioms R48.chargeLeftInverse
#print axioms R48.initializeBank
#print axioms R48.coarseAdd
#print axioms R48.coarseSub
#print axioms R48.coarseMul
#print axioms R48.oddSeeds
#print axioms R48.oddRot
#print axioms R48.oddProduct
#print axioms R48.oddDet
#print axioms R48.noOddStock
#print axioms R48.generatedOdd
#print axioms R48.noGeneratedStock

namespace R48
noncomputable section
-- The logarithm of an ideal matching product is additive.
def coset (a W x : ℝ) : Prop := ∃ n : ℤ, x = W * ((n : ℝ) + a / 3)

theorem latticeStep (s X Y W x y : ℝ) (hs : s = 1 ∨ s = -1)
    (ha : coset s X x) (hb : coset s Y y) (hx : 0 < X) (hy : 0 < Y) :
    coset (-s) W (W/X*x + W/Y*y) := by
  obtain ⟨n, rfl⟩ := ha
  obtain ⟨m, rfl⟩ := hb
  rcases hs with rfl|rfl
  · refine ⟨n+m+1, ?_⟩
    push_cast
    field_simp
    ring
  · refine ⟨n+m-1, ?_⟩
    push_cast
    field_simp
    ring

theorem latticeEscape (s x W : ℝ) (hs : s = 1 ∨ s = -1)
    (hw : 0 < W) (hx : coset s W x) : W ≤ 3 * |x| := by
  obtain ⟨n, hn⟩ := hx
  have e : 1 ≤ |3*(n:ℝ) + s| := by
    rcases hs with rfl|rfl
    · have h : 1 ≤ |3*n+1| := by rw [le_abs]; omega
      exact_mod_cast h
    · have h : 1 ≤ |3*n + (-1)| := by rw [le_abs]; omega
      exact_mod_cast h
  have a : W ≤ W * |3*(n:ℝ)+s| := by simpa using mul_le_mul_of_nonneg_left e hw.le
  rw [← abs_of_pos hw, ← abs_mul] at a
  rw [show W*(3*(n:ℝ)+s)=3*x by rw [hn]; ring, abs_mul] at a
  simpa [abs_of_pos hw] using a

theorem latticeBudget (u v x y E : ℝ) (ha : |(u-1)*x| ≤ E/2)
    (hb : |(v-1)*y| ≤ E/2) : |(u*x+v*y)-(x+y)| ≤ E := by
  rw [show u*x+v*y-(x+y) = (u-1)*x + (v-1)*y by ring]
  exact (abs_add_le _ _).trans (by linarith)

theorem catalyst (a b r : ℝ) (hr : 1/8 < r ∧ r ≤ 1)
    (ha : 1 < a) (hb : b ≤ 1) (hc : a/8 < b) :
    (a*r ≤ 1 ∧ 1/8 < a*r) ∨ (1 < a*r ∧ b*r ≤ 1 ∧ 1/8 < b*r) := by
  have h : 0 < r := by linarith
  rcases le_or_gt (a*r) 1 with h1|h1
  · exact .inl ⟨h1, by nlinarith⟩
  · exact .inr ⟨h1, by nlinarith, by nlinarith⟩
end
end R48
#print axioms R48.latticeStep
#print axioms R48.latticeEscape
#print axioms R48.latticeBudget
#print axioms R48.catalyst
