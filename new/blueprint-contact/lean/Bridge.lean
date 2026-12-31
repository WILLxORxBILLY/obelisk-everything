import Init
namespace Bridge
set_option maxRecDepth 4500
set_option maxHeartbeats 6000000
set_option autoImplicit false
inductive Tree where
  | fresh (x : Nat)
  | fork (l r : Tree)
def root : Tree → Nat
  | .fresh x => x
  | .fork l r => root l ^^^ root r

abbrev Form := Nat → Nat → Bool
def typed (B : Form) (Q : Nat → Bool) : Tree → Prop
  | .fresh x => 0 < x ∧ x < 64 ∧ Q x = false
  | .fork l r =>
    typed B Q l ∧ typed B Q r ∧ B (root l) (root r) = true ∧ Q (root l ^^^ root r) = true

/-- A prefix test at each leaf, in actual order. -/
def hits (B : Form) (s : Nat) : Tree → Prop
  | .fresh x => B s x = true
  | .fork l r => hits B s l ∧ hits B (s ^^^ root l) r

def ends (s : Nat) (t : Tree) :=
  let z := s ^^^ root t
  0 < s ∧ s < 64 ∧ 0 < z ∧ z < 64 ∧ s ≠ z
def literal (B : Form) (s : Nat) : Tree → Prop
  | .fresh x => ends s (.fresh x) ∧ B s (s ^^^ x) = true
  | .fork l r => ends s (.fork l r) ∧ literal B s l ∧ literal B (s ^^^ root l) r

structure Rules (B : Form) : Prop where
  self : ∀ x, B x x = false
  zero : ∀ x, B 0 x = false
  translate : ∀ a b, B a (a ^^^ b) = B a b

theorem output {B : Form} {Q : Nat → Bool} (a : Rules B) {t : Tree} (h : typed B Q t) :
    0 < root t ∧ root t < 64 := by
  induction t with
  | fresh x => exact ⟨h.1,h.2.1⟩
  | fork l r i j =>
    have nz : root l ^^^ root r ≠ 0 := by
      intro eq
      have e := congrArg (fun q => q ^^^ root r) eq
      simp [Nat.xor_assoc] at e
      have hit := h.2.2.1
      rw [e,a.self] at hit
      contradiction
    exact ⟨Nat.pos_of_ne_zero nz, Nat.xor_lt_two_pow (n:=6) (i h.1).2 (j h.2.1).2⟩

theorem noncollapse {s v : Nat} (pos : 0 < v) : s ≠ s ^^^ v := by
  intro h
  have a := congrArg (fun q => s ^^^ q) h
  simp [←Nat.xor_assoc] at a
  omega

theorem criterion {B : Form} {Q : Nat → Bool} (a : Rules B) {t : Tree}
    (h : typed B Q t) (s : Nat) (hs : s < 64) : literal B s t ↔ hits B s t := by
  induction t generalizing s with
  | fresh x =>
    rw [literal,hits,a.translate]
    exact ⟨And.right, fun b =>
      ⟨⟨Nat.pos_of_ne_zero (fun e => by rw [e,a.zero] at b; contradiction),hs,
        Nat.pos_of_ne_zero (fun e => by
          have m := congrArg (fun q => q ^^^ x) e
          simp [root,Nat.xor_assoc] at m
          rw [m,a.self] at b; contradiction),
        Nat.xor_lt_two_pow (n:=6) hs h.2.1,noncollapse h.1⟩,b⟩⟩
  | fork l r i j =>
    have p := i h.1 s hs
    have q := j h.2.1 (s ^^^ root l) (Nat.xor_lt_two_pow (n:=6) hs (output a h.1).2)
    have bound : ∀ (t : Tree) u, literal B u t → ends u t := by
      intro t u ht
      cases t <;> exact ht.1
    rw [literal,hits,←p,←q]
    refine ⟨fun u => u.2, fun u => ⟨?_,u⟩⟩
    have f := bound l _ u.1
    have g := bound r _ u.2
    simp only [ends,Nat.xor_assoc] at g
    exact ⟨f.1,hs,by simpa [root] using g.2.2.1,by simpa [root] using g.2.2.2.1,
      noncollapse (output a h).1⟩

def B (x y : Nat) : Bool :=
  let a := (((x &&& 21) <<< 1) ||| ((x &&& 42) >>> 1)) &&& y
  a.testBit 0 ^^ a.testBit 1 ^^ a.testBit 2 ^^ a.testBit 3 ^^ a.testBit 4 ^^ a.testBit 5
def Q (x : Nat) := (x.testBit 0 && x.testBit 1) ^^ (x.testBit 2 && x.testBit 3) ^^ (x.testBit 4 && x.testBit 5)
def bad := Tree.fork (.fork (.fresh 1) (.fresh 2)) (.fork (.fresh 1) (.fresh 15))
theorem typedBad : typed B Q bad := by
  simp only [bad,typed,root]
  decide
theorem badAll : ((List.range 64).any fun s => B s 1 && B (s ^^^ 3) 1) = false := by decide
theorem noStart (s : Nat) (hs : s < 64) : ¬ hits B s bad := by
  intro h
  have yes : ((List.range 64).any fun i => B i 1 && B (i ^^^ 3) 1) = true := by
    exact List.any_eq_true.mpr ⟨s,List.mem_range.mpr hs, Bool.and_eq_true_iff.mpr ⟨h.1.1,h.2.1⟩⟩
  rw [badAll] at yes
  contradiction
#print axioms output
#print axioms noncollapse
#print axioms criterion
#print axioms typedBad
#print axioms badAll
#print axioms noStart
end Bridge
