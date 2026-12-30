import Cap

namespace Passage.Promise.Cap
open Wrap
set_option autoImplicit false

variable {A : Family} {a b t : Nat} {R S : Type}

def CubeAt (A : Family) (a : Nat) :=
  ∀ (R : Type) [Fintype R] (Q : Domain a → R), A a R Q → Full Q Y

theorem unbounded_iff (closed : Closed A) :
    (∀ t, ∃ a, Hidden A a t) ↔ ∀ a, CubeAt A a := by
  constructor
  · exact fun h a => (cube_iff closed a).mpr (h _)
  · intro cubes t
    have lt : t < 2^t := Nat.lt_two_pow_self
    have le : t ≤ 2^(t+1) := by rw [pow_succ];omega
    exact downward ((cube_iff closed t).mp (cubes t)) le

theorem top (closed : Closed A) (fail : ¬ CubeAt A a) :
    ∃ c, c < 2^(a+1) ∧ ∀ t, Ever A t ↔ t ≤ c := by
  classical
  have no : ∃ n, ¬ Ever A n := ⟨_,(cube_iff closed a).not.mp fail⟩
  have first : Ever A 1 := by
    refine ⟨0,?_⟩
    intro R _ Q _
    let x : Domain 0 := ⟨0,sample (w:=0) (m:=0)
      (fun _ => false) (fun _ => false) (fun _ => false)⟩
    exact ⟨⟨fun _ => Y x,fun _ _ _ => Subsingleton.elim ..⟩, Q x,fun _ => ⟨x,rfl,rfl⟩⟩
  have p : 1 < Nat.find no := by
    by_contra! h
    exact Nat.find_spec no (downward first h)
  have q : Nat.find no ≤ 2^(a+1) := Nat.find_min' no ((cube_iff closed a).not.mp fail)
  refine ⟨Nat.find no - 1,by omega,fun t => ⟨?_,?_⟩⟩
  · intro yes
    by_contra! h
    exact Nat.find_spec no (downward yes (by omega))
  · intro h
    exact not_not.mp (Nat.find_min no (by omega))

/-- A list of allowed answer sets covering the whole panel.
    Unattained indices can be sent to arbitrary blocks. -/
def Fits (Q : Domain b → R) (blocks : R → Finset (Alphabet b)) : Prop :=
  ∀ x, Y x ∈ blocks (Q x)

def Covers (blocks : R → Finset (Alphabet b)) (t : Nat) : Prop :=
  ∀ w : Fin t → Alphabet b, ∃ r, ∀ i, w i ∈ blocks r

theorem necessary [Fintype R] (closed : Closed A) (e : Ever A t)
    (Q : Domain b → R) (ok : A b R Q)
    (blocks : R → Finset (Alphabet b)) (fitsQ : Fits Q blocks) : Covers blocks t := by
  obtain ⟨_,p⟩ := e
  intro w
  obtain ⟨r,g⟩ := prescribed closed p b R Q ok w
  refine ⟨r,fun i => ?_⟩
  obtain ⟨x,q,y⟩ := g i
  rw [← y,← q]
  exact fitsQ x

open Classical in
noncomputable def fibre (Q : Domain b → S) (r : S) : Finset (Alphabet b) :=
  Finset.univ.filter (fun y => ∃ x, Q x = r ∧ Y x = y)

theorem memFibre {Q : Domain b → S} {r : S} {y : Alphabet b} :
    y ∈ fibre Q r ↔ ∃ x, Q x = r ∧ Y x = y := by
  classical
  simp [fibre]

theorem small {Q : Domain b → S} (h : ¬ Big Q (t+1)) (r : S) :
    (fibre Q r).card ≤ t := by
  by_contra! more
  obtain ⟨i⟩ := Function.Embedding.nonempty_of_card_le
    (show Fintype.card (Fin (t+1)) ≤ Fintype.card (fibre Q r) by
      rw [Fintype.card_fin,Fintype.card_coe]; exact more)
  exact h ⟨i.trans (Function.Embedding.subtype _),r,fun j => memFibre.mp (i j).property⟩

theorem chooseBlock (blocks : R → Finset (Alphabet b)) (cover : Covers blocks t)
    (L : Finset (Alphabet b)) (le : L.card ≤ t) :
    ∃ r, ∀ y ∈ L, y ∈ blocks r := by
  classical
  obtain ⟨i⟩ := Function.Embedding.nonempty_of_card_le
    (show Fintype.card L ≤ Fintype.card (Fin t) by simpa using le)
  let w := Function.extend i (fun y : L => y.val) (fun _ _ => false)
  obtain ⟨r,h⟩ := cover w
  refine ⟨r,fun y hy => ?_⟩
  have e : w (i ⟨y,hy⟩) = y := i.injective.extend_apply _ _ _
  exact e ▸ h (i ⟨y,hy⟩)

def Lookup (A : Family) := ∀ a (R S : Type) [Fintype R] [Fintype S]
    (Q : Domain a → S), A a S Q → ∀ d : S → R, A a R (d ∘ Q)

theorem realization [Fintype R] (closed : Closed A) (lookup : Lookup A)
    (e : Ever A t) (last : ¬ Hidden A b (t+1)) (blocks : R → Finset (Alphabet b)) :
    (∃ Q, A b R Q ∧ Fits Q blocks) ↔ Covers blocks t := by
  constructor
  · rintro ⟨Q,ok,p⟩
    exact necessary closed e Q ok blocks p
  · intro cover
    unfold Hidden at last
    push Not at last
    obtain ⟨S,inst,Q,q,m⟩ := last
    choose d hd using fun r => chooseBlock blocks cover (fibre Q r) (small m r)
    exact ⟨_,lookup b R S Q q d,fun x => hd _ _ (memFibre.mpr ⟨x,rfl,rfl⟩)⟩

#print axioms unbounded_iff
#print axioms top
#print axioms necessary
#print axioms small
#print axioms chooseBlock
#print axioms realization
end Passage.Promise.Cap
