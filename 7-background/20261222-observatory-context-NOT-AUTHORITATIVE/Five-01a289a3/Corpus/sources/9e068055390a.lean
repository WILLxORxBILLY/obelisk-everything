import FeedHandoff

/-! What is forced at the input of an actual write? Fix the receiver's current depth and vary the partner. Each letter either ignores the partner or separates its two reusable values at every depth. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Carry.Feed
open Privilege Joint Circuit.Routes Auxiliary
set_option maxHeartbeats 16000000
set_option maxRecDepth 6000
set_option synthInstance.maxSize 4096
variable {k : Bool} {u v w : Path} {f : Depth} {Y : Type}
variable {g : Depth} {o : Bool} {i j l d : Key} {x y : E}
variable {a b : Bool} {r s t p q : Key} {P : Chart}

def edgeView (f : Depth) (l : Key) (u : Path) := (f u,f (l::u))

def localOnly (f : Depth) (l : Key) := Recovers f (fun u => f (l::u))

theorem edge_eq (h : Reads o f) (c : form o f i a b) (l : Key) :
    edgeView f l u = edgeView f l v ↔
    f u = f v ∧ (l = hidden i a b ∨ output o u = output o v) := by
  have agree (e : f u = f v) (d : output o u ≠ output o v) :
      f (l::u) = f (l::v) ↔ l = hidden i a b := by
    rw [c,apply_letter,apply_letter]
    exact moves _ _ _ _ _ d ((c _ _).mp e) o l
  rw [edgeView,edgeView,Prod.mk.injEq]
  by_cases t : output o u = output o v
  · have p := h.via (l::u) (l::v) (by rw [apply_letter,apply_letter,t])
    simp only [p,t,or_true]
  · exact and_congr_right fun e => (agree e t).trans (or_iff_left t).symm

theorem hidden_iff (h : Reads o f) (c : form o f i a b) (p : limited f j i) (l : Key) :
    localOnly f l ↔ l = hidden i a b := by
  constructor
  · intro d
    obtain ⟨v,e,n⟩ := p.2.2.2.2.2.2.2.1 []
    have pair : edgeView f l v = edgeView f l [] := Prod.ext e (criterion.mp d v [] e)
    exact ((edge_eq h c l).mp pair).2.resolve_right (fun z => n (((activity h).mpr z).2 i))
  · exact fun z => criterion.mpr fun _ _ e =>
      congrArg Prod.snd ((edge_eq h c l).mpr ⟨e,.inl z⟩)

theorem reveals (h : Reads o f) (c : form o f i a b) (n : l ≠ hidden i a b) :
    edgeView f l u = edgeView f l v ↔ output o u = output o v := by
  rw [edge_eq h c,or_iff_right n]
  exact ⟨And.right,fun e => ⟨h.via _ _ e,e⟩⟩

/-- Allow the receiving state to contain arbitrary hidden data. Whenever
the depth is already readable, its next response requires exactly the
partner's reusable part on each revealing letter. -/
theorem incoming (h : Reads o f) (c : form o f i a b) (n : l ≠ hidden i a b)
    (p : limited g j t) (link : supplies f g (part j (axis t)))
    {S : Path → Y → Prop} (now : keeps S f) :
    keeps S (fun u => f (l::u)) ↔ keeps S (part j (axis t)) := by
  have run := (link _ _ p.2.1).mpr (criterion.mpr fun _ _ e => e)
  have full := (recover_output h).mp run
  constructor
  · intro d
    apply decoder.mpr
    intro u v z e y
    have out := (reveals h c n).mp
      (Prod.ext (decoder.mp now _ _ z e y) (decoder.mp d _ _ z e y))
    exact congrArg (foldTo _ _) (vis_of_output out)
  · intro k
    apply decoder.mpr
    intro u v z e y
    have out := criterion.mp full u v
      (Prod.ext (decoder.mp now _ _ z e y) (decoder.mp k _ _ z e y))
    exact congrArg Prod.snd ((reveals h c n).mpr out)

theorem two_inputs (h : Reads o f) (c : form o f i a b)
    (p : limited g j t) (link : supplies f g (part j (axis t))) (n : l ≠ r)
    {S : Path → Y → Prop} (now : keeps S f) :
    (keeps S (fun u => f (l::u)) ∧ keeps S (fun u => f (r::u))) ↔
      keeps S (part j (axis t)) := by
  have response (k : Key) (q : keeps S (part j (axis t))) :
      keeps S (fun u => f (k::u)) := by
    have run := (link _ _ p.2.1).mpr (criterion.mpr fun _ _ e => e)
    exact decoder.mpr fun u v z x y => criterion.mp (run [k]) u v
      (Prod.ext (decoder.mp now _ _ z x y) (decoder.mp q _ _ z x y))
  refine ⟨fun e => ?_,fun z => ⟨response l z,response r z⟩⟩
  by_cases m : l = hidden i a b
  · exact (incoming h c (fun x => n (m.trans x.symm) : r ≠ hidden i a b) p link now).mp e.2
  · exact (incoming h c m p link now).mp e.1

theorem from_partner (h : Reads o f) (c : form o f i a b) (n : l ≠ hidden i a b)
    (p : limited g j t) (link : supplies f g (part j (axis t))) (rect : ∀ u v, ∃ w, f w = f u ∧ g w = g v)
    (u v : Path) : ∃ w, f w = f u ∧ g w = g v ∧
      (f (l::w) = f (l::u) ↔ part j (axis t) v = part j (axis t) u) := by
  obtain ⟨w,x,y⟩ := rect u v
  have eq := criterion.mp p.2.1 _ _ y
  have run := (link _ _ p.2.1).mpr (criterion.mpr fun _ _ e => e)
  refine ⟨w,x,y,?_⟩
  rw [← eq]
  exact ⟨fun d => congrArg (foldTo _ _) (vis_of_output
    ((reveals h c n).mp (Prod.ext x d))),
    fun d => criterion.mp (run [l]) w u (Prod.ext x d)⟩

#print axioms edge_eq
#print axioms hidden_iff
#print axioms reveals
#print axioms incoming
#print axioms two_inputs
#print axioms from_partner
end TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Carry.Feed
