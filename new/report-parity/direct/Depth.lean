import ByDepthExists
import Seed
import LocalSplit

/-! Compare the actual four trees simultaneously in the original one-pair
syntax and in the framework's complete-run semantics. -/
namespace Direct
open TwoIsForced
set_option autoImplicit false

def A : Th := .made .x .y
def B : Th := .made .y .x
def C : Th := .made .x (.made .x B)
def D : Th := .made .y (.made .y A)

def Test (R : Reading) := R.say A = R.say C ∧ R.say B = R.say D

theorem positive : Made A ∧ Made B ∧ Made C ∧ Made D := by
  have a : Made A := .fire _ _ .x .y (by decide)
  have b : Made B := .fire _ _ .y .x (by decide)
  exact ⟨a,b,.fire _ _ .x (.fire _ _ .x b (by decide)) (by decide),
    .fire _ _ .y (.fire _ _ .y a (by decide)) (by decide)⟩

theorem split : A ≠ C ∧ B ≠ D ∧ ¬ Test Origin.record ∧
    Test signReading ∧ Test signAndMade ∧ Test firstOfAll ∧
    signReading.say A ≠ signReading.say B := by
  have a : A ≠ C := by intro e; cases e
  have b : B ≠ D := by intro e; cases e
  exact ⟨a,b,fun p => a p.1,⟨rfl,rfl⟩,⟨rfl,rfl⟩,⟨rfl,rfl⟩,
    fun e => Bool.noConfusion (congrArg Prod.snd e)⟩

theorem original_count : byThrees.KeepsSecond ∧
    byThrees.say A = (M.z,(1 : Fin 3)) ∧ byThrees.say C = (M.z,(0 : Fin 3)) ∧
    byThrees.say B = (M.z,(1 : Fin 3)) ∧ byThrees.say D = (M.z,(0 : Fin 3)) ∧
    byThrees.say A ≠ byThrees.say C ∧ byThrees.say B ≠ byThrees.say D := by
  have n : (1 : Fin 3) ≠ 0 := by decide
  exact ⟨without_the_turn.1,rfl,rfl,rfl,rfl,
    fun p => n (congrArg Prod.snd p),fun p => n (congrArg Prod.snd p)⟩

theorem reversible : Seed.read.say A = (M.z,(1 : Fin 3)) ∧
    Seed.read.say C = (M.z,(2 : Fin 3)) ∧ Seed.read.say B = (M.z,(2 : Fin 3)) ∧
    Seed.read.say D = (M.z,(1 : Fin 3)) ∧
    Seed.read.say A ≠ Seed.read.say C ∧ Seed.read.say B ≠ Seed.read.say D := by
  have n : (1 : Fin 3) ≠ 2 := by decide
  exact ⟨rfl,rfl,rfl,rfl,fun p => n (congrArg Prod.snd p),fun p => n (congrArg Prod.snd p.symm)⟩

def start : List (Bool × Bool) := [(true,false),(false,true)]
def item : Th → ByDepth.Item
  | .x => .start 0
  | .y => .start 1
  | .made a b => .made (item a) (item b)

def bits : M → Bool × Bool
  | .x => (true,false)
  | .y => (false,true)
  | .z => (true,true)

open ByDepth
theorem agrees (w : Th) (h : Made w) :
    Good add1 B1 start (item w) ∧ ByDepth.mean add1 start (item w) = bits (TwoIsForced.mean w) := by
  induction h with
  | x => exact ⟨show 0 < start.length by decide,rfl⟩
  | y => exact ⟨show 1 < start.length by decide,rfl⟩
  | fire u v _ _ n p q =>
    have k : ∀ i j, i ≠ j → B1 (bits i) (bits j) = true ∧
        add1 (bits i) (bits j) = bits (third i j) := by
      intro i j; cases i <;> cases j <;> decide
    simp only [item, Good, ByDepth.mean, TwoIsForced.mean, p.2,q.2]
    exact ⟨⟨p.1,q.1,(k _ _ n).1⟩,(k _ _ n).2⟩

theorem depth_eq (w : Th) : depth (item w) = Origin.depth w := by
  induction w with
  | x | y => rfl
  | made u v i j => simp only [depth,item,Origin.depth,i,j]

theorem exists_run : ∃ h, Run add1 B1 start h ∧ Complete add1 B1 start h :=
  complete_run_exists_iff.mpr ⟨0,1,by decide,by decide,rfl⟩

theorem coexist (h : Nat → Item × Item) (r : Run add1 B1 start h)
    (c : Complete add1 B1 start h) :
    ∃ t, present start h t (item A) ∧ present start h t (item B) ∧
      present start h t (item C) ∧ present start h t (item D) := by
  have occurs (w : Th) (m : Made w) := (same_in_every_order h r c _).mpr (agrees w m).1
  obtain ⟨a,b,u,v⟩ := positive
  obtain ⟨i,p⟩ := occurs A a
  obtain ⟨j,q⟩ := occurs B b
  obtain ⟨k,s⟩ := occurs C u
  obtain ⟨l,t⟩ := occurs D v
  exact ⟨i+j+k+l,stays h _ i _ (by omega) p,stays h _ j _ (by omega) q,
    stays h _ k _ (by omega) s,stays h _ l _ (by omega) t⟩

theorem cut (n : Nat) :
    (item A ∈ upTo add1 B1 start n ↔ 1 ≤ n) ∧
    (item B ∈ upTo add1 B1 start n ↔ 1 ≤ n) ∧
    (item C ∈ upTo add1 B1 start n ↔ 3 ≤ n) ∧
    (item D ∈ upTo add1 B1 start n ↔ 3 ≤ n) := by
  have p (w : Th) (m : Made w) : item w ∈ upTo add1 B1 start n ↔ depth (item w) ≤ n := by
    rw [upTo_iff]; exact ⟨And.right,fun l => ⟨(agrees w m).1,l⟩⟩
  obtain ⟨a,b,u,v⟩ := positive
  exact ⟨p A a,p B b,p C u,p D v⟩

/-- The previous six-state bit is exactly membership in the original
depth-one construction list. -/
theorem bit_is_original (w : Th) (m : Made w) :
    (LocalSplit.read.say w).2 = true ↔ item w ∈ upTo add1 B1 start 1 := by
  rw [LocalSplit.marker w m,upTo_iff,depth_eq]
  refine ⟨?_,?_⟩
  · intro e
    exact ⟨(agrees w m).1,by rcases e with rfl|rfl|rfl|rfl <;> decide⟩
  · rintro ⟨_,d⟩
    cases m with
    | x => exact .inl rfl
    | y => exact .inr (.inl rfl)
    | fire u v _ _ e =>
      cases u <;> cases v <;> first | contradiction | exact .inr (.inr (.inl rfl)) |
        exact .inr (.inr (.inr rfl)) | (simp [Origin.depth] at d; omega)

theorem direct_failure :
    LocalSplit.read.say A ≠ LocalSplit.read.say C ∧ LocalSplit.read.say B ≠ LocalSplit.read.say D :=
  ⟨fun e => Bool.noConfusion (congrArg Prod.snd e),fun e => Bool.noConfusion (congrArg Prod.snd e)⟩

#print axioms positive
#print axioms split
#print axioms original_count
#print axioms reversible
#print axioms agrees
#print axioms depth_eq
#print axioms exists_run
#print axioms coexist
#print axioms cut
#print axioms bit_is_original
#print axioms direct_failure
end Direct
