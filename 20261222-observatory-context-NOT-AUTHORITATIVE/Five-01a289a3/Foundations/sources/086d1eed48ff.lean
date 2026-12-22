import Obelisk
import Refinements

namespace Elapsed
open Futures Weights Refinement
noncomputable section
set_option autoImplicit false

-- A strict refinement excludes at least one formerly possible next report.
def excludes (t c : Bool) := ∃ b, admissible t b ∧ b ≠ c
def ticksAt (t : Bool) : ℕ := if t then 0 else 1
def depth : Bool → Word → ℕ
  | _,[] => 0
  | t,c::w => ticksAt t + depth (next t c) w

theorem exclusion (t c : Bool) (ok : admissible t c) :
    excludes t c ↔ ticksAt t = 1 := by
  cases t <;> cases c <;> simp_all [excludes,admissible,ticksAt]

-- The history experiment reports success for possible suffix questions.
def silent (h k : Word) :=
  ObeliskSearch.SameFuture question (future h) (future k)

theorem silentIff (h k : Word) (a : lang false h) (b : lang false k) :
    silent h k ↔ finish false h = finish false k := by
  have irr : ObeliskSearch.Irredundant question :=
    fun _ j n => ⟨j,rfl,fun e => n (Eq.symm e)⟩
  rw [silent,ObeliskSearch.memory_iff irr,← histories a b]
  simp only [ObeliskSearch.Hit,question,exists_eq_left,funext_iff,eq_iff_iff]

theorem forcedChangesMenu :
    ¬ excludes true true ∧ ¬ silent [true] [true,true] ∧
    excludes false false ∧ silent [] [false] := by
  rw [silentIff _ _ (by simp [lang,admissible]) (by simp [lang,admissible,next]),
      silentIff _ _ (by trivial) (by simp [lang,admissible])]
  simp [excludes,admissible,finish,next]

theorem dropIff {u : W} (l : Law u) (f : faithful u) (h : Word) (c : Bool)
    (ok : lang false (h++[c])) :
    u (h++[c]) < u h ↔ excludes (finish false h) c := by
  obtain ⟨a,b⟩ := (concat _ _ _).mp ok
  rw [exclusion _ _ b.1]
  cases s : finish false h with
  | false =>
    have p (j : Bool) : 0 < u (h++[j]) := (f _).mpr
      ((concat _ _ _).mpr ⟨a,by simp [lang,admissible,s]⟩)
    exact iff_of_true (by cases c <;> linarith [l.split h,p true,p false]) rfl
  | true =>
    have z : c = true := b.1.resolve_left (by simp [s])
    rw [z,(forcedStep l h s).2]
    simp [ticksAt]

theorem depthAppend (t : Bool) (x y : Word) :
    depth t (x++y) = depth t x + depth (finish t x) y := by
  induction x generalizing t with
  | nil => simp [depth,finish]
  | cons c x ih => simp [depth,finish,ih,add_assoc]

theorem depthPack (x : Word) : depth false (pack x) = x.length := by
  induction x with
  | nil => rfl
  | cons c x ih => cases c <;> simp [pack,depth,ticksAt,next,ih,add_comm]

-- Every additive valuation on complete returns is fixed by two increments.
def additiveTime (T : Word → ℝ) := ∀ x y, T (x++y) = T x + T y

theorem allClocks (T : Word → ℝ) (add : additiveTime T) (x : Word) :
    T x = x.count false * T [false] + x.count true * T [true] := by
  induction x with
  | nil =>
    have z : T [] = T [] + T [] := add [] []
    simp
    linarith
  | cons b x ih =>
    rw [show T (b::x) = T [b] + T x from add [b] x,ih]
    cases b <;> simp <;> ring

def clocks (x : Word) := ((pack x).length,depth false (pack x))

theorem census (x : Word) :
    (pack x).length = x.count false + 2*x.count true ∧
    x.length = x.count false + x.count true := by
  induction x with
  | nil => simp [pack]
  | cons b x ih => cases b <;> simp [pack] <;> omega

theorem sameClocks (x y : Word) : clocks x = clocks y ↔ x.Perm y := by
  rw [clocks,clocks,depthPack,depthPack,Prod.mk.injEq,List.perm_iff_count]
  have a := census x
  have b := census y
  constructor
  · intro z i
    cases i <;> omega
  · intro z
    have u := z false
    have v := z true
    constructor <;> omega

theorem swapAll {u : W} (e : Erases u) {x y : Word} (p : x.Perm y) (h w : Word) :
    u (pack h ++ pack x ++ w) = u (pack h ++ pack y ++ w) := by
  induction p generalizing h with
  | nil => rfl
  | cons b _ ih =>
    have z := ih (h++[b])
    cases b <;> simp only [packAppend,pack,List.append_assoc,List.cons_append,List.nil_append] at z ⊢ <;> exact z
  | swap a b l =>
    have z := exchangeReturns e h (pack l ++ w)
    cases a <;> cases b <;> simp only [pack,List.append_assoc,List.cons_append,List.nil_append] at z ⊢
    · exact z.symm
    · exact z
  | trans _ _ i j => exact (i h).trans (j h)

def universal (x y : Word) :=
  ∀ u, Law u → faithful u → Erases u → ∀ h w, u (pack h ++ pack x ++ w) = u (pack h ++ pack y ++ w)

theorem separateGrade (x y : Word) (e : universal x y) (d : ℕ) (r : ℝ)
    (lo : 0 < r) (hi : r < 1) (rootEq : r + r^d = 1) : cost d x = cost d y := by
  have a : 0 < 1-r := by linarith
  have b : 1-r < 1 := by linarith
  have z := e _ (lawful a b) (fun w => (bounds a b _ w).2) (erasesRun _) [] []
  have m : U (run (1-r) false) x = U (run (1-r) false) y := by
    simpa only [U,pack,List.nil_append,List.append_nil] using z
  rw [refMass rootEq,refMass rootEq] at m
  exact (pow_right_strictAnti₀ lo hi).injective m

theorem exactInvariant (x y : Word) : universal x y ↔ clocks x = clocks y := by
  constructor
  · intro e
    have a := separateGrade x y e 1 (1/2) (by norm_num) (by norm_num) (by norm_num)
    have b := separateGrade x y e 2 golden root.1 root.2.1 (by linarith [root.2.2])
    rw [(grades x).1,(grades y).1] at a
    rw [(grades x).2,(grades y).2] at b
    simp only [clocks,depthPack,a,b]
  · exact fun z _ _ _ e => swapAll e ((sameClocks _ _).mp z)

-- Every local count assigning one to each genuine split and a fixed
-- amount to the sole compulsory move has this form.
def tally (fee : ℕ) : Bool → Word → ℕ
  | _,[] => 0
  | t,c::w => (if t then fee else 1) + tally fee (next t c) w

theorem localCounts (fee : ℕ) (x : Word) :
    tally fee false (pack x) = depth false (pack x) + fee * x.count true := by
  induction x with
  | nil => simp [tally,depth,pack]
  | cons b x ih => cases b <;> simp [tally,depth,pack,ticksAt,next,ih] <;> ring

theorem endpointChoices (x : Word) :
    tally 0 false (pack x) = (clocks x).2 ∧ tally 1 false (pack x) = (clocks x).1 := by
  simp only [localCounts,clocks,depthPack,zero_mul,one_mul]
  have a := census x
  omega

theorem allTimeSame (x y : Word) :
    (∀ T, additiveTime T → T x = T y) ↔ clocks x = clocks y := by
  rw [sameClocks,List.perm_iff_count]
  constructor
  · intro h c
    have a := h (fun z => (z.count c : ℝ)) (by
      intro u v
      simp [List.count_append])
    exact_mod_cast a
  · intro h T t
    rw [allClocks T t x,allClocks T t y,h false,h true]

-- Both coordinates are necessary to predict every possible erased weight.
-- Include the whole suffix support after the return.
abbrev Models := {u : W // Law u ∧ faithful u ∧ Erases u}
def responses (x : Word) := fun (m : Models) (h w : Word) =>
  m.val (pack h ++ pack x ++ w)

theorem responseEq (x y : Word) : responses x = responses y ↔ clocks x = clocks y := by
  rw [← exactInvariant]
  exact ⟨fun e u l f s h w => congrFun (congrFun (congrFun e ⟨u,l,f,s⟩) h) w,
    fun z => funext fun m => funext fun h => funext fun w =>
      z m.val m.property.1 m.property.2.1 m.property.2.2 h w⟩

def menu (x : Word) := future (pack x)

theorem sameMenu (x y : Word) : menu x = menu y :=
  (histories (returns x).1 (returns y).1).mpr ((returns x).2.trans (returns y).2.symm)

theorem clockRepair :
    ¬ Native.Rec menu responses ∧
    (∀ (Z : Type) (tag : Word → Z),
      Native.Rec (fun x => (menu x,tag x)) responses ↔
        ∀ x y, tag x = tag y → clocks x = clocks y) ∧
    Native.Rec (fun x => (menu x,clocks x)) responses := by
  have criterion (Z : Type) (tag : Word → Z) :
      Native.Rec (fun x => (menu x,tag x)) responses ↔
        ∀ x y, tag x = tag y → clocks x = clocks y := by
    unfold Native.Rec
    rw [Obelisk.recovery_iff_constant_on_fibres]
    exact ⟨fun d x y t => (responseEq _ _).mp (d _ _ (Prod.ext (sameMenu _ _) t)),
      fun q _ _ z => (responseEq _ _).mpr (q _ _ (Prod.mk.inj z).2)⟩
  refine ⟨?_,criterion,(criterion _ clocks).mpr (fun _ _ h => h)⟩
  intro d
  have z := (Obelisk.recovery_iff_constant_on_fibres _ _).mp d _ _ (sameMenu [false] [true])
  have bad := (responseEq _ _).mp z
  cases bad

theorem neitherClock :
    ¬ Native.Rec (fun x => (menu x,(clocks x).1)) responses ∧
    ¬ Native.Rec (fun x => (menu x,(clocks x).2)) responses := by
  constructor
  · intro d
    have e := (Obelisk.recovery_iff_constant_on_fibres _ _).mp d [false,false] [true]
      (Prod.ext (sameMenu _ _) rfl)
    have z := (responseEq _ _).mp e
    cases z
  · intro d
    have e := (Obelisk.recovery_iff_constant_on_fibres _ _).mp d [false] [true]
      (Prod.ext (sameMenu _ _) rfl)
    have z := (responseEq _ _).mp e
    cases z

-- A decoder can choose the word with all direct returns before excursions.
def canonical (n k : ℕ) := List.replicate (2*k-n) false ++ List.replicate (n-k) true

theorem canonicalCorrect (x : Word) :
    responses (canonical (clocks x).1 (clocks x).2) = responses x := by
  rw [responseEq,sameClocks,List.perm_iff_count]
  have a := census x
  intro b
  cases b <;> simp [canonical,clocks,depthPack,List.count_replicate] <;> omega

-- Giving the entire time map and the complete support still leaves p free.
def reading (p : Parameter) := (read p,clocks)
theorem rateRepair :
    ¬ Native.Rec reading lawAt ∧
    (∀ (Z : Type) (tag : Parameter → Z),
      Native.Rec (fun p => (reading p,tag p)) lawAt ↔ Function.Injective tag) ∧
    Native.Rec (fun p => (reading p,lawAt p [true])) lawAt := by
  have s (p q : Parameter) : reading p = reading q := Prod.ext (sameRecord p q) rfl
  have inj : Function.Injective lawAt := by
    intro p q z
    exact Subtype.ext (of_not_not fun n => distinct n z)
  refine ⟨?_,fun Z tag => ?_,?_⟩
  · intro d
    let a : Parameter := ⟨1/4,by norm_num,by norm_num⟩
    let b : Parameter := ⟨1/2,by norm_num,by norm_num⟩
    have bad := congrArg Subtype.val (inj ((Obelisk.recovery_iff_constant_on_fibres _ _).mp d a b (s a b)))
    norm_num [a,b] at bad
  · unfold Native.Rec
    rw [Obelisk.recovery_iff_constant_on_fibres]
    exact ⟨fun d x y t => inj (d _ _ (Prod.ext (s _ _) t)),
      fun i _ _ z => congrArg _ (i (Prod.mk.inj z).2)⟩
  · refine ⟨fun z => run z.val.2 false,fun p => ?_⟩
    change run (lawAt p [true]) false = lawAt p
    rw [show lawAt p [true] = p.val by simp [lawAt,price,run]]
    rfl

-- Each equal pair is stored as a tie. A mixed pair records a tick.
-- Replace the order of each tick independently, keeping the entire schedule.
inductive Schedule where
  | done
  | tie (b : Bool) (rest : Schedule)
  | tick (rest : Schedule)
open Schedule

def width : Schedule → ℕ
  | done => 0
  | tie _ s => width s
  | tick s => width s + 1

def write : Schedule → Word → Word
  | done,_ => []
  | tie b s,x => b::b::write s x
  | tick s,[] => false::true::write s []
  | tick s,b::x => b::(!b)::write s x

theorem differentOutputs (s : Schedule) (x y : Word) (a : x.length = width s)
    (b : y.length = width s) (e : write s x = write s y) : x = y := by
  induction s generalizing x y with
  | done => simp [width] at a b; rw [a,b]
  | tie i s ih => exact ih x y a b (List.cons.inj (List.cons.inj e).2).2
  | tick s ih =>
    cases x <;> cases y <;> simp [width] at a b
    obtain ⟨h,k⟩ := List.cons.inj e
    exact congrArg₂ List.cons h (ih _ _ a b (List.cons.inj k).2)

theorem orientations (s : Schedule) (x y : Word) : (write s x).Perm (write s y) := by
  induction s generalizing x y with
  | done => exact .nil
  | tie b s ih => exact .cons b (.cons b (ih _ _))
  | tick s ih =>
    have perm (a b : Bool) (u v : Word) (p : u.Perm v) :
        (a::(!a)::u).Perm (b::(!b)::v) := by
      cases a <;> cases b
      · exact .cons _ (.cons _ p)
      · exact (List.Perm.swap _ _ _).trans (.cons _ (.cons _ p))
      · exact (List.Perm.swap _ _ _).trans (.cons _ (.cons _ p))
      · exact .cons _ (.cons _ p)
    cases x <;> cases y <;> simp only [write] <;> apply perm <;> apply ih

def mass (u : W) (h w : Word) (s : Schedule) (x : Word) :=
  u (pack h ++ pack (write s x) ++ w)

-- Sum over the 2^n possible binary order records without identifying ties.
def wordsum (f : W) : ℕ → ℝ
  | 0 => f []
  | n+1 => wordsum (fun x => f (false::x)) n + wordsum (fun x => f (true::x)) n

theorem sumConstant (f : W) (c : ℝ) (e : ∀ x, f x = c) (n : ℕ) :
    wordsum f n = 2^n*c := by
  induction n generalizing f with
  | zero => simp [wordsum,e]
  | succ n ih =>
    rw [wordsum,ih _ (fun x => e _),ih _ (fun x => e _),pow_succ]
    ring

theorem fairOrder {u : W} (e : Erases u) (h w : Word) (s : Schedule) (bits : Word) :
    wordsum (mass u h w s) (width s) = 2^(width s) * mass u h w s bits :=
  sumConstant _ _ (fun x => swapAll e (orientations s x bits) h w) _

theorem fairGiven {u : W} (e : Erases u) (h w : Word) (s : Schedule) (bits : Word)
    (ok : 0 < wordsum (mass u h w s) (width s)) :
    mass u h w s bits / wordsum (mass u h w s) (width s) = 1 / 2^(width s) := by
  rw [div_eq_div_iff ok.ne' (by positivity),one_mul,mul_comm]
  exact (fairOrder e h w s bits).symm

-- One global change-rate law is selected only if raw change and
-- conditional order have the same odds in every context.
def calibrates (u : W) := ∀ h, U u (h++[true]) * U u (h++[false,true]) =
    U u (h++[false]) * U u (h++[true,false])

theorem calibration {u : W} (l : Law u) (f : faithful u) (e : Erases u) :
    calibrates u ↔ u = run (1/2) false := by
  have equal (h : Word) : U u (h++[false,true]) = U u (h++[true,false]) := by
    unfold U
    rw [packAppend,packAppend]
    simpa only [List.append_nil,pack] using exchangeReturns e h []
  constructor
  · intro c
    have half (h : Word) : U u (h++[true]) = U u (h++[false]) := by
      have k := c h
      rw [equal h] at k
      exact mul_right_cancel₀ ((f _).mpr (returns _).1).ne' k
    have a : 0 < (1:ℝ)/2 := by norm_num
    have b : (1:ℝ)/2 < 1 := by norm_num
    apply determined l (lawful a b)
    funext h
    induction h using List.reverseRecOn with
    | nil => exact l.unit
    | append_singleton h j ih =>
      have split := Uadd e h
      rw [half h] at split
      have m : U (run (1/2) false) (h++[j]) = U u h * (1/2) := by
        rw [ih]
        unfold U
        rw [packAppend,chain,(returns h).2]
        cases j <;> norm_num [pack,run,price,next]
      rw [m]
      cases j
      · linarith
      · rw [half h]; linarith
  · intro z h
    rw [equal h,z]
    unfold U
    rw [packAppend h [true],packAppend h [false],chain _ _ (pack h) (pack [true]),
        chain _ _ (pack h) (pack [false]),(returns h).2]
    norm_num [pack,run,price,next]

-- At most one symbol per complete pair. Probability of n consecutive ties.
def idle (p : ℝ) : ℕ → ℝ
  | 0 => 1
  | n+1 => U (run p false) [false,false] * idle p n +
      U (run p false) [true,true] * idle p n

theorem idleLaw (p : ℝ) (n : ℕ) :
    idle p n = (1 - 2*p*(1-p))^n := by
  induction n with
  | zero => simp [idle]
  | succ n ih =>
    rw [idle,ih,pow_succ]
    simp [U,pack,run,price,next]
    ring

theorem eventuallyTicks {p : ℝ} (a : 0 < p) (b : p < 1) :
    Filter.Tendsto (idle p) Filter.atTop (nhds 0) := by
  have q : 0 ≤ 1 - 2*p*(1-p) := by nlinarith [sq_nonneg (p-1/2)]
  have s : 1 - 2*p*(1-p) < 1 := by nlinarith
  rw [show idle p = fun n => (1 - 2*p*(1-p))^n from funext (idleLaw p)]
  exact tendsto_pow_atTop_nhds_zero_of_lt_one q s

-- A streaming order reader at return boundaries. The empty buffer
-- and the two pending first letters have distinct future outputs.
def emit : Option Bool → Bool → Option Bool
  | none,_ => none
  | some a,b => if a = b then none else some a

def storeNext : Option Bool → Bool → Option Bool
  | none,b => some b
  | some _,_ => none

def trace : Option Bool → Word → List (Option Bool)
  | _,[] => []
  | s,b::w => emit s b :: trace (storeNext s b) w

theorem pairTrace (a b : Bool) (w : Word) :
    trace none (a::b::w) = none :: (if a = b then none else some a) :: trace none w := rfl

theorem traceInj : Function.Injective trace := by
  intro a b e
  have x := congrFun e [false]
  have y := congrFun e [true]
  rcases a with _|(_|_) <;> rcases b with _|(_|_) <;> simp_all [trace,emit]

-- All three states occur after returns to the very same shape.
def sample : Option Bool → Word
  | none => []
  | some b => [b]

theorem attainable (s : Option Bool) :
    (sample s).foldl storeNext none = s ∧ lang false (pack (sample s)) ∧
    finish false (pack (sample s)) = false := by
  exact ⟨by cases s <;> rfl,returns _⟩

theorem readerRepair :
    ¬ Native.Rec (fun s => menu (sample s)) trace ∧
    (∀ (Z : Type) (tag : Option Bool → Z),
      Native.Rec (fun s => (menu (sample s),tag s)) trace ↔ Function.Injective tag) ∧
    Native.Rec (fun s => (menu (sample s),s)) trace := by
  refine ⟨?_,fun Z tag => ?_,⟨fun z => trace z.val.2,fun _ => rfl⟩⟩
  · intro d
    have z := traceInj ((Obelisk.recovery_iff_constant_on_fibres _ _).mp d none
      (some false) (sameMenu _ _))
    cases z
  · unfold Native.Rec
    rw [Obelisk.recovery_iff_constant_on_fibres]
    exact ⟨fun d x y t => traceInj (d _ _ (Prod.ext (sameMenu _ _) t)),
      fun j _ _ z => congrArg _ (j (Prod.mk.inj z).2)⟩

-- No exhaustive finite return tree has a deterministic bit label that
-- works at every interior rate. Focus on the all-direct leaf.
def direct : Refinement.Cut → Word
  | .leaf => []
  | .fork l _ => false :: direct l

def labeled (p : Parameter) (g : Word → Bool) (b : Bool) : W :=
  fun a => if g a = b then U (lawAt p) a else 0

theorem nonnegTotal {f : W} (h : ∀ x, 0 ≤ f x) (a : Word) (c : Refinement.Cut) :
    0 ≤ total f a c := by
  induction c generalizing a with
  | leaf => exact h _
  | fork _ _ i j => exact add_nonneg (i _) (j _)

theorem leafBound (p : Parameter) (g : Word → Bool) (c : Refinement.Cut) (a : Word) :
    U (lawAt p) (a ++ direct c) ≤ total (labeled p g (g (a ++ direct c))) a c := by
  have hn (b : Bool) (w : Word) : 0 ≤ labeled p g b w := by
    unfold labeled
    split
    · exact (bounds p.property.1 p.property.2 _ _).1
    · exact le_rfl
  induction c generalizing a with
  | leaf => simp [total,direct,labeled]
  | fork l r ih _ =>
    have z := ih (a++[false])
    simp only [List.append_assoc,List.cons_append,List.nil_append] at z
    rw [direct,total]
    exact le_trans z (le_add_of_nonneg_right (nonnegTotal (hn _) _ _))

theorem directWeight (p : Parameter) (c : Refinement.Cut) :
    U (lawAt p) (direct c) = (1-p.val)^(direct c).length := by
  induction c with
  | leaf => simp [U,lawAt,run,direct,pack]
  | fork l r a _ =>
    unfold U lawAt at *
    rw [direct,pack,run,List.length_cons,pow_succ']
    exact congrArg ((1-p.val)*·) a

theorem noDeadline (c : Refinement.Cut) (g : Word → Bool) :
    ∃ p : Parameter, ∃ b, 1/2 < total (labeled p g b) [] c := by
  let n := (direct c).length
  let p : Parameter := ⟨1/(4*((n:ℝ)+1)),by positivity,by
    rw [div_lt_iff₀ (by positivity)]
    linarith [Nat.cast_nonneg (α:=ℝ) n]⟩
  refine ⟨p,g (direct c),lt_of_lt_of_le ?_ (leafBound p g c [])⟩
  rw [List.nil_append,directWeight]
  change 1/2 < (1-p.val)^n
  rw [sub_eq_add_neg]
  apply lt_of_lt_of_le _ (one_add_mul_le_pow (by linarith [p.property.2] : -2 ≤ -p.val) n)
  have small : (n:ℝ)*p.val < 1/2 := by
    change (n:ℝ)*(1/(4*((n:ℝ)+1))) < 1/2
    field_simp
    linarith [Nat.cast_nonneg (α:=ℝ) n]
  linarith

-- Full support and erasure alone do not guarantee repeated ticks.
def sticky : W := fun h => (run 0 false h + run (1/2) false h)/2

theorem persistentTies : Law sticky ∧ faithful sticky ∧ Erases sticky ∧
    ∀ n, 1/2 ≤ sticky (List.replicate n false) := by
  have a : Law (run 0 false) :=
    ((reuseIff _).mpr ⟨0,le_rfl,by norm_num,rfl⟩).1
  have b : Law (run (1/2) false) := lawful (by norm_num) (by norm_num)
  have l : Law sticky := by
    refine ⟨by norm_num [sticky,run],fun h => ?_,fun h => ?_,fun h bad => ?_⟩
    · unfold sticky
      linarith [a.nonneg h,b.nonneg h]
    · unfold sticky
      rw [a.split h,b.split h]
      ring
    · unfold sticky
      rw [a.dead h bad,b.dead h bad]
      norm_num
  refine ⟨l,?_,(eraseExactly l).mpr ?_,?_⟩
  · intro h
    constructor
    · intro z
      by_contra bad
      exact z.ne' (l.dead _ bad)
    · intro ok
      have t := (bounds (p:=1/2) (by norm_num) (by norm_num) _ h).2.mpr ok
      unfold sticky
      linarith [a.nonneg h]
  · intro h w
    unfold sticky
    rw [exchangeReturns (erasesRun 0) h w,exchangeReturns (erasesRun (1/2)) h w]
  · intro n
    have t : run 0 false (List.replicate n false) = 1 := by
      induction n with
      | zero => rfl
      | succ n ih => simp [List.replicate_succ,run,price,next,ih]
    unfold sticky
    linarith [b.nonneg (List.replicate n false)]

end
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskSearch.memory_iff
#print axioms Refinement.exchangeReturns
#print axioms Refinement.refMass
#print axioms exclusion
#print axioms silentIff
#print axioms forcedChangesMenu
#print axioms dropIff
#print axioms depthAppend
#print axioms depthPack
#print axioms allClocks
#print axioms census
#print axioms sameClocks
#print axioms swapAll
#print axioms separateGrade
#print axioms exactInvariant
#print axioms localCounts
#print axioms endpointChoices
#print axioms allTimeSame
#print axioms responseEq
#print axioms sameMenu
#print axioms clockRepair
#print axioms neitherClock
#print axioms canonicalCorrect
#print axioms rateRepair
#print axioms differentOutputs
#print axioms orientations
#print axioms sumConstant
#print axioms fairOrder
#print axioms fairGiven
#print axioms calibration
#print axioms idleLaw
#print axioms eventuallyTicks
#print axioms pairTrace
#print axioms traceInj
#print axioms attainable
#print axioms readerRepair
#print axioms nonnegTotal
#print axioms leafBound
#print axioms directWeight
#print axioms noDeadline
#print axioms persistentTies
end Elapsed
