import Orbit
namespace Succession
open Separate (Law)
open Obelisk.Readings.MixedWrites.Persistent (V F xor)
open ObeliskV6.Bridges.QuaternionClass (Q mul)
open ObeliskV6.Bridges.QuaternionFourClass (pq)
open ObeliskV6.Bridges.ExchangeSelectors (a b c)
open ObeliskV6.Bridges.ExchangeSelectors.Return (X step name)
set_option maxHeartbeats 16000000
set_option maxRecDepth 8000
def put (x : X) (u : V) := if u = 0 then x else
  if u = 1 then step a x else if u = 2 then step b x else step c x
def regular : Law where
  add := put
  showAdd := by
    intro x t;obtain ⟨u,v⟩ := x
    exact (by decide +kernel : ∀ i j t, (put (i,j) t).1 = xor i t) u v t
  cancel := by
    intro x t;obtain ⟨u,v⟩ := x
    exact (by decide +kernel : ∀ i j t, put (put (put (put (i,j) t) t) t) t = (i,j)) u v t

def q (x : X) := pq (name x)
def axis (x : Q) : V := ⟨x.val % 4, Nat.mod_lt _ (by decide)⟩
def neg (x : Q) := mul 4 x
def across (x y z : Q) := axis x ≠ 0 ∧ axis y ≠ 0 ∧ axis z ≠ 0 ∧
    F (axis x) (axis z) = axis y ∧ axis x ≠ axis y
def ordered (x y z : Q) : Bool := decide (mul x y = z)
def hand (s : Meet) := ordered (q s.l) (q s.r) (q s.b)

theorem projects (x : X) : axis (q x) = x.1 := by
  obtain ⟨u,v⟩ := x
  exact (by decide : ∀ i j : V, axis (q (i,j)) = i) u v

theorem changes (x : X) (t : V) (n : t ≠ 0) :
    q (regular.add (regular.add x t) t) = neg (q x) := by
  obtain ⟨u,v⟩ := x
  exact (by decide +kernel : ∀ i j t, t ≠ 0 →
    q (put (put (i,j) t) t) = neg (q (i,j))) u v t n

theorem table : ∀ x y z : Q,
    (axis x ≠ 0 ∧ axis y ≠ 0 ∧ axis z ≠ 0 ∧ F (axis x) (axis z) = axis y ∧ axis x ≠ axis y) →
    ordered y x z = !(ordered x y z) ∧
    ordered (neg x) y z = !(ordered x y z) ∧
    ordered x (neg y) z = !(ordered x y z) ∧
    ordered x y (neg z) = !(ordered x y z) := by decide +kernel

theorem crossed {s : Meet} (t : Triangle s) : across (q s.l) (q s.r) (q s.b) := by
  simp only [across,projects]
  exact ⟨t.1.1.1,t.1.1.2.1,t.1.1.2.2,t.1.2,t.2⟩

theorem switch : Facing regular hand := by
  intro s t i
  obtain ⟨_,l,r,_⟩ := table _ _ _ (crossed t)
  have n := (fork regular t.1 i).1
  cases i
  · change F s.l.1 s.b.1 ≠ 0 at n
    simp only [hand,hop,fire,Bool.false_eq_true,ite_false,right,changes _ _ n];exact r
  · change F s.r.1 s.b.1 ≠ 0 at n
    simp only [hand,hop,fire,ite_true,left,changes _ _ n];exact l

theorem opposite : Facing regular (fun s => !(hand s)) := by
  intro s t i;exact congrArg Bool.not (switch s t i)

theorem returns {s : Meet} (t : Triangle s) :
    let R := two regular hand
    Triangle (R s) ∧ next hand (R s) = !(next hand s) ∧ R (R (R (R s))) = s :=
  orbit switch t

theorem distinct {s : Meet} (t : Triangle s) :
    let turn := hand s
    let u := hop regular turn s
    see u = see s ∧ hand u ≠ hand s := by
  refine ⟨square _ _ _,?_⟩
  rw [switch _ t]
  cases hand s <;> decide
