import Growth
namespace LocalReturn
open Future
open Separate (Law)
variable {I : Type} [DecidableEq I] {side : I → Bool} {p : Plan side} {k : Law}
variable {s t : Board I} {d l : I}

theorem supported (init : Start p s) (g : Grow k p s t) (a : On t d) :
    Ready p t d := by
  induction g with
  | start =>
    intro i j e
    rw [(init d).mp a] at e; contradiction
  | @step u _ x o ih =>
    intro i j e
    have old : On u i ∧ On u j := by
      rcases (fill _ o d).mp a with rfl|b
      · obtain ⟨_,m,n,f,r⟩ := o
        rw [e] at f;cases f;exact r
      · exact ih b i j e
    exact ⟨(fill _ o i).mpr (.inr old.1),(fill _ o j).mpr (.inr old.2)⟩

theorem lastLeaf (init : Start p s) (g : Grow k p s t) (o : Offer p t d) :
    Leaf p (tick k p t d) d := by
  obtain ⟨off,i,j,e,a,b⟩ := o
  refine ⟨(fill k ⟨off,i,j,e,a,b⟩ d).mpr (.inl rfl),by rw [e];simp,?_⟩
  intro l x y w h
  rcases (fill k (p := p) ⟨off,i,j,e,a,b⟩ l).mp h with rfl|z
  · exact (p.legal _ _ _ w).2
  · have r := supported init g z _ _ w
    exact ⟨fun eq => off (eq.symm ▸ r.1),fun eq => off (eq.symm ▸ r.2)⟩

theorem commute (k : Law) (s : Board I) (ne : d ≠ l)
    (u : ∀ i j, p.src l = some (i,j) → d ≠ i ∧ d ≠ j)
    (v : ∀ i j, p.src d = some (i,j) → l ≠ i ∧ l ≠ j) :
    tick k p (tick k p s d) l = tick k p (tick k p s l) d := by
  have same (x y : I) (diff : x ≠ y)
      (H : ∀ i j, p.src y = some (i,j) → x ≠ i ∧ x ≠ j) :
      snap k p (tick k p s x) y = snap k p s y := by
    unfold snap
    cases e : p.src y with
    | none => simp [tick,put,Ne.symm diff]
    | some z =>
      obtain ⟨i,j⟩ := z
      obtain ⟨a,b⟩ := H i j e
      simp [cmd,tick,put,Ne.symm diff,Ne.symm a,Ne.symm b]
  have a := same d l ne u
  have b := same l d (Ne.symm ne) v
  unfold tick at *
  rw [a,b]
  funext i
  by_cases e : i = d
  · subst i;simp [put,ne]
  · simp [put,e]

-- A leaf could have been the last birth, whatever the actual order was.
theorem peel (init : Start p s) (g : Grow k p s t) (z : Leaf p t d) :
    ∃ u, Grow k p s u ∧ Offer p u d ∧ t = tick k p u d := by
  induction g with
  | start => exact (z.2.1 ((init d).mp z.1)).elim
  | @step u g l o ih =>
    by_cases ne : d = l
    · subst l;exact ⟨u,g,o,rfl⟩
    have inc (i : I) (a : On u i) := (fill k o i).mpr (.inr a)
    have old : On u d := ((fill k o d).mp z.1).resolve_left ne
    obtain ⟨v,hv,f,eu⟩ := ih ⟨old,z.2.1,fun m i j e a => z.2.2 m i j e (inc m a)⟩
    have u1 := z.2.2 l
    have u2 : ∀ i j, p.src l = some (i,j) → d ≠ i ∧ d ≠ j :=
      fun i j e => u1 i j e ((fill k o l).mpr (.inl rfl))
    have v2 : ∀ i j, p.src d = some (i,j) → l ≠ i ∧ l ≠ j := by
      intro i j e
      have a := supported init g old i j e
      exact ⟨fun eq => o.1 (eq.symm ▸ a.1),fun eq => o.1 (eq.symm ▸ a.2)⟩
    subst u
    obtain ⟨off,i,j,e,a,b⟩ := o
    have fo : Offer p v l :=
      ⟨fun m => off ((fill k f l).mpr (.inr m)),i,j,e,
        ((fill k f i).mp a).resolve_left (Ne.symm (u2 i j e).1),
        ((fill k f j).mp b).resolve_left (Ne.symm (u2 i j e).2)⟩
    refine ⟨tick k p v l,.step hv l fo,?_,commute k v ne u2 v2⟩
    obtain ⟨c,x,y,w,r,q⟩ := f
    exact ⟨fun m => c (((fill k fo d).mp m).resolve_left ne),x,y,w,
      (fill k fo x).mpr (.inr r),(fill k fo y).mpr (.inr q)⟩

theorem four (k : Law) (p : Plan side) (s : Board I) (d : I) :
    exec k p [d,d,d] (tick k p s d) = s := by
  have rule (t : Board I) :
      tick k p t d = match p.src d with
      | none => t
      | some (i,j) => add k t d (cmd t i j) := by
    unfold tick snap
    cases p.src d with
    | none => funext i;by_cases e : i = d <;> simp [put,e]
    | some z => cases z;rfl
  simp only [exec,List.foldl_cons,List.foldl_nil,rule]
  cases e : p.src d with
  | none => rfl
  | some z =>
    obtain ⟨i,j⟩ := z
    obtain ⟨_,a,b⟩ := p.legal _ _ _ e
    funext l
    by_cases q : l = d <;> simp [cmd,add,put,Ne.symm a,Ne.symm b,q,k.cancel]

theorem release (init : Start p s) (g : Grow k p s t) (z : Leaf p t d) :
    let u := exec k p [d,d,d] t
    Grow k p s u ∧ ∀ i, On u i ↔ On t i ∧ i ≠ d := by
  obtain ⟨v,h,o,rfl⟩ := peel init g z
  simp only [four]
  refine ⟨h,fun i => ?_⟩
  rw [fill k o i]
  exact ⟨fun a => ⟨.inr a,fun e => o.1 (e ▸ a)⟩,fun a => a.1.resolve_left a.2⟩

theorem done (init : Start p s) (g : Grow k p s t) (stop : ∀ d, ¬ Leaf p t d) :
    t = s := by
  cases g with
  | start => rfl
  | step h d o => exact (stop d (lastLeaf init h o)).elim
