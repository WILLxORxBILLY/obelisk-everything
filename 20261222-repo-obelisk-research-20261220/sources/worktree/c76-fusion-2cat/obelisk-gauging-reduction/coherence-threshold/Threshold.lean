import Obelisk.Recovery
import ObeliskV6.Analysis.Record.Born
namespace Threshold
noncomputable section
set_option maxHeartbeats 1800000

-- A pure matched line reduced to the mass and real swap overlap
-- of each central pair. Pairs are ±1, ±i, ±j, ±k in that order.
structure State where
  A : ℝ
  B : ℝ
  J : ℝ
  K : ℝ
  a : ℝ
  b : ℝ
  j : ℝ
  k : ℝ
  total : A+B+J+K = 1
  vA : |a| ≤ A
  vB : |b| ≤ B
  vJ : |j| ≤ J
  vK : |k| ≤ K

def e (s : State) := s.J + s.K
def n (s : State) := s.A + s.B
def h (s : State) := s.A + s.b
def g (s : State) := s.a + s.B
def mass (s : State) := 4*s.J*s.K
def coherence (s : State) := Real.sqrt (mass s)
def totalCut (s : State) := 4*(1-s.K)*s.K
def sg (t : Bool) : ℝ := if t then -1 else 1
theorem bounds (s : State) :
    0 ≤ e s ∧ e s ≤ 1 ∧ 0 ≤ mass s ∧ mass s ≤ (e s)^2 ∧
    (h s)^2 ≤ (1-e s)^2 ∧ (g s)^2 ≤ (1-e s)^2 := by
  obtain ⟨aa,ab⟩ := abs_le.mp s.vA
  obtain ⟨ba,bb⟩ := abs_le.mp s.vB
  have u := (abs_nonneg _).trans s.vJ
  have v := (abs_nonneg _).trans s.vK
  have r := s.total
  have hl : |h s| ≤ 1-e s := by rw [abs_le]; unfold h e; constructor <;> linarith
  have gl : |g s| ≤ 1-e s := by rw [abs_le]; unfold g e; constructor <;> linarith
  refine ⟨by unfold e; linarith,by unfold e; linarith,?_,?_,?_,?_⟩
  · unfold mass; positivity
  · unfold mass e; nlinarith [sq_nonneg (s.J-s.K)]
  · nlinarith [sq_abs (h s),abs_nonneg (h s)]
  · nlinarith [sq_abs (g s),abs_nonneg (g s)]
theorem coh_sq (s : State) : (coherence s)^2 = mass s :=
  Real.sq_sqrt (bounds s).2.2.1

-- Four word bits in exactly the order CT.Mask.a,b,s,r.
def amp (s : State) (t a b z r : Bool) : ℝ :=
  (if r then (if a then g s else h s) else (if a then s.a+s.b else n s)) +
    sg z * (if r then (if b then s.J+sg t*s.K else s.j+sg t*s.k)
              else (if b then s.j+s.k else e s))
def prob (s : State) (t a b z r : Bool) :=
  ((amp s t a b z r)^2 + (amp s t a b (z ^^ b) r)^2)/2
def mixed (s : State) (t : Bool) := prob s t false true false true
def tag (s : State) (t : Bool) := prob s t false false true false
def coin (s : State) (t : Bool) := (2*mixed s t + (1-tag s t))/3
theorem formulas (s : State) (t : Bool) :
    mixed s t = (h s)^2 + (e s)^2 - (if t then mass s else 0) ∧
    tag s t = (1-2*e s)^2 := by
  have p : n s = 1-e s := by unfold n e; linarith [s.total]
  cases t <;> constructor <;> simp [mixed,tag,prob,amp,sg,p,e,mass] <;>
    ring
theorem fixed_gap (s : State) :
    mixed s false - mixed s true = (coherence s)^2 := by
  rw [(formulas s false).1,(formulas s true).1,coh_sq]; simp
theorem known_iff (s : State) :
    mixed s false ≠ mixed s true ↔ 0 < s.J ∧ 0 < s.K := by
  have u := (abs_nonneg _).trans s.vJ
  have v := (abs_nonneg _).trans s.vK
  rw [← sub_ne_zero,fixed_gap,coh_sq,mass]
  constructor
  · intro h
    constructor
    · exact lt_of_le_of_ne u (fun a => h (by rw [← a]; ring))
    · exact lt_of_le_of_ne v (fun a => h (by rw [← a]; ring))
  · rintro ⟨i,j⟩
    positivity

abbrev World (c : ℝ) := Bool × {s : State // c^2 ≤ mass s}
def decodes {X Y : Type} (f : X → Y) (t : X → Bool) :=
  ∃ d : {y // ∃ x, f x = y} → Bool, ∀ x, d ⟨f x,x,rfl⟩ = t x
def full {c : ℝ} (x : World c) := prob x.2.val x.1
def one {c : ℝ} (a b z r : Bool) (x : World c) := full x a b z r
def trial {c : ℝ} (x : World c) := coin x.2.val x.1
theorem ranges (c : ℝ) (s : State) (w : c^2 ≤ mass s) :
    (4*c - 2*c^2)/3 ≤ coin s false ∧ coin s true ≤ (2-2*c^2)/3 ∧
    c^2 ≤ mixed s false ∧ mixed s true ≤ 1-c^2 := by
  obtain ⟨p,q,_,m,h1,_⟩ := bounds s
  have a : c ≤ e s := by nlinarith
  unfold coin
  rw [(formulas s false).2,(formulas s true).2,(formulas s false).1,(formulas s true).1]
  simp only [Bool.false_eq_true, ↓reduceIte]
  refine ⟨?_,?_,?_,?_⟩
  · nlinarith [mul_nonneg (sub_nonneg.mpr a) (show 0 ≤ 2-e s-c by linarith),sq_nonneg (h s)]
  · nlinarith
  · nlinarith [sq_nonneg (h s)]
  · nlinarith [mul_nonneg p (sub_nonneg.mpr q)]
theorem exact_margin (c : ℝ) (s u : State) (a : c^2 ≤ mass s) (b : c^2 ≤ mass u) :
    (4*c-2)/3 ≤ coin s false - coin u true := by
  linarith [(ranges c s a).1,(ranges c u b).2.1]

-- Endpoint twins. The same amplitudes up to a character of the word.
def left : State := ⟨1/4,1/4,1/4,1/4,-1/4,-1/4,1/4,1/4,
  by norm_num,by norm_num,by norm_num,by norm_num,by norm_num⟩
def right : State := ⟨1/2,0,1/4,1/4,-1/2,0,1/4,1/4,
  by norm_num,by norm_num,by norm_num,by norm_num,by norm_num⟩
theorem collision : prob left false = prob right true := by
  funext a b z r
  cases a <;> cases b <;> cases z <;> cases r <;>
    norm_num [prob,amp,sg,h,g,n,e,left,right]

theorem obstruction {c : ℝ} (l : 0 ≤ c) (u : c ≤ 1/2) :
    ¬ decodes (@full c) Prod.fst := by
  have p : c^2 ≤ (1/4:ℝ) := by nlinarith
  let x : World c := ⟨false,left,by simpa [mass,left] using p⟩
  let y : World c := ⟨true,right,by simpa [mass,right] using p⟩
  intro d
  exact Bool.false_ne_true ((Obelisk.recovery_iff_constant_on_fibres _ _).mp d x y collision)
theorem robust {c : ℝ} (l : 1/2 < c) : decodes (@trial c) Prod.fst := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  rintro ⟨t,s,p⟩ ⟨v,u,q⟩ he
  change coin s t = coin u v at he
  change t = v
  cases t <;> cases v
  · rfl
  · linarith [exact_margin c s u p q]
  · linarith [exact_margin c u s q p]
  · rfl
theorem threshold {c : ℝ} (l : 0 ≤ c) :
    decodes (@full c) Prod.fst ↔ 1/2 < c := by
  constructor
  · intro p; exact lt_of_not_ge (fun k => obstruction l k p)
  · intro p
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro x y he
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mp (robust p) x y
    exact congrArg (fun f => (2*f false true false true + (1-f false false true false))/3) he

-- Attainment, including a strict one-half decoder that never uses c.
def balanced (c : ℝ) (l : 0 ≤ c) (u : c ≤ 1) (pos : Bool) : State :=
  ⟨(1-c)/2,(1-c)/2,c/2,c/2,
   (if pos then (1-c)/2 else -(1-c)/2),(if pos then (1-c)/2 else -(1-c)/2),
   0,0,by ring,
   by cases pos <;> rw [abs_le] <;> constructor <;> norm_num <;> linarith,
   by cases pos <;> rw [abs_le] <;> constructor <;> norm_num <;> linarith,
   by rw [abs_zero]; linarith,by rw [abs_zero]; linarith⟩
theorem attain (c : ℝ) (l : 0 ≤ c) (u : c ≤ 1) :
    mass (balanced c l u false) = c^2 ∧ mass (balanced c l u true) = c^2 ∧
    coin (balanced c l u false) false - coin (balanced c l u true) true = (4*c-2)/3 := by
  refine ⟨?_,?_,?_⟩ <;> simp [coin,tag,mixed,prob,amp,sg,h,n,e,mass,balanced] <;> ring
theorem decoder (s : State) (p : 1/4 < mass s) (t : Bool) :
    coin s t < 1/2 ↔ t = true := by
  have a := bounds s
  have b : 1/2 < e s := by nlinarith [a.2.2.2.1,a.1]
  unfold coin
  rw [(formulas s t).1,(formulas s t).2]
  cases t
  · simp
    nlinarith [sq_nonneg (h s),mul_nonneg (sub_nonneg.mpr b.le) (sub_nonneg.mpr a.2.1)]
  · simp
    nlinarith [a.2.2.2.2.1]

-- All deterministic words fail up through c^2 = 1/2.
def d : ℝ := Real.sqrt (1/2)
theorem dprop : 0 ≤ d ∧ d ≤ 1 ∧ d^2 = 1/2 := by
  have z : d^2 = 1/2 := Real.sq_sqrt (by norm_num)
  exact ⟨Real.sqrt_nonneg _,by nlinarith,z⟩
def low := balanced d dprop.1 dprop.2.1 false
def high : State :=
  ⟨0,0,(1+d)/2,(1-d)/2,0,0,0,0,by ring,by simp,by simp,
   by rw [abs_zero]; linarith [dprop.1],by rw [abs_zero]; linarith [dprop.2.1]⟩
theorem tight : mass low = 1/2 ∧ mass high = 1/2 := by
  constructor
  · rw [low,(attain d dprop.1 dprop.2.1).1,dprop.2.2]
  · unfold mass high; dsimp; nlinarith [dprop.2.2]
theorem tight_single (a b z r : Bool) :
    prob low false a b z r = prob (if r && b then high else low) true a b z r := by
  cases r <;> cases b <;> cases a <;> cases z <;>
    norm_num [prob,amp,sg,h,g,e,n,low,balanced,high] <;> ring
theorem deterministic {c : ℝ} :
    (∃ a b z r, decodes (@one c a b z r) Prod.fst) ↔ 1/2 < c^2 := by
  constructor
  · rintro ⟨a,b,z,r,f⟩
    by_contra! u
    let x : World c := ⟨false,low,by rw [tight.1]; exact u⟩
    let y : World c := ⟨true,if r && b then high else low,by split <;> simp only [tight.1,tight.2] <;> exact u⟩
    exact Bool.false_ne_true ((Obelisk.recovery_iff_constant_on_fibres _ _).mp f x y (tight_single a b z r))
  · intro k
    refine ⟨false,true,false,true,?_⟩
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    rintro ⟨t,s,p⟩ ⟨v,u,q⟩ he
    change mixed s t = mixed u v at he
    change t = v
    cases t <;> cases v
    · rfl
    · linarith [(ranges c s p).2.2.1,(ranges c u q).2.2.2]
    · linarith [(ranges c u q).2.2.1,(ranges c s p).2.2.2]
    · rfl

-- Total coherence across the original A-cut can be maximal and useless.
def decoy : State := ⟨1/4,1/4,0,1/2,-1/4,-1/4,0,1/2,
  by norm_num,by norm_num,by norm_num,by norm_num,by norm_num⟩
theorem wrong_cut : totalCut decoy = 1 ∧ mass decoy = 0 ∧ prob decoy false = prob decoy true := by
  refine ⟨by norm_num [totalCut,decoy],by norm_num [mass,decoy],?_⟩
  funext a b z r
  cases r <;> cases b <;> cases a <;> cases z <;>
    norm_num [prob,amp,sg,h,g,n,e,decoy]

-- A second, independent promise. A weight floor constrains neutral leakage too.
def Floor (s : State) (m : ℝ) := m ≤ s.A ∧ m ≤ s.B ∧ m ≤ s.J ∧ m ≤ s.K
def flatRead (s : State) (t : Bool) :=
  (mixed s t,prob s t true true false true,prob s t true false false false)
theorem floor_read (s : State) (t : Bool) :
    flatRead s t = ((h s)^2+(s.J+sg t*s.K)^2,(g s)^2+(s.J+sg t*s.K)^2,
      (h s + g s + 2*e s - 1)^2) := by
  have R : h s + g s + 2*e s - 1 = s.a+s.b+e s := by unfold h g e; linarith [s.total]
  rw [R]
  simp [flatRead,mixed,prob,amp,sg]
  constructor <;> ring

theorem compare_side (h₀ e₀ h₁ e₁ D : ℝ)
    (a : 1/3 < e₀) (b : h₀ + e₀ ≤ 1) (d : |D| < e₁ - 1/3)
    (f : e₁ - 2/3 < h₁) (p : h₀^2+e₀^2 = h₁^2+D^2) :
    h₀+e₀ < h₁+e₁ ∧ 2/3 < h₁+e₁ := by
  have w : 0 < h₁ := by
    by_contra! neg
    nlinarith [sq_abs D, abs_nonneg D, mul_nonneg (neg_nonneg.mpr neg) (abs_nonneg D),
      sq_nonneg h₀, show 0 ≤ -h₁ + |D| by linarith [abs_nonneg D],
      show -h₁ + |D| < 1/3 by linarith]
  have u : h₁+e₁ > 1/3 := by linarith [abs_nonneg D]
  have f2 : 2/3 < h₁+e₁ := by
    by_contra! z
    nlinarith [sq_abs D,mul_nonneg w.le (abs_nonneg D),sq_nonneg h₀,abs_nonneg D,
      show h₁+|D| < 1/3 by linarith]
  refine ⟨?_,f2⟩
  by_contra! z
  have r : h₁ + |D| < h₀+e₀-1/3 := by linarith
  nlinarith [sq_abs D,mul_nonneg w.le (abs_nonneg D),sq_nonneg (h₀-e₀),
    mul_nonneg (show 0 ≤ 1-(h₀+e₀) by linarith) (show 0 ≤ (h₀+e₀)/2-1/6 by linarith),
    mul_pos (sub_pos.mpr r) (show 0 < h₀+e₀-1/3+(h₁+|D|) by linarith [abs_nonneg D])]

theorem floor_sep (s u : State) {m : ℝ} (l : 1/6 < m) (p : Floor s m) (q : Floor u m) :
    flatRead s false ≠ flatRead u true := by
  intro eq
  rw [floor_read,floor_read] at eq
  simp only [sg,Bool.false_eq_true,↓reduceIte,one_mul,neg_one_mul,Prod.mk.injEq] at eq
  obtain ⟨x,y,z⟩ := eq
  obtain ⟨_,_,j,k⟩ := p
  obtain ⟨a,b,c,d⟩ := q
  have se : 1/3 < e s := by unfold e; linarith
  have ue : 1/3 < e u := by unfold e; linarith
  have de : |u.J + -u.K| < e u - 1/3 := by rw [abs_lt]; unfold e; constructor <;> linarith
  obtain ⟨sa,sb⟩ := abs_le.mp s.vA
  obtain ⟨sc,sd⟩ := abs_le.mp s.vB
  obtain ⟨ua,_⟩ := abs_le.mp u.vA
  obtain ⟨uc,_⟩ := abs_le.mp u.vB
  have hx := compare_side (h s) (e s) (h u) (e u) _ se
    (by unfold h e; linarith [s.total]) de (by unfold h e; linarith [u.total]) x
  have gy := compare_side (g s) (e s) (g u) (e u) _ se
    (by unfold g e; linarith [s.total]) de (by unfold g e; linarith [u.total]) y
  have r : 0 ≤ h s + g s := by unfold h g; linarith
  have v : 0 ≤ h u + g u := by unfold h g; linarith
  rcases sq_eq_sq_iff_eq_or_eq_neg.mp z with z|z <;> linarith [hx.1,hx.2,gy.1,gy.2]

def edgeL : State := ⟨1/3,1/3,1/6,1/6,-1/3,-1/3,1/6,1/6,
  by norm_num,by norm_num,by norm_num,by norm_num,by norm_num⟩
def edgeR : State := ⟨1/2,1/6,1/6,1/6,-1/2,-1/6,1/6,1/6,
  by norm_num,by norm_num,by norm_num,by norm_num,by norm_num⟩
theorem edge : prob edgeL false = prob edgeR true := by
  funext a b z r
  cases a <;> cases b <;> cases z <;> cases r <;>
    norm_num [prob,amp,sg,h,g,n,e,edgeL,edgeR]
abbrev FW (m : ℝ) := Bool × {s : State // Floor s m}
def menu {m : ℝ} (x : FW m) := prob x.2.val x.1
def three {m : ℝ} (x : FW m) := flatRead x.2.val x.1
theorem floor_threshold (m : ℝ) :
    (decodes (@menu m) Prod.fst ↔ 1/6 < m) ∧ (decodes (@three m) Prod.fst ↔ 1/6 < m) := by
  have h1 : decodes (@menu m) Prod.fst → 1/6 < m := by
    intro f
    by_contra! l
    let x : FW m := ⟨false,edgeL,by unfold Floor edgeL; dsimp; exact ⟨by linarith,by linarith,l,l⟩⟩
    let y : FW m := ⟨true,edgeR,by unfold Floor edgeR; dsimp; exact ⟨by linarith,l,l,l⟩⟩
    exact Bool.false_ne_true ((Obelisk.recovery_iff_constant_on_fibres _ _).mp f x y edge)
  have h2 : 1/6 < m → decodes (@three m) Prod.fst := by
    intro p
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    rintro ⟨t,s,a⟩ ⟨v,u,b⟩ he
    change flatRead s t = flatRead u v at he
    change t = v
    cases t <;> cases v
    · rfl
    · exact (floor_sep s u p a b he).elim
    · exact (floor_sep u s p b a he.symm).elim
    · rfl
  have h3 : decodes (@three m) Prod.fst → decodes (@menu m) Prod.fst := by
    intro f
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro x y he
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mp f x y
    exact congrArg (fun p => (p false true false true,p true true false true,p true false false false)) he
  exact ⟨⟨h1,h3 ∘ h2⟩,⟨h1 ∘ h3,h2⟩⟩

-- Even for a known preparation the whole menu may do more than M.
theorem fixed_menu (s : State) :
    prob s false = prob s true ↔
      mass s = 0 ∧ (s.k = 0 ∨ (h s = 0 ∧ g s = 0)) := by
  constructor
  · intro eq
    have mm : mass s = 0 := by
      rw [← coh_sq,← fixed_gap]
      unfold mixed; rw [eq,sub_self]
    refine ⟨mm,?_⟩
    have f (a z : Bool) := congrFun (congrFun (congrFun (congrFun eq a) false) z) true
    have ss (a : Bool) : (if a then g s else h s)*s.k = 0 := by
      have l := f a false
      have r := f a true
      simp [prob,amp,sg] at l r
      nlinarith
    by_cases k : s.k = 0
    · exact Or.inl k
    · exact Or.inr ⟨(mul_eq_zero.mp (ss false)).resolve_right k,
        (mul_eq_zero.mp (ss true)).resolve_right k⟩
  · rintro ⟨m,w⟩
    unfold mass at m
    have jk : s.j*s.k = 0 := by
      rcases mul_eq_zero.mp m with a|b
      · have j : s.J = 0 := by linarith
        have z := abs_le.mp s.vJ
        rw [show s.j = 0 by linarith [z.1,z.2],zero_mul]
      · have z := abs_le.mp s.vK
        rw [show s.k = 0 by linarith [z.1,z.2],mul_zero]
    have hk : h s*s.k = 0 := by rcases w with w|w <;> simp_all
    have gk : g s*s.k = 0 := by rcases w with w|w <;> simp_all
    funext a b z r
    cases r
    · rfl
    cases b <;> cases a <;> cases z <;> simp [prob,amp,sg] <;> nlinarith

-- The old sector cut can be fixed exactly, even at maximum purity contrast.
def blind (w : ℝ) (p : 0 ≤ w) (q : w ≤ 1) : State :=
  ⟨(1-w)/2,(1-w)/2,0,w,-(1-w)/2,-(1-w)/2,0,w,by ring,
   by rw [abs_le]; constructor <;> linarith,by rw [abs_le]; constructor <;> linarith,
   by simp, by rw [abs_of_nonneg p]⟩
theorem all_populations (w : ℝ) (p : 0 ≤ w) (q : w ≤ 1) :
    totalCut (blind w p q) = 4*(1-w)*w ∧
    prob (blind w p q) false = prob (blind w p q) true ∧
    ∀ a b z r, amp (blind w p q) true a b z r = sg r * amp (blind w p q) false a b z r := by
  refine ⟨rfl,(fixed_menu _).mpr ?_,?_⟩
  · refine ⟨by simp [mass,blind],Or.inr ⟨?_,?_⟩⟩ <;> simp [h,g,blind] <;> ring
  · intro a b z r
    cases r <;> cases a <;> cases b <;> cases z <;>
      simp [amp,sg,blind,h,g,n,e] <;> ring

-- Uniform populations. Integer amplitudes have denominator 4.
abbrev Query := Bool × Bool × Bool × Bool
def readQ (s : State) (t : Bool) (u : Query) := prob s t u.1 u.2.1 u.2.2.1 u.2.2.2
abbrev V := Int × Int × Int × Int
def ex (i : Fin 5) (t : Bool) : V :=
  match i.val with
  | 0 => if t then (1,1,-1,-1) else (-1,-1,-1,-1)
  | 1 => if t then (1,-1,-1,-1) else (-1,1,-1,-1)
  | 2 => if t then (-1,1,0,0) else (-1,1,-1,1)
  | 3 => if t then (-1,1,-1,-1) else (1,-1,-1,-1)
  | _ => if t then (1,1,-1,1) else (-1,-1,-1,1)
def ok (x : Int) : Prop := -1 ≤ x ∧ x ≤ 1
instance (x : Int) : Decidable (ok x) := by unfold ok; infer_instance
theorem valid : ∀ i t, let v := ex i t;
                        ok v.1 ∧ ok v.2.1 ∧ ok v.2.2.1 ∧ ok v.2.2.2 := by decide +kernel
theorem real_ok (x : Int) (h : ok x) : |(x : ℝ)/4| ≤ 1/4 := by
  have a : (-1:ℝ) ≤ x := by exact_mod_cast h.1
  have b : (x:ℝ) ≤ 1 := by exact_mod_cast h.2
  rw [abs_le]; constructor <;> linarith
def uniform (i : Fin 5) (t : Bool) : State :=
  let v := ex i t;
  ⟨1/4,1/4,1/4,1/4,v.1/4,v.2.1/4,v.2.2.1/4,v.2.2.2/4,by norm_num,
    real_ok _ (valid i t).1,real_ok _ (valid i t).2.1,real_ok _ (valid i t).2.2.1,
    real_ok _ (valid i t).2.2.2⟩
def iq (i : Fin 5) (t : Bool) (u : Query) (z : Bool) : Int :=
  let v := ex i t;
  let a := u.1
  let b := u.2.1
  let r := u.2.2.2
  (if r then (if a then v.1+1 else 1+v.2.1) else (if a then v.1+v.2.1 else 2)) +
    (if z then -1 else 1) * (if r then
      (if b then 1+(if t then -1 else 1) else v.2.2.1+(if t then -1 else 1)*v.2.2.2)
      else (if b then v.2.2.1+v.2.2.2 else 2))
def scaled (i : Fin 5) (t : Bool) (u : Query) : Int :=
  (iq i t u u.2.2.1)^2 + (iq i t u (u.2.2.1 ^^ u.2.1))^2
theorem iq_amp (i : Fin 5) (t : Bool) (u : Query) (z : Bool) :
    (iq i t u z : ℝ) = 4 * amp (uniform i t) t u.1 u.2.1 z u.2.2.2 := by
  rcases u with ⟨a,b,s,r⟩
  cases a <;> cases b <;> cases r <;> cases z <;> cases t <;> simp [iq,amp,sg,h,g,n,e,uniform]
  all_goals ring
theorem scale_read (i : Fin 5) (t : Bool) (u : Query) :
    readQ (uniform i t) t u = (scaled i t u : ℝ)/32 := by
  unfold scaled readQ prob
  push_cast
  rw [iq_amp,iq_amp]
  ring
def first (u : Query) : Int :=
  if u.1 || u.2.1 || u.2.2.2 then 8 else if u.2.2.1 then 0 else 32
set_option maxHeartbeats 12000000 in
theorem cover : ∀ a b z r d f j k : Bool, ∃ i : Fin 5,
    scaled i false (a,b,z,r) = first (a,b,z,r) ∧
    scaled i true (a,b,z,r) = first (a,b,z,r) ∧
    scaled i false (d,f,j,k) = scaled i true (d,f,j,k) := by decide +kernel
theorem adaptive_two (u : Query) (next : ℝ → Query) :
    ∃ i : Fin 5, readQ (uniform i false) false u = readQ (uniform i true) true u ∧
      readQ (uniform i false) false (next (readQ (uniform i false) false u)) =
      readQ (uniform i true) true (next (readQ (uniform i true) true u)) := by
  let v := next ((first u : ℝ)/32)
  obtain ⟨i,a,b,c⟩ := cover u.1 u.2.1 u.2.2.1 u.2.2.2 v.1 v.2.1 v.2.2.1 v.2.2.2
  change scaled i false u = first u at a
  change scaled i true u = first u at b
  change scaled i false v = scaled i true v at c
  refine ⟨i,?_⟩
  simp only [scale_read,a,b]
  exact ⟨True.intro,congrArg (fun n : Int => (n:ℝ)/32) c⟩

-- Background amplitude budget D, in the same units as coherence.
def background (s : State) := (h s)^2 + (s.J-s.K)^2
theorem background_law (s : State) :
    mixed s false = background s + mass s ∧ mixed s true = background s := by
  rw [(formulas s false).1,(formulas s true).1]
  simp [background,e,mass]
  constructor <;> ring
def family (c : ℝ) (l : 0 ≤ c) (u : c ≤ 1/2) (w : Bool) : State :=
  let A := if w then 1/2 else (1-c)/2
  let B := if w then 1/2-c else (1-c)/2
  ⟨A,B,c/2,c/2,-A,-B,c/2,c/2,
   by cases w <;> simp [A,B] <;> ring,
   by cases w <;> simp only [A] <;> rw [abs_le] <;> constructor <;> norm_num; linarith,
   by cases w <;> simp only [B] <;> rw [abs_le] <;> constructor <;> norm_num <;> linarith,
   by rw [abs_of_nonneg (by linarith)],by rw [abs_of_nonneg (by linarith)]⟩
theorem family_budget (c : ℝ) (l : 0 ≤ c) (u : c ≤ 1/2) (w : Bool) :
    mass (family c l u w) = c^2 ∧
    background (family c l u w) = if w then c^2 else 0 := by
  cases w <;> constructor <;> simp [family,background,h,mass] <;> ring
theorem family_collision (c : ℝ) (l : 0 ≤ c) (u : c ≤ 1/2) :
    prob (family c l u false) false = prob (family c l u true) true := by
  funext a b z r
  cases a <;> cases b <;> cases z <;> cases r <;>
    simp [family,prob,amp,sg,n,h,g,e] <;> ring
abbrev BW (c D : ℝ) := Bool × {s : State // c^2 ≤ mass s ∧ background s ≤ D^2}
def budgetMenu {c D : ℝ} (x : BW c D) := prob x.2.val x.1
theorem tradeoff {c D : ℝ} (l : 0 ≤ c) (d : 0 ≤ D) :
    decodes (@budgetMenu c D) Prod.fst ↔ 1/2 < c ∨ D < c := by
  constructor
  · intro f
    by_contra! bad
    let L := family c l bad.1 false
    let R := family c l bad.1 true
    have leftBudget : c^2 ≤ mass L ∧ background L ≤ D^2 := by
      dsimp only [L]
      rw [(family_budget c l bad.1 false).1,(family_budget c l bad.1 false).2]
      simp [sq_nonneg]
    have rightBudget : c^2 ≤ mass R ∧ background R ≤ D^2 := by
      dsimp only [R]
      rw [(family_budget c l bad.1 true).1,(family_budget c l bad.1 true).2]
      simp only [↓reduceIte,le_refl,true_and]
      nlinarith [bad.2]
    let x : BW c D := ⟨false,L,leftBudget⟩
    let y : BW c D := ⟨true,R,rightBudget⟩
    exact Bool.false_ne_true ((Obelisk.recovery_iff_constant_on_fibres _ _).mp f x y
      (family_collision c l bad.1))
  · intro w
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    rintro ⟨t,s,a,b⟩ ⟨v,r,p,q⟩ eq
    change prob s t = prob r v at eq
    change t = v
    rcases w with k|k
    · exact (Obelisk.recovery_iff_constant_on_fibres _ _).mp ((threshold l).mpr k)
        (⟨t,s,a⟩ : World c) (⟨v,r,p⟩ : World c) eq
    have hq : mixed s t = mixed r v := by unfold mixed; rw [eq]
    have gd : D^2 < c^2 := by nlinarith
    cases t <;> cases v
    · rfl
    · linarith [(ranges c s a).2.2.1,(background_law r).2]
    · linarith [(ranges c r p).2.2.1,(background_law s).2]
    · rfl

def asymmetric (c : ℝ) (p : 0 ≤ c) (q : c ≤ 1) : State :=
  ⟨0,0,(1+c)/2,(1-c)/2,0,0,0,0,by ring,by simp,by simp,
   by rw [abs_zero]; linarith,by rw [abs_zero]; linarith⟩
def singleB {c D : ℝ} (a b z r : Bool) (x : BW c D) := budgetMenu x a b z r
theorem single_tradeoff {c D : ℝ} (p : 0 ≤ c) (d : 0 ≤ D) :
    (∃ a b z r, decodes (@singleB c D a b z r) Prod.fst) ↔ 1/2 < c^2 ∨ D < c := by
  constructor
  · rintro ⟨a,b,z,r,f⟩
    by_contra! bad
    have q : c ≤ 1 := by nlinarith [bad.1]
    let s := balanced c p q false
    let u := asymmetric c p q
    have L : c^2 ≤ mass s ∧ background s ≤ D^2 := by
      have k : background s = 0 := by unfold background h s balanced; dsimp; ring
      exact ⟨le_of_eq (attain c p q).1.symm, k.le.trans (sq_nonneg _)⟩
    have R : c^2 ≤ mass u ∧ background u ≤ D^2 := by
      unfold background mass h u asymmetric; dsimp
      constructor <;> nlinarith [bad.1,bad.2]
    let x : BW c D := ⟨false,s,L⟩
    let y : BW c D := ⟨true,if r && b then u else s,by split; exact R; exact L⟩
    have k : prob s false a b z r = prob (if r && b then u else s) true a b z r := by
      cases r <;> cases b <;> cases a <;> cases z <;>
        simp [s,u,prob,amp,sg,h,g,e,n,balanced,asymmetric] <;> ring
    exact Bool.false_ne_true ((Obelisk.recovery_iff_constant_on_fibres _ _).mp f x y k)
  · intro w
    refine ⟨false,true,false,true,?_⟩
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    rintro ⟨t,s,a,b⟩ ⟨v,u,r,q⟩ eq
    change mixed s t = mixed u v at eq
    change t = v
    have sep : ∀ S U : State, c^2 ≤ mass S → c^2 ≤ mass U → background U ≤ D^2 →
        mixed U true < mixed S false := by
      intro S U hs hu g
      rcases w with w|w
      · linarith [(ranges c S hs).2.2.1,(ranges c U hu).2.2.2]
      · nlinarith [(ranges c S hs).2.2.1,(background_law U).2]
    cases t <;> cases v
    · rfl
    · exact (ne_of_gt (sep s u a r q) eq).elim
    · exact (ne_of_lt (sep u s r a b) eq).elim
    · rfl
-- Audit
end
end Threshold
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Threshold.bounds
#print axioms Threshold.coh_sq
#print axioms Threshold.formulas
#print axioms Threshold.fixed_gap
#print axioms Threshold.known_iff
#print axioms Threshold.ranges
#print axioms Threshold.exact_margin
#print axioms Threshold.collision
#print axioms Threshold.obstruction
#print axioms Threshold.robust
#print axioms Threshold.threshold
#print axioms Threshold.attain
#print axioms Threshold.decoder
#print axioms Threshold.dprop
#print axioms Threshold.tight
#print axioms Threshold.tight_single
#print axioms Threshold.deterministic
#print axioms Threshold.wrong_cut
#print axioms Threshold.floor_read
#print axioms Threshold.compare_side
#print axioms Threshold.floor_sep
#print axioms Threshold.edge
#print axioms Threshold.floor_threshold
#print axioms Threshold.fixed_menu
#print axioms Threshold.all_populations
#print axioms Threshold.valid
#print axioms Threshold.real_ok
#print axioms Threshold.iq_amp
#print axioms Threshold.scale_read
#print axioms Threshold.cover
#print axioms Threshold.adaptive_two
#print axioms Threshold.background_law
#print axioms Threshold.family_budget
#print axioms Threshold.family_collision
#print axioms Threshold.tradeoff
#print axioms Threshold.single_tradeoff
