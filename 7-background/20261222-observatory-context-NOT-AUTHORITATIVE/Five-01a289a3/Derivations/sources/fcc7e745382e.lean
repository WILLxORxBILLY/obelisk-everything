import MediationSupport

/-! The four coordinate readings before summing. Use arbitrary
unnormalized changes of the scalar comparison that respect the central
return. No compulsory choice of a basis for unit arrows. -/
namespace Med
open Cross Cross.Phases Junction Lean.Grind
variable {M : Type} [IntModule M]
abbrev Read (M : Type) := K4 → M
def look (F : Tri M) (i : K4) := shift F 0 i (turn i) - F 0 i (turn i)
def total (p : Read M) := p 0 + p 1 + p 2 + p 3
def rebase (F : Tri M) (u : K4 → K4 → M) : Tri M :=
  fun i j k => F i j k + (u j k - u i k + u i j)
def evenMap (u : K4 → K4 → M) :=
  ∀ x y, u (halfTurn x) (halfTurn y) = u x y

theorem readFan (F : Tri M) : total (look F) = fan (shift F) - fan F := by
  simp only [total,look,fan,show turn 0 = 1 by rfl,show turn 1 = 2 by rfl,
    show turn 2 = 3 by rfl,show turn 3 = 0 by rfl]
  grind

theorem gaugeSum (F : Tri M) (u : K4 → K4 → M) :
    total (look (rebase F u)) = total (look F) := by
  rw [readFan,readFan,telescope,telescope]
  have q (a b c d) : delta (rebase F u) a b c d = delta F a b c d := by
    simp only [delta,rebase]
    grind
  simp only [sum4,q]

def adjust (d : Read M) (i j : K4) : M :=
  if i.val % 2 = 1 then 0 else
    if j-i = 0 then -d 0 else if j-i = 2 then d 1 else if j-i = 3 then d 1 + d 2 else 0

theorem stable (d : Read M) : evenMap (adjust d) := by
  have a : ∀ i, (halfTurn i).val % 2 = i.val % 2 := by decide
  have b : ∀ i j, halfTurn i - halfTurn j = i-j := by decide
  intro i j
  simp only [adjust,a,b]

theorem allChanges (F : Tri M) (d : Read M) (z : total d = 0) (i : K4) :
    look (rebase F (adjust d)) i = look F i + d i := by
  have v : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := (by decide : ∀ i : K4,
    i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3) i
  unfold total at z
  rcases v with g|g|g|g <;> subst i <;>
    simp [look,shift,turn,rebase,adjust] <;> grind

theorem orbit (F : Tri M) (p : Read M) :
    (∃ u, evenMap u ∧ look (rebase F u) = p) ↔ total p = total (look F) := by
  constructor
  · rintro ⟨u,_,rfl⟩
    exact gaugeSum F u
  · intro h
    let d := fun i => p i - look F i
    have z : total d = 0 := by
      unfold total at *
      simp only [d]
      grind
    refine ⟨adjust d,stable d,?_⟩
    funext i
    rw [allChanges F d z]
    unfold d
    grind

theorem centralRebase (F : Tri M) (a : shift (shift F) = F) (u : K4 → K4 → M)
    (h : evenMap u) : shift (shift (rebase F u)) = rebase F u := by
  have z : ∀ i, turn (turn i) = halfTurn i := by decide
  funext i j k
  have f : shift (shift F) i j k = F i j k := by rw [a]
  simp only [shift,z] at f
  unfold evenMap at h
  simp only [shift,rebase,z,h,f]

variable (S : Scale M) {t : Fin 2} (B : Box t) (s r : Bool)
theorem possible (p : Read M) :
    (∃ F, Compatible S B s r F ∧ shift (shift F) = F ∧ look F = p) ↔
      total p = S.f (8*(t.val : Int)) := by
  constructor
  · rintro ⟨F,h,_,rfl⟩
    rw [readFan,forced S B s r h]
  · intro h
    let F := cast S (route B s r)
    have a : Compatible S B s r F := fun _ _ _ _ => rfl
    obtain ⟨u,k,l⟩ := (orbit F p).mpr (by rw [readFan,forced S B s r a,h])
    have b := flip2 F (by
      intro x y z
      simp only [F,cast,fixedHalf B s r x y z])
    exact ⟨_,transfer S B s r a u (fun _ _ _ => rfl),centralRebase F b u k,l⟩

theorem conceal (i : K4) :
    ∃ F, Compatible S B s r F ∧ shift (shift F) = F ∧ ∀ j, j ≠ i → look F j = 0 := by
  let p := fun j => if j = i then S.f (8*(t.val : Int)) else 0
  have q : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := (by decide : ∀ i : K4,
    i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3) i
  have z : total p = S.f (8*(t.val : Int)) := by
    rcases q with g|g|g|g <;> simp [total,p,g] <;> grind
  obtain ⟨F,h,k,l⟩ := (possible S B s r p).mpr z
  exact ⟨F,h,k,fun j e => by rw [l]; simp [p,e]⟩
end Med
#print axioms Med.readFan
#print axioms Med.gaugeSum
#print axioms Med.stable
#print axioms Med.allChanges
#print axioms Med.orbit
#print axioms Med.centralRebase
#print axioms Med.possible
#print axioms Med.conceal
