import ObeliskV6.Bridges.SixBlock

/-!
# Two distinct readings on a reusable history

**Stated choice.** Start with the four-slot return machine and require
word composition to be recoverable from the two endpoints at a fixed start.
Use a blind bulk, an odd central crossing and one common decorated boundary.
Each legal kit must share a binary order observation with that history.
Readings are distinguished by which pairs of words they identify.
The equivalence requires no symmetry under permutations of letters.
-/
namespace ObeliskV6.Bridges.ExchangeSelectors
open Obelisk.Readings.ClosureMemory
open Obelisk.Readings.PortRecovery (V xor F)
open ObeliskV6.Bridges.QuaternionFourClass
open ObeliskV6.Bridges.GluingRecovery
open ObeliskV6.Bridges.CosetTransport


/- Two tests on the raw transport classes. No permutation of the
letters, identification of orders, or lift is supplied. -/
namespace Auxiliary
open Joint Return
set_option maxHeartbeats 50000000
set_option maxRecDepth 12000
set_option synthInstance.maxSize 4096
def hiddenOrigin (c : Kit) :=
  Equivalent c [2] [0,1] ∨ Equivalent c [2] [1,0]
def persists (c : Kit) (i : Key) := ¬Equivalent c [i,i] []
def twoLive (c : Kit) :=
  (persists c 0 ∧ persists c 1) ∨ (persists c 1 ∧ persists c 2) ∨ (persists c 2 ∧ persists c 0)
def splitOrder (c : Kit) (i j : Key) := ¬ Equivalent c [i,j] [j,i]
def allOrders (c : Kit) := splitOrder c 0 1 ∧ splitOrder c 1 2 ∧ splitOrder c 2 0
def sameRepeat (c : Kit) := Equivalent c [0,0] [1,1] ∧ Equivalent c [1,1] [2,2]

theorem readout {t : Bool} {s : Send} {c : Kit} (p : Models c t s) :
    (SameLaw c ↔ allOrders c ∧ twoLive c) ∧
    (SameLaw c ↔ splitOrder c 0 1 ∧ hiddenOrigin c ∧ sameRepeat c) ∧
    (allOrders c ↔ splitOrder c 0 1 ∧ hiddenOrigin c) ∧
    (allOrders c → ((persists c 0 ∧ persists c 1 ∧ persists c 2) ∨
      (¬ persists c 0 ∧ ¬ persists c 1 ∧ persists c 2) ∨
      (¬ persists c 0 ∧ persists c 1 ∧ ¬ persists c 2) ∨
      (persists c 0 ∧ ¬ persists c 1 ∧ ¬ persists c 2))) := by
  simp only [← seven_iff p,observed p,allOrders,twoLive,splitOrder,persists,hiddenOrigin,sameRepeat,p _ _]
  rw [tab s]
  generalize s 0 = x
  generalize s 1 = y
  generalize s 2 = z
  clear p
  cases t <;> revert x y z <;> decide +kernel
open ObeliskV6.Bridges.QuaternionFourClass
theorem outcome {m : Machine} {c : Kit} {A : Dec}
    (f : Bulk) (hf : Blind f) (d : G) (hd : Central d) (oddD : aa d = 1)
    (i : Fin 4) (l : I) (ha : Decorates f d i l A) (ok : m.Test) (x : X)
    (legal : Legal A c) (a : Sensitive c) :
    (allOrders c ∧ twoLive c ↔ Sufficient m x c) ∧
    (allOrders c ∧ twoLive c → Least m x c 16 ∧ Table A H ∧ Matches f twist ∧ Changes f d i) ∧
    (¬ (allOrders c ∧ twoLive c) → Least m x c 32) := by
  obtain ⟨t,tab⟩ := available f hf d hd oddD i l ha
  obtain ⟨s,p⟩ := (realizations tab).1 c legal
  obtain ⟨_,_,e,j,k,_⟩ := selection f hf d hd oddD i l ha ok x legal a
  have h := (e.trans (readout p).1).symm
  exact ⟨h,fun r => j (h.mp r),fun n => (k (fun r => n (h.mpr r))).1⟩
end Auxiliary

/- The three direct-versus-composed questions in the existing
sixteen-state machine. Reuse means the reading can be used to compose
independently recorded words. We derive preparation independence. -/
namespace Privilege
set_option synthInstance.maxSize 4096
open Return Joint
variable {m : Machine}

def step (m : Machine) (i : Key) : Move := fun x => Joint.actual m x [i]
def Origin (A B C : Move) (x : X) := A x ≠ B (C x) ∧ A x ≠ C (B x)
def trial (A B C : Move) (x : X) (j : Key) :=
  if j = 0 then A x else if j = 1 then B (C x) else C (B x)
def direct (i : Key) := decide (i = 0)

theorem decode (A B C : Move) (x : X) :
    Reads (trial A B C x) direct ↔ Origin A B C x := by
  rw [fibres]
  constructor
  · intro h
    exact ⟨fun e => (by decide : direct 0 ≠ direct 1) (h 0 1 e),
      fun e => (by decide : direct 0 ≠ direct 2) (h 0 2 e)⟩
  · intro h i j
    have cases3 : ∀ i : Key, i = 0 ∨ i = 1 ∨ i = 2 := by decide
    rcases cases3 i with rfl|rfl|rfl <;> rcases cases3 j with rfl|rfl|rfl <;>
      simp [direct,trial] <;> unfold Origin at h <;> grind

def Reuse (m : Machine) (x : X) := Reads
  (fun p : Path × Path => (Joint.actual m x p.1,Joint.actual m x p.2))
  (fun p => Joint.actual m x (p.1 ++ p.2))

def Uniform (m : Machine) := ∀ u v y, Joint.actual m y u = Joint.actual m y v →
  ∀ z, Joint.actual m z u = Joint.actual m z v

theorem reusable (h : Uniform m) (x : X) : Reuse m x := by
  rw [Reuse,fibres]
  rintro ⟨u,v⟩ ⟨w,r⟩ p
  obtain ⟨l,k⟩ := Prod.mk.inj p
  simp only [Auxiliary.at_append]
  rw [show Joint.actual m x v = Joint.actual m x r from k]
  exact h u w x l _

theorem uniform (x : X) (h : Reuse m x) (reach : ∀ y, ∃ w, Joint.actual m x w = y) :
    Uniform m := by
  have shift (u v : Path) (e : Joint.actual m x u = Joint.actual m x v) (y : X) :
      Joint.actual m y u = Joint.actual m y v := by
    obtain ⟨w,rfl⟩ := reach y
    rw [← Auxiliary.at_append,← Auxiliary.at_append]
    exact (fibres _ _).mp h (u,w) (v,w) (congrArg (fun z => (z,Joint.actual m x w)) e)
  have onto (w : Path) (y : X) : ∃ q, Joint.actual m q w = y := by
    induction w generalizing y with
    | nil => exact ⟨y,rfl⟩
    | cons i w ih =>
      have sur : ∀ y, ∃ z, step m i z = y := by
        rcases (by decide : ∀ j : Key, j = 0 ∨ j = 1 ∨ j = 2) i with rfl|rfl|rfl
        · exact m.p.2.2
        · exact m.q.2.2
        · exact m.r.2.2
      obtain ⟨z,rfl⟩ := sur y
      obtain ⟨r,rfl⟩ := ih z
      exact ⟨r,rfl⟩
  intro u v y e z
  obtain ⟨w,rfl⟩ := reach y
  obtain ⟨q,rfl⟩ := onto w z
  rw [← Auxiliary.at_append,← Auxiliary.at_append] at e ⊢
  exact shift _ _ e q

def perm (i j k : Key) := i ≠ j ∧ i ≠ k ∧ j ≠ k

theorem six {i j k : Key} (h : perm i j k) :
    (i = 0 ∧ j = 1 ∧ k = 2) ∨ (i = 1 ∧ j = 2 ∧ k = 0) ∨
    (i = 2 ∧ j = 0 ∧ k = 1) ∨ (i = 1 ∧ j = 0 ∧ k = 2) ∨
    (i = 2 ∧ j = 1 ∧ k = 0) ∨ (i = 0 ∧ j = 2 ∧ k = 1) := by
  generalize i = a, j = b, k = c at h ⊢; revert a b c; unfold perm; decide

def Inj (A : Move) := ∀ x y, A x = A y → x = y
theorem inj (m : Machine) (i : Key) : Inj (step m i) :=
  Auxiliary.Back.injective_word m [i]

theorem order (m : Machine) {i j k : Key} (h : perm i j k) (x : X) :
    step m i (step m j x) ≠ step m j (step m i x) := by
  rcases six h with ⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩
  · exact m.order x
  · exact m.qr x
  · exact Ne.symm (m.pr x)
  · exact Ne.symm (m.order x)
  · exact Ne.symm (m.qr x)
  · exact m.pr x

theorem square (m : Machine) (i : Key) (x : X) : step m i (step m i x) ≠ x := by
  rcases (by decide : ∀ j : Key, j = 0 ∨ j = 1 ∨ j = 2) i with rfl|rfl|rfl
  · exact (m.repeats x).1
  · exact (m.repeats x).2.1
  · exact (m.repeats x).2.2

theorem triangle (m : Machine) {i j k : Key} (h : perm i j k) (x : X) :
    step m i (step m j (step m k x)) ≠ x := by
  rcases six h with ⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩
  · exact (m.persists x).1
  · exact fun e => (m.persists (m.P x)).1 (congrArg m.P e)
  · exact (m.persists x).2.2.2
  · exact (m.persists x).2.1
  · exact (m.persists x).2.2.1
  · exact fun e => (m.persists (m.Q x)).2.1 (congrArg m.Q e)

theorem closedSq (m : Machine) (i : Key) (x : X) : (step m i (step m i x)).1 = x.1 := by
  rcases (by decide : ∀ j : Key, j = 0 ∨ j = 1 ∨ j = 2) i with rfl|rfl|rfl
  · exact (m.home x).1
  · exact (m.home x).2.1
  · exact (m.home x).2.2.1

theorem closedTri (m : Machine) {i j k : Key} (h : perm i j k) (x : X) :
    (step m i (step m j (step m k x))).1 = x.1 := by
  rcases six h with ⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩ <;>
    simp [step,Joint.actual,m.p.1,m.q.1,m.r.1] <;> generalize x.1 = v <;> revert v <;> decide

end Privilege

/- The six triangle words live in three nonidle slots. Two local
decoders leave just two patterns. One of them contradicts reuse. -/
namespace Privilege
open Return Joint
set_option maxHeartbeats 30000000
set_option maxRecDepth 10000
set_option synthInstance.maxSize 4096
variable {m : Machine} {i j k : Key}
theorem perm.turn (h : perm i j k) : perm j k i := ⟨h.2.2,Ne.symm h.1,Ne.symm h.2.1⟩
theorem perm.swap (h : perm i j k) : perm j i k := ⟨Ne.symm h.1,h.2.2,h.2.1⟩

def Good (A B C : Move) := ∀ x, Origin A B C x
theorem Good.rev {A B C : Move} (h : Good A B C) : Good A C B := fun x => (h x).symm

-- a,b,c,d,e,f denote ABC, ACB, BAC, BCA, CAB, CBA.
def Pattern {Y : Type} (p q a b c d e f : Y) :=
  (p = q ∧ a = d ∧ d = e ∧ b = c ∧ c = f) ∨
  (p ≠ q ∧ a = q ∧ f = q ∧ c = p ∧ e = p ∧ b = d)

theorem slots : ∀ o p q a b c d e f : V, p ≠ o → q ≠ o →
    a ≠ o → b ≠ o → c ≠ o → d ≠ o → e ≠ o → f ≠ o →
    p ≠ a → p ≠ b → p ≠ d → p ≠ f → q ≠ b → q ≠ e → q ≠ c → q ≠ d →
    a ≠ b → a ≠ c → c ≠ d → d ≠ f → e ≠ b → e ≠ f →
    Pattern p q a b c d e f := by
  intro o p q a b c d e f po qo ao bo co d₀ eo fo pa pb pd pf qb qe qc qd ab ac cd df eb ef
  have cover (v : V) (n : v ≠ o) : v = a ∨ v = b ∨ v = p := by
    by_cases l : v = a
    · exact .inl l
    by_cases r : v = b
    · exact .inr (.inl r)
    exact .inr (.inr (ReturnRecovery.shared o a b v p (Ne.symm ao) (Ne.symm bo) ab
      ⟨n,l,r⟩ ⟨po,pa,pb⟩))
  have := cover q qo
  have hc := cover c co
  have hd := cover d d₀
  have he := cover e eo
  have hf := cover f fo
  unfold Pattern; grind

theorem shapes (h : perm i j k)
    (left : Good (step m i) (step m j) (step m k))
    (right : Good (step m j) (step m i) (step m k)) (x : X) :
    let A := step m i; let B := step m j; let C := step m k
    Pattern (A (A x)) (B (B x)) (A (B (C x))) (A (C (B x)))
      (B (A (C x))) (B (C (A x))) (C (A (B x))) (C (B (A x))) := by
  intro A B C
  let p := A (A x); let q := B (B x)
  let a := A (B (C x)); let b := A (C (B x)); let c := B (A (C x))
  let d := B (C (A x)); let e := C (A (B x)); let f := C (B (A x))
  have hp : p.1 = x.1 := closedSq m i x
  have hq : q.1 = x.1 := closedSq m j x
  have ha : a.1 = x.1 := closedTri m h x
  have hb : b.1 = x.1 := closedTri m h.swap.turn x
  have hc : c.1 = x.1 := closedTri m h.swap x
  have hd : d.1 = x.1 := closedTri m h.turn x
  have he : e.1 = x.1 := closedTri m h.turn.turn x
  have hf : f.1 = x.1 := closedTri m h.swap.turn.turn x
  have diff {u v : X} (l : u.1 = x.1) (r : v.1 = x.1) (n : u ≠ v) :
      u.2 ≠ v.2 := fun eq => n (Prod.ext (l.trans r.symm) eq)
  have z := slots x.2 p.2 q.2 a.2 b.2 c.2 d.2 e.2 f.2
    (diff hp rfl (square m i x)) (diff hq rfl (square m j x))
    (diff ha rfl (triangle m h x)) (diff hb rfl (triangle m h.swap.turn x))
    (diff hc rfl (triangle m h.swap x)) (diff hd rfl (triangle m h.turn x))
    (diff he rfl (triangle m h.turn.turn x)) (diff hf rfl (triangle m h.swap.turn.turn x))
    (diff hp ha (fun r => (left x).1 (inj m i _ _ r)))
    (diff hp hb (fun r => (left x).2 (inj m i _ _ r)))
    (diff hp hd (left (A x)).1) (diff hp hf (left (A x)).2)
    (diff hq hb (right (B x)).1) (diff hq he (right (B x)).2)
    (diff hq hc (fun r => (right x).1 (inj m j _ _ r)))
    (diff hq hd (fun r => (right x).2 (inj m j _ _ r)))
    (diff ha hb (fun r => order m h.turn x (inj m i _ _ r)))
    (diff ha hc (order m h (C x)))
    (diff hc hd (fun r => order m h.swap.turn x (inj m j _ _ r)))
    (diff hd hf (order m h.turn (A x)))
    (diff he hb (order m h.turn.turn (B x)))
    (diff he hf (fun r => order m h x (inj m k _ _ r)))
  change Pattern p q a b c d e f
  simp only [Pattern,ne_eq,Prod.ext_iff,hp,hq,ha,hb,hc,hd,he,hf,true_and]
  exact z

theorem equal_squares (un : Uniform m) (h : perm i j k)
    (left : Good (step m i) (step m j) (step m k))
    (right : Good (step m j) (step m i) (step m k)) (x : X) :
    step m i (step m i x) = step m j (step m j x) := by
  apply Classical.byContradiction; intro ne
  let A := step m i; let B := step m j; let C := step m k
  let P := fun y => A (A y); let Q := fun y => B (B y)
  let K := fun y => A (C (B y))
  have pat (y : X) : A (B (C y)) = Q y ∧ C (B (A y)) = Q y ∧
      B (A (C y)) = P y ∧ C (A (B y)) = P y ∧ K y = B (C (A y)) := by
    rcases shapes h left right y with l|r
    · exact False.elim (ne (un [i,i] [j,j] y l.1 x))
    · exact r.2
  have pb (y) : P (B y) = B (K y) := (pat (B y)).2.2.1.symm
  have kb (y) : K (B y) = B (P y) :=
    (pat (B y)).2.2.2.2.trans (congrArg B (pat y).2.2.2.1)
  have pq (y) : P (Q y) = Q (P y) := (pb (B y)).trans (congrArg B (kb y))
  have qc (y) : Q (C y) = C (P y) :=
    (pat (C y)).2.1.symm.trans (congrArg C (pat y).2.2.1)
  have e : A (B (K (C x))) = A (B (Q (C x))) := calc
    _ = P (A (B (C x))) := congrArg A (pb (C x)).symm
    _ = P (Q x) := congrArg P (pat x).1
    _ = Q (P x) := pq x
    _ = A (B (C (P x))) := (pat (P x)).1.symm
    _ = _ := congrArg (fun y => A (B y)) (qc x).symm
  exact (right (B (C x))).1 (inj m j _ _ (inj m i _ _ e)).symm

end Privilege

/- Two local decoders force the third, with no relabelling law.
The excluded case would make a four-cycle and its inverse have
incompatible squares. -/
namespace Privilege
open Return Joint
variable {m : Machine} {i j k : Key}

theorem cyclic (un : Uniform m) (h : perm i j k)
    (l : Good (step m i) (step m j) (step m k))
    (r : Good (step m j) (step m i) (step m k)) (x : X) :
    let A := step m i; let B := step m j; let C := step m k
    A (B (C x)) = B (C (A x)) := by
  rcases shapes h l r x with p|p
  · exact p.2.1
  · exact False.elim (p.1 (equal_squares un h l r x))

theorem no_product (un : Uniform m) (h : perm i j k)
    (l : Good (step m i) (step m j) (step m k))
    (r : Good (step m j) (step m i) (step m k)) (y : X) :
    step m k y ≠ step m i (step m j y) := by
  intro fail
  let A := step m i; let B := step m j; let C := step m k
  let S := fun x => A (A x)
  let T := fun x => A (B (C x))
  let U := fun x => B (A (C x))
  have si : Inj S := fun _ _ e => inj m i _ _ (inj m i _ _ e)
  have ab (x) : C x = A (B x) := un [k] [i,j] y fail x
  have bb (x) : B (B x) = S x := (equal_squares un h l r x).symm
  have bs (x) : B (S x) = S (B x) := (congrArg B (bb x).symm).trans (bb (B x))
  have ss (x) : U x = S (S x) := calc
    _ = B (S (B x)) := congrArg (fun z => B (A z)) (ab x)
    _ = _ := (bs (B x)).trans (congrArg S (bb x))
  have ta (x) : T (A x) = A (T x) :=
    congrArg A (show B (C (A x)) = T x from (cyclic un h l r x).symm)
  have ba (x) : T x = B (A (B (A x))) := by
    apply inj m i
    exact (ta x).symm.trans (congrArg (fun z => A (B z)) (ab (A x)))
  have tt (x) : T (T x) = S (S (S (S x))) := calc
    _ = A (B (A (B (B (A (B (A x))))))) := by
      change A (B (C (T x))) = _
      rw [ab,ba]
    _ = A (B (S (S (B (A x))))) := by rw [bb (A (B (A x)))]
    _ = _ := by rw [bs,bs,bb]
  have st (x) : S x ≠ T x := fun e => (l x).1 (inj m i _ _ e)
  have tu (x) : T x ≠ U x := order m h (C x)
  have sh (x) : (S x).1 = x.1 := closedSq m i x
  have th (x) : (T x).1 = x.1 := closedTri m h x
  have uh (x) : (U x).1 = x.1 := closedTri m h.swap x
  have sn (x) : S x ≠ x := square m i x
  have tn (x) : T x ≠ x := triangle m h x
  have un' (x) : U x ≠ x := triangle m h.swap x
  have full (x z : X) (e : z.1 = x.1) : z = x ∨ z = S x ∨ z = T x ∨ z = U x := by
    have n : S x ≠ U x := fun a => sn (S x) ((ss x).symm.trans a.symm)
    have cover : ∀ o a b c d : V, a ≠ o → b ≠ o → c ≠ o → a ≠ b → a ≠ c → b ≠ c →
        d = o ∨ d = a ∨ d = b ∨ d = c := by decide +kernel
    simp only [Prod.ext_iff,e,sh,th,uh,true_and]
    apply cover <;> have u := sn x <;> have v := tn x <;> have w := un' x <;>
      have q := st x <;> have z' := tu x <;>
      simp only [ne_eq,Prod.ext_iff,sh,th,uh,true_and] at u v w q z' n <;> assumption
  have inv (x) : S (T x) = x := by
    rcases full x _ ((sh (T x)).trans (th x)) with a|a|a|a
    · exact a
    · exact False.elim (tn x (si _ _ a))
    · exact False.elim (sn (T x) a)
    · exact False.elim (st x (si _ _ (a.trans (ss x))).symm)
  have su (x) : S (U x) = T x := by
    rcases full x _ ((sh (U x)).trans (uh x)) with a|a|a|a
    · exact False.elim (tu x (si _ _ ((inv x).trans a.symm)))
    · exact False.elim (un' x (si _ _ a))
    · exact a
    · exact False.elim (sn (U x) a)
  have t2 (x) : T (T x) = x := by rw [tt,← ss x, su, inv]
  exact st y ((inv (T y)).symm.trans (congrArg S (t2 y))).symm

theorem third (un : Uniform m) (h : perm i j k)
    (l : Good (step m i) (step m j) (step m k))
    (r : Good (step m j) (step m i) (step m k)) :
    Good (step m k) (step m i) (step m j) :=
  fun x => ⟨no_product un h l r x,no_product un h.swap r l x⟩

end Privilege

/- Reachability is derived from the sixteen-state assumptions.
No history group or label symmetry is required. -/
namespace Privilege
open Joint Return
variable {m : Machine} {i j k : Key} {x : X}
set_option synthInstance.maxSize 4096

def Pass (m : Machine) (x : X) (i j k : Key) :=
  Reads (trial (step m i) (step m j) (step m k) x) direct
def One (a b c : Prop) := (a ∧ ¬b ∧ ¬c) ∨ (¬a ∧ b ∧ ¬c) ∨ (¬a ∧ ¬b ∧ c)
def Lone (m : Machine) (x : X) :=
  One (Pass m x 0 1 2) (Pass m x 1 0 2) (Pass m x 2 0 1)
def Three (m : Machine) (x : X) :=
  Pass m x 0 1 2 ∧ Pass m x 1 0 2 ∧ Pass m x 2 0 1
def TwoPass (m : Machine) (x : X) :=
  ∃ i j k, perm i j k ∧ Pass m x i j k ∧ Pass m x j i k

theorem shift (r : Reuse m x) {u v : Path} (e : Joint.actual m x u = Joint.actual m x v)
    (w : Path) : Joint.actual m (Joint.actual m x w) u = Joint.actual m (Joint.actual m x w) v := by
  rw [← Auxiliary.at_append,← Auxiliary.at_append]
  exact (fibres _ _).mp r (u,w) (v,w) (congrArg (fun z => (z,Joint.actual m x w)) e)

theorem some_pass (r : Reuse m x) :
    Pass m x 0 1 2 ∨ Pass m x 1 0 2 ∨ Pass m x 2 0 1 := by
  simp only [Pass,decode,Origin]
  apply Classical.byContradiction; intro n
  have first : m.P x = m.Q (m.R x) ∨ m.P x = m.R (m.Q x) := by
    simp [step,Joint.actual] at n; grind
  have second : m.Q x = m.P (m.R x) ∨ m.Q x = m.R (m.P x) := by
    simp [step,Joint.actual] at n; grind
  have last : m.R x = m.P (m.Q x) ∨ m.R x = m.Q (m.P x) := by
    simp [step,Joint.actual] at n; grind
  rcases first with a|a
  · rcases second with b|b
    · have e : m.P (m.R x) = m.Q (m.R (m.R x)) :=
        shift r (u := [0]) (v := [1,2]) a [2]
      exact (m.repeats x).2.2 (m.q.2.1 _ _ (e.symm.trans b.symm))
    · rcases last with c|c
      · exact (m.persists (m.P x)).2.1 (by rw [← b,← c,← a])
      · exact (m.repeats (m.P x)).2.1 (by rw [← c,← a])
  · rcases second with b|b
    · rcases last with c|c
      · exact (m.repeats (m.Q x)).1 (by rw [← c,← b])
      · exact (m.persists (m.Q x)).1 (by rw [← a,← c,← b])
    · exact (m.repeats (m.P x)).2.2 (by rw [← b,← a])

theorem orbit_full (h : perm i j k) (p : Pass m x i j k) (y : X) :
    ∃ u, Joint.actual m x u = y := by
  have l := (decode _ _ _ _).mp p
  let A := step m i; let B := step m j; let C := step m k
  let a := A (A x); let b := A (B (C x)); let c := A (C (B x))
  have ha : a.1 = x.1 := closedSq m i x
  have hb : b.1 = x.1 := closedTri m h x
  have hc : c.1 = x.1 := closedTri m h.swap.turn x
  have na : a ≠ x := square m i x
  have nb : b ≠ x := triangle m h x
  have nc : c ≠ x := triangle m h.swap.turn x
  have ab : a ≠ b := fun e => l.1 (inj m i _ _ e)
  have ac : a ≠ c := fun e => l.2 (inj m i _ _ e)
  have bc : b ≠ c := fun e => order m h.turn x (inj m i _ _ e)
  have start (z : X) (e : z.1 = x.1) : ∃ u, Joint.actual m x u = z := by
    have full : z = x ∨ z = a ∨ z = b ∨ z = c := by
      have cover : ∀ o a b c d : V, a ≠ o → b ≠ o → c ≠ o → a ≠ b → a ≠ c → b ≠ c →
          d = o ∨ d = a ∨ d = b ∨ d = c := by decide +kernel
      simp only [ne_eq,Prod.ext_iff,e,ha,hb,hc,true_and] at na nb nc ab ac bc ⊢
      exact cover _ _ _ _ _ na nb nc ab ac bc
    rcases full with rfl|rfl|rfl|rfl
    · exact ⟨[],rfl⟩
    · exact ⟨[i,i],rfl⟩
    · exact ⟨[i,j,k],rfl⟩
    · exact ⟨[i,k,j],rfl⟩
  have go (u : Key) (v : V) (f : Covers (step m u) v) (e : y.1 = xor x.1 v) :
      ∃ w, Joint.actual m x w = y := by
    obtain ⟨z,rfl⟩ := f.2.2 y
    rw [f.1] at e
    obtain ⟨w,rfl⟩ := start z ((by decide : ∀ p q r : V, xor p r = xor q r → p = q) _ _ _ e)
    exact ⟨u::w,rfl⟩
  rcases (by decide : ∀ p q : V, q = p ∨ q = xor p 1 ∨ q = xor p 2 ∨ q = xor p 3) x.1 y.1
      with e|e|e|e
  · exact start _ e
  · exact go 0 1 m.p e
  · exact go 1 2 m.q e
  · exact go 2 3 m.r e

theorem unif (r : Reuse m x) : Uniform m := by
  apply uniform x r
  rcases some_pass r with h|h|h
  · exact orbit_full (by unfold perm; decide) h
  · exact orbit_full (by unfold perm; decide) h
  · exact orbit_full (by unfold perm; decide) h

theorem good (r : Reuse m x) (p : Pass m x i j k) :
    Good (step m i) (step m j) (step m k) := by
  have e := (decode _ _ _ _).mp p
  exact fun y => ⟨fun h => e.1 (unif r [i] [j,k] y h x),fun h => e.2 (unif r [i] [k,j] y h x)⟩

theorem all_of_two (r : Reuse m x) (p : TwoPass m x) : Three m x := by
  obtain ⟨i,j,k,h,l,q⟩ := p
  have a := good r l
  have b := good r q
  have c := third (unif r) h a b
  have full : ∀ u v w, perm u v w → Good (step m u) (step m v) (step m w) := by
    intro u v w t
    rcases six h with ⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩ <;>
      rcases six t with ⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩ <;>
      first | exact a | exact b | exact c | exact a.rev | exact b.rev | exact c.rev
  simp only [Three,Pass,decode]
  exact ⟨full _ _ _ (by unfold perm; decide) x,full _ _ _ (by unfold perm; decide) x,
    full _ _ _ (by unfold perm; decide) x⟩

theorem test_of_three (r : Reuse m x) (p : Three m x) : m.Test := by
  have a := good r p.1
  have b := good r p.2.1
  have c := good r p.2.2
  intro y
  apply (Return.panel_iff _ _ _ _ _).mpr
  have e : m.P (m.P y) = m.Q (m.Q y) := equal_squares (unif r)
    (by unfold perm; decide) a b y
  have f : m.P (m.P y) = m.R (m.R y) := equal_squares (unif r)
    (by unfold perm; decide) a.rev c y
  have u : m.P (m.P y) ≠ m.T y := fun z => (a y).1 (m.p.2.1 _ _ z)
  have v : m.Q (m.Q y) ≠ m.U y := fun z => (b y).1 (m.q.2.1 _ _ z)
  unfold Apart Machine.S
  rw [← e,← f]
  rw [← e] at v
  exact ⟨⟨u,v⟩,⟨u,v⟩,⟨u,v⟩⟩

theorem three_of_test (ok : m.Test) (x : X) : Three m x := by
  have key (a b c : Key) (n : home [a] ≠ home [b,c] ∧ home [a] ≠ home [c,b]) :
      Pass m x a b c := by
    apply (decode _ _ _ _).mpr
    exact ⟨fun h => n.1 ((same m ok x [a] [b,c]).mp h),
      fun h => n.2 ((same m ok x [a] [c,b]).mp h)⟩
  exact ⟨key _ _ _ (by decide),key _ _ _ (by decide),key _ _ _ (by decide)⟩

theorem classification (r : Reuse m x) :
    (TwoPass m x ↔ Three m x) ∧ (Three m x ↔ m.Regular) ∧
    (Lone m x ↔ ¬ m.Test) := by
  have t : Three m x ↔ m.Test := ⟨test_of_three r,fun ok => three_of_test ok x⟩
  refine ⟨⟨all_of_two r,fun q => ⟨0,1,2,by unfold perm; decide,q.1,q.2.1⟩⟩,
    t.trans m.regular_iff,?_⟩
  rw [← t]
  have any := some_pass r
  have both (i j k : Key) (h : perm i j k) (a : Pass m x i j k) (b : Pass m x j i k) :=
    all_of_two r ⟨i,j,k,h,a,b⟩
  have ab := both 0 1 2 (by unfold perm; decide)
  have ac (a : Pass m x 0 1 2) := both 0 2 1 (by unfold perm; decide)
    ((decode _ _ _ _).mpr ((good r a).rev x))
  have bc (b : Pass m x 1 0 2) (c : Pass m x 2 0 1) :=
    both 1 2 0 (by unfold perm; decide) ((decode _ _ _ _).mpr ((good r b).rev x))
      ((decode _ _ _ _).mpr ((good r c).rev x))
  unfold Lone One Three
  unfold Three at ab ac bc
  grind

end Privilege

/- A record needs all three commands if no execution of any length
omitting one command gives that record. Failure of a single local
test lets us eliminate that letter from every word. -/
namespace Privilege
open Joint Return
variable {m : Machine} {x : X} {i j k : Key}

def Essential (m : Machine) (x : X) :=
  ∃ w, ∀ v, Joint.actual m x v = Joint.actual m x w → ∀ i : Key, i ∈ v

theorem eliminate (un : Uniform m) (h : perm i j k)
    (eq : step m i x = step m j (step m k x)) (w : Path) :
    ∃ v, i ∉ v ∧ Joint.actual m x v = Joint.actual m x w := by
  induction w with
  | nil => exact ⟨[],by simp,rfl⟩
  | cons a w ih =>
    obtain ⟨v,n,e⟩ := ih
    by_cases sameKey : i = a
    · subst a
      refine ⟨j::k::v,by simp [h.1,h.2.1,n],?_⟩
      change step m j (step m k (Joint.actual m x v)) = step m i (Joint.actual m x w)
      rw [e]
      exact (un [i] [j,k] x eq _).symm
    · refine ⟨a::v,by simp [sameKey,n],?_⟩
      exact congrArg (step m a) e

theorem origin_of_essential (r : Reuse m x) (e : Essential m x) (h : perm i j k) :
    Pass m x i j k := by
  obtain ⟨w,need⟩ := e
  apply (decode _ _ _ _).mpr
  constructor
  · intro fail
    obtain ⟨v,n,q⟩ := eliminate (unif r) h fail w
    exact n (need v q i)
  · intro fail
    obtain ⟨v,n,q⟩ := eliminate (unif r) h.swap.turn fail w
    exact n (need v q i)

def sensor (i : Key) : Send := fun j => if i = j then 1 else 0

theorem missing (i : Key) (w : Path) (n : i ∉ w) : away true (sensor i) w = 0 := by
  induction w with
  | nil => rfl
  | cons a w ih =>
    simp only [List.mem_cons,not_or] at n
    rw [away,ih n.2,sensor,ite_eq_right n.1]
    rfl

theorem triangle_needs (ok : m.Test) (x : X) (w : Path)
    (eq : Joint.actual m x w = Joint.actual m x [0,1,2]) (i : Key) : i ∈ w := by
  apply Classical.byContradiction; intro n
  have e := (same m ok x _ _).mp eq
  have k : Two.vis (away true (sensor i) [0,1,2]) = Two.vis (0:E) := by
    rw [← missing i w n,visible_word,visible_word true (sensor i) w,e]
  exact (by decide +kernel : ∀ i, Two.vis (away true (sensor i) [0,1,2]) ≠ Two.vis (0:E)) i k

theorem essential_iff (r : Reuse m x) : Essential m x ↔ m.Test := by
  constructor
  · intro e
    exact test_of_three r (all_of_two r ⟨0,1,2,by unfold perm; decide,
      origin_of_essential r e (by unfold perm; decide),
      origin_of_essential r e (by unfold perm; decide)⟩)
  · exact fun ok => ⟨[0,1,2],triangle_needs ok x⟩

-- A failed direct test is a global redundancy of one generating
-- command. This conclusion permits a different spelling at each word.
theorem redundancy (r : Reuse m x) :
    Lone m x ↔ ∃ i : Key, ∀ w, ∃ v, i ∉ v ∧ Joint.actual m x v = Joint.actual m x w := by
  have remove {i j k} (h : perm i j k) (q : ¬Pass m x i j k) :
      ∀ w, ∃ v, i ∉ v ∧ Joint.actual m x v = Joint.actual m x w := by
    rw [Pass,decode,Origin] at q
    by_cases e : step m i x = step m j (step m k x)
    · exact eliminate (unif r) h e
    · exact eliminate (unif r) h.swap.turn (Classical.byContradiction (fun z => q ⟨e,z⟩))
  constructor
  · rintro (⟨_,q,_⟩|⟨q,_,_⟩|⟨q,_,_⟩)
    · exact ⟨1,remove (j := 0) (k := 2) (by unfold perm; decide) q⟩
    · exact ⟨0,remove (j := 1) (k := 2) (by unfold perm; decide) q⟩
    · exact ⟨0,remove (j := 1) (k := 2) (by unfold perm; decide) q⟩
  · rintro ⟨i,h⟩
    apply (classification r).2.2.mpr
    obtain ⟨v,n,e⟩ := h [0,1,2]
    exact fun ok => n (triangle_needs ok x v e i)

end Privilege

/- At transport, try to reproduce a target endpoint using just one
command repeated as many times as desired. -/
namespace Privilege
open Joint Return Auxiliary
set_option maxHeartbeats 50000000
set_option maxRecDepth 10000
set_option synthInstance.maxSize 4096
variable {c : Kit} {s : Send} {t : Bool}

def Solo (c : Kit) := ∀ w, ∃ (i : Key) (n : Nat), Equivalent c w (List.replicate n i)
def powers (t : Bool) (r y : E) :=
  y = 0 ∨ y = r ∨ y = prod t r r ∨ y = prod t r (prod t r r)
def covers (t : Bool) (s : Send) := ∀ y, ∃ i, powers t (s i) y

theorem generated_one (t : Bool) (s : Send) (y : E) (i : Key) :
    powers t (s i) y ↔ ∃ n, y = away t s (List.replicate n i) := by
  constructor
  · rintro (rfl|rfl|rfl|rfl)
    · exact ⟨0,rfl⟩
    · exact ⟨1,(unitE t _).2.1.symm⟩
    · exact ⟨2,congrArg _ (unitE t (s i)).2.1.symm⟩
    · exact ⟨3,congrArg (prod t (s i)) (congrArg _ (unitE t (s i)).2.1.symm)⟩
  · rintro ⟨n,rfl⟩
    induction n with
    | zero => exact Or.inl rfl
    | succ n ih =>
      rw [List.replicate_succ,away]
      exact (by unfold powers; decide +kernel :
        ∀ t x y, powers t x y → powers t x (prod t x y)) _ _ _ ih

theorem coverage : ∀ t x y z,
    covers t (triple x y z) ↔ number t (triple x y z) = 7 := by
  unfold covers powers
  decide +kernel

theorem solo_iff (p : Models c t s) (a : Sensitive c) : Solo c ↔ SameLaw c := by
  have h : covers t s ↔ SameLaw c := by
    rw [← seven_iff p,observed p,tab s]
    exact coverage _ _ _ _
  rw [← h]
  constructor
  · intro single y
    obtain ⟨_,w,_,rfl⟩ := (system ((sensitive p).mp a)).right y
    obtain ⟨i,n,e⟩ := single w
    exact ⟨i,(generated_one _ _ _ _).mpr ⟨n,(p _ _).mp e⟩⟩
  · intro h w
    obtain ⟨i,q⟩ := h (away t s w)
    obtain ⟨n,e⟩ := (generated_one _ _ _ _).mp q
    exact ⟨i,n,(p _ _).mpr e⟩

theorem detects (a : allOrders c) : Sensitive c := ⟨[0],[1],a.1⟩
def LoneRepeat (c : Kit) := One (persists c 0) (persists c 1) (persists c 2)
def EveryRepeat (c : Kit) := persists c 0 ∧ persists c 1 ∧ persists c 2

theorem dichotomy (p : Models c t s) (a : allOrders c) :
    (EveryRepeat c ↔ SameLaw c) ∧ (LoneRepeat c ↔ ¬ SameLaw c) ∧
    (Solo c ↔ EveryRepeat c) := by
  have casesR := (readout p).2.2.2 a
  have h := (readout p).1
  have e : EveryRepeat c ↔ SameLaw c := by
    rw [h,and_iff_right a]
    unfold EveryRepeat twoLive
    grind
  refine ⟨e,?_,(solo_iff p (detects a)).trans e.symm⟩
  rw [← e]
  unfold LoneRepeat One EveryRepeat
  grind

end Privilege

/- The compatibility result applies before the quaternion test.
If raw transport is determined by a reusable history, a lone
transport repeat can occur only on the lone historical axis. -/
namespace Privilege
open Joint Return Auxiliary
variable {m : Machine} {c : Kit} {t : Bool} {s : Send} {x : X} {i j k : Key}

theorem fail_pair (r : Reuse m x)
    (fj : ¬ Pass m x j i k) (fk : ¬ Pass m x k i j) :
    step m j (step m j x) = step m k (step m k x) := by
  let A := step m i; let B := step m j; let C := step m k
  rw [Pass,decode,Origin] at fj fk
  have b : B x = A (C x) ∨ B x = C (A x) := by
    change ¬ (B x ≠ A (C x) ∧ B x ≠ C (A x)) at fj; grind
  have u : C x = A (B x) ∨ C x = B (A x) := by
    change ¬ (C x ≠ A (B x) ∧ C x ≠ B (A x)) at fk; grind
  change B (B x) = C (C x)
  rcases b with b|b <;> rcases u with u|u
  · exact False.elim (square m i (B x) (by change A (A (B x)) = B x; rw [← u,← b]))
  · have e : C (C x) = B (A (C x)) := unif r [k] [j,i] x u _
    exact (e.trans (congrArg B b.symm)).symm
  · have e : B (B x) = C (A (B x)) := unif r [j] [k,i] x b _
    exact e.trans (congrArg C u.symm)
  · have e : B (A x) = C (A (A x)) := unif r [j] [k,i] x b _
    exact False.elim (square m i x (inj m k _ _ (e.symm.trans u.symm)))

theorem pair_live (r : Reuse m x) (p : Models c t s)
    (desc : Sufficient m x c) (fj : ¬ Pass m x j i k) (fk : ¬ Pass m x k i j) :
    persists c j ↔ persists c k := by
  have eq := (p [j,j] [k,k]).mp (desc _ _ (fail_pair r fj fk))
  simp only [persists,p _ _,eq]

def Aligned (m : Machine) (x : X) (c : Kit) :=
  (Pass m x 0 1 2 ↔ persists c 0) ∧ (Pass m x 1 0 2 ↔ persists c 1) ∧
    (Pass m x 2 0 1 ↔ persists c 2)

theorem locked (r : Reuse m x) (p : Models c t s) (orders : allOrders c)
    (desc : Sufficient m x c) (one : LoneRepeat c) :
    Lone m x ∧ Aligned m x c := by
  have lone : Lone m x := by
    apply (classification r).2.2.mpr
    intro ok
    exact ((dichotomy p orders).2.1.mp one) ((sufficient_iff p (detects orders) ok x).mp desc)
  have flipLast (u v w : Key) (z : ¬Pass m x u v w) : ¬Pass m x u w v :=
    fun e => z ((decode _ _ _ _).mpr ((good r e).rev x))
  have a := pair_live r (i := 0) (j := 1) (k := 2) p desc
  have b (e : ¬Pass m x 0 1 2) (f : ¬Pass m x 2 0 1) :=
    pair_live r (i := 1) (j := 0) (k := 2) p desc e (flipLast _ _ _ f)
  have g (e : ¬Pass m x 0 1 2) (f : ¬Pass m x 1 0 2) :=
    pair_live r (i := 2) (j := 0) (k := 1) p desc
      (flipLast _ _ _ e) (flipLast _ _ _ f)
  refine ⟨lone,?_⟩
  unfold LoneRepeat One at one
  unfold Lone One at lone
  unfold Aligned
  grind

-- The reverse implication uses a single bit that witnesses an order
-- difference in both records. No map of their products is assumed.
theorem joint (r : Reuse m x) (p : Models c t s) (orders : allOrders c) :
    (Essential m x ∧ CommonBit m x c ↔ Three m x ∧ EveryRepeat c) ∧
    (Three m x ∧ EveryRepeat c ↔ Essential m x ∧ Solo c) ∧
    (Three m x ∧ EveryRepeat c → Sufficient m x c) := by
  have h := detects orders
  have tri : Three m x ↔ Essential m x :=
    (classification r).2.1.trans (m.regular_iff.symm.trans (essential_iff r).symm)
  have single (ok : m.Test) : CommonBit m x c ↔ SameLaw c := (Joint.exact p ok x h).1
  have law := (dichotomy p orders).1
  refine ⟨⟨?_,?_⟩,and_congr tri (dichotomy p orders).2.2.symm,?_⟩
  · rintro ⟨e,b⟩
    exact ⟨tri.mpr e,law.mpr ((single ((essential_iff r).mp e)).mp b)⟩
  · rintro ⟨z,w⟩
    exact ⟨tri.mp z,(single (test_of_three r z)).mpr (law.mp w)⟩
  · rintro ⟨z,w⟩
    exact (sufficient_iff p h (test_of_three r z) x).mpr (law.mp w)
end Privilege

/- One fixed semidirect machine admits both quotients. It needs no
additional history bit in either experiment. The quaternion return
machine gives two further controls with the same boundary letters. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace Privilege
open Return Joint Auxiliary
set_option maxHeartbeats 10000000
set_option maxRecDepth 6000

namespace Rival
open Control
local instance allX (p : X → Prop) [DecidablePred p] : Decidable (∀ x, p x) :=
  decidable_of_iff (∀ i j, p (i,j)) ⟨fun h x => h x.1 x.2, fun h i j => h (i,j)⟩

def op (i : Key) := if i = 0 then ReturnRecovery.Rival.A else
  if i = 1 then ReturnRecovery.Rival.B else ReturnRecovery.Rival.C
def value : Path → W
  | [] => ReturnRecovery.Rival.e
  | i::w => ReturnRecovery.Rival.mul (op i) (value w)

theorem eval (x : X) (w : Path) :
    pack (Joint.actual machine x w) = ReturnRecovery.Rival.mul (value w) (pack x) := by
  induction w with
  | nil => exact (ReturnRecovery.Rival.group.2 _).1.symm
  | cons i w ih =>
    have e : ∀ i y, pack (step machine i y) = ReturnRecovery.Rival.mul (op i) (pack y) :=
      by decide +kernel
    change pack (step machine i (Joint.actual machine x w)) = _
    rw [e,ih,value,ReturnRecovery.Rival.group.1]

theorem uniform_control : Uniform machine := by
  have cancel : ∀ (a b c : W), ReturnRecovery.Rival.mul a c = ReturnRecovery.Rival.mul b c → a = b :=
    by decide +kernel
  have injPack : ∀ a b, pack a = pack b → a = b := by decide +kernel
  intro u v x h y
  have e := congrArg pack h
  rw [eval,eval] at e
  apply injPack
  rw [eval,eval,cancel _ _ _ e]

theorem onlyA (x : X) :
    Pass machine x 0 1 2 ∧ ¬ Pass machine x 1 0 2 ∧ ¬ Pass machine x 2 0 1 := by
  simp only [Pass,decode,Origin]
  revert x; decide +kernel

def projectW (t : Bool) (w : W) : E :=
  ⟨(w.1.val + (if t then 2*(w.2.val/2) else 0))%4 + 4*(w.2.val%2),by omega⟩

theorem both (t : Bool) (w : Path) :
    projectW t (value w) = away t (wired false) w := by
  induction w with
  | nil => cases t <;> rfl
  | cons i w ih =>
    rw [value,away,← ih]
    exact (by decide +kernel : ∀ t i y,
      projectW t (ReturnRecovery.Rival.mul (op i) y) =
        prod t (wired false i) (projectW t y)) _ _ _

theorem descends {c : Kit} {t : Bool} (p : Models c t (wired false)) (x : X) :
    Sufficient machine x c := by
  intro u v e
  have h := congrArg pack (uniform_control u v x e (0,0))
  have zero : pack (0,0) = ReturnRecovery.Rival.e := by decide
  rw [eval,eval,zero,(ReturnRecovery.Rival.group.2 _).2.1,(ReturnRecovery.Rival.group.2 _).2.1] at h
  rw [p,← both,← both,h]

end Rival

theorem wired_orders {c : Kit} {t : Bool} (p : Models c t (wired false)) :
    allOrders c ∧ (persists c 0 ∧ (persists c 1 ↔ t = true) ∧ (persists c 2 ↔ t = true)) := by
  simp only [allOrders,splitOrder,persists,p _ _]
  cases t <;> decide +kernel

theorem wired_kits :
    ∃ A B c e, Decorates zero tt 0 0 A ∧ Decorates twist tt 0 0 B ∧
      Table A D ∧ Table B H ∧ Legal A c ∧ Legal B e ∧
      Models c false (wired false) ∧ Models e true (wired false) := by
  obtain ⟨_,A,h,f,_⟩ := Two.independent
  obtain ⟨⟨B,g⟩,q⟩ := end_iff twist controls.2.1 tt (by unfold Central; decide) (by decide) 0 0
  have tw := (q B g).2.1.mpr ((cases_bulk twist controls.2.1).resolve_left
    (fun l => controls.2.2 ((to_zero twist).mp l)))
  obtain ⟨c,l,p⟩ := (realizations (t := false) f).2 (wired false)
  obtain ⟨e,n,r⟩ := (realizations (t := true) tw).2 (wired false)
  exact ⟨A,B,c,e,h,g,f,tw,l,n,p,r⟩

theorem reuse_test {m : Machine} (ok : m.Test) (x : X) : Reuse m x :=
  reusable (m := m) (fun u v y e z => (same m ok z u v).mpr ((same m ok y u v).mp e)) x

theorem matrix :
    ∃ A B c e, Decorates zero tt 0 0 A ∧ Decorates twist tt 0 0 B ∧
      Legal A c ∧ Legal B e ∧ allOrders c ∧ allOrders e ∧
      LoneRepeat c ∧ EveryRepeat e ∧
      ∀ x, Reuse Control.machine x ∧ Lone Control.machine x ∧
        Sufficient Control.machine x c ∧ Sufficient Control.machine x e ∧
        Aligned Control.machine x c ∧
        Reuse example16 x ∧ Three example16 x ∧
        ¬ Sufficient example16 x c ∧ Least example16 x c 32 ∧ Sufficient example16 x e := by
  obtain ⟨A,B,c,e,h,g,_,_,l,n,p,q⟩ := wired_kits
  obtain ⟨a,z,u,v⟩ := wired_orders p
  obtain ⟨b,r,j,k⟩ := wired_orders q
  have lone : LoneRepeat c := Or.inl ⟨z,fun y => Bool.false_ne_true (u.mp y),
    fun y => Bool.false_ne_true (v.mp y)⟩
  have full : EveryRepeat e := ⟨r,j.mpr rfl,k.mpr rfl⟩
  refine ⟨A,B,c,e,h,g,l,n,a,b,lone,full,fun x => ?_⟩
  have reuse := reusable Rival.uniform_control x
  have s := Rival.descends p x
  have bad := (dichotomy p a).2.1.mp lone
  have d := sharp zero controls.1 tt (by unfold Central; decide) (by decide)
    0 0 h realized x l (detects a)
  refine ⟨reuse,.inl (Rival.onlyA x),s,Rival.descends q x,(locked reuse p a s lone).2,
    reuse_test realized x,three_of_test realized x,
    fun y => bad ((sufficient_iff p (detects a) realized x).mp y),?_,
    (sufficient_iff q (detects b) realized x).mpr ((dichotomy q b).1.mp full)⟩
  exact d.elim (fun y => False.elim (bad y.2.1)) (fun y => y.2.2.2)

end Privilege

/- Allow recoding by arbitrary compound instructions, of any lengths.
No two-program dictionary works exactly on the quaternion histories.
Every lone distinction has a two-letter dictionary. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace Privilege
open Joint Return Auxiliary
set_option maxHeartbeats 18000000
variable {m : Machine} {x : X}

def expand (u v : Path) : List Bool → Path
  | [] => []
  | b::w => (if b then u else v) ++ expand u v w
def Binary (m : Machine) (x : X) :=
  ∃ u v, ∀ w, ∃ plan, Joint.actual m x (expand u v plan) = Joint.actual m x w

def sum8 (a b : Auxiliary.Label) : Auxiliary.Label := ⟨(a.val ^^^ b.val)%8,Nat.mod_lt _ (by decide)⟩
def span2 (a b t : Auxiliary.Label) := t = 0 ∨ t = a ∨ t = b ∨ t = sum8 a b

theorem small_span (u v : Path) (plan : List Bool) :
    span2 (label (home u)) (label (home v)) (label (home (expand u v plan))) := by
  have add : ∀ g h, label (gmul g h) = sum8 (label g) (label h) := by decide +kernel
  have closed : ∀ a b t, span2 a b t → span2 a b (sum8 a t) ∧ span2 a b (sum8 b t) :=
    by unfold span2; decide +kernel
  induction plan with
  | nil => exact Or.inl (by rw [expand,home]; decide)
  | cons k w ih =>
    rw [expand,(Joint.append true (wired false) _ _).1,add]
    cases k
    · exact (closed _ _ _ ih).2
    · exact (closed _ _ _ ih).1

theorem no_binary (ok : m.Test) (x : X) : ¬ Binary m x := by
  rintro ⟨u,v,h⟩
  have miss : ∀ a b, ∃ g : G, ¬ span2 a b (label g) := by unfold span2; decide +kernel
  obtain ⟨g,n⟩ := miss (label (home u)) (label (home v))
  obtain ⟨plan,e⟩ := h (spell g)
  have s := small_span u v plan
  rw [(same m ok x _ _).mp e,reach] at s
  exact n s

theorem binary_iff (r : Reuse m x) : Binary m x ↔ Lone m x := by
  constructor
  · exact fun h => (classification r).2.2.mpr (fun ok => no_binary ok x h)
  · intro lone
    obtain ⟨i,h⟩ := (redundancy r).mp lone
    obtain ⟨j,k,e⟩ := (by decide : ∀ i : Key, ∃ j k : Key, ∀ a : Key, a ≠ i → a = j ∨ a = k) i
    refine ⟨[j],[k],fun w => ?_⟩
    obtain ⟨v,n,q⟩ := h w
    have spell2 (u : Path) (p : i ∉ u) : ∃ plan, expand [j] [k] plan = u := by
      induction u with
      | nil => exact ⟨[],rfl⟩
      | cons a u ih =>
        simp only [List.mem_cons,not_or] at p
        obtain ⟨plan,rfl⟩ := ih p.2
        rcases e a (Ne.symm p.1) with rfl|rfl
        · exact ⟨true::plan,rfl⟩
        · exact ⟨false::plan,rfl⟩
    obtain ⟨plan,rfl⟩ := spell2 v n
    exact ⟨plan,q⟩

theorem rank (r : Reuse m x) :
    (¬ Binary m x ↔ Essential m x) ∧ (¬ Binary m x ↔ m.Regular) := by
  rw [binary_iff r,(classification r).2.2,essential_iff r,m.regular_iff]
  simp

end Privilege

/- Exact operational boundary. No pair symmetry, no assertion about
which letters matter and no transport-order premise in the main test.
The two additional requirements are independent, as witnessed below. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace Privilege
open Joint Return Auxiliary
variable {m : Machine} {c : Kit} {A : Dec} {t : Bool} {s : Send} {x : X}

theorem shares (p : Models c t s) (a : Sensitive c) (desc : Sufficient m x c) :
    CommonBit m x c := by
  classical
  obtain ⟨u,v,n⟩ := a
  let f := fun w => decide (away t s w = away t s (u++v))
  refine ⟨f,(fibres _ _).mpr (fun l q h => ?_),fun l q h => ?_,u,v,?_⟩
  · simp only [f,(p _ _).mp (desc _ _ h)]
  · simp only [f,(p _ _).mp h]
  · have ne : away t s (v++u) ≠ away t s (u++v) := fun e => n ((p _ _).mpr e.symm)
    simp [f,ne]

theorem exact_test (r : Reuse m x) (p : Models c t s) :
    (¬ Binary m x ∧ CommonBit m x c ↔ Three m x ∧ allOrders c ∧ EveryRepeat c) ∧
    (¬ Binary m x ∧ CommonBit m x c ↔ Essential m x ∧ Sensitive c ∧ Solo c) := by
  have yes : ¬ Binary m x ↔ Three m x := (rank r).2.trans (classification r).2.1.symm
  have enough (h : CommonBit m x c) (no : ¬ Binary m x) : SameLaw c := by
    have ok := (essential_iff r).mp ((rank r).1.mp no)
    have q := (signal_iff m ok x).mp ((Joint.common p m x).mp h)
    exact (law_iff p ((sensitive p).mpr q.1)).mpr q.2
  have get (e : Essential m x) (h : SameLaw c) : CommonBit m x c :=
    (Joint.exact p ((essential_iff r).mp e) x (detected p h)).1.mpr h
  constructor
  · constructor
    · rintro ⟨no,b⟩
      have law := enough b no
      have orders := ((readout p).1.mp law).1
      exact ⟨yes.mp no,orders,(dichotomy p orders).1.mpr law⟩
    · rintro ⟨z,a,w⟩
      exact ⟨yes.mpr z,get ((rank r).1.mp (yes.mpr z)) ((dichotomy p a).1.mp w)⟩
  · constructor
    · rintro ⟨no,b⟩
      have law := enough b no
      exact ⟨(rank r).1.mp no,detected p law,(solo_iff p (detected p law)).mpr law⟩
    · rintro ⟨e,a,z⟩
      exact ⟨(rank r).1.mpr e,get e ((solo_iff p a).mp z)⟩

theorem selection (f : Bulk) (hf : Blind f) (d : G) (hd : Central d) (oddD : aa d = 1)
    (i : Fin 4) (l : I) (ha : Decorates f d i l A)
    (r : Reuse m x) (legal : Legal A c) (no : ¬ Binary m x) (b : CommonBit m x c) :
    m.Regular ∧ Three m x ∧ allOrders c ∧ EveryRepeat c ∧ SameLaw c ∧
    Sufficient m x c ∧ Least m x c 16 ∧ Table A H ∧ Matches f twist ∧ Changes f d i := by
  obtain ⟨t,tab⟩ := available f hf d hd oddD i l ha
  obtain ⟨s,p⟩ := (realizations tab).1 c legal
  obtain ⟨three,a,w⟩ := (exact_test r p).1.mp ⟨no,b⟩
  have ok := test_of_three r three
  have law := (dichotomy p a).1.mp w
  have h := (sufficient_iff p (detects a) ok x).mpr law
  exact ⟨(rank r).2.mp no,three,a,w,law,h,
    (Auxiliary.selection f hf d hd oddD i l ha ok x legal (detects a)).2.2.2.1 h⟩

-- Existence of a suitable kit versus selection for a fixed kit.
theorem possible (f : Bulk) (hf : Blind f) (d : G) (hd : Central d) (oddD : aa d = 1)
    (i : Fin 4) (l : I) (ha : Decorates f d i l A) (r : Reuse m x) :
    (¬ Binary m x ∧ ∃ kit, Legal A kit ∧ CommonBit m x kit) ↔
      m.Regular ∧ Matches f twist := by
  constructor
  · rintro ⟨no,kit,legal,b⟩
    have h := selection f hf d hd oddD i l ha r legal no b
    exact ⟨h.1,h.2.2.2.2.2.2.2.2.1⟩
  · rintro ⟨reg,tw⟩
    have ch := ((end_iff f hf d hd oddD i l).2 A ha).2
    exact ⟨(rank r).2.mpr reg,
      (Joint.possible f hf d hd oddD i l ha (m.regular_iff.mpr reg) x).2.mpr
        (ch.2.mp (ch.1.mpr tw))⟩

theorem independent :
    ∃ A c, Decorates zero tt 0 0 A ∧ Legal A c ∧ allOrders c ∧ LoneRepeat c ∧
    ∀ x, (Reuse Control.machine x ∧ Binary Control.machine x ∧ CommonBit Control.machine x c ∧
      Lone Control.machine x ∧ Aligned Control.machine x c) ∧
      (Reuse example16 x ∧ ¬ Binary example16 x ∧ ¬ CommonBit example16 x c ∧
      Three example16 x ∧ Least example16 x c 32) := by
  obtain ⟨A,_,c,_,h,_,l,_,a,_,one,_,ctl⟩ := matrix
  obtain ⟨t,tab⟩ := available zero controls.1 tt (by unfold Central; decide) (by decide) 0 0 h
  obtain ⟨s,p⟩ := (realizations tab).1 c l
  refine ⟨A,c,h,l,a,one,fun x => ?_⟩
  obtain ⟨r,j,k,_,al,u,z,n,q,_⟩ := ctl x
  have non := (rank u).2.mpr ((classification u).2.1.mp z)
  exact ⟨⟨r,(binary_iff r).mpr j,shares p (detects a) k,j,al⟩,
    u,non,fun b => n ((joint u p a).2.2 ((exact_test u p).1.mp ⟨non,b⟩ |>.imp_right And.right)),z,q⟩

end Privilege

/- On any reusable machine one shared order bit already determines
all gauge classes. The regular quaternion conclusion is not used. -/
namespace Privilege
open Return Joint Auxiliary
variable {m : Machine} {x : X} {t : Bool} {s : Send} {c : Kit}
set_option maxHeartbeats 12000000

def Relates (m : Machine) (x : X) (t : Bool) (s : Send) (a b : E) :=
  ∃ u v, Joint.actual m x u = Joint.actual m x v ∧ away t s u = a ∧ away t s v = b

theorem mult (r : Reuse m x) {a b i j}
    (l : Relates m x t s a b) (h : Relates m x t s i j) :
    Relates m x t s (prod t a i) (prod t b j) := by
  obtain ⟨u,v,e,rfl,rfl⟩ := l
  obtain ⟨w,z,f,rfl,rfl⟩ := h
  exact ⟨u++w,v++z,(fibres _ _).mp r (u,w) (v,z) (Prod.ext e f),
    (Joint.append t s _ _).2,(Joint.append t s _ _).2⟩

theorem shares_iff (r : Reuse m x) (p : Models c t s) :
    CommonBit m x c ↔ Sensitive c ∧ Sufficient m x c := by
  refine ⟨?_,fun h => shares p h.1 h.2⟩
  rintro ⟨bit,read,transport,u,v,d⟩
  have a : Sensitive c := ⟨u,v,fun e => d (transport _ _ e)⟩
  have active := system ((sensitive p).mp a)
  have diag (j : E) : Relates m x t s j j := by
    obtain ⟨_,w,_,h⟩ := active.right j
    exact ⟨w,w,rfl,h,h⟩
  refine ⟨a,fun l q e => ?_⟩
  rw [p]
  apply Classical.byContradiction; intro n
  have h : Relates m x t s (away t s l) (away t s q) := ⟨l,q,e,rfl,rfl⟩
  have z := mult r (diag (inv t (away t s l))) h
  rw [((unitE t _).2.2.2.2 _).mpr rfl] at z
  have extract (k : E) (ne : k ≠ 0) (k0 : Relates m x t s 0 k) : Relates m x t s 0 2 := by
    have casesE : ∀ t k, k ≠ 0 → k = 2 ∨ prod t k k = 2 ∨
        ∃ j, prod t (prod t k j) (prod t k (inv t j)) = 2 := by decide +kernel
    rcases casesE t k ne with rfl|b|⟨j,g⟩
    · exact k0
    · have b2 := mult r k0 k0
      rwa [(unitE t _).1,b] at b2
    · have b2 := mult r (mult r k0 (diag j)) (mult r k0 (diag (inv t j)))
      rwa [(unitE t _).1,(unitE t _).1,
        (by decide : ∀ t j, prod t j (inv t j) = 0) t j,g] at b2
  have hidden := extract _ (fun eq => n (((unitE t _).2.2.2.2 _).mp eq)) z
  have ne : away t s (u++v) ≠ away t s (v++u) :=
    fun eq => d (transport _ _ ((p _ _).mpr eq))
  have sw : prod t 2 (away t s (u++v)) = away t s (v++u) := by
    rw [(Joint.append _ _ _ _).2,(Joint.append _ _ _ _).2] at ne ⊢
    exact (by decide +kernel : ∀ t a b, prod t a b ≠ prod t b a →
      prod t 2 (prod t a b) = prod t b a) _ _ _ ne
  have pair := mult r hidden (diag (away t s (u++v)))
  rw [(unitE t _).1,sw] at pair
  obtain ⟨u',v',sameH,first,last⟩ := pair
  exact d ((transport _ _ ((p _ _).mpr first.symm)).trans
    (((fibres _ _).mp read _ _ sameH).trans (transport _ _ ((p _ _).mpr last))))

end Privilege

/- Count by recoverable equivalences, not by names or phase
conventions. Two distinct order-sensitive quotients jointly resolve
the entire sixteen-state record. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace Privilege
open Joint Return Auxiliary
variable {m : Machine} {x : X} {t : Bool} {s z : Send} {c e : Kit}
set_option maxHeartbeats 12000000
set_option synthInstance.maxSize 4096

-- The witnesses are ordered. The first reading identifies two
-- words that the second distinguishes.
def Separate (c e : Kit) := ∃ u v, Equivalent c u v ∧ ¬ Equivalent e u v

theorem resolve (reuse : Reuse m x) (p : Models c t s) (q : Models e t z)
    (a : Sensitive c) (h : Sufficient m x c) (k : Sufficient m x e)
    (d : Separate c e) (u v : Path) (l : Equivalent c u v) (r : Equivalent e u v) :
    Joint.actual m x u = Joint.actual m x v := by
  classical
  obtain ⟨w,b,i,n⟩ := d
  have sur (j : E) : ∃ y, away t s y = j := by
    obtain ⟨_,y,_,g⟩ := (system ((sensitive p).mp a)).right j
    exact ⟨y,g⟩
  have diff (j : E) : ∃ y y', away t s y = j ∧ away t s y' = j ∧ away t z y ≠ away t z y' := by
    obtain ⟨g,o⟩ := sur (prod t (inv t (away t s w)) j)
    refine ⟨w++g,b++g,?_,?_,?_⟩
    · rw [(Joint.append _ _ _ _).2,o]
      exact (by decide +kernel : ∀ t f j, prod t f (prod t (inv t f) j) = j) _ _ _
    · rw [(Joint.append _ _ _ _).2,o,← (p _ _).mp i]
      exact (by decide +kernel : ∀ t f j, prod t f (prod t (inv t f) j) = j) _ _ _
    · rw [(Joint.append _ _ _ _).2,(Joint.append _ _ _ _).2]
      exact fun y => n ((q _ _).mpr ((by decide +kernel :
        ∀ t f g j, prod t f j = prod t g j → f = g) _ _ _ _ y))
  let ref (j : E) := away t z (Classical.choose (sur j))
  let tag (w : Path) : G :=
    ⟨(away t s w).val + (if away t z w = ref (away t s w) then 0 else 8),by split <;> omega⟩
  have full (j : G) : ∃ w, tag w = j := by
    let y : E := ⟨j.val%8,by omega⟩
    by_cases low : j.val < 8
    · refine ⟨Classical.choose (sur y),?_⟩
      apply Fin.ext
      simp only [tag,Classical.choose_spec (sur y),ref,ite_true,y]; omega
    · obtain ⟨l,r,f,g,ne⟩ := diff y
      have high (w : Path) (h : away t s w = y) (e : away t z w ≠ ref y) : tag w = j := by
        apply Fin.ext
        simp only [tag,h,ite_eq_right e,y]; omega
      by_cases v : away t z l = ref y
      · exact ⟨r,high r g (fun o => ne (v.trans o.symm))⟩
      · exact ⟨l,high l f v⟩
  have read : Reads (Joint.actual m x) tag := by
    rw [fibres]
    intro u v eq
    apply Fin.ext
    simp only [tag,(p _ _).mp (h _ _ eq),(q _ _).mp (k _ _ eq)]
  obtain ⟨dec,correct⟩ := read
  have reach : ∀ y, ∃ w, Joint.actual m x w = y := by
    rcases some_pass reuse with g|g|g
    · exact orbit_full (by unfold perm; decide) g
    · exact orbit_full (by unfold perm; decide) g
    · exact orbit_full (by unfold perm; decide) g
  let decode (j : G) := dec ⟨state j,reach _⟩
  have eq (w) : decode (name (Joint.actual m x w)) = tag w := by
    have pack : ∀ y, state (name y) = y := by rintro ⟨a,b⟩; revert a b; decide
    exact (congrArg dec (Subtype.ext (pack _))).trans (correct w)
  have on : ∀ y : X, ∃ j, state (decode j) = y := by
    intro y
    obtain ⟨w,f⟩ := full (name y)
    refine ⟨name (Joint.actual m x w),?_⟩
    rw [eq,f]
    exact (by intro z; rcases z with ⟨a,b⟩; revert a b; decide : ∀ z, state (name z) = z) y
  have sameTag : tag u = tag v := by
    apply Fin.ext; simp only [tag,(p _ _).mp l,(q _ _).mp r]
  have out := Machine.faithful16 _ on (name (Joint.actual m x u)) (name (Joint.actual m x v))
    (by rw [eq,eq,sameTag])
  have pack : ∀ y, state (name y) = y := by rintro ⟨a,b⟩; revert a b; decide
  simpa only [pack] using congrArg state out
end Privilege

/- Pair-order detection follows from a single shared order bit.
If the history is asymmetric, some letter is already a product of
the other two. A noncommuting image then detects all three orders. -/
namespace Privilege
open Return Joint Auxiliary
set_option maxHeartbeats 30000000
set_option synthInstance.maxSize 4096
variable {m : Machine} {x : X} {t : Bool} {s : Send} {c : Kit}

theorem noncommuting (a : Active t s) : ∃ i j, prod t (s i) (s j) ≠ prod t (s j) (s i) := by
  apply Classical.byContradiction; intro no
  have comm (i j) : prod t (s i) (s j) = prod t (s j) (s i) :=
    Classical.byContradiction fun e => no ⟨i,j,e⟩
  have all (r : E) (h : ∀ i, prod t r (s i) = prod t (s i) r) (w) :
      prod t r (away t s w) = prod t (away t s w) r := by
    induction w with
    | nil => rw [away,(unitE _ _).1,(unitE _ _).2.1]
    | cons i w ih => rw [away,← assoc,h,assoc,ih,← assoc]
  obtain ⟨u,v,h⟩ := a
  rw [(Joint.append _ _ _ _).2,(Joint.append _ _ _ _).2] at h
  exact h (all _ (fun i => (all _ (comm i) u).symm) v)

def aliasAt (c : Kit) (i j k : Key) :=
  Equivalent c [i] [j,k] ∨ Equivalent c [i] [k,j]
theorem alias_of_failure {i j k : Key} (desc : Sufficient m x c) (n : ¬Pass m x i j k) :
    aliasAt c i j k := by
  rw [Pass,decode,Origin] at n
  by_cases h : step m i x = step m j (step m k x)
  · exact Or.inl (desc _ _ h)
  · exact Or.inr (desc _ _ (Classical.byContradiction (fun e => n ⟨h,e⟩)))

theorem alias_orders (p : Models c t s) (a : Sensitive c)
    (h : aliasAt c 0 1 2 ∨ aliasAt c 1 0 2 ∨ aliasAt c 2 0 1) :
    allOrders c := by
  have n := noncommuting ((sensitive p).mp a)
  simp only [aliasAt,allOrders,splitOrder,p _ _] at h ⊢
  revert n h
  rw [tab s]
  generalize s 0 = i
  generalize s 1 = j
  generalize s 2 = k
  cases t <;> revert i j k <;> decide +kernel

theorem orders (r : Reuse m x) (p : Models c t s) (b : CommonBit m x c) :
    allOrders c := by
  obtain ⟨a,desc⟩ := (shares_iff r p).mp b
  by_cases ok : m.Test
  · exact ((readout p).1.mp ((sufficient_iff p a ok x).mp desc)).1
  · apply alias_orders p a
    rcases (classification r).2.2.mpr ok with ⟨_,l,_⟩|⟨l,_,_⟩|⟨l,_,_⟩
    · exact Or.inr (Or.inl (alias_of_failure desc l))
    · exact Or.inl (alias_of_failure desc l)
    · exact Or.inl (alias_of_failure desc l)

theorem branch (p : Models c t s) (a : allOrders c) : SameLaw c ↔ t = true := by
  rw [(readout p).1,and_iff_right a]
  simp only [allOrders,twoLive,persists,splitOrder,p _ _] at a ⊢
  revert a
  rw [tab s]
  generalize s 0 = i
  generalize s 1 = j
  generalize s 2 = k
  cases t <;> revert i j k <;> decide +kernel

end Privilege

/- A simultaneous pair of operational readings on the same history
and the same decorated boundary. No permutation action, alignment,
bound on joint capacity, choice of working letters or global decoder
is required. Each reading has its own shared binary order observation.
The additional requirement is that one identifies two words the other
can distinguish. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace Privilege
open Joint Return Auxiliary
variable {m : Machine} {x : X} {t : Bool} {s z : Send} {c e : Kit} {A : Dec}

def Options (m : Machine) (x : X) (A : Dec) :=
  ∃ c e, Legal A c ∧ Legal A e ∧ CommonBit m x c ∧ CommonBit m x e ∧ Separate c e

theorem zero_cannot (r : Reuse m x) (p : Models c false s) (q : Models e false z)
    (a : CommonBit m x c) (b : CommonBit m x e) (diff : Separate c e) : False := by
  have l := orders r p a
  have u := orders r q b
  have y := (dichotomy p l).2.1.mpr (fun law => Bool.false_ne_true ((branch p l).mp law))
  have w := (dichotomy q u).2.1.mpr (fun law => Bool.false_ne_true ((branch q u).mp law))
  have miss : ∃ i, ¬ persists c i ∧ ¬ persists e i := by
    unfold LoneRepeat One at y w
    by_cases h : ¬ persists c 0 ∧ ¬ persists e 0
    · exact ⟨0,h⟩
    by_cases k : ¬ persists c 1 ∧ ¬ persists e 1
    · exact ⟨1,k⟩
    exact ⟨2,by grind⟩
  obtain ⟨i,f,g⟩ := miss
  obtain ⟨act,desc⟩ := (shares_iff r p).mp a
  exact square m i x (resolve r p q act desc ((shares_iff r q).mp b).2 diff [i,i] []
    (Classical.byContradiction f) (Classical.byContradiction g))

theorem two_projections (r : Reuse m x) (p : Models c true s) (q : Models e true z)
    (a : CommonBit m x c) (b : CommonBit m x e) (diff : Separate c e) :
    m.Test ∧ ∀ y u v, Joint.actual m y u = Joint.actual m y v ↔
      Equivalent c u v ∧ Equivalent e u v := by
  obtain ⟨k,h⟩ := (branch p (orders r p a)).mpr rfl
  obtain ⟨j,g⟩ := (branch q (orders r q b)).mpr rfl
  obtain ⟨u,v,left,right⟩ := diff
  have ne : k ≠ j := fun eq => right ((g _ _).mpr (eq ▸ (h _ _).mp left))
  have identify (l q : Path) : (Equivalent c l q ∧ Equivalent e l q) ↔ home l = home q := by
    rw [h,g]
    exact (by decide +kernel : ∀ k j, k ≠ j → ∀ i l,
      (project k i = project k l ∧ project j i = project j l) ↔ i = l) _ _ ne _ _
  have key (l w) (eq : Joint.actual m x l = Joint.actual m x w) : home l = home w :=
    (identify _ _).mp ⟨((shares_iff r p).mp a).2 _ _ eq,((shares_iff r q).mp b).2 _ _ eq⟩
  have good (i j k : Key) (d : home [i] ≠ home [j,k] ∧ home [i] ≠ home [k,j]) :
      Pass m x i j k := by
    apply (decode _ _ _ _).mpr
    exact ⟨fun eq => d.1 (key [i] [j,k] eq),fun eq => d.2 (key [i] [k,j] eq)⟩
  have ok := test_of_three r ⟨good _ _ _ (by decide),good _ _ _ (by decide),good _ _ _ (by decide)⟩
  exact ⟨ok,fun y l q => (same m ok y l q).trans (identify l q).symm⟩

theorem two_exist (ok : m.Test) (x : X) (tab : Table A H) : Options m x A := by
  obtain ⟨c,l,p⟩ := (realizations (t := true) tab).2 (wired false)
  obtain ⟨e,n,q⟩ := (realizations (t := true) tab).2 (wired true)
  have shared {j : Bool} {kit : Kit} (g : Models kit true (wired j)) : CommonBit m x kit := by
    have a := (sensitive g).mpr (wired_active _ _)
    apply (Joint.exact g ok x a).1.mpr
    exact ⟨j,fun u v => by rw [g,quaternion_words,quaternion_words]⟩
  refine ⟨c,e,l,n,shared p,shared q,[2],[0,1],?_⟩
  rw [p,q]; decide +kernel

theorem forces (f : Bulk) (hf : Blind f) (d : G) (hd : Central d) (oddD : aa d = 1)
    (i : Fin 4) (l : I) (ha : Decorates f d i l A) (r : Reuse m x)
    (lc : Legal A c) (le : Legal A e) (a : CommonBit m x c) (b : CommonBit m x e)
    (diff : Separate c e) :
    m.Regular ∧ Three m x ∧ ¬ Binary m x ∧ Essential m x ∧
    EveryRepeat c ∧ EveryRepeat e ∧ SameLaw c ∧ SameLaw e ∧
    (∀ y u v, Joint.actual m y u = Joint.actual m y v ↔ Equivalent c u v ∧ Equivalent e u v) ∧
    Table A H ∧ Matches f twist ∧ Changes f d i := by
  obtain ⟨t,tab⟩ := available f hf d hd oddD i l ha
  obtain ⟨s,p⟩ := (realizations tab).1 c lc
  obtain ⟨z,q⟩ := (realizations tab).1 e le
  cases t
  · exact False.elim (zero_cannot r p q a b diff)
  · obtain ⟨ok,pair⟩ := two_projections r p q a b diff
    have c1 := (branch p (orders r p a)).mpr rfl
    have c2 := (branch q (orders r q b)).mpr rfl
    obtain ⟨_,tw,ch⟩ := (end_iff f hf d hd oddD i l).2 A ha
    exact ⟨m.regular_iff.mp ok,three_of_test ok x,no_binary ok x,(essential_iff r).mpr ok,
      (dichotomy p (orders r p a)).1.mpr c1,(dichotomy q (orders r q b)).1.mpr c2,
      c1,c2,pair,tab,tw.mp tab,ch.mp tab⟩

theorem options_iff (f : Bulk) (hf : Blind f) (d : G) (hd : Central d) (oddD : aa d = 1)
    (i : Fin 4) (l : I) (ha : Decorates f d i l A) (r : Reuse m x) :
    Options m x A ↔ m.Regular ∧ Matches f twist := by
  constructor
  · rintro ⟨c,e,lc,le,a,b,diff⟩
    obtain ⟨reg,_,_,_,_,_,_,_,_,_,tw,_⟩ := forces f hf d hd oddD i l ha r lc le a b diff
    exact ⟨reg,tw⟩
  · rintro ⟨reg,tw⟩
    exact two_exist (m.regular_iff.mpr reg) x (((end_iff f hf d hd oddD i l).2 A ha).2.1.mpr tw)

end Privilege

/- Quotient by agreement on all word pairs. If two choices exist,
the single comparison C versus AB distinguishes all possible choices.
A third is impossible. The asymmetric control admits exactly one. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace Privilege
open Joint Return Auxiliary
variable {m : Machine} {x : X} {c e : Kit} {A : Dec}

def Reading (m : Machine) (x : X) (A : Dec) (c : Kit) :=
  Legal A c ∧ CommonBit m x c
def Agree (c e : Kit) := ∀ u v, Equivalent c u v ↔ Equivalent e u v
def DirectAB (c : Kit) := Equivalent c [2] [0,1]

theorem rigid (p : SameLaw c) (q : SameLaw e) :
    Agree c e ↔ (DirectAB c ↔ DirectAB e) := by
  constructor
  · exact fun a => a _ _
  · obtain ⟨i,h⟩ := p
    obtain ⟨j,g⟩ := q
    intro k u v
    unfold DirectAB at k
    rw [h,g] at k
    have same : i = j := (by decide +kernel : ∀ i j,
      (project i (home [2]) = project i (home [0,1]) ↔
        project j (home [2]) = project j (home [0,1])) → i = j) _ _ k
    rw [h,g,same]

theorem distinguishing (f : Bulk) (hf : Blind f) (d : G) (hd : Central d) (oddD : aa d = 1)
    (i : Fin 4) (l : I) (ha : Decorates f d i l A) (r : Reuse m x)
    (u : Reading m x A c) (v : Reading m x A e) :
    Agree c e ↔ (DirectAB c ↔ DirectAB e) := by
  constructor
  · exact fun a => a _ _
  · intro h
    by_cases o : Options m x A
    · have reg := ((options_iff f hf d hd oddD i l ha r).mp o).1
      have ok := m.regular_iff.mpr reg
      obtain ⟨t,tab⟩ := available f hf d hd oddD i l ha
      have law {k : Kit} (s : Reading m x A k) : SameLaw k := by
        obtain ⟨z,p⟩ := (realizations tab).1 k s.1
        exact (Joint.exact p ok x ((shares_iff r p).mp s.2).1).1.mp s.2
      exact (rigid (law u) (law v)).mpr h
    · intro w z
      exact ⟨fun a => Classical.byContradiction fun b =>
        o ⟨c,e,u.1,v.1,u.2,v.2,w,z,a,b⟩,fun a => Classical.byContradiction fun b =>
        o ⟨e,c,v.1,u.1,v.2,u.2,w,z,a,b⟩⟩

theorem at_most_two (f : Bulk) (hf : Blind f) (d : G) (hd : Central d) (oddD : aa d = 1)
    (i : Fin 4) (l : I) (ha : Decorates f d i l A) (r : Reuse m x) {k : Kit}
    (u : Reading m x A c) (v : Reading m x A e) (w : Reading m x A k) :
    Agree c e ∨ Agree c k ∨ Agree e k := by
  rw [distinguishing f hf d hd oddD i l ha r u v,
      distinguishing f hf d hd oddD i l ha r u w,
      distinguishing f hf d hd oddD i l ha r v w]
  by_cases a : DirectAB c <;> by_cases b : DirectAB e <;> by_cases g : DirectAB k <;> simp [a,b,g]

theorem short_iff (f : Bulk) (hf : Blind f) (d : G) (hd : Central d) (oddD : aa d = 1)
    (i : Fin 4) (l : I) (ha : Decorates f d i l A) (r : Reuse m x) :
    (∃ c e, Reading m x A c ∧ Reading m x A e ∧ DirectAB c ∧ ¬ DirectAB e) ↔
      m.Regular ∧ Matches f twist := by
  rw [← options_iff f hf d hd oddD i l ha r]
  constructor
  · rintro ⟨c,e,u,v,h,k⟩
    exact ⟨c,e,u.1,v.1,u.2,v.2,[2],[0,1],h,k⟩
  · rintro ⟨c,e,a,b,h,k,w,z,p,n⟩
    have u : Reading m x A c := ⟨a,h⟩
    have v : Reading m x A e := ⟨b,k⟩
    have diff : ¬ (DirectAB c ↔ DirectAB e) := fun s =>
      n (((distinguishing f hf d hd oddD i l ha r u v).mpr s w z).mp p)
    by_cases y : DirectAB c
    · exact ⟨c,e,u,v,y,fun o => diff (iff_of_true y o)⟩
    · exact ⟨e,c,v,u,Classical.byContradiction fun o => diff (iff_of_false y o),y⟩

theorem exact_one (x : X) :
    ∃ A c, Decorates zero tt 0 0 A ∧ Reading Control.machine x A c ∧
      Lone Control.machine x ∧ LoneRepeat c ∧ Aligned Control.machine x c ∧
      ∀ e, Reading Control.machine x A e → Agree c e := by
  obtain ⟨A,c,h,l,_,one,q⟩ := independent
  obtain ⟨⟨r,_,b,j,k⟩,_⟩ := q x
  have no : ¬ Options Control.machine x A := fun o => Control.failure.2
    (((options_iff zero controls.1 tt (by unfold Central; decide) (by decide) 0 0 h r).mp o).1)
  refine ⟨A,c,h,⟨l,b⟩,j,one,k,fun e v w z => ?_⟩
  exact ⟨fun a => Classical.byContradiction fun n => no ⟨c,e,l,v.1,b,v.2,w,z,a,n⟩,
    fun a => Classical.byContradiction fun n => no ⟨e,c,v.1,l,v.2,b,w,z,a,n⟩⟩

end Privilege

namespace Privilege
open Joint Return Auxiliary

/-- Both control machines use the same start. The first admits two
inequivalent readings. The second admits just one up to agreement. -/
theorem readings_witness :
    (∃ A, Decorates twist tt 0 0 A ∧ Table A H ∧ example16.Regular ∧
      ∀ x, Reuse example16 x ∧ Options example16 x A) ∧
    (∃ A, Decorates zero tt 0 0 A ∧ Table A D ∧ ¬ Control.machine.Regular ∧
      ∀ x, Reuse Control.machine x ∧ ¬ Options Control.machine x A ∧
        ∃ c, Reading Control.machine x A c ∧ Lone Control.machine x ∧ LoneRepeat c ∧
          Aligned Control.machine x c ∧ ∀ e, Reading Control.machine x A e → Agree c e) := by
  constructor
  · obtain ⟨A,_,ha,tab,_⟩ := shared_twist_witness
    exact ⟨A,ha,tab,example16.regular_iff.mp realized,fun x =>
      ⟨reuse_test realized x,two_exist realized x tab⟩⟩
  · obtain ⟨A,c,ha,l,_,one,ctl⟩ := independent
    have tab := ((end_iff zero controls.1 tt (by unfold Central; decide)
      (by decide) 0 0).2 A ha).1.mpr ((to_zero zero).mpr (flat _))
    refine ⟨A,ha,tab,Control.failure.2,fun x => ?_⟩
    obtain ⟨⟨r,_,bit,j,k⟩,_⟩ := ctl x
    have no : ¬ Options Control.machine x A := fun o => Control.failure.2
      (((options_iff zero controls.1 tt (by unfold Central; decide) (by decide) 0 0 ha r).mp o).1)
    refine ⟨r,no,c,⟨l,bit⟩,j,one,k,fun e v w z => ?_⟩
    exact ⟨fun a => Classical.byContradiction fun n => no ⟨c,e,l,v.1,bit,v.2,w,z,a,n⟩,
      fun a => Classical.byContradiction fun n => no ⟨e,c,v.1,l,v.2,bit,w,z,a,n⟩⟩

end Privilege
end ObeliskV6.Bridges.ExchangeSelectors
