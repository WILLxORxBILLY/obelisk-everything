import Obelisk
import Weights

/-! Which continuation law is fixed by the relational record?
    All words here record changes in the three-position exchange of Futures.
    No names or counts of the moves realising a word are reported. -/

namespace Sharing

open Futures Weights
set_option autoImplicit false
noncomputable section

abbrev A : Word := [false,false]
abbrev B : Word := [true,true]
abbrev C : Word := [false,true]
abbrev D : Word := [true,false]

-- One question per possible suffix. Joining arbitrary further questions
-- tests whether a difference survives every subsequent use of the record.
def edge (i j : Word) := j = i

theorem guarded (h k : Word) :
    ObeliskSearch.SameFuture edge (future h) (future k) ↔ future h = future k := by
  have irr : ObeliskSearch.Irredundant edge :=
    fun _ j n => ⟨j, rfl, fun e => n (Eq.symm e)⟩
  rw [ObeliskSearch.memory_iff irr]
  simp only [ObeliskSearch.Hit,edge,exists_eq_left,funext_iff,eq_iff_iff]

theorem merge :
    ObeliskSearch.SameFuture edge (future A) (future B) ∧
    ∀ v : Word, future (A ++ v) = future (B ++ v) := by
  have eq : future A = future B :=
    (histories (by simp [lang,admissible,next]) (by simp [lang,admissible,next])).mpr rfl
  refine ⟨(guarded _ _).mpr eq, fun v => ?_⟩
  funext w
  simpa only [future,List.append_assoc] using congrFun eq (v ++ w)

-- Kernel on positive-mass prefixes, used only there.
def condLaw (u : W) (h : Word) : W := fun w => u (h ++ w) / u h
def shared (u : W) := condLaw u A = condLaw u B

def blend (p q t : ℝ) : W :=
  fun w => t * run p false w + (1-t) * run q false w

theorem blendLaw {p q t : ℝ} (hp : 0 < p) (hp' : p < 1) (hq : 0 < q)
    (hq' : q < 1) (ht : 0 < t) (ht' : t < 1) :
    Law (blend p q t) ∧ faithful (blend p q t) := by
  have a := lawful hp hp'
  have b := lawful hq hq'
  have s : 0 < 1-t := by linarith
  refine ⟨⟨?_,fun w => ?_,fun w => ?_,fun w bad => ?_⟩,fun w => ?_⟩
  · simp [blend,run]
  · exact add_nonneg (mul_nonneg ht.le (a.nonneg w)) (mul_nonneg s.le (b.nonneg w))
  · unfold blend
    rw [a.split w,b.split w]
    ring
  · simp [blend,a.dead w bad,b.dead w bad]
  · by_cases good : lang false w
    · exact iff_of_true (add_pos (mul_pos ht ((bounds hp hp' _ w).2.mpr good))
        (mul_pos s ((bounds hq hq' _ w).2.mpr good))) good
    · simp [blend,good,a.dead w good,b.dead w good]

-- A single next event detects every nondegenerate two-component mixture.
theorem determinant (p q t : ℝ) :
    blend p q t A * blend p q t (B ++ [true]) -
    blend p q t (A ++ [true]) * blend p q t B =
      t * (1-t) * (p-q)^2 * (1-p*q) := by
  simp [blend,A,B,run,price,next]
  ring

theorem blendShared {p q t : ℝ} (hp : 0 < p) (hp' : p < 1) (hq : 0 < q)
    (hq' : q < 1) (ht : 0 < t) (ht' : t < 1) :
    shared (blend p q t) ↔ p = q := by
  constructor
  · intro eq
    have f := (blendLaw hp hp' hq hq' ht ht').2
    have a := ((f A).mpr (by simp [lang,next,admissible])).ne'
    have b := ((f B).mpr (by simp [lang,next,admissible])).ne'
    have e := (div_eq_div_iff a b).mp (congrFun eq [true])
    by_contra n
    have z : 0 < t * (1-t) * (p-q)^2 * (1-p*q) :=
      mul_pos (mul_pos (mul_pos ht (by linarith)) (sq_pos_of_ne_zero (sub_ne_zero.mpr n)))
        (by nlinarith)
    rw [← determinant] at z
    linarith
  · rintro rfl
    have eq : blend p p t = run p false := by funext w; unfold blend; ring
    rw [eq]
    exact funext (predicts hp hp' (by simp [lang,next,admissible])
      (by simp [lang,next,admissible]) ((guarded A B).mp merge.1))

def rival := blend (1/4) (3/4) (1/2)

theorem differentPredictions :
    Law rival ∧ faithful rival ∧ ¬ shared rival ∧
    condLaw rival A [true] = 3/10 ∧ condLaw rival B [true] = 5/8 := by
  have f : Law rival ∧ faithful rival := blendLaw (by norm_num) (by norm_num)
    (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have n : ¬ shared rival := by
    rw [rival,blendShared (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num) (by norm_num)]
    norm_num
  refine ⟨f.1,f.2,n,?_⟩
  norm_num [rival,blend,condLaw,A,B,run,price,next]

theorem homogeneous :
    let u := run (1/2) false
    Law u ∧ faithful u ∧ predictive u ∧ shared u ∧
    u A = 1/4 ∧ u B = 1/2 ∧ ∀ w, u (B ++ w) = 2 * u (A ++ w) := by
  dsimp only
  have f := (freeParameter (run (1/2) false)).mpr ⟨1/2,by norm_num,by norm_num,rfl⟩
  refine ⟨f.1,f.2.1,f.2.2,?_,?_,?_,?_⟩
  · exact funext (predicts (by norm_num) (by norm_num) (by simp [lang,next,admissible])
      (by simp [lang,next,admissible]) ((guarded A B).mp merge.1))
  · norm_num [A,run,price,next]
  · norm_num [B,run,price,next]
  · intro w
    rw [chain,chain]
    norm_num [A,B,run,price,next,finish]
    ring

-- Vary only a split, keeping each response fixed. No trial or re-preparation
-- of the system is needed for this identity between candidate laws.
def output {I : Type} (a b : I → ℝ) (x : ℝ) := fun i => x*a i + (1-x)*b i

theorem invisibleIff {I : Type} (a b : I → ℝ) {x y : ℝ} (ne : x ≠ y) :
    output a b x = output a b y ↔ a = b := by
  constructor
  · intro eq
    funext i
    have e := congrFun eq i
    unfold output at e
    have z : (x-y)*(a i-b i) = 0 := by linarith
    exact sub_eq_zero.mp ((mul_eq_zero.mp z).resolve_left (sub_ne_zero.mpr ne))
  · rintro rfl
    funext i
    unfold output
    ring

def history (b : Bool) := if b then B else A
def supportRecord (b : Bool) := future (history b)
def prediction (b : Bool) := condLaw rival (history b)

theorem supportRepair :
    ¬ Native.Rec supportRecord prediction ∧
    (∀ (Z : Type) (tag : Bool → Z),
      Native.Rec (fun b => (supportRecord b,tag b)) prediction ↔ tag false ≠ tag true) ∧
    Native.Rec (fun b => (supportRecord b,b)) prediction := by
  have e : supportRecord false = supportRecord true := (guarded A B).mp merge.1
  have n : prediction false ≠ prediction true := differentPredictions.2.2.1
  refine ⟨fun recov => n ((Obelisk.recovery_iff_constant_on_fibres _ _).mp recov _ _ e),
    fun Z tag => ?_,⟨fun z => prediction z.val.2,fun _ => rfl⟩⟩
  unfold Native.Rec
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun h t => n (h _ _ (Prod.ext e t))
  · intro ne i j eq
    have h := (Prod.mk.inj eq).2
    cases i <;> cases j
    · rfl
    · exact (ne h).elim
    · exact (ne h.symm).elim
    · rfl

-- Pool the two returns to P. Keep the mass at T separately, with every
-- subsequent suffix in both cases. 10 and every extension of it are illegal.
def pool (u : W) : W := fun w => u (A ++ w) + u (B ++ w)
def record (u : W) : W × W := (pool u,fun w => u (C ++ w))
def share (u : W) : ℝ := u A / pool u []

theorem positive {u : W} (f : faithful u) :
    0 < u A ∧ 0 < u B ∧ 0 < u C ∧ 0 < pool u [] := by
  have a : 0 < u A := (f _).mpr (by simp [lang,admissible,next])
  have b : 0 < u B := (f _).mpr (by simp [lang,admissible,next])
  have c : 0 < u C := (f _).mpr (by simp [lang,admissible,next])
  exact ⟨a,b,c,add_pos a b⟩

theorem shareBounds {u : W} (f : faithful u) : 0 < share u ∧ share u < 1 := by
  obtain ⟨a,b,_,s⟩ := positive f
  refine ⟨div_pos a s,(div_lt_iff₀ s).mpr ?_⟩
  change u A < 1 * (u A + u B)
  linarith

-- The common response, if it exists, is computed from the pooled record.
theorem forcedResponse {u : W} (f : faithful u) :
    shared u ↔ condLaw u A = (fun w => pool u w / pool u []) := by
  obtain ⟨a,b,_,s⟩ := positive f
  unfold shared
  rw [funext_iff,funext_iff]
  apply forall_congr'
  intro w
  unfold condLaw
  rw [div_eq_div_iff a.ne' b.ne',div_eq_div_iff a.ne' s.ne']
  change _ ↔ u (A ++ w) * (u A + u B) = (u (A ++ w) + u (B ++ w)) * u A
  constructor <;> intro h <;> linarith

theorem impossible {u : W} (l : Law u) (w : Word) : u (D ++ w) = 0 := by
  apply l.dead
  simp [lang,admissible,next]

theorem branches {u : W} (l : Law u) :
    u [false] = u A + u C ∧ u [true] = u B ∧ pool u [] + u C = 1 := by
  have a : u [false] = u A + u C := l.split [false]
  have b : u [true] = u B := (forcedStep l [true] rfl).2.symm
  have z : 1 = u [false] + u [true] := l.unit.symm.trans (l.split [])
  refine ⟨a,b,?_⟩
  change u A + u B + u C = 1
  linarith

-- There is no new tail law in this definition. Both tails are obtained
-- directly from the input law, which may have arbitrary dependence on history.
def liftSplit (u : W) (x : ℝ) : W
  | [] => 1
  | [false] => x * pool u [] + u C
  | [true] => (1-x) * pool u []
  | false::false::w => x * pool u w
  | false::true::w => u (C ++ w)
  | true::false::_ => 0
  | true::true::w => (1-x) * pool u w

theorem poolSplit {u : W} (l : Law u) (w : Word) :
    pool u w = pool u (w ++ [false]) + pool u (w ++ [true]) := by
  unfold pool
  rw [l.split (A ++ w),l.split (B ++ w)]
  simp only [List.append_assoc]
  ring

theorem liftCoherent {u : W} (l : Law u) (x : ℝ) (w : Word) :
    liftSplit u x w = liftSplit u x (w ++ [false]) + liftSplit u x (w ++ [true]) := by
  match w with
  | [] =>
    change 1 = (x * pool u [] + u C) + (1-x) * pool u []
    linarith [(branches l).2.2]
  | [false] => rfl
  | [true] => exact (zero_add _).symm
  | false::false::w => exact (congrArg (x * ·) (poolSplit l w)).trans (mul_add _ _ _)
  | true::true::w => exact (congrArg ((1-x) * ·) (poolSplit l w)).trans (mul_add _ _ _)
  | true::false::_ => exact (zero_add _).symm
  | false::true::w => exact l.split (C ++ w)

theorem poolBounds {u : W} (l : Law u) (f : faithful u) (w : Word) :
    0 ≤ pool u w ∧ (0 < pool u w ↔ lang false w) := by
  have a : 0 < u (A ++ w) ↔ lang false w := by
    rw [f]
    simp [lang,admissible,next]
  have b : 0 < u (B ++ w) ↔ lang false w := by
    rw [f]
    simp [lang,admissible,next]
  refine ⟨add_nonneg (l.nonneg _) (l.nonneg _),?_,fun h =>
    add_pos (a.mpr h) (b.mpr h)⟩
  intro h
  by_contra bad
  unfold pool at h
  linarith [le_of_not_gt (a.not.mpr bad),le_of_not_gt (b.not.mpr bad)]

theorem liftBounds {u : W} (l : Law u) (f : faithful u) {x : ℝ}
    (hx : 0 < x) (hy : x < 1) (w : Word) :
    0 ≤ liftSplit u x w ∧ (0 < liftSplit u x w ↔ lang false w) := by
  have s : 0 < 1-x := by linarith
  obtain ⟨_,_,c,p⟩ := positive f
  match w with
  | [] => exact ⟨zero_le_one,iff_of_true zero_lt_one trivial⟩
  | [false] =>
    have h := add_pos (mul_pos hx p) c
    exact ⟨h.le,iff_of_true h (by simp [lang,admissible])⟩
  | [true] =>
    have h := mul_pos s p
    exact ⟨h.le,iff_of_true h (by simp [lang,admissible])⟩
  | false::false::w =>
    exact ⟨mul_nonneg hx.le (poolBounds l f w).1,
      (mul_pos_iff_of_pos_left hx).trans ((poolBounds l f w).2.trans
        (by simp [lang,admissible,next]))⟩
  | true::true::w =>
    exact ⟨mul_nonneg s.le (poolBounds l f w).1,
      (mul_pos_iff_of_pos_left s).trans ((poolBounds l f w).2.trans
        (by simp [lang,admissible,next]))⟩
  | true::false::_ => simp [liftSplit,lang,admissible,next]
  | false::true::w => exact ⟨l.nonneg (C ++ w),f (C ++ w)⟩

theorem liftLaw {u : W} (l : Law u) (f : faithful u) {x : ℝ}
    (hx : 0 < x) (hy : x < 1) :
    Law (liftSplit u x) ∧ faithful (liftSplit u x) := by
  have b := liftBounds l f hx hy
  refine ⟨⟨rfl,fun w => (b w).1,liftCoherent l x,?_⟩,fun w => (b w).2⟩
  intro w bad
  exact le_antisymm (le_of_not_gt ((b w).2.not.mpr bad)) (b w).1

theorem liftRecord (u : W) (x : ℝ) : record (liftSplit u x) = record u := by
  refine Prod.ext (funext fun w => ?_) rfl
  change x * pool u w + (1-x) * pool u w = pool u w
  ring

theorem liftShare {u : W} (f : faithful u) (x : ℝ) : share (liftSplit u x) = x := by
  have e : pool (liftSplit u x) = pool u := congrArg Prod.fst (liftRecord u x)
  unfold share
  rw [e,div_eq_iff (positive f).2.2.2.ne']
  rfl

theorem liftShared {u : W} (f : faithful u) {x : ℝ} (hx : 0 < x) (hy : x < 1) :
    shared (liftSplit u x) := by
  have s : 0 < 1-x := by linarith
  have p := (positive f).2.2.2
  funext w
  change x * pool u w / (x * pool u []) = (1-x) * pool u w / ((1-x) * pool u [])
  rw [div_eq_div_iff (mul_pos hx p).ne' (mul_pos s p).ne']
  ring

-- Converse. If a law has identical branch predictions, the entire law
-- is recovered by multiplying the pooled response by the root share.
theorem reconstruct {u : W} (l : Law u) (f : faithful u) (e : shared u) :
    liftSplit u (share u) = u := by
  have a (w : Word) : share u * pool u w = u (A ++ w) := by
    have s := (positive f).2.2.2
    have z := (div_eq_div_iff (positive f).1.ne' s.ne').mp
      (congrFun ((forcedResponse f).mp e) w)
    unfold share
    rw [div_mul_eq_mul_div,div_eq_iff s.ne']
    exact (mul_comm _ _).trans z.symm
  have b (w : Word) : (1-share u) * pool u w = u (B ++ w) := by
    rw [sub_mul,one_mul,a]
    exact add_sub_cancel_left _ _
  funext w
  match w with
  | [] => exact l.unit.symm
  | [false] => exact (congrArg (· + u C) (a [])).trans (branches l).1.symm
  | [true] => exact (b []).trans (branches l).2.1.symm
  | false::false::w => exact a w
  | true::true::w => exact b w
  | false::true::_ => rfl
  | true::false::w => exact (impossible l w).symm

theorem liftDepends {u v : W} (e : record v = record u) (x : ℝ) :
    liftSplit v x = liftSplit u x := by
  have a : pool v = pool u := congrArg Prod.fst e
  have b (w : Word) : v (C ++ w) = u (C ++ w) := congrFun (congrArg Prod.snd e) w
  have c : v C = u C := b []
  funext w
  match w with
  | [] => rfl
  | [false] => simp only [liftSplit,a,c]
  | [true] => simp only [liftSplit,a]
  | false::false::_ => simp only [liftSplit,a]
  | true::true::_ => simp only [liftSplit,a]
  | false::true::w => exact b w
  | true::false::_ => rfl

theorem classification {u : W} (l : Law u) (f : faithful u) (v : W) :
    (Law v ∧ faithful v ∧ record v = record u ∧ shared v) ↔
      ∃! x : ℝ, 0 < x ∧ x < 1 ∧ v = liftSplit u x := by
  constructor
  · rintro ⟨lv,fv,e,h⟩
    refine ⟨share v,⟨(shareBounds fv).1,(shareBounds fv).2,
      (reconstruct lv fv h).symm.trans (liftDepends e _)⟩,?_⟩
    rintro y ⟨_,_,rfl⟩
    exact (liftShare f y).symm
  · rintro ⟨x,⟨a,b,rfl⟩,_⟩
    exact ⟨(liftLaw l f a b).1,(liftLaw l f a b).2,liftRecord u x,liftShared f a b⟩

-- Test just the next bit, but allow every common legal intervening word.
def nextTest (u : W) (h w : Word) := condLaw u (h ++ w) [true]

theorem recursiveTest {u : W} (l : Law u) (f : faithful u) :
    shared u ↔ ∀ w, lang false w → nextTest u A w = nextTest u B w := by
  obtain ⟨a,b,_,_⟩ := positive f
  have posA (w : Word) (ok : lang false w) : 0 < u (A ++ w) := by
    rw [f]
    simpa [lang,admissible,next] using ok
  have posB (w : Word) (ok : lang false w) : 0 < u (B ++ w) := by
    rw [f]
    simpa [lang,admissible,next] using ok
  have cross : shared u ↔ ∀ w, u (A ++ w)*u B = u (B ++ w)*u A := by
    unfold shared
    rw [funext_iff]
    exact forall_congr' fun _ => div_eq_div_iff a.ne' b.ne'
  rw [cross]
  constructor
  · intro h w ok
    have z := h (w ++ [true])
    rw [← List.append_assoc,← List.append_assoc] at z
    apply (div_eq_div_iff (posA w ok).ne' (posB w ok).ne').mpr
    apply mul_right_cancel₀ b.ne'
    calc
      _ = u (A ++ w ++ [true])*u B*u (B ++ w) := by ring
      _ = u (B ++ w ++ [true])*u A*u (B ++ w) := by rw [z]
      _ = u (B ++ w ++ [true])*(u (A ++ w)*u B) := by rw [h w]; ring
      _ = _ := by ring
  · intro test w
    induction w using List.reverseRecOn with
    | nil => simp [mul_comm]
    | append_singleton w c ih =>
      rw [← List.append_assoc,← List.append_assoc]
      by_cases ok : lang false w
      · have z := (div_eq_div_iff (posA w ok).ne' (posB w ok).ne').mp (test w ok)
        have step : u (A ++ w ++ [true])*u B = u (B ++ w ++ [true])*u A := by
          apply mul_right_cancel₀ (posB w ok).ne'
          calc
            _ = u (A ++ w ++ [true])*u (B ++ w)*u B := by ring
            _ = u (B ++ w ++ [true])*u (A ++ w)*u B := by rw [z]
            _ = u (B ++ w ++ [true])*(u (B ++ w)*u A) := by rw [← ih]; ring
            _ = _ := by ring
        cases c
        · rw [l.split (A ++ w),l.split (B ++ w)] at ih
          linarith
        · exact step
      · have deadA : ¬ lang false (A ++ w ++ [c]) :=
          fun h => ok (by simpa [lang,admissible,next] using (concat _ _ _).mp h |>.1)
        have deadB : ¬ lang false (B ++ w ++ [c]) :=
          fun h => ok (by simpa [lang,admissible,next] using (concat _ _ _).mp h |>.1)
        rw [l.dead _ deadA,l.dead _ deadB,zero_mul,zero_mul]

-- If even a *local* change in the hidden mixing fraction has no consequence
-- at any common suffix, equality of the entire conditional laws follows.
theorem localInvariance {u : W} (l : Law u) (f : faithful u) {x y : ℝ} (ne : x ≠ y) :
    let a := fun w : {w : Word // lang false w} => nextTest u A w.val
    let b := fun w : {w : Word // lang false w} => nextTest u B w.val
    output a b x = output a b y ↔ shared u := by
  dsimp only
  rw [invisibleIff _ _ ne,recursiveTest l f]
  exact ⟨fun e w ok => congrFun e ⟨w,ok⟩,fun h => funext fun w => h w.val w.property⟩

-- Even granting the exact two conditional future distributions in addition
-- to both endpoint masses and all their extensions cannot reveal the split.
abbrev Split := {x : ℝ // 0 < x ∧ x < 1}
def equalSplit : Split := ⟨1/2,by norm_num,by norm_num⟩
def otherSplit : Split := ⟨1/3,by norm_num,by norm_num⟩
def read (u : W) (x : Split) :=
  let v := liftSplit u x.val
  (record v, condLaw v A, condLaw v B)
def weight (u : W) (x : Split) := liftSplit u x.val A
def balanced (u : W) (x : Split) : Bool := decide (liftSplit u x.val A = liftSplit u x.val B)

theorem readFormula {u : W} (l : Law u) (f : faithful u) (x : Split) :
    read u x = (record u, (fun w => pool u w / pool u []), (fun w => pool u w / pool u [])) := by
  have fx := (liftLaw l f x.property.1 x.property.2).2
  have e := liftShared f x.property.1 x.property.2
  have h := (forcedResponse fx).mp e
  have z : pool (liftSplit u x.val) = pool u := congrArg Prod.fst (liftRecord u x.val)
  rw [z] at h
  exact Prod.ext (liftRecord _ _) (Prod.ext h (e.symm.trans h))

theorem weightInjective {u : W} (f : faithful u) : Function.Injective (weight u) := by
  intro x y eq
  apply Subtype.ext
  exact mul_right_cancel₀ (positive f).2.2.2.ne' eq

theorem balanceIff {u : W} (f : faithful u) (x : Split) :
    balanced u x = true ↔ x = equalSplit := by
  rw [balanced,decide_eq_true_eq]
  change x.val * pool u [] = (1-x.val) * pool u [] ↔ _
  constructor
  · intro h
    have z := mul_right_cancel₀ (positive f).2.2.2.ne' h
    apply Subtype.ext
    change x.val = 1/2
    linarith
  · rintro rfl
    change 1/2 * pool u [] = (1-1/2) * pool u []
    ring

theorem equalityRepair {u : W} (l : Law u) (f : faithful u) :
    ¬ Native.Rec (read u) (balanced u) ∧
    (∀ (Z : Type) (tag : Split → Z),
      Native.Rec (fun x => (read u x,tag x)) (balanced u) ↔
        ∀ x, tag x = tag equalSplit → x = equalSplit) ∧
    Native.Rec (fun x => (read u x,balanced u x)) (balanced u) := by
  have same (x y : Split) := (readFormula l f x).trans (readFormula l f y).symm
  have e := (balanceIff f equalSplit).mpr rfl
  refine ⟨?_,fun Z tag => ?_,⟨fun z => z.val.2,fun _ => rfl⟩⟩
  · intro h
    have z := (Obelisk.recovery_iff_constant_on_fibres _ _).mp h _ _ (same otherSplit equalSplit)
    have bad := congrArg Subtype.val ((balanceIff f otherSplit).mp (z.trans e))
    norm_num [otherSplit,equalSplit] at bad
  · unfold Native.Rec
    rw [Obelisk.recovery_iff_constant_on_fibres]
    constructor
    · intro d x t
      exact (balanceIff f x).mp ((d x equalSplit (Prod.ext (same _ _) t)).trans e)
    · intro d x y h
      have t := (Prod.mk.inj h).2
      apply Bool.eq_iff_iff.mpr
      rw [balanceIff f,balanceIff f]
      constructor
      · rintro rfl
        exact d y t.symm
      · rintro rfl
        exact d x t

theorem weightRepair {u : W} (l : Law u) (f : faithful u) :
    ¬ Native.Rec (read u) (weight u) ∧
    (∀ (Z : Type) (tag : Split → Z),
      Native.Rec (fun x => (read u x,tag x)) (weight u) ↔ Function.Injective tag) ∧
    Native.Rec (fun x => (read u x,x.val)) (weight u) := by
  have same (x y : Split) := (readFormula l f x).trans (readFormula l f y).symm
  refine ⟨?_,fun Z tag => ?_,?_⟩
  · intro h
    have z := (Obelisk.recovery_iff_constant_on_fibres _ _).mp h _ _ (same otherSplit equalSplit)
    have bad := congrArg Subtype.val (weightInjective f z)
    norm_num [otherSplit,equalSplit] at bad
  · unfold Native.Rec
    rw [Obelisk.recovery_iff_constant_on_fibres]
    constructor
    · exact fun d x y t => weightInjective f (d x y (Prod.ext (same _ _) t))
    · exact fun d x y h => congrArg _ (d (Prod.mk.inj h).2)
  · refine ⟨fun z => z.val.2 * z.val.1.1.1 [],fun x => ?_⟩
    change x.val * pool (liftSplit u x.val) [] = x.val * pool u []
    rw [show pool (liftSplit u x.val) = pool u from congrArg Prod.fst (liftRecord u _)]

-- Once all uses of P, including the empty prefix, are required to agree,
-- the pooled numerical future identifies the whole law, including the past.
abbrev Stable := {u : W // Law u ∧ faithful u ∧ predictive u}
def estimate (r : W × W) := r.1 [true] / r.1 []

theorem stableDecode (v : Stable) : run (estimate (record v.val)) false = v.val := by
  obtain ⟨p,lo,hi,h⟩ := (freeParameter _).mp v.property
  have f := v.property.2.1
  have e : shared v.val := by
    rw [h]
    exact funext (predicts lo hi (by simp [lang,next,admissible])
      (by simp [lang,next,admissible]) ((guarded A B).mp merge.1))
  have v1 : estimate (record v.val) = condLaw v.val A [true] :=
    (congrFun ((forcedResponse f).mp e) [true]).symm
  rw [v1,h]
  have z : condLaw (run p false) A [true] = p := by
    have a : lang false A := by simp [lang,admissible,next]
    have b : lang false [] := trivial
    have t := predicts lo hi a b ((histories a b).mpr rfl) [true]
    change run p false (A ++ [true]) / run p false A = p
    rw [t]
    simp [run,price]
  rw [z]

theorem stableRecovery :
    Native.Rec (fun v : Stable => record v.val) (fun v => v.val) := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro v w h
  exact (stableDecode v).symm.trans
    ((congrArg (fun r => run (estimate r) false) h).trans (stableDecode w))

-- No legal prefix-tree symmetry can exchange the two cylinders.
-- The prefix 0 has two legal children. The prefix 1 has only one.
theorem noTreeSwap (g : Word → Word) (inj : Function.Injective g)
    (legal : ∀ h, lang false h → lang false (g h))
    (child : ∀ h b, lang false (h ++ [b]) → ∃ c, g (h ++ [b]) = g h ++ [c]) :
    g A ≠ B := by
  intro swap
  obtain ⟨b,h⟩ := child [false] false (by simp [lang,admissible,next])
  obtain ⟨c,k⟩ := child [false] true (by simp [lang,admissible,next])
  change g A = _ at h
  change g C = _ at k
  have parent : g [false] = [true] := by
    have t := congrArg List.dropLast (h.symm.trans swap)
    simpa [B] using t
  rw [parent] at k
  have ok := legal C (by simp [lang,admissible,next])
  rw [k] at ok
  cases c
  · simp [lang,admissible,next] at ok
  · have collision : A = C := inj (swap.trans k.symm)
    cases collision

-- After the cut the operation x ↦ 1-x exchanges labels. Its only fixed
-- lift is the middle one. Asking for a fixed lift adds an invariance rule.
def flipSplit (x : Split) : Split :=
  ⟨1-x.val,sub_pos.mpr x.property.2,sub_lt_self _ x.property.1⟩

theorem flipCriterion {u : W} (l : Law u) (f : faithful u) (x : Split) :
    read u (flipSplit x) = read u x ∧
    (liftSplit u (flipSplit x).val = liftSplit u x.val ↔ balanced u x = true) := by
  refine ⟨(readFormula l f _).trans (readFormula l f _).symm,?_⟩
  rw [balanceIff f]
  constructor
  · intro e
    have z := (liftShare f (flipSplit x).val).symm.trans
      ((congrArg share e).trans (liftShare f x.val))
    change 1-x.val = x.val at z
    apply Subtype.ext
    change x.val = 1/2
    linarith
  · rintro rfl
    change liftSplit u (1-1/2) = liftSplit u (1/2)
    norm_num

-- Stronger failure of inference. Pooling forgets any association between
-- the incoming history and the future, even if every depth-two mass is known.
def marginals (u : W) := (record u, u A, u B, u C, u D)
def decorrelate (u : W) := liftSplit u (share u)

theorem sameMarginals {u : W} (l : Law u) (f : faithful u) :
    Law (decorrelate u) ∧ faithful (decorrelate u) ∧ shared (decorrelate u) ∧
      marginals (decorrelate u) = marginals u := by
  obtain ⟨x,y⟩ := shareBounds f
  have lf := liftLaw l f x y
  refine ⟨lf.1,lf.2,liftShared f x y,Prod.ext (liftRecord _ _) ?_⟩
  have a : share u * pool u [] = u A := div_mul_cancel₀ _ (positive f).2.2.2.ne'
  have b : (1-share u) * pool u [] = u B := by
    rw [sub_mul,one_mul,a]
    exact add_sub_cancel_left _ _
  exact Prod.ext a (Prod.ext b (Prod.ext rfl (impossible l []).symm))

def witness (b : Bool) := if b then decorrelate rival else rival
def priorRead (b : Bool) := marginals (witness b)
def isShared (b : Bool) := shared (witness b)

theorem sharingRepair :
    (∀ b, Law (witness b) ∧ faithful (witness b)) ∧
    ¬ Native.Rec priorRead isShared ∧
    (∀ (Z : Type) (tag : Bool → Z),
      Native.Rec (fun b => (priorRead b,tag b)) isShared ↔ tag false ≠ tag true) ∧
    Native.Rec (fun b => (priorRead b,b)) isShared := by
  obtain ⟨l,f,n,_⟩ := differentPredictions
  obtain ⟨m,g,h,e⟩ := sameMarginals l f
  have s : priorRead false = priorRead true := e.symm
  have d : isShared false ≠ isShared true := fun z => n ((Iff.of_eq z).mpr h)
  refine ⟨?_,fun r => d ((Obelisk.recovery_iff_constant_on_fibres _ _).mp r _ _ s),
          fun Z tag => ?_,⟨fun z => isShared z.val.2,fun _ => rfl⟩⟩
  · rintro (_ | _)
    · exact ⟨l,f⟩
    · exact ⟨m,g⟩
  · unfold Native.Rec
    rw [Obelisk.recovery_iff_constant_on_fibres]
    constructor
    · exact fun r t => d (r _ _ (Prod.ext s t))
    · intro n i j eq
      have z := (Prod.mk.inj eq).2
      cases i <;> cases j
      · rfl
      · exact (n z).elim
      · exact (n z.symm).elim
      · rfl

-- Optional robustness test. If one allows completely invisible copies as
-- presentations of a single return, can a selector commute with every merge?
-- Four surjections of three labelled copies to two suffice for a contradiction.
-- This is an additional demand on a selector, not a move of the native graph.
theorem noAnonymousRefinement (a b c x : ℝ) (unit : a+b+c = 1)
    (first : x = a) (second : x = b) (third : x = c) (pair : x = a+b) : False := by
  linarith

-- Concrete full laws with identical rich records and opposite balance,
-- obtained by using the pooled continuation of the non-shared rival itself.
theorem concrete :
    let u := liftSplit rival (1/2)
    let v := liftSplit rival (1/3)
    (Law u ∧ faithful u ∧ shared u) ∧ (Law v ∧ faithful v ∧ shared v) ∧
    record u = record rival ∧ record v = record rival ∧
    condLaw u A = condLaw v A ∧ condLaw u B = condLaw v B ∧
    u A = 13/32 ∧ u B = 13/32 ∧ v A = 13/48 ∧ v B = 13/24 ∧
    condLaw u A [true] = 1/2 := by
  obtain ⟨l,f,_⟩ := differentPredictions
  have m := liftLaw l f equalSplit.property.1 equalSplit.property.2
  have n := liftLaw l f otherSplit.property.1 otherSplit.property.2
  have z := congrArg Prod.snd
    ((readFormula l f equalSplit).trans (readFormula l f otherSplit).symm)
  refine ⟨⟨m.1,m.2,liftShared f (by norm_num) (by norm_num)⟩,
    ⟨n.1,n.2,liftShared f (by norm_num) (by norm_num)⟩,
    liftRecord _ _,liftRecord _ _,(Prod.mk.inj z).1,(Prod.mk.inj z).2,?_⟩
  norm_num [liftSplit,pool,rival,blend,A,B,run,price,next,condLaw]

end

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskSearch.memory_iff
#print axioms Futures.exactLanguage
#print axioms Weights.freeParameter
#print axioms guarded
#print axioms merge
#print axioms blendLaw
#print axioms determinant
#print axioms blendShared
#print axioms differentPredictions
#print axioms homogeneous
#print axioms invisibleIff
#print axioms supportRepair
#print axioms positive
#print axioms shareBounds
#print axioms forcedResponse
#print axioms impossible
#print axioms branches
#print axioms poolSplit
#print axioms liftCoherent
#print axioms poolBounds
#print axioms liftBounds
#print axioms liftLaw
#print axioms liftRecord
#print axioms liftShare
#print axioms liftShared
#print axioms reconstruct
#print axioms liftDepends
#print axioms classification
#print axioms recursiveTest
#print axioms localInvariance
#print axioms readFormula
#print axioms weightInjective
#print axioms balanceIff
#print axioms equalityRepair
#print axioms weightRepair
#print axioms stableDecode
#print axioms stableRecovery
#print axioms noTreeSwap
#print axioms flipCriterion
#print axioms sameMarginals
#print axioms sharingRepair
#print axioms noAnonymousRefinement
#print axioms concrete
end Sharing
