import CarryProcess

/-! The arm already displays its depth. It need only distinguish a silent single write from a change. In a full grid exactly one letter can be silent, and every depth hides both outcomes. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Carry
open Privilege Joint Circuit.Routes Auxiliary
set_option maxHeartbeats 16000000
set_option maxRecDepth 6000
set_option synthInstance.maxSize 4096
variable {k : Bool} {u v w : Path} {f : Depth} {Y : Type}
variable {P : Chart} {j : Key} {b o : Bool} {L R : Path → Path} {s : Fin 4}

/-- Does a single write leave the arm's current depth unchanged? -/
def stays (f : Depth) (i : Key) (w : Path) := decide (f (i::w) = f w)

theorem split (h : Reads o f) (e : f u = f v) {i : Key}
    (x : Circuit.xor (visibleAt u) (visibleAt v) = axis i) :
    stays f i u ≠ stays f i v := by
  have turn : ∀ k g l i, Circuit.xor (Context.visible g) (Context.visible l) = axis i →
      (project k (gmul (mark i) g) = project k l ∧
       Context.visible (gmul (mark i) l) = Context.visible g ∧
       project k (gmul (mark i) l) ≠ project k g) ∨
      (project k (gmul (mark i) l) = project k g ∧
       Context.visible (gmul (mark i) g) = Context.visible l ∧
       project k (gmul (mark i) g) ≠ project k l) := by decide +kernel
  rcases turn o (home u) (home v) i x with ⟨a,d,n⟩|⟨a,d,n⟩
  · have p := (h.via (i::u) v a).trans e.symm
    have q : f (i::v) ≠ f v := fun t => n (h.sign (i::v) u d (t.trans e.symm))
    simp only [stays,decide_eq_true p,decide_eq_false q]; decide
  · have p := (h.via (i::v) u a).trans e
    have q : f (i::u) ≠ f u := fun t => n (h.sign (i::u) v d (t.trans e))
    simp only [stays,decide_eq_true p,decide_eq_false q]; decide

theorem activity (h : Reads o f) :
    (f u = f v ∧ ∀ i, stays f i u = stays f i v) ↔ output o u = output o v := by
  constructor
  · rintro ⟨e,a⟩
    apply h.sign _ _ _ e
    apply Classical.byContradiction
    intro n
    obtain ⟨i,p⟩ := (by decide : ∀ x y, x ≠ y → ∃ i, Circuit.xor x y = axis i) _ _ n
    exact split h e p (a i)
  · intro t
    have e := h.via _ _ t
    refine ⟨e,fun i => ?_⟩
    have p : f (i::u) = f (i::v) := congrFun (congrArg Prod.snd ((step_equiv h _ _).mpr t)) i
    unfold stays; rw [e,p]

theorem short_iff {r : Path → Y} (h : Reads o f) (now : Recovers r f) :
    (∀ i, Recovers r (stays f i)) ↔ forecasts r f := by
  rw [recover_output h]
  constructor
  · exact fun p => criterion.mpr fun u v e =>
      (activity h).mp ⟨criterion.mp now u v e,fun i => criterion.mp (p i) u v e⟩
  · exact fun p i => criterion.mpr fun u v e =>
      ((activity h).mpr (criterion.mp p u v e)).2 i

theorem one_letter (D : Data P k) (a : Leg P f L) (h : Reads o f)
    (n : ¬onLine j s) (fold : ∀ w, visibleAt (L w) = foldTo j s (visibleAt w))
    {i : Key} (p : axis i = s) :
    ((f u,stays f i u) = (f v,stays f i v) ↔ output o u = output o v) ∧
    ∀ l, l ≠ i → ∀ w, stays f l w = false := by
  have same {x y : Path} (e : f x = f y) :
      foldTo j s (visibleAt x) = foldTo j s (visibleAt y) := by
    rw [← fold,← fold]
    exact congrArg Context.visible ((leg_iff D a x y).mp e)
  constructor
  · constructor
    · intro t
      have e := congrArg Prod.fst t
      apply h.sign _ _ _ e
      apply Classical.byContradiction
      intro d
      have q : Circuit.xor (visibleAt u) (visibleAt v) = s :=
        (by unfold foldTo onLine; decide +kernel : ∀ j s x y, ¬onLine j s →
          foldTo j s x = foldTo j s y → x ≠ y → Circuit.xor x y = s) _ _ _ _ n (same e) d
      exact split h e (q.trans p.symm) (congrArg Prod.snd t)
    · intro t
      exact Prod.ext (h.via _ _ t) (((activity h).mpr t).2 i)
  · intro l d w
    have ne : f (l::w) ≠ f w := by
      intro e
      have q : ∀ j s l g, ¬onLine j s →
          foldTo j s (Context.visible (gmul (mark l) g)) = foldTo j s (Context.visible g) →
          axis l = s := by unfold foldTo onLine; decide +kernel
      have b := (q _ _ l (home w) n (same e)).trans p.symm
      exact d ((by decide : ∀ i j, axis i = axis j → i = j) _ _ b)
    exact decide_eq_false ne

def exposes (f : Depth) (i : Key) :=
  ∀ u, ∃ v, f v = f u ∧ stays f i v ≠ stays f i u

theorem sensitive_letter (D : Data P k) (a : Leg P f L) (h : Reads o f)
    (B : Band P j b) (n : ¬onLine j s)
    (fold : ∀ w, visibleAt (L w) = foldTo j s (visibleAt w))
    {i : Key} (p : axis i = s) :
    exposes f i ∧ (∀ l, l ≠ i → ∀ w, stays f l w = false) ∧
    ∀ (Y : Type) (r : Path → Y), Recovers r f →
      (Recovers r (stays f i) ↔ forecasts r f) := by
  refine ⟨fun u => ?_,(one_letter (u := []) (v := []) D a h n fold p).2,?_⟩
  · obtain ⟨v,e,_,d⟩ := everywhere D a h B n fold u
    exact ⟨v,e,fun t => d ((step_equiv h _ _).mpr
      ((one_letter D a h n fold p).1.mp (Prod.ext e t)))⟩
  · intro Y r now
    rw [← short_iff h now]
    refine ⟨fun c l => ?_,fun t => t i⟩
    by_cases e : l = i
    · rwa [e]
    have u := (one_letter (u := []) (v := []) D a h n fold p).2 l e
    exact criterion.mpr fun v w _ => (u v).trans (u w).symm

#print axioms split
#print axioms activity
#print axioms short_iff
#print axioms one_letter
#print axioms sensitive_letter
end TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Carry
