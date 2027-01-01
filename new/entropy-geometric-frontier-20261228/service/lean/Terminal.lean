import Gate
/-!
Eight original roles, one bound opening, the two signed-reference interfaces.
Uses the increasing-generator section and right multiplication.
-/
namespace Paired
open Nine
set_option autoImplicit false
set_option maxHeartbeats 3500000
set_option maxRecDepth 4096

abbrev Signed := Grade × Bool
def lower (x : Grade) : Grade :=
  (if x.getLsbD 0 then 1 else 0) ^^^ (if x.getLsbD 1 then 3 else 0) ^^^
  (if x.getLsbD 2 then 5 else 0) ^^^ (if x.getLsbD 3 then 14 else 0) ^^^
  (if x.getLsbD 4 then 17 else 0) ^^^ (if x.getLsbD 5 then 50 else 0) ^^^
  (if x.getLsbD 6 then 84 else 0) ^^^ (if x.getLsbD 7 then 232 else 0)
def twist (x y : Grade) : Bool := par (lower x &&& y)
def mul (x y : Signed) : Signed := (x.1 ^^^ y.1, x.2 ^^ y.2 ^^ twist x.1 y.1)
def rev (x : Signed) : Signed := (x.1,x.2 ^^ twist x.1 x.1)
def flip (u : Bool) (x : Signed) : Signed := (x.1,x.2 ^^ u)
def scalar (u : Bool) : Signed := (0,u)
def chars (x : Signed) : Signed := flip (x.1.getLsbD 7) x

private lemma parity4 (a b c d : Bool) : (a ^^ b ^^ (c ^^ d)) = (a ^^ c ^^ (b ^^ d)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

private lemma parityMask (a b c d : Grade) :
    (a ^^^ b ^^^ (c ^^^ d)) = (a ^^^ c ^^^ (b ^^^ d)) := by
  rw [← BitVec.xor_assoc, BitVec.xor_assoc a b c, BitVec.xor_comm b c,
    ← BitVec.xor_assoc, BitVec.xor_assoc (a ^^^ c) b d]

private lemma distribute (a b : Bool) (t : Grade) :
    (if a ^^ b then t else 0) = ((if a then t else 0) ^^^ (if b then t else 0)) := by
  cases a <;> cases b <;> simp

theorem lower_add (x y : Grade) : lower (x ^^^ y) = lower x ^^^ lower y := by
  simp only [lower, BitVec.getLsbD_xor, distribute]
  conv => lhs; lhs; lhs; lhs; lhs; lhs; lhs; rw [parityMask]
  conv => lhs; lhs; lhs; lhs; lhs; lhs; rw [parityMask]
  conv => lhs; lhs; lhs; lhs; lhs; rw [parityMask]
  conv => lhs; lhs; lhs; lhs; rw [parityMask]
  conv => lhs; lhs; lhs; rw [parityMask]
  conv => lhs; lhs; rw [parityMask]
  conv => lhs; rw [parityMask]

theorem par_add (x y : Grade) : par (x ^^^ y) = (par x ^^ par y) := by
  simp only [par, BitVec.getLsbD_xor]
  conv => lhs; lhs; lhs; lhs; lhs; lhs; lhs; rw [parity4]
  conv => lhs; lhs; lhs; lhs; lhs; lhs; rw [parity4]
  conv => lhs; lhs; lhs; lhs; lhs; rw [parity4]
  conv => lhs; lhs; lhs; lhs; rw [parity4]
  conv => lhs; lhs; lhs; rw [parity4]
  conv => lhs; lhs; rw [parity4]
  conv => lhs; rw [parity4]

private lemma andRight (x y z : Grade) :
    ((x ^^^ y) &&& z) = ((x &&& z) ^^^ (y &&& z)) := by
  apply BitVec.eq_of_getLsbD_eq
  intro i _
  simp only [BitVec.getLsbD_and, BitVec.getLsbD_xor, Bool.and_xor_distrib_right]

theorem product_assoc (x y z : Signed) : mul (mul x y) z = mul x (mul y z) := by
  apply Prod.ext
  · simp [mul, BitVec.xor_assoc]
  · have t (a b c : Grade) : (a &&& (b ^^^ c)) = ((a &&& b) ^^^ (a &&& c)) := by
      rw [BitVec.and_comm, andRight, BitVec.and_comm a, BitVec.and_comm a]
    simp only [mul,twist,lower_add,t,andRight,par_add]
    simp only [Bool.xor_comm, Bool.xor_assoc, Bool.xor_left_comm]

theorem inverse (x : Signed) :
    mul (rev x) x = scalar false ∧ mul x (rev x) = scalar false := by
  simp only [mul,rev,scalar, BitVec.xor_self]
  cases x.2 <;> cases twist x.1 x.1 <;> decide +revert

theorem character_mul (x y : Signed) : mul (chars x) (chars y) = chars (mul x y) := by
  simp only [mul,chars,flip,BitVec.getLsbD_xor]
  congr 1
  simp only [Bool.xor_comm, Bool.xor_assoc, Bool.xor_left_comm]

theorem character_rev (x : Signed) : rev (chars x) = chars (rev x) := by
  simp only [rev,chars,flip]
  congr 1
  simp only [Bool.xor_comm, Bool.xor_assoc, Bool.xor_left_comm]

inductive Expr where
  | slot (i : Nat)
  | invert (p : Expr)
  | compose (p q : Expr)

def evaluate (b : Nat → Signed) : Expr → Signed
  | .slot i => b i
  | .invert p => rev (evaluate b p)
  | .compose p q => mul (evaluate b p) (evaluate b q)

theorem covariance (b : Nat → Signed) (e : Expr) :
    evaluate (chars ∘ b) e = chars (evaluate b e) := by
  induction e with
  | slot _ => rfl
  | invert p ih => exact (congrArg rev ih).trans (character_rev _)
  | compose p q ip iq => simp only [evaluate,ip,iq,character_mul]

theorem invariant_blind (b : Nat → Signed) (e : Expr)
    (hz : (evaluate b e).1 = 0) : evaluate (chars ∘ b) e = evaluate b e := by
  rw [covariance]
  apply Prod.ext
  · rfl
  · simp [chars,flip,hz]

def terminal (ref x actor : Signed) := mul (rev ref) (mul x actor)
def temporal (c c' : Bool) (x y : Signed) := (x.2 ^^ c) ^^ (y.2 ^^ c')

theorem terminal_read (x a : Signed) (θ : Bool) :
    terminal (mul x a) (flip θ x) a = scalar θ := by
  simp only [terminal, mul, rev, flip, scalar, BitVec.xor_self]
  generalize twist x.1 a.1 = t
  generalize twist (x.1 ^^^ a.1) (x.1 ^^^ a.1) = u
  cases x.2 <;> cases a.2 <;> cases θ <;> cases t <;> cases u <;> decide

theorem temporal_read (x : Signed) (θ c : Bool) :
    temporal c c x (flip θ x) = θ := by
  simp only [temporal,flip]
  cases x.2 <;> cases θ <;> cases c <;> decide

theorem drift (x a : Signed) (θ c w d : Bool) :
    terminal (flip w (mul x a)) (flip θ x) a = scalar (θ ^^ w) ∧
    temporal c (c ^^ d) x (flip θ x) = (θ ^^ d) := by
  have h : ∀ p q : Signed, mul (rev (flip w p)) q = flip w (mul (rev p) q) := by
    intro p q
    simp only [rev,flip,mul]
    congr 1
    simp only [Bool.xor_comm, Bool.xor_assoc, Bool.xor_left_comm]
  constructor
  · unfold terminal
    rw [h, ← terminal, terminal_read]
    rfl
  · simp only [temporal,flip]
    cases x.2 <;> cases θ <;> cases c <;> cases d <;> decide

theorem correction (x : Signed) (predict fault : Bool) :
    let y := flip (predict ^^ fault) x
    flip (predict ^^ fault) y = x ∧ flip predict y = flip fault x := by
  simp only [flip]
  rcases x with ⟨_,s⟩; cases s <;> cases predict <;> cases fault <;> simp

theorem destructive_repair (x : Signed) :
    (¬ Function.Injective (fun θ => flip θ (flip θ x))) ∧
    Function.Injective (fun θ => (flip θ (flip θ x),θ)) := by
  refine ⟨?_,fun _ _ h => congrArg Prod.snd h⟩
  intro h
  have bad := h (a₁ := false) (a₂ := true) (by simp [flip])
  contradiction

theorem hidden_fault {R : Type*} (f : Bool → R) (h : f false = f true) (predict : Bool) :
    ¬ ∃ read : R → Bool, ∀ fault, read (f fault) = (predict ^^ fault) := by
  rintro ⟨read,hr⟩
  have e := (hr false).symm.trans ((congrArg read h).trans (hr true))
  cases predict <;> contradiction

/-! Original eight. Slot zero is the first slot. A false guard value below
means an independently authorized silent shear, never an ordinary miss. -/

def initial (u : Bool) : List Signed :=
  (if u then [14,13,11,7,16,32,64,128] else [1,2,4,8,16,32,64,128]).map (·,false)
def seq (u : Bool) : List (Nat × Nat) :=
  if u then [(8,5),(5,3),(3,6),(0,1),(5,1)]
  else [(8,5),(0,1),(5,1),(1,2),(2,6)]
def layout (u : Bool) : List Signed := if u then
  [(14,false),(96,true),(11,false),(100,false),(16,false),(99,false),(36,false),(128,false),(67,true)]
  else [(1,false),(96,true),(100,true),(8,false),(16,false),(99,true),(36,true),(128,false),(67,false)]

def shear (hit backward : Bool) (b : List Signed) (i j : Nat) : Option (List Signed) := do
  let a ← b[i]?
  let x ← b[j]?
  guard (i != j && β a.1 x.1 == hit)
  let y := mul x (if backward then rev a else a)
  return b.set j y

def install5 (backward : Bool) (b : List Signed) :
    List (Nat × Nat) → Option (List Signed)
  | [] => some b
  | (i,j) :: w => do
    let b' ← shear true backward b i j
    install5 backward b' w

def setup (u : Bool) : Option (List Signed) := do
  let b := initial u
  let x ← b[0]?
  let y ← b[1]?
  guard (β x.1 y.1 && (mul x y).1 == 3)
  let b' ← shear false false (b ++ [mul x y]) 6 8
  guard ((b'.map Prod.fst)[8]? == some 67)
  install5 false b' (seq u)

def undo (u : Bool) : Option (List Signed) := do
  let b' ← install5 true (layout u) (seq u).reverse
  let b ← shear false true b' 6 8
  let x ← b[0]?
  let y ← b[1]?
  guard (b[8]? == some (mul x y))
  return b.take 8

theorem return_eight (u : Bool) :
    (seq u).length = 5 ∧ setup u = some (layout u) ∧ undo u = some (initial u) := by
  cases u <;> decide

def occupied (u : Bool) (i : Nat) : Signed := (layout u)[i]?.getD (scalar false)
def actors (u : Bool) : List Signed := if u then
    [(36,false),(96,true),(67,true),(99,false),(100,false)]
  else [(36,true),(96,true),(67,false),(99,true),(100,true)]
def chosen (u : Bool) (i : Nat) := (actors u)[i]?.getD (scalar false)
def original : Signed := (128,false)
def witness (u : Bool) := mul original (chosen u 0)

theorem occupied_axes (u : Bool) :
    occupied u 7 = original ∧ (actors u).map Prod.fst = axes ∧
    (actors u).all (fun a => (layout u).contains a && mul a a == scalar false) = true ∧
    (List.range 9).all (fun i => (occupied u i).1.getLsbD 7 == (i == 7)) = true ∧
    β (chosen u 0).1 original.1 = true := by
  cases u <;> decide

theorem conventions : witness false = (164,false) ∧ witness true = (164,true) := by decide

theorem swapped_witness (u θ : Bool) :
    terminal (witness (!u)) (flip θ original) (chosen u 0) = scalar (!θ) := by
  cases u <;> cases θ <;> decide

def perform (u : Bool) (x : Signed) : List Nat → Option Signed
  | [] => some x
  | i :: w =>
    let a := chosen u i
    if β a.1 x.1 then perform u (mul x a) w else none

def attempt (u : Bool) (w : List Nat) : Option Signed := do
  let x ← perform u original (w.take 4)
  guard (!(β (chosen u 4).1 x.1))
  perform u x (w.drop 4)

def predicted (w : List Nat) := inversions w % 2 == 1

theorem all_routes (u : Bool) : orders.all (fun w =>
    attempt u w == some (flip (predicted w) original)) = true := by
  cases u <;> decide

theorem service (u : Bool) (w : List Nat) (hw : w ∈ orders) (fault offset : Bool) :
    let θ := predicted w ^^ fault
    let y := flip fault ((attempt u w).getD (scalar false))
    terminal (witness u) y (chosen u 0) = scalar θ ∧
    temporal offset offset original y = θ ∧ flip θ y = original ∧
    mul (flip θ y) (chosen u 0) = witness u := by
  have h : attempt u w = some (flip (predicted w) original) :=
    eq_of_beq ((List.all_eq_true.mp (all_routes u)) w hw)
  have k : flip fault (flip (predicted w) original) = flip (predicted w ^^ fault) original := by
    simp [flip]
  simp only [h,Option.getD_some,k]
  exact ⟨terminal_read _ _ _, temporal_read _ _ _,(correction original (predicted w) fault).1,
    congrArg (fun x => mul x (chosen u 0)) (correction original (predicted w) fault).1⟩

def patch : List Nat := [0,1,2,0,1,2]

theorem patch_restores (u θ : Bool) :
    perform u (flip θ original) (if θ then patch else []) = some original := by
  cases u <;> cases θ <;> decide

def neverMinus (u : Bool) (x : Signed) : Nat → Bool
  | 0 => x != flip true original
  | n+1 => x != flip true original &&
      (actors u).all (fun a => !(β a.1 x.1) || neverMinus u (mul x a) n)

theorem shorter_patch (u : Bool) : neverMinus u original 5 = true := by
  cases u <;> decide

theorem noNegative (u : Bool) (x : Signed) (n : Nat) (w : List Nat)
    (a : neverMinus u x n = true) (h : w.length ≤ n)
    (held : ∀ i ∈ w, chosen u i ∈ actors u) :
    perform u x w ≠ some (flip true original) := by
  induction n generalizing x w with
  | zero =>
    have r := List.length_eq_zero_iff.mp (Nat.eq_zero_of_le_zero h)
    subst w
    simpa [neverMinus,perform] using a
  | succ n ih =>
    rw [neverMinus, Bool.and_eq_true] at a
    cases w with
    | nil => simpa [perform] using a.1
    | cons i w =>
      rw [perform]
      split
      next hit =>
        have hh := (List.all_eq_true.mp a.2) _ (held i List.mem_cons_self)
        simp only [hit,Bool.not_true,Bool.false_or] at hh
        exact ih _ _ hh (Nat.le_of_succ_le_succ h)
          (fun j hj => held j (List.mem_cons_of_mem i hj))
      next => exact nofun

theorem shortest (u : Bool) (w : List Nat) (held : ∀ i ∈ w, chosen u i ∈ actors u)
    (goal : perform u original w = some (flip true original)) : 6 ≤ w.length := by
  by_contra h
  exact noNegative u _ 5 w (shorter_patch u) (by omega) held goal

theorem omit_refusal (u : Bool) :
    orders.all (fun w => attempt u w == perform u original w) = true := by
  cases u <;> decide

/-! The start sign must remain distinguishable across the temporal gap. -/
theorem first_sample {R : Type*} (keep : Bool → R) :
    (∃ read : R → Bool → Bool, ∀ s θ, read (keep s) (s ^^ θ) = θ) ↔
    keep false ≠ keep true := by
  constructor
  · rintro ⟨read,h⟩ bad
    have a := h false false
    have b := h true true
    rw [bad] at a
    simp at a b
    exact Bool.false_ne_true (a.symm.trans b)
  · intro h
    classical
    refine ⟨fun r x => decide (r = keep true) ^^ x, ?_⟩
    intro s θ
    cases s <;> cases θ <;> simp [h]

theorem reverse_convention (u θ : Bool) :
    terminal (mul (chosen u 0) original) (flip θ original) (chosen u 0) =
        scalar (!θ) := by
  cases u <;> cases θ <;> decide

theorem forged_release (u : Bool) (bit : Bool) :
    mul (flip bit original) (chosen u 0) = witness u ↔ bit = false := by
  cases u <;> cases bit <;> decide

theorem true_shift (u : Bool) :
    (List.range 9).all (fun i => chars (occupied u i) ==
      flip (i == 7) (occupied u i)) = true := by
  cases u <;> decide

theorem true_witness (u : Bool) :
    chars (witness u) ≠ witness u := by cases u <;> decide

def halfPaths : List (List Nat) :=
  [[0,1,2,3],[2,1,0,3],[0,3,2,1],[2,3,0,1]]
def routes16 := halfPaths.flatMap (fun j => halfPaths.map (fun i => i ++ j.reverse))
def frequencies : List Nat :=
  [38,26,32,32,34,30,28,36,26,38,32,32,30,34,36,28]
def tally (r : Nat → Bool) (neg : Bool) : Nat :=
  (((List.range 16).filter (fun k => r k && predicted (routes16[k]?.getD []) == neg)).map
    (fun k => frequencies[k]?.getD 0)).sum

theorem all_sixteen : routes16.length = 16 ∧ routes16.eraseDups.length = 16 ∧
    routes16.all strictOrders.contains = true ∧ frequencies.sum = 512 ∧
    tally (fun _ => true) false = 256 ∧ tally (fun _ => true) true = 256 := by decide

theorem exposed_first :
    (List.range 4).map (fun i => (tally (fun k => k%4 == i) false,
      tally (fun k => k%4 == i) true)) = [(68,60),(68,60),(60,68),(60,68)] := by decide

theorem exposed_second :
    (List.range 4).map (fun i => (tally (fun k => k/4 == i) false,
      tally (fun k => k/4 == i) true)) = [(70,58),(58,70),(70,58),(58,70)] := by decide

end Paired

#print axioms Paired.lower_add
#print axioms Paired.par_add
#print axioms Paired.product_assoc
#print axioms Paired.inverse
#print axioms Paired.character_mul
#print axioms Paired.character_rev
#print axioms Paired.covariance
#print axioms Paired.invariant_blind
#print axioms Paired.terminal_read
#print axioms Paired.temporal_read
#print axioms Paired.drift
#print axioms Paired.correction
#print axioms Paired.destructive_repair
#print axioms Paired.hidden_fault
#print axioms Paired.return_eight
#print axioms Paired.occupied_axes
#print axioms Paired.conventions
#print axioms Paired.swapped_witness
#print axioms Paired.all_routes
#print axioms Paired.service
#print axioms Paired.patch_restores
#print axioms Paired.shorter_patch
#print axioms Paired.noNegative
#print axioms Paired.shortest
#print axioms Paired.omit_refusal
#print axioms Paired.first_sample
#print axioms Paired.reverse_convention
#print axioms Paired.forged_release
#print axioms Paired.true_shift
#print axioms Paired.true_witness
#print axioms Paired.all_sixteen
#print axioms Paired.exposed_first
#print axioms Paired.exposed_second
