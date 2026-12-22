import Basis
namespace Exchange
open Act
open ObeliskV6.Bridges.QuaternionFourClass (G)
instance : Inhabited Act := ⟨D⟩
instance : Inhabited Sites := ⟨initial 0 0⟩
set_option maxHeartbeats 16000000
set_option maxRecDepth 8000

-- A memoryless single-request policy. Blocked requests leave the state intact.
abbrev Mask := Bool × Bool × Bool × Bool
def holes (s : Sites) : Mask := (s.u == 0,s.a == 0,s.v == 0,s.b == 0)
def full : Mask := (false,false,false,false)
def vHole : Mask := (false,false,true,false)
def command (i : Fin 6) := [D,F,C,d,f,c][i.val]!
def policy (i j : Fin 6) (m : Mask) := if m == full then command i else command j
def tick (k r : Bool) (rule : Mask → Act) (s : Sites) := attempt k r s (rule (holes s))
def echo (k r : Bool) (rule : Mask → Act) (s : Sites) :=
  (holes s,allow k r s (rule (holes s)))
def boot (r : Bool) := seat r 9 10 r

-- Eight finite checkpoints suffice, since after four steps the pair of
-- machines is already periodic with period dividing four.
def traceRow : Bool → Act → Act → List Sites
  | false, D, _ => [⟨9,9,10,7⟩,⟨9,10,10,7⟩,⟨9,13,10,7⟩,⟨9,14,10,7⟩,⟨9,9,10,7⟩,⟨9,10,10,7⟩,⟨9,13,10,7⟩,⟨9,14,10,7⟩]
  | false, F, _ => [⟨9,9,10,7⟩,⟨9,9,10,7⟩,⟨9,9,10,7⟩,⟨9,9,10,7⟩,⟨9,9,10,7⟩,⟨9,9,10,7⟩,⟨9,9,10,7⟩,⟨9,9,10,7⟩]
  | false, C, _ => [⟨9,9,10,7⟩,⟨9,7,10,7⟩,⟨9,13,10,7⟩,⟨9,3,10,7⟩,⟨9,9,10,7⟩,⟨9,7,10,7⟩,⟨9,13,10,7⟩,⟨9,3,10,7⟩]
  | false, d, _ => [⟨9,9,10,7⟩,⟨10,9,10,7⟩,⟨13,9,10,7⟩,⟨14,9,10,7⟩,⟨9,9,10,7⟩,⟨10,9,10,7⟩,⟨13,9,10,7⟩,⟨14,9,10,7⟩]
  | false, f, D => [⟨9,9,10,7⟩,⟨9,9,0,7⟩,⟨9,9,0,7⟩,⟨9,9,0,7⟩,⟨9,9,0,7⟩,⟨9,9,0,7⟩,⟨9,9,0,7⟩,⟨9,9,0,7⟩]
  | false, f, F => [⟨9,9,10,7⟩,⟨9,9,0,7⟩,⟨9,9,0,7⟩,⟨9,9,0,7⟩,⟨9,9,0,7⟩,⟨9,9,0,7⟩,⟨9,9,0,7⟩,⟨9,9,0,7⟩]
  | false, f, C => [⟨9,9,10,7⟩,⟨9,9,0,7⟩,⟨9,7,0,7⟩,⟨9,13,0,7⟩,⟨9,3,0,7⟩,⟨9,9,0,7⟩,⟨9,7,0,7⟩,⟨9,13,0,7⟩]
  | false, f, d => [⟨9,9,10,7⟩,⟨9,9,0,7⟩,⟨9,9,0,7⟩,⟨9,9,0,7⟩,⟨9,9,0,7⟩,⟨9,9,0,7⟩,⟨9,9,0,7⟩,⟨9,9,0,7⟩]
  | false, f, f => [⟨9,9,10,7⟩,⟨9,9,0,7⟩,⟨9,9,14,7⟩,⟨9,9,14,7⟩,⟨9,9,14,7⟩,⟨9,9,14,7⟩,⟨9,9,14,7⟩,⟨9,9,14,7⟩]
  | false, f, c => [⟨9,9,10,7⟩,⟨9,9,0,7⟩,⟨7,9,0,7⟩,⟨13,9,0,7⟩,⟨3,9,0,7⟩,⟨9,9,0,7⟩,⟨7,9,0,7⟩,⟨13,9,0,7⟩]
  | false, c, _ => [⟨9,9,10,7⟩,⟨7,9,10,7⟩,⟨13,9,10,7⟩,⟨3,9,10,7⟩,⟨9,9,10,7⟩,⟨7,9,10,7⟩,⟨13,9,10,7⟩,⟨3,9,10,7⟩]
  | true, D, _ => [⟨9,13,10,3⟩,⟨9,10,10,3⟩,⟨9,9,10,3⟩,⟨9,14,10,3⟩,⟨9,13,10,3⟩,⟨9,10,10,3⟩,⟨9,9,10,3⟩,⟨9,14,10,3⟩]
  | true, F, _ => [⟨9,13,10,3⟩,⟨9,13,10,3⟩,⟨9,13,10,3⟩,⟨9,13,10,3⟩,⟨9,13,10,3⟩,⟨9,13,10,3⟩,⟨9,13,10,3⟩,⟨9,13,10,3⟩]
  | true, C, _ => [⟨9,13,10,3⟩,⟨9,3,10,3⟩,⟨9,9,10,3⟩,⟨9,7,10,3⟩,⟨9,13,10,3⟩,⟨9,3,10,3⟩,⟨9,9,10,3⟩,⟨9,7,10,3⟩]
  | true, d, _ => [⟨9,13,10,3⟩,⟨10,13,10,3⟩,⟨13,13,10,3⟩,⟨14,13,10,3⟩,⟨9,13,10,3⟩,⟨10,13,10,3⟩,⟨13,13,10,3⟩,⟨14,13,10,3⟩]
  | true, f, D => [⟨9,13,10,3⟩,⟨9,13,0,3⟩,⟨9,13,0,3⟩,⟨9,13,0,3⟩,⟨9,13,0,3⟩,⟨9,13,0,3⟩,⟨9,13,0,3⟩,⟨9,13,0,3⟩]
  | true, f, F => [⟨9,13,10,3⟩,⟨9,13,0,3⟩,⟨9,13,0,3⟩,⟨9,13,0,3⟩,⟨9,13,0,3⟩,⟨9,13,0,3⟩,⟨9,13,0,3⟩,⟨9,13,0,3⟩]
  | true, f, C => [⟨9,13,10,3⟩,⟨9,13,0,3⟩,⟨9,3,0,3⟩,⟨9,9,0,3⟩,⟨9,7,0,3⟩,⟨9,13,0,3⟩,⟨9,3,0,3⟩,⟨9,9,0,3⟩]
  | true, f, d => [⟨9,13,10,3⟩,⟨9,13,0,3⟩,⟨9,13,0,3⟩,⟨9,13,0,3⟩,⟨9,13,0,3⟩,⟨9,13,0,3⟩,⟨9,13,0,3⟩,⟨9,13,0,3⟩]
  | true, f, f => [⟨9,13,10,3⟩,⟨9,13,0,3⟩,⟨9,13,14,3⟩,⟨9,13,14,3⟩,⟨9,13,14,3⟩,⟨9,13,14,3⟩,⟨9,13,14,3⟩,⟨9,13,14,3⟩]
  | true, f, c => [⟨9,13,10,3⟩,⟨9,13,0,3⟩,⟨3,13,0,3⟩,⟨13,13,0,3⟩,⟨7,13,0,3⟩,⟨9,13,0,3⟩,⟨3,13,0,3⟩,⟨13,13,0,3⟩]
  | true, c, _ => [⟨9,13,10,3⟩,⟨3,13,10,3⟩,⟨13,13,10,3⟩,⟨7,13,10,3⟩,⟨9,13,10,3⟩,⟨3,13,10,3⟩,⟨13,13,10,3⟩,⟨7,13,10,3⟩]
def succ8 (n : Fin 8) : Fin 8 := [1,2,3,4,5,6,7,4][n.val]!
def sim (r : Bool) (i j : Fin 6) (n : Fin 8) :=
  (traceRow r (command i) (command j))[n.val]!
theorem start : ∀ r i j, sim r i j 0 = boot r := by decide +kernel
theorem finiteCheck : ∀ i j, ∀ n : Fin 8,
      let x := sim false i j n
      let y := sim true i j n
      (holes x = full ∨ holes x = vHole) ∧
      echo true false (policy i j) x = echo true true (policy i j) y ∧
      ∀ r, sim r i j (succ8 n) = tick true r (policy i j) (sim r i j n) := by decide +kernel

def ix : Nat → Fin 8
  | 0 => 0
  | n+1 => succ8 (ix n)

def evolve (r : Bool) (rule : Mask → Act) : Nat → Sites
  | 0 => boot r
  | n+1 => tick true r rule (evolve r rule n)

theorem codeExists (t : Act) : ∃ i, command i = t := by cases t <;> decide
def allClocks (r : Bool) := fun rule n => echo true r rule (evolve r rule n)
theorem noClock : allClocks false = allClocks true := by
  funext rule n
  obtain ⟨i,a⟩ := codeExists (rule full)
  obtain ⟨j,b⟩ := codeExists (rule vHole)
  have agree (r : Bool) (m : Nat) : rule (holes (sim r i j (ix m))) = policy i j (holes (sim r i j (ix m))) := by
    have h := finiteCheck i j (ix m)
    have e : holes (sim r i j (ix m)) = holes (sim false i j (ix m)) := by
      cases r
      · rfl
      · exact congrArg Prod.fst h.2.1.symm
    rw [e]
    rcases h.1 with t | t
    · rw [t,← a];rfl
    · rw [t,← b];rfl
  have run (r : Bool) (m : Nat) : evolve r rule m = sim r i j (ix m) := by
    induction m with
    | zero => exact (start r i j).symm
    | succ m ih =>
      rw [evolve,ix,(finiteCheck i j (ix m)).2.2 r,ih];unfold tick;rw [agree]
  have obs (r : Bool) : echo true r rule (evolve r rule n) =
      echo true r (policy i j) (sim r i j (ix n)) := by
    rw [run];unfold echo;rw [agree]
  exact (obs false).trans ((finiteCheck i j (ix n)).2.1.trans (obs true).symm)

def calibration (r : Bool) := allow true r (attempt true r (boot r) c) D
theorem bootAnswer : ∀ r, extendsNow (boot r) = r ∧ calibration r = r := by decide +kernel
theorem clockPrice :
    ¬ Reads allClocks id ∧ Reads (fun r => (allClocks r,calibration r)) id ∧
    ∀ (Z : Type) (tag : Bool → Z), Reads (fun r => (allClocks r,tag r)) id →
      tag false ≠ tag true := by
  have d : id false ≠ id true := by decide
  refine ⟨fun h => d ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h _ _ noClock),?_,?_⟩
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro i j h
    exact (by decide : ∀ i j, calibration i = calibration j →
      i = j) i j (congrArg Prod.snd h)
  · intro Z tag h e
    exact d ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h _ _ (Prod.ext noClock e))
