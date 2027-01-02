import Return
namespace Borrow
open Separate Separate.Site
open Obelisk.Readings.MixedWrites.Persistent (V F)
set_option maxHeartbeats 6000000
set_option maxRecDepth 6000

def takeBack (k : Law) (s : Board) (g : Act) := fire k (fire k (fire k s g) g) g
theorem takeBackFormula (k : Law) (s : Board) (g : Act) (ok : safe g) :
    takeBack k s g = Separate.set s g.dst (rewind k (s g.dst) (cmd (view s) g)) := by
  have a (z : Board) : cmd (view (fire k z g)) g = cmd (view z) g := by
    simp [safe] at ok
    simp [cmd,view,fire,Separate.set,Ne.symm ok.1.1,Ne.symm ok.1.2]
  have b (z : Board) (i : Site) :
      fire k z g i = if i = g.dst then k.add (z g.dst) (cmd (view z) g) else z i := rfl
  funext i
  by_cases h : i = g.dst <;> simp only [takeBack,b,a,h,ite_true,ite_false,Separate.set,rewind]

-- w may carry ANY active value. q1 is visibly empty with arbitrary hidden value.
-- All ten writes are independent of that value and of the opening labels.
def bridge : Act := ⟨q1,w,u⟩
def bringT : Act := ⟨t,w,q1⟩
def rescue : List Act :=
  [bridge,bringT,bringT,bringT,dropN,dropN,dropN,bridge,bridge,bridge]
theorem safeRescue : ∀ g ∈ rescue, safe g := by
  intro g h
  simp only [rescue,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with h|h|h|h|h|h|h|h|h|h <;> subst g <;> decide
def extra (a b v : V) := Separate.set (triangle a b) w v

theorem aliveEnough (k : Law) (s : Board) (a b v : V)
    (ok : a ≠ 0 ∧ b ≠ 0 ∧ a ≠ b) (init : view s = extra a b v) (on : v ≠ 0) :
    replay k (commit k s true true) rescue = s := by
  let z := commit k s true true
  let j := fire k z bridge
  let l := takeBack k j bringT
  let m := takeBack k l dropN
  have q0 : (z q1).1 = 0 := congrFun init q1
  have zw : (z w).1 = v := congrFun init w
  have zu : (z u).1 = a := congrFun init u
  have hl : cmd (view s) dropN = F a b := by rw [init]; rfl
  have hr : cmd (view s) dropT = a := by
    rw [init]
    exact (by decide : ∀ i j : V, i ≠ 0 → j ≠ 0 → i ≠ j → F (F i j) j = i)
      a b ok.1 ok.2.1 ok.2.2
  have bj : cmd (view z) bridge = F v a := by
    change F (z w).1 (z u).1 = _
    rw [zw,zu]
  have jq : (j q1).1 = F v a := by
    change (k.add (z q1) (cmd (view z) bridge)).1 = _
    rw [k.showAdd,q0,bj]
    exact (by decide : ∀ i : V, Obelisk.Readings.MixedWrites.Persistent.xor 0 i = i) _
  have lt : cmd (view j) bringT = a := by
    change F (z w).1 (j q1).1 = a
    rw [zw,jq]
    exact (by decide : ∀ i h : V, i ≠ 0 → F i (F i h) = h) v a on
  have rl : l = Separate.set j t (s t) := by
    unfold l
    rw [takeBackFormula _ _ _ (by decide),lt]
    have h : rewind k (j t) a = s t := by
      change rewind k (k.add (s t) (cmd (view s) dropT)) a = _
      rw [hr]; exact k.cancel _ _
    rw [show bringT.dst = t from rfl,h]
  have mn : cmd (view l) dropN = F a b := by rw [rl]; exact hl
  have rm : m = fire k s bridge := by
    unfold m
    rw [takeBackFormula _ _ _ (by decide),mn,rl]
    have h : rewind k (Separate.set j t (s t) n) (F a b) = s n := by
      change rewind k (k.add (s n) (cmd (view s) dropN)) _ = _
      rw [hl]; exact k.cancel _ _
    rw [show dropN.dst = n from rfl,h]
    funext i; cases i <;> rfl
  change takeBack k m bridge = s
  rw [rm]; exact undo k bridge (by decide) s

theorem spareIff (k : Law) (s : Board) (a b v : V)
    (ok : a ≠ 0 ∧ b ≠ 0 ∧ a ≠ b) (init : view s = extra a b v) :
    canRecover k (commit k s true true) s ↔ v ≠ 0 := by
  refine ⟨?_,fun h => ⟨rescue,safeRescue,aliveEnough k s a b v ok init h⟩⟩
  intro h hv
  subst v
  have hh : extra a b 0 = triangle a b := by funext i; cases i <;> rfl
  exact (returnIff k s a b ok (init.trans hh) true true rfl).mp h rfl

-- Generate the helper internally from t and y, undo the double commit,
-- then release that same helper. No additional initially active input.
def makeW : Act := ⟨w,t,y⟩
theorem internal (k : Law) (s : Board) (a b : V)
    (ok : a ≠ 0 ∧ b ≠ 0 ∧ a ≠ b) (init : view s = triangle a b) :
    let j := fire k s makeW
    replay k (commit k j true true) (rescue ++ [makeW,makeW,makeW]) = s := by
  intro j
  have vz : view j = extra a b (F a b) := by
    have c : cmd (view s) makeW = F a b := by rw [init]; rfl
    have h (i : Site) : (s i).1 = triangle a b i := congrFun init i
    funext i
    by_cases hi : i = w
    · subst i
      change (k.add (s w) (cmd (view s) makeW)).1 = F a b
      rw [k.showAdd,c,h]
      exact (by decide : ∀ i : V, Obelisk.Readings.MixedWrites.Persistent.xor 0 i = i) _
    · simp only [j,view,fire,makeW,Separate.set,hi,ite_false,extra,h]
  have on := (by decide : ∀ i j : V, i ≠ 0 → j ≠ 0 → F i j ≠ 0) a b ok.1 ok.2.1
  have h := aliveEnough k j a b _ ok vz on
  unfold replay at h ⊢
  rw [List.foldl_append,h]
  exact undo k makeW (by decide) s
