import Obelisk.Recovery
import Std

namespace Renewal
variable {X Y Z : Type}
def Recovers (r : X → Y) (t : X → Z) :=
  ∃ decode : {y // ∃ x, r x = y} → Z, ∀ x, decode ⟨r x, x, rfl⟩ = t x

-- Histories include their endpoints and every performed step.
theorem lower (r : X → Y) (plane : X → Z)
    (collision : ∃ p q, r p = r q ∧ plane p ≠ plane q) :
    ¬ Recovers r plane := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  obtain ⟨p,q,h,e⟩ := collision
  exact fun f => e (f p q h)

theorem upper (r : X → Y) (plane : X → Z) (decode : Y → Z)
    (ok : ∀ p, decode (r p) = plane p) : Recovers r plane := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  intro p q h
  rw [← ok p, ← ok q, h]

-- A positive directed contact and images of 1,2,4,8.
abbrev Edge := Nat × Nat
abbrev Basis := Nat × Nat × Nat × Nat
def B (x y : Nat) : Bool :=
  ((x.testBit 0 && y.testBit 1) != (x.testBit 1 && y.testBit 0)) !=
  ((x.testBit 2 && y.testBit 3) != (x.testBit 3 && y.testBit 2))
def img (b : Basis) (x : Nat) : Nat :=
  (if x.testBit 0 then b.1 else 0) ^^^ (if x.testBit 1 then b.2.1 else 0) ^^^
  (if x.testBit 2 then b.2.2.1 else 0) ^^^ (if x.testBit 3 then b.2.2.2 else 0)
def allV := List.range 16
def legal (l : List Nat) (e : Edge) :=
  l.contains e.1 && l.contains e.2 && B e.1 e.2
def move (l : List Nat) (e : Edge) := (e.1 ^^^ e.2) :: l.erase e.2

-- A configuration is specified by holes and doubles in a paired basis.
abbrev Pattern := List Nat × List Nat
def pop (s : Pattern) := ((allV.drop 1).filter fun i => !s.1.contains i) ++ s.2
def A : Pattern := ([1,5],[3,13])
def D : Pattern := ([1,5,11],[3,13,15])
def E : Pattern := ([1,5,7],[3,13,15])
def patterns := [A,D,E]
def bases : List Basis := allV.flatMap fun a => allV.flatMap fun b =>
  if B a b then allV.flatMap fun c =>
    if !(B a c || B b c) then
      (allV.filter fun d => B c d && !(B a d || B b d)).map fun d => (a,b,c,d)
    else []
  else []
def fitsPattern (m : Basis) (s t : Pattern) :=
  s.1.length == t.1.length && s.2.length == t.2.length &&
  s.1.all (fun x => t.1.contains (img m x)) &&
  s.2.all (fun x => t.2.contains (img m x))
def uniqueFrame := bases.all fun m => patterns.all fun s => patterns.all fun t =>
  !(fitsPattern m s t) || (s == t && m == (1,2,4,8))
theorem rigidity : (bases.length == 720 && uniqueFrame) = true := by native_decide

def good (s t : Pattern) (e : Edge) :=
  legal (pop s) e && allV.all fun i => (move (pop s) e).count i == (pop t).count i
def apart (e f : Edge) :=
  let z := e.1 ^^^ e.2
  e.1 != f.1 && e.1 != f.2 && z != f.1 && z != f.2
def retained :=
  good ([1],[3]) A (8,5) && good A D (4,11) && good D E (12,7) && good E A (8,15) &&
  apart (8,5) (4,11) && apart (4,11) (12,7) && apart (12,7) (8,15) && apart (8,15) (4,11)
theorem retainedCheck : retained = true := by native_decide

-- Both seed participants removed. s=4, r=8, t=12. Either hole may play p.
def released (p : Nat) :=
  let i : Pattern := ([1,2],[])
  let j : Pattern := ([1,2,4],[12])
  let k : Pattern := ([1,2,8 ^^^ p],[12])
  let f : Edge := (8,4)
  let g : Edge := (12 ^^^ p,8 ^^^ p)
  let h : Edge := (4 ^^^ p,12)
  good i j f && good j k g && good k i h && apart f g && apart g h &&
    (h.1 % 4 != 0) && ((h.1 ^^^ h.2) % 4 != 0)
theorem releasedCheck : (released 1 && released 2) = true := by native_decide

-- If updates leave a candidate's input unchanged, its permission cannot flip.
theorem untouched (read : X → Y) (allow : X → Bool) (p q : X)
    (same : read p = read q) (off : allow p = false) (onNow : allow q = true) :
    ¬ Recovers read allow := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  intro h
  have bad := h p q same
  rw [off,onNow] at bad
  contradiction
end Renewal
