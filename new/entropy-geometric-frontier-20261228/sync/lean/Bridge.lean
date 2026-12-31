import Geometry
import ManyQuestions

/-! Direct use of ManyQuestions.lean at 531d20f7.
Real table mixtures, normalized by their positive whole. -/
namespace SpinReceipt
noncomputable section
set_option autoImplicit false
open Real ManyQ

structure Bank (κ δ : Type) [Fintype κ] [DecidableEq κ] where
  L : List δ
  dim : 0 < S L (fun _ => (1 : ℝ))
  nodup : L.Nodup
  axes : List κ
  unique : axes.Nodup
  covers : ∀ k, k ∈ axes
  two : ∃ i j, i ∈ axes ∧ j ∈ axes ∧ i ≠ j
  Q : κ → (δ → ℝ) → (δ → ℝ)
  law : Questions L axes Q

variable {κ δ : Type} [Fintype κ] [DecidableEq κ]

structure Mix (g : Bank κ δ) where
  σ : Type
  ss : List σ
  f : σ → δ → ℝ
  nz : 0 < whole g.L ss f

namespace Bank
variable (g : Bank κ δ)

omit [Fintype κ] [DecidableEq κ] in
private theorem listSum (u : κ → ℝ) (l : List κ) : S l u = (l.map u).sum := by
  induction l with
  | nil => rfl
  | cons i l ih => simp [S,ih]

theorem index (u : κ → ℝ) : S g.axes u = ∑ i, u i := by
  have e : g.axes.toFinset = Finset.univ := by
    ext i
    simp [g.covers]
  rw [listSum,← List.sum_toFinset u g.unique,e]

theorem residual {x : κ → ℝ} (h : rad x ≤ 1) :
    S [√(1-rad x)] (fun t => t*t) = 1 * 1 - S g.axes (fun i => x i * x i) := by
  rw [g.index]
  simp only [S,add_zero,one_pow,← sq,Real.sq_sqrt (sub_nonneg.mpr h)]
  rfl

def realize (x : κ → ℝ) (h : rad x ≤ 1) [DecidableEq δ] : Mix g where
  σ := Option ℝ × δ
  ss := mixL g.L [√(1-rad x)]
  f := mixT g.Q g.axes 1 x
  nz := by
    rw [(ball_full g.L g.nodup g.axes g.Q g.law g.unique g.two 1 x _ (g.residual h)).1]
    have e := g.dim
    positivity

end Bank
namespace Mix

variable {g : Bank κ δ} (m : Mix g)
def t := whole g.L m.ss m.f
def a (i : κ) := lean g.L g.Q m.ss m.f i / m.t
def gram (x y : δ) := (S m.ss (fun s => m.f s x * m.f s y)) / m.t

theorem ball : rad m.a ≤ 1 := by
  have hb := cone_many g.L g.axes g.unique g.Q g.law m.ss m.f
  rw [g.index] at hb
  simp only [rad,a,div_eq_mul_inv,mul_pow,inv_pow,← Finset.sum_mul]
  rw [← div_eq_mul_inv,div_le_iff₀ (pow_pos (show 0 < m.t from m.nz) _),one_mul]
  simpa only [sq,t] using hb

variable [DecidableEq δ]

def project : Mix g := g.realize m.a m.ball

theorem means (x : κ → ℝ) (h : rad x ≤ 1) : (g.realize x h).a = x := by
  have ex := ball_full g.L g.nodup g.axes g.Q g.law g.unique g.two 1 x _ (g.residual h)
  funext i
  simp only [a,t,Bank.realize]
  rw [ex.2 i (g.covers i),ex.1]
  have hz := g.dim
  field_simp

theorem preserves : m.project.a = m.a := means _ _

theorem idempotent : m.project.project = m.project := by
  unfold project
  simp only [means]

theorem density (x y : δ) (hx : x ∈ g.L) (hy : y ∈ g.L) :
    m.project.gram x y =
    (dl y x + ∑ i, m.a i * mat g.Q i x y) / S g.L (fun _ => (1:ℝ)) := by
  have ex := ball_full g.L g.nodup g.axes g.Q g.law g.unique g.two 1 m.a _ (g.residual m.ball)
  simp only [gram,t,project,Bank.realize]
  rw [dens_eq g.L g.nodup g.axes g.Q g.law g.unique 1 m.a _ (g.residual m.ball) x y hx hy,
      ex.1,g.index]
  have hz := g.dim
  field_simp

end Mix

namespace Bank
variable (g : Bank κ δ) [DecidableEq δ]

theorem image (x : κ → ℝ) : (∃ m : Mix g, m.a = x) ↔ rad x ≤ 1 :=
  ⟨fun ⟨m,h⟩ => h ▸ m.ball, fun h => ⟨g.realize x h, Mix.means _ _⟩⟩

omit [DecidableEq δ] in
def parent {ι : Type} [Fintype ι] (p : Law ι) (m : ι → Mix g) : Cell ι κ :=
  ⟨p,fun i => (m i).a,fun i => (m i).ball⟩

omit [DecidableEq δ] in
theorem table_floor {ι : Type} [Fintype ι] (p : Law ι) (m : ι → Mix g) :
    let c := g.parent p m
    F (rad c.b + c.v) - F (rad c.b) ≤ c.charge ∧
    (F (rad c.b + c.v) - F (rad c.b) = c.charge ↔
        ∀ i, rad ((m i).a) = rad c.b + c.v) := (g.parent p m).fixed

theorem sharp (x y : κ → ℝ) (h : rad x + rad y ≤ 1)
    (perp : ∑ i, x i * y i = 0) :
    ∃ m : Bool → Mix g, let c := g.parent fair m
    c.b = x ∧ c.v = rad y ∧ c.charge = F (rad x + rad y) - F (rad x) := by
  obtain ⟨c,hc,eb,ev,es⟩ := realize_pair x y h perp
  let m := fun i => g.realize (c.a i) (c.ball i)
  have eq : g.parent fair m = c := by
    unfold parent m
    simp only [Mix.means]
    rw [← hc]
  exact ⟨m,by dsimp only; rw [eq];exact ⟨eb,ev,es⟩⟩


omit [DecidableEq δ] in
def tr (A : δ → δ → ℝ) := S g.L (fun i => A i i)

def obs (A : δ → δ → ℝ) (i : κ) :=
  S g.L (fun u => S g.L (fun v => mat g.Q i u v * A u v))

def E (A : δ → δ → ℝ) (u v : δ) :=
  (g.tr A * dl v u + S g.axes (fun i => g.obs A i * mat g.Q i u v)) /
    S g.L (fun _ => (1:ℝ))

theorem hom (r : ℝ) (A : δ → δ → ℝ) : g.E (r • A) = r • g.E A := by
  have sm (i : κ) : g.obs (r • A) i = r * g.obs A i := by
    simp only [obs,Pi.smul_apply,smul_eq_mul,← S_mul]
    apply S_congr
    intro x _
    apply S_congr
    intro y _
    ring
  funext x y
  simp only [E,tr,sm,Pi.smul_apply,smul_eq_mul,S_mul, mul_assoc]
  ring

theorem additive (A B : δ → δ → ℝ) : g.E (A+B) = g.E A + g.E B := by
  have sa (i : κ) : g.obs (A+B) i = g.obs A i + g.obs B i := by
    simp only [obs,Pi.add_apply,mul_add,S_add]
  funext x y
  simp only [E,tr,sa,Pi.add_apply,S_add,add_mul]
  ring

theorem trZero (i : κ) : S g.L (fun x => mat g.Q i x x) = 0 := by
  obtain ⟨j,k,hj,hk,e⟩ := g.two
  by_cases q : i = j
  · subst i
    exact tr_zero g.L g.nodup g.axes g.Q g.law _ _ hj hk e
  exact tr_zero g.L g.nodup g.axes g.Q g.law _ _ (g.covers i) hj q

theorem trE (A : δ → δ → ℝ) : g.tr (g.E A) = g.tr A := by
  change S g.L (fun x => g.E A x x) = _
  simp only [E,dl,ite_true,mul_one,div_eq_mul_inv]
  rw [← S_mul_r_aux,S_add,S_comm]
  simp_rw [S_mul,g.trZero,mul_zero,S_zero,add_zero]
  have e : S g.L (fun _ => g.tr A) = g.tr A * S g.L (fun _ => (1:ℝ)) := by
    rw [← S_mul]
    simp
  rw [e]
  have hz := g.dim
  field_simp

omit [DecidableEq δ] in
theorem trGram (m : Mix g) : g.tr m.gram = 1 := by
  unfold tr Mix.gram
  simp only [div_eq_mul_inv]
  rw [← S_mul_r_aux,← density_whole]
  exact mul_inv_cancel₀ m.nz.ne'

theorem obsGram (m : Mix g) (i : κ) : g.obs m.gram i = m.a i := by
  unfold obs Mix.gram Mix.a
  simp only [div_eq_mul_inv,← mul_assoc,← S_mul_r_aux]
  rw [density_lean g.L g.nodup g.axes g.Q g.law i (g.covers i)]

theorem positive (m : Mix g) (x y : δ) (hx : x ∈ g.L) (hy : y ∈ g.L) :
    g.E m.gram x y = m.project.gram x y := by
  rw [m.density x y hx hy]
  simp only [E,g.trGram,g.obsGram,one_mul,g.index]


theorem obsE (A : δ → δ → ℝ) (i : κ) : g.obs (g.E A) i = g.obs A i := by
  let M := fun i => mat g.Q i
  have DIag : S g.L (fun x => S g.L (fun y => M i x y * (g.tr A * dl y x))) = 0 := by
    have q (x : δ) (hx : x ∈ g.L) :
        S g.L (fun y => M i x y * (g.tr A * dl y x)) = g.tr A * M i x x := by
      rw [S_only g.L g.nodup _ x hx]
      · simp [dl,mul_comm]
      · intro y _ h
        simp [dl,h.symm]
    rw [S_congr g.L _ _ q, S_mul]
    exact (congrArg (g.tr A * ·) (g.trZero i)).trans (mul_zero _)
  have comp (j : κ) :
      S g.L (fun x => S g.L (fun y => M i x y * (g.obs A j * M j x y))) =
        g.obs A j * (if i=j then S g.L (fun _ => (1:ℝ)) else 0) := by
    have q := tr_pair g.L g.nodup g.axes g.Q g.law i j (g.covers i) (g.covers j)
    rw [← q]
    simp only [← S_mul]
    apply S_congr
    intro x _
    apply S_congr
    intro y _
    unfold M
    ring
  have sumM : S g.L (fun x => S g.L (fun y => M i x y *
      S g.axes (fun j => g.obs A j * M j x y))) =
      g.obs A i * S g.L (fun _ => (1:ℝ)) := by
    simp_rw [← S_mul]
    simp_rw [S_comm g.L g.axes]
    simp_rw [comp]
    rw [S_only g.axes g.unique _ i (g.covers i)]
    · simp [← S_mul]
    intro j _ h
    simp [h.symm]
  change S g.L (fun x => S g.L (fun y => M i x y *
    ((g.tr A * dl y x + S g.axes (fun j => g.obs A j * M j x y)) /
      S g.L (fun _ => (1:ℝ))))) = _
  simp only [div_eq_mul_inv,← mul_assoc,← S_mul_r_aux]
  simp only [mul_add,S_add,DIag,sumM,zero_add]
  have hd := g.dim
  field_simp

theorem idem (A : δ → δ → ℝ) : g.E (g.E A) = g.E A := by
  funext i j
  rw [E,g.trE]
  simp only [g.obsE]
  rfl
end Bank

def five : Bank (Fin 5) C3 where
  L := cases3
  dim := by norm_num [cases3,S]
  nodup := by decide
  axes := [0,1,2,3,4]
  unique := by decide
  covers := by decide
  two := ⟨0,1,by decide,by decide,by decide⟩
  Q := axis
  law := axes_questions

theorem packet_chart :
    ∃ m : Bool → Mix five,
      let c := five.parent fair m
      rad c.b = 36/49 ∧ c.v = 4/147 ∧
      c.charge = F (16/21) - F (36/49) := by
  let x : Fin 5 → ℝ := fun i => if i = 0 then 6/7 else 0
  let y : Fin 5 → ℝ := fun i => if i = 1 then √(4/147) else 0
  have rx : rad x = 36/49 := by norm_num [rad,x,ite_pow]
  have ry : rad y = 4/147 := by
    simp only [rad,y,ite_pow,Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 4/147)]
    norm_num
  have hp : ∑ i, x i * y i = 0 := by
    apply Finset.sum_eq_zero
    intro i _
    by_cases h : i = 0
    · simp [x,y,h]
    · simp [x,h]
  obtain ⟨m,h1,h2,h3⟩ := five.sharp x y (by rw [rx,ry];norm_num) hp
  refine ⟨m,?_⟩
  dsimp only
  rw [h1,h2,h3,rx,ry]
  norm_num

#print axioms Mix.ball
#print axioms Mix.preserves
#print axioms Mix.idempotent
#print axioms Bank.image
#print axioms Bank.table_floor
#print axioms Bank.sharp
#print axioms Bank.trE
#print axioms Bank.additive
#print axioms Bank.hom
#print axioms Bank.positive
#print axioms Bank.obsE
#print axioms Bank.idem
#print axioms packet_chart

end
end SpinReceipt
