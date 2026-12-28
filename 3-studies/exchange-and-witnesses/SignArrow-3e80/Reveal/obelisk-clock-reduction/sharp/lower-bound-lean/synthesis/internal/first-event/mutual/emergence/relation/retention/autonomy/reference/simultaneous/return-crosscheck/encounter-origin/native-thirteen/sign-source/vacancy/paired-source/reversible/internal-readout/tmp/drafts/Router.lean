import Boundary
namespace Router
open CommonOnly Crossing
open EncounterOrigin (Reads)
set_option autoImplicit false
set_option maxHeartbeats 4000000
variable {X : Type} (U : Bool → X ≃ X) (c : X → Bool)
def act (x : X) := U (c x) x
def back (y : X) := c ((U false).symm y)

theorem transport : Function.Bijective (act U c) ↔
    ∀ y, back U c y = c ((U true).symm y) := by
  constructor
  · intro bij y
    unfold back
    cases a : c ((U false).symm y) <;> cases b : c ((U true).symm y)
    · rfl
    · have h : (U false).symm y=(U true).symm y :=
        bij.1 (by simp [act,a,b])
      rw [h,b] at a
      contradiction
    · obtain ⟨x,h⟩ := bij.2 y
      subst y
      cases p : c x
      · simp [act,p] at a
      · simp [act,p] at b
    · rfl
  · intro h
    have e (b : Bool) (x : X) : back U c (U b x)=c x := by
      cases b
      · simp [back]
      · rw [h,Equiv.symm_apply_apply]
    constructor
    · intro x y a
      have j := congrArg (back U c) a
      unfold act at j a
      rw [e,e] at j
      rw [j] at a
      exact (U _).injective a
    · intro y
      refine ⟨(U (back U c y)).symm y,?_⟩
      have p : c ((U (back U c y)).symm y)=back U c y := by
        cases l : back U c y
        · exact l
        · exact (h y).symm.trans l
      rw [act,p,Equiv.apply_symm_apply]

def hit (e : X × Bool) := U e.2 e.1
def flash (y : X) := back U c y = c y
theorem previous (h : Function.Bijective (act U c)) (x : X) (b : Bool) :
    back U c (U b x)=c x := by
  cases b
  · simp [back]
  · rw [(transport U c).mp h,Equiv.symm_apply_apply]
theorem intrinsic (h : Function.Bijective (act U c)) :
    Reads (hit U) (fun e => c e.1) ∧
    ∀ x b, flash U c (U b x) ↔ c x=c (U b x) := by
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro x y a
    exact (previous U c h _ _).symm.trans
      ((congrArg (back U c) a).trans (previous U c h _ _))
  · intro x b
    rw [flash,previous U c h]
theorem involutions (h : Function.Bijective (act U c))
    (i : ∀ b, Function.Involutive (U b)) (x : X) : c (U false x)=c (U true x) := by
  have t (b : Bool) : c (U b x)=back U c x := by
    have p := previous U c h (U b x) b
    rw [i b x] at p
    exact p.symm
  exact (t false).trans (t true).symm

def paired := Boundary.model (Boundary.signal 3 true)
theorem nativeChoice (s : Native.Seed) (w : W) :
    Native.next (FirstVisit.State (PairedDevice.observed s) w)=paired w := by
  rw [(PairedDevice.complete s).1,FirstVisit.State,Vacancy.productRep,Paired.mechanical]
  exact (by decide +kernel : ∀ i : I, Native.next (FirstVisit.C (rep i),Vacancy.lamp 1 i)=
    Boundary.signal 3 true i) (idx w)

def report (z : W × Bool) := Packing.label (z.1++[z.2])
def lit (z : W × Bool) := paired z.1 == paired (z.1++[z.2])
theorem minimum {Y : Type} (r : W × Bool → Y)
    (h : Reads (fun z => (report z,r z)) lit) :
    r ([false],false)≠r ([true],true) := by
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres] at h
  intro eq
  exact (by decide +kernel : lit ([false],false)≠lit ([true],true))
    (h _ _ (Prod.ext (by decide +kernel : report ([false],false)=report ([true],true)) eq))
theorem repair : Reads (fun z : W × Bool => (report z,paired z.1)) lit := by
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  intro x y e
  have p : ∀ i j : I, Packing.read i=Packing.read j →
      Boundary.signal 3 true i=Boundary.signal 3 true j := by decide +kernel
  have q : paired (x.1++[x.2])=paired (y.1++[y.2]) := p _ _ (congrArg Prod.fst e)
  unfold lit
  rw [q,show paired x.1=paired y.1 from congrArg Prod.snd e]

theorem noPast {s : Sensor} (d : D s) (a : Split s) (l : Local s)
    (u : W) (p : Boundary.Earlier s u) : u.length≤3 := by
  obtain ⟨k,h⟩ := Boundary.seven d a l
  rw [h,(Boundary.past _ _ _).1] at p
  have t : ∀ j : Boundary.K, ∀ i : I, Boundary.allowed j i →
      i.val<8 ∧ (rep i).length≤3 := by decide +kernel
  obtain ⟨b,c'⟩ := t _ _ p
  rw [Vacancy.spelling u b]
  exact c'
theorem nativePast (u : W) : Boundary.Earlier paired u ↔
    u=[] ∨ u=[false] ∨ u=[true,false] := by
  rw [paired,(Boundary.past _ _ _).1]
  constructor
  · intro p
    have t : ∀ i : I, Boundary.allowed 3 i →
        i.val<8 ∧ (rep i=[] ∨ rep i=[false] ∨ rep i=[true,false]) := by decide +kernel
    rw [Vacancy.spelling u (t _ p).1]
    exact (t _ p).2
  · rintro (rfl|rfl|rfl) <;> decide +kernel
end Router
#print axioms Router.transport
#print axioms Router.previous
#print axioms Router.intrinsic
#print axioms Router.involutions
#print axioms Router.nativeChoice
#print axioms Router.minimum
#print axioms Router.repair
#print axioms Router.noPast
#print axioms Router.nativePast
