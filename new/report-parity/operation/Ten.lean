import Data

namespace Ten
open OnlyThoseTwo OnlyThoseTwo.Thing Fair Together FiveSpace
set_option autoImplicit false

-- Left masks are distinct and serve as common position tags.
def delta (i : Nat) := ((initial.find? fun z => z.1 == i).getD (0,0)).2 ^^^ i
def changeAt (i : Nat) (x : V) := frame.add x (code (delta i))
def left (z : Z) : Thing V := start (code z.1) z.1
def companion (z : Z) : Thing V := start (code z.2) z.1
def first := initial.map left
def second := initial.map companion

theorem inverse : Same changeAt := fun _ _ => frame.back _ _

theorem paired (z : Z) (h : z ∈ initial) : swap changeAt (left z) = companion z := by
  have checks : ∀ z ∈ initial, z.1 ^^^ delta z.1 = z.2 := by
    simp only [initial,List.mem_cons,List.not_mem_nil,or_false]
    intro a ha
    rcases ha with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> rfl
  rw [left,swap,changeAt,sum,checks z h];rfl

theorem mapped : first.map (swap changeAt) = second := by
  rw [first,second,List.map_map]
  exact List.map_congr_left paired

theorem common_edge : ∃ u ∈ first, ∃ v ∈ first, both frame changeAt u v := by
  exact ⟨left (4,4),List.mem_cons_self,left (8,2),
    List.mem_cons_of_mem _ List.mem_cons_self,rfl,rfl⟩

def totalMask (xs : List Nat) := xs.foldl (· ^^^ ·) 0

theorem totals : totalMask (initial.map Prod.fst) = 31 ∧
    totalMask (initial.map Prod.snd) = 0 ∧
    (edges.all fun a => !(B (code 31) (code a)) && !(B (code 0) (code a))) = true :=
  by decide +kernel

theorem allCuts : ((List.range 32).all fun c =>
    !(weight (code c)) ||
    (weight (times (code c) (code 31)) && !weight (times (code c) (code 0)))) = true :=
  by decide +kernel

theorem full {p : Nat → Rec V} (r : p 0 = first) (c : ClosedBoth frame changeAt p) :
    ∀ x ∈ edges, ∀ y ∈ edges, Joint frame changeAt p (code x) (code y) := by
  have seed (z) (hz : z ∈ initial) : meanPair changeAt p z :=
    ⟨left z,⟨0,by rw [r]; exact List.mem_map_of_mem hz⟩,rfl,by rw [paired z hz];rfl⟩
  intro x a y b
  exact checked c initial steps goal seed covered (x,y)
    (List.mem_flatMap.mpr ⟨x,a,List.mem_map.mpr ⟨y,b,rfl⟩⟩)

def Rich (p : Nat → Rec V) :=
  ∀ u, Occurs p u → ∀ x ∈ edges, ∀ y ∈ edges,
    B (mean frame u) (code x) = true →
    B (mean frame (swap changeAt u)) (code y) = true →
    ∀ n : Nat, ∃ w i j, n ≤ i ∧ n ≤ j ∧ mean frame w = code x ∧
      mean frame (swap changeAt w) = code y ∧
      p (i+1) = made u w :: p i ∧ p (j+1) = made w u :: p j

theorem rich_runs {L : Law V} (two : OnlyTwo L) (mg : ByMeaning frame L)
    (nn : NoNames frame L) (act : Acts frame L) :
    ∃ p, p 0 = first ∧ right changeAt p 0 = second ∧
      Runs frame L p ∧ Runs frame L (right changeAt p) ∧
      (∀ x ∈ edges, ∀ y ∈ edges, Joint frame changeAt p (code x) (code y)) ∧ Rich p := by
  obtain ⟨p,r,h,k,c⟩ := synchronize frame changeAt two mg nn act inverse common_edge
  have cl : ClosedBoth frame changeAt p := c
  have no : ∀ a b, made a b ∉ p 0 := by
    rw [r];intro a b m
    obtain ⟨z,_,eq⟩ := List.mem_map.mp m
    cases eq
  refine ⟨p,r,by rw [right,r,mapped],h,k,full r cl,?_⟩
  intro u hu x hx y hy l m n
  exact again h no cl hu (full r cl _ hx _ hy) l m n

-- Non-vacuity. Permission everywhere. Actual acts still require the
-- original comparison to be positive, both operands present and a fresh tree.
theorem witness : ∃ p, p 0 = first ∧ right changeAt p 0 = second ∧
    Runs frame (fun _ _ _ => True) p ∧ Runs frame (fun _ _ _ => True) (right changeAt p) ∧
    (∀ x ∈ edges, ∀ y ∈ edges, Joint frame changeAt p (code x) (code y)) ∧ Rich p := by
  apply rich_runs
  · intro;intros;trivial
  · intro;intros;trivial
  · intro;intros;trivial
  · exact ⟨first,left (4,4),left (8,2),rfl,trivial⟩

#print axioms inverse
#print axioms paired
#print axioms mapped
#print axioms common_edge
#print axioms totals
#print axioms allCuts
#print axioms full
#print axioms rich_runs
#print axioms witness
end Ten
