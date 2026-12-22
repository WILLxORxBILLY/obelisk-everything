import ObeliskV6.Analysis.Information.SignCircuitCut

/-! # Guard entries for `ObeliskV6.Analysis.Information.SignCircuitCut`. See `Guardrails.lean` for the rules. -/

set_option pp.funBinderTypes true
set_option pp.coercions.types true

/-! ## ObeliskV6.Analysis.Information.SignCircuitCut — `ObeliskV6/Analysis/Information/SignCircuitCut.lean` -/

/--
info: def ObeliskV6.Analysis.Information.SignCircuitCut.OneLaw.{u_1} : {B : Type u_1} → (B → B) → Prop :=
fun {B : Type u_1} (s : B → B) => ∀ (x y : B), s x = y ↔ x ≠ y
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.SignCircuitCut.OneLaw

/--
info: 'ObeliskV6.Analysis.Information.SignCircuitCut.oneLaw_not' does not depend on any axioms
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SignCircuitCut.oneLaw_not

/--
info: ObeliskV6.Analysis.Information.SignCircuitCut.oneLaw_not : ObeliskV6.Analysis.Information.SignCircuitCut.OneLaw not
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SignCircuitCut.oneLaw_not

/--
info: 'ObeliskV6.Analysis.Information.SignCircuitCut.oneLaw_moves' does not depend on any axioms
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SignCircuitCut.oneLaw_moves

/--
info: ObeliskV6.Analysis.Information.SignCircuitCut.oneLaw_moves.{u_1} {B : Type u_1} {s : B → B}
  (h : ObeliskV6.Analysis.Information.SignCircuitCut.OneLaw s) (x : B) : s x ≠ x
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SignCircuitCut.oneLaw_moves

/--
info: 'ObeliskV6.Analysis.Information.SignCircuitCut.oneLaw_exhaust' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SignCircuitCut.oneLaw_exhaust

/--
info: ObeliskV6.Analysis.Information.SignCircuitCut.oneLaw_exhaust.{u_1} {B : Type u_1} {s : B → B}
  (h : ObeliskV6.Analysis.Information.SignCircuitCut.OneLaw s) (a x : B) : x = a ∨ x = s a
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SignCircuitCut.oneLaw_exhaust

/--
info: 'ObeliskV6.Analysis.Information.SignCircuitCut.oneLaw_involutive' does not depend on any axioms
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SignCircuitCut.oneLaw_involutive

/--
info: ObeliskV6.Analysis.Information.SignCircuitCut.oneLaw_involutive.{u_1} {B : Type u_1} {s : B → B}
  (h : ObeliskV6.Analysis.Information.SignCircuitCut.OneLaw s) (x : B) : s (s x) = x
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SignCircuitCut.oneLaw_involutive

/--
info: 'ObeliskV6.Analysis.Information.SignCircuitCut.oneLaw_unique' depends on axioms: [Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SignCircuitCut.oneLaw_unique

/--
info: ObeliskV6.Analysis.Information.SignCircuitCut.oneLaw_unique.{u_1} {B : Type u_1} {s t : B → B}
  (hs : ObeliskV6.Analysis.Information.SignCircuitCut.OneLaw s)
  (ht : ObeliskV6.Analysis.Information.SignCircuitCut.OneLaw t) : s = t
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SignCircuitCut.oneLaw_unique

/--
info: 'ObeliskV6.Analysis.Information.SignCircuitCut.distinctions_crossing_sign' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SignCircuitCut.distinctions_crossing_sign

/--
info: ObeliskV6.Analysis.Information.SignCircuitCut.distinctions_crossing_sign (p : Obelisk.ExteriorField.Port ℤ) :
  Obelisk.Distinctions.exchIs (Obelisk.Distinctions.exchBoth p) =
    Obelisk.Distinctions.opp (Obelisk.Distinctions.exchBoth (Obelisk.Distinctions.exchIs p))
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SignCircuitCut.distinctions_crossing_sign

/--
info: def ObeliskV6.Analysis.Information.SignCircuitCut.otherOp : Bool → Bool → Bool :=
fun (a b : Bool) => a ^^ b
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.SignCircuitCut.otherOp

/--
info: def ObeliskV6.Analysis.Information.SignCircuitCut.changeOp : Bool → Bool → Bool :=
fun (a b : Bool) => a && b
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.SignCircuitCut.changeOp

/--
info: def ObeliskV6.Analysis.Information.SignCircuitCut.exchGated : Bool → Bool × Bool → Bool × Bool :=
fun (b : Bool) (p : Bool × Bool) => (p.1 ^^ b, p.2)
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.SignCircuitCut.exchGated

/--
info: def ObeliskV6.Analysis.Information.SignCircuitCut.markSlot : Bool → Bool × Bool → Bool × Bool :=
fun (a : Bool) (p : Bool × Bool) => (p.1, if (a && p.1) = true then !p.2 else p.2)
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.SignCircuitCut.markSlot

/--
info: 'ObeliskV6.Analysis.Information.SignCircuitCut.exchGated_involutive' does not depend on any axioms
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SignCircuitCut.exchGated_involutive

/--
info: ObeliskV6.Analysis.Information.SignCircuitCut.exchGated_involutive (b : Bool) (p : Bool × Bool) :
  ObeliskV6.Analysis.Information.SignCircuitCut.exchGated b
      (ObeliskV6.Analysis.Information.SignCircuitCut.exchGated b p) =
    p
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SignCircuitCut.exchGated_involutive

/--
info: 'ObeliskV6.Analysis.Information.SignCircuitCut.markSlot_involutive' does not depend on any axioms
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SignCircuitCut.markSlot_involutive

/--
info: ObeliskV6.Analysis.Information.SignCircuitCut.markSlot_involutive (a : Bool) (p : Bool × Bool) :
  ObeliskV6.Analysis.Information.SignCircuitCut.markSlot a
      (ObeliskV6.Analysis.Information.SignCircuitCut.markSlot a p) =
    p
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SignCircuitCut.markSlot_involutive

/--
info: 'ObeliskV6.Analysis.Information.SignCircuitCut.commutator_toggles_change' does not depend on any axioms
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SignCircuitCut.commutator_toggles_change

/--
info: ObeliskV6.Analysis.Information.SignCircuitCut.commutator_toggles_change (a b x y : Bool) :
  ObeliskV6.Analysis.Information.SignCircuitCut.markSlot a
      (ObeliskV6.Analysis.Information.SignCircuitCut.exchGated b
        (ObeliskV6.Analysis.Information.SignCircuitCut.markSlot a
          (ObeliskV6.Analysis.Information.SignCircuitCut.exchGated b (x, y)))) =
    (x,
      ObeliskV6.Analysis.Information.SignCircuitCut.otherOp y
        (ObeliskV6.Analysis.Information.SignCircuitCut.changeOp a b))
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SignCircuitCut.commutator_toggles_change

/--
info: inductive ObeliskV6.Analysis.Information.SignCircuitCut.Gate : ℕ → Type
number of parameters: 1
constructors:
ObeliskV6.Analysis.Information.SignCircuitCut.Gate.const : {m : ℕ} →
  Bool → ObeliskV6.Analysis.Information.SignCircuitCut.Gate m
ObeliskV6.Analysis.Information.SignCircuitCut.Gate.other : {m : ℕ} →
  Fin m → Fin m → ObeliskV6.Analysis.Information.SignCircuitCut.Gate m
ObeliskV6.Analysis.Information.SignCircuitCut.Gate.change : {m : ℕ} →
  Fin m → Fin m → ObeliskV6.Analysis.Information.SignCircuitCut.Gate m
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.SignCircuitCut.Gate

/--
info: def ObeliskV6.Analysis.Information.SignCircuitCut.evalGate : {m : ℕ} →
  (Fin m → Bool) → ObeliskV6.Analysis.Information.SignCircuitCut.Gate m → Bool :=
fun {m : ℕ} (w : Fin m → Bool) (x : ObeliskV6.Analysis.Information.SignCircuitCut.Gate m) =>
  match x with
  | ObeliskV6.Analysis.Information.SignCircuitCut.Gate.const b => b
  | ObeliskV6.Analysis.Information.SignCircuitCut.Gate.other u v =>
    ObeliskV6.Analysis.Information.SignCircuitCut.otherOp (w u) (w v)
  | ObeliskV6.Analysis.Information.SignCircuitCut.Gate.change u v =>
    ObeliskV6.Analysis.Information.SignCircuitCut.changeOp (w u) (w v)
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.SignCircuitCut.evalGate

/--
info: inductive ObeliskV6.Analysis.Information.SignCircuitCut.Prog : ℕ → ℕ → Type
number of parameters: 0
constructors:
ObeliskV6.Analysis.Information.SignCircuitCut.Prog.nil : (m : ℕ) →
  ObeliskV6.Analysis.Information.SignCircuitCut.Prog m m
ObeliskV6.Analysis.Information.SignCircuitCut.Prog.cons : {m M : ℕ} →
  ObeliskV6.Analysis.Information.SignCircuitCut.Gate m →
    ObeliskV6.Analysis.Information.SignCircuitCut.Prog (m + 1) M →
      ObeliskV6.Analysis.Information.SignCircuitCut.Prog m M
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.SignCircuitCut.Prog

/--
info: def ObeliskV6.Analysis.Information.SignCircuitCut.snocWire : {m : ℕ} → (Fin m → Bool) → Bool → Fin (m + 1) → Bool :=
fun {m : ℕ} (w : Fin m → Bool) (val : Bool) (i : Fin (m + 1)) => if h : (↑i : ℕ) < m then w ⟨(↑i : ℕ), h⟩ else val
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.SignCircuitCut.snocWire

/--
info: 'ObeliskV6.Analysis.Information.SignCircuitCut.snocWire_castSucc' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SignCircuitCut.snocWire_castSucc

/--
info: ObeliskV6.Analysis.Information.SignCircuitCut.snocWire_castSucc {m : ℕ} (w : Fin m → Bool) (val : Bool) (i : Fin m) :
  ObeliskV6.Analysis.Information.SignCircuitCut.snocWire w val i.castSucc = w i
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SignCircuitCut.snocWire_castSucc

/--
info: 'ObeliskV6.Analysis.Information.SignCircuitCut.snocWire_last' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SignCircuitCut.snocWire_last

/--
info: ObeliskV6.Analysis.Information.SignCircuitCut.snocWire_last {m : ℕ} (w : Fin m → Bool) (val : Bool) :
  ObeliskV6.Analysis.Information.SignCircuitCut.snocWire w val (Fin.last m) = val
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SignCircuitCut.snocWire_last

/--
info: def ObeliskV6.Analysis.Information.SignCircuitCut.evalProg : {m M : ℕ} →
  ObeliskV6.Analysis.Information.SignCircuitCut.Prog m M → (Fin m → Bool) → Fin M → Bool :=
fun (x x_1 : ℕ) (x_2 : ObeliskV6.Analysis.Information.SignCircuitCut.Prog x x_1) (x_3 : Fin x → Bool) =>
  ObeliskV6.Analysis.Information.SignCircuitCut.Prog.brecOn (motive :=
    fun (x x_4 : ℕ) (x_5 : ObeliskV6.Analysis.Information.SignCircuitCut.Prog x x_4) => (Fin x → Bool) → Fin x_4 → Bool)
    x_2 ObeliskV6.Analysis.Information.SignCircuitCut.evalProg._f x_3
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.SignCircuitCut.evalProg

/--
info: def ObeliskV6.Analysis.Information.SignCircuitCut.Prog.trans : {a b c : ℕ} →
  ObeliskV6.Analysis.Information.SignCircuitCut.Prog a b →
    ObeliskV6.Analysis.Information.SignCircuitCut.Prog b c → ObeliskV6.Analysis.Information.SignCircuitCut.Prog a c :=
fun (x x_1 x_2 : ℕ) (x_3 : ObeliskV6.Analysis.Information.SignCircuitCut.Prog x x_1)
    (x_4 : ObeliskV6.Analysis.Information.SignCircuitCut.Prog x_1 x_2) =>
  ObeliskV6.Analysis.Information.SignCircuitCut.Prog.brecOn (motive :=
    fun (x x_5 : ℕ) (x_6 : ObeliskV6.Analysis.Information.SignCircuitCut.Prog x x_5) =>
    (x_7 : ℕ) →
      ObeliskV6.Analysis.Information.SignCircuitCut.Prog x_5 x_7 →
        ObeliskV6.Analysis.Information.SignCircuitCut.Prog x x_7)
    x_3 ObeliskV6.Analysis.Information.SignCircuitCut.Prog.trans._f x_2 x_4
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.SignCircuitCut.Prog.trans

/--
info: 'ObeliskV6.Analysis.Information.SignCircuitCut.evalProg_trans' does not depend on any axioms
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SignCircuitCut.evalProg_trans

/--
info: ObeliskV6.Analysis.Information.SignCircuitCut.evalProg_trans {a b c : ℕ}
  (P : ObeliskV6.Analysis.Information.SignCircuitCut.Prog a b)
  (Q : ObeliskV6.Analysis.Information.SignCircuitCut.Prog b c) (w : Fin a → Bool) :
  ObeliskV6.Analysis.Information.SignCircuitCut.evalProg (P.trans Q) w =
    ObeliskV6.Analysis.Information.SignCircuitCut.evalProg Q
      (ObeliskV6.Analysis.Information.SignCircuitCut.evalProg P w)
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SignCircuitCut.evalProg_trans

/--
info: 'ObeliskV6.Analysis.Information.SignCircuitCut.Prog.le' does not depend on any axioms
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SignCircuitCut.Prog.le

/--
info: ObeliskV6.Analysis.Information.SignCircuitCut.Prog.le {m M : ℕ} :
  ∀ (a : ObeliskV6.Analysis.Information.SignCircuitCut.Prog m M), m ≤ M
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SignCircuitCut.Prog.le

/--
info: 'ObeliskV6.Analysis.Information.SignCircuitCut.evalProg_prefix' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SignCircuitCut.evalProg_prefix

/--
info: ObeliskV6.Analysis.Information.SignCircuitCut.evalProg_prefix {m M : ℕ}
  (P : ObeliskV6.Analysis.Information.SignCircuitCut.Prog m M) (w : Fin m → Bool) (i : Fin m) :
  ObeliskV6.Analysis.Information.SignCircuitCut.evalProg P w ⟨(↑i : ℕ), ⋯⟩ = w i
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SignCircuitCut.evalProg_prefix

/--
info: def ObeliskV6.Analysis.Information.SignCircuitCut.Prog.gateCount : {m M : ℕ} →
  ObeliskV6.Analysis.Information.SignCircuitCut.Prog m M → ℕ :=
fun (x x_1 : ℕ) (x_2 : ObeliskV6.Analysis.Information.SignCircuitCut.Prog x x_1) =>
  ObeliskV6.Analysis.Information.SignCircuitCut.Prog.brecOn x_2
    ObeliskV6.Analysis.Information.SignCircuitCut.Prog.gateCount._f
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.SignCircuitCut.Prog.gateCount

/--
info: def ObeliskV6.Analysis.Information.SignCircuitCut.Prog.changeCount : {m M : ℕ} →
  ObeliskV6.Analysis.Information.SignCircuitCut.Prog m M → ℕ :=
fun (x x_1 : ℕ) (x_2 : ObeliskV6.Analysis.Information.SignCircuitCut.Prog x x_1) =>
  ObeliskV6.Analysis.Information.SignCircuitCut.Prog.brecOn x_2
    ObeliskV6.Analysis.Information.SignCircuitCut.Prog.changeCount._f
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.SignCircuitCut.Prog.changeCount

/--
info: 'ObeliskV6.Analysis.Information.SignCircuitCut.Prog.gateCount_trans' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SignCircuitCut.Prog.gateCount_trans

/--
info: ObeliskV6.Analysis.Information.SignCircuitCut.Prog.gateCount_trans {a b c : ℕ}
  (P : ObeliskV6.Analysis.Information.SignCircuitCut.Prog a b)
  (Q : ObeliskV6.Analysis.Information.SignCircuitCut.Prog b c) : (P.trans Q).gateCount = P.gateCount + Q.gateCount
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SignCircuitCut.Prog.gateCount_trans

/--
info: 'ObeliskV6.Analysis.Information.SignCircuitCut.Prog.changeCount_trans' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SignCircuitCut.Prog.changeCount_trans

/--
info: ObeliskV6.Analysis.Information.SignCircuitCut.Prog.changeCount_trans {a b c : ℕ}
  (P : ObeliskV6.Analysis.Information.SignCircuitCut.Prog a b)
  (Q : ObeliskV6.Analysis.Information.SignCircuitCut.Prog b c) : (P.trans Q).changeCount = P.changeCount + Q.changeCount
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SignCircuitCut.Prog.changeCount_trans

/--
info: def ObeliskV6.Analysis.Information.SignCircuitCut.Gate.uses : {m : ℕ} →
  Fin m → ObeliskV6.Analysis.Information.SignCircuitCut.Gate m → ℕ :=
fun {m : ℕ} (i : Fin m) (x : ObeliskV6.Analysis.Information.SignCircuitCut.Gate m) =>
  match x with
  | ObeliskV6.Analysis.Information.SignCircuitCut.Gate.const a => 0
  | ObeliskV6.Analysis.Information.SignCircuitCut.Gate.other u v => (if u = i then 1 else 0) + if v = i then 1 else 0
  | ObeliskV6.Analysis.Information.SignCircuitCut.Gate.change u v => (if u = i then 1 else 0) + if v = i then 1 else 0
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.SignCircuitCut.Gate.uses

/--
info: def ObeliskV6.Analysis.Information.SignCircuitCut.Prog.wireUses : {m M : ℕ} →
  ObeliskV6.Analysis.Information.SignCircuitCut.Prog m M → Fin m → ℕ :=
fun (x x_1 : ℕ) (x_2 : ObeliskV6.Analysis.Information.SignCircuitCut.Prog x x_1) (x_3 : Fin x) =>
  ObeliskV6.Analysis.Information.SignCircuitCut.Prog.brecOn (motive :=
    fun (x x_4 : ℕ) (x_5 : ObeliskV6.Analysis.Information.SignCircuitCut.Prog x x_4) => Fin x → ℕ) x_2
    ObeliskV6.Analysis.Information.SignCircuitCut.Prog.wireUses._f x_3
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.SignCircuitCut.Prog.wireUses

/--
info: def ObeliskV6.Analysis.Information.SignCircuitCut.Prog.copyCount : {m M : ℕ} →
  ObeliskV6.Analysis.Information.SignCircuitCut.Prog m M → ℕ :=
fun (x x_1 : ℕ) (x_2 : ObeliskV6.Analysis.Information.SignCircuitCut.Prog x x_1) =>
  ObeliskV6.Analysis.Information.SignCircuitCut.Prog.brecOn x_2
    ObeliskV6.Analysis.Information.SignCircuitCut.Prog.copyCount._f
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.SignCircuitCut.Prog.copyCount

/--
info: structure ObeliskV6.Analysis.Information.SignCircuitCut.Decider (n : ℕ) : Type
number of parameters: 1
fields:
  ObeliskV6.Analysis.Information.SignCircuitCut.Decider.totalWires : ℕ
  ObeliskV6.Analysis.Information.SignCircuitCut.Decider.prog : ObeliskV6.Analysis.Information.SignCircuitCut.Prog n
      self.totalWires
  ObeliskV6.Analysis.Information.SignCircuitCut.Decider.out : Bool ⊕ Fin self.totalWires
constructor:
  ObeliskV6.Analysis.Information.SignCircuitCut.Decider.mk {n : ℕ} (totalWires : ℕ)
    (prog : ObeliskV6.Analysis.Information.SignCircuitCut.Prog n totalWires) (out : Bool ⊕ Fin totalWires) :
    ObeliskV6.Analysis.Information.SignCircuitCut.Decider n
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.SignCircuitCut.Decider

/--
info: def ObeliskV6.Analysis.Information.SignCircuitCut.Decider.eval : {n : ℕ} →
  ObeliskV6.Analysis.Information.SignCircuitCut.Decider n → (Fin n → Bool) → Bool :=
fun {n : ℕ} (D : ObeliskV6.Analysis.Information.SignCircuitCut.Decider n) (x : Fin n → Bool) =>
  match D.out with
  | Sum.inl b => b
  | Sum.inr idx => ObeliskV6.Analysis.Information.SignCircuitCut.evalProg D.prog x idx
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.SignCircuitCut.Decider.eval

/--
info: def ObeliskV6.Analysis.Information.SignCircuitCut.Decider.gateCount : {n : ℕ} →
  ObeliskV6.Analysis.Information.SignCircuitCut.Decider n → ℕ :=
fun {n : ℕ} (D : ObeliskV6.Analysis.Information.SignCircuitCut.Decider n) => D.prog.gateCount
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.SignCircuitCut.Decider.gateCount

/--
info: def ObeliskV6.Analysis.Information.SignCircuitCut.Decider.changeCount : {n : ℕ} →
  ObeliskV6.Analysis.Information.SignCircuitCut.Decider n → ℕ :=
fun {n : ℕ} (D : ObeliskV6.Analysis.Information.SignCircuitCut.Decider n) => D.prog.changeCount
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.SignCircuitCut.Decider.changeCount

/--
info: def ObeliskV6.Analysis.Information.SignCircuitCut.Gate.map : {m m' : ℕ} →
  (Fin m → Fin m') →
    ObeliskV6.Analysis.Information.SignCircuitCut.Gate m → ObeliskV6.Analysis.Information.SignCircuitCut.Gate m' :=
fun {m m' : ℕ} (f : Fin m → Fin m') (x : ObeliskV6.Analysis.Information.SignCircuitCut.Gate m) =>
  match x with
  | ObeliskV6.Analysis.Information.SignCircuitCut.Gate.const b =>
    ObeliskV6.Analysis.Information.SignCircuitCut.Gate.const b
  | ObeliskV6.Analysis.Information.SignCircuitCut.Gate.other u v =>
    ObeliskV6.Analysis.Information.SignCircuitCut.Gate.other (f u) (f v)
  | ObeliskV6.Analysis.Information.SignCircuitCut.Gate.change u v =>
    ObeliskV6.Analysis.Information.SignCircuitCut.Gate.change (f u) (f v)
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.SignCircuitCut.Gate.map

/--
info: 'ObeliskV6.Analysis.Information.SignCircuitCut.evalGate_map' does not depend on any axioms
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SignCircuitCut.evalGate_map

/--
info: ObeliskV6.Analysis.Information.SignCircuitCut.evalGate_map {m m' : ℕ} (f : Fin m → Fin m') (w : Fin m' → Bool)
  (g : ObeliskV6.Analysis.Information.SignCircuitCut.Gate m) :
  ObeliskV6.Analysis.Information.SignCircuitCut.evalGate w
      (ObeliskV6.Analysis.Information.SignCircuitCut.Gate.map f g) =
    ObeliskV6.Analysis.Information.SignCircuitCut.evalGate (w ∘ f) g
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SignCircuitCut.evalGate_map

/--
info: def ObeliskV6.Analysis.Information.SignCircuitCut.liftFinMap : {m m' : ℕ} →
  (Fin m → Fin m') → Fin (m + 1) → Fin (m' + 1) :=
fun {m m' : ℕ} (f : Fin m → Fin m') (i : Fin (m + 1)) =>
  if h : (↑i : ℕ) < m then (f ⟨(↑i : ℕ), h⟩).castSucc else Fin.last m'
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.SignCircuitCut.liftFinMap

/--
info: 'ObeliskV6.Analysis.Information.SignCircuitCut.snocWire_comp_liftFinMap' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SignCircuitCut.snocWire_comp_liftFinMap

/--
info: ObeliskV6.Analysis.Information.SignCircuitCut.snocWire_comp_liftFinMap {m m' : ℕ} (f : Fin m → Fin m')
  (w : Fin m' → Bool) (val : Bool) :
  ObeliskV6.Analysis.Information.SignCircuitCut.snocWire w val ∘
      ObeliskV6.Analysis.Information.SignCircuitCut.liftFinMap f =
    ObeliskV6.Analysis.Information.SignCircuitCut.snocWire (w ∘ f) val
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SignCircuitCut.snocWire_comp_liftFinMap

/--
info: def ObeliskV6.Analysis.Information.SignCircuitCut.Prog.embed : {m M : ℕ} →
  (P : ObeliskV6.Analysis.Information.SignCircuitCut.Prog m M) →
    {L : ℕ} →
      (f : Fin m → Fin L) →
        { R : (L' : ℕ) × ObeliskV6.Analysis.Information.SignCircuitCut.Prog L L' × (Fin M → Fin L') //
          R.snd.1.gateCount = P.gateCount ∧
            ∀ (w : Fin L → Bool) (j : Fin M),
              ObeliskV6.Analysis.Information.SignCircuitCut.evalProg R.snd.1 w (R.snd.2 j) =
                ObeliskV6.Analysis.Information.SignCircuitCut.evalProg P (w ∘ f) j } :=
fun (x x_1 : ℕ) (x_2 : ObeliskV6.Analysis.Information.SignCircuitCut.Prog x x_1) (x_3 : ℕ) (x_4 : Fin x → Fin x_3) =>
  ObeliskV6.Analysis.Information.SignCircuitCut.Prog.brecOn (motive :=
    fun (x x_5 : ℕ) (x_6 : ObeliskV6.Analysis.Information.SignCircuitCut.Prog x x_5) =>
    (x_7 : ℕ) →
      (x_8 : Fin x → Fin x_7) →
        { R : (L' : ℕ) × ObeliskV6.Analysis.Information.SignCircuitCut.Prog x_7 L' × (Fin x_5 → Fin L') //
          R.snd.1.gateCount = x_6.gateCount ∧
            ∀ (w : Fin x_7 → Bool) (j : Fin x_5),
              ObeliskV6.Analysis.Information.SignCircuitCut.evalProg R.snd.1 w (R.snd.2 j) =
                ObeliskV6.Analysis.Information.SignCircuitCut.evalProg x_6 (w ∘ x_8) j })
    x_2 ObeliskV6.Analysis.Information.SignCircuitCut.Prog.embed._f x_3 x_4
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.SignCircuitCut.Prog.embed

/--
info: def ObeliskV6.Analysis.Information.SignCircuitCut.Decider.toWire : {n : ℕ} →
  (D : ObeliskV6.Analysis.Information.SignCircuitCut.Decider n) →
    { R : (M : ℕ) × ObeliskV6.Analysis.Information.SignCircuitCut.Prog n M × Fin M //
      R.snd.1.gateCount ≤ D.gateCount + 1 ∧
        ∀ (x : Fin n → Bool), ObeliskV6.Analysis.Information.SignCircuitCut.evalProg R.snd.1 x R.snd.2 = D.eval x } :=
fun {n : ℕ} (D : ObeliskV6.Analysis.Information.SignCircuitCut.Decider n) =>
  match h : D.out with
  | Sum.inr idx => ⟨⟨D.totalWires, (D.prog, idx)⟩, ⋯⟩
  | Sum.inl b =>
    ⟨⟨D.totalWires + 1,
        (D.prog.trans
            (ObeliskV6.Analysis.Information.SignCircuitCut.Prog.cons
              (ObeliskV6.Analysis.Information.SignCircuitCut.Gate.const b)
              (ObeliskV6.Analysis.Information.SignCircuitCut.Prog.nil (D.totalWires + 1))),
          Fin.last D.totalWires)⟩,
      ⋯⟩
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.SignCircuitCut.Decider.toWire

/--
info: 'ObeliskV6.Analysis.Information.SignCircuitCut.decider_universal' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SignCircuitCut.decider_universal

/--
info: ObeliskV6.Analysis.Information.SignCircuitCut.decider_universal (n : ℕ) (f : (Fin n → Bool) → Bool) :
  ∃ (D : ObeliskV6.Analysis.Information.SignCircuitCut.Decider n), ∀ (x : Fin n → Bool), D.eval x = f x
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SignCircuitCut.decider_universal

/--
info: def ObeliskV6.Analysis.Information.SignCircuitCut.b2z : Bool → ZMod 2 :=
fun (b : Bool) => if b = true then 1 else 0
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.SignCircuitCut.b2z

/--
info: def ObeliskV6.Analysis.Information.SignCircuitCut.z2b : ZMod 2 → Bool :=
fun (z : ZMod 2) => decide (z = 1)
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.SignCircuitCut.z2b

/--
info: 'ObeliskV6.Analysis.Information.SignCircuitCut.b2z_z2b' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SignCircuitCut.b2z_z2b

/--
info: ObeliskV6.Analysis.Information.SignCircuitCut.b2z_z2b (z : ZMod 2) :
  ObeliskV6.Analysis.Information.SignCircuitCut.b2z (ObeliskV6.Analysis.Information.SignCircuitCut.z2b z) = z
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SignCircuitCut.b2z_z2b

/--
info: 'ObeliskV6.Analysis.Information.SignCircuitCut.z2b_b2z' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SignCircuitCut.z2b_b2z

/--
info: ObeliskV6.Analysis.Information.SignCircuitCut.z2b_b2z (b : Bool) :
  ObeliskV6.Analysis.Information.SignCircuitCut.z2b (ObeliskV6.Analysis.Information.SignCircuitCut.b2z b) = b
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SignCircuitCut.z2b_b2z

/--
info: 'ObeliskV6.Analysis.Information.SignCircuitCut.b2z_other' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SignCircuitCut.b2z_other

/--
info: ObeliskV6.Analysis.Information.SignCircuitCut.b2z_other (a b : Bool) :
  ObeliskV6.Analysis.Information.SignCircuitCut.b2z (ObeliskV6.Analysis.Information.SignCircuitCut.otherOp a b) =
    ObeliskV6.Analysis.Information.SignCircuitCut.b2z a + ObeliskV6.Analysis.Information.SignCircuitCut.b2z b
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SignCircuitCut.b2z_other

/--
info: 'ObeliskV6.Analysis.Information.SignCircuitCut.b2z_change' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SignCircuitCut.b2z_change

/--
info: ObeliskV6.Analysis.Information.SignCircuitCut.b2z_change (a b : Bool) :
  ObeliskV6.Analysis.Information.SignCircuitCut.b2z (ObeliskV6.Analysis.Information.SignCircuitCut.changeOp a b) =
    ObeliskV6.Analysis.Information.SignCircuitCut.b2z a * ObeliskV6.Analysis.Information.SignCircuitCut.b2z b
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SignCircuitCut.b2z_change

/--
info: def ObeliskV6.Analysis.Information.SignCircuitCut.IsAffineOn : {d : ℕ} →
  Submodule (ZMod 2) (Fin d → ZMod 2) → (Fin d → ZMod 2) → ((Fin d → ZMod 2) → ZMod 2) → Prop :=
fun {d : ℕ} (S : Submodule (ZMod 2) (Fin d → ZMod 2)) (coset : Fin d → ZMod 2) (f : (Fin d → ZMod 2) → ZMod 2) =>
  ∃ (c0 : ZMod 2) (lin : (Fin d → ZMod 2) →ₗ[ZMod 2] ZMod 2),
    ∀ u ∈ S, f (coset + u) = c0 + (lin : (Fin d → ZMod 2) → ZMod 2) u
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.SignCircuitCut.IsAffineOn

/--
info: 'ObeliskV6.Analysis.Information.SignCircuitCut.isAffineOn_const' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SignCircuitCut.isAffineOn_const

/--
info: ObeliskV6.Analysis.Information.SignCircuitCut.isAffineOn_const {d : ℕ} (S : Submodule (ZMod 2) (Fin d → ZMod 2))
  (coset : Fin d → ZMod 2) (c : ZMod 2) :
  ObeliskV6.Analysis.Information.SignCircuitCut.IsAffineOn S coset fun (x : Fin d → ZMod 2) => c
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SignCircuitCut.isAffineOn_const

/--
info: 'ObeliskV6.Analysis.Information.SignCircuitCut.isAffineOn_add' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SignCircuitCut.isAffineOn_add

/--
info: ObeliskV6.Analysis.Information.SignCircuitCut.isAffineOn_add {d : ℕ} {S : Submodule (ZMod 2) (Fin d → ZMod 2)}
  {coset : Fin d → ZMod 2} {f g : (Fin d → ZMod 2) → ZMod 2}
  (hf : ObeliskV6.Analysis.Information.SignCircuitCut.IsAffineOn S coset f)
  (hg : ObeliskV6.Analysis.Information.SignCircuitCut.IsAffineOn S coset g) :
  ObeliskV6.Analysis.Information.SignCircuitCut.IsAffineOn S coset fun (x : Fin d → ZMod 2) => f x + g x
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SignCircuitCut.isAffineOn_add

/--
info: 'ObeliskV6.Analysis.Information.SignCircuitCut.isAffineOn_const_mul' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SignCircuitCut.isAffineOn_const_mul

/--
info: ObeliskV6.Analysis.Information.SignCircuitCut.isAffineOn_const_mul {d : ℕ} {S : Submodule (ZMod 2) (Fin d → ZMod 2)}
  {coset : Fin d → ZMod 2} {f : (Fin d → ZMod 2) → ZMod 2} (c : ZMod 2)
  (hf : ObeliskV6.Analysis.Information.SignCircuitCut.IsAffineOn S coset f) :
  ObeliskV6.Analysis.Information.SignCircuitCut.IsAffineOn S coset fun (x : Fin d → ZMod 2) => c * f x
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SignCircuitCut.isAffineOn_const_mul

/--
info: 'ObeliskV6.Analysis.Information.SignCircuitCut.isAffineOn_mono' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SignCircuitCut.isAffineOn_mono

/--
info: ObeliskV6.Analysis.Information.SignCircuitCut.isAffineOn_mono {d : ℕ} {S' S : Submodule (ZMod 2) (Fin d → ZMod 2)}
  (hSub : S' ≤ S) {coset : Fin d → ZMod 2} (v : Fin d → ZMod 2) (hv : v ∈ S) {f : (Fin d → ZMod 2) → ZMod 2}
  (hf : ObeliskV6.Analysis.Information.SignCircuitCut.IsAffineOn S coset f) :
  ObeliskV6.Analysis.Information.SignCircuitCut.IsAffineOn S' (coset + v) f
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SignCircuitCut.isAffineOn_mono

/--
info: 'ObeliskV6.Analysis.Information.SignCircuitCut.sum_affine_eq_zero_of_two_le_finrank' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SignCircuitCut.sum_affine_eq_zero_of_two_le_finrank

/--
info: ObeliskV6.Analysis.Information.SignCircuitCut.sum_affine_eq_zero_of_two_le_finrank {d : ℕ}
  (S : Submodule (ZMod 2) (Fin d → ZMod 2)) (coset : Fin d → ZMod 2) (f : (Fin d → ZMod 2) → ZMod 2)
  (hRank : 2 ≤ Module.finrank (ZMod 2) ↥S) (hf : ObeliskV6.Analysis.Information.SignCircuitCut.IsAffineOn S coset f) :
  ∑ u : ↥S, f (coset + (↑u : Fin d → ZMod 2)) = 0
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SignCircuitCut.sum_affine_eq_zero_of_two_le_finrank

/--
info: 'ObeliskV6.Analysis.Information.SignCircuitCut.sum_prog_eq_zero_of_changeCount_lt' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SignCircuitCut.sum_prog_eq_zero_of_changeCount_lt

/--
info: ObeliskV6.Analysis.Information.SignCircuitCut.sum_prog_eq_zero_of_changeCount_lt {m M : ℕ}
  (P : ObeliskV6.Analysis.Information.SignCircuitCut.Prog m M) {d : ℕ} (S : Submodule (ZMod 2) (Fin d → ZMod 2))
  (coset : Fin d → ZMod 2) (w : (Fin d → ZMod 2) → Fin m → Bool)
  (hAff :
    ∀ (i : Fin m),
      ObeliskV6.Analysis.Information.SignCircuitCut.IsAffineOn S coset fun (z : Fin d → ZMod 2) =>
        ObeliskV6.Analysis.Information.SignCircuitCut.b2z (w z i))
  (hRank : P.changeCount + 2 ≤ Module.finrank (ZMod 2) ↥S) (outIdx : Fin M) :
  ∑ u : ↥S,
      ObeliskV6.Analysis.Information.SignCircuitCut.b2z
        (ObeliskV6.Analysis.Information.SignCircuitCut.evalProg P (w (coset + (↑u : Fin d → ZMod 2))) outIdx) =
    0
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SignCircuitCut.sum_prog_eq_zero_of_changeCount_lt

/--
info: 'ObeliskV6.Analysis.Information.SignCircuitCut.odd_cube_changeCount_ge' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SignCircuitCut.odd_cube_changeCount_ge

/--
info: ObeliskV6.Analysis.Information.SignCircuitCut.odd_cube_changeCount_ge {n d : ℕ} (hd : 1 ≤ d)
  (D : ObeliskV6.Analysis.Information.SignCircuitCut.Decider n) (φ : (Fin d → ZMod 2) → Fin n → Bool)
  (hAff :
    ∀ (i : Fin n),
      ObeliskV6.Analysis.Information.SignCircuitCut.IsAffineOn ⊤ 0 fun (z : Fin d → ZMod 2) =>
        ObeliskV6.Analysis.Information.SignCircuitCut.b2z (φ z i))
  (hOdd : ∑ u : Fin d → ZMod 2, ObeliskV6.Analysis.Information.SignCircuitCut.b2z (D.eval (φ u)) = 1) :
  d - 1 ≤ D.changeCount
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SignCircuitCut.odd_cube_changeCount_ge

/--
info: 'ObeliskV6.Analysis.Information.SignCircuitCut.zero_change_square_sum_zero' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SignCircuitCut.zero_change_square_sum_zero

/--
info: ObeliskV6.Analysis.Information.SignCircuitCut.zero_change_square_sum_zero {n : ℕ}
  (D : ObeliskV6.Analysis.Information.SignCircuitCut.Decider n) (hZero : D.changeCount = 0)
  (φ : (Fin 2 → ZMod 2) → Fin n → Bool)
  (hAff :
    ∀ (i : Fin n),
      ObeliskV6.Analysis.Information.SignCircuitCut.IsAffineOn ⊤ 0 fun (z : Fin 2 → ZMod 2) =>
        ObeliskV6.Analysis.Information.SignCircuitCut.b2z (φ z i)) :
  ∑ u : Fin 2 → ZMod 2, ObeliskV6.Analysis.Information.SignCircuitCut.b2z (D.eval (φ u)) = 0
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SignCircuitCut.zero_change_square_sum_zero

/--
info: def ObeliskV6.Analysis.Information.SignCircuitCut.conjAll : (d : ℕ) → (Fin d → Bool) → Bool :=
fun (d : ℕ) (x : Fin d → Bool) => decide (∀ (i : Fin d), x i = true)
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.SignCircuitCut.conjAll

/--
info: 'ObeliskV6.Analysis.Information.SignCircuitCut.conjAll_changeCount_ge' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SignCircuitCut.conjAll_changeCount_ge

/--
info: ObeliskV6.Analysis.Information.SignCircuitCut.conjAll_changeCount_ge {d : ℕ} (hd : 1 ≤ d)
  (D : ObeliskV6.Analysis.Information.SignCircuitCut.Decider d)
  (hComputes : ∀ (x : Fin d → Bool), D.eval x = ObeliskV6.Analysis.Information.SignCircuitCut.conjAll d x) :
  d - 1 ≤ D.changeCount
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SignCircuitCut.conjAll_changeCount_ge

/--
info: 'ObeliskV6.Analysis.Information.SignCircuitCut.blockSwitch_changeCount_ge' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SignCircuitCut.blockSwitch_changeCount_ge

/--
info: ObeliskV6.Analysis.Information.SignCircuitCut.blockSwitch_changeCount_ge {K m d₀ : ℕ} (hKd : 1 ≤ K * d₀)
  (B : (Fin m → Bool) → Bool) (φ₀ : (Fin d₀ → ZMod 2) → Fin m → Bool)
  (hAff₀ :
    ∀ (j : Fin m),
      ObeliskV6.Analysis.Information.SignCircuitCut.IsAffineOn ⊤ 0 fun (z : Fin d₀ → ZMod 2) =>
        ObeliskV6.Analysis.Information.SignCircuitCut.b2z (φ₀ z j))
  (hOdd₀ : ∑ z : Fin d₀ → ZMod 2, ObeliskV6.Analysis.Information.SignCircuitCut.b2z (B (φ₀ z)) = 1)
  (D : ObeliskV6.Analysis.Information.SignCircuitCut.Decider (K * m))
  (hSwitch :
    ∀ (x : Fin (K * m) → Bool),
      D.eval x = decide (∀ (t : Fin K), (B fun (j : Fin m) => x ⟨(↑t : ℕ) * m + (↑j : ℕ), ⋯⟩) = true)) :
  K * d₀ - 1 ≤ D.changeCount
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SignCircuitCut.blockSwitch_changeCount_ge

/--
info: 'ObeliskV6.Analysis.Information.SignCircuitCut.cut_wires_card_le' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SignCircuitCut.cut_wires_card_le

/--
info: ObeliskV6.Analysis.Information.SignCircuitCut.cut_wires_card_le.{u_1} {nL b : ℕ} {R : Type u_1}
  (f : (Fin nL → Bool) → R → Bool) (cutWires : (Fin nL → Bool) → Fin b → Bool) (combine : (Fin b → Bool) → R → Bool)
  (hFactor : ∀ (xL : Fin nL → Bool) (xR : R), f xL xR = combine (cutWires xL) xR) (A : Finset (Fin nL → Bool))
  (hSep : ∀ x ∈ A, ∀ y ∈ A, x ≠ y → ∃ (xR : R), f x xR ≠ f y xR) : A.card ≤ 2 ^ b
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SignCircuitCut.cut_wires_card_le

/--
info: 'ObeliskV6.Analysis.Information.SignCircuitCut.matching_cut_wires_ge' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SignCircuitCut.matching_cut_wires_ge

/--
info: ObeliskV6.Analysis.Information.SignCircuitCut.matching_cut_wires_ge {r b : ℕ} (cutWires : (Fin r → Bool) → Fin b → Bool)
  (combine : (Fin b → Bool) → Fin r → Bool)
  (hRead : ∀ (xL : Fin r → Bool) (i : Fin r), combine (cutWires xL) i = xL i) :
  r ≤ b ∧
    (↑(ObeliskV6.Analysis.Information.CutBits.sideA r).card : ℤ) -
        (↑(Module.finrank (ZMod 2)
              ↥(ObeliskV6.Analysis.Information.CutBits.pairs r ⊓
                  ObeliskV6.Analysis.Information.AreaLawN.U (r + r) (ObeliskV6.Analysis.Information.CutBits.sideA r))) :
          ℤ) =
      (↑r : ℤ)
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SignCircuitCut.matching_cut_wires_ge

/--
info: @[reducible] def ObeliskV6.Analysis.Information.SignCircuitCut.CodedInput : Type :=
(N : ℕ) × (Fin N → Bool)
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.SignCircuitCut.CodedInput

/--
info: def ObeliskV6.Analysis.Information.SignCircuitCut.PolySignClass : Set
  (ObeliskV6.Analysis.Information.SignCircuitCut.CodedInput → Bool) :=
{q : ObeliskV6.Analysis.Information.SignCircuitCut.CodedInput → Bool |
  ∃ (k : ℕ) (C₀ : ℕ),
    ∀ (N : ℕ),
      ∃ (D : ObeliskV6.Analysis.Information.SignCircuitCut.Decider N),
        D.gateCount ≤ C₀ * (N + 1) ^ k ∧ ∀ (x : Fin N → Bool), D.eval x = q ⟨N, x⟩}
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.SignCircuitCut.PolySignClass

/--
info: 'ObeliskV6.Analysis.Information.SignCircuitCut.polySignClass_const' depends on axioms: [propext]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SignCircuitCut.polySignClass_const

/--
info: ObeliskV6.Analysis.Information.SignCircuitCut.polySignClass_const (b : Bool) :
  (fun (x : ObeliskV6.Analysis.Information.SignCircuitCut.CodedInput) => b) ∈
    ObeliskV6.Analysis.Information.SignCircuitCut.PolySignClass
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SignCircuitCut.polySignClass_const

/--
info: 'ObeliskV6.Analysis.Information.SignCircuitCut.polySignClass_other' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SignCircuitCut.polySignClass_other

/--
info: ObeliskV6.Analysis.Information.SignCircuitCut.polySignClass_other
  {p q : ObeliskV6.Analysis.Information.SignCircuitCut.CodedInput → Bool}
  (hp : p ∈ ObeliskV6.Analysis.Information.SignCircuitCut.PolySignClass)
  (hq : q ∈ ObeliskV6.Analysis.Information.SignCircuitCut.PolySignClass) :
  (fun (z : ObeliskV6.Analysis.Information.SignCircuitCut.CodedInput) =>
      ObeliskV6.Analysis.Information.SignCircuitCut.otherOp (p z) (q z)) ∈
    ObeliskV6.Analysis.Information.SignCircuitCut.PolySignClass
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SignCircuitCut.polySignClass_other

/--
info: 'ObeliskV6.Analysis.Information.SignCircuitCut.polySignClass_change' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SignCircuitCut.polySignClass_change

/--
info: ObeliskV6.Analysis.Information.SignCircuitCut.polySignClass_change
  {p q : ObeliskV6.Analysis.Information.SignCircuitCut.CodedInput → Bool}
  (hp : p ∈ ObeliskV6.Analysis.Information.SignCircuitCut.PolySignClass)
  (hq : q ∈ ObeliskV6.Analysis.Information.SignCircuitCut.PolySignClass) :
  (fun (z : ObeliskV6.Analysis.Information.SignCircuitCut.CodedInput) =>
      ObeliskV6.Analysis.Information.SignCircuitCut.changeOp (p z) (q z)) ∈
    ObeliskV6.Analysis.Information.SignCircuitCut.PolySignClass
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SignCircuitCut.polySignClass_change

/--
info: def ObeliskV6.Analysis.Information.SignCircuitCut.EventualAgree : (ObeliskV6.Analysis.Information.SignCircuitCut.CodedInput →
    Bool) →
  (ℕ →
      ObeliskV6.Analysis.Information.SignCircuitCut.CodedInput ×
        ObeliskV6.Analysis.Information.SignCircuitCut.CodedInput) →
    Prop :=
fun (q : ObeliskV6.Analysis.Information.SignCircuitCut.CodedInput → Bool)
    (d :
      ℕ →
        ObeliskV6.Analysis.Information.SignCircuitCut.CodedInput ×
          ObeliskV6.Analysis.Information.SignCircuitCut.CodedInput) =>
  ∃ (M : ℕ), ∀ m ≥ M, q (d m).1 = q (d m).2
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.SignCircuitCut.EventualAgree

/--
info: def ObeliskV6.Analysis.Information.SignCircuitCut.PanelDetermines : List
    (ObeliskV6.Analysis.Information.SignCircuitCut.CodedInput → Bool) →
  (ObeliskV6.Analysis.Information.SignCircuitCut.CodedInput → Bool) → Prop :=
fun (L : List (ObeliskV6.Analysis.Information.SignCircuitCut.CodedInput → Bool))
    (b : ObeliskV6.Analysis.Information.SignCircuitCut.CodedInput → Bool) =>
  ∀ (x y : ObeliskV6.Analysis.Information.SignCircuitCut.CodedInput), (∀ q ∈ L, q x = q y) → b x = b y
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.SignCircuitCut.PanelDetermines

/--
info: 'ObeliskV6.Analysis.Information.SignCircuitCut.mem_polySignClass_of_panelDetermines' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SignCircuitCut.mem_polySignClass_of_panelDetermines

/--
info: ObeliskV6.Analysis.Information.SignCircuitCut.mem_polySignClass_of_panelDetermines
  (L : List (ObeliskV6.Analysis.Information.SignCircuitCut.CodedInput → Bool))
  (_hL : ∀ q ∈ L, q ∈ ObeliskV6.Analysis.Information.SignCircuitCut.PolySignClass)
  (b : ObeliskV6.Analysis.Information.SignCircuitCut.CodedInput → Bool)
  (P : ObeliskV6.Analysis.Information.SignCircuitCut.CodedInput → Prop)
  (_hDet :
    ∀ (x y : ObeliskV6.Analysis.Information.SignCircuitCut.CodedInput), P x → P y → (∀ q ∈ L, q x = q y) → b x = b y) :
  ∃ g ∈ ObeliskV6.Analysis.Information.SignCircuitCut.PolySignClass,
    ∀ (x : ObeliskV6.Analysis.Information.SignCircuitCut.CodedInput), P x → g x = b x
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SignCircuitCut.mem_polySignClass_of_panelDetermines

/--
info: 'ObeliskV6.Analysis.Information.SignCircuitCut.poly_circuit_escape' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SignCircuitCut.poly_circuit_escape

/--
info: ObeliskV6.Analysis.Information.SignCircuitCut.poly_circuit_escape
  (panel : ℕ → List (ObeliskV6.Analysis.Information.SignCircuitCut.CodedInput → Bool))
  (hSub : ∀ (m : ℕ), ∀ q ∈ panel m, q ∈ ObeliskV6.Analysis.Information.SignCircuitCut.PolySignClass)
  (hExh : ∀ q ∈ ObeliskV6.Analysis.Information.SignCircuitCut.PolySignClass, ∃ (M : ℕ), ∀ m ≥ M, q ∈ panel m)
  (b : ObeliskV6.Analysis.Information.SignCircuitCut.CodedInput → Bool) :
  (b ∉ ObeliskV6.Analysis.Information.SignCircuitCut.PolySignClass ↔
      ∃ (d :
        ℕ →
          ObeliskV6.Analysis.Information.SignCircuitCut.CodedInput ×
            ObeliskV6.Analysis.Information.SignCircuitCut.CodedInput),
        (∀ q ∈ ObeliskV6.Analysis.Information.SignCircuitCut.PolySignClass,
            ObeliskV6.Analysis.Information.SignCircuitCut.EventualAgree q d) ∧
          ∀ (m : ℕ), b (d m).1 ≠ b (d m).2) ∧
    ObeliskV6.Analysis.Information.Shannon.ent ![1 / 2, 1 / 2] = Real.log 2
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SignCircuitCut.poly_circuit_escape

/--
info: 'ObeliskV6.Analysis.Information.SignCircuitCut.abelian_transversal_sum_zero' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SignCircuitCut.abelian_transversal_sum_zero

/--
info: ObeliskV6.Analysis.Information.SignCircuitCut.abelian_transversal_sum_zero.{u_1} {G : Type u_1} [Fintype G]
  [AddCommGroup G] (p q : G ≃ G) (h : ∀ (a : G), a + (p : G → G) a = (q : G → G) a) : ∑ a : G, a = 0
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SignCircuitCut.abelian_transversal_sum_zero

/--
info: @[reducible] def ObeliskV6.Analysis.Information.SignCircuitCut.Label4 : Type :=
Fin 4
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.SignCircuitCut.Label4

/--
info: @[reducible] def ObeliskV6.Analysis.Information.SignCircuitCut.Table4 : Type :=
ObeliskV6.Analysis.Information.SignCircuitCut.Label4 →
  ObeliskV6.Analysis.Information.SignCircuitCut.Label4 → ObeliskV6.Analysis.Information.SignCircuitCut.Label4
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.SignCircuitCut.Table4

/--
info: def ObeliskV6.Analysis.Information.SignCircuitCut.cyclicTable : ObeliskV6.Analysis.Information.SignCircuitCut.Table4 :=
fun (x1 x2 : ObeliskV6.Analysis.Information.SignCircuitCut.Label4) => x1 + x2
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.SignCircuitCut.cyclicTable

/--
info: def ObeliskV6.Analysis.Information.SignCircuitCut.kleinTable : ObeliskV6.Analysis.Information.SignCircuitCut.Table4 :=
fun (a b : ObeliskV6.Analysis.Information.SignCircuitCut.Label4) => ⟨((↑a : ℕ) ^^^ (↑b : ℕ)) % 4, ⋯⟩
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.SignCircuitCut.kleinTable

/--
info: def ObeliskV6.Analysis.Information.SignCircuitCut.Distinct4 : ObeliskV6.Analysis.Information.SignCircuitCut.Label4 →
  ObeliskV6.Analysis.Information.SignCircuitCut.Label4 →
    ObeliskV6.Analysis.Information.SignCircuitCut.Label4 →
      ObeliskV6.Analysis.Information.SignCircuitCut.Label4 → Prop :=
fun (a b c d : ObeliskV6.Analysis.Information.SignCircuitCut.Label4) => a ≠ b ∧ a ≠ c ∧ a ≠ d ∧ b ≠ c ∧ b ≠ d ∧ c ≠ d
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.SignCircuitCut.Distinct4

/--
info: def ObeliskV6.Analysis.Information.SignCircuitCut.HasTransversal : ObeliskV6.Analysis.Information.SignCircuitCut.Table4 →
  ObeliskV6.Analysis.Information.SignCircuitCut.Label4 →
    ObeliskV6.Analysis.Information.SignCircuitCut.Label4 →
      ObeliskV6.Analysis.Information.SignCircuitCut.Label4 →
        ObeliskV6.Analysis.Information.SignCircuitCut.Label4 → Prop :=
fun (t : ObeliskV6.Analysis.Information.SignCircuitCut.Table4)
    (a b c d : ObeliskV6.Analysis.Information.SignCircuitCut.Label4) =>
  ObeliskV6.Analysis.Information.SignCircuitCut.Distinct4 a b c d ∧
    ObeliskV6.Analysis.Information.SignCircuitCut.Distinct4 (t 0 a) (t 1 b) (t 2 c) (t 3 d)
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.SignCircuitCut.HasTransversal

/--
info: def ObeliskV6.Analysis.Information.SignCircuitCut.PairComplete : ObeliskV6.Analysis.Information.SignCircuitCut.Table4 →
  Prop :=
fun (t : ObeliskV6.Analysis.Information.SignCircuitCut.Table4) =>
  (∀ (a z : ObeliskV6.Analysis.Information.SignCircuitCut.Label4),
      {b : ObeliskV6.Analysis.Information.SignCircuitCut.Label4 | t a b = z}.card = 1) ∧
    ∀ (b z : ObeliskV6.Analysis.Information.SignCircuitCut.Label4),
      {a : ObeliskV6.Analysis.Information.SignCircuitCut.Label4 | t a b = z}.card = 1
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.SignCircuitCut.PairComplete

/--
info: 'ObeliskV6.Analysis.Information.SignCircuitCut.same_pair_marginals' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SignCircuitCut.same_pair_marginals

/--
info: ObeliskV6.Analysis.Information.SignCircuitCut.same_pair_marginals :
  ObeliskV6.Analysis.Information.SignCircuitCut.PairComplete ObeliskV6.Analysis.Information.SignCircuitCut.cyclicTable ∧
    ObeliskV6.Analysis.Information.SignCircuitCut.PairComplete ObeliskV6.Analysis.Information.SignCircuitCut.kleinTable
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SignCircuitCut.same_pair_marginals

/--
info: 'ObeliskV6.Analysis.Information.SignCircuitCut.opposite_cover_answers' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SignCircuitCut.opposite_cover_answers

/--
info: ObeliskV6.Analysis.Information.SignCircuitCut.opposite_cover_answers :
  (¬∃ (a : ObeliskV6.Analysis.Information.SignCircuitCut.Label4) (b :
        ObeliskV6.Analysis.Information.SignCircuitCut.Label4) (c : ObeliskV6.Analysis.Information.SignCircuitCut.Label4)
        (d : ObeliskV6.Analysis.Information.SignCircuitCut.Label4),
        ObeliskV6.Analysis.Information.SignCircuitCut.HasTransversal
          ObeliskV6.Analysis.Information.SignCircuitCut.cyclicTable a b c d) ∧
    ObeliskV6.Analysis.Information.SignCircuitCut.HasTransversal
      ObeliskV6.Analysis.Information.SignCircuitCut.kleinTable 0 2 3 1
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SignCircuitCut.opposite_cover_answers

/--
info: def ObeliskV6.Analysis.Information.SignCircuitCut.latticeRows : Fin 12 →
  Fin 3 → ObeliskV6.Analysis.Information.SignCircuitCut.Label4 :=
![![0, 0, 2], ![0, 1, 1], ![0, 0, 0], ![1, 2, 3], ![1, 1, 1], ![1, 3, 0], ![2, 3, 1], ![2, 0, 3], ![2, 2, 2],
  ![3, 3, 2], ![3, 2, 0], ![3, 1, 3]]
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.SignCircuitCut.latticeRows

/--
info: def ObeliskV6.Analysis.Information.SignCircuitCut.signedWeight : Fin 12 → ℤ :=
![1, 1, -1, 0, 0, 1, 0, 1, 0, 0, 1, 0]
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.SignCircuitCut.signedWeight

/--
info: def ObeliskV6.Analysis.Information.SignCircuitCut.parityWeight : Fin 12 → ZMod 2 :=
![1, 1, 1, 0, 0, 1, 0, 1, 0, 0, 1, 0]
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.SignCircuitCut.parityWeight

/--
info: 'ObeliskV6.Analysis.Information.SignCircuitCut.regular_fractional_cover' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SignCircuitCut.regular_fractional_cover

/--
info: ObeliskV6.Analysis.Information.SignCircuitCut.regular_fractional_cover (axis : Fin 3)
  (label : ObeliskV6.Analysis.Information.SignCircuitCut.Label4) :
  (∑ row : Fin 12, if ObeliskV6.Analysis.Information.SignCircuitCut.latticeRows row axis = label then 1 / 3 else 0) = 1
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SignCircuitCut.regular_fractional_cover

/--
info: 'ObeliskV6.Analysis.Information.SignCircuitCut.signed_exact_margins' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SignCircuitCut.signed_exact_margins

/--
info: ObeliskV6.Analysis.Information.SignCircuitCut.signed_exact_margins (axis : Fin 3)
  (label : ObeliskV6.Analysis.Information.SignCircuitCut.Label4) :
  (∑ row : Fin 12,
      if ObeliskV6.Analysis.Information.SignCircuitCut.latticeRows row axis = label then
        ObeliskV6.Analysis.Information.SignCircuitCut.signedWeight row
      else 0) =
    1
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SignCircuitCut.signed_exact_margins

/--
info: 'ObeliskV6.Analysis.Information.SignCircuitCut.mod2_parity_margins' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SignCircuitCut.mod2_parity_margins

/--
info: ObeliskV6.Analysis.Information.SignCircuitCut.mod2_parity_margins (axis : Fin 3)
  (label : ObeliskV6.Analysis.Information.SignCircuitCut.Label4) :
  (∑ row : Fin 12,
      if ObeliskV6.Analysis.Information.SignCircuitCut.latticeRows row axis = label then
        ObeliskV6.Analysis.Information.SignCircuitCut.parityWeight row
      else 0) =
    1
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SignCircuitCut.mod2_parity_margins

/--
info: def ObeliskV6.Analysis.Information.SignCircuitCut.pickSlot : ObeliskV6.Analysis.Information.SignCircuitCut.Label4 →
  Fin 3 → Fin 3 → ObeliskV6.Analysis.Information.SignCircuitCut.Label4 :=
fun (row : ObeliskV6.Analysis.Information.SignCircuitCut.Label4) (slot : Fin 3) =>
  ObeliskV6.Analysis.Information.SignCircuitCut.latticeRows ⟨3 * (↑row : ℕ) + (↑slot : ℕ), ⋯⟩
-/
#guard_msgs in
#print ObeliskV6.Analysis.Information.SignCircuitCut.pickSlot

/--
info: 'ObeliskV6.Analysis.Information.SignCircuitCut.no_binary_cover' depends on axioms: [propext, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.Information.SignCircuitCut.no_binary_cover

/--
info: ObeliskV6.Analysis.Information.SignCircuitCut.no_binary_cover :
  ¬∃ (a : Fin 3) (b : Fin 3) (c : Fin 3) (d : Fin 3),
      ObeliskV6.Analysis.Information.SignCircuitCut.Distinct4
          (ObeliskV6.Analysis.Information.SignCircuitCut.pickSlot 0 a 1)
          (ObeliskV6.Analysis.Information.SignCircuitCut.pickSlot 1 b 1)
          (ObeliskV6.Analysis.Information.SignCircuitCut.pickSlot 2 c 1)
          (ObeliskV6.Analysis.Information.SignCircuitCut.pickSlot 3 d 1) ∧
        ObeliskV6.Analysis.Information.SignCircuitCut.Distinct4
          (ObeliskV6.Analysis.Information.SignCircuitCut.pickSlot 0 a 2)
          (ObeliskV6.Analysis.Information.SignCircuitCut.pickSlot 1 b 2)
          (ObeliskV6.Analysis.Information.SignCircuitCut.pickSlot 2 c 2)
          (ObeliskV6.Analysis.Information.SignCircuitCut.pickSlot 3 d 2)
-/
#guard_msgs in
#check ObeliskV6.Analysis.Information.SignCircuitCut.no_binary_cover
