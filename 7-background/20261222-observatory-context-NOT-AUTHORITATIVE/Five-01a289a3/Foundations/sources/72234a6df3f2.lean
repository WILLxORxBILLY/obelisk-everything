import Otherness
namespace Reach
open Third Otherness
set_option autoImplicit false
variable {X V : Type} {D : V → V → Bool}
-- Each step changes just one slot using a presently positive pair.
inductive Run (D : V → V → Bool) : (X → V) → (X → V) → Prop
| stay (s) : Run D s s
| move {s t : X → V} (i j : X) (e : D (s i) (s j) = true)
    (write : sum D (s i) (s j) (t j)) (rest : ∀ k, k ≠ j → t k = s k) : Run D s t
| join {s t u} : Run D s t → Run D t u → Run D s u

variable {s t : X → V}
theorem back (T : Table D) (r : Run D s t) : Run D t s := by
  induction r with
  | stay => exact .stay _
  | join _ _ a b => exact .join b a
  | @move s t i j e w h =>
    have ne : i ≠ j := by intro eq; subst j; rw [T.diag] at e; contradiction
    refine .move i j ?_ ?_ (fun k n => (h k n).symm)
    · rw [h i ne,T.sym,w,T.diag,T.sym (s j),e]; rfl
    · intro p
      rw [h i ne,w]
      simp

theorem replay (T : Table D) {a : V} {f : V → V} (u : turn D a f)
    (r : Run D s t) : Run D (f ∘ s) (f ∘ t) := by
  induction r with
  | stay => exact .stay _
  | join _ _ i j => exact .join i j
  | @move s t i j e w h =>
    refine .move i j ((preserve T u _ _).trans e) ?_ (fun k n => congrArg f (h k n))
    intro p
    obtain ⟨z,rfl⟩ : ∃ z, p = f z := ⟨f p,(invol T u p).symm⟩
    simp only [Function.comp_apply,preserve T u]; exact w z

theorem sweep (T : Table D) (s : X → V) (i : X) {f : V → V} (u : turn D (s i) f)
    (l : List X) (all : ∀ x, x ∈ l) : Run D s (f ∘ s) := by
  classical
  let state (m : List X) (x : X) := if x ∈ m then f (s x) else s x
  have fix : f (s i) = s i := quietFixed T u _ (T.diag _)
  have aux (m : List X) : Run D s (state m) := by
    induction m with
    | nil => simpa [state] using (Run.stay (D := D) s)
    | cons j m ih =>
      apply Run.join ih
      have other (k : X) (ne : k ≠ j) : state (j::m) k = state m k := by simp [state,ne]
      by_cases seen : j ∈ m
      · have eq : state (j::m) = state m := by
          funext k
          by_cases h : k = j
          · subst k; simp [state,seen]
          exact other k h
        rw [eq]; exact .stay _
      cases e : D (s i) (s j) with
      | false =>
        have eq : state (j::m) = state m := by
          funext k
          by_cases h : k = j
          · subst k; simp [state,seen,quietFixed T u _ e]
          exact other k h
        rw [eq]; exact .stay _
      | true =>
        refine .move i j (by simp [state,fix,seen,e]) ?_ other
        intro p
        simp [state,fix,seen,u (s j) p,e,Bool.xor_comm]
  have eq : state l = f ∘ s := by funext x; simp [state,all]
  rw [← eq]
  exact aux l

def appears (D : V → V → Bool) (s : X → V) (a : V) :=
  ∃ t i, Run D s t ∧ t i = a

theorem transport (T : Table D) (l : List X) (all : ∀ x, x ∈ l)
    {a : V} (h : appears D s a) {f : V → V} (u : turn D a f) :
    Run D s (f ∘ s) := by
  obtain ⟨t,i,r,rfl⟩ := h
  exact .join r (.join (sweep T t i u l all) (replay T u (back T r)))

variable {B : X → X → Bool}
theorem reach (T : Table B) (l : List X) (all : ∀ x, x ∈ l) (a : Space B) :
    ∃ t i, Run link (embed B) t ∧ t i = a ∧ ∀ j k, link (t j) (t k) = B j k := by
  have aux {p g} (h : Gen B p g) : ∃ t i, Run link (embed B) t ∧ t i = (⟨p,g,h⟩ : Space B) ∧
      ∀ j k, link (t j) (t k) = B j k := by
    induction h with
    | atom x => exact ⟨_,x,.stay _,rfl,preserves T⟩
    | @step p q f g hp hq e ih jh =>
      let x : Space B := ⟨p,f,hp⟩
      let y : Space B := ⟨q,g,hq⟩
      have edge : link x y = true :=
        (mutualEval T (cert x) hq).trans ((mutualEval T hp hq).symm.trans e)
      obtain ⟨F,u⟩ := realization (full T) x
      obtain ⟨t,i,r,w,ret⟩ := jh
      obtain ⟨v,k,rv,wv,_⟩ := ih
      refine ⟨_,i,.join (transport (fullTable T) l all ⟨v,k,rv,wv⟩ u) (replay (fullTable T) u r),?_,
        fun j k => (preserve (fullTable T) u _ _).trans (ret j k)⟩
      change F (t i) = _
      change t i = y at w
      rw [w]
      apply Subtype.ext
      funext z
      rw [← readBack T (F y),u,edge,readBack T,readBack T,Bool.true_and,Bool.xor_comm]
      rfl
  exact aux (cert a)

-- Two attainable endpoints. A supplementary record works exactly if it differs.
def graph (D : V → V → Bool) (s : X → V) := fun i j => D (s i) (s j)
theorem invisible (T : Table B) (l : List X) (all : ∀ x, x ∈ l)
    (a : Space B) (new : ∀ i, embed B i ≠ a) :
    ∃ (state : Bool → X → Space B) (i : X),
      (∀ b, Run link (embed B) (state b)) ∧ state true i = a ∧
      (∀ b, graph link (state b) = B) ∧
      ¬ Rec (fun b => graph link (state b)) (fun b => state b i) ∧
      ∀ (Z : Type) (tag : Bool → Z),
        Rec (fun b => (graph link (state b),tag b)) (fun b => state b i) ↔
          tag false ≠ tag true := by
  obtain ⟨t,i,r,e,h⟩ := reach T l all a
  let s : Bool → X → Space B := fun b => if b then t else embed B
  have same (b : Bool) : graph link (s b) = B := by
    cases b
    · exact funext fun j => funext (preserves T j)
    · exact funext fun j => funext (h j)
  have ne : s false i ≠ s true i := fun eq => new i (eq.trans e)
  have eq := (same false).trans (same true).symm
  refine ⟨s,i,?_,e,same,?_,?_⟩
  · intro b
    cases b
    · exact .stay _
    · exact r
  · intro d
    exact ne ((Obelisk.recovery_iff_constant_on_fibres _ _).mp d false true eq)
  · intro Z tag
    constructor
    · intro d k
      exact ne ((Obelisk.recovery_iff_constant_on_fibres _ _).mp d false true (Prod.ext eq k))
    · intro k
      apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
      intro b c z
      have w : tag b = tag c := (Prod.mk.inj z).2
      cases b <;> cases c
      · rfl
      · exact (k w).elim
      · exact (k w.symm).elim
      · rfl
#print axioms reach
#print axioms invisible
#print axioms back
end Reach
