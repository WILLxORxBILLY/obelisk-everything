import Obelisk
import Reader
import Bias
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.Dimension.Finite

namespace OrderMemory
open Futures Weights Refinement RecursiveReader
noncomputable section
set_option autoImplicit false
local notation "A" => false
local notation "B" => true

-- Pooled observation. Sum over all ways to emit the given word from n
-- consecutive pairs. Neither tie values nor their locations are conditioned on.
def pair (f : W) (a b : Bool) : W := fun x => f (a::b::x)
def score : ℕ → W → W
  | 0,f,v => if v = [] then f [] else 0
  | n+1,f,v => score n (pair f A A) v + score n (pair f B B) v +
    match v with
    | [] => 0
    | b::x => score n (pair f b (!b)) x

def Reproduces (f : W) :=
  ∀ n k : ℕ, k ≤ n → ∃ c : ℝ, 0 < c ∧ ∀ x : Word, x.length = k → score n f x = c * f x

def futureLaw (f : W) (h : Word) : W := fun x => f (h++x) / f h
def forgets (f : W) := futureLaw f [A,B] = futureLaw f [B,A]

theorem impossible (n : ℕ) (f : W) (x : Word) (h : n < x.length) : score n f x = 0 := by
  induction n generalizing x f with
  | zero => cases x <;> simp_all [score]
  | succ n ih =>
    cases x with
    | nil => simp at h
    | cons b v =>
      rw [score,ih _ _ (by omega),ih _ _ (by omega)]
      rw [ih _ _ (by simp at h; omega)]
      norm_num

theorem maximal (f : W) (x : Word) : score x.length f x = f (RecursiveReader.code x) := by
  induction x generalizing f with
  | nil => simp [score,RecursiveReader.code]
  | cons b x ih =>
    simp only [List.length_cons,score,impossible x.length _ (b::x) (by simp),ih,zero_add]
    rfl

theorem linear (n : ℕ) (f : W) (c : ℝ) (x : Word) :
    score n (fun y => c * f y) x = c * score n f x := by
  induction n generalizing f x with
  | zero => simp only [score]; split <;> simp
  | succ n ih =>
    have aux (a b : Bool) (v : Word) :
        score n (pair (fun y => c*f y) a b) v = c * score n (pair f a b) v := ih _ _
    cases x <;> simp [score,aux,mul_add]

theorem conditionalEquals {f : W} (p : ∀ x, 0 < f x) :
    forgets f ↔ ∀ x, pair f A B x * f [B,A] = pair f B A x * f [A,B] := by
  unfold forgets futureLaw
  rw [funext_iff]
  exact forall_congr' fun x => div_eq_div_iff (p _).ne' (p _).ne'

-- Only bounded tests are needed to settle the first marginal.
def silence (f : W) (L : ℕ) := ∀ x : Word, x.length ≤ L →
    pair f A B x * f [B,A] = pair f B A x * f [A,B]

theorem codeLength (x : Word) : (RecursiveReader.code x).length = 2*x.length := by
  induction x with
  | nil => rfl
  | cons b x ih => simp [RecursiveReader.code,ih]; omega

theorem ratio {f : W} (r : Reproduces f) :
    ∃ t : ℝ, 0 < t ∧ f [A,B] = t * f [A] ∧ f [B,A] = t * f [B] := by
  obtain ⟨c,pos,h⟩ := r 1 1 le_rfl
  exact ⟨c,pos,(maximal f [A]).symm.trans (h [A] rfl),
    (maximal f [B]).symm.trans (h [B] rfl)⟩

theorem first {f : W} (r : Reproduces f) {L : ℕ} (h : silence f L)
    (v : Word) (l : 2*v.length ≤ L) : f (A::v)*f [B] = f (B::v)*f [A] := by
  obtain ⟨t,tp,a,b⟩ := ratio r
  obtain ⟨c,cp,g⟩ := r (v.length+1) (v.length+1) le_rfl
  have i : pair f A B (RecursiveReader.code v) = c*f (A::v) :=
    (maximal f (A::v)).symm.trans (g _ rfl)
  have j : pair f B A (RecursiveReader.code v) = c*f (B::v) :=
    (maximal f (B::v)).symm.trans (g _ rfl)
  have z := h (RecursiveReader.code v) (by rw [codeLength]; exact l)
  rw [i,j,a,b] at z
  apply mul_left_cancel₀ (mul_pos cp tp).ne'
  linarith only [z]

theorem blocks {f : W} (p : ∀ x, 0 < f x) (r : Reproduces f)
    {L : ℕ} (h : silence f L) (x : Word) (l : 2*(x.length+1) ≤ L) :
    pair f A A x = pair f A B x ∧ pair f B B x = pair f B A x ∧
    pair f A B x * f [B] = pair f B A x * f [A] := by
  obtain ⟨t,tp,a,b⟩ := ratio r
  have z := h x (by omega)
  rw [a,b] at z
  have m : pair f A B x * f [B] = pair f B A x * f [A] := by
    apply mul_left_cancel₀ tp.ne'
    linarith only [z]
  exact ⟨mul_right_cancel₀ (p [B]).ne' ((first r h (A::x) l).trans m.symm),
    mul_right_cancel₀ (p [A]).ne' ((first r h (B::x) l).symm.trans m),m⟩

theorem two (f : W) (a : Bool) :
    score 2 f [a] = (pair f A A [a,!a] + pair f B B [a,!a]) +
      (pair f a (!a) [A,A] + pair f a (!a) [B,B]) := by
  simp [score,pair]

theorem six {f : W} (p : ∀ x, 0 < f x) (r : Reproduces f) (h : silence f 6) :
    f [A] = f [B] := by
  obtain ⟨d,_,g⟩ := r 2 2 le_rfl
  have i : pair f A B [A,B] = pair f A B [B,A] := by
    change f (RecursiveReader.code [A,A]) = f (RecursiveReader.code [A,B])
    rw [← maximal f [A,A],← maximal f [A,B]]
    change score 2 f [A,A] = score 2 f [A,B]
    rw [g [A,A] rfl,g [A,B] rfl]
    exact congrArg (d*·) (blocks p r h [] (by decide)).1
  have j : pair f B A [A,B] = pair f B A [B,A] := by
    apply mul_right_cancel₀ (p [A]).ne'
    rw [← (blocks p r h [A,B] (by decide)).2.2,← (blocks p r h [B,A] (by decide)).2.2,i]
  let S := pair f A B [A,B] + pair f B A [A,B]
  have pos : 0 < S := add_pos (p _) (p _)
  obtain ⟨c,_,g'⟩ := r 2 1 (by decide)
  have a : S + (pair f A B [A,A] + pair f A B [B,B]) = c*f [A] := by
    have u := g' [A] rfl
    rw [two] at u
    simp only [Bool.not_false] at u
    rw [(blocks p r h [A,B] (by decide)).1,(blocks p r h [A,B] (by decide)).2.1] at u
    exact u
  have b : S + (pair f B A [A,A] + pair f B A [B,B]) = c*f [B] := by
    have u := g' [B] rfl
    rw [two] at u
    simp only [Bool.not_true] at u
    rw [(blocks p r h [B,A] (by decide)).1,(blocks p r h [B,A] (by decide)).2.1,← i,← j] at u
    exact u
  apply mul_left_cancel₀ pos.ne'
  linarith only [congrArg (· * f [B]) a,congrArg (· * f [A]) b,
    (blocks p r h [A,A] (by decide)).2.2,(blocks p r h [B,B] (by decide)).2.2]

def Flat (f : W) (k : ℕ) := ∀ x y : Word, x.length = k → y.length = k → f x = f y

theorem flatAll {f : W} (p : ∀ x, 0 < f x) (r : Reproduces f) (h : forgets f) :
    ∀ k, Flat f k := by
  have allL (L : ℕ) : silence f L := fun x _ => (conditionalEquals p).mp h x
  have ab := six p r (allL 6)
  let g := pair f A B
  have equal (a b : Bool) : pair f a b = g := by
    funext x
    obtain ⟨i,j,k⟩ := blocks p r (allL _) x le_rfl
    rw [ab] at k
    have t := mul_right_cancel₀ (p [B]).ne' k
    cases a <;> cases b
    · exact i
    · rfl
    · exact t.symm
    · exact j.trans t.symm
  have eq (n : ℕ) (b : Bool) (x : Word) :
      score (n+1) f (b::x) = score n g (b::x) + score n g (b::x) + score n g x := by
    rw [score,equal A A,equal B B]
    exact congrArg (fun t => score n g (b::x) + score n g (b::x) + score n t x) (equal b (!b))
  suffices ∀ k, Flat f k ∧ ∀ n, Flat (score n g) k from fun k => (this k).1
  intro k
  induction k with
  | zero =>
    have z (v : W) : Flat v 0 := by
      intro x y a b
      simp at a b
      rw [a,b]
    exact ⟨z _,fun _ => z _⟩
  | succ k ih =>
    have u : Flat f (k+1) := by
      rintro (_|⟨a,x⟩) (_|⟨b,y⟩) hx hy <;> simp at hx hy
      obtain ⟨c,cp,t⟩ := r (k+1) (k+1) le_rfl
      apply mul_left_cancel₀ cp.ne'
      have lx : (a::x).length = k+1 := by simp [hx]
      have ly : (b::y).length = k+1 := by simp [hy]
      rw [← t _ lx,← t _ ly,eq,eq,impossible k _ _ (by omega),impossible k g (b::y) (by omega),
        ih.2 k x y hx hy]
    refine ⟨u,fun n => ?_⟩
    rintro (_|⟨a,x⟩) (_|⟨b,y⟩) hx hy <;> simp at hx hy
    have lx : (a::x).length = k+1 := by simp [hx]
    have ly : (b::y).length = k+1 := by simp [hy]
    by_cases l : k ≤ n
    · obtain ⟨c,_,t⟩ := r (n+1) (k+1) (by omega)
      have w : score (n+1) f (a::x) = score (n+1) f (b::y) := by
        rw [t _ lx,t _ ly,u _ _ lx ly]
      rw [eq,eq,ih.2 n x y hx hy] at w
      linarith only [w]
    · rw [impossible n _ _ (by omega),impossible n _ _ (by omega)]

theorem positiveU {u : W} (f : faithful u) (x : Word) : 0 < U u x :=
  (f _).mpr (returns x).1

theorem rigid {u : W} (l : Law u) (p : faithful u) (r : Reproduces (U u)) :
    forgets (U u) ↔ u = fair := by
  constructor
  · intro h
    have z := flatAll (positiveU p) r h
    apply determined l fairLaw.1
    funext x
    induction x using List.reverseRecOn with
    | nil => exact l.unit.trans fairLaw.1.unit.symm
    | append_singleton w b ih =>
      have step (v : W) (a : Law v) (e : ∀ i j : Bool, U v (w++[i]) = U v (w++[j])) :
          U v w = U v (w++[b]) + U v (w++[b]) := by
        rw [← e A b]
        have s : U v w = U v (w++[A]) + U v (w++[B]) := by
          simpa only [U,packAppend,pack] using splitReturn a w
        exact s.trans (congrArg (_ + ·) (e B A))
      have s := step u l (fun i j => z (w.length+1) _ _ (by simp) (by simp))
      have t := step fair fairLaw.1 (fun i j => by simp [fairWeight])
      linarith only [s,t,ih]
  · rintro rfl
    unfold forgets futureLaw
    funext x
    simp [fairWeight]

theorem erasure {u : W} (l : Law u) (p : faithful u) (r : Reproduces (U u)) :
    forgets (U u) ↔ Erases u := by
  constructor
  · intro h
    rw [(rigid l p r).mp h]
    exact fairLaw.2.2
  · intro e
    unfold forgets
    funext x
    have sw (w : Word) : U u ([A,B]++w) = U u ([B,A]++w) := by
      unfold U
      rw [packAppend,packAppend]
      simpa only [pack,List.nil_append] using exchangeReturns e [] (pack w)
    exact congrArg₂ (· / ·) (sw x) (sw [])

theorem calibrate {u : W} (l : Law u) (p : faithful u) (r : Reproduces (U u)) :
    forgets (U u) → Elapsed.calibrates u := fun h =>
  (Elapsed.calibration l p ((erasure l p r).mp h)).mpr ((rigid l p r).mp h)

-- Both the fair law and every biased adversary have the same counts
-- of emissions. No observation of counts alone can tell them apart.
def chance : ℕ → ℕ → ℝ
  | 0,0 => 1
  | 0,_+1 => 0
  | n+1,0 => chance n 0 / 2
  | n+1,k+1 => (chance n (k+1) + chance n k) / 2

theorem chancePos (n k : ℕ) : 0 ≤ chance n k ∧ (k ≤ n → 0 < chance n k) := by
  induction n generalizing k with
  | zero => cases k <;> simp [chance]
  | succ n ih =>
    cases k with
    | zero => exact ⟨(half_pos ((ih 0).2 (Nat.zero_le _))).le,fun _ => half_pos ((ih 0).2 (Nat.zero_le _))⟩
    | succ k =>
      rw [chance]
      exact ⟨div_nonneg (add_nonneg (ih _).1 (ih _).1) (by norm_num),
        fun e => half_pos (add_pos_of_nonneg_of_pos (ih _).1 ((ih k).2 (by omega)))⟩

theorem fairScores (n : ℕ) (v : Word) :
    score n (U fair) v = chance n v.length * U fair v := by
  have h (a b : Bool) : pair (U fair) a b = fun x => 1/4 * U fair x := by
    funext x
    simp [pair,fairWeight,pow_succ]
    ring
  induction n generalizing v with
  | zero => cases v <;> simp [score,chance]
  | succ n ih =>
    cases v with
    | nil => simp only [score,h,linear,ih,List.length_nil,chance]; ring
    | cons b x =>
      have t : U fair (b::x) = U fair x / 2 := by
        simp [fairWeight,pow_succ]
        ring
      simp only [score,h,linear,ih,List.length_cons,chance,t]
      ring

theorem fairExample : Reproduces (U fair) := by
  intro n k h
  exact ⟨chance n k,(chancePos n k).2 h,fun x hx => by rw [fairScores,hx]⟩

open RecursiveBias
theorem expandedScores (p : Parameter) (n : ℕ) (f : W) (v : Word) :
    score n (expand p f) v = chance n v.length * f v := by
  have tie (g : W) (a : Bool) : pair (expand p g) a a =
      fun x => m p a / 2 * expand p g x := by funext x; simp [pair,expand]
  have tick (g : W) (a : Bool) : pair (expand p g) a (!a) =
      fun x => 1/2 * expand p (fun w => g (a::w)) x := by
    funext x; cases a <;> simp [pair,expand] <;> ring
  induction n generalizing f v with
  | zero => cases v <;> simp [score,chance,expand]
  | succ n ih =>
    cases v <;> simp only [score,tie,tick,linear,ih,List.length_cons,List.length_nil,chance,m,
      Bool.false_eq_true,↓reduceIte] <;> ring

theorem rivals (p : Parameter) : Reproduces (U (raw p)) := by
  rw [returnsLaw]
  intro n k h
  refine ⟨chance n k,(chancePos n k).2 h,fun x hx => ?_⟩
  have z := expandedScores p n (limitLaw p) x
  rw [← fixed,hx] at z
  exact z

theorem rootBias (p : Parameter) (a : Bool) :
    U (raw p) [a,!a] = m p a / 2 := by
  rw [returnsLaw]
  have h := (recursiveLaw p (.tick .done) [a] rfl).2
  simpa [Elapsed.write,factor,marginal,div_eq_mul_inv,mul_comm] using h

def order (a : Bool) : Word := [a,!a]
def view (a : Bool) := (play (Native.path 0) (pack (order a)),
  Elapsed.menu (order a),Elapsed.clocks (order a))
def forecast (u : W) (a : Bool) := futureLaw (U u) (order a)

theorem sameView (a b : Bool) : view a = view b := by
  have c : Elapsed.clocks (order a) = Elapsed.clocks (order b) := by
    cases a <;> cases b <;> rfl
  exact Prod.ext ((loops _).2.trans (loops _).2.symm) (Prod.ext (Elapsed.sameMenu _ _) c)

theorem sameSupport (a b : Bool) :
    ObeliskSearch.SameFuture question (future (pack (order a))) (future (pack (order b))) := by
  have irr : ObeliskSearch.Irredundant question :=
    fun _ j n => ⟨j,rfl,fun e => n (Eq.symm e)⟩
  rw [ObeliskSearch.memory_iff irr]
  exact fun _ => by rw [show future (pack (order a)) = future (pack (order b)) from
    Elapsed.sameMenu _ _]

theorem physical {u : W} (l : Law u) (p : faithful u) (r : Reproduces (U u)) :
    Native.Rec view (forecast u) ↔ u = fair := by
  unfold Native.Rec
  rw [Obelisk.recovery_iff_constant_on_fibres,← rigid l p r]
  constructor
  · exact fun h => h A B (sameView A B)
  · intro h a b _
    cases a <;> cases b
    · rfl
    · exact h
    · exact Eq.symm h
    · rfl

theorem repair {u : W} (l : Law u) (p : faithful u) (r : Reproduces (U u)) (ne : u ≠ fair) :
    ¬ Native.Rec view (forecast u) ∧
    (∀ (Z : Type) (tag : Bool → Z),
      Native.Rec (fun b => (view b,tag b)) (forecast u) ↔ tag A ≠ tag B) ∧
    Native.Rec (fun b => (view b,b)) (forecast u) := by
  refine ⟨fun h => ne ((physical l p r).mp h),fun Z tag => ?_,
    ⟨fun z => forecast u z.val.2,fun _ => rfl⟩⟩
  unfold Native.Rec
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun d e => ne ((rigid l p r).mp (d A B (Prod.ext (sameView _ _) e)))
  · intro h a b e
    have t := (Prod.mk.inj e).2
    cases a <;> cases b
    · rfl
    · exact False.elim (h t)
    · exact False.elim (h t.symm)
    · rfl

-- A quantitative obstruction in the previous full-support family.
-- A mixed block in the source consumes one parent letter.
def prefixLaw (f : W) (h : Word) : W := fun x => f (h++x)
theorem mixed (p : Parameter) (f : W) (h v : Word) :
    expand p f (RecursiveReader.code h ++ v) =
      (1/2 : ℝ)^h.length * expand p (prefixLaw f h) v := by
  induction h generalizing f with
  | nil => simp [RecursiveReader.code,show prefixLaw f [] = f from rfl]
  | cons a h ih =>
    have ne : a ≠ (!a) := by cases a <;> decide
    rw [RecursiveReader.code,List.cons_append,List.cons_append,expand,ite_eq_right ne,ih,
      List.length_cons,pow_succ]
    rw [show prefixLaw f (a::h) = prefixLaw (fun y => f (a::y)) h from rfl]
    ring

theorem scaleExpand (p : Parameter) (f : W) (c : ℝ) (x : Word) :
    expand p (fun v => f v / c) x = expand p f x / c := by
  match x with
  | [] => rfl
  | [a] => rw [expand,expand]; ring
  | a::b::x =>
    simp only [expand]
    split
    · rw [scaleExpand p f c x]; ring
    · rw [scaleExpand p (fun w => f (a::w)) c x]; ring

theorem encodedFuture (p : Parameter) (h : Word) :
    futureLaw (limitLaw p) (RecursiveReader.code h) = expand p (futureLaw (limitLaw p) h) := by
  funext v
  have m1 := mixed p (limitLaw p) h v
  have m2 := mixed p (limitLaw p) h []
  rw [← fixed] at m1 m2
  rw [List.append_nil,expand,show prefixLaw (limitLaw p) h [] = limitLaw p h by
    simp [prefixLaw]] at m2
  unfold futureLaw
  rw [m1,m2]
  change _ = expand p (fun x => prefixLaw (limitLaw p) h x / limitLaw p h) v
  rw [scaleExpand]
  exact mul_div_mul_left _ _ (by positivity)

def separatesAt (f g : W) (k : ℕ) :=
  (∀ x : Word, x.length ≤ k → f x = g x) ∧
  ∃ y : Word, y.length = k+1 ∧ f y ≠ g y

theorem stretch (p : Parameter) (f g : W) (k : ℕ) (h : separatesAt f g k) :
    separatesAt (expand p f) (expand p g) (2*k) := by
  refine ⟨localize p f g k h.1,?_⟩
  obtain ⟨v,l,ne⟩ := h.2
  cases v using List.reverseRecOn with
  | nil => simp at l
  | append_singleton x b =>
    have t : x.length = k := by simpa using l
    refine ⟨RecursiveReader.code x ++ [b],by simp [codeLength,t],?_⟩
    rw [mixed,mixed,expand,expand]
    simp only [prefixLaw,List.append_nil,h.1 x t.le]
    intro e
    have z := mul_left_cancel₀ (by positivity : (1/2 : ℝ)^x.length ≠ 0) e
    apply ne
    linarith only [z]

def nest : ℕ → Bool → Word
  | 0,b => [b]
  | d+1,b => RecursiveReader.code (nest d b)

theorem pairMass (p : Parameter) (a b : Bool) :
    limitLaw p [a,b] = m p a / 2 := by
  have t := congrFun (fixed p) [a,b]
  by_cases h : a=b
  · simpa [expand,h,(valid p).1] using t
  · simpa [expand,h,marginal] using t

theorem early (p : Parameter) (a b : Bool) :
    futureLaw (limitLaw p) [a] [b] = 1/2 := by
  simp only [futureLaw,List.cons_append,List.nil_append,pairMass,marginal]
  have z := (RecursiveBias.positive p a).ne'
  field_simp

theorem third (p : Parameter) :
    futureLaw (limitLaw p) [A] [A,A] = (1-p.val)/2 ∧
    futureLaw (limitLaw p) [B] [A,A] = (1-p.val)/4+1/8 := by
  have a := congrFun (fixed p) [A,A,A]
  have b := congrFun (fixed p) [B,A,A]
  simp [expand,pairMass,marginal,m,(valid p).1] at a b
  have s := p.property.1.ne'
  have t := (sub_pos.mpr p.property.2).ne'
  simp [futureLaw,a,b,marginal,m]
  constructor <;> field_simp; ring

theorem hierarchy (p : Parameter) (ne : p.val ≠ 1/2) (d : ℕ) :
    separatesAt (futureLaw (limitLaw p) (nest d A))
      (futureLaw (limitLaw p) (nest d B)) (2^d) := by
  induction d with
  | zero =>
    rw [pow_zero,nest,nest]
    refine ⟨?_,⟨[A,A],rfl,?_⟩⟩
    · intro x l
      match x with
      | [] => simp [futureLaw,((valid p).2.1 _).ne']
      | [b] => rw [early,early]
      | a::b::x => simp at l
    · rw [(third p).1,(third p).2]
      exact fun e => ne (by linarith)
  | succ d ih =>
    rw [nest,nest,encodedFuture,encodedFuture,pow_succ']
    exact stretch p _ _ _ ih

theorem exactTest (p : Parameter) :
    forecast (raw p) A [A,B,A] - forecast (raw p) B [A,B,A] = (1-2*p.val)/32 := by
  unfold forecast
  rw [returnsLaw]
  change futureLaw (limitLaw p) (RecursiveReader.code [A]) (RecursiveReader.code [A]++[A]) -
    futureLaw (limitLaw p) (RecursiveReader.code [B]) (RecursiveReader.code [A]++[A]) = _
  rw [encodedFuture,encodedFuture,mixed,mixed,expand,expand]
  change (1/2 : ℝ)^1 * (m p A / 2 * futureLaw (limitLaw p) [A] [A] +
    futureLaw (limitLaw p) [A] [A,A] / 2) - (1/2 : ℝ)^1 *
    (m p A / 2 * futureLaw (limitLaw p) [B] [A] + futureLaw (limitLaw p) [B] [A,A] / 2) = _
  rw [early,early,(third p).1,(third p).2]
  ring

-- Any finite catalogue of conditional laws has a common distinguishing horizon.
-- This step concerns states determined by the realized history.
theorem noFiniteStates (p : Parameter) (ne : p.val ≠ 1/2)
    {S : Type} [Fintype S] (state : Word → S) (predict : S → W) :
    ¬ ∀ x, predict (state x) = futureLaw (U (raw p)) x := by
  intro h
  rw [returnsLaw] at h
  have distinguish (z : S × S) : ∃ w, predict z.1 ≠ predict z.2 →
      predict z.1 w ≠ predict z.2 w := by
    by_cases e : predict z.1 = predict z.2
    · exact ⟨[],fun ne' => False.elim (ne' e)⟩
    · obtain ⟨w,k⟩ := Function.ne_iff.mp e
      exact ⟨w,fun _ => k⟩
  choose test ok using distinguish
  let d := Finset.univ.sup fun z : S × S => (test z).length
  let z : S × S := (state (nest d A),state (nest d B))
  have l : (test z).length ≤ d := Finset.le_sup (f:=fun y => (test y).length) (Finset.mem_univ z)
  have t := hierarchy p ne d
  rw [← h,← h] at t
  obtain ⟨v,_,w⟩ := t.2
  have bad := ok z (fun e => w (congrFun e v))
  exact bad (t.1 _ (l.trans d.lt_two_pow_self.le))


-- Sharpness. If at each length we admit just the shortest possible input
-- window, a single biased start followed by fair returns survives forever.
def start (p : Parameter) : W
  | [] => 1
  | b::w => m p b * run (1/2) b w

theorem startLaw (p : Parameter) : Law (start p) ∧ faithful (start p) := by
  have pos (w : Word) : 0 ≤ start p w ∧ (0 < start p w ↔ lang false w) := by
    cases w with
    | nil => simp [start,lang]
    | cons c w =>
      have k := bounds (p:=1/2) (by norm_num) (by norm_num) c w
      rw [start,mul_pos_iff_of_pos_left (RecursiveBias.positive p c),k.2]
      exact ⟨mul_nonneg (RecursiveBias.positive _ _).le k.1,
        by cases c <;> simp [lang,admissible,next]⟩
  refine ⟨⟨rfl,fun w => (pos w).1,?_,?_⟩,fun w => (pos w).2⟩
  · rintro (_ | ⟨c,w⟩)
    · simp [start,m,run]
    · simp only [List.cons_append,start,chain]
      cases finish c w <;> simp [price,run]
      ring
  · intro w bad
    exact le_antisymm (le_of_not_gt ((pos w).2.not.mpr bad)) (pos w).1

theorem startU (p : Parameter) (b : Bool) (w : Word) :
    U (start p) (b::w) = m p b * (1/2)^w.length := by
  have t := fairWeight w
  unfold U fair at t
  rw [div_pow,one_pow]
  cases b
  · exact congrArg (m p A * ·) t
  · change m p B * (price (1/2) B B * run (1/2) A (pack w)) = _
    rw [show price (1/2) B B = 1 by rfl,one_mul,t]

theorem weakReproduction (p : Parameter) (v : Word) :
    score v.length (U (start p)) v = (1/2)^v.length * U (start p) v := by
  rw [maximal]
  cases v with
  | nil => simp [RecursiveReader.code]
  | cons a v =>
    rw [RecursiveReader.code,startU,startU,List.length_cons,codeLength,List.length_cons,
      two_mul,pow_succ,pow_add,pow_succ]
    ring

theorem startForgets (p : Parameter) : forgets (U (start p)) := by
  rw [conditionalEquals (positiveU (startLaw p).2)]
  intro w
  simp only [pair,startU,List.length_cons,List.length_nil]
  ring

theorem weakBias (p : Parameter) (ne : p.val ≠ 1/2) :
    U (start p) [A,B] ≠ U (start p) [B,A] ∧
    ¬ Reproduces (U (start p)) ∧ ¬ Erases (start p) := by
  have sep : U (start p) [A,B] ≠ U (start p) [B,A] := by
    simp [startU,m]
    intro e; exact ne (by linarith)
  have fail : ¬ Erases (start p) := by
    intro e
    apply sep
    simpa only [U,pack,List.nil_append,List.append_nil] using exchangeReturns e [] []
  exact ⟨sep,fun r => fail ((erasure (startLaw p).1 (startLaw p).2 r).mp (startForgets p)),fail⟩


theorem shortWitness {f : W} (p : ∀ x, 0 < f x) (r : Reproduces f)
    (bias : f [A,B] ≠ f [B,A]) :
    ∃ x : Word, x.length ≤ 6 ∧ futureLaw f [A,B] x ≠ futureLaw f [B,A] x := by
  by_contra! h
  have q : silence f 6 := by
    intro x l
    exact (div_eq_div_iff (p [A,B]).ne' (p [B,A]).ne').mp (h x l)
  obtain ⟨t,_,a,b⟩ := ratio r
  exact bias (a.trans ((congrArg (t * ·) (six p r q)).trans b.symm))

-- General state sufficiency implication. Equality of states is additional
-- physical information beyond the equality of the menu of legal words.
theorem stateLaw {u : W} (l : Law u) (p : faithful u) (r : Reproduces (U u))
    {S : Type} (state : Word → S) (predict : S → W)
    (sufficient : ∀ h, predict (state h) = futureLaw (U u) h)
    (same : state [A,B] = state [B,A]) :
    Erases u ∧ Elapsed.calibrates u ∧ u = fair := by
  have h : forgets (U u) := (sufficient _).symm.trans
    ((congrArg predict same).trans (sufficient _))
  exact ⟨(erasure l p r).mp h,calibrate l p r h,(rigid l p r).mp h⟩

-- History-dependent posteriors over any fixed finite catalogue of
-- conditional laws fail. The coefficients may even be signed.
theorem hiddenBound (p : Parameter) (ne : p.val ≠ 1/2)
    {S : Type} [Fintype S] (coeff : Word → S → ℝ) (basis : S → W)
    (rep : ∀ h v, futureLaw (U (raw p)) h v = ∑ s, coeff h s * basis s v)
    (N : ℕ) : N ≤ Fintype.card S := by
  classical
  rw [returnsLaw] at rep
  let D (i : Fin N) : S → ℝ := fun s => coeff (nest i.val A) s - coeff (nest i.val B) s
  let diff (i : Fin N) (v : Word) := futureLaw (limitLaw p) (nest i.val A) v -
    futureLaw (limitLaw p) (nest i.val B) v
  have expandD (i : Fin N) (v : Word) : diff i v = ∑ s, D i s * basis s v := by
    unfold diff
    rw [rep,rep,← Finset.sum_sub_distrib]
    simp only [D,sub_mul]
  have independent : LinearIndependent ℝ D := by
    rw [Fintype.linearIndependent_iff]
    intro c z i
    by_contra bad
    let T := Finset.univ.filter (fun j => c j ≠ 0)
    have inhabited : T.Nonempty := ⟨i,Finset.mem_filter.mpr ⟨Finset.mem_univ _,bad⟩⟩
    let a := T.min' inhabited
    have ca : c a ≠ 0 := (Finset.mem_filter.mp (T.min'_mem inhabited)).2
    obtain ⟨v,len,gap⟩ := (hierarchy p ne a.val).2
    have vanish (s : S) : ∑ j, c j * D j s = 0 := by
      simpa only [Finset.sum_apply,Pi.smul_apply,smul_eq_mul,Pi.zero_apply] using congrFun z s
    have test : (∑ j, c j * diff j v) = 0 := by
      simp only [expandD,Finset.mul_sum,← mul_assoc]
      rw [Finset.sum_comm]
      simp only [← Finset.sum_mul,vanish,zero_mul,Finset.sum_const_zero]
    rw [Finset.sum_eq_single a] at test
    · exact (mul_ne_zero ca (sub_ne_zero.mpr gap)) test
    · intro j _ ja
      by_cases cj : c j = 0
      · rw [cj,zero_mul]
      · have small : a < j := lt_of_le_of_ne
          (T.min'_le j (Finset.mem_filter.mpr ⟨Finset.mem_univ _,cj⟩)) (Ne.symm ja)
        have large : 2^a.val < (2:ℕ)^j.val :=
          Nat.pow_lt_pow_right (by decide) (Fin.lt_def.mp small)
        have same := (hierarchy p ne j.val).1 v (by omega)
        exact mul_eq_zero.mpr (Or.inr (sub_eq_zero.mpr same))
    · exact fun h => False.elim (h (Finset.mem_univ _))
  simpa only [Fintype.card_fin,Module.finrank_pi] using independent.fintype_card_le_finrank

theorem noFiniteMixture (p : Parameter) (ne : p.val ≠ 1/2)
    {S : Type} [Fintype S] (coeff : Word → S → ℝ) (basis : S → W) :
    ¬ ∀ h v, futureLaw (U (raw p)) h v = ∑ s, coeff h s * basis s v := by
  intro h
  exact Nat.not_succ_le_self _ (hiddenBound p ne coeff basis h (Fintype.card S+1))
end

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskSearch.memory_iff
#print axioms Refinement.eraseExactly
#print axioms RecursiveBias.fixed
#print axioms impossible
#print axioms maximal
#print axioms linear
#print axioms conditionalEquals
#print axioms codeLength
#print axioms ratio
#print axioms first
#print axioms blocks
#print axioms two
#print axioms six
#print axioms flatAll
#print axioms positiveU
#print axioms rigid
#print axioms erasure
#print axioms calibrate
#print axioms chancePos
#print axioms fairScores
#print axioms fairExample
#print axioms expandedScores
#print axioms rivals
#print axioms rootBias
#print axioms sameView
#print axioms sameSupport
#print axioms physical
#print axioms repair
#print axioms mixed
#print axioms scaleExpand
#print axioms encodedFuture
#print axioms stretch
#print axioms pairMass
#print axioms early
#print axioms third
#print axioms hierarchy
#print axioms exactTest
#print axioms noFiniteStates
#print axioms startLaw
#print axioms startU
#print axioms weakReproduction
#print axioms startForgets
#print axioms weakBias
#print axioms shortWitness
#print axioms stateLaw
#print axioms hiddenBound
#print axioms noFiniteMixture
end OrderMemory
