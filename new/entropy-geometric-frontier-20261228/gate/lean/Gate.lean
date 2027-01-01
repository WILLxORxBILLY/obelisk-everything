import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Basic.Real.Basic

/-! The grade test, projected readings and weighted residual of the actual route pair. -/
namespace Nine
set_option autoImplicit false
set_option maxHeartbeats 1000000
set_option maxRecDepth 4096
abbrev Grade := BitVec 8
def row (x : Grade) : Grade :=
  (if x.getLsbD 0 then 22 else 0) ^^^ (if x.getLsbD 1 then 41 else 0) ^^^
  (if x.getLsbD 2 then 73 else 0) ^^^ (if x.getLsbD 3 then 134 else 0) ^^^
  (if x.getLsbD 4 then 97 else 0) ^^^ (if x.getLsbD 5 then 146 else 0) ^^^
  (if x.getLsbD 6 then 148 else 0) ^^^ (if x.getLsbD 7 then 104 else 0)
def par (x : Grade) : Bool :=
  x.getLsbD 0 ^^ x.getLsbD 1 ^^ x.getLsbD 2 ^^ x.getLsbD 3 ^^
  x.getLsbD 4 ^^ x.getLsbD 5 ^^ x.getLsbD 6 ^^ x.getLsbD 7
def β (v x : Grade) : Bool := par (v &&& row x)

def axes : List Grade := [36,96,67,99,100]
def letters (neg : Bool) : List Nat :=
  [0,1,2,3,4,3] ++ if neg then [0,1,2] else [2,1,0]
def call (i : Nat) := axes[i]?.getD 0
def turn (v x : Grade) : Grade := if β v x then v ^^^ x else x
def events (x : Grade) : List Nat → List (Nat × Bool × Grade)
  | [] => []
  | i :: w =>
    let y := turn (call i) x
    (i,β (call i) x,y) :: events y w
def history (neg : Bool) := events 128 (letters neg)
def targets (neg : Bool) := (history neg).map (fun e => e.2.2)
def writes (neg : Bool) := ((history neg).filter (fun e => e.2.1)).map Prod.fst
def successes (neg : Bool) := (List.range 5).map (fun i => (writes neg).count i)
def inversions : List Nat → Nat
  | [] => 0
  | i :: w => w.countP (fun j => decide (j < i)) + inversions w

theorem fixture : targets true = [164,196,135,228,228,135,163,195,128] ∧
    targets false = [164,196,135,228,228,135,196,164,128] := by decide

theorem coarse (neg : Bool) : (history neg).map (fun e => e.2.1) =
    [true,true,true,true,false,true,true,true,true] ∧
    successes neg = [2,2,2,2,0] ∧ (targets neg).getLast? = some 128 ∧
    (writes neg).length = 8 := by cases neg <;> decide

theorem signed (neg : Bool) : inversions (writes neg) % 2 = neg.toNat := by
  cases neg <;> decide


private lemma distribute (a b c d : Bool) :
    (a ^^ b ^^ (c ^^ d)) = (a ^^ c ^^ (b ^^ d)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem row_xor (v x y z : Grade) (h : row x ^^^ row y = row z) :
    β v x = β v y ↔ β v z = false := by
  have hxor : β v z = (β v x ^^ β v y) := by
    simp only [β, ← h, par, BitVec.getLsbD_and, BitVec.getLsbD_xor, Bool.and_xor_distrib_left]
    conv => lhs; lhs; lhs; lhs; lhs; lhs; lhs; rw [distribute]
    conv => lhs; lhs; lhs; lhs; lhs; lhs; rw [distribute]
    conv => lhs; lhs; lhs; lhs; lhs; rw [distribute]
    conv => lhs; lhs; lhs; lhs; rw [distribute]
    conv => lhs; lhs; lhs; rw [distribute]
    conv => lhs; lhs; rw [distribute]
    conv => lhs; rw [distribute]
  rw [hxor]
  cases β v x <;> cases β v y <;> decide

variable {Y : Type*}

theorem paired (a b c d : Y) :
    [a,b].Perm [c,d] ↔ (a=c ∧ b=d) ∨ (a=d ∧ b=c) := by
  constructor
  · intro h
    have u : a ∈ [c,d] := h.mem_iff.mp List.mem_cons_self
    simp at u
    rcases u with h' | h'
    · subst c
      exact .inl ⟨rfl, by simpa using List.perm_singleton.mp ((List.perm_cons _).mp h)⟩
    · subst d
      exact .inr ⟨rfl, by simpa using List.perm_singleton.mp ((List.perm_cons _).mp (h.trans (List.Perm.swap a c [])))⟩
  · rintro (⟨rfl,rfl⟩ | ⟨rfl,rfl⟩)
    · exact .refl _
    · exact .swap _ _ _

def chrono (f : Grade → Y) (n : Bool) := (targets n).map f

theorem chronological (f : Grade → Y) :
    chrono f true = chrono f false ↔ f 163=f 196 ∧ f 195=f 164 := by
  simp [chrono, fixture.1, fixture.2]

theorem histogram (f : Grade → Y) :
    (chrono f true).Perm (chrono f false) ↔
       (f 163=f 196 ∧ f 195=f 164) ∨ (f 163=f 164 ∧ f 195=f 196) := by
  simp only [chrono, fixture.1, fixture.2, List.map_cons, List.map_nil, List.perm_cons]
  exact (List.perm_append_right_iff (l₁ := [f 163,f 195]) (l₂ := [f 196,f 164])
     [f 128]).trans (paired _ _ _ _)

def panel (v : Y → Grade) (x : Grade) (i : Y) := β (v i) x

theorem panel_eq (v : Y → Grade) (x y z : Grade) (h : row x ^^^ row y = row z) :
    panel v x = panel v y ↔ ∀ i, β (v i) z = false := by
  rw [funext_iff]
  exact forall_congr' fun i => row_xor (v i) x y z h

theorem panel_chronology (v : Y → Grade) :
    chrono (panel v) true = chrono (panel v) false ↔ ∀ i, β (v i) 103 = false := by
  rw [chronological, panel_eq v 163 196 103 (by decide),
    panel_eq v 195 164 103 (by decide), and_self]

theorem panel_histogram (v : Y → Grade) :
    (chrono (panel v) true).Perm (chrono (panel v) false) ↔
      (∀ i, β (v i) 103 = false) ∨ (∀ i, β (v i) 7 = false) := by
  rw [histogram, panel_eq v 163 196 103 (by decide), panel_eq v 195 164 103 (by decide),
    panel_eq v 163 164 7 (by decide), panel_eq v 195 196 7 (by decide), and_self, and_self]

theorem actor_marginals : ∀ v ∈ axes, (chrono (β v) true).Perm (chrono (β v) false) := by
  simp only [histogram]
  decide

theorem actor_pair : ¬(chrono (panel (fun t : Bool => if t then 36 else 99)) true).Perm
   (chrono (panel (fun t : Bool => if t then 36 else 99)) false) := by
  rw [panel_histogram]
  decide

theorem mask_51 : row 204 = 51 ∧
    chrono (β 204) true ≠ chrono (β 204) false ∧
    (chrono (β 204) true).Perm (chrono (β 204) false) := by
  rw [ne_eq, chronological, histogram]
  decide

theorem grade_16 : ¬(chrono (β 16) true).Perm (chrono (β 16) false) := by
  rw [histogram]
  decide


noncomputable section
section
variable [DecidableEq Y]
def bill (p q : ℝ) (a b r : Y) : ℝ :=
  (if a = r then p else 0) + (if b = r then q else 0)

theorem weighted_pair (p q : ℝ) (hp : 0 < p) (hq : 0 < q) (a b c d : Y) :
    bill p q a b = bill p q c d ↔
    (a=c ∧ b=d) ∨ (p=q ∧ a=d ∧ b=c) := by
  constructor
  · intro eq
    have ha := congrFun eq a
    have hb := congrFun eq b
    by_cases ac : c = a
    · subst c
      left
      exact ⟨rfl, by
        by_contra n
        simp [bill, Ne.symm n] at hb
        linarith⟩
    · by_cases ad : d = a
      · subst d
        by_cases ab : b = a
        · subst b
          simp [bill, ac] at ha
          linarith
        · simp [bill, ac, ab] at ha
          right
          refine ⟨ha,rfl,?_⟩
          by_contra n
          simp [bill, Ne.symm n, Ne.symm ab] at hb
          linarith
      · simp [bill,ac,ad] at ha
        split_ifs at ha <;> linarith
  · rintro (⟨rfl,rfl⟩ | ⟨rfl,rfl,rfl⟩)
    · rfl
    · funext r
      exact add_comm _ _

end
open scoped Classical in
theorem weighted_panel (p q : ℝ) (hp : 0 < p) (hq : 0 < q) (v : Y → Grade) :
    (let f := panel v
     ∀ r, (if f 163 = r then p else 0) + (if f 195 = r then q else 0) =
       (if f 196 = r then p else 0) + (if f 164 = r then q else 0)) ↔
    (∀ i, β (v i) 103 = false) ∨ (p=q ∧ ∀ i, β (v i) 7 = false) := by
  let f := panel v
  change (∀ r, bill p q (f 163) (f 195) r = bill p q (f 196) (f 164) r) ↔ _
  rw [← funext_iff, weighted_pair p q hp hq]
  dsimp only [f]
  rw [panel_eq v 163 196 103 (by decide), panel_eq v 195 164 103 (by decide),
    panel_eq v 163 164 7 (by decide), panel_eq v 195 196 7 (by decide), and_self, and_self]


/-! Positive first coordinate, negative second. t denotes the observed positive fraction. -/
abbrev Reading := ℝ × ℝ
def e : Reading := (1,1)
def scl (a : ℝ) (x : Reading) : Reading := (a*x.1, a*x.2)
def inner (t : ℝ) (x y : Reading) := t*x.1*y.1 + (1-t)*x.2*y.2
def μ (t : ℝ) := 2*t-1
def T (x : Reading) : Reading := (x.1, -x.2)
def P (t : ℝ) (x : Reading) := scl (inner t x e) e
def L (t : ℝ) (x : Reading) := T (P t x) - P t (T (P t x))
def adj (t : ℝ) (x : Reading) := P t (T (x - P t x))
def defect (t : ℝ) (x : Reading) := adj t (T (P t x))
def rot (t : ℝ) (x : Reading) := scl 2 (P t (T x)) - T x

theorem adjoint (t : ℝ) (x y : Reading) :
    inner t (L t x) y = inner t x (adj t y) := by
  simp [inner, L, adj, P, T, scl, e]
  ring

theorem residual_output (t : ℝ) (x : Reading) :
    defect t x = adj t (L t x) ∧ defect t x = scl (1 - (μ t)^2) (P t x) := by
  constructor <;> ext <;> simp [defect, adj, L, inner, P, T, scl, e, μ] <;> ring

theorem conditional_return (t : ℝ) :
    P t (T e) = scl (μ t) e ∧
    rot t e = scl (μ t) e - L t e ∧
    rot t (L t e) = scl (1 - (μ t)^2) e + scl (μ t) (L t e) := by
  refine ⟨?_,?_,?_⟩ <;> ext <;> simp [rot,L,inner,P,T,scl,e,μ] <;> ring

theorem quarter_iff (t : ℝ) :
    (rot t e = -L t e ∧ rot t (L t e) = e) ↔ t = 1/2 := by
  constructor
  · intro h
    have a := congrArg Prod.fst h.1
    simp [rot,L,inner,P,T,scl,e] at a
    linarith
  · rintro rfl
    constructor <;> ext <;> simp [rot,L,inner,P,T,scl,e] <;> ring

theorem full_defect_iff (t : ℝ) :
    defect t e = e ↔ t = 1/2 := by
  rw [(residual_output t e).2]
  constructor
  · intro h
    have a := congrArg Prod.fst h
    simp [μ,scl,P,inner,e] at a
    nlinarith
  · rintro rfl
    ext <;> simp [μ,scl,P,inner,e]

theorem split_loss (w m n : ℝ) :
    (1-(w*m+(1-w)*n)^2) - (w*(1-m^2)+(1-w)*(1-n^2)) = w*(1-w)*(m-n)^2 := by ring

theorem two_label_equilibrium (x y : ℝ) :
    (x+y=0 ∧ 1-((x-y)/2)^2 = 1/2) ↔ y = -x ∧ x^2 = 1/2 := by
  constructor
  · rintro ⟨s,h⟩
    have q : y = -x := by linarith
    rw [q] at h
    exact ⟨q, by nlinarith⟩
  · rintro ⟨rfl,h⟩
    exact ⟨by ring, by nlinarith⟩

end


theorem archival_slots :
    (chrono (β 204) true).drop 6 = [true,false,false] ∧
    (chrono (β 204) false).drop 6 = [false,true,false] := by decide

noncomputable section
theorem timed_weights (p a : ℝ) :
    p*a+(1-p)*(1-a) = (1+μ p*μ a)/2 ∧
    p*a-(1-p)*(1-a) = (μ p+μ a)/2 ∧
    p*(1-a)+(1-p)*a = (1-μ p*μ a)/2 ∧
    p*(1-a)-(1-p)*a = (μ p-μ a)/2 := by
  unfold μ
  refine ⟨?_,?_,?_,?_⟩ <;> ring

def unresolved (m c : ℝ) : ℝ :=
  ((1+m*c)/2)*(1-((m+c)/(1+m*c))^2) +
  ((1-m*c)/2)*(1-((m-c)/(1-m*c))^2)

theorem timed_defect (m c : ℝ) (hp : 0 < 1+m*c) (hn : 0 < 1-m*c) :
    unresolved m c * (1-m^2*c^2) = (1-m^2)*(1-c^2) ∧
    (1-m^2-unresolved m c)*(1-m^2*c^2) = (1-m^2)^2*c^2 := by
  unfold unresolved
  constructor <;> field_simp <;> ring

theorem balanced_equilibrium (c : ℝ) :
    unresolved 0 c = 1/2 ↔ c^2 = 1/2 := by
  have h := (timed_defect 0 c (by simp) (by simp)).1
  simp at h
  constructor <;> intro <;> linarith

theorem timing_ratio (u v : ℝ) (h : 0 < u+v) :
    unresolved 0 ((u-v)/(u+v)) = 1/2 ↔ u^2-6*u*v+v^2 = 0 := by
  rw [balanced_equilibrium]
  field_simp
  constructor <;> intro <;> nlinarith

end


/-! Nine-slot checks. Installation and its inverse require changes. The test compares each
actual reply and post-attempt target to the event list. A failed check returns none. -/
structure Layout where
  bankU : Bool
  seed : Grade
  ops : List (Nat × Nat)
  final : List Grade

def start (l : Layout) : List Grade :=
  if l.bankU then [14,13,11,7,16,32,64,128,l.seed]
  else [1,2,4,8,16,32,64,128,l.seed]

def install (b : List Grade) : List (Nat × Nat) → Option (List Grade)
  | [] => some b
  | (i,j) :: w => do
    let v ← b[i]?
    let x ← b[j]?
    guard (β v x)
    install (b.set j (turn v x)) w

def checkHits (addresses : List Nat) (b : List Grade) :
    List (Nat × Bool × Grade) → Option (List Grade)
  | [] => some b
  | (i,hit,y) :: tail => do
    let k ← addresses[i]?
    let v ← b[k]?
    let x ← b[7]?
    guard (k != 7 && v == call i && β v x == hit && turn v x == y)
    checkHits addresses (b.set 7 y) tail

def valid (l : Layout) : Bool :=
  let b := l.final
  let addresses := axes.map (fun v => b.idxOf v)
  (b.length == 9 && b[7]? == some 128 && l.ops.length == 5 &&
    install (start l) l.ops == some b &&
    checkHits addresses b (history true) == some b &&
    checkHits addresses b (history false) == some b &&
    install b l.ops.reverse == some (start l))

def layouts : List Layout := [
  ⟨false, 36, [(1, 0), (8, 6), (6, 2), (2, 0), (0, 5)], [99, 2, 96, 8, 16, 67, 100, 128, 36]⟩,
  ⟨false, 67, [(1, 0), (8, 5), (5, 0), (0, 2), (2, 6)], [96, 2, 100, 8, 16, 99, 36, 128, 67]⟩,
  ⟨false, 96, [(1, 0), (8, 0), (8, 2), (0, 5), (2, 6)], [99, 2, 100, 8, 16, 67, 36, 128, 96]⟩,
  ⟨false, 99, [(1, 0), (8, 0), (0, 2), (8, 5), (2, 6)], [96, 2, 100, 8, 16, 67, 36, 128, 99]⟩,
  ⟨false, 100, [(1, 0), (8, 2), (2, 0), (0, 5), (8, 6)], [99, 2, 96, 8, 16, 67, 36, 128, 100]⟩,
  ⟨true, 36, [(1, 0), (8, 6), (6, 3), (3, 0), (3, 5)], [96, 13, 11, 99, 16, 67, 100, 128, 36]⟩,
  ⟨true, 67, [(1, 0), (8, 5), (5, 0), (5, 3), (3, 6)], [96, 13, 11, 100, 16, 99, 36, 128, 67]⟩,
  ⟨true, 96, [(1, 0), (8, 0), (0, 3), (0, 5), (3, 6)], [99, 13, 11, 100, 16, 67, 36, 128, 96]⟩,
  ⟨true, 99, [(1, 0), (8, 0), (8, 3), (8, 5), (3, 6)], [96, 13, 11, 100, 16, 67, 36, 128, 99]⟩,
  ⟨true, 100, [(1, 0), (8, 3), (3, 0), (3, 5), (8, 6)], [96, 13, 11, 99, 16, 67, 36, 128, 100]⟩]

theorem banks : layouts.length = 10 ∧ layouts.all valid = true := by decide


def creditFifth (neg : Bool) := (history neg).set 4 (4,true,228)
def missedSeventh (neg : Bool) := (history neg).set 6 (if neg then (0,true,135) else (2,true,135))
def bad (l : Layout) (neg : Bool) : Bool :=
  let b := l.final
  let addresses := axes.map (fun v => b.idxOf v)
  (checkHits addresses b (creditFifth neg)).isNone &&
  (checkHits addresses b (missedSeventh neg)).isNone

theorem false_controls : layouts.all (fun l => bad l true && bad l false) = true := by decide

theorem changed_histograms : ¬ (targets true).Perm (targets false) := by
  intro h
  have s : (163 : Grade) ∈ targets false := h.mem_iff.mp (by decide)
  exact (by decide : (163 : Grade) ∉ targets false) s

theorem no_split (R : Bool → Y) (h : R true = R false) :
    ¬ ∃ f : Y → Bool, ∀ b, f (R b) = b := by
  rintro ⟨f,hf⟩
  have z := hf true
  rw [h,hf] at z
  contradiction

theorem minimum_bit (R : Bool → Y) :
    (∃ f : Y → Bool, ∀ b, f (R b) = b) ↔ R true ≠ R false := by
  classical
  constructor
  · exact fun a h => no_split R h a
  · intro h
    refine ⟨fun y => decide (y = R true),?_⟩
    intro b
    cases b <;> simp [Ne.symm h]


/-! Widening the test contract to any legal order at the fixed successful multiplicities.
Traces in this section use successful ordinals. E is attempted immediately after ordinal 4. -/
def menus (x : Grade) (remaining : List Nat) : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => (List.range 4).flatMap fun i =>
      if i ∈ remaining ∧ β (call i) x = true then
        (menus (turn (call i) x) (remaining.erase i) n).map (i :: ·)
      else []

def Legal (x : Grade) (remaining : List Nat) : List Nat → Prop
  | [] => True
  | i :: w => i < 4 ∧ i ∈ remaining ∧ β (call i) x = true ∧
      Legal (turn (call i) x) (remaining.erase i) w

theorem complete (x : Grade) (remaining : List Nat) (w : List Nat) (n : Nat) :
    w ∈ menus x remaining n ↔ w.length = n ∧ Legal x remaining w := by
  induction n generalizing w x remaining with
  | zero =>
    cases w <;> simp [menus,Legal]
  | succ n ih =>
    simp only [menus,List.mem_flatMap,List.mem_range]
    constructor
    · rintro ⟨i,hi,hm⟩
      split at hm
      next hh =>
        obtain ⟨u,hu,rfl⟩ := List.mem_map.mp hm
        exact ⟨congrArg Nat.succ ((ih _ _ _).mp hu).1,
          hi,hh.1,hh.2,((ih _ _ _).mp hu).2⟩
      next => simp at hm
    · cases w with
      | nil => simp
      | cons i u =>
        rintro ⟨hl,hi,hm,hb,hu⟩
        refine ⟨i,hi,?_⟩
        rw [ite_eq_left ⟨hm,hb⟩]
        exact List.mem_map.mpr ⟨u,(ih _ _ _).mpr ⟨Nat.succ.inj hl,hu⟩,rfl⟩

def orders := menus 128 [0,0,1,1,2,2,3,3] 8
def strictOrders := orders.filter (fun w => (w.take 4).eraseDups.length == 4)
def atGrade (w : List Nat) (n : Nat) :=
  ((events 128 w).map (fun r => r.2.2))[n-1]?.getD 0

theorem all_orders : orders.length = 44 ∧ orders.eraseDups.length = 44 ∧
    (orders.filter (fun w => inversions w % 2 == 0)).length = 28 ∧
    orders.all (fun w => β 100 (atGrade w 4) == false && atGrade w 8 == 128) = true := by
  decide

theorem strict_orders : strictOrders.length = 16 ∧
    (strictOrders.filter (fun w => inversions w % 2 == 0)).length = 8 ∧
    strictOrders.all (fun w => atGrade w 4 == 228) = true := by decide

def obs (v : Grade) (w : List Nat) := β v (atGrade w 2) ^^ β v (atGrade w 6)

theorem two_times : strictOrders.all (fun w => obs (36 ^^^ 96) w ==
    (inversions w % 2 == 1)) = true := by decide


def signature (w : List Nat) :=
  [β 36 (atGrade w 2), β 96 (atGrade w 2), β 36 (atGrade w 6), β 96 (atGrade w 6)]

theorem chronology_code :
    (strictOrders.map signature).eraseDups.length = 16 := by decide

theorem single_cut :
    (List.range 8).all (fun k => strictOrders.all (fun x => strictOrders.any (fun y =>
      atGrade x (k+1) == atGrade y (k+1) && inversions x % 2 != inversions y % 2))) = true := by
  decide

end Nine

#print axioms Nine.fixture
#print axioms Nine.coarse
#print axioms Nine.signed
#print axioms Nine.row_xor
#print axioms Nine.paired
#print axioms Nine.chronological
#print axioms Nine.histogram
#print axioms Nine.panel_eq
#print axioms Nine.panel_chronology
#print axioms Nine.panel_histogram
#print axioms Nine.actor_marginals
#print axioms Nine.actor_pair
#print axioms Nine.mask_51
#print axioms Nine.grade_16
#print axioms Nine.weighted_pair
#print axioms Nine.weighted_panel
#print axioms Nine.adjoint
#print axioms Nine.residual_output
#print axioms Nine.conditional_return
#print axioms Nine.quarter_iff
#print axioms Nine.full_defect_iff
#print axioms Nine.split_loss
#print axioms Nine.two_label_equilibrium
#print axioms Nine.archival_slots
#print axioms Nine.timed_weights
#print axioms Nine.timed_defect
#print axioms Nine.balanced_equilibrium
#print axioms Nine.timing_ratio
#print axioms Nine.banks
#print axioms Nine.false_controls
#print axioms Nine.changed_histograms
#print axioms Nine.no_split
#print axioms Nine.minimum_bit
#print axioms Nine.complete
#print axioms Nine.all_orders
#print axioms Nine.strict_orders
#print axioms Nine.two_times
#print axioms Nine.chronology_code
#print axioms Nine.single_cut
