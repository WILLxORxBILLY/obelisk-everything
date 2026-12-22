import Joint.Probe
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.BigOperators
namespace Directions
namespace Static
set_option maxHeartbeats 3500000
set_option maxRecDepth 4096
variable {V Y : Type} (s : Space V)
abbrev Site := {x // s.Q x = true}
abbrev pos (x y : Site s) := s.B x.val y.val = true
theorem back {x y : Site s} (h : pos s x y) : pos s y x :=
  (s.sym _ _).trans h
def third (x y : Site s) (h : pos s x y) : Site s :=
  ⟨s.add x.val y.val,by rw [s.pol,x.property,y.property,show s.B x.val y.val = true from h];rfl⟩
theorem cone (x y z : Site s) (h : pos s y z) :
    s.B x.val (third s y z h).val = (s.B x.val y.val ^^ s.B x.val z.val) :=
  bilR s _ _ _
theorem incident (x y : Site s) (h : pos s x y) : pos s x (third s x y h) := by
  unfold pos at *
  rw [cone,s.alt,h]; rfl

inductive Chain (x : Site s) : Site s → Prop where
  | base : Chain x x
  | extend {y z} : Chain x y → pos s y z → Chain x z

def Share (x y : Site s) := ∃ z, pos s x z ∧ pos s y z
theorem diameter (x y : Site s) (h : Chain s x y) :
    x = y ∨ pos s x y ∨ Share s x y := by
  induction h with
  | base => exact .inl rfl
  | @extend y z _ d ih =>
    rcases ih with rfl | a | ⟨m,a,b⟩
    · exact .inr (.inl d)
    · exact .inr (.inr ⟨y,a,back s d⟩)
    by_cases f : pos s x y
    · exact .inr (.inr ⟨y,f,back s d⟩)
    by_cases g : pos s z m
    · exact .inr (.inr ⟨m,a,g⟩)
    refine .inr (.inr ⟨third s y m b,?_,?_⟩)
    · have u := Bool.eq_false_iff.mpr f
      unfold pos at *
      rw [cone,u,a]; rfl
    · have u := Bool.eq_false_iff.mpr g
      have v := back s d
      unfold pos at *
      rw [cone,v,u]; rfl

/-- A positive certificate of a non-edge. -/
def Silent (x y : Site s) := ∃ z, ∃ h : pos s y z,
    pos s x z ∧ pos s x (third s y z h)

theorem positive_certificate (x y : Site s) (path : Chain s x y) (ne : x ≠ y) :
    ¬ pos s x y ↔ Silent s x y := by
  constructor
  · intro no
    rcases diameter s x y path with e|e|⟨z,a,b⟩
    · exact (ne e).elim
    · exact (no e).elim
    refine ⟨z,b,a,?_⟩
    unfold pos at *
    rw [cone,Bool.eq_false_iff.mpr no,a]; rfl
  · rintro ⟨z,h,a,b⟩ c
    unfold pos at *
    rw [cone,a,c] at b
    contradiction

variable (R : Y → Y → Prop) (f : Site s → Y)
def Keeps := (∀ a b, pos s a b → R (f a) (f b)) ∧
  (∀ a b (h : pos s a b) c, R (f c) (f a) → R (f c) (f b) → ¬ R (f c) (f (third s a b h)))

theorem reflection (k : Keeps s R f) (irrefl : ∀ u, ¬ R u u)
    (x y : Site s) (path : Chain s x y) :
    R (f x) (f y) ↔ pos s x y := by
  refine ⟨?_,k.1 _ _⟩
  intro p
  by_cases e : x = y
  · subst y; exact (irrefl _ p).elim
  apply Classical.byContradiction
  intro no
  obtain ⟨z,h,a,b⟩ := (positive_certificate s x y path e).mp no
  exact k.2 y z h x p (k.1 _ _ a) (k.1 _ _ b)

theorem automatic (t : Space Y) (g : Site s → Site t)
    (links : ∀ x y, pos s x y → pos t (g x) (g y))
    (lines : ∀ x y (h : pos s x y), g (third s x y h) = third t (g x) (g y) (links x y h)) :
    Keeps s (pos t) g := by
  refine ⟨links,?_⟩
  intro a b h c x y z
  rw [lines] at z
  unfold pos at x y z
  rw [cone,x,y] at z
  contradiction

theorem any_component (k : Keeps s R f) (irrefl : ∀ u, ¬ R u u)
    (connected : ∀ x y, Chain s x y) :
    Recover f (fun x y => pos s x y) := by
  rw [fibre]
  intro a b e
  funext y
  apply propext
  rw [← reflection s R f k irrefl a y (connected _ _),
      ← reflection s R f k irrefl b y (connected _ _),e]

theorem lossless {I : Type} [DecidableEq I] (F : Frame s I) (k : Keeps s R f)
    (irrefl : ∀ u, ¬ R u u) (connected : ∀ x y, Chain s x y) :
    Recover f id := by
  rw [fibre]
  intro a b e
  apply Subtype.ext
  apply F.sep
  intro j
  let y : Site s := ⟨F.e j,F.unit j⟩
  have w := congrFun ((fibre _ _).mp (any_component s R f k irrefl connected) a b e) y
  change (s.B a.val (F.e j) = true) = (s.B b.val (F.e j) = true) at w
  cases l : s.B a.val (F.e j) <;> cases m : s.B b.val (F.e j) <;> simp [l,m] at w ⊢

theorem complete_profile {I : Type} [Fintype I] (x : I → V) (r : V)
    (apex : ∀ i, s.B r (x i) = true)
    (clique : ∀ i j, i ≠ j → s.B (x i) (x j) = true) :
    Function.Surjective (fun a i => s.B a (x i)) := by
  classical
  intro p
  suffices h : ∀ S : Finset I, ∃ a, ∀ i ∈ S, s.B a (x i) = p i by
    obtain ⟨a,e⟩ := h Finset.univ
    exact ⟨a,funext fun i => e i (Finset.mem_univ _)⟩
  intro S
  induction S using Finset.induction_on with
  | empty => exact ⟨r,by simp⟩
  | @insert i S hi ih =>
    obtain ⟨a,e⟩ := ih
    by_cases h : s.B a (x i) = p i
    · exact ⟨a,by simpa only [Finset.forall_mem_insert] using And.intro h e⟩
    refine ⟨s.add (s.add a r) (x i),?_⟩
    rw [Finset.forall_mem_insert]
    constructor
    · rw [s.bil,s.bil,s.alt,apex]
      cases u : s.B a (x i) <;> cases v : p i <;> simp [u,v] at h ⊢
    · intro j hj
      have n : i ≠ j := by rintro rfl; contradiction
      rw [s.bil,s.bil,clique i j n,apex,e j hj]
      cases p j <;> rfl

theorem clique_bound {I : Type} [Fintype I] [Fintype V] (x : I → V) (r : V)
    (apex : ∀ i, s.B r (x i) = true)
    (clique : ∀ i j, i ≠ j → s.B (x i) (x j) = true) :
    2 ^ Fintype.card I ≤ Fintype.card V := by
  classical
  simpa only [Fintype.card_fun,Fintype.card_bool] using Fintype.card_le_of_surjective _ (complete_profile s x r apex clique)

def chosenTen (i : Fin 10) : Vec 10 :=
  ([1,189,33,49,317,537,61,71,279,589] : List (Vec 10))[i.val]!

theorem ten_lower :
    (∀ i, ts.Q (chosenTen i) = true ∧ ts.B 168 (chosenTen i) = true) ∧
    (∀ i j, i ≠ j → ts.B (chosenTen i) (chosenTen j) = true) ∧
    (∀ i j, i ≠ j → chosenTen i ≠ ts.add (chosenTen j) 168) := by
  decide +kernel

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms back
#print axioms cone
#print axioms incident
#print axioms diameter
#print axioms positive_certificate
#print axioms reflection
#print axioms automatic
#print axioms any_component
#print axioms lossless
#print axioms complete_profile
#print axioms clique_bound
#print axioms ten_lower
end Static
end Directions
