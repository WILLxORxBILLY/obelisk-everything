import Pulse
import Relative
import Motion

/-! Only within-word disagreements enter the experiment. We use A,B,C
for X,Z,Y in this order. The six bits describe endpoint disagreements
on triples. For example ab is read on B A B. -/
set_option autoImplicit false
namespace ChangeQuestion.Reconstruction
open Pulse Relative
open ObeliskV6.Cocycles.Z2xZ2 ObeliskV6.Bridges.RefinementTable

def Bijective {D R : Type} (f : D → R) := Function.Injective f ∧ Function.Surjective f

inductive Ask | X | Z | Y deriving DecidableEq
open Ask
variable {P : Type} (s : System P)
def read : Ask → P → Bool | X => s.a | Z => s.b | Y => s.c
def update : Ask → P → P | X => s.A | Z => s.B | Y => s.C
def trial := record (read s) (update s) X Z Y

structure Tests : Prop where
  again : ∀ q, repeatable (read s) (update s) q
  full : Function.Surjective (trial s)
  ab : fixed (read s) (update s) Z X s.ab
  ac : fixed (read s) (update s) Y X s.ac
  ba : fixed (read s) (update s) X Z s.ba
  bc : fixed (read s) (update s) Y Z s.bc
  ca : fixed (read s) (update s) X Y s.ca
  cb : fixed (read s) (update s) Z Y s.cb

private def decode (d : Bool) (w : Code) : Code :=
  (xor w.1 d, xor (xor w.1 d) w.2)

private theorem decode_onto (d : Bool) : Function.Surjective (decode d) := by
  rintro ⟨a,b⟩
  exact ⟨(xor a d, xor a b), by cases a <;> cases b <;> cases d <;> rfl⟩

/-- One full triple suffices. Its first two questions must each reach
every state. Their effects then identify the last update. -/
theorem structure_of_trials (small : Echo.AtMostFour P) (t : Tests s) :
    Bijective (Pulse.code s) ∧ Rules s ∧
    ∀ q p, update s q (update s q p) = p := by
  have ra : ∀ p, s.a (s.A p) = s.a p := t.again X
  have rb : ∀ p, s.b (s.B p) = s.b p := t.again Z
  have rc : ∀ p, s.c (s.C p) = s.c p := t.again Y
  have oa : Function.Surjective (s.A) :=
    first_onto (x := Z) (z := Y) small (t.again X) t.full
  have ba : ∀ p, s.a (s.B p) = xor (s.a p) s.ba := effect (x := Z) (t.again X) oa t.ba
  have ca : ∀ p, s.a (s.C p) = xor (s.a p) s.ca := effect (x := Y) (t.again X) oa t.ca
  have factor (p : P) : Pulse.code s (s.B (s.A p)) = decode s.ba (trial s p) := by
    have bits (a b c d : Bool) : (xor (xor a d) b, xor (xor a d) c) =
        decode d (xor a b, xor b c) := by revert a b c d; decide
    simp only [Pulse.code, tag, row, trial, record, read, update, ba, rb, ra]
    exact bits _ _ _ _
  have cover (w : Code) : ∃ p, Pulse.code s (s.B (s.A p)) = w := by
    obtain ⟨v,hv⟩ := decode_onto s.ba w
    obtain ⟨p,hp⟩ := t.full v
    exact ⟨p, by rw [factor,hp,hv]⟩
  have onto : Function.Surjective (Pulse.code s) := by
    intro w
    obtain ⟨p,hp⟩ := cover w
    exact ⟨_,hp⟩
  have inj := Echo.injective_of_onto small onto
  have ob : Function.Surjective (s.B) := by
    intro p
    obtain ⟨q,hq⟩ := cover (Pulse.code s p)
    exact ⟨_,inj hq⟩
  have ab : ∀ p, s.b (s.A p) = xor (s.b p) s.ab := effect (x := X) (t.again Z) ob t.ab
  have cb : ∀ p, s.b (s.C p) = xor (s.b p) s.cb := effect (x := Y) (t.again Z) ob t.cb
  have cc (p : P) : s.C (s.C p) = p := by
    apply inj
    simp [Pulse.code,tag,row,ca,cb,rc]
  have oc : Function.Surjective (s.C) := fun p => ⟨_,cc p⟩
  have ac : ∀ p, s.c (s.A p) = xor (s.c p) s.ac := effect (x := X) (t.again Y) oc t.ac
  have bc : ∀ p, s.c (s.B p) = xor (s.c p) s.bc := effect (x := Z) (t.again Y) oc t.bc
  refine ⟨⟨inj,onto⟩,?_,?_⟩
  · simp [Rules,row,plus,ra,rb,rc,ab,ac,ba,bc,ca,cb]
  · intro q p
    cases q <;> apply inj <;>
      simp [update,Pulse.code,tag,row,ra,rb,rc,ab,ac,ba,bc,ca,cb]

def charge : Ask → G | X => gX | Z => gZ | Y => gXZ

/-- The code gives a charge without knowing the global answer convention.
If w=(a XOR b,a XOR c) then p=(b XOR c,a XOR c). -/
def coord (w : Code) : G := (xor w.1 w.2, w.2)
def label (p : P) := coord (Pulse.code s p)

private theorem coord_bijective : Bijective coord := by
  have twice (v : G) : coord (coord v) = v := by revert v; decide
  constructor
  · intro u v h
    rw [← twice u, h, twice]
  · exact fun v => ⟨coord v,twice v⟩

private theorem table (u : Bits) : (u.1,u.2.1,u.2.2) =
    (xor (chiB gX (coord (tag u))) (parity u),
     xor (chiB gZ (coord (tag u))) (parity u),
     xor (chiB gXZ (coord (tag u))) (parity u)) := by
  rcases u with ⟨a,b,c⟩
  revert a b c
  decide

/-- The charge table is reconstructed up to one simultaneous reversal of
all answers. Each update becomes translation by the question itself. -/
theorem reconstruction (small : Echo.AtMostFour P) (t : Tests s)
    (receive : Receive s) (send : Send s) :
    Bijective (label s) ∧ AllSix s ∧
    (∃ k : Bool, ∀ q p, read s q p = xor (chiB (charge q) (label s p)) k) ∧
    (∀ q p, label s (update s q p) = add (label s p) (charge q)) ∧
    ∀ q p, update s q (update s q p) = p := by
  obtain ⟨bij,rules,back⟩ := structure_of_trials s small t
  obtain ⟨p,_⟩ := t.full (false,false)
  letI : Nonempty P := ⟨p⟩
  have inj : Pulse.Injective s := fun _ _ e => bij.1 e
  have six := all_six s inj rules receive send
  obtain ⟨_,k,hk⟩ := forced s inj rules receive
  have labels : Bijective (label s) := by
    constructor
    · exact fun _ _ e => bij.1 (coord_bijective.1 e)
    · intro u
      obtain ⟨w,hw⟩ := coord_bijective.2 u
      obtain ⟨p,hp⟩ := bij.2 w
      exact ⟨p, by rw [label,hp,hw]⟩
  refine ⟨labels,six,⟨k,?_⟩,?_,back⟩
  · intro q r
    have eq := table (row s r)
    have e : parity (row s r) = k := hk r
    rw [e] at eq
    cases q
    · exact congrArg Prod.fst eq
    · exact congrArg (fun u => u.2.1) eq
    · exact congrArg (fun u => u.2.2) eq
  · have calcBits (w : Bits) :
        coord (tag (plus w (false,true,true))) = add (coord (tag w)) gX ∧
        coord (tag (plus w (true,false,true))) = add (coord (tag w)) gZ ∧
        coord (tag (plus w (true,true,false))) = add (coord (tag w)) gXZ := by
      rcases w with ⟨a,b,c⟩
      revert a b c
      decide
    obtain ⟨ab,ac,ba,bc,ca,cb⟩ := six
    intro q r
    cases q <;> simp only [label,Pulse.code,update,charge,rules.1,rules.2.1,rules.2.2,
      ab,ac,ba,bc,ca,cb,calcBits]

end ChangeQuestion.Reconstruction
#print axioms ChangeQuestion.Reconstruction.structure_of_trials
#print axioms ChangeQuestion.Reconstruction.reconstruction
