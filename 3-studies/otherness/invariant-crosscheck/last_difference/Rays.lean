import Unbounded
import Encounter

namespace LastDifference
open Obelisk.One Universal Forcing.Progression
noncomputable section
variable {P : Type} {H : Op P} {p a b c : P}

-- The previous two entries and the common answer force all later entries.
def ray (H : Op P) (p a b : P) : ℕ → P
  | 0 => a
  | 1 => b
  | n+2 => s H p (ray H p a b (n+1)) (ray H p a b n)

theorem localStep (h : Axiom H) (m : Room P) (pb : p ≠ b) (out : s H a c b = p) :
    p ≠ a ∧ p ≠ c ∧ a ≠ b ∧ b ≠ c ∧ a ≠ c ∧ s H p b a = c := by
  have ac : a ≠ c := by
    rintro rfl
    simp at out
    exact pb out.symm
  have ab : a ≠ b := by
    rintro rfl
    exact pb (out.symm.trans (Encounter.ends h m a c).1)
  have bc : b ≠ c := by
    rintro rfl
    exact pb (out.symm.trans (Encounter.ends h m a b).2)
  obtain ⟨pa,pc,_,_,v,_⟩ := h.fourth a c b ac ab bc.symm
  rw [out,((axiom_iff H).mp h).sym b p] at v
  exact ⟨out ▸ pa,out ▸ pc,ab,bc,ac,v⟩

-- This is the single-stride case of the progression in universal_graph/Probe.
theorem nextPower {A : Type} [Zero A] (L : Exchange (Option A)) (x : A) (n : ℕ) :
    L.R (N L.T (n+1) x) (N L.T n x) = N L.T (n+2) x := by
  induction n with
  | zero =>
    have e := L.rc (L.mid x) 0 (L.R (L.mid x) 0)
    rw [L.rr,L.mid_spec] at e
    change L.R (L.T x 0) 0 = L.T x (L.T x 0)
    rw [L.t0]
    exact e.symm
  | succ n ih =>
    have carry (b c : A) : L.T x (L.R b c) = L.R (L.T x b) (L.T x c) := by
      unfold Exchange.T
      rw [L.rc 0 b c,L.rc (L.mid x) (L.R 0 b) (L.R 0 c)]
    have e := congrArg (L.T x) ih
    rw [carry,Forcing.Progression.succ (T := L.T),Forcing.Progression.succ (T := L.T),Forcing.Progression.succ (T := L.T)] at e
    exact e

theorem inChart {A : Type} [Zero A] (L : Exchange (Option A)) (f : Option A → P)
    (carry : ∀ i j t, f (L.s i j t) = s H (f i) (f j) (f t)) (x : A) (n : ℕ) :
    ray H (f none) (f (some 0)) (f (some x)) n = f (some (N L.T n x)) := by
  induction n using Nat.twoStepInduction with
  | zero => rfl
  | one => rw [ray,Forcing.Progression.one L.generated]
  | more n ih ih' => rw [ray,ih',ih,← carry,L.point,nextPower]

theorem freeRay (h : Axiom H) (pa : p ≠ a) (pb : p ≠ b) (ab : a ≠ b) :
    Function.Injective (ray H p a b) ∧ ∀ n, p ≠ ray H p a b n := by
  let A := {z : P // z ≠ p}
  let _ : Zero A := ⟨⟨a,pa.symm⟩⟩
  let x : A := ⟨b,pb.symm⟩
  have xn : x ≠ 0 := fun e => ab (congrArg Subtype.val e.symm)
  let f := name p
  let k := transfer_law f ((axiom_iff H).mp h)
  let L := k.exchange (room xn)
  have e (n) : ray H p a b n = f (some (N L.T n x)) := inChart L f (transfer_s f H) x n
  constructor
  · intro i j eq
    rw [e,e] at eq
    exact index_injective L.generated x (k.free x xn) (Option.some.inj (f.injective eq))
  · intro i
    rw [e]
    exact f.injective.ne (show none ≠ some (N L.T i x) by simp)

-- Explicit division by the known number of edges between the two samples.
def divide (H : Op P) (p a t : P) (n : ℕ) :=
  s H t (s H p a t) (ray H p a t n)

theorem decodeStride (h : Axiom H) (pa : p ≠ a) (pb : p ≠ b) (ab : a ≠ b)
    {n : ℕ} (hn : 0 < n) : divide H p a (ray H p a b n) n = b := by
  let A := {z : P // z ≠ p}
  let _ : Zero A := ⟨⟨a,pa.symm⟩⟩
  let x : A := ⟨b,pb.symm⟩
  have xn : x ≠ 0 := fun e => ab (congrArg Subtype.val e.symm)
  let f := name p
  let k := transfer_law f ((axiom_iff H).mp h)
  let L := k.exchange (room xn)
  let t := N L.T n x
  have fre := k.free x xn
  have nt : t ≠ 0 := fre n hn
  have nf := free_multiple L.generated fre hn
  have e : L.V t (N L.T n t) = x := by
    apply (L.individual_roots t n nf hn).unique _ rfl
    exact (scale L.generated t t n nt nf hn).trans (L.vf nt)
  have g : L.s (some t) (L.s none (some 0) (some t)) (some (N L.T n t)) = some x := by
    rw [L.point]
    change L.D t (some (N L.T n t)) = _
    rw [L.dp nt (nf n hn),e]
  have g' := congrArg f g
  change f (s (transfer f H) _ (s (transfer f H) _ _ _) _) = _ at g'
  rw [transfer_s,transfer_s] at g'
  unfold divide
  have v : ray H p a b n = f (some t) := inChart L f (transfer_s f H) x n
  have w : ray H p a (f (some t)) n = f (some (N L.T n t)) := inChart L f (transfer_s f H) t n
  rw [v,w]
  exact g'

#print axioms localStep
#print axioms nextPower
#print axioms inChart
#print axioms freeRay
#print axioms decodeStride
end
end LastDifference
