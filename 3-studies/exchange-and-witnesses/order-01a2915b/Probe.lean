import Obelisk
open Obelisk.Readings.PortRecovery
open Obelisk.Readings.ClosureMemory
open Lean.Grind
namespace Placement

-- The frozen square and seam give the actual alternative exchange.
theorem exchange (p a b : Bool) :
    net [false,true,false,true] (p,a) (p,b) ↔ b = !a := by
  rw [central_sign]
  cases p <;> cases a <;> cases b <;> decide

-- Two nonzero turn graphs can be glued only for the same actor.
-- Restricting the witness avoids the spurious universal zero fixed point.
abbrev L := Bool × Bool
def z : L := (false,false)
def t : L := (true,false)
def s : L := (false,true)
def r : L := (true,true)
def turn (u v : L) :=
  if (u.1 && v.2) ^^ (u.2 && v.1) then plusR u v else v
def J (u : L) := turn r u
def E (u : L) := plusR (J u) r
def liveGraph (u : L) : Rel := fun p q => p ≠ z ∧ q = turn u p
theorem meeting : ∀ a b, a ≠ z → b ≠ z →
    (compatible (liveGraph a) (liveGraph b) ↔ a = b) := by
  simp only [compatible,liveGraph, Prod.forall,Prod.exists]
  decide +kernel
theorem opposite (x y : L) (hx : x ≠ z) (hy : y ≠ z) :
    compatible (liveGraph x) (liveGraph (J y)) ↔
    compatible (liveGraph y) (liveGraph (J x)) := by
  have law : ∀ a b, a ≠ z → b ≠ z →
        (compatible (liveGraph (J b)) (liveGraph a) ↔
          compatible (liveGraph b) (liveGraph (J a))) := by
    simp only [compatible,liveGraph,Prod.forall,Prod.exists]
    decide +kernel
  exact (no_order _ _).trans (law x y hx hy)

def cross (x y : L) := (E (turn (E x) (E y)),x)
def W (x y : L) := E (turn (E x) (turn (J (E y)) r))
def D (x y : L) := E (turn (E x) (turn (E y) r))
def hist (x y : L) := (W x y,W (cross x y).1 x)
set_option maxHeartbeats 8000000
theorem action : ∀ x y, x ≠ r → y ≠ r →
    W x y = W y x ∧ D y x = J (D x y) ∧ D (cross x y).1 x = D x y ∧
    (W x y = z ↔ compatible (liveGraph (E x)) (liveGraph (J (E y)))) ∧
    (D x y = z ↔ compatible (liveGraph (E x)) (liveGraph (E y))) := by
  simp only [compatible,liveGraph,Prod.forall,Prod.exists]
  decide +kernel
theorem refine : ∀ a b c d, a ≠ r → b ≠ r → c ≠ r → d ≠ r →
    hist a b = hist c d → a = c ∧ b = d := by
  simp only [Prod.forall]
  decide +kernel
theorem exposed (m : L → L → L) (l : ∀ x, m z x = x) :
    m (cross t s).1 t ≠ m (cross s t).1 s := by
  change m z t ≠ m z s
  rw [l,l]
  decide
def initial (p : L × L) := W p.1 p.2
def next (p : L × L) := W (cross p.1 p.2).1 p.1
theorem noDecode : ¬ ∃ d : {c // ∃ p, initial p = c} → L,
    ∀ p, d ⟨initial p,p,rfl⟩ = next p := by
  rw [Obelisk.recovery_iff_constant_on_fibres initial next]
  intro h
  exact absurd (h (t,s) (s,t) (by decide)) (by decide)

-- One shared input update acting independently on a fused label.
theorem transport {A : Type} (m : A → A → A) (e : A) (f : A → A)
    (l : ∀ a, m a e = a)
    (ok : ∀ a b c d, m a b = m c d → m (f a) b = m (f c) d)
    (a b : A) : m (f a) b = f (m a b) := by
  have q := ok a b (m a b) e (l _).symm
  rwa [l] at q

-- Universal abelian extension. No division, finite order, or scalar field.
variable {A : Type} [IntModule A]
def four (a : A) := (a+a)+(a+a)
def braid (x y : A) := x+x-y
def blind (x y u v : A) := ∃ a, x+y = u+v+four a
theorem stable (x y u v a b : A) (h : blind x y u v) :
    blind (x+a) (y+b) (u+a) (v+b) ∧ blind (braid x y) x (braid u v) u := by
  obtain ⟨k,hk⟩ := h
  constructor
  · exact ⟨k, by grind⟩
  · refine ⟨x-u-k, ?_⟩
    unfold four at hk ⊢
    unfold braid
    grind
theorem maximal (R : A → A → A → A → Prop)
    (flip : ∀ x y, R x y y x)
    (move : ∀ x y u v a b, R x y u v → R (x+a) (y+b) (u+a) (v+b))
    (crossing : ∀ x y u v, R x y u v → R (braid x y) x (braid u v) u)
    (chain : ∀ x y u v p q, R x y u v → R u v p q → R x y p q)
    (x y u v : A) (h : blind x y u v) : R x y u v := by
  obtain ⟨a,ha⟩ := h
  have same : ∀ i j k l : A, i+j=k+l → R i j k l := by
    intro i j k l eq
    have q := move (i-k) 0 0 (i-k) k j (flip _ _)
    have a1 : i-k+k=i := by grind
    have a2 : (0:A)+j=j := by grind
    have a3 : (0:A)+k=k := by grind
    have a4 : i-k+j=l := by grind
    rwa [a1,a2,a3,a4] at q
  have c := crossing a (-a) 0 0 (same _ _ _ _ (by grind))
  have q := move _ _ _ _ u v c
  have o : braid (0:A) 0 + u = u := by unfold braid; grind
  have o' : (0:A)+v=v := by grind
  rw [o,o'] at q
  apply chain _ _ _ _ _ _ _ q
  apply same
  unfold four at ha
  unfold braid
  grind
theorem twoReads (x y u v : A) :
    (x+y=u+v ∧ braid x y+x=braid u v+u) ↔
    (x+y=u+v ∧ four x=four u) := by
  unfold braid four
  grind
theorem twoCost (x y u v : A) :
    (x+y=u+v ∧ x-y=u-v) ↔ (x+y=u+v ∧ x+x=u+u) := by grind
open ObeliskV6.Bridges.FourStates
theorem fourState : ∀ x y : Fin 4,
    ((Bq (x.val,y.val)).1+(Bq (x.val,y.val)).2)%4 = (8-x.val-y.val)%4 := by
  decide +kernel
end Placement
#print axioms Placement.exchange
#print axioms Placement.meeting
#print axioms Placement.opposite
#print axioms Placement.action
#print axioms Placement.refine
#print axioms Placement.exposed
#print axioms Placement.noDecode
#print axioms Placement.transport
#print axioms Placement.stable
#print axioms Placement.maximal
#print axioms Placement.twoReads
#print axioms Placement.twoCost
#print axioms Placement.fourState
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.Readings.PortRecovery.no_order
#print axioms Obelisk.Readings.ClosureMemory.central_sign

namespace Placement
-- Neither output is selected in advance. A single port's next reading
-- must be a function of its current one on the whole three-symbol carrier.
def live (x : L) := x = z ∨ x = t ∨ x = s
def descends (m : L → L → L) :=
  ∃ k : L → L, ∀ a b, live a → live b → m (cross a b).1 a = k (m a b)

theorem firstCannot (m : L → L → L) (left : ∀ x, live x → m x z = x)
    (right : ∀ x, live x → m z x = x) : ¬ descends m := by
  rintro ⟨k,h⟩
  have h1 := h z t (Or.inl rfl) (Or.inr (Or.inl rfl))
  have h2 := h z s (Or.inl rfl) (Or.inr (Or.inr rfl))
  have h3 := h s t (Or.inr (Or.inr rfl)) (Or.inr (Or.inl rfl))
  have h4 := h t z (Or.inr (Or.inl rfl)) (Or.inl rfl)
  change m s z = k (m z t) at h1
  change m t z = k (m z s) at h2
  change m z s = k (m s t) at h3
  change m s t = k (m t z) at h4
  have tt : live t := Or.inr (Or.inl rfl)
  have ss : live s := Or.inr (Or.inr rfl)
  rw [left s ss,right t tt] at h1
  rw [left t tt,right s ss] at h2
  rw [left t tt,← h1] at h4
  rw [right s ss,h4,← h2] at h3
  exact absurd h3 (by decide)

theorem forced (m n : L → L → L)
    (left : ∀ a, live a → m a z = a ∧ n a z = a)
    (right : ∀ a, live a → m z a = a ∧ n z a = J a)
    (closed : ∀ a b, live a → live b → live (m a b))
    (lossless : ∀ a b c d, live a → live b → live c → live d → m a b = m c d → n a b = n c d → a = c ∧ b = d)
    (one : descends m ∨ descends n) :
    m t s = z ∧ m s t = z ∧ n t s = s ∧ n s t = t := by
  have bad := firstCannot m (fun x h0 => (left x h0).1) (fun x h0 => (right x h0).1)
  obtain ⟨k,h⟩ := one.resolve_left bad
  have z0 : live z := Or.inl rfl
  have tt : live t := Or.inr (Or.inl rfl)
  have ss : live s := Or.inr (Or.inr rfl)
  have p := h z t z0 tt
  have q := h z s z0 ss
  have v := h t z tt z0
  have w := h s z ss z0
  change n s z = k (n z t) at p
  change n t z = k (n z s) at q
  change n s t = k (n t z) at v
  change n t s = k (n s z) at w
  rw [(left s ss).2,(right t tt).2] at p
  rw [(left t tt).2,(right s ss).2] at q
  change s = k s at p
  change t = k t at q
  rw [(left t tt).2,← q] at v
  rw [(left s ss).2,← p] at w
  refine ⟨?_,?_,w,v⟩
  · rcases closed t s tt ss with ok | ok | ok
    · exact ok
    · have e := lossless t s z t tt ss z0 tt (ok.trans (right t tt).1.symm) (w.trans (right t tt).2.symm)
      exact absurd e.1 (by decide)
    · have e := lossless t s s z tt ss ss z0 (ok.trans (left s ss).1.symm) (w.trans (left s ss).2.symm)
      exact absurd e.2 (by decide)
  · rcases closed s t ss tt with ok | ok | ok
    · exact ok
    · have e := lossless s t t z ss tt tt z0 (ok.trans (left t tt).1.symm) (v.trans (left t tt).2.symm)
      exact absurd e.2 (by decide)
    · have e := lossless s t z s ss tt z0 ss (ok.trans (right s ss).1.symm) (v.trans (right s ss).2.symm)
      exact absurd e.1 (by decide)
#print axioms Placement.firstCannot
#print axioms Placement.forced
end Placement

namespace Placement
-- Calibrate both total readings by applying J to their responses.
def M (a b : L) := J (W a b)
def N (a b : L) := J (D a b)
set_option maxHeartbeats 8000000
set_option synthInstance.maxSize 4096
theorem inhabit :
    (∀ a, live a → M a z = a ∧ N a z = a) ∧
    (∀ a, live a → M z a = a ∧ N z a = J a) ∧
    (∀ a b, live a → live b → live (M a b)) ∧
    (∀ a b c d, live a → live b → live c → live d →
       M a b = M c d → N a b = N c d → a = c ∧ b = d) ∧ descends N := by
  refine ⟨?_,?_,?_,?_,id,?_⟩ <;> simp only [Prod.forall,live] <;> decide +kernel
#print axioms Placement.inhabit
end Placement
