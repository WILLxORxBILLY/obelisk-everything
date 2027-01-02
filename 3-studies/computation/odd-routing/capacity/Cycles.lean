import Wiring
namespace Future
open Separate (Law)
open Obelisk.Readings.MixedWrites.Persistent (V F xor)
open ObeliskV6.Bridges.ExchangeSelectors.Return (X Reads)
set_option maxHeartbeats 5000000
variable {I : Type} {k : Law} {side : I → Bool} {p : Plan side}
open Classical in
noncomputable def shade (p : Plan side) (b : Bool) (d : I) : V :=
  if Settled p d then 1 else if b then 2 else 3

def rewind (k : Law) (z : X) (a : V) := k.add (k.add (k.add z a) a) a
def pre (k : Law) (p : Plan side) (c : I → V) (d : I) : X :=
  match p.src d with
  | none => (c d,0)
  | some (i,j) =>
      let v := F (c i) (c j)
      rewind k (xor (c d) v,0) v
theorem visible (k : Law) (p : Plan side) (c : I → V) (d : I) :
    (pre k p c d).1 = c d := by
  unfold pre
  cases p.src d with
  | none => rfl
  | some q =>
    obtain ⟨i,j⟩ := q
    simp only [rewind,k.showAdd]
    exact (by decide : ∀ a b : V, xor (xor (xor (xor a b) b) b) b = a) _ _
theorem endpoint (k : Law) (p : Plan side) (c : I → V) (d : I) :
    snap k p (pre k p c) d =
    (match p.src d with
      | none => c d
      | some (i,j) => xor (c d) (F (c i) (c j)), (0:V)) := by
  unfold snap
  cases h : p.src d with
  | none => simp [pre,h]
  | some q =>
    obtain ⟨i,j⟩ := q
    simp only [cmd,visible]
    simp only [pre,h,rewind,k.cancel]

noncomputable def seeds (k : Law) (p : Plan side) (b : Bool) := pre k p (shade p b)
theorem fullSeed (k : Law) (p : Plan side) (b : Bool) : Full (seeds k p b) := by
  intro i; rw [seeds,visible];unfold shade; split <;> cases b <;> decide
theorem coloured (k : Law) (p : Plan side) (b : Bool) (d : I) :
    snap k p (seeds k p b) d = snap k p (seeds k p false) d ∧
      ((snap k p (seeds k p b) d).1 = 0 ∨ (snap k p (seeds k p b) d).1 = 1) := by
  simp only [seeds,endpoint]
  cases e : p.src d with
  | none => simp [shade,Settled.root d e]
  | some q =>
    obtain ⟨i,j⟩ := q
    have eq := parents e
    by_cases a : Settled p i <;> by_cases c : Settled p j <;> cases b <;>
      simp only [shade,eq,a,c,ite_true,ite_false,false_and,true_and,Bool.false_eq_true] <;> decide

theorem different (k : Law) (bad : ¬ Acyclic p) :
    seeds k p true ≠ seeds k p false ∧ ¬ Mono (seeds k p true) 1 := by
  obtain ⟨d,hd⟩ := Classical.not_forall.mp bad
  constructor
  · intro e
    have h := congrArg Prod.fst (congrFun e d)
    simp [seeds,visible,shade,hd] at h
  · intro m
    have h := m d
    simp [seeds,visible,shade,hd] at h

-- The minimum here concerns the two constructed alternatives only.
theorem repair (k : Law) (bad : ¬ Acyclic p) :
    let read := fun b => snap k p (seeds k p b)
    ¬ Reads read (seeds k p) ∧ Reads (fun b => (read b,b)) (seeds k p) ∧
    ∀ (Z : Type) (tag : Bool → Z), Reads (fun b => (read b,tag b)) (seeds k p) →
        tag true ≠ tag false := by
  intro read
  have same : read true = read false := funext fun d => (coloured k p true d).1
  have diff := (different k bad).1
  refine ⟨fun h => diff ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h true false same),?_,?_⟩
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro i j h; exact congrArg (seeds k p) (congrArg Prod.snd h)
  · intro Z tag h e
    exact diff ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h true false (Prod.ext same e))

variable [DecidableEq I]
theorem universal (small : Small I) (k : Law) (p : Plan side) :
    (Acyclic p ↔ ∃ w, ∀ s, exec k p w (snap k p s) = s) ∧
    (Acyclic p ↔ ∀ s, Full s → Walk k side (snap k p s) s) ∧
    (Acyclic p ↔ Reads (snap k p) id) := by
  have inject (ac : Acyclic p) : Reads (snap k p) id := by
    obtain ⟨w,h⟩ := uniform k small ac
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro i j e;exact (h i).symm.trans ((congrArg (exec k p w) e).trans (h j))
  have necessary (r : Reads (snap k p) id) : Acyclic p := by
    apply Classical.byContradiction;intro bad
    exact (different k bad).1 ((Obelisk.recovery_iff_constant_on_fibres _ _).mp r _ _
      (funext fun d => (coloured k p true d).1))
  refine ⟨⟨uniform k small,?_⟩,⟨?_,?_⟩,⟨inject,necessary⟩⟩
  · rintro ⟨w,h⟩
    apply necessary
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro i j e;exact (h i).symm.trans ((congrArg (exec k p w) e).trans (h j))
  · intro ac s _
    obtain ⟨w,h⟩ := uniform k small ac
    have u := legalExec k p w (snap k p s)
    rw [h] at u;exact u
  · intro all
    apply Classical.byContradiction;intro bad
    have post : Mono (snap k p (seeds k p true)) 1 := fun d => (coloured k p true d).2
    exact (different k bad).2 ((serialFacts (all _ (fullSeed k p true))).2 _ post)
