import ObeliskV6.Bridges.DistinctionGroup
import ObeliskV6.Bridges.SignedWords

/-!
# How much must be retained above a distinction?

Start with the actual names and two disjoint exchanges. No order, coordinates or
scalars are used in the proof of the minimum or the lift classification.
Only the final comparison evaluates the existing rational ports.
-/
namespace AxiomBackend.Lifts
open ObeliskV6.Bridges.DistinctionGroup (Name onIs onBoth toPort)
open ObeliskV6.Forms.HarmonicQuadruple (Word wX wZ wXZ)

theorem visible (n : Name) :
    onIs (onIs n) = n ∧ onBoth (onBoth n) = n ∧
    onIs (onBoth n) = onBoth (onIs n) := by
  cases n <;> exact ⟨rfl,rfl,rfl⟩

/-- No assumptions on the hidden state space, operations, or their reversibility.
    Two distinguishable histories above every name are forced if the order
    of application must be detectable at every starting state. -/
theorem lower_bound {S : Type} (view : S → Name) (x z : S → S)
    (onto : ∀ n, ∃ s, view s = n)
    (hx : ∀ s, view (x s) = onIs (view s)) (hz : ∀ s, view (z s) = onBoth (view s))
    (detect : ∀ s, x (z s) ≠ z (x s)) (n : Name) :
    ∃ u v, view u = n ∧ view v = n ∧ u ≠ v := by
  obtain ⟨s,hs⟩ := onto (onBoth (onIs n))
  refine ⟨x (z s), z (x s), ?_, ?_, detect s⟩
  · rw [hx,hz,hs,(visible _).2.1,(visible _).1]
  · rw [hz,hx,hs,← (visible _).2.2,(visible _).2.1,(visible _).1]

abbrev State := Name × Bool
def N (q : State) : State := (q.1,!q.2)
def lift (e : Name → Name) (f : Name → Bool) (q : State) : State :=
  (e q.1, xor (f q.1) q.2)

/-- This normal form exhausts all involutions above the named exchange,
    even if respect for reversal of the mark was never stipulated. -/
theorem normal (e : Name → Name) (F : State → State)
    (over : ∀ q, (F q).1 = e q.1) (inv : ∀ q, F (F q) = q) :
    ∃ f : Name → Bool, (∀ q, F q = lift e f q) ∧ (∀ n, f (e n) = f n) := by
  let f := fun n => (F (n,false)).2
  have frm : ∀ q, F q = lift e f q := by
    rintro ⟨n,b⟩
    refine Prod.ext (over _) ?_
    have ne : (F (n,false)).2 ≠ (F (n,true)).2 := by
      intro same
      have eq : F (n,false) = F (n,true) :=
        Prod.ext ((over (n,false)).trans (over (n,true)).symm) same
      have h := congrArg F eq
      rw [inv,inv] at h
      cases h
    simp only [lift, f]
    cases b
    · exact (Bool.xor_false _).symm
    · generalize (F (n,false)).2 = u at *
      generalize (F (n,true)).2 = v at *
      cases u <;> cases v <;> first | rfl | exact (ne rfl).elim
  refine ⟨f,frm,fun n => ?_⟩
  have k := inv (n,false)
  rw [frm,frm] at k
  have t := congrArg Prod.snd k
  simp only [lift, Bool.xor_false] at t
  generalize f (e n) = u at *
  generalize f n = v at *
  cases u <;> cases v <;> first | rfl | cases t

def X (f : Name → Bool) := lift onIs f
def Z (g : Name → Bool) := lift onBoth g

/-- The mark differs between the two fixed names of each exchange.
    The behavior on the moving names cancels in comparing the two paths. -/
theorem criterion (f g : Name → Bool) :
    (∀ q, X f (Z g q) ≠ Z g (X f q)) ↔
      g .is ≠ g .isNot ∧ f .both ≠ f .neither := by
  have bit : ∀ a b c d : Bool, (xor a (xor b d) ≠ xor c (xor a d)) ↔ b ≠ c := by decide
  have bit' : ∀ a b c d : Bool, (xor c (xor a d) ≠ xor a (xor b d)) ↔ b ≠ c := by decide
  constructor
  · intro h
    have u := h (.is,false)
    have v := h (.both,false)
    simp only [X,Z,lift,onIs,onBoth,Ne,Prod.mk.injEq,true_and] at u v
    exact ⟨(bit _ _ _ _).mp u,(bit' _ _ _ _).mp v⟩
  · rintro ⟨h,k⟩ ⟨n,t⟩
    cases n <;> simp only [X,Z,lift,onIs,onBoth,Ne,Prod.mk.injEq,true_and]
    · exact (bit _ _ _ _).mpr h
    · exact (bit _ _ _ _).mpr (Ne.symm h)
    · exact (bit' _ _ _ _).mpr k
    · exact (bit' _ _ _ _).mpr (Ne.symm k)

theorem opposite_iff (f g : Name → Bool) :
    (∀ q, X f (Z g q) = N (Z g (X f q))) ↔
      g .is ≠ g .isNot ∧ f .both ≠ f .neither := by
  rw [← criterion]
  have h : ∀ u v : State, u.1 = v.1 → (u = N v ↔ u ≠ v) := by
    rintro ⟨a,b⟩ ⟨c,d⟩ e
    change a = c at e
    subst c
    cases b <;> cases d <;> simp [N]
  exact forall_congr' fun q => h _ _ (visible q.1).2.2

/-- Which fixed endpoint changes its mark is read off the existing ports. -/
def fx : Name → Bool | .neither => true | _ => false
def fz : Name → Bool | .is => true | _ => false
def plain (_ : Name) := false

theorem sharp :
    (∀ q, X fx (X fx q) = q ∧ Z fz (Z fz q) = q) ∧
    (∀ q, X fx (Z fz q) ≠ Z fz (X fx q)) ∧
    (∀ q, X fx (Z fz q) = N (Z fz (X fx q))) := by
  refine ⟨?_,(criterion _ _).mpr (by decide),(opposite_iff _ _).mpr (by decide)⟩
  rintro ⟨_|_|_|_,_|_⟩ <;> exact ⟨rfl,rfl⟩

theorem independent :
    (∀ q, X plain (X plain q) = q ∧ Z plain (Z plain q) = q ∧
          X plain (Z plain q) = Z plain (X plain q)) ∧
    (fz .is ≠ fz .isNot ∧ ¬ (∀ q, X plain (Z fz q) ≠ Z fz (X plain q))) ∧
    (fx .both ≠ fx .neither ∧ ¬ (∀ q, X fx (Z plain q) ≠ Z plain (X fx q))) := by
  refine ⟨?_,⟨by decide,fun h => h (.both,false) rfl⟩,⟨by decide,fun h => h (.is,false) rfl⟩⟩
  rintro ⟨_|_|_|_,_|_⟩ <;> exact ⟨rfl,rfl,rfl⟩

def act (w : Word) (q : State) : State :=
  let u := if w.j then Z fz q else q
  let v := if w.i then X fx u else u
  if w.s then N v else v

theorem multiplication (u v : Word) (q : State) :
    act (u.mul v) q = act u (act v q) := by
  obtain ⟨_|_,_|_,_|_⟩ := u <;> obtain ⟨_|_,_|_,_|_⟩ := v <;>
    obtain ⟨_|_|_|_,_|_⟩ := q <;> rfl

def decode (u v : State) : Word :=
  ⟨u.2, decide (u.1 = .is), decide (v.1 = .neither)⟩

/-- With 'is not' and 'both' unmarked we can read back all three word bits. -/
theorem decoded (w : Word) :
    decode (act w (.isNot,false)) (act w (.both,false)) = w := by
  obtain ⟨_|_,_|_,_|_⟩ := w <;> rfl

theorem faithful (u v : Word) (h : ∀ q, act u q = act v q) : u = v :=
  (decoded u).symm.trans (by rw [h,h,decoded])

theorem loop (q : State) : act (wXZ.mul wXZ) q = N q := by
  obtain ⟨_|_|_|_,_|_⟩ := q <;> rfl

/- Only here is the rational coordinate convention used. -/
open Obelisk.Distinctions
def port (q : State) := if q.2 then opp (toPort q.1) else toPort q.1

theorem matches_ports (q : State) :
    port (X fx q) = exchIs (port q) ∧ port (Z fz q) = exchBoth (port q) ∧
    port (N q) = opp (port q) := by
  obtain ⟨_|_|_|_,_|_⟩ := q <;> decide

#print axioms visible
#print axioms lower_bound
#print axioms normal
#print axioms criterion
#print axioms opposite_iff
#print axioms independent
#print axioms sharp
#print axioms multiplication
#print axioms faithful
#print axioms loop
#print axioms matches_ports
end AxiomBackend.Lifts
