import CarryResult

/-! Classify the observed equality on a band arm. The two sign choices are derived from the old depth fibres. No values or labels of the rational depths are fixed. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Carry.Feed
open Privilege Joint Circuit.Routes Auxiliary
set_option maxHeartbeats 16000000
set_option maxRecDepth 6000
set_option synthInstance.maxSize 4096
variable {k : Bool} {u v w : Path} {f : Depth} {Y : Type}
variable {g : Depth} {o : Bool} {i j l d : Key} {x y : E}

def gen (i : Key) := output false [i]
def signed (a : Bool) (x : E) := if a then flip true x else x

/-- The two pairs of visible classes are {0,i} and {i+1,i+2}. -/
def code (i : Key) (a b : Bool) (x : E) :=
  if x = signed a (gen i) then (0:E)
  else if x = flip true (signed a (gen i)) then (2:E)
  else if x = signed b (gen (i+2)) then gen (i+1)
  else if x = flip true (signed b (gen (i+2))) then flip true (gen (i+1))
  else x

def form (o : Bool) (f : Depth) (i : Key) (a b : Bool) :=
  ∀ u v, f u = f v ↔ code i a b (output o u) = code i a b (output o v)

def value (f : Depth) (x : E) := f (rep x)

theorem observed_value (h : Reads o f) (u) :
    value f (output o u) = f u := h.via _ _ (represented _ _)

theorem different (h : Reads o f) (e : value f x = value f y)
    (same : Two.vis x = Two.vis y) : x = y := by
  have t : visibleAt (rep x) = visibleAt (rep y) := by
    rw [← vis_value o,← vis_value o (rep y),represented,represented,same]
  have d := h.sign _ _ t e
  rwa [represented,represented] at d

theorem gap (h : Reads o f) (p : limited f j i) (n : i ≠ j)
    (e : value f x = value f y) (ne : x ≠ y) :
    Circuit.xor (Two.vis x) (Two.vis y) = axis i := by
  have same := criterion.mp p.2.1 (rep x) (rep y) e
  unfold part at same
  rw [← vis_value o,← vis_value o (rep y),represented,represented] at same
  exact (by unfold foldTo; decide +kernel : ∀ i j x y, i ≠ j →
    foldTo j (axis i) x = foldTo j (axis i) y → x ≠ y → Circuit.xor x y = axis i)
    _ _ _ _ n same (fun t => ne (different h e t))

theorem twin (h : Reads o f) (p : limited f j i) (n : i ≠ j) (x : E) :
    ∃ y, value f x = value f y ∧ Circuit.xor (Two.vis x) (Two.vis y) = axis i := by
  obtain ⟨v,e,t⟩ := p.2.2.2.2.2.2.2.1 (rep x)
  have s : value f x = value f (output o v) := e.symm.trans (observed_value h v).symm
  refine ⟨_,s,gap h p n s ?_⟩
  intro eq
  have b : output o v = output o (rep x) := eq.symm.trans (represented _ _).symm
  exact t (((activity h).mpr b).2 i)

theorem minus (h : Reads o f) (p : limited f j i) (n : i ≠ j)
    (e : value f x = value f y) :
    value f (flip true x) = value f (flip true y) := by
  by_cases eq : x = y
  · rw [eq]
  obtain ⟨z,r,t⟩ := twin h p n (flip true x)
  have ne : z ≠ y := by
    rintro rfl
    exact (unitE true x).2.2.1 (different h (r.trans e.symm)
      ((by decide : ∀ x, Two.vis (flip true x) = Two.vis x) _))
  have d := gap h p n e eq
  have z' : z = flip true y :=
    (by decide +kernel : ∀ x y z, Circuit.xor (Two.vis (flip true x)) (Two.vis z) =
      Circuit.xor (Two.vis x) (Two.vis y) → z ≠ y → z = flip true y)
      _ _ _ (t.trans d.symm) ne
  rwa [← z']

theorem compress (h : Reads o f) (p : limited f j i) (n : i ≠ j) :
    ∃ a b, form o f i a b := by
  obtain ⟨y,e,t⟩ := twin h p n 0
  obtain ⟨z,d,r⟩ := twin h p n (gen (i+1))
  obtain ⟨a,rfl⟩ := (by decide : ∀ i y, Circuit.xor (Two.vis 0) (Two.vis y) = axis i →
    ∃ a, y = signed a (gen i)) _ _ t
  obtain ⟨b,rfl⟩ := (by decide : ∀ i z, Circuit.xor (Two.vis (gen (i+1))) (Two.vis z) = axis i →
    ∃ b, z = signed b (gen (i+2))) _ _ r
  have eq (x) : value f (code i a b x) = value f x := by
    have me := minus h p n e
    have md := minus h p n d
    change value f 2 = _ at me
    unfold code
    split <;> first | (subst x; assumption) | skip
    split <;> first | (subst x; assumption) | skip
    split <;> first | (subst x; assumption) | skip
    split <;> first | (subst x; assumption) | rfl
  refine ⟨a,b,fun u v => ?_⟩
  rw [← observed_value h u,← observed_value h v,← eq (output o u),← eq (output o v)]
  refine ⟨fun same => ?_,congrArg (value f)⟩
  apply Classical.byContradiction
  intro bad
  have no := gap h p n same bad
  exact (by decide +kernel : ∀ i a b x y,
    Circuit.xor (Two.vis (code i a b x)) (Two.vis (code i a b y)) ≠ axis i) _ _ _ _ _ no

#print axioms observed_value
#print axioms different
#print axioms gap
#print axioms twin
#print axioms minus
#print axioms compress
end TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Carry.Feed
