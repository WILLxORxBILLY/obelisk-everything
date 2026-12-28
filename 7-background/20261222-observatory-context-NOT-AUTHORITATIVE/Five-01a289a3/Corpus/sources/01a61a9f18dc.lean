import Obelisk.Recovery
namespace Reading
abbrev W := List Nat
def edges : W := [3,5,9,17,33,65,129,6,10,18,34,66,130,12,20,36,68,132,24,40,72,136,48,80,144,96,160,192]
def valid (w : W) := w.all (fun e => edges.contains e)
def total (w : W) := w.foldr Nat.xor 0
def hit (x y : Nat) := (x &&& y != 0) && (x != y)
def read (w q : W) := w.map fun x => q.map (hit x)
def inside (w : W) := read w w
def loop (w : W) := valid w && (total w == 0 || total w == 255)
abbrev Loop := {w : W // loop w = true}
def goal (w : Loop) := total w.val == 255
def see (q : W) (w : Loop) := (inside w.val,read w.val q)
def Rec {X Y Z : Type} (r : X → Y) (t : X → Z) :=
  ∃ g : {y // ∃ x, r x = y} → Z, ∀ x, g ⟨r x,x,rfl⟩ = t x
def bad (q u v : W) := loop u && loop v && (total u != total v) &&
    (inside u == inside v) && (read u q == read v q)
theorem obstruction (q u v : W) (e : bad q u v = true) : ¬ Rec (see q) goal := by
  unfold Rec
  rw [Obelisk.recovery_iff_constant_on_fibres]
  simp only [bad,Bool.and_eq_true,bne_iff_ne,beq_iff_eq] at e
  obtain ⟨⟨⟨⟨hu,hv⟩,ne⟩,a⟩,b⟩ := e
  intro h
  have k : (total u == 255) = (total v == 255) :=
    h ⟨u,hu⟩ ⟨v,hv⟩ (Prod.ext a b)
  simp only [loop,Bool.and_eq_true,Bool.or_eq_true,beq_iff_eq] at hu hv
  rcases hu.2 with i|i <;> rcases hv.2 with j|j <;> simp [i,j] at ne k

set_option maxRecDepth 4096
set_option maxHeartbeats 1500000
theorem fiveShapes :
    ¬ Rec (see [3,5,9]) goal ∧ ¬ Rec (see [3,5,6]) goal ∧
    ¬ Rec (see [3,6,12]) goal ∧ ¬ Rec (see [3,5,24]) goal ∧ ¬ Rec (see [3,12,48]) goal := by
  exact ⟨obstruction _ [5,9,12,96,48,80] [5,9,3,80,48,144] (by decide),
    obstruction _ [66,6,68,24,144,136] [130,6,3,24,48,80] (by decide),
    obstruction _ [3,6,5,48,96,80] [3,6,10,96,160,48] (by decide),
    obstruction _ [144,136,24,33,5,36] [80,72,96,129,130,132] (by decide),
    obstruction _ [144,80,192,9,5,12] [80,144,48,6,5,12] (by decide)⟩
def probes : W := [3,5,9,17]
def headBit (n : Nat) := n.testBit 0
def majority (l : List Bool) := decide (l.count true ≥ 3)
theorem star (e : Nat) (h : edges.contains e = true) :
    majority (probes.map (hit e)) = headBit e := by
  have k : edges.all (fun i => majority (probes.map (hit i)) == headBit i) = true := by decide
  exact beq_iff_eq.mp ((List.all_eq_true.mp k) e (by simpa using h))
theorem decoder (w : W) (h : valid w = true) :
    ((read w probes).map majority).foldr xor false = headBit (total w) := by
  induction w with
  | nil => rfl
  | cons x l ih =>
    simp only [valid,List.all_cons,Bool.and_eq_true] at h
    change xor (majority (probes.map (hit x))) (((read l probes).map majority).foldr xor false) =
      headBit (x ^^^ total l)
    rw [ih h.2,star x h.1]
    unfold headBit
    rw [Nat.testBit_xor]
theorem four : Rec (see probes) goal := by
  unfold Rec
  rw [Obelisk.recovery_iff_constant_on_fibres]
  have k (x : Loop) : ((read x.val probes).map majority).foldr xor false = goal x := by
    have t := x.property
    simp only [loop,Bool.and_eq_true,Bool.or_eq_true,beq_iff_eq] at t
    rw [decoder _ t.1,goal]
    rcases t.2 with i|i <;> rw [i] <;> rfl
  intro x y e
  have p : read x.val probes = read y.val probes := congrArg Prod.snd e
  rw [← k,← k,p]
#print axioms fiveShapes
#print axioms four
end Reading
