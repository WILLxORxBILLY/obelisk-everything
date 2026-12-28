import ObeliskV6.Bridges.EvenYCount

/-! # Guard entries for `ObeliskV6.Bridges.EvenYCount`. See `Guardrails.lean` for the rules. -/

set_option pp.funBinderTypes true
set_option pp.coercions.types true

/-! ## ObeliskV6.Bridges.EvenYCount — `core/ObeliskV6/Bridges/EvenYCount.lean` -/

/--
info: @[reducible] def ObeliskV6.Bridges.EvenYCount.Str : Type :=
List (Bool × Bool)
-/
#guard_msgs in
#print ObeliskV6.Bridges.EvenYCount.Str

/--
info: def ObeliskV6.Bridges.EvenYCount.xorS : ObeliskV6.Bridges.EvenYCount.Str →
  ObeliskV6.Bridges.EvenYCount.Str → ObeliskV6.Bridges.EvenYCount.Str :=
fun (x x_1 : ObeliskV6.Bridges.EvenYCount.Str) =>
  List.brecOn (motive := fun (x : ObeliskV6.Bridges.EvenYCount.Str) =>
    ObeliskV6.Bridges.EvenYCount.Str → ObeliskV6.Bridges.EvenYCount.Str) x ObeliskV6.Bridges.EvenYCount.xorS._f x_1
-/
#guard_msgs in
#print ObeliskV6.Bridges.EvenYCount.xorS

/--
info: def ObeliskV6.Bridges.EvenYCount.sympl : ObeliskV6.Bridges.EvenYCount.Str → ObeliskV6.Bridges.EvenYCount.Str → Bool :=
fun (x x_1 : ObeliskV6.Bridges.EvenYCount.Str) =>
  List.brecOn (motive := fun (x : ObeliskV6.Bridges.EvenYCount.Str) => ObeliskV6.Bridges.EvenYCount.Str → Bool) x
    ObeliskV6.Bridges.EvenYCount.sympl._f x_1
-/
#guard_msgs in
#print ObeliskV6.Bridges.EvenYCount.sympl

/--
info: def ObeliskV6.Bridges.EvenYCount.ypar : ObeliskV6.Bridges.EvenYCount.Str → Bool :=
fun (x : ObeliskV6.Bridges.EvenYCount.Str) => List.brecOn x ObeliskV6.Bridges.EvenYCount.ypar._f
-/
#guard_msgs in
#print ObeliskV6.Bridges.EvenYCount.ypar

/--
info: def ObeliskV6.Bridges.EvenYCount.symplOn : List Bool →
  ObeliskV6.Bridges.EvenYCount.Str → ObeliskV6.Bridges.EvenYCount.Str → Bool :=
fun (x : List Bool) (x_1 x_2 : ObeliskV6.Bridges.EvenYCount.Str) =>
  List.brecOn (motive := fun (x : List Bool) =>
    ObeliskV6.Bridges.EvenYCount.Str → ObeliskV6.Bridges.EvenYCount.Str → Bool) x
    ObeliskV6.Bridges.EvenYCount.symplOn._f x_1 x_2
-/
#guard_msgs in
#print ObeliskV6.Bridges.EvenYCount.symplOn

/--
info: def ObeliskV6.Bridges.EvenYCount.yparOn : List Bool → ObeliskV6.Bridges.EvenYCount.Str → Bool :=
fun (x : List Bool) (x_1 : ObeliskV6.Bridges.EvenYCount.Str) =>
  List.brecOn (motive := fun (x : List Bool) => ObeliskV6.Bridges.EvenYCount.Str → Bool) x
    ObeliskV6.Bridges.EvenYCount.yparOn._f x_1
-/
#guard_msgs in
#print ObeliskV6.Bridges.EvenYCount.yparOn

/--
info: 'ObeliskV6.Bridges.EvenYCount.letter' does not depend on any axioms
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.EvenYCount.letter

/--
info: ObeliskV6.Bridges.EvenYCount.letter (a b c d A B C : Bool) :
  ((a ^^ c) && (b ^^ d) ^^ (A ^^ B ^^ C)) = (a && b ^^ A ^^ (c && d ^^ B) ^^ (a && d ^^ b && c ^^ C))
-/
#guard_msgs in
#check ObeliskV6.Bridges.EvenYCount.letter

/--
info: 'ObeliskV6.Bridges.EvenYCount.letterOn' does not depend on any axioms
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.EvenYCount.letterOn

/--
info: ObeliskV6.Bridges.EvenYCount.letterOn (k a b c d A B C : Bool) :
  (k && (a ^^ c) && (b ^^ d) ^^ (A ^^ B ^^ C)) =
    (k && a && b ^^ A ^^ (k && c && d ^^ B) ^^ (k && (a && d ^^ b && c) ^^ C))
-/
#guard_msgs in
#check ObeliskV6.Bridges.EvenYCount.letterOn

/--
info: 'ObeliskV6.Bridges.EvenYCount.ypar_xor' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.EvenYCount.ypar_xor

/--
info: ObeliskV6.Bridges.EvenYCount.ypar_xor (v w : ObeliskV6.Bridges.EvenYCount.Str) :
  List.length v = List.length w →
    ObeliskV6.Bridges.EvenYCount.ypar (ObeliskV6.Bridges.EvenYCount.xorS v w) =
      (ObeliskV6.Bridges.EvenYCount.ypar v ^^ ObeliskV6.Bridges.EvenYCount.ypar w ^^
        ObeliskV6.Bridges.EvenYCount.sympl v w)
-/
#guard_msgs in
#check ObeliskV6.Bridges.EvenYCount.ypar_xor

/--
info: 'ObeliskV6.Bridges.EvenYCount.yparOn_xor' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.EvenYCount.yparOn_xor

/--
info: ObeliskV6.Bridges.EvenYCount.yparOn_xor (c : List Bool) (v w : ObeliskV6.Bridges.EvenYCount.Str) :
  List.length v = List.length w →
    ObeliskV6.Bridges.EvenYCount.yparOn c (ObeliskV6.Bridges.EvenYCount.xorS v w) =
      (ObeliskV6.Bridges.EvenYCount.yparOn c v ^^ ObeliskV6.Bridges.EvenYCount.yparOn c w ^^
        ObeliskV6.Bridges.EvenYCount.symplOn c v w)
-/
#guard_msgs in
#check ObeliskV6.Bridges.EvenYCount.yparOn_xor

/--
info: 'ObeliskV6.Bridges.EvenYCount.length_xorS' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.EvenYCount.length_xorS

/--
info: ObeliskV6.Bridges.EvenYCount.length_xorS (v w : ObeliskV6.Bridges.EvenYCount.Str) :
  List.length v = List.length w → List.length (ObeliskV6.Bridges.EvenYCount.xorS v w) = List.length v
-/
#guard_msgs in
#check ObeliskV6.Bridges.EvenYCount.length_xorS

/--
info: inductive ObeliskV6.Bridges.EvenYCount.Reached : Nat →
  (ObeliskV6.Bridges.EvenYCount.Str → Prop) →
    List ObeliskV6.Bridges.EvenYCount.Str → ObeliskV6.Bridges.EvenYCount.Str → Prop
number of parameters: 3
constructors:
ObeliskV6.Bridges.EvenYCount.Reached.base : ∀ {n : Nat} {base : ObeliskV6.Bridges.EvenYCount.Str → Prop}
  {gens : List ObeliskV6.Bridges.EvenYCount.Str} (v : ObeliskV6.Bridges.EvenYCount.Str),
  List.length v = n → base v → ObeliskV6.Bridges.EvenYCount.Reached n base gens v
ObeliskV6.Bridges.EvenYCount.Reached.step : ∀ {n : Nat} {base : ObeliskV6.Bridges.EvenYCount.Str → Prop}
  {gens : List ObeliskV6.Bridges.EvenYCount.Str} (v g : ObeliskV6.Bridges.EvenYCount.Str),
  ObeliskV6.Bridges.EvenYCount.Reached n base gens v →
    g ∈ gens →
      ObeliskV6.Bridges.EvenYCount.sympl v g = true →
        ObeliskV6.Bridges.EvenYCount.Reached n base gens (ObeliskV6.Bridges.EvenYCount.xorS v g)
-/
#guard_msgs in
#print ObeliskV6.Bridges.EvenYCount.Reached

/--
info: 'ObeliskV6.Bridges.EvenYCount.reached_length' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.EvenYCount.reached_length

/--
info: ObeliskV6.Bridges.EvenYCount.reached_length {n : Nat} {base : ObeliskV6.Bridges.EvenYCount.Str → Prop}
  {gens : List ObeliskV6.Bridges.EvenYCount.Str}
  (hg : ∀ (g : ObeliskV6.Bridges.EvenYCount.Str), g ∈ gens → List.length g = n) {v : ObeliskV6.Bridges.EvenYCount.Str}
  (h : ObeliskV6.Bridges.EvenYCount.Reached n base gens v) : List.length v = n
-/
#guard_msgs in
#check ObeliskV6.Bridges.EvenYCount.reached_length

/--
info: 'ObeliskV6.Bridges.EvenYCount.reached_even' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.EvenYCount.reached_even

/--
info: ObeliskV6.Bridges.EvenYCount.reached_even {n : Nat} {gens : List ObeliskV6.Bridges.EvenYCount.Str}
  (hg : ∀ (g : ObeliskV6.Bridges.EvenYCount.Str), g ∈ gens → List.length g = n)
  (hodd : ∀ (g : ObeliskV6.Bridges.EvenYCount.Str), g ∈ gens → ObeliskV6.Bridges.EvenYCount.ypar g = true)
  {v : ObeliskV6.Bridges.EvenYCount.Str}
  (h :
    ObeliskV6.Bridges.EvenYCount.Reached n
      (fun (u : ObeliskV6.Bridges.EvenYCount.Str) => ObeliskV6.Bridges.EvenYCount.ypar u = false) gens v) :
  ObeliskV6.Bridges.EvenYCount.ypar v = false
-/
#guard_msgs in
#check ObeliskV6.Bridges.EvenYCount.reached_even

/--
info: def ObeliskV6.Bridges.EvenYCount.Inside : List Bool → ObeliskV6.Bridges.EvenYCount.Str → Prop :=
fun (x : List Bool) (x_1 : ObeliskV6.Bridges.EvenYCount.Str) =>
  List.brecOn (motive := fun (x : List Bool) => ObeliskV6.Bridges.EvenYCount.Str → Prop) x
    ObeliskV6.Bridges.EvenYCount.Inside._f x_1
-/
#guard_msgs in
#print ObeliskV6.Bridges.EvenYCount.Inside

/--
info: def ObeliskV6.Bridges.EvenYCount.Outside : List Bool → ObeliskV6.Bridges.EvenYCount.Str → Prop :=
fun (x : List Bool) (x_1 : ObeliskV6.Bridges.EvenYCount.Str) =>
  List.brecOn (motive := fun (x : List Bool) => ObeliskV6.Bridges.EvenYCount.Str → Prop) x
    ObeliskV6.Bridges.EvenYCount.Outside._f x_1
-/
#guard_msgs in
#print ObeliskV6.Bridges.EvenYCount.Outside

/--
info: 'ObeliskV6.Bridges.EvenYCount.inside_sympl' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.EvenYCount.inside_sympl

/--
info: ObeliskV6.Bridges.EvenYCount.inside_sympl (c : List Bool) (v g : ObeliskV6.Bridges.EvenYCount.Str) :
  c.length = List.length g →
    ObeliskV6.Bridges.EvenYCount.Inside c g →
      ObeliskV6.Bridges.EvenYCount.symplOn c v g = ObeliskV6.Bridges.EvenYCount.sympl v g ∧
        ObeliskV6.Bridges.EvenYCount.yparOn c g = ObeliskV6.Bridges.EvenYCount.ypar g
-/
#guard_msgs in
#check ObeliskV6.Bridges.EvenYCount.inside_sympl

/--
info: 'ObeliskV6.Bridges.EvenYCount.outside_sympl' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.EvenYCount.outside_sympl

/--
info: ObeliskV6.Bridges.EvenYCount.outside_sympl (c : List Bool) (v g : ObeliskV6.Bridges.EvenYCount.Str) :
  ObeliskV6.Bridges.EvenYCount.Outside c g →
    ObeliskV6.Bridges.EvenYCount.symplOn c v g = false ∧ ObeliskV6.Bridges.EvenYCount.yparOn c g = false
-/
#guard_msgs in
#check ObeliskV6.Bridges.EvenYCount.outside_sympl

/--
info: 'ObeliskV6.Bridges.EvenYCount.reached_even_on' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.EvenYCount.reached_even_on

/--
info: ObeliskV6.Bridges.EvenYCount.reached_even_on {n : Nat} {gens : List ObeliskV6.Bridges.EvenYCount.Str}
  (comps : List (List Bool)) (hc : ∀ (c : List Bool), c ∈ comps → c.length = n)
  (hg : ∀ (g : ObeliskV6.Bridges.EvenYCount.Str), g ∈ gens → List.length g = n)
  (hodd : ∀ (g : ObeliskV6.Bridges.EvenYCount.Str), g ∈ gens → ObeliskV6.Bridges.EvenYCount.ypar g = true)
  (hio :
    ∀ (g : ObeliskV6.Bridges.EvenYCount.Str),
      g ∈ gens →
        ∀ (c : List Bool),
          c ∈ comps → ObeliskV6.Bridges.EvenYCount.Inside c g ∨ ObeliskV6.Bridges.EvenYCount.Outside c g)
  {v : ObeliskV6.Bridges.EvenYCount.Str}
  (h :
    ObeliskV6.Bridges.EvenYCount.Reached n
      (fun (u : ObeliskV6.Bridges.EvenYCount.Str) =>
        ∀ (c : List Bool), c ∈ comps → ObeliskV6.Bridges.EvenYCount.yparOn c u = false)
      gens v)
  (c : List Bool) : c ∈ comps → ObeliskV6.Bridges.EvenYCount.yparOn c v = false
-/
#guard_msgs in
#check ObeliskV6.Bridges.EvenYCount.reached_even_on

/--
info: def ObeliskV6.Bridges.EvenYCount.letters : List (Bool × Bool) :=
[(false, false), (true, false), (false, true), (true, true)]
-/
#guard_msgs in
#print ObeliskV6.Bridges.EvenYCount.letters

/--
info: def ObeliskV6.Bridges.EvenYCount.allStr : Nat → List ObeliskV6.Bridges.EvenYCount.Str :=
fun (x : Nat) => Nat.brecOn x ObeliskV6.Bridges.EvenYCount.allStr._f
-/
#guard_msgs in
#print ObeliskV6.Bridges.EvenYCount.allStr

/--
info: 'ObeliskV6.Bridges.EvenYCount.length_children' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.EvenYCount.length_children

/--
info: ObeliskV6.Bridges.EvenYCount.length_children (l : List ObeliskV6.Bridges.EvenYCount.Str) :
  (List.flatMap
        (fun (v : List (Bool × Bool)) =>
          List.map (fun (x : Bool × Bool) => x :: v) ObeliskV6.Bridges.EvenYCount.letters)
        l).length =
    4 * l.length
-/
#guard_msgs in
#check ObeliskV6.Bridges.EvenYCount.length_children

/--
info: 'ObeliskV6.Bridges.EvenYCount.allStr_length' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.EvenYCount.allStr_length

/--
info: ObeliskV6.Bridges.EvenYCount.allStr_length (n : Nat) : (ObeliskV6.Bridges.EvenYCount.allStr n).length = 4 ^ n
-/
#guard_msgs in
#check ObeliskV6.Bridges.EvenYCount.allStr_length

/--
info: def ObeliskV6.Bridges.EvenYCount.E : List ObeliskV6.Bridges.EvenYCount.Str → Nat :=
fun (l : List ObeliskV6.Bridges.EvenYCount.Str) =>
  List.countP (fun (v : ObeliskV6.Bridges.EvenYCount.Str) => !ObeliskV6.Bridges.EvenYCount.ypar v) l
-/
#guard_msgs in
#print ObeliskV6.Bridges.EvenYCount.E

/--
info: def ObeliskV6.Bridges.EvenYCount.O : List ObeliskV6.Bridges.EvenYCount.Str → Nat :=
fun (l : List ObeliskV6.Bridges.EvenYCount.Str) =>
  List.countP (fun (v : ObeliskV6.Bridges.EvenYCount.Str) => ObeliskV6.Bridges.EvenYCount.ypar v) l
-/
#guard_msgs in
#print ObeliskV6.Bridges.EvenYCount.O

/--
info: 'ObeliskV6.Bridges.EvenYCount.E_add_O' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.EvenYCount.E_add_O

/--
info: ObeliskV6.Bridges.EvenYCount.E_add_O (l : List ObeliskV6.Bridges.EvenYCount.Str) :
  ObeliskV6.Bridges.EvenYCount.E l + ObeliskV6.Bridges.EvenYCount.O l = l.length
-/
#guard_msgs in
#check ObeliskV6.Bridges.EvenYCount.E_add_O

/--
info: 'ObeliskV6.Bridges.EvenYCount.step_counts' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.EvenYCount.step_counts

/--
info: ObeliskV6.Bridges.EvenYCount.step_counts (l : List ObeliskV6.Bridges.EvenYCount.Str) :
  ObeliskV6.Bridges.EvenYCount.E
        (List.flatMap
          (fun (v : List (Bool × Bool)) =>
            List.map (fun (x : Bool × Bool) => x :: v) ObeliskV6.Bridges.EvenYCount.letters)
          l) =
      3 * ObeliskV6.Bridges.EvenYCount.E l + ObeliskV6.Bridges.EvenYCount.O l ∧
    ObeliskV6.Bridges.EvenYCount.O
        (List.flatMap
          (fun (v : List (Bool × Bool)) =>
            List.map (fun (x : Bool × Bool) => x :: v) ObeliskV6.Bridges.EvenYCount.letters)
          l) =
      3 * ObeliskV6.Bridges.EvenYCount.O l + ObeliskV6.Bridges.EvenYCount.E l
-/
#guard_msgs in
#check ObeliskV6.Bridges.EvenYCount.step_counts

/--
info: 'ObeliskV6.Bridges.EvenYCount.E_sub_O' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.EvenYCount.E_sub_O

/--
info: ObeliskV6.Bridges.EvenYCount.E_sub_O (n : Nat) :
  ObeliskV6.Bridges.EvenYCount.E (ObeliskV6.Bridges.EvenYCount.allStr n) =
    ObeliskV6.Bridges.EvenYCount.O (ObeliskV6.Bridges.EvenYCount.allStr n) + 2 ^ n
-/
#guard_msgs in
#check ObeliskV6.Bridges.EvenYCount.E_sub_O

/--
info: 'ObeliskV6.Bridges.EvenYCount.even_count' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.EvenYCount.even_count

/--
info: ObeliskV6.Bridges.EvenYCount.even_count (n : Nat) :
  2 * ObeliskV6.Bridges.EvenYCount.E (ObeliskV6.Bridges.EvenYCount.allStr n) = 4 ^ n + 2 ^ n
-/
#guard_msgs in
#check ObeliskV6.Bridges.EvenYCount.even_count

/--
info: 'ObeliskV6.Bridges.EvenYCount.even_y_count_witness' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Bridges.EvenYCount.even_y_count_witness

/--
info: ObeliskV6.Bridges.EvenYCount.even_y_count_witness :
  2 * ObeliskV6.Bridges.EvenYCount.E (ObeliskV6.Bridges.EvenYCount.allStr 2) = 4 ^ 2 + 2 ^ 2
-/
#guard_msgs in
#check ObeliskV6.Bridges.EvenYCount.even_y_count_witness
