import ObeliskV6.Bridges.LagrangianCount

/-! # Guard entries for `ObeliskV6.Bridges.LagrangianCount`. See `Guardrails.lean` for the rules. -/

set_option pp.funBinderTypes true
set_option pp.coercions.types true

/-! ## ObeliskV6.Bridges.LagrangianCount — `core/ObeliskV6/Bridges/LagrangianCount.lean` -/

/--
info: def ObeliskV6.Bridges.LagrangianCount.sumR : Nat → (Nat → Nat) → Nat :=
fun (x : Nat) (x_1 : Nat → Nat) =>
  Nat.brecOn (motive := fun (x : Nat) => (Nat → Nat) → Nat) x ObeliskV6.Bridges.LagrangianCount.sumR._f x_1
-/
#guard_msgs in
#print ObeliskV6.Bridges.LagrangianCount.sumR

/--
info: def ObeliskV6.Bridges.LagrangianCount.cntR : Nat → (Nat → Bool) → Nat :=
fun (M : Nat) (p : Nat → Bool) => ObeliskV6.Bridges.LagrangianCount.sumR M fun (v : Nat) => if p v = true then 1 else 0
-/
#guard_msgs in
#print ObeliskV6.Bridges.LagrangianCount.cntR

/--
info: 'ObeliskV6.Bridges.LagrangianCount.sumR_congr' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.sumR_congr

/--
info: ObeliskV6.Bridges.LagrangianCount.sumR_congr (M : Nat) (f g : Nat → Nat) (h : ∀ (v : Nat), v < M → f v = g v) :
  ObeliskV6.Bridges.LagrangianCount.sumR M f = ObeliskV6.Bridges.LagrangianCount.sumR M g
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.sumR_congr

/--
info: 'ObeliskV6.Bridges.LagrangianCount.sumR_add' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.sumR_add

/--
info: ObeliskV6.Bridges.LagrangianCount.sumR_add (M : Nat) (f g : Nat → Nat) :
  (ObeliskV6.Bridges.LagrangianCount.sumR M fun (v : Nat) => f v + g v) =
    ObeliskV6.Bridges.LagrangianCount.sumR M f + ObeliskV6.Bridges.LagrangianCount.sumR M g
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.sumR_add

/--
info: 'ObeliskV6.Bridges.LagrangianCount.sumR_const' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.sumR_const

/--
info: ObeliskV6.Bridges.LagrangianCount.sumR_const (M c : Nat) :
  (ObeliskV6.Bridges.LagrangianCount.sumR M fun (x : Nat) => c) = M * c
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.sumR_const

/--
info: 'ObeliskV6.Bridges.LagrangianCount.sumR_mul' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.sumR_mul

/--
info: ObeliskV6.Bridges.LagrangianCount.sumR_mul (M c : Nat) (f : Nat → Nat) :
  (ObeliskV6.Bridges.LagrangianCount.sumR M fun (v : Nat) => c * f v) = c * ObeliskV6.Bridges.LagrangianCount.sumR M f
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.sumR_mul

/--
info: 'ObeliskV6.Bridges.LagrangianCount.sumR_four' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.sumR_four

/--
info: ObeliskV6.Bridges.LagrangianCount.sumR_four (m : Nat) (f : Nat → Nat) :
  ObeliskV6.Bridges.LagrangianCount.sumR (4 * m) f =
    (((ObeliskV6.Bridges.LagrangianCount.sumR m fun (x : Nat) => f (4 * x)) +
          ObeliskV6.Bridges.LagrangianCount.sumR m fun (x : Nat) => f (4 * x + 1)) +
        ObeliskV6.Bridges.LagrangianCount.sumR m fun (x : Nat) => f (4 * x + 2)) +
      ObeliskV6.Bridges.LagrangianCount.sumR m fun (x : Nat) => f (4 * x + 3)
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.sumR_four

/--
info: def ObeliskV6.Bridges.LagrangianCount.lsum : {α : Type} → List α → (α → Nat) → Nat :=
fun {α : Type} (x : List α) (x_1 : α → Nat) =>
  List.brecOn (motive := fun (x : List α) => (α → Nat) → Nat) x ObeliskV6.Bridges.LagrangianCount.lsum._f x_1
-/
#guard_msgs in
#print ObeliskV6.Bridges.LagrangianCount.lsum

/--
info: 'ObeliskV6.Bridges.LagrangianCount.lsum_swap' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.lsum_swap

/--
info: ObeliskV6.Bridges.LagrangianCount.lsum_swap {α : Type} (A : List α) (M : Nat) (P : α → Nat → Bool) :
  (ObeliskV6.Bridges.LagrangianCount.lsum A fun (a : α) => ObeliskV6.Bridges.LagrangianCount.cntR M (P a)) =
    ObeliskV6.Bridges.LagrangianCount.sumR M fun (v : Nat) => List.countP (fun (a : α) => P a v) A
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.lsum_swap

/--
info: 'ObeliskV6.Bridges.LagrangianCount.lsum_ite' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.lsum_ite

/--
info: ObeliskV6.Bridges.LagrangianCount.lsum_ite {α : Type} (A : List α) (p : α → Bool) (f : α → Nat) (c : Nat)
  (h : ∀ (a : α), a ∈ A → p a = true → f a = c) :
  (ObeliskV6.Bridges.LagrangianCount.lsum A fun (a : α) => if p a = true then f a else 0) = c * List.countP p A
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.lsum_ite

/--
info: 'ObeliskV6.Bridges.LagrangianCount.countP_bij' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.countP_bij

/--
info: ObeliskV6.Bridges.LagrangianCount.countP_bij {α β : Type} (A : List α) (B : List β) (hA : A.Nodup) (hB : B.Nodup)
  (p : α → Bool) (q : β → Bool) (f : α → β) (g : β → α)
  (hf : ∀ (a : α), a ∈ A → p a = true → f a ∈ B ∧ q (f a) = true ∧ g (f a) = a)
  (hg : ∀ (b : β), b ∈ B → q b = true → g b ∈ A ∧ p (g b) = true ∧ f (g b) = b) : List.countP p A = List.countP q B
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.countP_bij

/--
info: 'ObeliskV6.Bridges.LagrangianCount.cntR_eq_countP' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.cntR_eq_countP

/--
info: ObeliskV6.Bridges.LagrangianCount.cntR_eq_countP (M : Nat) (p : Nat → Bool) :
  ObeliskV6.Bridges.LagrangianCount.cntR M p = List.countP p (List.range M)
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.cntR_eq_countP

/--
info: 'ObeliskV6.Bridges.LagrangianCount.cntR_bij' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.cntR_bij

/--
info: ObeliskV6.Bridges.LagrangianCount.cntR_bij (M : Nat) (p q : Nat → Bool) (f g : Nat → Nat)
  (hf : ∀ (v : Nat), v < M → f v < M ∧ g (f v) = v) (hg : ∀ (v : Nat), v < M → g v < M ∧ f (g v) = v)
  (hpq : ∀ (v : Nat), v < M → p v = q (f v)) :
  ObeliskV6.Bridges.LagrangianCount.cntR M p = ObeliskV6.Bridges.LagrangianCount.cntR M q
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.cntR_bij

/--
info: def ObeliskV6.Bridges.LagrangianCount.allBits : Nat → List (List Bool) :=
fun (x : Nat) => Nat.brecOn x ObeliskV6.Bridges.LagrangianCount.allBits._f
-/
#guard_msgs in
#print ObeliskV6.Bridges.LagrangianCount.allBits

/--
info: 'ObeliskV6.Bridges.LagrangianCount.allBits_length' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.allBits_length

/--
info: ObeliskV6.Bridges.LagrangianCount.allBits_length (M : Nat) (l : List Bool)
  (h : l ∈ ObeliskV6.Bridges.LagrangianCount.allBits M) : l.length = M
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.allBits_length

/--
info: 'ObeliskV6.Bridges.LagrangianCount.mem_allBits' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.mem_allBits

/--
info: ObeliskV6.Bridges.LagrangianCount.mem_allBits (M : Nat) (l : List Bool) (h : l.length = M) :
  l ∈ ObeliskV6.Bridges.LagrangianCount.allBits M
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.mem_allBits

/--
info: 'ObeliskV6.Bridges.LagrangianCount.allBits_nodup' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.allBits_nodup

/--
info: ObeliskV6.Bridges.LagrangianCount.allBits_nodup (M : Nat) : (ObeliskV6.Bridges.LagrangianCount.allBits M).Nodup
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.allBits_nodup

/--
info: def ObeliskV6.Bridges.LagrangianCount.mem : List Bool → Nat → Bool :=
fun (l : List Bool) (v : Nat) => l.getD v false
-/
#guard_msgs in
#print ObeliskV6.Bridges.LagrangianCount.mem

/--
info: def ObeliskV6.Bridges.LagrangianCount.ofPred : Nat → (Nat → Bool) → List Bool :=
fun (M : Nat) (P : Nat → Bool) => List.map P (List.range M)
-/
#guard_msgs in
#print ObeliskV6.Bridges.LagrangianCount.ofPred

/--
info: 'ObeliskV6.Bridges.LagrangianCount.ofPred_length' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.ofPred_length

/--
info: ObeliskV6.Bridges.LagrangianCount.ofPred_length (M : Nat) (P : Nat → Bool) :
  (ObeliskV6.Bridges.LagrangianCount.ofPred M P).length = M
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.ofPred_length

/--
info: 'ObeliskV6.Bridges.LagrangianCount.mem_ofPred' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.mem_ofPred

/--
info: ObeliskV6.Bridges.LagrangianCount.mem_ofPred (M : Nat) (P : Nat → Bool) (v : Nat) :
  ObeliskV6.Bridges.LagrangianCount.mem (ObeliskV6.Bridges.LagrangianCount.ofPred M P) v = (decide (v < M) && P v)
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.mem_ofPred

/--
info: 'ObeliskV6.Bridges.LagrangianCount.mem_ge' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.mem_ge

/--
info: ObeliskV6.Bridges.LagrangianCount.mem_ge (l : List Bool) (v : Nat) (h : l.length ≤ v) :
  ObeliskV6.Bridges.LagrangianCount.mem l v = false
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.mem_ge

/--
info: 'ObeliskV6.Bridges.LagrangianCount.table_ext' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.table_ext

/--
info: ObeliskV6.Bridges.LagrangianCount.table_ext (l l' : List Bool) (hl : l.length = l'.length)
  (h :
    ∀ (v : Nat),
      v < l.length → ObeliskV6.Bridges.LagrangianCount.mem l v = ObeliskV6.Bridges.LagrangianCount.mem l' v) :
  l = l'
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.table_ext

/--
info: 'ObeliskV6.Bridges.LagrangianCount.ofPred_mem' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.ofPred_mem

/--
info: ObeliskV6.Bridges.LagrangianCount.ofPred_mem (l : List Bool) :
  ObeliskV6.Bridges.LagrangianCount.ofPred l.length (ObeliskV6.Bridges.LagrangianCount.mem l) = l
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.ofPred_mem

/--
info: def ObeliskV6.Bridges.LagrangianCount.card : Nat → List Bool → Nat :=
fun (M : Nat) (l : List Bool) => ObeliskV6.Bridges.LagrangianCount.cntR M (ObeliskV6.Bridges.LagrangianCount.mem l)
-/
#guard_msgs in
#print ObeliskV6.Bridges.LagrangianCount.card

/--
info: def ObeliskV6.Bridges.LagrangianCount.om1 : Nat → Nat → Bool :=
fun (v w : Nat) => v.testBit 0 && w.testBit 1 ^^ v.testBit 1 && w.testBit 0
-/
#guard_msgs in
#print ObeliskV6.Bridges.LagrangianCount.om1

/--
info: def ObeliskV6.Bridges.LagrangianCount.om : Nat → Nat → Nat → Bool :=
fun (x x_1 x_2 : Nat) =>
  Nat.brecOn (motive := fun (x : Nat) => Nat → Nat → Bool) x ObeliskV6.Bridges.LagrangianCount.om._f x_1 x_2
-/
#guard_msgs in
#print ObeliskV6.Bridges.LagrangianCount.om

/--
info: 'ObeliskV6.Bridges.LagrangianCount.div4_xor' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.div4_xor

/--
info: ObeliskV6.Bridges.LagrangianCount.div4_xor (v w : Nat) : (v ^^^ w) / 4 = v / 4 ^^^ w / 4
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.div4_xor

/--
info: 'ObeliskV6.Bridges.LagrangianCount.om1_xor_left' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.om1_xor_left

/--
info: ObeliskV6.Bridges.LagrangianCount.om1_xor_left (v v' w : Nat) :
  ObeliskV6.Bridges.LagrangianCount.om1 (v ^^^ v') w =
    (ObeliskV6.Bridges.LagrangianCount.om1 v w ^^ ObeliskV6.Bridges.LagrangianCount.om1 v' w)
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.om1_xor_left

/--
info: 'ObeliskV6.Bridges.LagrangianCount.om_xor_left' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.om_xor_left

/--
info: ObeliskV6.Bridges.LagrangianCount.om_xor_left (n v v' w : Nat) :
  ObeliskV6.Bridges.LagrangianCount.om n (v ^^^ v') w =
    (ObeliskV6.Bridges.LagrangianCount.om n v w ^^ ObeliskV6.Bridges.LagrangianCount.om n v' w)
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.om_xor_left

/--
info: 'ObeliskV6.Bridges.LagrangianCount.om_symm' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.om_symm

/--
info: ObeliskV6.Bridges.LagrangianCount.om_symm (n v w : Nat) :
  ObeliskV6.Bridges.LagrangianCount.om n v w = ObeliskV6.Bridges.LagrangianCount.om n w v
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.om_symm

/--
info: 'ObeliskV6.Bridges.LagrangianCount.om_xor_right' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.om_xor_right

/--
info: ObeliskV6.Bridges.LagrangianCount.om_xor_right (n v w w' : Nat) :
  ObeliskV6.Bridges.LagrangianCount.om n v (w ^^^ w') =
    (ObeliskV6.Bridges.LagrangianCount.om n v w ^^ ObeliskV6.Bridges.LagrangianCount.om n v w')
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.om_xor_right

/--
info: 'ObeliskV6.Bridges.LagrangianCount.om_self' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.om_self

/--
info: ObeliskV6.Bridges.LagrangianCount.om_self (n v : Nat) : ObeliskV6.Bridges.LagrangianCount.om n v v = false
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.om_self

/--
info: 'ObeliskV6.Bridges.LagrangianCount.om_zero_left' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.om_zero_left

/--
info: ObeliskV6.Bridges.LagrangianCount.om_zero_left (n w : Nat) : ObeliskV6.Bridges.LagrangianCount.om n 0 w = false
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.om_zero_left

/--
info: 'ObeliskV6.Bridges.LagrangianCount.om_zero_right' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.om_zero_right

/--
info: ObeliskV6.Bridges.LagrangianCount.om_zero_right (n v : Nat) : ObeliskV6.Bridges.LagrangianCount.om n v 0 = false
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.om_zero_right

/--
info: 'ObeliskV6.Bridges.LagrangianCount.div_four' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.div_four

/--
info: ObeliskV6.Bridges.LagrangianCount.div_four (x p : Nat) (hp : p < 4) : (4 * x + p) / 4 = x
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.div_four

/--
info: 'ObeliskV6.Bridges.LagrangianCount.mod_four' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.mod_four

/--
info: ObeliskV6.Bridges.LagrangianCount.mod_four (x p : Nat) (hp : p < 4) : (4 * x + p) % 4 = p
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.mod_four

/--
info: 'ObeliskV6.Bridges.LagrangianCount.testBit_low' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.testBit_low

/--
info: ObeliskV6.Bridges.LagrangianCount.testBit_low (x p : Nat) (hp : p < 4) (i : Nat) (hi : i < 2) :
  (4 * x + p).testBit i = p.testBit i
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.testBit_low

/--
info: 'ObeliskV6.Bridges.LagrangianCount.om1_four' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.om1_four

/--
info: ObeliskV6.Bridges.LagrangianCount.om1_four (x y p q : Nat) (hp : p < 4) (hq : q < 4) :
  ObeliskV6.Bridges.LagrangianCount.om1 (4 * x + p) (4 * y + q) = ObeliskV6.Bridges.LagrangianCount.om1 p q
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.om1_four

/--
info: 'ObeliskV6.Bridges.LagrangianCount.om_four' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.om_four

/--
info: ObeliskV6.Bridges.LagrangianCount.om_four (n x y p q : Nat) (hp : p < 4) (hq : q < 4) :
  ObeliskV6.Bridges.LagrangianCount.om (n + 1) (4 * x + p) (4 * y + q) =
    (ObeliskV6.Bridges.LagrangianCount.om1 p q ^^ ObeliskV6.Bridges.LagrangianCount.om n x y)
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.om_four

/--
info: 'ObeliskV6.Bridges.LagrangianCount.four_pow_succ' does not depend on any axioms
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.four_pow_succ

/--
info: ObeliskV6.Bridges.LagrangianCount.four_pow_succ (n : Nat) : 4 ^ (n + 1) = 4 * 4 ^ n
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.four_pow_succ

/--
info: 'ObeliskV6.Bridges.LagrangianCount.four_pow_two' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.four_pow_two

/--
info: ObeliskV6.Bridges.LagrangianCount.four_pow_two (n : Nat) : 4 ^ n = 2 ^ (2 * n)
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.four_pow_two

/--
info: 'ObeliskV6.Bridges.LagrangianCount.xor_lt' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.xor_lt

/--
info: ObeliskV6.Bridges.LagrangianCount.xor_lt (n v w : Nat) (hv : v < 4 ^ n) (hw : w < 4 ^ n) : v ^^^ w < 4 ^ n
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.xor_lt

/--
info: 'ObeliskV6.Bridges.LagrangianCount.nondeg' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.nondeg

/--
info: ObeliskV6.Bridges.LagrangianCount.nondeg (n v : Nat) (hv : v < 4 ^ n) (h0 : v ≠ 0) :
  ∃ (w : Nat), w < 4 ^ n ∧ ObeliskV6.Bridges.LagrangianCount.om n v w = true
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.nondeg

/--
info: def ObeliskV6.Bridges.LagrangianCount.IsLag : Nat → List Bool → Prop :=
fun (n : Nat) (l : List Bool) =>
  l.length = 4 ^ n ∧
    ∀ (v : Nat),
      v < 4 ^ n →
        (ObeliskV6.Bridges.LagrangianCount.mem l v = true ↔
          ∀ (w : Nat),
            w < 4 ^ n →
              ObeliskV6.Bridges.LagrangianCount.mem l w = true → ObeliskV6.Bridges.LagrangianCount.om n v w = false)
-/
#guard_msgs in
#print ObeliskV6.Bridges.LagrangianCount.IsLag

/--
info: 'ObeliskV6.Bridges.LagrangianCount.lag_zero' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.lag_zero

/--
info: ObeliskV6.Bridges.LagrangianCount.lag_zero (n : Nat) (l : List Bool) (h : ObeliskV6.Bridges.LagrangianCount.IsLag n l) :
  ObeliskV6.Bridges.LagrangianCount.mem l 0 = true
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.lag_zero

/--
info: 'ObeliskV6.Bridges.LagrangianCount.lag_iso' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.lag_iso

/--
info: ObeliskV6.Bridges.LagrangianCount.lag_iso (n : Nat) (l : List Bool) (h : ObeliskV6.Bridges.LagrangianCount.IsLag n l)
  (v w : Nat) (hv : v < 4 ^ n) (hw : w < 4 ^ n) (hvS : ObeliskV6.Bridges.LagrangianCount.mem l v = true)
  (hwS : ObeliskV6.Bridges.LagrangianCount.mem l w = true) : ObeliskV6.Bridges.LagrangianCount.om n v w = false
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.lag_iso

/--
info: 'ObeliskV6.Bridges.LagrangianCount.lag_xor' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.lag_xor

/--
info: ObeliskV6.Bridges.LagrangianCount.lag_xor (n : Nat) (l : List Bool) (h : ObeliskV6.Bridges.LagrangianCount.IsLag n l)
  (v w : Nat) (hv : v < 4 ^ n) (hw : w < 4 ^ n) (hvS : ObeliskV6.Bridges.LagrangianCount.mem l v = true)
  (hwS : ObeliskV6.Bridges.LagrangianCount.mem l w = true) : ObeliskV6.Bridges.LagrangianCount.mem l (v ^^^ w) = true
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.lag_xor

/--
info: 'ObeliskV6.Bridges.LagrangianCount.mem_lt' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.mem_lt

/--
info: ObeliskV6.Bridges.LagrangianCount.mem_lt (n : Nat) (l : List Bool) (h : ObeliskV6.Bridges.LagrangianCount.IsLag n l)
  (v : Nat) (hv : ObeliskV6.Bridges.LagrangianCount.mem l v = true) : v < 4 ^ n
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.mem_lt

/--
info: structure ObeliskV6.Bridges.LagrangianCount.Symp (n : Nat) : Type
number of parameters: 1
fields:
  ObeliskV6.Bridges.LagrangianCount.Symp.f : Nat → Nat
  ObeliskV6.Bridges.LagrangianCount.Symp.g : Nat → Nat
  ObeliskV6.Bridges.LagrangianCount.Symp.f_lt : ∀ (v : Nat), v < 4 ^ n → self.f v < 4 ^ n
  ObeliskV6.Bridges.LagrangianCount.Symp.g_lt : ∀ (v : Nat), v < 4 ^ n → self.g v < 4 ^ n
  ObeliskV6.Bridges.LagrangianCount.Symp.gf : ∀ (v : Nat), v < 4 ^ n → self.g (self.f v) = v
  ObeliskV6.Bridges.LagrangianCount.Symp.fg : ∀ (v : Nat), v < 4 ^ n → self.f (self.g v) = v
  ObeliskV6.Bridges.LagrangianCount.Symp.om_f : ∀ (v w : Nat),
      v < 4 ^ n →
        w < 4 ^ n →
          ObeliskV6.Bridges.LagrangianCount.om n (self.f v) (self.f w) = ObeliskV6.Bridges.LagrangianCount.om n v w
constructor:
  ObeliskV6.Bridges.LagrangianCount.Symp.mk {n : Nat} (f g : Nat → Nat) (f_lt : ∀ (v : Nat), v < 4 ^ n → f v < 4 ^ n)
    (g_lt : ∀ (v : Nat), v < 4 ^ n → g v < 4 ^ n) (gf : ∀ (v : Nat), v < 4 ^ n → g (f v) = v)
    (fg : ∀ (v : Nat), v < 4 ^ n → f (g v) = v)
    (om_f :
      ∀ (v w : Nat),
        v < 4 ^ n →
          w < 4 ^ n → ObeliskV6.Bridges.LagrangianCount.om n (f v) (f w) = ObeliskV6.Bridges.LagrangianCount.om n v w) :
    ObeliskV6.Bridges.LagrangianCount.Symp n
-/
#guard_msgs in
#print ObeliskV6.Bridges.LagrangianCount.Symp

/--
info: 'ObeliskV6.Bridges.LagrangianCount.Symp.om_g' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.Symp.om_g

/--
info: ObeliskV6.Bridges.LagrangianCount.Symp.om_g {n : Nat} (σ : ObeliskV6.Bridges.LagrangianCount.Symp n) (v w : Nat)
  (hv : v < 4 ^ n) (hw : w < 4 ^ n) :
  ObeliskV6.Bridges.LagrangianCount.om n (σ.g v) (σ.g w) = ObeliskV6.Bridges.LagrangianCount.om n v w
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.Symp.om_g

/--
info: def ObeliskV6.Bridges.LagrangianCount.Symp.comp : {n : Nat} →
  ObeliskV6.Bridges.LagrangianCount.Symp n →
    ObeliskV6.Bridges.LagrangianCount.Symp n → ObeliskV6.Bridges.LagrangianCount.Symp n :=
fun {n : Nat} (σ τ : ObeliskV6.Bridges.LagrangianCount.Symp n) =>
  { f := fun (v : Nat) => σ.f (τ.f v), g := fun (v : Nat) => τ.g (σ.g v), f_lt := ⋯, g_lt := ⋯, gf := ⋯, fg := ⋯,
    om_f := ⋯ }
-/
#guard_msgs in
#print ObeliskV6.Bridges.LagrangianCount.Symp.comp

/--
info: def ObeliskV6.Bridges.LagrangianCount.Symp.id : (n : Nat) → ObeliskV6.Bridges.LagrangianCount.Symp n :=
fun (n : Nat) => { f := fun (v : Nat) => v, g := fun (v : Nat) => v, f_lt := ⋯, g_lt := ⋯, gf := ⋯, fg := ⋯, om_f := ⋯ }
-/
#guard_msgs in
#print ObeliskV6.Bridges.LagrangianCount.Symp.id

/--
info: def ObeliskV6.Bridges.LagrangianCount.tv : Nat → Nat → Nat → Nat :=
fun (n u x : Nat) => if ObeliskV6.Bridges.LagrangianCount.om n u x = true then x ^^^ u else x
-/
#guard_msgs in
#print ObeliskV6.Bridges.LagrangianCount.tv

/--
info: 'ObeliskV6.Bridges.LagrangianCount.om_tv_u' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.om_tv_u

/--
info: ObeliskV6.Bridges.LagrangianCount.om_tv_u (n u x : Nat) :
  ObeliskV6.Bridges.LagrangianCount.om n u (ObeliskV6.Bridges.LagrangianCount.tv n u x) =
    ObeliskV6.Bridges.LagrangianCount.om n u x
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.om_tv_u

/--
info: 'ObeliskV6.Bridges.LagrangianCount.tv_tv' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.tv_tv

/--
info: ObeliskV6.Bridges.LagrangianCount.tv_tv (n u x : Nat) :
  ObeliskV6.Bridges.LagrangianCount.tv n u (ObeliskV6.Bridges.LagrangianCount.tv n u x) = x
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.tv_tv

/--
info: 'ObeliskV6.Bridges.LagrangianCount.tv_lt' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.tv_lt

/--
info: ObeliskV6.Bridges.LagrangianCount.tv_lt (n u x : Nat) (hu : u < 4 ^ n) (hx : x < 4 ^ n) :
  ObeliskV6.Bridges.LagrangianCount.tv n u x < 4 ^ n
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.tv_lt

/--
info: 'ObeliskV6.Bridges.LagrangianCount.tv_om' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.tv_om

/--
info: ObeliskV6.Bridges.LagrangianCount.tv_om (n u x y : Nat) :
  ObeliskV6.Bridges.LagrangianCount.om n (ObeliskV6.Bridges.LagrangianCount.tv n u x)
      (ObeliskV6.Bridges.LagrangianCount.tv n u y) =
    ObeliskV6.Bridges.LagrangianCount.om n x y
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.tv_om

/--
info: def ObeliskV6.Bridges.LagrangianCount.tvS : (n u : Nat) → u < 4 ^ n → ObeliskV6.Bridges.LagrangianCount.Symp n :=
fun (n u : Nat) (hu : u < 4 ^ n) =>
  { f := ObeliskV6.Bridges.LagrangianCount.tv n u, g := ObeliskV6.Bridges.LagrangianCount.tv n u, f_lt := ⋯, g_lt := ⋯,
    gf := ⋯, fg := ⋯, om_f := ⋯ }
-/
#guard_msgs in
#print ObeliskV6.Bridges.LagrangianCount.tvS

/--
info: 'ObeliskV6.Bridges.LagrangianCount.tv_moves' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.tv_moves

/--
info: ObeliskV6.Bridges.LagrangianCount.tv_moves (n u x : Nat) (h : ObeliskV6.Bridges.LagrangianCount.om n u x = true) :
  ObeliskV6.Bridges.LagrangianCount.tv n u x = x ^^^ u
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.tv_moves

/--
info: 'ObeliskV6.Bridges.LagrangianCount.transitive' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.transitive

/--
info: ObeliskV6.Bridges.LagrangianCount.transitive (n v : Nat) (hv : v < 4 ^ (n + 1)) (h0 : v ≠ 0) :
  ∃ (σ : ObeliskV6.Bridges.LagrangianCount.Symp (n + 1)), σ.f v = 1
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.transitive

/--
info: def ObeliskV6.Bridges.LagrangianCount.act : {n : Nat} →
  ObeliskV6.Bridges.LagrangianCount.Symp n → List Bool → List Bool :=
fun {n : Nat} (σ : ObeliskV6.Bridges.LagrangianCount.Symp n) (l : List Bool) =>
  ObeliskV6.Bridges.LagrangianCount.ofPred (4 ^ n) fun (w : Nat) => ObeliskV6.Bridges.LagrangianCount.mem l (σ.g w)
-/
#guard_msgs in
#print ObeliskV6.Bridges.LagrangianCount.act

/--
info: 'ObeliskV6.Bridges.LagrangianCount.mem_act' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.mem_act

/--
info: ObeliskV6.Bridges.LagrangianCount.mem_act {n : Nat} (σ : ObeliskV6.Bridges.LagrangianCount.Symp n) (l : List Bool)
  (w : Nat) (hw : w < 4 ^ n) :
  ObeliskV6.Bridges.LagrangianCount.mem (ObeliskV6.Bridges.LagrangianCount.act σ l) w =
    ObeliskV6.Bridges.LagrangianCount.mem l (σ.g w)
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.mem_act

/--
info: 'ObeliskV6.Bridges.LagrangianCount.act_lag' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.act_lag

/--
info: ObeliskV6.Bridges.LagrangianCount.act_lag {n : Nat} (σ : ObeliskV6.Bridges.LagrangianCount.Symp n) (l : List Bool)
  (h : ObeliskV6.Bridges.LagrangianCount.IsLag n l) :
  ObeliskV6.Bridges.LagrangianCount.IsLag n (ObeliskV6.Bridges.LagrangianCount.act σ l)
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.act_lag

/--
info: 'ObeliskV6.Bridges.LagrangianCount.card_act' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.card_act

/--
info: ObeliskV6.Bridges.LagrangianCount.card_act {n : Nat} (σ : ObeliskV6.Bridges.LagrangianCount.Symp n) (l : List Bool) :
  ObeliskV6.Bridges.LagrangianCount.card (4 ^ n) (ObeliskV6.Bridges.LagrangianCount.act σ l) =
    ObeliskV6.Bridges.LagrangianCount.card (4 ^ n) l
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.card_act

/--
info: def ObeliskV6.Bridges.LagrangianCount.Symp.inv : {n : Nat} →
  ObeliskV6.Bridges.LagrangianCount.Symp n → ObeliskV6.Bridges.LagrangianCount.Symp n :=
fun {n : Nat} (σ : ObeliskV6.Bridges.LagrangianCount.Symp n) =>
  { f := σ.g, g := σ.f, f_lt := ⋯, g_lt := ⋯, gf := ⋯, fg := ⋯, om_f := ⋯ }
-/
#guard_msgs in
#print ObeliskV6.Bridges.LagrangianCount.Symp.inv

/--
info: 'ObeliskV6.Bridges.LagrangianCount.act_inv' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.act_inv

/--
info: ObeliskV6.Bridges.LagrangianCount.act_inv {n : Nat} (σ : ObeliskV6.Bridges.LagrangianCount.Symp n) (l : List Bool)
  (hl : l.length = 4 ^ n) : ObeliskV6.Bridges.LagrangianCount.act σ.inv (ObeliskV6.Bridges.LagrangianCount.act σ l) = l
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.act_inv

/--
info: 'ObeliskV6.Bridges.LagrangianCount.four_xor' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.four_xor

/--
info: ObeliskV6.Bridges.LagrangianCount.four_xor (x p q : Nat) (hp : p < 4) (hq : q < 4) : 4 * x + p ^^^ q = 4 * x + (p ^^^ q)
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.four_xor

/--
info: 'ObeliskV6.Bridges.LagrangianCount.om1_small' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.om1_small

/--
info: ObeliskV6.Bridges.LagrangianCount.om1_small (p q : Nat) (hp : p < 2) (hq : q < 2) :
  ObeliskV6.Bridges.LagrangianCount.om1 p q = false
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.om1_small

/--
info: 'ObeliskV6.Bridges.LagrangianCount.om1_one' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.om1_one

/--
info: ObeliskV6.Bridges.LagrangianCount.om1_one (p : Nat) (hp : p < 4) :
  ObeliskV6.Bridges.LagrangianCount.om1 p 1 = decide (2 ≤ p)
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.om1_one

/--
info: 'ObeliskV6.Bridges.LagrangianCount.decomp' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.decomp

/--
info: ObeliskV6.Bridges.LagrangianCount.decomp (v : Nat) : v = 4 * (v / 4) + v % 4
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.decomp

/--
info: def ObeliskV6.Bridges.LagrangianCount.lift : Nat → List Bool → List Bool :=
fun (n : Nat) (l : List Bool) =>
  ObeliskV6.Bridges.LagrangianCount.ofPred (4 ^ (n + 1)) fun (v : Nat) =>
    ObeliskV6.Bridges.LagrangianCount.mem l (v / 4) && decide (v % 4 < 2)
-/
#guard_msgs in
#print ObeliskV6.Bridges.LagrangianCount.lift

/--
info: def ObeliskV6.Bridges.LagrangianCount.down : Nat → List Bool → List Bool :=
fun (n : Nat) (l : List Bool) =>
  ObeliskV6.Bridges.LagrangianCount.ofPred (4 ^ n) fun (x : Nat) => ObeliskV6.Bridges.LagrangianCount.mem l (4 * x)
-/
#guard_msgs in
#print ObeliskV6.Bridges.LagrangianCount.down

/--
info: 'ObeliskV6.Bridges.LagrangianCount.mem_lift' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.mem_lift

/--
info: ObeliskV6.Bridges.LagrangianCount.mem_lift (n : Nat) (l : List Bool) (hl : l.length = 4 ^ n) (x p : Nat) (hp : p < 4) :
  ObeliskV6.Bridges.LagrangianCount.mem (ObeliskV6.Bridges.LagrangianCount.lift n l) (4 * x + p) =
    (ObeliskV6.Bridges.LagrangianCount.mem l x && decide (p < 2))
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.mem_lift

/--
info: 'ObeliskV6.Bridges.LagrangianCount.mem_down' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.mem_down

/--
info: ObeliskV6.Bridges.LagrangianCount.mem_down (n : Nat) (l : List Bool) (x : Nat) (hx : x < 4 ^ n) :
  ObeliskV6.Bridges.LagrangianCount.mem (ObeliskV6.Bridges.LagrangianCount.down n l) x =
    ObeliskV6.Bridges.LagrangianCount.mem l (4 * x)
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.mem_down

/--
info: 'ObeliskV6.Bridges.LagrangianCount.lag_one_struct' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.lag_one_struct

/--
info: ObeliskV6.Bridges.LagrangianCount.lag_one_struct (n : Nat) (l : List Bool)
  (h : ObeliskV6.Bridges.LagrangianCount.IsLag (n + 1) l) (h1 : ObeliskV6.Bridges.LagrangianCount.mem l 1 = true)
  (x p : Nat) (hp : p < 4) :
  ObeliskV6.Bridges.LagrangianCount.mem l (4 * x + p) =
    (ObeliskV6.Bridges.LagrangianCount.mem l (4 * x) && decide (p < 2))
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.lag_one_struct

/--
info: 'ObeliskV6.Bridges.LagrangianCount.lift_lag' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.lift_lag

/--
info: ObeliskV6.Bridges.LagrangianCount.lift_lag (n : Nat) (l : List Bool) (h : ObeliskV6.Bridges.LagrangianCount.IsLag n l) :
  ObeliskV6.Bridges.LagrangianCount.IsLag (n + 1) (ObeliskV6.Bridges.LagrangianCount.lift n l) ∧
    ObeliskV6.Bridges.LagrangianCount.mem (ObeliskV6.Bridges.LagrangianCount.lift n l) 1 = true
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.lift_lag

/--
info: 'ObeliskV6.Bridges.LagrangianCount.down_lag' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.down_lag

/--
info: ObeliskV6.Bridges.LagrangianCount.down_lag (n : Nat) (l : List Bool)
  (h : ObeliskV6.Bridges.LagrangianCount.IsLag (n + 1) l) (h1 : ObeliskV6.Bridges.LagrangianCount.mem l 1 = true) :
  ObeliskV6.Bridges.LagrangianCount.IsLag n (ObeliskV6.Bridges.LagrangianCount.down n l)
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.down_lag

/--
info: 'ObeliskV6.Bridges.LagrangianCount.lift_down' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.lift_down

/--
info: ObeliskV6.Bridges.LagrangianCount.lift_down (n : Nat) (l : List Bool)
  (h : ObeliskV6.Bridges.LagrangianCount.IsLag (n + 1) l) (h1 : ObeliskV6.Bridges.LagrangianCount.mem l 1 = true) :
  ObeliskV6.Bridges.LagrangianCount.lift n (ObeliskV6.Bridges.LagrangianCount.down n l) = l
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.lift_down

/--
info: 'ObeliskV6.Bridges.LagrangianCount.down_lift' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.down_lift

/--
info: ObeliskV6.Bridges.LagrangianCount.down_lift (n : Nat) (l : List Bool) (hl : l.length = 4 ^ n) :
  ObeliskV6.Bridges.LagrangianCount.down n (ObeliskV6.Bridges.LagrangianCount.lift n l) = l
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.down_lift

/--
info: 'ObeliskV6.Bridges.LagrangianCount.card_lift' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.card_lift

/--
info: ObeliskV6.Bridges.LagrangianCount.card_lift (n : Nat) (l : List Bool) (hl : l.length = 4 ^ n) :
  ObeliskV6.Bridges.LagrangianCount.card (4 ^ (n + 1)) (ObeliskV6.Bridges.LagrangianCount.lift n l) =
    2 * ObeliskV6.Bridges.LagrangianCount.card (4 ^ n) l
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.card_lift

/--
info: 'ObeliskV6.Bridges.LagrangianCount.lag_nonzero' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.lag_nonzero

/--
info: ObeliskV6.Bridges.LagrangianCount.lag_nonzero (n : Nat) (l : List Bool)
  (h : ObeliskV6.Bridges.LagrangianCount.IsLag (n + 1) l) :
  ∃ (v : Nat), v < 4 ^ (n + 1) ∧ v ≠ 0 ∧ ObeliskV6.Bridges.LagrangianCount.mem l v = true
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.lag_nonzero

/--
info: 'ObeliskV6.Bridges.LagrangianCount.card_lag' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.card_lag

/--
info: ObeliskV6.Bridges.LagrangianCount.card_lag (n : Nat) (l : List Bool) (h : ObeliskV6.Bridges.LagrangianCount.IsLag n l) :
  ObeliskV6.Bridges.LagrangianCount.card (4 ^ n) l = 2 ^ n
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.card_lag

/--
info: def ObeliskV6.Bridges.LagrangianCount.lagCount : Nat → Nat :=
fun (n : Nat) =>
  List.countP (fun (l : List Bool) => decide (ObeliskV6.Bridges.LagrangianCount.IsLag n l))
    (ObeliskV6.Bridges.LagrangianCount.allBits (4 ^ n))
-/
#guard_msgs in
#print ObeliskV6.Bridges.LagrangianCount.lagCount

/--
info: 'ObeliskV6.Bridges.LagrangianCount.count_one' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.count_one

/--
info: ObeliskV6.Bridges.LagrangianCount.count_one (n : Nat) :
  List.countP
      (fun (l : List Bool) =>
        decide (ObeliskV6.Bridges.LagrangianCount.IsLag (n + 1) l) && ObeliskV6.Bridges.LagrangianCount.mem l 1)
      (ObeliskV6.Bridges.LagrangianCount.allBits (4 ^ (n + 1))) =
    ObeliskV6.Bridges.LagrangianCount.lagCount n
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.count_one

/--
info: 'ObeliskV6.Bridges.LagrangianCount.count_word' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.count_word

/--
info: ObeliskV6.Bridges.LagrangianCount.count_word (n v : Nat) (hv : v < 4 ^ (n + 1)) (hv0 : v ≠ 0) :
  List.countP
      (fun (l : List Bool) =>
        decide (ObeliskV6.Bridges.LagrangianCount.IsLag (n + 1) l) && ObeliskV6.Bridges.LagrangianCount.mem l v)
      (ObeliskV6.Bridges.LagrangianCount.allBits (4 ^ (n + 1))) =
    ObeliskV6.Bridges.LagrangianCount.lagCount n
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.count_word

/--
info: 'ObeliskV6.Bridges.LagrangianCount.cntR_peel' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.cntR_peel

/--
info: ObeliskV6.Bridges.LagrangianCount.cntR_peel (M : Nat) (p : Nat → Bool) :
  ObeliskV6.Bridges.LagrangianCount.cntR (M + 1) p =
    (ObeliskV6.Bridges.LagrangianCount.cntR (M + 1) fun (v : Nat) => p v && decide (v ≠ 0)) +
      if p 0 = true then 1 else 0
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.cntR_peel

/--
info: 'ObeliskV6.Bridges.LagrangianCount.lag_count_succ' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.lag_count_succ

/--
info: ObeliskV6.Bridges.LagrangianCount.lag_count_succ (n : Nat) :
  ObeliskV6.Bridges.LagrangianCount.lagCount (n + 1) = (2 ^ (n + 1) + 1) * ObeliskV6.Bridges.LagrangianCount.lagCount n
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.lag_count_succ

/--
info: 'ObeliskV6.Bridges.LagrangianCount.lag_count_zero' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.lag_count_zero

/--
info: ObeliskV6.Bridges.LagrangianCount.lag_count_zero : ObeliskV6.Bridges.LagrangianCount.lagCount 0 = 1
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.lag_count_zero

/--
info: def ObeliskV6.Bridges.LagrangianCount.prodTerm : Nat → Nat :=
fun (x : Nat) => Nat.brecOn x ObeliskV6.Bridges.LagrangianCount.prodTerm._f
-/
#guard_msgs in
#print ObeliskV6.Bridges.LagrangianCount.prodTerm

/--
info: 'ObeliskV6.Bridges.LagrangianCount.lag_count' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.lag_count

/--
info: ObeliskV6.Bridges.LagrangianCount.lag_count (n : Nat) :
  ObeliskV6.Bridges.LagrangianCount.lagCount n = ObeliskV6.Bridges.LagrangianCount.prodTerm n
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.lag_count

/--
info: 'ObeliskV6.Bridges.LagrangianCount.small_counts' does not depend on any axioms
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.small_counts

/--
info: ObeliskV6.Bridges.LagrangianCount.small_counts :
  ObeliskV6.Bridges.LagrangianCount.prodTerm 1 = 3 ∧
    ObeliskV6.Bridges.LagrangianCount.prodTerm 2 = 15 ∧ ObeliskV6.Bridges.LagrangianCount.prodTerm 3 = 135
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.small_counts

/--
info: 'ObeliskV6.Bridges.LagrangianCount.lagrangian_count_witness' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.LagrangianCount.lagrangian_count_witness

/--
info: ObeliskV6.Bridges.LagrangianCount.lagrangian_count_witness : ObeliskV6.Bridges.LagrangianCount.lagCount 2 = 15
-/
#guard_msgs in
#check ObeliskV6.Bridges.LagrangianCount.lagrangian_count_witness
