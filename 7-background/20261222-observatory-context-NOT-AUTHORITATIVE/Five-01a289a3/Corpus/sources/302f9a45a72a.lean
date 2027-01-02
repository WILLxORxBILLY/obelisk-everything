import Obelisk.Readings.OddPersistence
import ObeliskV6.Bridges.ReturnRecovery

/-!
# Three visible tests force the regular four-slot return

**Stated choice.** The sixteen states carry a reusable cancellative
history product over visible XOR. The marked writes act by right
multiplication in the blank chart. Assume the return persistence and
order tests. Only the success verdict of the direct-versus-composed
decoder must respect the implementable visible maps.
-/
namespace ObeliskV6.Bridges.VisibleReturn
open ReturnRecovery Obelisk.Readings.OddPersistence
open Privilege LocalTest
set_option maxHeartbeats 5000000
abbrev State16 := V × V
def letter (i : V) : State16 := (i,0)
def live (i j k : V) := i ≠ 0 ∧ j ≠ 0 ∧ k ≠ 0 ∧ i ≠ j ∧ i ≠ k ∧ j ≠ k
instance (i j k : V) : Decidable (live i j k) := by unfold live; infer_instance

structure Reusable (m : State16 → State16 → State16) (E : Edges 4) : Prop where
  assoc : ∀ x y z, m (m x y) z = m x (m y z)
  left : ∀ x, m (letter 0) x = x
  right : ∀ x, m x (letter 0) = x
  lc : ∀ x y z, m x y = m x z → y = z
  rc : ∀ x y z, m x z = m y z → x = y
  proj : ∀ x y, (m x y).1 = x.1 ^^^ y.1
  step : ∀ i j, i ≠ j → ∀ x, m (i,x) (letter (i ^^^ j)) = (j,E i j x)
  chart : Chart E
  tests : Tests E

variable {m : State16 → State16 → State16} {E : Edges 4}
local infixl:70 " ⋆ " => m
local notation "L" => letter
local notation "idle16" => letter 0
def sq (m : State16 → State16 → State16) (i : V) := m (letter i) (letter i)
def tri (m : State16 → State16 → State16) (i j k : V) :=
  m (m (letter i) (letter j)) (letter k)

private theorem four (a b c x y : State16)
    (u : a.1 = b.1) (v : a.1 = c.1) (w : a.1 = x.1) (z : a.1 = y.1)
    (p : a ≠ b) (q : a ≠ c) (r : b ≠ c)
    (s : x ≠ a ∧ x ≠ b ∧ x ≠ c) (t : y ≠ a ∧ y ≠ b ∧ y ≠ c) : x = y := by
  apply Prod.ext (w.symm.trans z)
  apply shared a.2 b.2 c.2 <;> grind

private theorem xorFacts : ∀ i j k, live i j k → i ^^^ k = j ∧ j ^^^ k = i := by decide
private theorem zero : ∀ i : V, i ^^^ 0 = i ∧ 0 ^^^ i = i ∧ i ^^^ i = 0 := by decide
private theorem repeat_ne (h : Reusable m E) (i : V) (a : i ≠ 0) : sq m i ≠ idle16 := by
  have z := (endpoint _ _).mp (h.tests.two 0 i a.symm 0)
  rw [h.chart.blank] at z
  have p := h.step i 0 a 0
  rw [(zero i).1] at p
  exact fun he => z (congrArg Prod.snd (p.symm.trans he))

private theorem rows (h : Reusable m E) (i j k : V) (d : live i j k) :
    tri m i j k ≠ idle16 ∧ L i ⋆ L j ≠ L j ⋆ L i := by
  obtain ⟨a,b⟩ := xorFacts i j k d
  obtain ⟨u,v,w,l,p,q⟩ := d
  have x := h.step i k p 0
  have y := h.step j k q 0
  have z := h.step k 0 w (E i k 0)
  rw [a] at x
  rw [b] at y
  rw [(zero k).1] at z
  have tri0 := (endpoint _ _).mp (h.tests.three 0 i k u.symm w.symm p 0)
  have ord := (endpoint _ _).mp (h.tests.order 0 i j k u.symm v.symm w.symm l p q 0)
  simp only [h.chart.blank] at tri0 ord
  change L i ⋆ L j = _ at x
  change L j ⋆ L i = _ at y
  unfold tri
  rw [x,y,z]
  exact ⟨fun he => tri0 (congrArg Prod.snd he),fun he => ord (congrArg Prod.snd he)⟩

def AllPass (m : State16 → State16 → State16) :=
  ∀ i j k, live i j k → m (L i) (L j) ≠ L k

theorem visible (h : Reusable m E) (P : V → V → Prop) (law : VisibleRule P)
    (reads : ∀ i j k, live i j k → (test m (L i) (L j) (L k) ↔ P i j)) :
    AllPass m := by
  have a := repeat_ne h 1 (by decide)
  have b := repeat_ne h 2 (by decide)
  have c := repeat_ne h 3 (by decide)
  have r := rows h 1 2 3 (by decide)
  have one := atLeastOne m (L 1) (L 2) (L 3) idle16 h.assoc h.left h.rc a b c
    (fun eq => a (h.lc _ _ _ (eq.trans (h.right _).symm))) r.2 r.1 (rows h 1 3 2 (by decide)).1
  have pass := three m _ _ _ P law (reads 1 2 3 (by decide)) (reads 1 3 2 (by decide))
    (reads 2 3 1 (by decide)) one
  simp only [test,Can,criterion] at pass
  intro i j k d
  have cases6 : ∀ x y z, live x y z →
      (x=1 ∧ y=2 ∧ z=3) ∨ (x=1 ∧ y=3 ∧ z=2) ∨ (x=2 ∧ y=1 ∧ z=3) ∨
      (x=2 ∧ y=3 ∧ z=1) ∨ (x=3 ∧ y=1 ∧ z=2) ∨ (x=3 ∧ y=2 ∧ z=1) := by decide
  have options := cases6 i j k d
  grind only

private theorem avoid (h : Reusable m E) (p : AllPass m) (i j k : V) (d : live i j k) :
    tri m i j k ≠ sq m i ∧ tri m i j k ≠ sq m k := by
  have t : live j k i := by unfold live at *; grind
  exact ⟨fun x => p j k i t (h.lc _ _ _ ((h.assoc _ _ _).symm.trans x)),
    fun x => p i j k d (h.rc _ _ _ x)⟩

private theorem sq0 (h : Reusable m E) (i : V) : (sq m i).1 = 0 :=
  (h.proj _ _).trans (zero i).2.2
private theorem tri0 (h : Reusable m E) (i j k : V) (d : live i j k) :
    (tri m i j k).1 = 0 := by
  have w : ∀ i j k, live i j k → (i ^^^ j) ^^^ k = 0 := by decide
  unfold tri
  rw [h.proj,h.proj]
  exact w i j k d

private theorem equal_two (h : Reusable m E) (p : AllPass m) (i j k : V) (d : live i j k)
    (eq : sq m i = sq m j) : sq m i = sq m k := by
  have t : live j i k := by unfold live at *; grind
  have a := rows h i j k d
  have b := rows h j i k t
  have u := avoid h p i j k d
  have v := avoid h p j i k t
  have ni := repeat_ne h i d.1
  have nk := repeat_ne h k d.2.2.1
  exact four idle16 (tri m i j k) (tri m j i k) _ _ (tri0 h i j k d).symm (tri0 h j i k t).symm
    (sq0 h i).symm (sq0 h k).symm a.1.symm b.1.symm (fun he => a.2 (h.rc _ _ _ he))
    ⟨ni,u.1.symm,fun e => v.1 (e.symm.trans eq)⟩ ⟨nk,u.2.symm,v.2.symm⟩

private theorem middle (h : Reusable m E) (p : AllPass m) (i j k : V) (d : live i j k)
    (x : sq m i ≠ sq m j) (y : sq m i ≠ sq m k) (z : sq m j ≠ sq m k) :
    tri m i j k = sq m j :=
  four idle16 (sq m i) (sq m k) _ _ (sq0 h i).symm (sq0 h k).symm (tri0 h i j k d).symm
    (sq0 h j).symm (repeat_ne h i d.1).symm (repeat_ne h k d.2.2.1).symm y
    ⟨(rows h i j k d).1,avoid h p i j k d⟩ ⟨repeat_ne h j d.2.1,x.symm,z⟩

-- In the fibre of b, left and right translation by b each use four
-- slots. Once b A² = C² b, the fourth slot forces b C² = A² b.
private theorem fourth_slot (h : Reusable m E) (p : AllPass m)
    (x : sq m 1 ≠ sq m 2) (y : sq m 1 ≠ sq m 3) (z : sq m 2 ≠ sq m 3) :
    False := by
  let a := L 1
  let b := L 2
  let c := L 3
  let A := sq m 1
  let B := sq m 2
  let C := sq m 3
  have u : a ⋆ b ⋆ c = B := middle h p 1 2 3 (by decide) x y z
  have v : b ⋆ c ⋆ a = C := middle h p 2 3 1 (by decide) z x.symm y.symm
  have w : c ⋆ a ⋆ b = A := middle h p 3 1 2 (by decide) y.symm z.symm x
  have turn : b ⋆ A = C ⋆ b := by rw [← w,← v, h.assoc b c a, h.assoc b (c ⋆ a) b]
  have self (d : State16) : d ⋆ (d ⋆ d) = d ⋆ d ⋆ d := (h.assoc _ _ _).symm
  have nb := repeat_ne h 2 (by decide)
  have na := repeat_ne h 1 (by decide)
  have nc := repeat_ne h 3 (by decide)
  have rev : b ⋆ C = A ⋆ b := by
    have f (i) : b.1 = (b ⋆ sq m i).1 := by rw [h.proj,sq0 h,(zero _).1]
    have g : b.1 = (A ⋆ b).1 := by unfold A; rw [h.proj,sq0 h,(zero _).2.1]
    have n (i) (ne : sq m i ≠ idle16) : b ≠ b ⋆ sq m i :=
      fun he => ne (h.lc _ _ _ (he.symm.trans (h.right b).symm))
    refine four b (b ⋆ B) (b ⋆ A) _ _ (f 2) (f 1) (f 3) g (n 2 nb) (n 1 na)
      (fun he => x (h.lc _ _ _ he.symm))
      ⟨(n 3 nc).symm,fun he => z (h.lc _ _ _ he.symm),fun he => y (h.lc _ _ _ he.symm)⟩ ?_
    have bb : b ⋆ B = B ⋆ b := self b
    rw [turn,bb]
    exact ⟨fun he => na (h.rc _ _ _ (he.trans (h.left b).symm)),
      fun he => x (h.rc _ _ _ he),fun he => y (h.rc _ _ _ he)⟩
  have comm : A ⋆ B = B ⋆ A := by
    change A ⋆ (b ⋆ b) = b ⋆ b ⋆ A
    rw [← h.assoc,← rev,h.assoc,← turn,← h.assoc]
  have slide : A ⋆ (a ⋆ b ⋆ c) = a ⋆ b ⋆ c ⋆ C := by
    have aa : a ⋆ A = A ⋆ a := self a
    have cc : c ⋆ C = C ⋆ c := self c
    rw [← h.assoc A,← h.assoc A,← aa,h.assoc a A,← rev,← h.assoc a b C,
      h.assoc (a ⋆ b) C,← cc,← h.assoc]
  rw [u,comm] at slide
  exact y (h.lc _ _ _ slide)

theorem squares (h : Reusable m E) (p : AllPass m) :
    sq m 1 = sq m 2 ∧ sq m 1 = sq m 3 := by
  by_cases x : sq m 1 = sq m 2
  · exact ⟨x,equal_two h p 1 2 3 (by decide) x⟩
  by_cases y : sq m 1 = sq m 3
  · exact ⟨equal_two h p 1 3 2 (by decide) y,y⟩
  by_cases z : sq m 2 = sq m 3
  · exact False.elim (x (equal_two h p 2 3 1 (by decide) z).symm)
  exact False.elim (fourth_slot h p x y z)

theorem regular (h : Reusable m E) (p : AllPass m) : Regular E := by
  have a := squares h p
  have f (i : V) (n : i ≠ 0) : sq m i = sq m 1 := by
    have q : i = 1 ∨ i = 2 ∨ i = 3 := (by decide : ∀ j : V, j ≠ 0 → j=1 ∨ j=2 ∨ j=3) i n
    rcases q with rfl|rfl|rfl
    · rfl
    · exact a.1.symm
    · exact a.2.symm
  have rep (i j : V) (ij : i ≠ j) (x : V) :
      (i,E j i (E i j x)) = (i,x) ⋆ sq m 1 := by
    have bit : ∀ i j : V, i ≠ j → i ^^^ j ≠ 0 ∧ i ^^^ j = j ^^^ i := by decide
    obtain ⟨n,r⟩ := bit i j ij
    rw [← f _ n]
    unfold sq
    rw [← h.assoc,h.step i j ij,r,h.step j i ij.symm]
  apply common_regular h.chart h.tests
  intro i j k ij ik x
  exact congrArg Prod.snd ((rep i j ij x).trans (rep i k ik x).symm)

theorem no_hidden_order (h : Reusable m E) (P : V → V → Prop) (law : VisibleRule P)
    (reads : ∀ i j k, live i j k → (test m (L i) (L j) (L k) ↔ P i j)) :
    AllPass m ∧ Common E ∧ Regular E ∧ Full E := by
  have p := visible h P law reads
  have r := regular h p
  exact ⟨p,(classification h.chart h.tests).2.1.mpr r,r,regular_full r⟩


def marked (x y : State16) : State16 :=
  (x.1 ^^^ y.1, (x.2 ^^^ y.2) ^^^ (if y.1 = 0 then 0 else shift x.1 (x.1 ^^^ y.1)))

theorem marked_witness : Reusable marked model ∧ VisibleRule (fun _ _ => True) ∧
    ∀ i j k, live i j k → (test marked (L i) (L j) (L k) ↔ True) := by
  refine ⟨⟨?_,?_,?_,?_,?_,?_,?_,model_tests.1,model_tests.2.1⟩,
    ⟨fun _ _ => Iff.rfl,fun _ _ _ _ _ _ => Iff.rfl⟩,?_⟩
  all_goals try simp only [test,Can,criterion]
  all_goals try simp only [State16,Prod.forall]
  all_goals decide +kernel
end ObeliskV6.Bridges.VisibleReturn
