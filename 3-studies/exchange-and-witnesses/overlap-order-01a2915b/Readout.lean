import Obelisk
namespace Readout
set_option maxHeartbeats 16000000
set_option synthInstance.maxSize 8192
abbrev K := Fin 3
abbrev P := K × K
abbrev T := K × K × K
abbrev Index := Fin 4
def point (a : Index) : P :=
 if a=0 then (0,1) else if a=1 then (0,2) else if a=2 then (1,0) else (2,0)
def closed (a b : Index) (p : P) : P :=
 if p = (1,2) then (2,2) else if p=(2,2) then point a else if p=point a then (1,2)
 else if p=(2,1) then (1,1) else if p=(1,1) then point b else if p=point b then (2,1) else p
def left (a b : Index) (x : T) : T :=
 let p := closed a b (x.1,x.2.1)
 (p.1,p.2,x.2.2)
def right (a b : Index) (x : T) : T := (x.1,closed a b x.2)
def test (a b c d : Index) := (left a b (right c d (1,0,2))).1 = 0
def first (a b : Index) (p : P) : P := ((closed a b p).1,p.2)
def second (a b : Index) (p : P) : P := (p.1,(closed a b p).2)
def both (a b : Index) : Prop :=
 ∀ x y : P, first a b x = first a b y ∨ second a b x = second a b y → x=y
def yes (a b : Index) := a=1 ∧ (point b).1=0
theorem orders : ∀ a b, a ≠ b → (both a b ↔ yes a b) := by
 simp only [both,yes,Prod.forall]
 decide +kernel
theorem factor : ∀ a b c d, a ≠ b → c ≠ d → (test a b c d ↔ c=1 ∧ (point b).1=0) := by
 unfold test
 decide +kernel
theorem same (a b : Index) (ok : a ≠ b) : test a b a b ↔ both a b :=
 (factor a b a b ok ok).trans (orders a b ok).symm
theorem partners (a b c d : Index) (ok : a ≠ b) (ok' : c ≠ d) :
 test a b c d ∧ test c d a b ↔ both a b ∧ both c d := by
 rw [factor a b c d ok ok',factor c d a b ok' ok, orders a b ok,orders c d ok']
 unfold yes
 exact ⟨fun ⟨⟨c1,b0⟩,⟨a1,d0⟩⟩ => ⟨⟨a1,b0⟩,⟨c1,d0⟩⟩,fun ⟨⟨a1,b0⟩,⟨c1,d0⟩⟩ => ⟨⟨c1,b0⟩,⟨a1,d0⟩⟩⟩
theorem uniform : ∀ a b, a ≠ b →
 ((left a b (right a b (right a b (left a b (1,1,1))))).1=1 ↔ yes a b) := by
 unfold yes
 decide +kernel
theorem counter : test 0 1 1 2 ∧ ¬both 0 1 ∧ ¬both 1 2 := by
 rw [orders 0 1 (by decide),orders 1 2 (by decide)]
 unfold yes test
 decide +kernel
end Readout
#print axioms Readout.orders
#print axioms Readout.factor
#print axioms Readout.same
#print axioms Readout.partners
#print axioms Readout.uniform
#print axioms Readout.counter
