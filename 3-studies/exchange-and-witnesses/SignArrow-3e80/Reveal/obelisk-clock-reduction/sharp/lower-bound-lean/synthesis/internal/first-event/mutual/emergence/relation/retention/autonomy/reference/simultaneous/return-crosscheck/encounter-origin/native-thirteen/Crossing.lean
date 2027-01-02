import Transitions
import Law
namespace Native
open Obelisk.Readings.MixedWrites.Persistent
open Encounter Pulse SelfRoute Receiver BoundaryFoundation
open ObeliskV6.Bridges.QuaternionClass (Q)
set_option autoImplicit false
set_option maxHeartbeats 1300000
set_option maxRecDepth 18000

structure Seed where
  x : H
  y : H
  lit : Lit x.1 y.1
  k : Kit
  free : Blank k
  j : V
  dirt : Dirt
def seed : Seed :=
  ⟨(1,2),(2,3),by unfold Lit; decide,EncounterOrigin.exampleSeed.k,
    EncounterOrigin.exampleSeed.free,0,(2,1,3,2,1)⟩
def startBox (s : Seed) := SelfRoute.empty s.dirt s.k s.j
def packAt (s : Seed) (p : Ports) := pack s.x s.y s.k s.j s.dirt p
def embed (s : Seed) (z : Point) := packAt s (picture s.x.1 s.y.1 z)
def freeStep (s : Seed) := autonomous s.x s.y
def one (s : Seed) (req : Option Bool) (z : Box) :=
  run (freeStep s) 7 (Native.tick s.x s.y req z)
def dispatch (s : Seed) (z : Box) (b : Bool) := one s (some b) z
def device (s : Seed) (w : W) := w.foldl (dispatch s) (startBox s)
def light (z : Box) := z.1.e.1 != 0 && z.2.2.1 != 0
def lamp (s : Seed) (w : W) := light (device s w)
def flash (z : Point) := z.2 && decide (4≤z.1.val)

theorem blank (s : Seed) : startBox s=embed s home := by
  have a : ∀ x y, picture x y home=cert x y 0 := by decide +kernel
  rw [embed,a]
  exact (SelfRoute.initial _ _ _ _ _).symm

theorem oriented (s : Seed) (z : Point) (b : Bool) :
    tracePoint s.x.1 s.y.1 z b 0=picture s.x.1 s.y.1 z ∧
    control s.x.1 s.y.1 none (picture s.x.1 s.y.1 z) =
      control s.x.1 s.y.1 (some (Native.next z)) (picture s.x.1 s.y.1 z) :=
  opening _ _ s.lit.1 s.lit.2.1 s.lit.2.2 z.1 z.2 b

theorem commutes (s : Seed) (req : Option Bool) (p : Ports) :
    Native.tick s.x s.y req (packAt s p)=packAt s (model s.x.1 s.y.1 req p) :=
  tickLaw _ _ _ s.lit s.free _ _ _ _

theorem stage (s : Seed) (z : Point) (b : Bool) (i : Fin 8) :
    Native.tick s.x s.y (if i=0 then some b else none)
        (packAt s (tracePoint s.x.1 s.y.1 z b i)) =
      if i=7 then embed s (move first z b)
      else packAt s (tracePoint s.x.1 s.y.1 z b (i+1)) := by
  have t := (edges _ _ s.lit.1 s.lit.2.1 s.lit.2.2 z.1 z.2 b i).2
  rw [commutes]
  exact (congrArg (packAt s) t).trans (by split <;> rfl)

theorem eight {X : Type} (f : X → X) (i : X → X) (s : Fin 8 → X) (t : X)
    (edge : ∀ j : Fin 8, (if j=0 then i else f) (s j) = if j=7 then t else s (j+1)) :
    run f 7 (i (s 0))=t := by
  have a : i (s 0)=s 1 := edge 0
  have b : f (s 1)=s 2 := edge 1
  have c : f (s 2)=s 3 := edge 2
  have d : f (s 3)=s 4 := edge 3
  have e : f (s 4)=s 5 := edge 4
  have g : f (s 5)=s 6 := edge 5
  have h : f (s 6)=s 7 := edge 6
  have k : f (s 7)=t := edge 7
  change f (f (f (f (f (f (f (i (s 0))))))))=t
  rw [a,b,c,d,e,g,h,k]

theorem dispatchEq (s : Seed) (z : Point) (b : Bool) :
    dispatch s (embed s z) b=embed s (move first z b) := by
  let t := fun i => packAt s (tracePoint s.x.1 s.y.1 z b i)
  have h : embed s z=t 0 := congrArg (packAt s) (oriented s z b).1.symm
  rw [h]
  apply eight (freeStep s) (Native.tick s.x s.y (some b)) t
  intro i
  have k := stage s z b i
  by_cases hi : i=0
  · rw [ite_eq_left hi] at k ⊢;exact k
  · rw [ite_eq_right hi] at k ⊢;exact k

theorem autoEq (s : Seed) (z : Point) :
    run (freeStep s) 8 (embed s z)=embed s (move first z (Native.next z)) := by
  have k : freeStep s (embed s z) = Native.tick s.x s.y (some (Native.next z)) (embed s z) := by
    change Native.tick s.x s.y none (embed s z)=_
    rw [embed,commutes,commutes]
    simp only [model,(oriented s z false).2]
  rw [show 8=1+7 by decide,Encounter.add]
  change run (freeStep s) 7 (freeStep s (embed s z))=_
  rw [k]
  exact dispatchEq s z _

theorem interaction (s : Seed) (w : W) : device s w=embed s (atWord first w) := by
  induction w using List.reverseRecOn with
  | nil => exact blank s
  | append_singleton w c ih =>
    have h : device s (w++[c])=dispatch s (device s w) c := by
      simp only [device,List.foldl_append,List.foldl_cons,List.foldl_nil]
    rw [h,ih,dispatchEq,snoc]

def face (x y : V) (z : Point) :=
  let p := picture x y z
  (p.v.1,color x (sense x y p.v.2),p.e.1)
theorem display : ∀ x y : V, x≠0 → y≠0 → x≠y → ∀ q : Q, ∀ b : Bool,
    let z : Point := (q,b)
    let p := face x y z
    (p.2.2 != 0 && p.2.1 != 0)=flash z ∧
    (∀ r : Q, ∀ m : Bool, p=face x y (r,m) → z=(r,m)) := by decide +kernel

theorem visible (s : Seed) (z : Point) : light (embed s z)=flash z :=
  (display _ _ s.lit.1 s.lit.2.1 s.lit.2.2 z.1 z.2).1
theorem faithful (s : Seed) : Function.Injective (embed s) := by
  intro p q e
  exact (display _ _ s.lit.1 s.lit.2.1 s.lit.2.2 p.1 p.2).2 q.1 q.2 (congrArg panel e)
theorem bit (s : Seed) (w : W) : lamp s w=flash (atWord first w) := by
  rw [lamp,interaction,visible]
end Native
