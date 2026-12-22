import Cell
namespace LocalReturn
open Future
open Separate (Law)
open ObeliskV6.Bridges.ExchangeSelectors.Return (Reads)
variable {I : Type} {side : I → Bool} {p : Plan side} {s t : I → Fin 4}
inductive Run (p : Plan side) : (I → Fin 4) → Prop where
 | begin : Run p (fun _ => 0)
 | move {s t : I → Fin 4} : Run p s → Jump p s t → Run p t

theorem state (r : Run p s) : Sound p s ∧ Founded p s := by
  induction r with
  | begin => exact ⟨fun _ _ _ => by simp [fits,busy],fun _ n => (n rfl).elim⟩
  | move _ m h => exact ⟨invariant h.1 m,moreFounded h.2 m⟩

variable [DecidableEq I]
theorem moved (small : Small I) (r : Run p s) (m : Jump p s t) (b : I → Bool)
    (select : ∀ i, b i → t i ≠ s i) (law : Law) :
    ∃ w, ∀ x, exec law (restrictPlan p b) w (snap law (restrictPlan p b) x) = x := by
  apply uniform law small
  intro i
  cases f : b i with
  | false => exact .root i (by simp [restrictPlan,f])
  | true =>
    have a := select _ f
    have n : t i ≠ 0 := by rcases m i with e|⟨_,e⟩ <;> omega
    exact hereditary b ((state (.move r m)).2 i n)

theorem finishIff (small : Small I) (r : Run p s) (stop : ∀ d, ¬Can p s d)
    (law : Law) : (∀ i, s i = 3) ↔ Reads (snap law p) id := by
  rw [← (universal small law p).2.2]
  exact ⟨fun done i => (state r).2 i (by rw [done]; decide),fun ac => drained small ac (state r).1 stop⟩

theorem enable {d : I} (c : Can p s d) : ∃ t, Jump p s t ∧ t ≠ s := by
  have le : (s d).val + 1 < 4 := by
    rcases c with ⟨e,_⟩|⟨e,_⟩|⟨e,_⟩ <;> omega
  let t := fun i => if i = d then (⟨(s d).val + 1,le⟩ : Fin 4) else s i
  refine ⟨t,?_,?_⟩
  · intro i
    by_cases e : i = d
    · subst i;exact .inr ⟨c,by simp [t]⟩
    · exact .inl (by simp [t,e])
  · intro e
    have a := congrArg Fin.val (congrFun e d)
    simp [t] at a

omit [DecidableEq I] 
theorem budget (xs : List I) (s : I → Fin 4) : weight xs s ≤ 3 * xs.length := by
  induction xs with
  | nil => simp [weight]
  | cons i xs h =>
    simp only [weight,List.map_cons,List.sum_cons,List.length_cons] at *
    have := (s i).isLt
    omega

-- Injectivity of the actual requested update on the entire invariant domain,
-- including inactive requests and the hidden effect of a zero command.
theorem unique (k : Law) (p : Plan side) (b : I → Bool) (x y : Board I)
    (hx : Clean p x) (hy : Clean p y)
    (h : snap k (restrictPlan p b) x = snap k (restrictPlan p b) y) : x = y := by
  have same (d : I) (r : ∀ i j, p.src d = some (i,j) → cmd x i j = cmd y i j) :
      x d = y d := by
    have a := congrFun h d
    cases f : b d with
    | false => simpa [snap,restrictPlan,f] using a
    | true =>
      cases e : p.src d with
      | none => simpa [snap,restrictPlan,f,e] using a
      | some z =>
        obtain ⟨i,j⟩ := z
        simp only [snap,restrictPlan,f,e,ite_true,r _ _ e] at a
        have q := congrArg (fun z => rewind k z (cmd y i j)) a
        simpa only [rewind,k.cancel] using q
  have openEq (d : I) (f : Settled p d) : x d = y d := by
    induction f with
    | root i e => exact same i (by intro a c u;rw [e] at u;contradiction)
    | via d i j e _ _ a c =>
      apply same
      intro l m u;rw [e] at u;cases u;simp [cmd,a,c]
  funext d
  by_cases z : Settled p d
  · exact openEq d z
  apply same
  intro i j e
  have off (s : Board I) (a : Clean p s) : cmd s i j = 0 := by
    apply Classical.byContradiction;intro ne
    have u := active.mp ne
    exact z (.via d i j e (a i u.1) (a j u.2))
  exact (off x hx).trans (off y hy).symm

theorem actual (k : Law) (p : Plan side) (b : I → Bool) :
    Reads (fun x : {s : Board I // Clean p s} => snap k (restrictPlan p b) x.val) id := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro x y e
  exact Subtype.ext (unique k p b _ _ x.property y.property e)
