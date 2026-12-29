import Prefix
namespace Last
open OnlyThoseTwo OnlyThoseTwo.Thing Fair Together FiveSpace
set_option autoImplicit false

def bank := (acts Ten.first recipe).getD []
def alt := swap Ten.changeAt
def val := mean frame
def options (x y : V) (d : Bool) :=
  bank.filter fun w => (B x (val w) == d) && (B y (val (alt w)) == !d)

set_option maxRecDepth 10000
set_option maxHeartbeats 12000000

theorem distinct : (bank.map shape).Nodup := by decide +kernel

theorem seven :
    (Ten.edges.all fun a => Ten.edges.all fun b =>
      (decide (7 ≤ (options (code a) (code b) true).length) &&
       decide (7 ≤ (options (code a) (code b) false).length))) = true :=
  by decide +kernel

theorem initial :
    (Ten.initial.all fun p => Ten.edges.contains p.1 && Ten.edges.contains p.2) = true :=
  by decide +kernel

theorem triangle :
    (Ten.edges.all fun a => Ten.edges.all fun b =>
      !B (code a) (code b) || Ten.edges.contains (a ^^^ b)) = true :=
  by decide +kernel

def Edge (u : Thing V) := ∃ i ∈ Ten.edges, val u = code i

theorem closed {u v : Thing V} (a : Edge u) (b : Edge v) (h : hit frame u v) :
    Edge (made u v) := by
  obtain ⟨i,x,e⟩ := a
  obtain ⟨j,y,f⟩ := b
  have g := List.all_eq_true.mp (List.all_eq_true.mp triangle i x) j y
  change B (val u) (val v) = true at h
  rw [e,f] at h
  refine ⟨i ^^^ j,by simpa [h] using g,?_⟩
  change frame.add (val u) (val v) = _
  rw [e,f,sum]

def openLaw : Law V := fun _ _ _ => True

theorem remains {r : Rec V} (h : ∀ u ∈ r, Edge u) {p : Nat → Rec V}
    (z : p 0 = r) (k : Runs frame openLaw p) (n) : ∀ u ∈ p n, Edge u := by
  induction n with
  | zero => rw [z];exact h
  | succ n ih =>
    obtain ⟨a,b,g,e⟩ := k n
    rw [e]
    intro u m
    rcases List.mem_cons.mp m with rfl | w
    · exact closed (ih a g.1) (ih b g.2.1) g.2.2.1
    · exact ih u w

#print axioms distinct
#print axioms seven
#print axioms initial
#print axioms triangle
#print axioms closed
#print axioms remains
end Last
