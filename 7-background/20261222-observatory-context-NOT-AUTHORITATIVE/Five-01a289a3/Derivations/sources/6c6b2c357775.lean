import FeedDependence

/-! A strict handoff uses different letters by construction. Each arm has exactly one letter that ignores the other projection, so dependence occurs in both directions in every strict pair. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Carry.Feed
open Privilege Joint Circuit.Routes Auxiliary
set_option maxHeartbeats 16000000
set_option maxRecDepth 6000
set_option synthInstance.maxSize 4096
variable {k : Bool} {u v w : Path} {f : Depth} {Y : Type}
variable {g : Depth} {o : Bool} {i j l d : Key} {x y : E}
variable {a b : Bool} {r s t p q : Key} {P : Chart}

/-- The current observation, the legal next depth and the counterpart's
projection. No message, wire or choice of decoder appears in the predicate. -/
def needs (f : Depth) (q : Path → Fin 4) (l : Key) :=
  (∀ u v, f u = f v → (f (l::u) = f (l::v) ↔ q u = q v)) ∧
  (∀ u, ∃ v, f u = f v ∧ f (l::u) ≠ f (l::v)) ∧
  ∀ (Y : Type) (S : Path → Y → Prop), keeps S f →
    (keeps S (fun u => f (l::u)) ↔ keeps S q)

theorem required (h : Reads o f) (c : form o f i a b) (weak : limited f j i)
    (p : limited g j t) (link : supplies f g (part j (axis t)))
    (n : l ≠ hidden i a b) : needs f (part j (axis t)) l := by
  have run := (link _ _ p.2.1).mpr (criterion.mpr fun _ _ e => e)
  refine ⟨fun u v e => ?_,fun u => ?_,fun _ _ now => incoming h c n p link now⟩
  · exact ⟨fun d => congrArg (foldTo _ _) (vis_of_output ((reveals h c n).mp (Prod.ext e d))),
      fun d => criterion.mp (run [l]) u v (Prod.ext e d)⟩
  · obtain ⟨v,e,q⟩ := weak.2.2.2.2.2.2.2.1 u
    exact ⟨v,e.symm,fun d => q (((activity h).mpr
      ((reveals h c n).mp (Prod.ext e d.symm))).2 i)⟩

def pattern (f : Depth) (q : Path → Fin 4) (s : Key) :=
  localOnly f s ∧ ∀ l, l ≠ s → needs f q l

theorem inside {p' : Path → Fin 4} (h : pattern f p' s) (l : Key) :
    localOnly f l ↔ l = s := by
  constructor
  · intro c
    apply Classical.byContradiction
    intro n
    obtain ⟨v,e,d⟩ := (h.2 l n).2.1 []
    exact d (criterion.mp c _ _ e)
  · rintro rfl; exact h.1

theorem unavoidable {q : Path → Fin 4} (h : pattern f q d) (s : Span) :
    needs f q s.first ∨ needs f q s.last := by
  by_cases e : s.first = d
  · exact .inr (h.2 _ (e ▸ s.strict))
  · exact .inl (h.2 _ e)

/-- One write reads both ways. Every strict pair reads each way somewhere. -/
def coupling (P : Chart) (j i t : Key) :=
  let L := part j (axis i)
  let R := part j (axis t)
  (∃ d e, pattern (left P) R d ∧ pattern (right P) L e) ∧
  (∃ l, needs (left P) R l ∧ needs (right P) L l) ∧
  ∀ s : Span, (needs (left P) R s.first ∨ needs (left P) R s.last) ∧
    (needs (right P) L s.first ∨ needs (right P) L s.last)

theorem interact (h : Reads o f) (c : form o f i a b) (u : limited f j i)
    (p : limited g j t) (link : supplies f g (part j (axis t))) :
    pattern f (part j (axis t)) (hidden i a b) :=
  ⟨(hidden_iff h c u _).mpr rfl,fun _ n => required h c u p link n⟩

theorem combine {e : Key}
    (h : pattern (left P) (part j (axis t)) d)
    (a : pattern (right P) (part j (axis i)) e) : coupling P j i t := by
  obtain ⟨l,m,n⟩ := free_key d e
  exact ⟨⟨_,_,h,a⟩,⟨l,h.2 l m,a.2 l n⟩,fun s => ⟨unavoidable h s,unavoidable a s⟩⟩

/-- In the current-depth architecture a signal sent by the other arm has
to distinguish the whole two-way split, even for one revealing letter. -/
theorem message {q : Path → Fin 4} (h : needs f q l) (p : Recovers g q)
    (rect : ∀ u v, ∃ w, f w = f u ∧ g w = g v)
    {m : Path → Y} (send : Recovers g m) :
    Recovers (fun w => (f w,m w)) (fun w => f (l::w)) ↔ Recovers m q := by
  constructor
  · intro run
    apply criterion.mpr
    intro u v e
    obtain ⟨w,b,d⟩ := rect u v
    have r := criterion.mp run w u (Prod.ext b ((criterion.mp send _ _ d).trans e.symm))
    exact ((h.1 w u b).mp r).symm.trans (criterion.mp p _ _ d)
  · intro a
    exact criterion.mpr fun u v e => (h.1 _ _ (congrArg Prod.fst e)).mpr
      (criterion.mp a _ _ (congrArg Prod.snd e))

#print axioms required
#print axioms inside
#print axioms unavoidable
#print axioms interact
#print axioms combine
#print axioms message
end TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Carry.Feed
