import CrossingResult

/-! Study of arbitrary scalar supports on the registered outside cyclic
intersection. The only local input is the module differential, together
with simultaneous change of the homogeneous origin. -/
namespace Med
open Cross Cross.Phases Junction Lean.Grind
variable {M : Type} [IntModule M] (S : Scale M)
abbrev Tri (M : Type) := K4 → K4 → K4 → M

def delta (F : Tri M) (a b c d : K4) :=
  F b c d - F a c d + F a b d - F a b c

def fan (F : Tri M) := F 0 0 1 + F 0 1 2 + F 0 2 3 + F 0 3 0
def shift (F : Tri M) : Tri M := fun a b c => F (turn a) (turn b) (turn c)
def sum4 (F : Tri M) :=
  delta F 0 1 1 2 + delta F 0 1 2 3 + delta F 0 1 3 0 + delta F 0 1 0 1

theorem telescope (F : Tri M) : fan (shift F) - fan F = sum4 F := by
  simp only [fan,shift,sum4,delta,show turn 0 = 1 by rfl,show turn 1 = 2 by rfl,
    show turn 2 = 3 by rfl,show turn 3 = 0 by rfl]
  grind

def cast (F : Obj) : Tri M := fun a b c => S.f (2 * F a b c)
theorem castDelta (F : Obj) (a b c d : K4) :
    delta (cast S F) a b c d = S.f (2 * df F a b c d) := by
  unfold delta cast df
  rw [Int.mul_sub,Int.mul_add,Int.mul_sub,Phases.sub S,S.add,Phases.sub S]

theorem translate (F : Obj) :
    sum4 (cast S F) = S.f (2 * traceCycle F) := by
  unfold sum4 traceCycle
  simp only [castDelta,Int.mul_add,S.add]

variable {t : Fin 2} (B : Box t) (s r : Bool)
def Compatible (F : Tri M) := ∀ a b c d,
  delta F a b c d = delta (cast S (route B s r)) a b c d

theorem forced {F : Tri M} (h : Compatible S B s r F) :
    fan (shift F) - fan F = S.f (8*(t.val : Int)) := by
  rw [telescope]
  have eq : sum4 F = sum4 (cast S (route B s r)) := by unfold Compatible at h; simp only [sum4,h]
  rw [eq,translate]
  obtain ⟨p,e⟩ := (square B s r).1
  have u := (squareFormula (fixedHalf B s r) e).symm.trans ((square B s r).2 p e)
  apply eqMap
  unfold Cross.Zero
  omega

theorem transfer {F H : Tri M} (h : Compatible S B s r F)
    (u : K4 → K4 → M) (a : ∀ i j k, H i j k = F i j k + (u j k - u i k + u i j)) :
    Compatible S B s r H := by
  intro i j k l
  rw [← h]
  simp only [delta,a]
  grind

theorem value (h : t = 0) : S.f (8*(t.val : Int)) = 0 := by
  subst t
  exact S.turns 0 rfl

theorem detected : S.f (8*(t.val : Int)) ≠ 0 ↔ t = 1 := by
  constructor
  · intro h
    have e : t ≠ 0 := fun k => h (value S k)
    omega
  · rintro rfl
    exact S.half

theorem shiftOK {F : Tri M} (h : Compatible S B s r F) :
    Compatible S B s r (shift F) := by
  intro a b c d
  change delta F (turn a) (turn b) (turn c) (turn d) = _
  rw [h,castDelta,castDelta]
  have p := exactOverlap (B.distinct s r) (B.distinct (!s) r).symm
    (B.sides s) (B.leg s r) (back B (!s) r)
  have i := p (turn a) (turn b) (turn c) (turn d)
  have j := p a b c d
  have st : ∀ x y, turn x - turn y = x-y := by decide
  simp only [st] at i
  apply eqMap
  unfold Cross.Zero route
  omega
end Med
#print axioms Med.telescope
#print axioms Med.castDelta
#print axioms Med.translate
#print axioms Med.forced
#print axioms Med.transfer
#print axioms Med.value
#print axioms Med.detected
#print axioms Med.shiftOK
