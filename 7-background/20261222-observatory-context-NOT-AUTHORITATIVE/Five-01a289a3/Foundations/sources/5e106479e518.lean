import Obelisk
import Elapsed

namespace RecursiveBias
open Futures Weights Refinement Elapsed
set_option autoImplicit false
noncomputable section

def m (p : Parameter) (a : Bool) := if a then p.val else 1-p.val
theorem positive (p : Parameter) (a : Bool) : 0 < m p a := by
  cases a
  · exact sub_pos.mpr p.property.2
  · exact p.property.1

-- Independently insert AA or BB, or use the next parent symbol to spell
-- AB or BA. The singleton clause sums the two possible completions.
def expand (p : Parameter) : W → W
  | f,[] => f []
  | f,[a] => m p a / 2 * f [] + f [a] / 2
  | f,a::b::x => if a=b then m p a / 2 * expand p f x
                 else expand p (fun y => f (a::y)) x / 2

theorem good (p : Parameter) (f : W) (h : ∀ x, 0 < f x) (x : Word) :
    0 < expand p f x := by
  match x with
  | [] => exact h []
  | [a] =>
    rw [expand]
    exact add_pos (mul_pos (half_pos (positive _ _)) (h _)) (half_pos (h _))
  | a::b::x =>
    rw [expand]
    split
    · exact mul_pos (half_pos (positive _ _)) (good p f h x)
    · exact half_pos (good p (fun y => f (a::y)) (fun _ => h _) x)

theorem splits (p : Parameter) (f : W) (h : Additive f) (x : Word) :
    expand p f x = expand p f (x++[false]) + expand p f (x++[true]) := by
  match x with
  | [] =>
    have z := h []
    simp [expand,m] at z ⊢
    linarith
  | [a] => cases a <;> simp [expand]; ring
  | a::b::x =>
    simp only [List.cons_append,expand]
    split
    · rw [splits p f h x,mul_add]
    · rw [splits p (fun y => f (a::y)) (fun y => h (a::y)) x,add_div]

theorem localize (p : Parameter) (f g : W) (k : ℕ)
    (h : ∀ x : Word, x.length ≤ k → f x = g x) (w : Word) (l : w.length ≤ 2*k) :
    expand p f w = expand p g w := by
  match w with
  | [] => exact h [] (Nat.zero_le _)
  | [a] =>
    simp only [List.length_cons,List.length_nil] at l
    rw [expand,expand,h [] (Nat.zero_le _),h [a] (by simp; omega)]
  | a::b::x =>
    simp only [List.length_cons] at l
    simp only [expand]
    split
    · rw [localize p f g k h x (by omega)]
    · rw [localize p (fun y => f (a::y)) (fun y => g (a::y)) (k-1)
        (fun y len => h (a::y) (by simp; omega)) x (by omega)]

def iter (p : Parameter) : ℕ → W
  | 0 => U (lawAt p)
  | n+1 => expand p (iter p n)

theorem stable (p : Parameter) (n : ℕ) (x : Word) (l : x.length ≤ n+1) :
    iter p (n+1) x = iter p n x := by
  induction n generalizing x with
  | zero =>
    match x with
    | [] => rfl
    | [a] => cases a <;> norm_num [iter,expand,U,lawAt,pack,run,price,next,m]
    | a::b::w => simp at l
  | succ n ih =>
    rw [iter,iter]
    exact localize p _ _ (n+1) ih x (by omega)

def limitLaw (p : Parameter) : W := fun x => iter p x.length x

theorem settles (p : Parameter) (n : ℕ) (x : Word) (l : x.length ≤ n) :
    limitLaw p x = iter p n x := by
  induction n with
  | zero => simp [limitLaw,Nat.eq_zero_of_le_zero l]
  | succ n ih =>
    by_cases h : x.length = n+1
    · simp [limitLaw,h]
    · exact (ih (by omega)).trans (stable p n x l).symm

theorem fixed (p : Parameter) : limitLaw p = expand p (limitLaw p) := by
  funext x
  rw [settles p (x.length+1) x (by omega),iter]
  exact localize p _ _ x.length (fun y l => (settles p _ y l).symm) x (by omega)

theorem valid (p : Parameter) : limitLaw p [] = 1 ∧
    (∀ x, 0 < limitLaw p x) ∧ Additive (limitLaw p) := by
  have it (n : ℕ) : (∀ x, 0 < iter p n x) ∧ Additive (iter p n) := by
    induction n with
    | zero =>
      exact ⟨fun x => (bounds p.property.1 p.property.2 _ _).2.mpr (returns x).1,
        Uadd (erasesRun _)⟩
    | succ n ih => exact ⟨good p _ ih.1,splits p _ ih.2⟩
  refine ⟨rfl,fun x => (it x.length).1 x,fun x => ?_⟩
  rw [settles p (x.length+1) x (by omega),settles p (x.length+1) (x++[false]) (by simp),
    settles p (x.length+1) (x++[true]) (by simp)]
  exact (it _).2 x

def factor (p : Parameter) : Schedule → ℝ
  | .done => 1
  | .tick s => factor p s / 2
  | .tie b s => m p b / 2 * factor p s

theorem scheduled (p : Parameter) (s : Schedule) (x : Word) (l : x.length = width s)
    (f : W) : expand p f (write s x) = factor p s * f x := by
  induction s generalizing f x with
  | done => simp [width] at l; subst x; simp [expand,write,factor]
  | tie b s ih => simp [write,expand,factor,ih x l,mul_assoc]
  | tick s ih =>
    cases x with
    | nil => simp [width] at l
    | cons a x =>
      have y := ih x (Nat.succ.inj l) (fun w => f (a::w))
      cases a <;> simp [write,expand,factor,y] <;> ring

theorem recursiveLaw (p : Parameter) (s : Schedule) (x : Word) (l : x.length = width s) :
    0 < factor p s ∧ limitLaw p (write s x) = factor p s * limitLaw p x := by
  have z (t : Schedule) : 0 < factor p t := by
    induction t with
    | done => exact zero_lt_one
    | tick _ ih => exact half_pos ih
    | tie _ _ ih => exact mul_pos (half_pos (positive _ _)) ih
  exact ⟨z _,(congrFun (fixed p) _).trans (scheduled p s x l _)⟩

theorem marginal (p : Parameter) (a : Bool) : limitLaw p [a] = m p a := by
  change iter p 1 [a] = _
  rw [stable p 0 [a] le_rfl]
  cases a <;> simp [iter,U,lawAt,pack,run,price,next,m]

def project : Bool → Word → Word
  | _,[] => []
  | false,b::w => b::project (next false b) w
  | true,b::w => project (next true b) w

theorem extendProject (t : Bool) (x y : Word) :
    project t (x++y) = project t x ++ project (finish t x) y := by
  induction x generalizing t with
  | nil => simp [project,finish]
  | cons a x ih => cases t <;> simp [project,finish,ih]

theorem spell (x : Word) : project false (pack x) = x := by
  induction x with
  | nil => rfl
  | cons b x ih => cases b <;> simp [pack,project,next,ih]

open Classical in
def raw (p : Parameter) : W := fun x =>
  if lang false x then limitLaw p (project false x) else 0

theorem returnsLaw (p : Parameter) : U (raw p) = limitLaw p := by
  funext x
  simp [U,raw,(returns x).1,spell]

theorem full (p : Parameter) : Law (raw p) ∧ faithful (raw p) := by
  have ok (x : Word) : 0 < raw p x ↔ lang false x := by
    by_cases h : lang false x
    · simp [raw,h,(valid p).2.1]
    · simp [raw,h]
  refine ⟨⟨?_,?_,?_,?_⟩,ok⟩
  · simpa [raw,lang,project] using (valid p).1
  · intro x
    by_cases h : lang false x
    · exact ((ok x).mpr h).le
    · simp [raw,h]
  · intro x
    by_cases h : lang false x
    · cases e : finish false x with
      | false =>
        simpa [raw,concat,h,e,lang,admissible,extendProject,project] using
          (valid p).2.2 (project false x)
      | true => simp [raw,concat,h,e,lang,admissible,extendProject,project]
    · simp [raw,concat,h]
  · intro x bad
    simp [raw,bad]

theorem survives (p : Parameter) :
    Law (raw p) ∧ faithful (raw p) ∧ U (raw p) [true] = p.val ∧
    ∀ s : Schedule, ∃ c : ℝ, 0 < c ∧ ∀ x : Word, x.length = width s →
      U (raw p) (write s x) = c * U (raw p) x := by
  rw [returnsLaw]
  refine ⟨(full p).1,(full p).2,marginal p true,fun s => ⟨factor p s,?_,?_⟩⟩
  · exact (recursiveLaw p s (List.replicate (width s) false) (List.length_replicate ..)).1
  · exact fun x h => (recursiveLaw p s x h).2

theorem biasBreaksErasure (p : Parameter) (ne : p.val ≠ 1/2) : ¬ Erases (raw p) := by
  intro e
  have eq : U (raw p) [false,true] = U (raw p) [true,false] := by
    simpa only [U,pack,List.nil_append,List.append_nil] using exchangeReturns e [] []
  rw [returnsLaw] at eq
  have a := (recursiveLaw p (.tick .done) [false] rfl).2
  have b := (recursiveLaw p (.tick .done) [true] rfl).2
  simp [write,factor,marginal,m] at a b
  exact ne (by linarith)
end
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Refinement.exchangeReturns
#print axioms positive
#print axioms good
#print axioms splits
#print axioms localize
#print axioms stable
#print axioms settles
#print axioms fixed
#print axioms valid
#print axioms scheduled
#print axioms recursiveLaw
#print axioms marginal
#print axioms extendProject
#print axioms spell
#print axioms returnsLaw
#print axioms full
#print axioms survives
#print axioms biasBreaksErasure
end RecursiveBias
