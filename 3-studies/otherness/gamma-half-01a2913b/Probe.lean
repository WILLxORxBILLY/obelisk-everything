import Obelisk

namespace GammaHalf
open Obelisk.ExteriorField Obelisk.SharedPorts
open ObeliskV6.Forms.Traceless ObeliskV6.Forms.Traceless.Traceless
open ObeliskV6.Forms.HarmonicQuadruple (M2)
open ObeliskV6.Bridges.ExcitationJoin

def scale (k : Rat) (P : M2 Rat) : M2 Rat := ⟨k*P.a,k*P.b,k*P.c,k*P.d⟩
def proj (A : Traceless) : M2 Rat := ⟨(1+A.a)/2,A.b/2,A.c/2,(1-A.a)/2⟩
def compress (A B : Traceless) := ((proj A).mul (proj B)).mul (proj A)
def Half (A B : Traceless) := compress A B = scale (1/2) (proj A)

theorem idem (A : Traceless) (ha : A.sq = 1) : (proj A).mul (proj A) = proj A := by
  simp only [proj,M2.mul,M2.mk.injEq,Traceless.sq] at *
  refine ⟨?_,?_,?_,?_⟩ <;> grind

theorem formula (A B : Traceless) (ha : A.sq = 1) :
    compress A B = scale ((2 + A.trMul B)/4) (proj A) := by
  simp only [compress,proj,M2.mul,M2.mk.injEq,scale,trMul,Traceless.sq] at *
  refine ⟨?_,?_,?_,?_⟩ <;> grind

theorem half_iff (A B : Traceless) (ha : A.sq = 1) :
    Half A B ↔ A.trMul B = 0 := by
  unfold Half
  rw [formula A B ha]
  constructor
  · intro h
    have e := congrArg (fun m : M2 Rat => m.a + m.d) h
    simp only [scale,proj] at e
    grind
  · intro h
    rw [h]
    rw [show ((2+0)/4 : Rat) = 1/2 by grind]

def via (A B : Traceless) (u w : Rat) := A.app (B.app u w).1 (B.app u w).2
def wire (A B : Traceless) (u w : Rat) :=
  (via A B u w).1 * (via B A u w).2 - (via A B u w).2 * (via B A u w).1

theorem wire_eq (A B : Traceless) (u w : Rat) :
    2 * wire A B u w = -A.trMul B * (A.comm B).fixPoly u w := by
  simp only [wire,via,app,trMul,comm,fixPoly]; grind

theorem wire_test (A B : Traceless) (ha : A.sq = 1) (hj : (A.comm B).sq < 0)
    (u w : Rat) (hw : u ≠ 0 ∨ w ≠ 0) : Half A B ↔ wire A B u w = 0 := by
  rw [half_iff A B ha]
  have h := wire_eq A B u w
  have hn : (A.comm B).fixPoly u w ≠ 0 := fun e => by
    have := interior_no_port _ hj u w e
    grind
  grind

theorem linked_test (E F : Excitation Rat) (link : Linked E F)
    (u w : Rat) (hw : u ≠ 0 ∨ w ≠ 0) :
    (elt E).trMul (elt F) = 0 ↔ wire (elt E) (elt F) u w = 0 := by
  have h := wire_eq (elt E) (elt F) u w
  have hj := (trichotomy_agree _ _).2.1.mp link
  have hn : ((elt E).comm (elt F)).fixPoly u w ≠ 0 := fun e => by
    have := interior_no_port _ hj u w e
    grind
  grind

theorem response_forces (A J : Traceless) (ha : A.sq = 1) (k : Rat) :
    Half A ((A.comm J).smul k) := by
  rw [half_iff _ _ ha]
  simp only [smul,comm,trMul]; grind

theorem response_square (A J : Traceless) (ha : A.sq = 1) :
    (A.comm J).sq = A.trMul J * A.trMul J - 4 * J.sq := by
  simp only [comm,trMul,Traceless.sq] at *
  grind

theorem back (A B : Traceless) (ha : A.sq = 1) :
    A.comm (A.comm B) = (⟨4*B.a-2*A.trMul B*A.a,4*B.b-2*A.trMul B*A.b,
      4*B.c-2*A.trMul B*A.c⟩ : Traceless) := by
  simp only [comm,trMul,Traceless.sq,Traceless.mk.injEq] at *
  refine ⟨?_,?_,?_⟩ <;> grind

theorem closure (A B : Traceless) (ha : A.sq = 1) :
    Half A B ↔ A.comm (A.comm B) = B.smul 4 := by
  constructor
  · intro h
    rw [back A B ha,(half_iff _ _ ha).mp h]
    simp only [smul,Traceless.mk.injEq]
    grind
  · intro h
    have k := response_forces A (A.comm B) ha (1/4)
    rw [h] at k
    have e : (B.smul 4).smul (1/4) = B := by
      cases B
      simp only [smul,Traceless.mk.injEq]
      grind
    rwa [e] at k

theorem discr (A J : Traceless) :
    (A.comm J).sq = A.trMul J * A.trMul J - 4 * A.sq * J.sq := by
  simp only [Traceless.sq,trMul,comm]; grind

theorem transverse (N J : Traceless) (hn : N.sq = 0) (nz : N ≠ Traceless.zero)
    (hj : J.sq < 0) : N.trMul J ≠ 0 := by
  intro he
  obtain ⟨hk,hv⟩ := kerVec_spec N nz hn
  let u := (kerVec N).1
  let w := (kerVec N).2
  change N.app u w = (0,0) at hk
  have hk' : N.app (J.app u w).1 (J.app u w).2 = (0,0) := by
    simp only [app,Prod.mk.injEq,trMul] at hk he ⊢
    constructor <;> grind
  have h0 := kill_two N u w (J.app u w).1 (J.app u w).2 hk hk'
  have heq : J.fixPoly u w = 0 := by
    simp only [app,fixPoly,ObeliskV6.Forms.BinaryForm.Same] at h0 ⊢
    grind
  have := interior_no_port J hj u w heq
  exact hv.elim (fun e => e this.1) (fun e => e this.2)

def first (N J : Traceless) := (N.comm J).smul (1 / N.trMul J)

theorem first_spec (N J : Traceless) (hn : N.sq = 0) (nz : N ≠ Traceless.zero)
    (hj : J.sq < 0) : (first N J).sq = 1 ∧ (first N J).trMul J = 0 := by
  have hx := transverse N J hn nz hj
  have hs := discr N J
  rw [hn] at hs
  constructor
  · have hscale (B : Traceless) (s : Rat) : (B.smul s).sq = s*s*B.sq := by
      simp only [smul,Traceless.sq]; grind
    rw [first,hscale,hs]
    generalize N.trMul J = t at *
    grind
  · simp only [first,smul,trMul,comm]; grind

theorem from_boundary (N J : Traceless) (hn : N.sq = 0) (nz : N ≠ Traceless.zero)
    (hj : J.sq < 0) (s : Rat) (hs : s*s = -J.sq) :
    let A := first N J
    let B := (A.comm J).smul (1/(2*s))
    A.sq = 1 ∧ B.sq = 1 ∧ Half A B ∧ Half B A := by
  obtain ⟨ha,ht⟩ := first_spec N J hn nz hj
  let A := first N J
  let B := (A.comm J).smul (1/(2*s))
  have hb : B.sq = 1 := by
    have sc (C : Traceless) (k : Rat) : (C.smul k).sq = k*k*C.sq := by
      simp only [smul,Traceless.sq]; grind
    unfold B A
    rw [sc,response_square _ _ ha,ht]
    have : s ≠ 0 := by grind
    grind
  have h : Half A B := response_forces A J ha _
  refine ⟨ha,hb,h,(half_iff B A hb).mpr ?_⟩
  have e : B.trMul A = A.trMul B := by simp only [trMul]; grind
  rw [e]
  exact (half_iff A B ha).mp h

def E : Excitation Rat := ⟨⟨1,0⟩,⟨0,2⟩⟩
def F0 : Excitation Rat := ⟨⟨1,1⟩,⟨-1,1⟩⟩
def F1 : Excitation Rat := ⟨⟨1,1/2⟩,⟨-1,2⟩⟩
theorem collision :
    Linked E F0 ∧ Linked E F1 ∧ (elt E).comm (elt F0) = (elt E).comm (elt F1) ∧
    (elt E).sq = 1 ∧ (elt F0).sq = 1 ∧ ((elt F1).smul (4/5)).sq = 1 ∧
    Half (elt E) (elt F0) ∧ ¬ Half (elt E) ((elt F1).smul (4/5)) ∧
    compress (elt E) ((elt F1).smul (4/5)) = scale (4/5) (proj (elt E)) := by
  unfold Half Linked
  decide +kernel

theorem same_cross (w : Port Rat) : cross E F0 w = cross E F1 w := by
  rw [cross_agree,cross_agree,collision.2.2.1]

-- The two-element subdomain already rules out a decoder for any larger domain containing it.
def observed (x : Bool) := (elt E).comm (elt (if x then F0 else F1))
def wanted (x : Bool) := Half (elt E) (if x then elt F0 else (elt F1).smul (4/5))

theorem impossible : ¬ (∃ d : {y // ∃ x, observed x = y} → Prop,
    ∀ x, d ⟨observed x,x,rfl⟩ = wanted x) := by
  intro f
  have h := (Obelisk.recovery_iff_constant_on_fibres observed wanted).mp f true false collision.2.2.1
  exact collision.2.2.2.2.2.2.2.1 (h.mp collision.2.2.2.2.2.2.1)

theorem minimal (X : Type) (sensor : Bool → X)
    (h : ∀ i j, observed i = observed j → sensor i = sensor j → wanted i = wanted j) :
    sensor true ≠ sensor false := by
  intro hs
  have k := h true false collision.2.2.1 hs
  exact collision.2.2.2.2.2.2.2.1 (k.mp collision.2.2.2.2.2.2.1)

theorem split_iff (A J : Traceless) (ha : A.sq = 1) (ht : A.trMul J = 0)
    (hj : J.sq < 0) :
    (∃ k : Rat, ((A.comm J).smul k).sq = 1) ↔ ∃ s : Rat, s*s = -J.sq := by
  have hscale (k : Rat) : ((A.comm J).smul k).sq = k*k*(A.comm J).sq := by
    simp only [smul,Traceless.sq]; grind
  constructor
  · rintro ⟨k,h⟩
    rw [hscale,response_square A J ha,ht] at h
    exact ⟨2*k*(-J.sq),by grind⟩
  · rintro ⟨s,h⟩
    refine ⟨1/(2*s),?_⟩
    rw [hscale,response_square A J ha,ht]
    have : s ≠ 0 := by grind
    grind

-- A^2 = I. On the traceless representative B, conjugation is tr(AB) A - B.
def conjA (A B : Traceless) : Traceless :=
  ⟨A.trMul B*A.a-B.a,A.trMul B*A.b-B.b,A.trMul B*A.c-B.c⟩

theorem conjugation (A B : Traceless) (ha : A.sq = 1) :
    (conjA A B).matrix = (A.matrix.mul B.matrix).mul A.matrix := by
  simp only [conjA,matrix,M2.mul,M2.mk.injEq,trMul,Traceless.sq] at *
  refine ⟨?_,?_,?_,?_⟩ <;> grind

theorem natural_iff (A B : Traceless) (ha : A.sq = 1) (fresh : A.comm B ≠ Traceless.zero) :
    (∃ k : Rat, conjA A B = B.smul k) ↔ Half A B := by
  constructor
  · rintro ⟨k,h⟩
    have e : (A.comm B).smul (k+1) = Traceless.zero := by
      simp only [conjA,smul,Traceless.mk.injEq] at h
      simp only [smul,comm,Traceless.zero,Traceless.mk.injEq]
      refine ⟨?_,?_,?_⟩ <;> grind
    have hk : k = -1 := by
      generalize A.comm B = T at e fresh
      cases T
      simp only [smul,Traceless.zero,Traceless.mk.injEq] at e fresh
      grind
    rw [half_iff _ _ ha]
    rw [hk] at h
    simp only [conjA,smul,Traceless.mk.injEq] at h
    simp only [Traceless.sq] at ha
    grind
  · intro h
    refine ⟨-1,?_⟩
    simp only [conjA,(half_iff _ _ ha).mp h,smul,Traceless.mk.injEq]
    grind

theorem preserves (A T : Traceless) (ha : A.sq = 1) (ht : A.trMul T = 0) (u w : Rat) :
    T.fixPoly (A.app u w).1 (A.app u w).2 = T.fixPoly u w := by
  simp only [app,fixPoly,Traceless.sq,trMul] at *
  grind

theorem contact_symmetry (N J : Traceless) (hn : N.sq = 0) (nz : N ≠ Traceless.zero)
    (hj : J.sq < 0) (u w : Rat) :
    let A := first N J
    N.fixPoly (A.app u w).1 (A.app u w).2 = N.fixPoly u w ∧
    J.fixPoly (A.app u w).1 (A.app u w).2 = J.fixPoly u w := by
  obtain ⟨ha,ht⟩ := first_spec N J hn nz hj
  have h : (first N J).trMul N = 0 := by simp only [first,trMul,comm,smul]; grind
  exact ⟨preserves _ _ ha h u w,preserves _ _ ha ht u w⟩

theorem contact_forces (N J B : Traceless) (hn : N.sq = 0) (nz : N ≠ Traceless.zero)
    (hj : J.sq < 0) (hb : B.sq = 1) (fresh : (first N J).comm B ≠ Traceless.zero)
    (stable : ∃ k : Rat, conjA (first N J) B = B.smul k) :
    Half (first N J) B ∧ Half B (first N J) := by
  have ha := (first_spec N J hn nz hj).1
  have h := (natural_iff _ _ ha fresh).mp stable
  refine ⟨h,(half_iff _ _ hb).mpr ?_⟩
  have he := (half_iff _ _ ha).mp h
  simp only [trMul] at he ⊢
  grind

def mix (x : Rat) (N : Traceless) (y : Rat) (J : Traceless) : Traceless :=
  ⟨x*N.a+y*J.a,x*N.b+y*J.b,x*N.c+y*J.c⟩

theorem mix_square (x : Rat) (N : Traceless) (y : Rat) (J : Traceless) :
    (mix x N y J).sq = x*x*N.sq + x*y*N.trMul J + y*y*J.sq := by
  simp only [mix,Traceless.sq,trMul]; grind

-- L = J / t.  M = L N L.  B = N + M = (1 - sq J / t^2) N + J / t.
def complete (N J : Traceless) :=
  mix (1 - J.sq / (N.trMul J * N.trMul J)) N (1 / N.trMul J) J

theorem complete_spec (N J : Traceless) (hn : N.sq = 0) (ht : N.trMul J ≠ 0) :
    (complete N J).sq = 1 ∧ (first N J).trMul (complete N J) = 0 := by
  constructor
  · rw [complete,mix_square,hn]
    generalize N.trMul J = t at *
    grind
  · have h (x y z : Rat) : ((N.comm J).smul z).trMul (mix x N y J) = 0 := by
      simp only [comm,smul,trMul,mix]; grind
    exact h _ _ _

theorem no_root (N J : Traceless) (hn : N.sq = 0) (nz : N ≠ Traceless.zero)
    (hj : J.sq < 0) :
    let A := first N J
    let B := complete N J
    A.sq = 1 ∧ B.sq = 1 ∧ Half A B ∧ Half B A := by
  obtain ⟨ha,_⟩ := first_spec N J hn nz hj
  obtain ⟨hb,h⟩ := complete_spec N J hn (transverse N J hn nz hj)
  refine ⟨ha,hb,(half_iff _ _ ha).mpr h,(half_iff _ _ hb).mpr ?_⟩
  simp only [trMul] at h ⊢
  grind

theorem contraction (N J : Traceless) (ht : N.trMul J ≠ 0) :
    (N.matrix.mul (J.smul (1 / N.trMul J)).matrix) = proj (first N J) := by
  have e (k : Rat) (hk : k*N.trMul J = 1) :
      (N.matrix.mul (J.smul k).matrix) = proj ((N.comm J).smul k) := by
    simp only [M2.mul,matrix,proj,smul,comm,trMul,M2.mk.injEq] at hk ⊢
    refine ⟨?_,?_,?_,?_⟩ <;> grind
  exact e _ (by grind)

theorem boundary_contact (p : Port Rat) (hp : IsDirection p)
    (J : Traceless) (hj : J.sq < 0) :
    let N := elt ⟨p,p⟩
    N.sq = 0 ∧ N ≠ Traceless.zero ∧
      Half (first N J) (complete N J) ∧ Half (complete N J) (first N J) := by
  let N := elt ⟨p,p⟩
  have hn : N.sq = 0 := by
    have h := norm_agree (⟨p,p⟩ : Excitation Rat)
    rw [norm_eq,bracket_self] at h
    unfold N
    grind
  have nz : N ≠ Traceless.zero := by
    simp only [N,elt,pr,ObeliskV6.Forms.PortCrossRatio.portElt,Traceless.zero,
      IsDirection] at hp ⊢
    grind
  exact ⟨hn,nz,(no_root N J hn nz hj).2.2⟩

theorem match_scale (N J : Traceless) (ht : N.trMul J ≠ 0) :
    J.trMul (complete N J) = 0 ↔ N.trMul J * N.trMul J = -J.sq := by
  have e (x y : Rat) : J.trMul (mix x N y J) = x*N.trMul J + 2*y*J.sq := by
    simp only [mix,trMul,Traceless.sq]; grind
  rw [complete,e]
  generalize N.trMul J = t at *
  grind

theorem returns (N J : Traceless) (hn : N.sq = 0) (nz : N ≠ Traceless.zero)
    (hj : J.sq < 0) : (∃ k : Rat, (first N J).comm (complete N J) = J.smul k) ↔
    N.trMul J * N.trMul J = -J.sq := by
  have ht := transverse N J hn nz hj
  obtain ⟨ha,_⟩ := first_spec N J hn nz hj
  obtain ⟨hb,h⟩ := complete_spec N J hn ht
  constructor
  · rintro ⟨k,he⟩
    have hsc (T : Traceless) : (T.smul k).sq = k*k*T.sq := by
      simp only [smul,Traceless.sq]; grind
    have hc := response_square _ (complete N J) ha
    rw [he,hsc,h,hb] at hc
    have hk : k ≠ 0 := by intro e; rw [e] at hc; grind
    have hu (U V : Traceless) : (U.comm V).trMul V = 0 := by
      simp only [comm,trMul]; grind
    have e := hu (first N J) (complete N J)
    rw [he] at e
    apply (match_scale N J ht).mp
    simp only [smul,trMul] at e ⊢
    grind
  · intro h0
    have h1 : complete N J = mix 2 N (1 / N.trMul J) J := by
      unfold complete
      have hk : 1 - J.sq / (N.trMul J * N.trMul J) = 2 := by
        generalize N.trMul J = t at *
        grind
      rw [hk]
    rw [h1]
    refine ⟨-2/N.trMul J,?_⟩
    have e (x : Rat) : ((N.comm J).smul x).comm (mix 2 N x J) =
        mix (4*x*N.trMul J + 4*x*x*J.sq) N (-2*x*x*N.trMul J) J := by
      simp only [comm,smul,mix,trMul,Traceless.sq,Traceless.mk.injEq] at hn ⊢
      refine ⟨?_,?_,?_⟩ <;> grind
    rw [first,e]
    have hx : 4*(1/N.trMul J)*N.trMul J + 4*(1/N.trMul J)*(1/N.trMul J)*J.sq = 0 ∧
        -2*(1/N.trMul J)*(1/N.trMul J)*N.trMul J = -2/N.trMul J := by
      generalize N.trMul J = t at *
      grind
    rw [hx.1,hx.2]
    simp only [mix,smul,Traceless.mk.injEq]
    grind

-- Checks
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskV6.Forms.VonStaudt.incidence_not_enough
#print axioms idem
#print axioms formula
#print axioms half_iff
#print axioms wire_eq
#print axioms wire_test
#print axioms linked_test
#print axioms response_forces
#print axioms response_square
#print axioms back
#print axioms closure
#print axioms discr
#print axioms transverse
#print axioms first_spec
#print axioms from_boundary
#print axioms collision
#print axioms same_cross
#print axioms impossible
#print axioms minimal
#print axioms split_iff
#print axioms conjugation
#print axioms natural_iff
#print axioms preserves
#print axioms contact_symmetry
#print axioms contact_forces
#print axioms mix_square
#print axioms complete_spec
#print axioms no_root
#print axioms contraction
#print axioms boundary_contact
#print axioms match_scale
#print axioms returns
end GammaHalf
