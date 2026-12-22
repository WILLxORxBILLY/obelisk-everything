import NativeEncounter

/-! Future observation means the four vacancy bits, after any finite
word of the six native writes. Two packed witnesses supply a partition
and representatives. All transition, observation and minimality checks
are made on the imported operations. -/
namespace Erasure
open Obelisk.Readings.MixedWrites.Persistent
open Op
set_option maxHeartbeats 15000000
set_option maxRecDepth 10000
set_option synthInstance.maxSize 4096

def bare (v : State) := plain (v.1,v.2.1) (v.2.2.1,v.2.2.2)
def runV (v : State) (w : List Op) := view (wordRun (bare v) w)
def advance (v : State) (o : Op) := view (step (bare v) o)
def obs (s : S) (w : List Op) := seen (wordRun s w)

theorem acts (s : S) (o : Op) : view (step s o) = advance (view s) o := by
  cases o <;> rfl

def idx (v : State) : Nat := v.1.val*64 + v.2.1.val*16 + v.2.2.1.val*4 + v.2.2.2.val
def code (v : State) : Fin 44 := Fin.ofNat 44 ((0x69b6d975e7dc75f79c5d86168e495c9a7a1ca6aad98218968e591ca6ba999a89dc8228564524904d45504d551038f3cd9e6a1c92395caa9ad986089679d7dc6da6d97dd79c617616ae9a9996391ca269dc8a08565135504914905535103ce3cd9e899caaba599258dc862816aeaa59a2799c9648dc8a181679f75c7de75c6db6996185d65154d05544d04924503cf38d20924728b30728c2c71461842ca30724824730a2c71851842cc28730b2872492071861440c30c20c30c20c30c2041040 >>> (6*idx v)) % 64)
def repr (i : Fin 44) : State :=
  let n := 0x6f6e6d6b6a696766656362615b5a59585655545251504b4a494645444241401b1a1916151412111005040100 >>> (8*i.val)
  (Fin.ofNat 4 (n/64),Fin.ofNat 4 (n/16),Fin.ofNat 4 (n/4),Fin.ofNat 4 n)
def read (s : S) := code (view s)
def update (i : Fin 44) (o : Op) := code (advance (repr i) o)

theorem sectionLaw : ∀ i, code (repr i) = i := by decide +kernel
theorem output (s : S) : seen s = mask (repr (read s)) := by
  have h : ∀ a b c d : V, mask (a,b,c,d) = mask (repr (code (a,b,c,d))) := by decide +kernel
  exact h _ _ _ _
theorem descend (s : S) (o : Op) : read (step s o) = update (read s) o := by
  have h : ∀ a b c d : V,
      code (advance (a,b,c,d) o) = update (code (a,b,c,d)) o := by
    cases o <;> decide +kernel
  rw [read,acts]
  exact h _ _ _ _

theorem future (s u : S) (e : read s = read u) (w : List Op) :
    obs s w = obs u w := by
  induction w generalizing s u with
  | nil => exact (output s).trans (by rw [e,← output]; rfl)
  | cons o w ih =>
    exact ih _ _ (by rw [descend,descend,e] : read (step s o) = read (step u o))

def signature (i : Fin 44) :=
  let s := bare (repr i)
  (seen s,obs s [xrd,rxy,dry],obs s [dry,rxd,xry],
   obs s [xry,dxy,xrd],obs s [rxy,dxy,xrd])
theorem separates : ∀ i j, signature i = signature j → i = j := by decide +kernel

theorem exactMemory (s u : S) :
    read s = read u ↔ ∀ w, obs s w = obs u w := by
  refine ⟨future s u,?_⟩
  intro h
  have k (v : S) : read (bare (repr (read v))) = read v := sectionLaw _
  have z (w : List Op) :
      obs (bare (repr (read s))) w = obs (bare (repr (read u))) w :=
    (future _ _ (k s) w).trans ((h w).trans (future _ _ (k u).symm w))
  exact separates _ _ (Prod.ext (z []) (Prod.ext (z _) (Prod.ext (z _) (Prod.ext (z _) (z _)))))

def predicts {X Y Z : Type} (m : X → Y) (f : X → Z) :=
  ∃ d : {y // ∃ x, m x = y} → Z, ∀ x, d ⟨m x,x,rfl⟩ = f x

theorem optimal {Y : Type} (m : S → Y) :
    predicts m obs ↔ predicts m read := by
  unfold predicts
  rw [Obelisk.recovery_iff_constant_on_fibres,Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h x y e => (exactMemory x y).mpr (congrFun (h x y e)),
    fun h x y e => funext ((exactMemory x y).mp (h x y e))⟩

theorem bound {Y : Type} (m : S → Y) (h : predicts m obs) :
    ∃ e : Fin 44 → Y, ∀ i j, e i = e j → i = j := by
  have a := (Obelisk.recovery_iff_constant_on_fibres m read).mp ((optimal m).mp h)
  refine ⟨fun i => m (bare (repr i)),?_⟩
  intro i j eq
  exact (sectionLaw i).symm.trans ((a _ _ eq).trans (sectionLaw j))

theorem reversible (i : Fin 44) (o : Op) :
    update (update (update (update i o) o) o) o = i := by
  have k := congrArg read (fourth (bare (repr i)) o)
  have z : read (bare (repr i)) = i := sectionLaw i
  simp only [descend,z] at k
  exact k

end Erasure
#print axioms Erasure.acts
#print axioms Erasure.sectionLaw
#print axioms Erasure.output
#print axioms Erasure.descend
#print axioms Erasure.future
#print axioms Erasure.separates
#print axioms Erasure.exactMemory
#print axioms Erasure.optimal
#print axioms Erasure.bound
#print axioms Erasure.reversible
