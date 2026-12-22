import Names

/-! All integer fill/erase rules on the four signed pairs. 
Only the off-diagonal support condition is imposed. Coefficients, 
multiplicities and signs are not prescribed. -/
namespace Forcing.Reconstruction.Copies.Local
noncomputable section

def X (v : Bag) : Bag := ![v 1,v 0,v 2,-v 3]
def Z (v : Bag) : Bag := ![v 0,-v 1,v 3,v 2]

theorem marks (v : Bag) :
    extend (X v) = Raw.swap (extend v) ∧ extend (Z v) = Raw.second (extend v) := by
  constructor <;> funext i <;> fin_cases i <;> simp [extend,X,Z,Raw.swap,Raw.second]

structure Admissible (T : Bag → Bag) : Prop where
  add : ∀ a b, T (a+b) = T a + T b
  swap : ∀ a, T (X a) = X (T a)
  rev : ∀ a, T (Z a) = Z (T a)
  fill : T isMark 0 = 0
  erase : T bothMark 2 = 0

def rule (e f : ℤ) (v : Bag) : Bag :=
  ![e*(v 2+v 3),e*(v 2-v 3),f*(v 0+v 1),f*(v 0-v 1)]

theorem admissible (e f : ℤ) : Admissible (rule e f) := by
  refine ⟨?_,?_,?_,?_,?_⟩
  · intro a b; funext i; fin_cases i <;> simp [rule] <;> ring
  · intro a; funext i; fin_cases i <;> simp [rule,X] <;> ring_nf <;> simp
  · intro a; funext i; fin_cases i <;> simp [rule,Z] <;> ring_nf <;> simp
  · simp [isMark,rule]
  · simp [bothMark,rule]

private theorem zero {T : Bag → Bag} (h : Admissible T) : T 0 = 0 := by
  have g := h.add 0 0
  rw [zero_add] at g
  exact add_left_cancel (g.symm.trans (add_zero _).symm)

private theorem expansion {T : Bag → Bag} (h : Admissible T) (v : Bag) :
    T v = v 0 • T isMark + v 1 • T isntMark + v 2 • T bothMark + v 3 • T neitherMark := by
  let F : Bag →+ Bag := ⟨⟨T,zero h⟩, h.add⟩
  have z (k : ℤ) (x : Bag) : T (k • x) = k • T x := map_zsmul F k x
  have d : v = v 0 • isMark + v 1 • isntMark + v 2 • bothMark + v 3 • neitherMark := by
    funext i; fin_cases i <;> simp [isMark,isntMark,bothMark,neitherMark]
  conv_lhs => rw [d]
  rw [h.add,h.add,h.add,z,z,z,z]

theorem classify {T : Bag → Bag} (h : Admissible T) :
    T = rule (T bothMark 0) (T isMark 2) := by
  have a := h.rev isMark
  have b := h.swap bothMark
  rw [show Z isMark = isMark by decide] at a
  rw [show X bothMark = bothMark by decide] at b
  have a1 := congrFun a 1
  have a2 := congrFun a 2
  have b0 := congrFun b 0
  have b3 := congrFun b 3
  simp [Z,X] at a1 a2 b0 b3
  have x : T isMark 1 = 0 := by omega
  have y : T bothMark 3 = 0 := by omega
  have u : T isntMark = X (T isMark) := by
    rw [← h.swap,show X isMark = isntMark by decide]
  have v : T neitherMark = Z (T bothMark) := by
    rw [← h.rev,show Z bothMark = neitherMark by decide]
  funext r
  rw [expansion h r,u,v]
  have m : T isMark = ![0,0,T isMark 2,T isMark 2] := by
    apply funext; intro i; fin_cases i
    · exact h.fill
    · exact x
    · rfl
    · exact a2.symm
  have n : T bothMark = ![T bothMark 0,T bothMark 0,0,0] := by
    apply funext; intro i; fin_cases i
    · rfl
    · exact b0.symm
    · exact h.erase
    · exact y
  conv_lhs => rw [m,n]
  funext i
  fin_cases i <;> simp [X,Z,rule] <;> ring

theorem criterion {T : Bag → Bag} : Admissible T ↔ ∃ e f, T = rule e f := by
  exact ⟨fun h => ⟨_,_,classify h⟩,fun ⟨e,f,eq⟩ => eq.symm ▸ admissible e f⟩

theorem twice (e f : ℤ) (v : Bag) :
    rule e f (rule e f v) = (2*e*f) • v := by
  funext i; fin_cases i <;> simp [rule] <;> ring

/-- The two shifted outputs may use any equivariant rule. -/
def Fits (T : Bag → Bag) (z : Bag) (w : Bag → ℝ) : Prop :=
  ∀ a b, w (a+b) + w (a-b) = w (z+T a) + w (z+T b)

variable {T : Bag → Bag} {z : Bag} {w : Bag → ℝ}

private theorem negT (h : Admissible T) (a : Bag) : T (-a) = -T a := by
  have g := h.add (-a) a
  rw [neg_add_cancel,zero h] at g
  exact eq_neg_of_add_eq_zero_left g.symm

private theorem dark (h : Admissible T) (g : Fits T z w) : w z = w 0 := by
  have d := g 0 0
  rw [zero h,add_zero,sub_zero,add_zero] at d
  linarith only [d]

private theorem shift (h : Admissible T) (g : Fits T z w) (v : Bag) :
    w (z+T v) = 2*w v - w 0 := by
  have d := g v 0
  rw [zero h,add_zero,sub_zero,add_zero,dark h g] at d
  linarith

private theorem pool (h : Admissible T) (g : Fits T z w) (a b : Bag) :
    w (a+b) + w (a-b) = 2*w a + 2*w b - 2*w 0 := by
  rw [g,shift h g,shift h g]; ring

private theorem even (h : Admissible T) (g : Fits T z w) (v : Bag) : w (-v) = w v := by
  have e := pool h g 0 v
  rw [zero_add,zero_sub] at e
  linarith

private theorem double (h : Admissible T) (g : Fits T z w) (v : Bag) :
    w (T v) - w 0 = 2*(w v - w 0) := by
  have d := pool h g z (T v)
  rw [sub_eq_add_neg,← negT h v,shift h g,shift h g,even h g,dark h g] at d
  linarith

theorem total_reversal (h : Admissible T) (g : Fits T z w) : Fits (-T) z w := by
  intro a b
  simp only [Pi.neg_apply,←negT h,shift h g,even h g,g a b]

private theorem quadratic (h : Admissible T) (g : Fits T z w) (v : Bag) (m : ℤ) :
    w (m • v) - w 0 = (m:ℝ)^2 * (w v - w 0) := by
  have balance (x y) : w (x+y)+w (x-y) = w (T x) + w (T y) := by
    linarith only [pool h g x y,double h g x,double h g y]
  let B (a b : Bag) := w (a+b)-w a-w b+w 0
  have symm (a b : Bag) : B a b = B b a := by
    unfold B; rw [add_comm a b]; ring
  have linear (a b : Bag) : B (m • a) b = (m:ℝ)*B a b := by
    let F : Bag →+ ℝ := ⟨⟨fun x => B x b,by simp [B]⟩,
      fun x y => balance_bilinear (zero h) balance x y b⟩
    change F (m • a) = (m:ℝ)*F a
    simpa only [zsmul_eq_mul] using map_zsmul F m a
  have diagonal (a : Bag) : B a a = 2*(w a - w 0) := by
    have k := pool h g a a
    rw [sub_self] at k
    unfold B; linarith only [k]
  have q := diagonal (m • v)
  rw [linear,symm v,linear,diagonal] at q
  linarith only [q]

/-- A single nonconstant solution at any label forces unit multiplicities. -/
theorem units {e f : ℤ} (g : Fits (rule e f) z w)
    {v : Bag} (live : w v ≠ w 0) : (e = 1 ∨ e = -1) ∧ (f = 1 ∨ f = -1) := by
  have d := double (admissible e f) g (rule e f v)
  rw [twice,quadratic (admissible e f) g,double (admissible e f) g] at d
  push_cast at d
  have m : ((e:ℝ)*f)^2 = 1 := by
    apply mul_right_cancel₀ (sub_ne_zero.mpr live)
    linear_combination d / 4
  have r : (e*f)^2 = 1 := by exact_mod_cast m
  rcases sq_eq_one_iff.mp r with eq|eq
  · rcases Int.eq_one_or_neg_one_of_mul_eq_one' eq with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;> simp
  · rcases Int.eq_one_or_neg_one_of_mul_eq_neg_one' eq with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;> simp

def label := isMark + bothMark
def probe := isntMark + neitherMark

theorem complementary : flipPair label = probe := by decide
theorem label_ne : label ≠ 0 := by decide

/-- Require a single distinction at a label mixing both sorts of slots. -/
def Visible (T : Bag → Bag) : Prop :=
  ∃ w : Bag → ℝ, Fits T label w ∧ w probe ≠ w 0

def IntegerVisible (T : Bag → Bag) : Prop :=
  ∃ w : Bag → ℤ, (∀ a b, w (a+b) + w (a-b) = w (label+T a) + w (label+T b)) ∧ w probe ≠ w 0

theorem integer_visible (h : IntegerVisible T) : Visible T := by
  obtain ⟨w,g,n⟩ := h
  refine ⟨fun a => w a,fun a b => ?_,?_⟩
  · simpa only [Int.cast_add] using congrArg (fun i : ℤ => (i : ℝ)) (g a b)
  · exact fun e => n (Int.cast_injective (α := ℝ) e)

theorem sign_hidden (h : Admissible T) (g : Fits T label w)
    (same : T label = label+probe ∨ T label = -(label+probe)) : w probe = w 0 := by
  have a := shift h g label
  have b := shift h g (-label)
  rw [negT h,even h g,dark h g] at b
  rw [dark h g] at a
  rcases same with r|r
  · rw [r,show label + -(label + probe) = -probe by abel,even h g] at b
    linarith only [b]
  · rw [r,show label + -(label + probe) = -probe by abel,even h g] at a
    linarith only [a]

theorem canonical : rule (-1) 1 = H := by
  funext v i; fin_cases i <;> simp [rule,H]; ring

theorem reflected : rule 1 (-1) = -H := by
  funext v i; fin_cases i <;> simp [rule,H]; ring

theorem necessary (h : Admissible T) (live : Visible T) : T = H ∨ T = -H := by
  obtain ⟨w,g,d⟩ := live
  obtain ⟨e,f,rfl⟩ := criterion.mp h
  rcases units g d with ⟨rfl|rfl,rfl|rfl⟩
  · exact (d (sign_hidden h g (.inl (by decide)))).elim
  · exact .inr reflected
  · exact .inl canonical
  · exact (d (sign_hidden h g (.inr (by decide)))).elim

private theorem count_fit : Fits H label (fun v => (count label v : ℝ)) := by
  intro a b
  simp only [← Int.cast_add,count_law]

theorem witnesses (h : T = H ∨ T = -H) : IntegerVisible T := by
  refine ⟨count label,?_,?_⟩
  · rcases h with rfl|rfl
    · exact count_law label
    · have f := total_reversal (show Admissible H from canonical ▸ admissible (-1) 1) count_fit
      intro a b
      apply Int.cast_injective (α := ℝ)
      rw [Int.cast_add,Int.cast_add]
      exact f a b
  · rw [count_zero,← complementary]
    exact count_live label_ne

theorem select_rule (h : Admissible T) : Visible T ↔ T = H ∨ T = -H :=
  ⟨necessary h, fun e => integer_visible (witnesses e)⟩

theorem select_integer (h : Admissible T) : IntegerVisible T ↔ T = H ∨ T = -H :=
  ⟨fun e => necessary h (integer_visible e), witnesses⟩

/-- Converse for all nonempty labels. No special pair of names
must be distinguished in this version. -/
def At (T : Bag → Bag) (d u : Bag) : Prop :=
  ∃ w : Bag → ℤ, (∀ a b, w (a+b) + w (a-b) = w (d+T a) + w (d+T b)) ∧ w u ≠ w 0

theorem at_iff (h : Admissible T) :
    (∀ d : Bag, d ≠ 0 → At T d (flipPair d)) ↔ T = H ∨ T = -H := by
  constructor
  · intro f
    have g := f label label_ne
    rw [complementary] at g
    exact (select_integer h).mp g
  · intro e d ne
    refine ⟨count d,?_,by rw [count_zero]; exact count_live ne⟩
    rcases e with rfl|rfl
    · exact count_law d
    · have g : Fits H d (fun v => (count d v : ℝ)) := by
        intro a b; simp only [← Int.cast_add,count_law]
      have t := total_reversal (show Admissible H from canonical ▸ admissible (-1) 1) g
      intro a b
      apply Int.cast_injective (α := ℝ)
      rw [Int.cast_add,Int.cast_add]
      exact t a b

/-- Same-sign rule. It satisfies the identical locality and equivariance tests. -/
def rival := rule 1 1

def back (v : Bag) : Bag := ![v 0,v 1,-v 2,-v 3]
def alternate (d v : Bag) : ℤ :=
  2 * dot_raw (back (flipPair d)) v ^ 2 + dot_raw (H (flipPair d)) v ^ 2

theorem alternate_nonneg (d v : Bag) : 0 ≤ alternate d v := by
  unfold alternate; positivity

private theorem alternate_step (d v : Bag) : alternate d (d + rival v) = 2*alternate d v := by
  have e : dot_raw (back (flipPair d)) (d + rival v) = dot_raw (H (flipPair d)) v := by
    simp [dot_raw,H,flipPair,back,rival,rule]; ring
  have f : dot_raw (H (flipPair d)) (d + rival v) = 2 * dot_raw (back (flipPair d)) v := by
    simp [dot_raw,H,flipPair,back,rival,rule]; ring
  unfold alternate
  rw [e,f]
  ring

theorem alternate_law (d a b : Bag) : alternate d (a+b) + alternate d (a-b) =
    alternate d (d+rival a) + alternate d (d+rival b) := by
  have s (x : Bag) : dot_raw x (a+b) = dot_raw x a + dot_raw x b := by
    simp [dot_raw]; ring
  have t (x : Bag) : dot_raw x (a-b) = dot_raw x a - dot_raw x b := by
    simp [dot_raw]; ring
  rw [alternate_step,alternate_step]
  unfold alternate
  rw [s,s,t,t]
  ring

/-- A collection uses just single-slot records or just two-filled-slot records. -/
def unmixed (v : Bag) := (v 0 = 0 ∧ v 1 = 0) ∨ (v 2 = 0 ∧ v 3 = 0)

theorem agreement {d v : Bag} (u : unmixed d ∨ unmixed v) :
    alternate d v = count d v := by
  have eq : (dot_raw (back (flipPair d)) v)^2 = (dot_raw (flipPair d) v)^2 := by
    rcases u with ((⟨a,b⟩|⟨a,b⟩)|(⟨a,b⟩|⟨a,b⟩)) <;>
      simp [dot_raw,back,flipPair,a,b] <;> ring
  unfold alternate count
  rw [eq]

/-- Every visible distinction of H whose label OR probe is unmixed is also
visible for the same-sign rival. The displayed mixed pair uses two terms
on each side, the least possible support for this form of witness. -/
theorem minimum {d v : Bag} (ne : d ≠ 0) (u : unmixed d ∨ unmixed v)
    (h : At H d v) : At rival d v := by
  obtain ⟨w,g,n⟩ := h
  have f : Law d (fun x => (w x : ℝ)) := by
    intro a b
    simpa only [Int.cast_add] using congrArg (fun x : ℤ => (x : ℝ)) (g a b)
  obtain ⟨c,e⟩ := gain ne f
  refine ⟨alternate d,alternate_law d,?_⟩
  rw [agreement u,agreement (.inr (.inl ⟨rfl,rfl⟩)),count_zero]
  intro q
  have van := count_real d v
  rw [q,Int.cast_zero] at van
  have t := e v
  unfold response at t
  rw [show transition (antipode (realize d)) (realize v) = 0 by linarith only [van],
    mul_zero,sub_eq_zero] at t
  exact n (Int.cast_injective (α := ℝ) t)

theorem witness : Admissible rival ∧ At H label probe ∧ ¬ At rival label probe := by
  refine ⟨admissible _ _,witnesses (.inl rfl),?_⟩
  intro h
  obtain ⟨w,g,d⟩ := integer_visible (show IntegerVisible rival from h)
  exact d (sign_hidden (admissible 1 1) g (.inl (by decide)))

end
end Forcing.Reconstruction.Copies.Local
#print axioms Forcing.Reconstruction.Copies.Local.criterion
#print axioms Forcing.Reconstruction.Copies.Local.twice
#print axioms Forcing.Reconstruction.Copies.Local.units
#print axioms Forcing.Reconstruction.Copies.Local.select_rule
#print axioms Forcing.Reconstruction.Copies.Local.select_integer
#print axioms Forcing.Reconstruction.Copies.Local.at_iff
#print axioms Forcing.Reconstruction.Copies.Local.alternate_law
#print axioms Forcing.Reconstruction.Copies.Local.agreement
#print axioms Forcing.Reconstruction.Copies.Local.minimum
#print axioms Forcing.Reconstruction.Copies.Local.witness
