import Obelisk
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
namespace ReturnRank
open ObeliskV6.Cocycles.OrderThree

abbrev Pop := Bool → Bool → Bool → ℤ
def pairs (p : Pop) :=
  (fun a b => p a b false + p a b true,
   fun a c => p a false c + p a true c,
   fun b c => p false b c + p true b c)
def total (p : Pop) (g : Bool → Bool → Bool → ℚ) : ℚ :=
  p false false false * g false false false + p false false true * g false false true +
  p false true false * g false true false + p false true true * g false true true +
  p true false false * g true false false + p true false true * g true false true +
  p true true false * g true true false + p true true true * g true true true

theorem invisible : pairs par = pairs (fun _ _ _ => 0) := by
  obtain ⟨a,b,c⟩ := parity_in_kernel
  exact Prod.ext (funext fun i => funext fun j => a i j)
    (Prod.ext (funext fun i => funext fun j => b i j) (funext fun i => funext fun j => c i j))

theorem exactGap (p q : Pop) (h : pairs p = pairs q) (g : Bool → Bool → Bool → ℚ) :
    total p g - total q g = ((p false false false : ℚ) - q false false false) * total par g := by
  have eq : ∀ i j k, p i j k - q i j k =
      par i j k * (p false false false - q false false false) := by
    apply pairwise_kernel (fun i j k => p i j k - q i j k)
    · intro a b
      have e := congrArg (fun t => t.1 a b) h
      simp only [pairs] at e
      omega
    · intro a c
      have e := congrArg (fun t => t.2.1 a c) h
      simp only [pairs] at e
      omega
    · intro b c
      have e := congrArg (fun t => t.2.2 b c) h
      simp only [pairs] at e
      omega
  have rep (i j k : Bool) : (p i j k : ℚ) = q i j k +
      (par i j k : ℚ) * ((p false false false : ℚ) - q false false false) := by
    have u := congrArg (fun z : ℤ => (z : ℚ)) (eq i j k)
    push_cast at u
    linarith
  unfold total
  rw [rep false false true, rep false true false, rep false true true, rep true false false,
    rep true false true, rep true true false, rep true true true]
  simp only [show par false false false = 1 from rfl, Int.cast_one]
  ring

def Decodes (g : Bool → Bool → Bool → ℚ) : Prop :=
  ∃ d : {r // ∃ p, pairs p = r} → ℚ, ∀ p, d ⟨pairs p,p,rfl⟩ = total p g

theorem criterion (g : Bool → Bool → Bool → ℚ) : Decodes g ↔ total par g = 0 := by
  unfold Decodes
  rw [Obelisk.recovery_iff_constant_on_fibres pairs (fun p => total p g)]
  constructor
  · intro h
    simpa [total] using h _ _ invisible
  · intro h p q same
    have z := exactGap p q same g
    rw [h, mul_zero] at z
    exact sub_eq_zero.mp z

def gate (f : ℤ → ℚ) (a b c : ℤ) (i j k : Bool) : ℚ :=
  f ((if i then a else 0) + (if j then b else 0) + (if k then c else 0))
theorem stencil (f : ℤ → ℚ) (a b c : ℤ) :
    total par (gate f a b c) = f 0 + f (a+b) + f (a+c) + f (b+c)
      - f a - f b - f c - f (a+b+c) := by
  simp [total, par, gate]
  ring

theorem forceSquare (f : ℤ → ℚ) (z : f 0 = 0) (ev : ∀ n, f (-n) = f n)
    (h : ∀ n : ℤ, Decodes (gate f n 1 (-1))) :
    ∀ n : ℤ, f n = f 1 * (n:ℚ)^2 := by
  have recu (n : ℤ) : f (n+1) = 2*f n + 2*f 1 - f (n-1) := by
    have e := (criterion _).mp (h n)
    rw [stencil, ev 1, show (1:ℤ)+ -1=0 by decide, show n+1+ -1=n by omega,
      show n+ -1=n-1 by omega, z] at e
    linarith
  have pos (n : ℕ) : f (n:ℤ) = f 1 * (n:ℚ)^2 ∧
      f ((n:ℤ)+1) = f 1 * ((n:ℚ)+1)^2 := by
    induction n with
    | zero => simp [z]
    | succ n ih =>
      push_cast
      refine ⟨ih.2, ?_⟩
      rw [recu ((n:ℤ)+1), add_sub_cancel_right, ih.1, ih.2]
      ring
  intro n
  by_cases hn : 0 ≤ n
  · simpa [Int.toNat_of_nonneg hn] using (show f (n.toNat:ℤ) = f 1 * ((n.toNat:ℤ):ℚ)^2 by
      push_cast; exact (pos n.toNat).1)
  · have u : f ((-n).toNat:ℤ) = f 1 * (((-n).toNat:ℤ):ℚ)^2 := by
      push_cast; exact (pos (-n).toNat).1
    rw [Int.toNat_of_nonneg (by omega : 0 ≤ -n),ev n] at u
    simpa using u

theorem sufficient (w : ℚ) (a b c : ℤ) :
    Decodes (gate (fun n => w*(n:ℚ)^2) a b c) := by
  rw [criterion,stencil]
  push_cast
  ring

theorem planarFork (f : ℤ → ℚ) (h0 : f 0 = 0) (h1 : f 1 = 1)
    (hm : f (-1) = 1) (trade : ∀ n : ℤ, f n + 2*f (n+3) = 2*f (n+1)+f (n+4))
    (scale : f 4 = f 2 * f 2) : f 2 = 0 ∨ f 2 = 4 := by
  have a : f (-1)+2*f 2=2*f 0+f 3 := trade (-1)
  have b : f 0+2*f 3=2*f 1+f 4 := trade 0
  have e : f 2 * (f 2 - 4) = 0 := by linarith
  rcases mul_eq_zero.mp e with e|e
  · exact Or.inl e
  · exact Or.inr (sub_eq_zero.mp e)
theorem missingAxis (n : ℤ) : (n+1)^2+(n-1)^2=2*n^2+2 := by ring
theorem noTriple (n : ℤ) :
    (n+1)^4+(n-1)^4-2*n^4-2=12*n^2 := by ring
theorem threeProbe (x y z : ℤ) :
    (x+y+z)^2 = (x+y)^2+(x+z)^2+(y+z)^2-x^2-y^2-z^2 := by ring
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms invisible
#print axioms exactGap
#print axioms criterion
#print axioms stencil
#print axioms forceSquare
#print axioms sufficient
#print axioms planarFork
#print axioms missingAxis
#print axioms noTriple
#print axioms threeProbe

section General
variable {A : Type} [AddCommGroup A]
def defect (f : A → ℚ) (a b c : A) : ℚ :=
  f 0 + f (a+b) + f (a+c) + f (b+c) - f a - f b - f c - f (a+b+c)
def B (f : A → ℚ) (a b : A) := (f (a+b)-f a-f b)/2
theorem exactPolar (f : A → ℚ) (z : f 0 = 0) (a b c : A) :
    defect f a b c = 2 * (B f a c + B f b c - B f (a+b) c) := by
  unfold defect B
  rw [z]
  ring
theorem polarIff (f : A → ℚ) (z : f 0 = 0) :
    (∀ a b c, defect f a b c = 0) ↔ (∀ a b c, B f (a+b) c = B f a c + B f b c) := by
  constructor
  · intro h a b c
    have e := h a b c
    rw [exactPolar f z] at e
    linarith
  · intro h a b c
    rw [exactPolar f z,h]
    ring
theorem symmetric (f : A → ℚ) (a b : A) : B f a b = B f b a := by
  unfold B
  rw [add_comm a b]
  ring
theorem forcedDiagonal (f : A → ℚ) (z : f 0 = 0) (even : ∀ a, f (-a) = f a)
    (h : ∀ a b c, defect f a b c = 0) (a : A) : B f a a = f a := by
  have e := (polarIff f z).mp h a (-a) a
  rw [add_neg_cancel] at e
  unfold B at *
  rw [zero_add, neg_add_cancel,even a,z] at e
  linarith
theorem binaryImpossible (f : A → ℚ) (z : f 0 = 0)
    (h : ∀ a b c, defect f a b c = 0) (a : A) (ha : a+a=0) : f a = 0 := by
  have e := h a a a
  unfold defect at e
  rw [ha,zero_add,z] at e
  linarith
end General
#print axioms exactPolar
#print axioms polarIff
#print axioms symmetric
#print axioms forcedDiagonal
#print axioms binaryImpossible
end ReturnRank

namespace ReplyWords
abbrev W := List Bool
def delta (f : W → ℤ) (a b : W) := f (a++b) - f a - f b
def short (f : W → ℤ) : Prop := ∀ a b c : W,
  f (a++b++c) = f (a++b)+f (a++c)+f (b++c)-f a-f b-f c
def s (x : Bool) : ℤ := if x then -1 else 1
def net : W → ℤ
| [] => 0
| a::b => s a + net b

variable (f : W → ℤ)
theorem split (h : short f) (a b c : W) :
    delta f a (b++c) = delta f a b + delta f a c := by
  have e := h a b c
  rw [List.append_assoc] at e
  unfold delta
  linarith

theorem localForce (h : short f) (pos : ∀ w, 0 ≤ f w)
    (u : ∀ b, f [b]=1) (z : f [false,true]=0)
    (zz : f [false,true,false,true]=0) :
    f [true,false]=0 ∧ f [false,false]=4 ∧ f [true,true]=4 := by
  have e1 := h [false] [true] [false,true]
  have e2 := h [false] [false] [true]
  have e3 := h [true] [false] [true]
  have e4 := h [false] [false] [true,true]
  have e5 := h [false] [true] [true]
  simp only [List.cons_append,List.nil_append,u,z,zz] at e1 e2 e3 e4 e5
  have e6 := h [false] [false] [false,true,true]
  have e7 := h [true] [true] [false,false,true]
  have e8 := h [true] [false] [false,true]
  have e9 := h [true] [false] [false]
  simp only [List.cons_append,List.nil_append,u,z] at e6 e7 e8 e9
  have p := pos [true,false]
  have q := pos [false,false,true,true]
  have r := pos [false,false,false,true,true]
  have t := pos [true,true,false,false,true]
  have r0 : f [true,false] = 0 := by linarith
  have eq : f [false,false] + f [true,true] = 8 := by linarith
  have lb : 7 ≤ 2*f [false,false] := by linarith
  have ub : 7 ≤ 2*f [true,true] := by linarith
  exact ⟨r0, by omega, by omega⟩

theorem whole (h : short f) (pos : ∀ w, 0 ≤ f w)
    (u : ∀ b, f [b]=1) (z : f [false,true]=0)
    (zz : f [false,true,false,true]=0) (w : W) :
    f w = (net w)^2 := by
  obtain ⟨r,a,b⟩ := localForce f h pos u z zz
  have nil : f [] = 0 := by
    have e := h [] [] []
    simp only [List.nil_append] at e
    omega
  have two (x y : Bool) : delta f [x] [y] = 2*s x*s y := by
    cases x <;> cases y <;> simp [delta,s,u,z,r,a,b]
  have one (x : Bool) (v : W) : delta f [x] v = 2*s x*net v := by
    induction v with
    | nil => simp [delta,net,nil]
    | cons y ys ih =>
      change delta f [x] ([y]++ys) = _
      rw [split f h,two,ih,net,mul_add]
  induction w with
  | nil => simp [nil,net]
  | cons x xs ih =>
    have e := one x xs
    unfold delta at e
    simp only [List.cons_append,List.nil_append,u,ih] at e
    have t : s x ^2 = 1 := by cases x <;> decide
    rw [net]
    linarith
theorem netAppend (v w : W) : net (v++w)=net v+net w := by
  induction v with
  | nil => simp [net]
  | cons x xs ih => simp [net,ih,add_assoc]
theorem inhabit : short (fun w => (net w)^2) := by
  intro a b c
  simp only [netAppend]
  ring
theorem future (v w : W) :
    (∀ r : W, (net (v++r))^2=(net (w++r))^2) ↔ net v=net w := by
  constructor
  · intro h
    have a := h []
    have b := h [false]
    simp only [netAppend,net,s, Bool.false_eq_true, ↓reduceIte] at a b
    linarith
  · intro h r
    rw [netAppend,netAppend,h]
#print axioms split
#print axioms localForce
#print axioms whole
#print axioms netAppend
#print axioms inhabit
#print axioms future
end ReplyWords

namespace ReplyWords
theorem zeroRoot (f : W → ℤ) (h : short f) (pos : ∀ w, 0 ≤ f w)
    (v : W) (z : f (v++v) = 0) : f v = 0 := by
  have a := h v v v
  rw [z] at a
  have b := pos (v++v++v)
  have c := pos v
  omega
theorem fromOneReturn (f : W → ℤ) (h : short f) (pos : ∀ w, 0 ≤ f w)
    (u : ∀ b, f [b]=1) (zz : f [false,true,false,true]=0) :
    ∀ w, f w = (net w)^2 :=
  whole f h pos u (zeroRoot f h pos [false,true] zz) zz

theorem invisibleTriple (f : W → ℤ) (h : short f) (a b c : W) :
    f [] + f (a++b) + f (a++c) + f (b++c) =
    f a + f b + f c + f (a++b++c) := by
  have nil := h [] [] []
  simp only [List.nil_append] at nil
  have e := h a b c
  omega
#print axioms zeroRoot
#print axioms fromOneReturn
#print axioms invisibleTriple
end ReplyWords
