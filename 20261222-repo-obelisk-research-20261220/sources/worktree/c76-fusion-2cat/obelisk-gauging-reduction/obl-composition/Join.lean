set_option maxHeartbeats 8000000
namespace Boundary
open ObeliskUnified ObeliskFundamental
theorem same {X Y Z : Type} (r : X → Y) (q : X → Z) :
    (Covers r q ↔ V8.Reads r q) ∧ (V8.Reads r q ↔ Reads r q) :=
  ⟨(V8.fibre r q).symm, (V8.fibre r q).trans (fibre_iff r q).symm⟩

theorem commonSum : ∀ i : Fin 10, ∀ u : Fin 5, u.val ≠ 0 →
    let (x,y) := Strips.patterns[i.val]!
    (u.val*x%5 + u.val*y%5)%5 ≠ 0 := by decide +kernel

theorem checksum {a : Bool → Strips.Row → ℤ} (h : Strips.Screen a) :
    (∃ j, a false j = a true j ∧ a false j % 3 ≠ 0) ∨
    ∀ t, ((a t 1 % 5).toNat + (a t 65 % 5).toNat)%5 ≠ 0 := by
  rcases h.trit with ok|⟨i,u,hu,hh⟩
  · exact .inl ok
  right
  intro t
  rw [(hh t).1,(hh t).2]
  exact commonSum i u hu

def wins (s t : Bool) : Prop :=
  ∃ i : Fin 512, Repair.amp (if s then Repair.forward else Repair.reverse) t i.val ≠ 0

theorem wins_iff (s t : Bool) : wins s t ↔ s = t := by
  cases s <;> cases t
  · exact iff_of_true ⟨81,Repair.reverse_only.2⟩ rfl
  · exact iff_of_false (fun ⟨i,h⟩ => h (Repair.reverse_only.1 i)) (by decide +kernel)
  · exact iff_of_false (fun ⟨i,h⟩ => h (Repair.forward_only.1 i)) (by decide +kernel)
  · exact iff_of_true ⟨19,Repair.forward_only.2⟩ rfl

def button (i : Fin 6) := Cert_Fibre.dreads_3 i 0
def click (i : Fin 6) := Cert_Fibre.dreads_3 i 1
def world (i : Fin 6) := Cert_Fibre.dtgt_3 i
theorem legal (s b t : Bool) :
    (∃ i, button i = s ∧ click i = b ∧ world i = t) ↔ (b = true → wins s t) := by
  rw [wins_iff]
  cases s <;> cases b <;> cases t <;> decide +kernel

theorem joined :
    ¬ V8.Reads Cert_Fibre.r_0 Cert_Fibre.q_0 ∧
    V8.Reads Cert_Fibre.r_1 Cert_Fibre.q_1 ∧ V8.Reads Cert_Fibre.r_2 Cert_Fibre.q_2 :=
  ⟨fun h => Cert_Fibre.j_0_covers_refuted ((same _ _).1.mpr h),
   (same _ _).1.mp Cert_Fibre.j_1_covers_proved, (same _ _).1.mp Cert_Fibre.j_2_covers_proved⟩

theorem link : ∀ i : Fin 6,
    Cert_Fibre.r_0 i = 2*(button i).toNat + (click i).toNat ∧
    Cert_Fibre.q_0 i = (world i).toNat ∧
    Cert_Fibre.q_1 i = (button i && click i).toNat ∧
    Cert_Fibre.q_2 i = (xor (click i) (button i && click i)).toNat := by decide +kernel

theorem backend : ∀ i : Fin 4,
    Cert_Event.out_4_0 i = ObeliskDictionary.changeBit (Cert_Event.w_4_0 i) (Cert_Event.w_4_1 i) ∧
    Cert_Event.out_4_1 i = ObeliskDictionary.otherBit (Cert_Event.w_4_1 i) (Cert_Event.out_4_0 i) := by
  decide +kernel

-- The state records exclusions. A history refuting both worlds is inconsistent.
abbrev State := Bool × Bool
abbrev Symbol := Bool × Bool
def update (x : State) (a : Symbol) : State :=
  (x.1 || (a.1 && a.2), x.2 || (xor a.2 (a.1 && a.2)))
def ok (x : State) := !(x.1 && x.2)
def empty : State := (false,false)
def forbid (t : Bool) (x : State) := if t then x.2 else x.1

theorem semantic (t : Bool) (x : State) (w : List Symbol) :
    forbid t (w.foldl update x) = false ↔
      forbid t x = false ∧ ∀ a ∈ w, a.2 = true → wins a.1 t := by
  induction w generalizing x with
  | nil => simp
  | cons a w ih =>
    have step : forbid t (update x a) = false ↔
        forbid t x = false ∧ (a.2 = true → wins a.1 t) := by
      rw [wins_iff]
      clear ih
      revert t x a
      decide +kernel
    simp only [List.foldl_cons, ih,step,List.forall_mem_cons,and_assoc]

theorem separates : ∀ x y : State, ok x = ok y →
    (∀ a, ok (update x a) = ok (update y a)) → x = y := by decide +kernel

theorem future_exact {C : Type} (r : State → C) :
    Covers r (futureView update ok) ↔ Function.Injective r := by
  constructor
  · intro h x y e
    exact separates x y (congrFun (h x y e) []) (fun a => congrFun (h x y e) [a])
  · intro h x y e
    rw [h e]

theorem reachable : ∀ x : State, ∃ a b, update (update empty a) b = x := by decide +kernel

theorem stable_min {C : Type} (r : State → C) (stable : V8.Stable update r)
    (view : V8.Reads r ok) : Function.Injective r := by
  intro x y e
  have h := (V8.fibre _ _).mp view
  exact separates x y (h x y e) (fun a => h _ _ (stable x y e a))

theorem live_insufficient :
    V8.Stable update Prod.fst ∧ V8.Live (Prod.fst : State → Bool) ∧
    ¬ V8.Reads (Prod.fst : State → Bool) ok := by
  refine ⟨fun x y e a => congrArg (fun z => z || (a.1 && a.2)) e,
    ⟨(true,false),empty,by decide +kernel⟩,?_⟩
  intro h
  exact Ne.symm Bool.false_ne_true ((V8.fibre _ _).mp h (true,false) (true,true) rfl)

theorem irreversible {C : Type} (r : State → C) (h : Covers r (futureView update ok)) :
    ¬ (∀ a x y, r (update x a) = r (update y a) → r x = r y) := by
  intro rev
  exact Bool.false_ne_true (congrArg Prod.fst ((future_exact r).mp h
    (rev (true,true) empty (true,false) rfl)))

theorem bare (w : Strips.History) (h : 0 < Strips.mass false w) :
    ¬ Covers Strips.read Strips.goal :=
  fun k => Strips.collision w h ((same _ _).1.mp k)
end Boundary

namespace Boundary
open ObeliskUnified
-- RATES
def energy (r : List ℤ) := (r.map fun x => x*x).sum
theorem realRates :
    raw0.length = 512 ∧ raw1.length = 512 ∧
    energy raw0 * 536870912 = 49521 * 16777216^2 ∧
    energy raw1 * 536870912 = 49265 * 16777216^2 := by decide +kernel

theorem band : ∀ i : Fin 4, Cert_Rate.r_1 i =
    (decide (49393 * 16777216^2 <
      energy (if Cert_Rate.q_1 i = 0 then raw0 else raw1) * 536870912)).toNat := by
  decide +kernel

def p (t : Bool) : ℚ := if t then 49265/536870912 else 49521/536870912
def observation (x : Integrated.Lab) := x.2.val * p x.1
def reference (x : Integrated.Lab) := x.2.val * (3/32768 : ℚ)

theorem calibration :
    ¬ V8.Reads observation Prod.fst ∧ ¬ V8.Reads reference Prod.fst ∧
    V8.Reads (fun x => (observation x, reference x)) Prod.fst := by
  simp only [V8.fibre]
  refine ⟨fun h => Bool.false_ne_true (h (false,⟨p true,by norm_num [p]⟩)
    (true,⟨p false,by norm_num [p]⟩) (mul_comm _ _)),
    fun h => Bool.false_ne_true (h (false,⟨1,by norm_num⟩) (true,⟨1,by norm_num⟩) rfl), ?_⟩
  intro x y e
  have a : x.2.val = y.2.val := mul_right_cancel₀ (show (3/32768 : ℚ) ≠ 0 by norm_num)
    (show reference x = reference y from congrArg Prod.snd e)
  have b : x.2.val * p x.1 = y.2.val * p y.1 := congrArg Prod.fst e
  rw [← a] at b
  have c := mul_left_cancel₀ x.2.property.ne' b
  cases hx : x.1 <;> cases hy : y.1 <;> first | rfl | norm_num [hx,hy,p] at c

theorem erased (t b : Bool) : ∃ s : Bool, b = true → wins s t :=
  ⟨t,fun _ => (wins_iff t t).mpr rfl⟩
theorem erasedWord (t : Bool) (w : List Bool) :
    ∃ h : List Symbol, h.map Prod.snd = w ∧ forbid t (h.foldl update empty) = false := by
  refine ⟨w.map fun b => (t,b),by simp [Function.comp_def],(semantic _ _ _).mpr ⟨?_,?_⟩⟩
  · cases t <;> rfl
  · intro a ha _
    obtain ⟨b,_,rfl⟩ := List.mem_map.mp ha
    exact (wins_iff t t).mpr rfl
end Boundary

namespace Boundary
theorem not_compulsory : ¬ V8.Certificate update ok := by
  intro h
  exact live_insufficient.2.2 (V8.compulsory h live_insufficient.1 live_insufficient.2.1)
end Boundary

namespace Boundary
abbrev Input := State × Symbol
abbrev Wire := Input → Bool
def plus (f g : Wire) : Wire := fun x => xor (f x) (g x)
def gate (f g : Wire) : Wire := fun x => f x && g x
def u : Wire := fun x => x.1.1
def v : Wire := fun x => x.1.2
def s : Wire := fun x => x.2.1
def b : Wire := fun x => x.2.2
def left : Wire := fun x => (update x.1 x.2).1
def right : Wire := fun x => (update x.1 x.2).2
def lit (k : Fin 5) : Wire := ![u,v,s,b,fun _ => true] k
-- All affine readouts of the input wires and the two stored gate results.
inductive Span (g h : Wire) : Wire → Prop
  | var (k : Fin 5) : Span g h (lit k)
  | first : Span g h g
  | second : Span g h h
  | add {a b} : Span g h a → Span g h b → Span g h (plus a b)
def nilWire : Wire := fun _ => false
def parity (f : Wire) : List Input → Bool
  | [] => false
  | x::xs => xor (f x) (parity f xs)
def face (i : Bool) : List Input :=
  [false,true].flatMap fun z =>
   [false,true].flatMap fun a =>
    [false,true].map fun d => ((if i then (false,z) else (z,false)),(a,d))
def mark (f : Wire) : State := (parity f (face false), parity f (face true))
def addMark (x y : State) : State := (xor x.1 y.1,xor x.2 y.2)
theorem parAdd (f g : Wire) (l : List Input) :
    parity (plus f g) l = xor (parity f l) (parity g l) := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    simp only [parity,ih,plus]
    exact (show ∀ i j k m : Bool, xor (xor i j) (xor k m) = xor (xor i k) (xor j m) by
      decide +kernel) _ _ _ _

theorem markAdd (f g : Wire) : mark (plus f g) = addMark (mark f) (mark g) := by
  simp only [mark,parAdd,addMark]

theorem lowProduct {f g : Wire} (hf : Span nilWire nilWire f) (hg : Span nilWire nilWire g) :
    mark (gate f g) = empty := by
  induction hf with
  | first | second => rfl
  | var i =>
    induction hg with
    | first | second =>
      rw [show gate (lit i) nilWire = nilWire by funext x; simp [gate,nilWire]]
      rfl
    | var j =>
      exact (show ∀ k l : Fin 5, mark (gate (lit k) (lit l)) = empty by decide +kernel) i j
    | @add a d _ _ ha hd =>
      rw [show gate (lit i) (plus a d) = plus (gate (lit i) a) (gate (lit i) d) by
            funext x
            exact (show ∀ p q r : Bool, (p && xor q r) = xor (p && q) (p && r) by
              decide +kernel) _ _ _,markAdd,ha,hd]
      rfl
  | @add a d _ _ ha hd =>
    rw [show gate (plus a d) g = plus (gate a g) (gate d g) by
          funext x
          exact (show ∀ p q r : Bool, (xor p q && r) = xor (p && r) (q && r) by
            decide +kernel) _ _ _,markAdd,ha,hd]
    rfl

theorem obstruction {g h f : Wire} (hg : mark g = empty) (hf : Span g h f) :
    mark f = empty ∨ mark f = mark h := by
  induction hf with
  | var k => exact .inl ((show ∀ i : Fin 5, mark (lit i) = empty by decide +kernel) k)
  | first => exact .inl hg
  | second => exact .inr rfl
  | add _ _ p q =>
    rw [markAdd]
    exact (show ∀ x y z : State, x = empty ∨ x = z → y = empty ∨ y = z →
      addMark x y = empty ∨ addMark x y = z by decide +kernel) _ _ _ p q

-- Even grant the second paid wire an arbitrary truth table.
theorem two_fail {a d : Wire} (ha : Span nilWire nilWire a) (hd : Span nilWire nilWire d)
    (h : Wire) : ¬ (Span (gate a d) h left ∧ Span (gate a d) h right) := by
  rintro ⟨el,er⟩
  have pl := obstruction (lowProduct ha hd) el
  have pr := obstruction (lowProduct ha hd) er
  exact (show ∀ z : State, mark left = empty ∨ mark left = z →
    mark right = empty ∨ mark right = z → False by decide +kernel) _ pl pr

theorem three_work :
    let j := gate s b
    let k := plus b j
    left = plus (plus u j) (gate u j) ∧ right = plus (plus v k) (gate v k) := by
  dsimp only
  constructor <;> funext x <;> revert x <;> decide +kernel
end Boundary

namespace Boundary
def inputAt (i : Fin 16) : Input := ((i.val.testBit 3,i.val.testBit 2),(i.val.testBit 1,i.val.testBit 0))
theorem update_link : ∀ i : Fin 16,
    left (inputAt i) = (65416 : Nat).testBit i.val ∧
    right (inputAt i) = (62194 : Nat).testBit i.val ∧
    ∀ j : Fin 4, lit (j.castSucc) (inputAt i) =
      (Cert_Update.og_gens_0.getD (j.val+1) 0).testBit i.val := by decide +kernel
end Boundary

namespace Boundary
def idx (x y : Bool) : Fin 4 :=
  if x then (if y then 3 else 2) else (if y then 1 else 0)
def compiled (x : State) (a : Symbol) : State :=
  let i := idx a.1 a.2
  (Cert_Latch.out_0_0 (idx x.1 (Cert_Event.out_4_0 i)),
   Cert_Latch.out_0_0 (idx x.2 (Cert_Event.out_4_1 i)))
theorem compile_eq : compiled = update := by
  funext x a
  revert x a
  decide +kernel

theorem compiled_history (x : State) (t : Bool) (w : List Symbol) :
    forbid t (w.foldl compiled x) = false ↔
      forbid t x = false ∧ ∀ a ∈ w, a.2 = true → wins a.1 t := by
  rw [compile_eq]
  exact semantic _ _ _

-- A row-wise identity at the particular rate setting, including the hidden third draw.
def copyRow (i : Fin 64) (n : ℤ) : List ℤ :=
  if i.val.testBit 1 then [0,0,n,n,0,0,n,n] else [n,n,0,0,n,n,0,0]
theorem refine64 : ∀ t : Bool, (if t then raw1 else raw0) =
    (List.finRange 64).flatMap (fun i => copyRow i (Relief.rawNum t i)) := by decide +kernel
theorem isometry : ∀ i : Fin 64, ∀ n : ℤ, energy (copyRow i n) = 4*(n*n) := by
  intro i n
  unfold copyRow
  split <;> simp [energy] <;> ring

theorem samePair (x : Integrated.Lab) :
    (reference x,observation x) = Integrated.pair 0 15 x := by
  apply Prod.ext
  · change x.2.val * (3/32768 : ℚ) = x.2.val * Integrated.rate 0 x.1
    rw [Integrated.maskFacts.2.2]
  · change x.2.val * p x.1 = x.2.val * Relief.click x.1
    cases x.1 <;> simp [p,Relief.normalizedRates.1,Relief.normalizedRates.2.1]

theorem recoveredSquare (x : Integrated.Lab) :
    let t := Integrated.choose (reference x,observation x)
    t = x.1 ∧ Seam.mulT x.1 2 2 = (if t then 4 else 0) := by
  rw [samePair,Integrated.calibration]
  exact ⟨rfl,(Seam.liftSquare _).2⟩

theorem recoveredProgram (x : Integrated.Lab) (r : Join.Rule) (site : Join.Site) (n : Nat) :
    let t := Integrated.choose (reference x,observation x)
    let word := Seam.program t r site n
    Seam.play (Compact.embed site) word =
      Compact.embed (Encounter.run (Seam.contact x.1 r) n site) ∧
    Seam.play (Seam.play (Compact.embed site) word) (Seam.undo word) = Compact.embed site := by
  rw [samePair]
  exact Integrated.runCalibrated r x site n
end Boundary

namespace Boundary
theorem sameTrace : Cert_Survive.out_4_0 = Cert_Event.out_4_1 ∧
    Cert_Survive.w_4_0 = Cert_Event.w_4_0 ∧ Cert_Survive.w_4_1 = Cert_Event.w_4_1 := by
  rw [Cert_Survive.j_4_build_target_0,Cert_Event.j_4_build_target_1]
  exact ⟨rfl,rfl,rfl⟩

theorem idem : ∀ x a, update (update x a) a = update x a := by decide +kernel

theorem mask_collapse {E : Type} (w : State → Carry.State E) (m : Symbol → Carry.State E)
    (h : ∀ x a, w (update x a) = Carry.applyMask (w x) (m a)) :
    ∀ x, w x = w empty := by
  have fixed (x : State) (a : Symbol) : w (update x a) = w x := by
    calc
      _ = w (update (update x a) a) := congrArg w (idem x a).symm
      _ = Carry.applyMask (Carry.applyMask (w x) (m a)) (m a) := by rw [h,h]
      _ = w x := Carry.twoLaps _ _
  intro x
  obtain ⟨a,b,rfl⟩ := reachable x
  rw [fixed,fixed]

-- Feedback suppresses an exclusion that is already recorded.
def remember (x : State) : Carry.State Bool := fun t => forbid t x
def feedback (x : State) (a : Symbol) : Carry.State Bool := fun t =>
  let d := if t then Cert_Survive.out_4_0 (idx a.1 a.2) else Cert_Event.out_4_0 (idx a.1 a.2)
  xor d (forbid t x && d)
theorem feedback_exact (x : State) (a : Symbol) :
    remember (compiled x a) = Carry.applyMask (remember x) (feedback x a) := by
  funext t
  revert x a t
  decide +kernel
end Boundary
