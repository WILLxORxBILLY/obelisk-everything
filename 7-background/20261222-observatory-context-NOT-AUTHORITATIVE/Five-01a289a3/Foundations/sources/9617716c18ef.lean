import Compulsory

/-! An experiment closes a fresh copy against a known word. Contexts
on both sides reduce to one query by Memory.context. -/
namespace TwistStudy.Memory
set_option maxHeartbeats 16000000
set_option maxRecDepth 8000

def block (a : E) := (a == 0 || a == 2 || a == 5 || a == 7)
def all : List E := [0,1,2,3,4,5,6,7]
def Resolves (cs : List E) := ∀ a b, (∀ c ∈ cs, ask a c = ask b c) → a = b

-- The rows are complements of singletons within one of two blocks.
theorem twins : ∀ i j, i ≠ j → block i = block j →
    ∃ a b, a ≠ b ∧ ∀ c, (ask a c ≠ ask b c ↔ c = i ∨ c = j) := by decide +kernel

theorem criterion (cs : List E) : Resolves cs ↔
    ∀ i j, i ∉ cs → j ∉ cs → block i = block j → i = j := by
  constructor
  · intro h i j hi hj he
    apply Classical.byContradiction; intro ne
    obtain ⟨a,b,d,p⟩ := twins i j ne he
    apply d; apply h; intro c hc
    apply Classical.byContradiction; intro e
    rcases (p c).mp e with rfl|rfl
    · exact hi hc
    · exact hj hc
  · have table : ∀ a b, a ≠ b → ∃ i j, i ≠ j ∧ block i = block j ∧
        ask a i ≠ ask b i ∧ ask a j ≠ ask b j := by decide +kernel
    intro h a b eq
    apply Classical.byContradiction; intro ne
    obtain ⟨i,j,d,p,u,v⟩ := table a b ne
    exact d (h i j (fun hi => u (eq i hi)) (fun hj => v (eq j hj)) p)

theorem fixed_lower (cs : List E) (h : Resolves cs) : 6 ≤ cs.length := by
  have pick (b : Bool) : ∃ i : E, ∀ j, j ∉ cs → block j = b → j = i := by
    by_cases e : ∃ i, i ∉ cs ∧ block i = b
    · obtain ⟨i,p,q⟩ := e
      exact ⟨i,fun j hj r => (criterion cs).mp h j i hj p (r.trans q.symm)⟩
    · exact ⟨0,fun j hj r => False.elim (e ⟨j,hj,r⟩)⟩
  obtain ⟨i,hi⟩ := pick true
  obtain ⟨j,hj⟩ := pick false
  have sub : all ⊆ i::j::cs := by
    intro a _
    by_cases hmem : a ∈ cs
    · simp [hmem]
    · cases e : block a
      · simp [hj a hmem e]
      · simp [hi a hmem e]
  have := (by decide : all.Nodup).length_le_of_subset sub
  simp only [List.length_cons,show all.length = 8 by rfl] at this
  omega

theorem fixed_upper : Resolves [0,1,2,3,4,5] := by rw [criterion]; decide +kernel

inductive Tree where
  | out (a : E)
  | node (c : E) (yes no : Tree)
open Tree

def run : Tree → E → E
  | out a, _ => a
  | node c p q, a => if ask a c then run p a else run q a
def depth : Tree → Nat
  | out _ => 0
  | node _ p q => max (depth p) (depth q) + 1
def leaves : Tree → List E
  | out a => [a]
  | node _ p q => leaves p ++ leaves q

theorem result (t : Tree) (a : E) : run t a ∈ leaves t := by
  induction t with
  | out v => simp [run,leaves]
  | node c p q hp hq => simp only [run,leaves,List.mem_append]; split <;> simp [hp,hq]
theorem bound (t : Tree) : (leaves t).length ≤ 2 ^ depth t := by
  induction t with
  | out v => decide +revert
  | node c p q hp hq =>
    simp only [leaves,List.length_append,depth,Nat.pow_succ]
    have h1 := Nat.pow_le_pow_right (by decide : 0 < 2) (Nat.le_max_left (depth p) (depth q))
    have h2 := Nat.pow_le_pow_right (by decide : 0 < 2) (Nat.le_max_right (depth p) (depth q))
    omega

theorem adaptive_lower (t : Tree) (ok : ∀ a, run t a = a) : 4 ≤ depth t := by
  cases t with
  | out v =>
    have e := (ok 0).symm.trans (ok 1)
    exact False.elim ((by decide : (0:E) ≠ 1) e)
  | node c p q =>
    let neg := all.filter (fun a => !(ask a c))
    have hn : neg.Nodup ∧ neg.length = 5 :=
      (by decide +kernel : ∀ k, (all.filter (fun a => !(ask a k))).Nodup ∧
        (all.filter (fun a => !(ask a k))).length = 5) c
    have sub : neg ⊆ leaves q := by
      intro a ha
      have e := (List.mem_filter.mp ha).2
      have eq := ok a
      simp at e
      simp [run,e] at eq
      exact eq ▸ result q a
    have h := Nat.le_trans (hn.1.length_le_of_subset sub) (bound q)
    rw [hn.2] at h
    rw [depth]
    by_cases e : depth q ≤ 2
    · have low := Nat.le_trans h (Nat.pow_le_pow_right (by decide : 0 < 2) e)
      exact False.elim ((by decide : ¬ 5 ≤ 2^2) low)
    · omega

def plan := node 0 (node 2 (node 5 (out 5) (out 7)) (out 0))
  (node 1 (node 3 (node 4 (out 4) (out 6)) (out 3)) (node 2 (out 2) (out 1)))
theorem adaptive_upper : depth plan = 4 ∧ ∀ a, run plan a = a := by decide +kernel
#print axioms criterion
#print axioms fixed_lower
#print axioms fixed_upper
#print axioms adaptive_lower
#print axioms adaptive_upper
end TwistStudy.Memory
