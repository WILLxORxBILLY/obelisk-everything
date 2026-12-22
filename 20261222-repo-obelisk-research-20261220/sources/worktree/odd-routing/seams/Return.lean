import Words
namespace Moving
open Compatibility
open ObeliskV6.Bridges.QuaternionFourClass (G gmul)
set_option maxHeartbeats 26000000
set_option maxRecDepth 12000

-- Each candidate site computes its own proposed new value. Admit the
-- write if both sources are active and a visible hole would be clean.
def proposed (r : Bool) (x u v : G) := gmul (compose r u v) x
def allowed (r : Bool) (x u v : G) :=
  active u v && (axis (proposed r x u v) != 0 || proposed r x u v == 0)
def offer (r : Bool) (s : T) (i : Bool) :=
  if i then allowed r s.x s.y s.z else allowed r s.y s.x s.z
def step (r : Bool) (s : T) : T :=
  ⟨if offer r s true then proposed r s.x s.y s.z else s.x,
   if offer r s false then proposed r s.y s.x s.z else s.y,s.z⟩

theorem offerTable : ∀ u v, active u v → ∀ r i,
    (∀ j, offer r (hole i u v) j = decide (j = i)) ∧
    (∀ j, offer r (fill r i u v) j = decide (j = !i)) ∧
    proposed r (compose r u v) u v = 4 ∧
    step r (hole i u v) = fill r i u v ∧
    step r (fill r i u v) = hole (!i) (compose r u v) v := by decide +kernel

theorem visibleWrite : ∀ x u v, active u v → ∀ r, axis (proposed r x u v) =
    Obelisk.Readings.MixedWrites.Persistent.xor (axis x)
      (Obelisk.Readings.MixedWrites.Persistent.F (axis u) (axis v)) := by decide +kernel

def twice (r : Bool) (s : T) := step r (step r s)
def eight (r : Bool) (s : T) := twice r (twice r (twice r (twice r s)))
theorem carry (r i : Bool) (u v : G) (a : active u v) :
    twice r (hole i u v) = hole (!i) (compose r u v) v := by
  obtain ⟨_,_,_,e,f⟩ := offerTable u v a r i
  unfold twice;rw [e,f]

theorem four (r i : Bool) (u v : G) (a : active u v) :
    twice r (twice r (hole i u v)) = hole i (minus u) v ∧ active (minus u) v := by
  obtain ⟨_,_,_,_,_,_,c,b⟩ := pairTable u v a r i
  rw [carry r i u v a,carry r (!i) _ _ b,Bool.not_not,c]
  exact ⟨rfl,by rw [← c];exact (pairTable _ _ b r i).2.2.2.2.2.2.2⟩

theorem cycle (r i : Bool) (u v : G) (a : active u v) :
    eight r (hole i u v) = hole i u v := by
  obtain ⟨h,d⟩ := four r i u v a
  unfold eight
  rw [h,(four r i _ _ d).1,(by decide : ∀ g, minus (minus g) = g) u]

-- All full outputs obtained from clean formation remain factorizable
-- after any slide. Their current factors can change.
def other (i : Bool) (s : T) := if i then s.y else s.x
theorem clean : ∀ x y z : G, ok ⟨x,y,z⟩ → odd ⟨x,y,z⟩ = false → ∀ r,
    let s : T := ⟨x,y,z⟩
    let i := read r s
    active (other i s) z ∧ fill r i (other i s) z = s := by decide +kernel

theorem afterShift (r i : Bool) (u v : G) (a : active u v) (w : List (Fin 3)) :
    let s := shift (fill r i u v) w
    active (other i s) s.z ∧
    fill r i (other i s) s.z = s ∧
    (∀ j, offer r s j = decide (j = !i)) ∧
    step r s = hole (!i) (compose r (other i s) s.z) s.z ∧
    erase r s = hole i (other i s) s.z := by
  intro s
  have b := (pairTable u v a r i).2
  obtain ⟨t,m⟩ := preserved _ b.1 w
  have d : total s = total (fill r i u v) := m
  have e : odd s = false := by unfold odd;rw [d];exact b.2.1
  have k : read r s = i := address r i u v a w
  have c : active (other (read r s) s) s.z ∧ fill r (read r s) (other (read r s) s) s.z = s :=
    clean s.x s.y s.z t e r
  rw [k] at c
  obtain ⟨_,f,_,_,g⟩ := offerTable _ _ c.1 r i
  have h := (pairTable _ _ c.1 r i).2.2.2.2.2.1
  rw [c.2] at f g h
  exact ⟨c.1,c.2,f,g,h⟩
