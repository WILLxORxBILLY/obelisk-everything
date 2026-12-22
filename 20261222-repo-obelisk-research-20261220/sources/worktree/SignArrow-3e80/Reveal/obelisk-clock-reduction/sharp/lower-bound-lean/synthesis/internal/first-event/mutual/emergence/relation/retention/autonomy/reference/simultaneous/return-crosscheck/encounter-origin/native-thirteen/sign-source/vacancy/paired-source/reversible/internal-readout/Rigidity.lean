import Boundary
import Mathlib.Data.Nat.Fib.Basic
namespace Pressure
open CommonOnly Crossing
set_option autoImplicit false
set_option maxHeartbeats 4800000
set_option maxRecDepth 18000
def parents (i : I) : I × I := match i.val with
 | 9 => (14,15) | 10 => (9,12) | 11 => (16,9) | 12 => (11,14)
 | 13 => (10,11) | 14 => (13,16) | 15 => (12,13) | _ => (15,10)
def pre (i : I) (a : Bool) := if a then (parents i).2 else (parents i).1
def gp (i : I) (a b : Bool) := pre (pre i a) b
def side (i : I) := decide (i=9 ∨ i=12 ∨ i=13 ∨ i=16)
def Fork (s : Sensor) (i : I) := row s (pre i false)≠row s (pre i true)
def Live (s : Sensor) (w : W) := ∃ t : W, s ((w++t)++[false])≠s ((w++t)++[true])
theorem dead {s : Sensor} {w : W} (h : ¬ Live s w) (v : W) : ¬ Live s (w++v) := by
  rintro ⟨t,q⟩
  exact h ⟨v++t,by simpa only [List.append_assoc] using q⟩
theorem begin {s : Sensor} (a : Split s) : Live s [] := ⟨[],a⟩

theorem late {s : Sensor} (d : D s) {w : W} (l : 4≤w.length) (h : Live s w) :
    ∃ i : I, 9 ≤ i.val ∧ Fork s i := by
  obtain ⟨t,h⟩ := h
  let u := w++t
  have coreAt (b : Bool) : 9 ≤ (idx (u++[b])).val :=
    (fixed _).mp (by rw [← rightCore];exact now (afterLength valid _ (by simp [u];omega)))
  have ca := coreAt false
  have cb := coreAt true
  have p : ∀ i : I, 9 ≤ i.val → ∀ b, 9 ≤ (step i b).val ∧ pre (step i b) b=i := by decide +kernel
  have e : idx (u++aa)=idx (u++bb) := now (valid u).1
  have f (a : Bool) : idx (u++[a,a])=step (idx (u++[a])) a := by
    have k := splits (u++[a]) [a]
    rw [List.append_assoc] at k
    exact k
  refine ⟨idx (u++aa),(f false).symm ▸ (p _ ca false).1,?_⟩
  intro bad
  rw [show pre (idx (u++aa)) false=idx (u++[false]) by
    rw [show idx (u++aa)=_ from f false];exact (p _ ca false).2,
    e,show pre (idx (u++bb)) true=idx (u++[true]) by
      rw [show idx (u++bb)=_ from f true];exact (p _ cb true).2] at bad
  exact h ((now (normal d _)).trans (bad.trans (now (normal d _)).symm))

theorem adjacent {s : Sensor} (i : I) (hi : 9 ≤ i.val) (f : Fork s i) :
    ∃ a b, Fork s (gp i a b) := by
  have chain : ∀ j : I, 9 ≤ j.val →
      pre j true=pre (gp j false true) false ∧
      pre (gp j false true) true=pre (gp j false false) false ∧
      pre (gp j false false) true=pre (gp j true false) false ∧
      pre (gp j true false) true=pre j false := by decide +kernel
  obtain ⟨e₁,e₂,e₃,e₄⟩ := chain _ hi
  by_contra n
  have v (a b) : row s (pre (gp i a b) false)=row s (pre (gp i a b) true) :=
    Classical.byContradiction fun k => n ⟨a,b,k⟩
  apply f
  symm
  rw [e₁,v,e₂,v,e₃,v,e₄]

def Count (H : ℕ) (s : Sensor) (r : ℕ → I → ℕ) :=
    (∀ i : I, 9 ≤ i.val → 1 ≤ r 0 i) ∧
    (∀ n, ∀ i : I, 9 ≤ i.val → ∀ a, r n (pre i a) ≤ r (n+1) i) ∧
    (∀ n, n < H → ∀ i : I, 9 ≤ i.val → Fork s i →
       r n (pre i false)+r n (pre i true) ≤ r (n+1) i)

theorem fibonacci {s : Sensor} {r : ℕ → I → ℕ} {H : ℕ} (h : Count H s r)
    {j : I} (hj : 9 ≤ j.val) (fj : Fork s j) (n : ℕ) (hn : 2*n≤H) :
    ∀ i : I, 9 ≤ i.val → side i=side j →
      Nat.fib (n+1) ≤ r (2*n) i ∧ (Fork s i → Nat.fib (n+2) ≤ r (2*n) i) := by
  have geom : ∀ i : I, 9 ≤ i.val → ∀ a b, 9 ≤ (pre i a).val ∧
    9 ≤ (gp i a b).val ∧ side (gp i a b)=side i := by decide +kernel
  have other : ∀ i k : I, 9 ≤ i.val → 9 ≤ k.val → side i=side k → i≠k →
    ∃ a b, gp i a b=k := by decide +kernel
  induction n with
  | zero =>
    intro i l _
    exact ⟨h.1 i l,fun _ => h.1 i l⟩
  | succ n ih =>
    intro i l t
    have hit : ∃ a b, Fork s (gp i a b) := by
      by_cases e : i=j
      · subst i
        exact adjacent j hj fj
      obtain ⟨a,b,q⟩ := other i j l hj t e
      exact ⟨a,b,q.symm ▸ fj⟩
    obtain ⟨a,b,q⟩ := hit
    have low (x y : Bool) := ih (by omega) _ (geom i l x y).2.1 ((geom i l x y).2.2.trans t)
    have middle (x y : Bool) : r (2*n) (gp i x y) ≤ r (2*n+1) (pre i x) :=
      h.2.1 _ _ (geom i l x y).1 y
    have big := ((low a b).2 q).trans (middle a b)
    rw [Nat.mul_succ]
    refine ⟨big.trans (h.2.1 _ _ l a),fun f => ?_⟩
    have small := (low (!a) false).1.trans (middle (!a) false)
    have total := h.2.2 (2*n+1) (by omega) i l f
    rw [Nat.fib_add_two (n:=n+1)]
    cases a
    · rw [Nat.add_comm (Nat.fib (n+1)) (Nat.fib (n+1+1))]
      exact (Nat.add_le_add big small).trans total
    · exact (Nat.add_le_add small big).trans total

theorem threshold {s : Sensor} {r : ℕ → I → ℕ} {H : ℕ} (h : Count H s r)
    (d : D s) (n : ℕ) (hn : 2*n≤H) (budget : ∀ i : I, 9 ≤ i.val → r (2*n) i < Nat.fib (n+2))
    {w : W} (l : 4≤w.length) : ¬Live s w := by
  intro a
  obtain ⟨j,g,b⟩ := late d l a
  exact (Nat.not_le.mpr (budget _ g)) ((fibonacci h g b n hn j g rfl).2 b)

theorem stateRead {s : Sensor} {Y : Type} (r : W → Y)
    (sound : ∀ w v, r w=r v → F s w=F s v) : EncounterOrigin.Reads r (Live s) := by
  rw [EncounterOrigin.Reads,Obelisk.recovery_iff_constant_on_fibres]
  intro u v e
  apply propext
  have g (t : W) (a : Bool) : s ((u++t)++[a])=s ((v++t)++[a]) :=
    now (right (right (sound _ _ e) t) [a])
  unfold Live
  simp only [g]
end Pressure
#print axioms Pressure.dead
#print axioms Pressure.begin
#print axioms Pressure.late
#print axioms Pressure.adjacent
#print axioms Pressure.fibonacci
#print axioms Pressure.threshold
#print axioms Pressure.stateRead
namespace Feedback
open CommonOnly Crossing Pressure Module
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 3700000
variable {V : Type} [AddCommGroup V] [Module ℂ V]
variable {H : ℕ} {s : Sensor}

-- FF* = I after expanding the complementary sharp projections.
structure Gate (V : Type) [AddCommGroup V] [Module ℂ V] (s : Sensor) (H : ℕ) where
  U : Bool → V ≃ₗ[ℂ] V
  P : V →ₗ[ℂ] V
  closed : ∀ y, U false (P ((U false).symm y)) +
    U true ((U true).symm y - P ((U true).symm y)) = y
  x : W → V
  nz : ∀ w, x w ≠ 0
  moves : ∀ w b, U b (x w)=x (w++[b])
  choice : ∀ w : W, w.length≤H+6 → P (x w)=if s w then 0 else x w
variable (g : Gate V s H)

def Q (y : V) := g.U false (g.P ((g.U false).symm y))
theorem post (b : Bool) (v : V) : Q g (g.U b v)=g.U b (g.P v) := by
  cases b
  · simp [Q]
  · have e := g.closed (g.U true v)
    rw [LinearEquiv.symm_apply_apply,map_sub] at e
    refine add_right_cancel (show Q g (g.U true v) + (g.U true v - g.U true (g.P v)) = g.U true (g.P v) + (g.U true v - g.U true (g.P v)) from ?_)
    rw [show Q g (g.U true v) + (g.U true v - g.U true (g.P v)) = g.U true v from e]
    abel

def reach (t : ℕ) (i : I) : Submodule ℂ V :=
  Submodule.span ℂ {v | ∃ w : W, w.length ≤ t+6 ∧ idx w=i ∧ g.x w=v}
def image (t : ℕ) (i : I) (b : Bool) :=
  (reach g t (pre i b)).map (g.U b : V →ₗ[ℂ] V)
def dim (t : ℕ) (i : I) := finrank ℂ (reach g t i)
theorem embeds (t : ℕ) (i : I) (h : 9 ≤ i.val) (b : Bool) :
    image g t i b ≤ reach g (t+1) i := by
  have stepBack : ∀ j : I, 9 ≤ j.val → ∀ a, step (pre j a) a=j := by decide +kernel
  apply Submodule.map_le_iff_le_comap.mpr
  apply Submodule.span_le.mpr
  rintro _ ⟨w,l,k,rfl⟩
  change g.U b (g.x w) ∈ reach g (t+1) i
  rw [g.moves]
  exact Submodule.subset_span ⟨w++[b],by simp;omega,by rw [splits,k];exact stepBack _ h b,rfl⟩

theorem colour (d : D s) {t : ℕ} (l : t < H) (i : I) {v : V} (h : v ∈ reach g t i) :
    g.P v = if row s i then 0 else v := by
  let E : V →ₗ[ℂ] V := if row s i then 0 else LinearMap.id
  have k : reach g t i ≤ LinearMap.ker (g.P-E) := by
    apply Submodule.span_le.mpr
    rintro _ ⟨w,r,p,rfl⟩
    change g.x w ∈ LinearMap.ker (g.P-E)
    rw [LinearMap.mem_ker,LinearMap.sub_apply,sub_eq_zero,g.choice w (by omega)]
    have eq : s w=row s i := by rw [← p];exact now (normal d w)
    rw [eq]
    unfold E
    split <;> rfl
  have q := k h
  rw [LinearMap.mem_ker,LinearMap.sub_apply,sub_eq_zero] at q
  rw [q]
  unfold E
  split <;> rfl
theorem separate (d : D s) {t : ℕ} (l : t < H) (i : I) (f : Fork s i) :
    Disjoint (image g t i false) (image g t i true) := by
  have act (b : Bool) (y : V) (h : y ∈ image g t i b) :
      Q g y = if row s (pre i b) then 0 else y := by
    obtain ⟨x,k,rfl⟩ := h
    change Q g (g.U b x) = if row s (pre i b) then 0 else g.U b x
    rw [post,colour g d l _ k]
    split <;> simp
  apply Submodule.disjoint_def.mpr
  intro y a b
  have u := (act _ _ a).symm.trans (act _ _ b)
  have distinct (j k : Bool) (p : j≠k) (z : (if j then (0 : V) else y)=(if k then 0 else y)) : y=0 := by
    cases j <;> cases k
    · exact (p rfl).elim
    · exact z
    · exact z.symm
    · exact (p rfl).elim
  exact distinct _ _ f u

variable [FiniteDimensional ℂ V]
theorem counts (d : D s) : Count H s (dim g) := by
  have e (t i b) : finrank ℂ (image g t i b)=dim g t (pre i b) :=
    (g.U b).finrank_map_eq _
  refine ⟨?_,?_,?_⟩
  · intro i _
    have length : ∀ j : I, (rep j).length≤6 := by decide +kernel
    have p : g.x (rep i) ∈ reach g 0 i :=
      Submodule.subset_span ⟨rep i,length i,reps _,rfl⟩
    have n : reach g 0 i ≠ ⊥ := by
      intro k
      rw [k,Submodule.mem_bot] at p
      exact g.nz _ p
    exact Nat.one_le_iff_ne_zero.mpr (mt (Submodule.finrank_eq_zero.mp) n)
  · intro t i h b
    rw [← e]
    exact Submodule.finrank_mono (embeds g _ _ h _)
  · intro t l i h f
    rw [← e,← e,← Submodule.finrank_sup_add_finrank_inf_eq,
      (separate g d l i f).eq_bot,finrank_bot,add_zero]
    exact Submodule.finrank_mono (sup_le (embeds g _ _ h _) (embeds g _ _ h _))

include g in
theorem extinction (d : D s) (n : ℕ) (time : 2*n≤H) (budget : finrank ℂ V < Nat.fib (n+2))
    {w : W} (l : 4≤w.length) : ¬Live s w :=
  threshold (counts g d) d n time (fun _ _ => lt_of_le_of_lt (Submodule.finrank_le _) budget) l
end
end Feedback
#print axioms Feedback.post
#print axioms Feedback.embeds
#print axioms Feedback.colour
#print axioms Feedback.separate
#print axioms Feedback.counts
#print axioms Feedback.extinction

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

namespace Internal
open CommonOnly Crossing Pressure
set_option autoImplicit false
set_option maxHeartbeats 2300000
def remains (s : Sensor) (w : W) (n : ℕ) :=
  ∃ t : W, n≤t.length ∧ s ((w++t)++[false]) ≠ s ((w++t)++[true])
theorem tick {s : Sensor} {w : W} {n : ℕ} {b : Bool}
    (h : remains s (w++[b]) n) : remains s w (n+1) := by
  obtain ⟨t,l,d⟩ := h
  refine ⟨[b]++t,by simp;omega,?_⟩
  simpa only [List.append_assoc] using d
theorem read {s : Sensor} {Y : Type} (r : W → Y)
    (sound : ∀ w v, r w=r v → F s w=F s v) : EncounterOrigin.Reads r (remains s) := by
  rw [EncounterOrigin.Reads,Obelisk.recovery_iff_constant_on_fibres]
  intro u v e
  funext n
  apply propext
  have g (t : W) (a : Bool) : s ((u++t)++[a])=s ((v++t)++[a]) :=
    now (right (right (sound _ _ e) t) [a])
  unfold remains
  simp only [g]
theorem deadline {s : Sensor} (h : ∀ w : W, 4≤w.length → ¬Live s w) (w : W) :
    ¬remains s w 4 := by
  rintro ⟨t,k,b⟩
  apply h (w++t) (by simp;omega)
  exact ⟨[],by simpa using b⟩
theorem past {s : Sensor} (d : D s) (a : Split s)
    (h : ¬ Live s e) {u : W} (p : Boundary.Earlier s u) : u.length≤3 := by
  obtain ⟨g,k,agree⟩ := p
  by_contra bad
  have z (b : Bool) : s [b]=s (e++[b]) := by
    have j : s ([b]++e)=s [b] := by
      rw [← agree,← agree,← List.append_assoc]
      exact now (afterLength k _ (by simp;omega))
    have q : s ([b]++e)=s (e++[b]) := now (same d (by rw [initial,rightCore]))
    exact j.symm.trans q
  apply h
  refine ⟨[],?_⟩
  rw [List.append_nil,← z,← z]
  exact a
end Internal
#print axioms Internal.tick
#print axioms Internal.read
#print axioms Internal.deadline
#print axioms Internal.past
