namespace Workshop
open EncounterOrigin BoundaryFoundation
open CommonOnly (aa bb e)
open ObeliskV6.Bridges.QuaternionClass (Q)
set_option autoImplicit false
set_option maxHeartbeats 260000

-- One opening, including every possible subsequent experiment.
def shadow (c : Bool) : Rule := if c then ⟨false,true,true,true⟩ else ⟨true,true,false,true⟩
def branch (d : Seed) (c : Bool) (r : Rule) :=
  (physical d r [],fun w : W => physical d r (c::w))
theorem shadowEq (d : Seed) (c : Bool) : branch d c retain=branch d c (shadow c) := by
  apply Prod.ext
  · rfl
  · funext t
    change physical d retain (c::t) = physical d (shadow c) (c::t)
    have h : status (shadow c) (c::t)=true := by
      cases c
      · exact stays (shadow false) rfl rfl t
      · exact stays (shadow true) rfl rfl t
    rw [realization,realization,full,h]
theorem oneOpening (d : Seed) (c : Bool) :
    ¬ Reads (branch d c) (Goal d) := by
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  intro h
  have k := h retain (shadow c) (shadowEq d c)
  have hr : Goal d retain := (origin _ _).mpr rfl
  rw [k,origin] at hr
  cases c <;> simp [shadow,retain] at hr

def stops (d : Seed) (r : Rule) := ((read d r aa).1,(read d r bb).1)
theorem twoOpenings (d : Seed) : Reads (stops d) (Goal d) := by
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  intro r s eq
  simp only [stops,observed] at eq
  apply propext
  rw [twoDoubles,twoDoubles,(Prod.mk.inj eq).1,(Prod.mk.inj eq).2]

-- Forgetting the opening is an actual collision of the whole routed state.
theorem coalesce (d : Seed) (c : Bool) (w : W) :
    physical d retain (e++(c::w)) = physical d retain (c::w) := by
  rw [realization,realization,fourth,full]
  exact Prod.ext (congrArg (held d) (full false (false::false::false::c::w))) rfl

def past (b : Bool) : W := if b then e else []
theorem repair (d : Seed) (c : Bool) {Y : Type} (tag : Bool → Y) :
    Reads (fun b => ((fun t : W => physical d retain (past b ++ (c::t))),tag b))
      (fun b => Future (read d retain) (past b)) ↔ tag false ≠ tag true := by
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h k
    have q := h false true
    simp only [past,Bool.false_eq_true,ite_false,ite_true,List.nil_append,coalesce,k] at q
    exact ((origin d retain).mpr rfl).2 e (by decide) (q trivial).symm
  · intro h u v eq
    have j := (Prod.mk.inj eq).2
    have z : u=v := by
      cases u <;> cases v
      · rfl
      · exact (h j).elim
      · exact (h j.symm).elim
      · rfl
    rw [z]

def idx9 : W → Option Q
| [] => none
| c::w => some (code (c::w))
def sample : Option Q → W
| none => []
| some i => rep i
theorem onto (i : Option Q) : idx9 (sample i)=i := by
  cases i with
  | none => rfl
  | some i => exact (by decide +kernel : ∀ j : Q, idx9 (rep j)=some j) i

theorem nine (d : Seed) (u v : W) :
    Future (read d retain) u=Future (read d retain) v ↔ idx9 u=idx9 v := by
  rw [Workshop.split]
  have h : status retain []=false := rfl
  cases u <;> cases v <;> simp [idx9,h,full]
theorem nineCost (d : Seed) {Y : Type} (tag : W → Y) :
    Reads tag (Future (read d retain)) ↔ ∀ u v, tag u=tag v → idx9 u=idx9 v := by
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  simp only [nine]
theorem nineEnough (d : Seed) : Reads idx9 (Future (read d retain)) := by
  rw [nineCost];exact fun _ _ h => h
theorem nineNeeded (d : Seed) {Y : Type} (tag : W → Y)
    (h : Reads tag (Future (read d retain))) : Function.Injective (tag ∘ sample) := by
  intro i j eq
  simpa only [onto] using (nineCost d tag).mp h _ _ (show tag (sample i)=tag (sample j) from eq)
end Workshop
