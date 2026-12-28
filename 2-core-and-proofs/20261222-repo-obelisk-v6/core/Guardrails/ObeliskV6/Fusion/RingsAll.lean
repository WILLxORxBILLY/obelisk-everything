import ObeliskV6.Fusion.RingsAll

/-! # Guard entries for `ObeliskV6.Fusion.RingsAll`. See `Guardrails.lean` for the rules. -/

set_option pp.funBinderTypes true
set_option pp.coercions.types true

/-! ## ObeliskV6.Fusion.RingsAll — `core/ObeliskV6/Fusion/RingsAll.lean` -/

/--
info: 'ObeliskV6.Fusion.mod_two' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Fusion.mod_two

/--
info: ObeliskV6.Fusion.mod_two (x n : Nat) (h : x < 2 * n) : x % n = if x < n then x else x - n
-/
#guard_msgs in
#check ObeliskV6.Fusion.mod_two

/--
info: 'ObeliskV6.Fusion.mod_neg' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Fusion.mod_neg

/--
info: ObeliskV6.Fusion.mod_neg (a n : Nat) (ha : a < n) : (n - a) % n = if a = 0 then 0 else n - a
-/
#guard_msgs in
#check ObeliskV6.Fusion.mod_neg

/--
info: 'ObeliskV6.Fusion.add_mod_eq' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Fusion.add_mod_eq

/--
info: ObeliskV6.Fusion.add_mod_eq (a b n : Nat) (ha : a < n) (hb : b < n) :
  (a + b) % n = if a + b < n then a + b else a + b - n
-/
#guard_msgs in
#check ObeliskV6.Fusion.add_mod_eq

/--
info: 'ObeliskV6.Fusion.sum_single_lt' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Fusion.sum_single_lt

/--
info: ObeliskV6.Fusion.sum_single_lt (f : Nat → Nat) (j v m : Nat) (hjm : j < m) (hj : f j = v)
  (h0 : ∀ (i : Nat), i < m → i ≠ j → f i = 0) : ObeliskV6.Fusion.sumTo f m = v
-/
#guard_msgs in
#check ObeliskV6.Fusion.sum_single_lt

/--
info: 'ObeliskV6.Fusion.sum_zero' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Fusion.sum_zero

/--
info: ObeliskV6.Fusion.sum_zero (f : Nat → Nat) (m : Nat) (h : ∀ (i : Nat), i < m → f i = 0) : ObeliskV6.Fusion.sumTo f m = 0
-/
#guard_msgs in
#check ObeliskV6.Fusion.sum_zero

/--
info: 'ObeliskV6.Fusion.sum_const' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Fusion.sum_const

/--
info: ObeliskV6.Fusion.sum_const (m c : Nat) (f : Nat → Nat) (h : ∀ (i : Nat), i < m → f i = c) :
  ObeliskV6.Fusion.sumTo f m = m * c
-/
#guard_msgs in
#check ObeliskV6.Fusion.sum_const

/--
info: 'ObeliskV6.Fusion.sum_shift' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Fusion.sum_shift

/--
info: ObeliskV6.Fusion.sum_shift (n x d : Nat) (hx : x < n) (hd : d < n) :
  ObeliskV6.Fusion.sumTo (fun (e : Nat) => if d = (e + x) % n then 1 else 0) n = 1
-/
#guard_msgs in
#check ObeliskV6.Fusion.sum_shift

/--
info: 'ObeliskV6.Fusion.vec_N' does not depend on any axioms
-/
#guard_msgs in
#print axioms ObeliskV6.Fusion.vec_N

/--
info: ObeliskV6.Fusion.vec_N (n a b c : Nat) : (ObeliskV6.Fusion.vecTable n).N a b c = if (a + b) % n = c then 1 else 0
-/
#guard_msgs in
#check ObeliskV6.Fusion.vec_N

/--
info: 'ObeliskV6.Fusion.vec_unit' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Fusion.vec_unit

/--
info: ObeliskV6.Fusion.vec_unit (n : Nat) (_hn : 0 < n) : (ObeliskV6.Fusion.vecTable n).unitCheck = true
-/
#guard_msgs in
#check ObeliskV6.Fusion.vec_unit

/--
info: 'ObeliskV6.Fusion.vec_dual' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Fusion.vec_dual

/--
info: ObeliskV6.Fusion.vec_dual (n : Nat) (hn : 0 < n) : (ObeliskV6.Fusion.vecTable n).dualCheck = true
-/
#guard_msgs in
#check ObeliskV6.Fusion.vec_dual

/--
info: 'ObeliskV6.Fusion.vec_based' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Fusion.vec_based

/--
info: ObeliskV6.Fusion.vec_based (n : Nat) (_hn : 0 < n) : (ObeliskV6.Fusion.vecTable n).basedCheck = true
-/
#guard_msgs in
#check ObeliskV6.Fusion.vec_based

/--
info: 'ObeliskV6.Fusion.vec_assoc' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Fusion.vec_assoc

/--
info: ObeliskV6.Fusion.vec_assoc (n : Nat) (hn : 0 < n) : (ObeliskV6.Fusion.vecTable n).assocCheck = true
-/
#guard_msgs in
#check ObeliskV6.Fusion.vec_assoc

/--
info: 'ObeliskV6.Fusion.vec_frob' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Fusion.vec_frob

/--
info: ObeliskV6.Fusion.vec_frob (n : Nat) (_hn : 0 < n) : (ObeliskV6.Fusion.vecTable n).frobCheck = true
-/
#guard_msgs in
#check ObeliskV6.Fusion.vec_frob

/--
info: def ObeliskV6.Fusion.vecRing : (n : Nat) → 0 < n → ObeliskV6.Fusion.FusionRing :=
fun (n : Nat) (hn : 0 < n) => ObeliskV6.Fusion.FusionRing.ofChecks (ObeliskV6.Fusion.vecTable n) hn ⋯ ⋯ ⋯ ⋯ ⋯
-/
#guard_msgs in
#print ObeliskV6.Fusion.vecRing

/--
info: 'ObeliskV6.Fusion.vecRing_table' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Fusion.vecRing_table

/--
info: ObeliskV6.Fusion.vecRing_table (n : Nat) (hn : 0 < n) :
  (ObeliskV6.Fusion.vecRing n hn).toTable = ObeliskV6.Fusion.vecTable n
-/
#guard_msgs in
#check ObeliskV6.Fusion.vecRing_table

/--
info: 'ObeliskV6.Fusion.vec_invertible' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Fusion.vec_invertible

/--
info: ObeliskV6.Fusion.vec_invertible (n : Nat) (hn : 0 < n) (a : Nat) (ha : a < n) :
  (ObeliskV6.Fusion.vecRing n hn).Invertible a
-/
#guard_msgs in
#check ObeliskV6.Fusion.vec_invertible

/--
info: def ObeliskV6.Fusion.tyM : Nat → Nat → Nat → Nat → Nat :=
fun (n a b c : Nat) =>
  if a < n ∧ b < n then if c = if a + b < n then a + b else a + b - n then 1 else 0
  else if a < n ∨ b < n then if c = n then 1 else 0 else if c < n then 1 else 0
-/
#guard_msgs in
#print ObeliskV6.Fusion.tyM

/--
info: 'ObeliskV6.Fusion.ty_N' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Fusion.ty_N

/--
info: ObeliskV6.Fusion.ty_N (n a b c : Nat) : (ObeliskV6.Fusion.tyTable n).N a b c = ObeliskV6.Fusion.tyM n a b c
-/
#guard_msgs in
#check ObeliskV6.Fusion.ty_N

/--
info: 'ObeliskV6.Fusion.ty_dual' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Fusion.ty_dual

/--
info: ObeliskV6.Fusion.ty_dual (n a : Nat) :
  (ObeliskV6.Fusion.tyTable n).dual a = if a < n then if a = 0 then 0 else n - a else n
-/
#guard_msgs in
#check ObeliskV6.Fusion.ty_dual

/--
info: 'ObeliskV6.Fusion.ty_unit' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Fusion.ty_unit

/--
info: ObeliskV6.Fusion.ty_unit (n : Nat) (hn : 0 < n) : (ObeliskV6.Fusion.tyTable n).unitCheck = true
-/
#guard_msgs in
#check ObeliskV6.Fusion.ty_unit

/--
info: 'ObeliskV6.Fusion.ty_dual_ok' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Fusion.ty_dual_ok

/--
info: ObeliskV6.Fusion.ty_dual_ok (n : Nat) (_hn : 0 < n) : (ObeliskV6.Fusion.tyTable n).dualCheck = true
-/
#guard_msgs in
#check ObeliskV6.Fusion.ty_dual_ok

/--
info: 'ObeliskV6.Fusion.ty_based' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Fusion.ty_based

/--
info: ObeliskV6.Fusion.ty_based (n : Nat) (_hn : 0 < n) : (ObeliskV6.Fusion.tyTable n).basedCheck = true
-/
#guard_msgs in
#check ObeliskV6.Fusion.ty_based

/--
info: 'ObeliskV6.Fusion.ty_frob' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Fusion.ty_frob

/--
info: ObeliskV6.Fusion.ty_frob (n : Nat) (_hn : 0 < n) : (ObeliskV6.Fusion.tyTable n).frobCheck = true
-/
#guard_msgs in
#check ObeliskV6.Fusion.ty_frob

/--
info: 'ObeliskV6.Fusion.ty_mulL' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Fusion.ty_mulL

/--
info: ObeliskV6.Fusion.ty_mulL (n : Nat) (hn : 0 < n) (a b : Nat) (h : Nat → Nat) :
  ObeliskV6.Fusion.sumTo (fun (e : Nat) => (ObeliskV6.Fusion.tyTable n).N a b e * h e) (n + 1) =
    if a < n ∧ b < n then h ((a + b) % n) else if a < n ∨ b < n then h n else ObeliskV6.Fusion.sumTo h n
-/
#guard_msgs in
#check ObeliskV6.Fusion.ty_mulL

/--
info: 'ObeliskV6.Fusion.ty_sumL' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Fusion.ty_sumL

/--
info: ObeliskV6.Fusion.ty_sumL (n : Nat) (hn : 0 < n) (c d : Nat) (hc : c < n + 1) (hd : d < n + 1) :
  ObeliskV6.Fusion.sumTo (fun (e : Nat) => (ObeliskV6.Fusion.tyTable n).N e c d) n =
    if c < n then if d < n then 1 else 0 else if d = n then n else 0
-/
#guard_msgs in
#check ObeliskV6.Fusion.ty_sumL

/--
info: 'ObeliskV6.Fusion.ty_sumR' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Fusion.ty_sumR

/--
info: ObeliskV6.Fusion.ty_sumR (n : Nat) (hn : 0 < n) (a d : Nat) (ha : a < n + 1) (hd : d < n + 1) :
  ObeliskV6.Fusion.sumTo (fun (e : Nat) => (ObeliskV6.Fusion.tyTable n).N a e d) n =
    if a < n then if d < n then 1 else 0 else if d = n then n else 0
-/
#guard_msgs in
#check ObeliskV6.Fusion.ty_sumR

/--
info: 'ObeliskV6.Fusion.ty_assoc' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Fusion.ty_assoc

/--
info: ObeliskV6.Fusion.ty_assoc (n : Nat) (hn : 0 < n) : (ObeliskV6.Fusion.tyTable n).assocCheck = true
-/
#guard_msgs in
#check ObeliskV6.Fusion.ty_assoc

/--
info: def ObeliskV6.Fusion.tyRing : (n : Nat) → 0 < n → ObeliskV6.Fusion.FusionRing :=
fun (n : Nat) (hn : 0 < n) => ObeliskV6.Fusion.FusionRing.ofChecks (ObeliskV6.Fusion.tyTable n) ⋯ ⋯ ⋯ ⋯ ⋯ ⋯
-/
#guard_msgs in
#print ObeliskV6.Fusion.tyRing

/--
info: 'ObeliskV6.Fusion.tyRing_table' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Fusion.tyRing_table

/--
info: ObeliskV6.Fusion.tyRing_table (n : Nat) (hn : 0 < n) :
  (ObeliskV6.Fusion.tyRing n hn).toTable = ObeliskV6.Fusion.tyTable n
-/
#guard_msgs in
#check ObeliskV6.Fusion.tyRing_table

/--
info: 'ObeliskV6.Fusion.ty_group_invertible' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Fusion.ty_group_invertible

/--
info: ObeliskV6.Fusion.ty_group_invertible (n : Nat) (hn : 0 < n) (a : Nat) (ha : a < n) :
  (ObeliskV6.Fusion.tyRing n hn).Invertible a
-/
#guard_msgs in
#check ObeliskV6.Fusion.ty_group_invertible

/--
info: 'ObeliskV6.Fusion.ty_line_invertible_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Fusion.ty_line_invertible_iff

/--
info: ObeliskV6.Fusion.ty_line_invertible_iff (n : Nat) (hn : 0 < n) : (ObeliskV6.Fusion.tyRing n hn).Invertible n ↔ n = 1
-/
#guard_msgs in
#check ObeliskV6.Fusion.ty_line_invertible_iff

/--
info: 'ObeliskV6.Fusion.ty_line_not_invertible_of_two_le' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Fusion.ty_line_not_invertible_of_two_le

/--
info: ObeliskV6.Fusion.ty_line_not_invertible_of_two_le (n : Nat) (hn : 2 ≤ n) : ¬(ObeliskV6.Fusion.tyRing n ⋯).Invertible n
-/
#guard_msgs in
#check ObeliskV6.Fusion.ty_line_not_invertible_of_two_le

/--
info: 'ObeliskV6.Fusion.ty_line_square' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Fusion.ty_line_square

/--
info: ObeliskV6.Fusion.ty_line_square (n : Nat) (hn : 0 < n) :
  (ObeliskV6.Fusion.tyRing n hn).outcomes n n = n ∧
    ∀ (c : Nat), c < n + 1 → (ObeliskV6.Fusion.tyRing n hn).N n n c = if c < n then 1 else 0
-/
#guard_msgs in
#check ObeliskV6.Fusion.ty_line_square

/--
info: def ObeliskV6.Fusion.sumZ : (Nat → Int) → Nat → Int :=
fun (f : Nat → Int) (x : Nat) => Nat.brecOn x (ObeliskV6.Fusion.sumZ._f f)
-/
#guard_msgs in
#print ObeliskV6.Fusion.sumZ

/--
info: 'ObeliskV6.Fusion.sumZ_congr' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Fusion.sumZ_congr

/--
info: ObeliskV6.Fusion.sumZ_congr (f g : Nat → Int) (m : Nat) :
  (∀ (i : Nat), i < m → f i = g i) → ObeliskV6.Fusion.sumZ f m = ObeliskV6.Fusion.sumZ g m
-/
#guard_msgs in
#check ObeliskV6.Fusion.sumZ_congr

/--
info: 'ObeliskV6.Fusion.sumZ_single' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Fusion.sumZ_single

/--
info: ObeliskV6.Fusion.sumZ_single (f : Nat → Int) (j m : Nat) (hjm : j < m) (h0 : ∀ (i : Nat), i < m → i ≠ j → f i = 0) :
  ObeliskV6.Fusion.sumZ f m = f j
-/
#guard_msgs in
#check ObeliskV6.Fusion.sumZ_single

/--
info: 'ObeliskV6.Fusion.sumZ_const' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Fusion.sumZ_const

/--
info: ObeliskV6.Fusion.sumZ_const (m : Nat) (c : Int) (f : Nat → Int) (h : ∀ (i : Nat), i < m → f i = c) :
  ObeliskV6.Fusion.sumZ f m = (↑m : Int) * c
-/
#guard_msgs in
#check ObeliskV6.Fusion.sumZ_const

/--
info: def ObeliskV6.Fusion.tyDimAll : Nat → Int → Nat → Int :=
fun (n : Nat) (r : Int) (c : Nat) => if c < n then 1 else r
-/
#guard_msgs in
#print ObeliskV6.Fusion.tyDimAll

/--
info: 'ObeliskV6.Fusion.ty_dim_character' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Fusion.ty_dim_character

/--
info: ObeliskV6.Fusion.ty_dim_character (n : Nat) (hn : 0 < n) (r : Int) (hr : r * r = (↑n : Int)) (a b : Nat)
  (ha : a < n + 1) (hb : b < n + 1) :
  ObeliskV6.Fusion.sumZ
      (fun (c : Nat) => (↑((ObeliskV6.Fusion.tyRing n hn).N a b c) : Int) * ObeliskV6.Fusion.tyDimAll n r c) (n + 1) =
    ObeliskV6.Fusion.tyDimAll n r a * ObeliskV6.Fusion.tyDimAll n r b
-/
#guard_msgs in
#check ObeliskV6.Fusion.ty_dim_character

/--
info: 'ObeliskV6.Fusion.vec_outcomes' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Fusion.vec_outcomes

/--
info: ObeliskV6.Fusion.vec_outcomes (n : Nat) (hn : 0 < n) (a b : Nat) : (ObeliskV6.Fusion.vecRing n hn).outcomes a b = 1
-/
#guard_msgs in
#check ObeliskV6.Fusion.vec_outcomes
