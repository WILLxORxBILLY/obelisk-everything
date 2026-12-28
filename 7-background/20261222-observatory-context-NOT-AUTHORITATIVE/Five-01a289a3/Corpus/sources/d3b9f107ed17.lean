import Multiplier

/-! The model consists of rank-one transports on equivariant permutation
supports. Allow arbitrary rational phases, in units of one quarter turn.
Only equality modulo four is observed. -/
open ObeliskV6.Bridges.QuaternionClass (Q mul)
namespace TwistStudy.Memory
set_option maxHeartbeats 9000000
abbrev T := Bool → Q → Rat
def Eq4 (p q : Rat) := ∃ n : Int, p - q = 4*n
def Valid (t e : Bool) (u : T) := ∀ s g h,
  Eq4 (u (site s h) g + u s h) (u s (mul g h) + factor t e g h)
def Gauge (u v : T) := ∃ k : Bool → Rat, ∀ s g,
  Eq4 (u s g - v s g) (k (site s g) - k s)
def canon (t : Bool) (a : E) : T := fun s g => phase t a s g
def composeT (e : Bool) (u v : T) : T := fun s g => u s g + v (s ^^ e) g

theorem fromNat (a b : Nat) (h : a%4 = b%4) : Eq4 a b := by
  have e : (a : Int) - b = 4*((a/4 : Nat) - ((b/4 : Nat) : Int)) := by omega
  refine ⟨(a/4 : Nat) - ((b/4 : Nat) : Int),?_⟩
  have r := congrArg (fun i : Int => (i : Rat)) e
  push_cast at *
  exact r

theorem canonical (t : Bool) (a : E) : Valid t (shift a) (canon t a) := by
  intro s g h
  have r := fromNat _ _ (solves t a s g h)
  push_cast at r
  exact r

theorem diff {t e : Bool} {u v : T} (p : Valid t e u) (q : Valid t e v) :
    Valid false false (fun s g => u s g - v s g) := by
  intro s g h
  obtain ⟨m,hm⟩ := p s g h
  obtain ⟨n,hn⟩ := q s g h
  refine ⟨m-n,?_⟩
  rw [show factor false false g h = 0 by simp [factor]]
  push_cast; grind

theorem loop_zero {w : T} (p : Valid false false w) (g h : Q) :
    Eq4 (w false (mul g h)) (w (site false h) g + w false h) := by
  obtain ⟨n,hn⟩ := p false g h
  rw [show factor false false g h = 0 by simp [factor]] at hn
  refine ⟨-n,?_⟩
  push_cast at *; grind

theorem powers {w : T} (p : Valid false false w) :
    Eq4 (w false 0) 0 ∧ Eq4 (w false 4) (2*w false 1) ∧
    Eq4 (w false 5) (3*w false 1) ∧ ∃ k : Int, w false 1 = k := by
  obtain ⟨m,hm⟩ := loop_zero p 0 0
  obtain ⟨n,hn⟩ := loop_zero p 1 1
  obtain ⟨r,hr⟩ := loop_zero p 1 4
  obtain ⟨s,hs⟩ := loop_zero p 1 5
  change w false 0 - (w false 0 + w false 0) = 4*m at hm
  change w false 4 - (w false 1 + w false 1) = 4*n at hn
  change w false 5 - (w false 1 + w false 4) = 4*r at hr
  change w false 0 - (w false 1 + w false 5) = 4*s at hs
  refine ⟨⟨-m,?_⟩,⟨n,?_⟩,⟨r+n,?_⟩,-m-s-r-n,?_⟩ <;> push_cast <;> grind

theorem gauge_iff {t e : Bool} {u v : T} (p : Valid t e u) (q : Valid t e v) :
    Gauge u v ↔ Eq4 (u false 1) (v false 1) := by
  constructor
  · rintro ⟨k,h⟩
    obtain ⟨m,hm⟩ := h false 1
    rw [show site false 1 = false by rfl] at hm
    exact ⟨m,by grind⟩
  · rintro ⟨n,hn⟩
    let w : T := fun s g => u s g - v s g
    have pw : Valid false false w := diff p q
    change w false 1 = 4*n at hn
    have loops (i : Fin 4) : Eq4 (w false (powI i)) 0 := by
      obtain ⟨h0,⟨b,hb⟩,⟨c,hc⟩,_⟩ := powers pw
      match i with
      | 0 => exact h0
      | 1 => exact ⟨n,by change w false 1 - 0 = 4*n; grind⟩
      | 2 => exact ⟨b+2*n,by rw [show powI 2 = 4 by rfl]; push_cast; grind⟩
      | 3 => exact ⟨c+3*n,by rw [show powI 3 = 5 by rfl]; push_cast; grind⟩
    refine ⟨fun s => w false (sec s),fun s g => ?_⟩
    obtain ⟨a,ha⟩ := loop_zero pw g (sec s)
    obtain ⟨b,hb⟩ := loop_zero pw (sec (site s g)) (powI (localI s g))
    obtain ⟨c,hc⟩ := loops (localI s g)
    rw [cosets.1,show site false (sec s) = s by cases s <;> rfl] at ha
    rw [(cosets.2.2 _).mpr ⟨_,rfl⟩] at hb
    refine ⟨b+c-a,?_⟩
    change w s g - _ = _
    push_cast; grind

#print axioms gauge_iff
end TwistStudy.Memory
