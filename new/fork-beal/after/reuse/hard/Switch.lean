import Std

namespace CubicSwitch
set_option autoImplicit false

-- The six local frame defects in the order 012, 013, 023, 123.
inductive D where
  | zero | A | B | C | T | full
deriving DecidableEq, Repr

def a (v : D) := v == .A || v == .full
def b (v : D) := v == .B || v == .full
def c (v : D) := v == .C || v == .full
def d (v : D) := v == .T || v == .full
def x (v : D) := a v ^^ c v
def y (v : D) := b v ^^ c v
def w (v : D) := a v ^^ b v

def gate (i j : Bool) : D :=
  if i then if j then .C else .A else if j then .B else .zero

theorem synth : ∀ i j : Bool,
    let v := gate i j
    d v = false ∧ x v = i ∧ y v = j ∧ c v = (i && j) ∧ w v = (i ^^ j) := by decide

theorem decode (v : D) (h : d v = false) : gate (x v) (y v) = v := by
  cases v <;> first | rfl | contradiction

theorem variablePin : ∀ i s : Bool,
    a (gate i s) = false ↔ (s = false → i = false) := by decide

theorem coordinates : ∀ s x y z p q r : Bool,
    let bad := fun t u => if t then u ^^ s else u
    let lit := fun t u => if t then u else !u
    (s = false → x = false) → (s = false → y = false) → (s = false → z = false) →
    (c (gate (c (gate (bad p x) (bad q y))) (bad r z)) = false ↔
      (s = true → (lit p x || lit q y || lit r z) = true)) := by decide

variable {V K : Type}
abbrev Lit (V : Type) := Bool × V
abbrev Clause (V : Type) := Lit V × Lit V × Lit V
def lit (f : V → Bool) (l : Lit V) := if l.1 then f l.2 else !f l.2
def Sat (F : K → Clause V) (f : V → Bool) :=
  ∀ k, (lit f (F k).1 || lit f (F k).2.1 || lit f (F k).2.2) = true

structure Cells (V K : Type) where
  sw : D
  var : V → D
  fst : K → D
  snd : K → D

def out (m : Cells V K) (l : Lit V) :=
  if l.1 then w (m.var l.2) else x (m.var l.2)

-- These are exactly the J scalar pin and wire constraints after block separation.
def Legal (F : K → Clause V) (m : Cells V K) :=
  d m.sw = false ∧ y m.sw = false ∧
  (∀ i, d (m.var i) = false ∧ a (m.var i) = false ∧ y (m.var i) = x m.sw) ∧
  (∀ k, d (m.fst k) = false ∧ d (m.snd k) = false ∧ c (m.snd k) = false ∧
    x (m.fst k) = out m (F k).1 ∧ y (m.fst k) = out m (F k).2.1 ∧
    x (m.snd k) = c (m.fst k) ∧ y (m.snd k) = out m (F k).2.2)

def bad (s : Bool) (f : V → Bool) (l : Lit V) := if l.1 then f l.2 ^^ s else f l.2
def stage (F : K → Clause V) (s : Bool) (f : V → Bool) (k : K) :=
  gate (bad s f (F k).1) (bad s f (F k).2.1)
def encode (F : K → Clause V) (s : Bool) (f : V → Bool) : Cells V K where
  sw := gate s false
  var i := gate (f i) s
  fst := stage F s f
  snd k := gate (c (stage F s f k)) (bad s f (F k).2.2)

theorem readout (F : K → Clause V) (s : Bool) (f : V → Bool) :
    x (encode F s f).sw = s ∧ ∀ i, x ((encode F s f).var i) = f i :=
  ⟨(synth s false).2.1, fun i => (synth (f i) s).2.1⟩

theorem unique (F : K → Clause V) (m : Cells V K) (h : Legal F m) :
    encode F (x m.sw) (fun i => x (m.var i)) = m := by
  have hs : gate (x m.sw) false = m.sw := by
    simpa only [h.2.1] using decode m.sw h.1
  have hv : (fun i => gate (x (m.var i)) (x m.sw)) = m.var := by
    funext i
    simpa only [(h.2.2.1 i).2.2] using decode (m.var i) (h.2.2.1 i).1
  have ho : bad (x m.sw) (fun i => x (m.var i)) = out m := by
    funext l
    have he := (synth (x (m.var l.2)) (x m.sw)).2.2.2.2
    rw [show gate (x (m.var l.2)) (x m.sw) = m.var l.2 from congrFun hv l.2] at he
    simp only [out,bad,he]
  have hf : stage F (x m.sw) (fun i => x (m.var i)) = m.fst := by
    funext k
    obtain ⟨u,_,_,g,j,_⟩ := h.2.2.2 k
    simpa only [stage,ho,g,j] using decode (m.fst k) u
  have ht : (fun k => gate (c (m.fst k)) (out m (F k).2.2)) = m.snd := by
    funext k
    obtain ⟨_,u,_,_,_,g,j⟩ := h.2.2.2 k
    simpa only [g,j] using decode (m.snd k) u
  unfold encode
  rw [hs,hv,hf,ho,ht]

theorem exactLanguage (F : K → Clause V) (s : Bool) (f : V → Bool) :
    Legal F (encode F s f) ↔
    (∀ i, s = false → f i = false) ∧ (s = true → Sat F f) := by
  have hd : ∀ i j, d (gate i j) = false := fun i j => (synth i j).1
  have hx : ∀ i j, x (gate i j) = i := fun i j => (synth i j).2.1
  have hy : ∀ i j, y (gate i j) = j := fun i j => (synth i j).2.2.1
  have hw : ∀ i j, w (gate i j) = (i ^^ j) := fun i j => (synth i j).2.2.2.2
  simp only [Legal,encode,stage,hd,hx,hy,hw,out,bad,variablePin,and_true,true_and]
  have hh (h : ∀ i, s = false → f i = false) (k : K) :=
    coordinates s _ _ _ (F k).1.1 (F k).2.1.1 (F k).2.2.1
      (h (F k).1.2) (h (F k).2.1.2) (h (F k).2.2.2)
  exact ⟨fun h => ⟨h.1,fun e k => (hh h.1 k).mp (h.2 k) e⟩,
         fun h => ⟨h.1,fun k => (hh h.1 k).mpr (fun e => h.2 e k)⟩⟩

#print axioms synth
#print axioms decode
#print axioms variablePin
#print axioms coordinates
#print axioms readout
#print axioms unique
#print axioms exactLanguage
end CubicSwitch
