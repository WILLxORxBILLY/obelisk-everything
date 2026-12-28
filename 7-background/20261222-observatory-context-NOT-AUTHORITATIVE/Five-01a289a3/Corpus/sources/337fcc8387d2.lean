import ObeliskV6.Bridges.SharedBoundary

/-!
# Six return blocks and a field interference test

**Stated choice.** Use a tested four-slot machine and a legal, order-sensitive
kit for a common rational decoration with a blind bulk and odd central crossing.
A single extra bit reads the field before each command. The interference
experiment adds coherent preparations and a reversible linear extension
of the basis permutations with rational matrices.
-/
namespace ObeliskV6.Bridges.ExchangeSelectors
open Obelisk.Readings.ClosureMemory
open Obelisk.Readings.PortRecovery (V xor F)
open ObeliskV6.Bridges.QuaternionFourClass
open ObeliskV6.Bridges.GluingRecovery
open ObeliskV6.Bridges.CosetTransport

/- No amplitude assumption. Compare the two copies of a block w in ww.
They start at y and at the return of w from y. A successful repair of
a failed joint law must act differently on those two inputs for at
least one of six blocks, at every y. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace Auxiliary
open Joint Return
set_option maxHeartbeats 30000000
set_option maxRecDepth 10000
variable {m : Machine} {c : Kit} {t : Bool} {s : Send} {d : Update} {x : X} {b : Bool}

theorem at_append (m : Machine) (x : X) (u v : Path) :
    Joint.actual m x (u++v) = Joint.actual m (Joint.actual m x v) u := by
  induction u with
  | nil => rfl
  | cons i w ih => simp only [List.cons_append,Joint.actual,ih]

theorem feed_append (m : Machine) (d : Update) (b : Bool) (x : X) (u v : Path) :
    feed m x d b (u++v) = feed m (Joint.actual m x v) d (feed m x d b v) u := by
  induction u with
  | nil => rfl
  | cons i w ih => simp only [List.cons_append,feed,at_append,ih]

def Toggles (d : Update) := ∀ i y r, d i y r = (r ^^ d i y false)
def toggleAt (m : Machine) (d : Update) (w : Path) (y : X) := feed m y d false w

theorem toggle_word (m : Machine) (form : Toggles d) (w : Path) (y : X) (r : Bool) :
    feed m y d r w = (r ^^ toggleAt m d w y) := by
  unfold toggleAt
  induction w with
  | nil => simp [feed]
  | cons i w ih =>
    rw [feed,feed,form i _ (feed _ _ _ r _),form i _ (feed _ _ _ false _),ih,Bool.xor_assoc]

def splitAt (m : Machine) (d : Update) (y : X) (w : Path) :=
  toggleAt m d w y ^^ toggleAt m d w (Joint.actual m y w)

theorem repeat_bit (m : Machine) (form : Toggles d) (y : X) (w : Path) (r : Bool) :
    feed m y d r (twice w) = (r ^^ splitAt m d y w) := by
  rw [twice,feed_append,toggle_word m form,toggle_word m form w y,Bool.xor_assoc]; rfl

-- If none of the six squares is a rotation square, some noncentral
-- element commutes with every letter, contradicting generation.
theorem no_rotation : ∀ t x y z,
    sample.all (fun w => sq t (away t (triple x y z) w) != 2) →
    ∃ h : E, (∃ k, prod t h k ≠ prod t k h) ∧
      ∀ i, prod t h (triple x y z i) = prod t (triple x y z i) h := by decide +kernel

theorem rotation (t : Bool) (s : Send) (a : Active t s) :
    ∃ w ∈ sample, sq t (away t s w) = 2 := by
  apply Classical.byContradiction; intro no
  have h : sample.all (fun w => sq t (away t s w) != 2) := by
    apply List.all_eq_true.mpr
    exact fun w e => bne_iff_ne.mpr fun r => no ⟨w,e,r⟩
  rw [tab s] at h
  obtain ⟨r,⟨k,n⟩,e⟩ := no_rotation _ _ _ _ h
  rw [← tab s] at e
  obtain ⟨_,w,hw,rfl⟩ := (system a).right k
  apply n
  clear n hw
  induction w with
  | nil => rw [away,(unitE t r).2.1,(unitE t r).1]
  | cons i w ih => rw [away,← assoc,e,assoc,ih,← assoc]

theorem six_mixed (p : Models c t s) (a : Sensitive c) (bad : ¬ SameLaw c) :
    ∃ u ∈ sample, ∃ v ∈ sample, sq t (away t s u) ≠ sq t (away t s v) := by
  obtain ⟨w,h,e⟩ := rotation t s ((sensitive p).mp a)
  apply Classical.byContradiction; intro no
  have all : sample.all (fun v => sq t (away t s v) == 2) := by
    apply List.all_eq_true.mpr
    intro v hv
    exact beq_iff_eq.mpr (Classical.byContradiction fun d =>
      no ⟨v,hv,w,h,fun r => d (r.trans e)⟩)
  apply bad; apply (seven_iff p).mp
  rw [observed p]
  rw [tab s] at all ⊢
  exact square_screen _ _ _ _ all

theorem six_split (p : Models c t s) (a : Sensitive c) (bad : ¬ SameLaw c)
    (ok : m.Test) (res : Resolved m x c (feed m x d b)) (y : X) :
    ∃ u ∈ sample, ∃ v ∈ sample, splitAt m d y u ≠ splitAt m d y v := by
  obtain ⟨_,form,_⟩ := must_read p a bad ok d b res
  obtain ⟨u,hu,v,hv,ne⟩ := six_mixed p a bad
  obtain ⟨g,h⟩ := m.onto ok x y
  let l := spell g
  have hy : Joint.actual m x l = y := by rw [Joint.run m ok,show home l = g from reach _,h]
  have ret : Joint.actual m x (twice u ++ l) = Joint.actual m x (twice v ++ l) := by
    apply (same m ok x _ _).mpr
    simp only [twice,(Joint.append t s _ _).1,sample_return u hu,sample_return v hv]
  refine ⟨u,hu,v,hv,fun eq => ?_⟩
  have z := (p _ _).mp (res _ _ ret (by
    rw [feed_append,feed_append,hy,repeat_bit m form,repeat_bit m form,eq]))
  simp only [twice,(Joint.append t s _ _).2] at z
  exact ne ((by decide +kernel : ∀ t j k l, prod t j l = prod t k l → j = k) _ _ _ _ z)

theorem hit (p : Models c t s) (a : Sensitive c) (bad : ¬ SameLaw c)
    (ok : m.Test) (res : Resolved m x c (feed m x d b)) (y : X) :
    ∃ w ∈ sample, splitAt m d y w = true := by
  obtain ⟨u,h,v,k,ne⟩ := six_split p a bad ok res y
  rcases (by decide : ∀ i j : Bool, i ≠ j → i = true ∨ j = true) _ _ ne with e|e
  · exact ⟨u,h,e⟩
  · exact ⟨v,k,e⟩

end Auxiliary

/- For any five blocks, of any lengths, a legal zero-bulk assignment
avoids all five splits. The bit stores exactly the transport sign. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace Auxiliary
open Return Joint
set_option maxHeartbeats 30000000
set_option maxRecDepth 10000
variable {m : Machine} {c : Kit} {t : Bool} {s : Send} {d : Update} {x : X}

theorem store_sign (p : Models c t s) (a : Sensitive c) (bad : ¬ SameLaw c)
    (ok : m.Test) (x : X) :
    ∃ d, Resolved m x c (feed m x d false) ∧
      ∀ y w, splitAt m d y w = sign (sq t (away t s w)) := by
  obtain ⟨r,h⟩ := read_home ok x
  let visAt := fun y =>
    readV (Two.vis (s 0)) (Two.vis (s 1)) (Two.vis (s 2)) (spell (r y))
  let d : Update := fun i y b => b ^^ sign (s i) ^^ carry t (Two.vis (s i)) (visAt y)
  have reads (w) : feed m x d false w = sign (away t s w) := by
    induction w with
    | nil => rw [feed,away]; decide
    | cons i w ih =>
      rw [feed,ih,away,sign_law,visible_word t s w]
      simp only [d,visAt,h]
  have res : Resolved m x c (feed m x d false) :=
    (rigidity p a bad ok _).mpr ⟨fun _ => false,fun w => by simp [reads]⟩
  refine ⟨d,res,fun y w => ?_⟩
  obtain ⟨g,rfl⟩ := m.onto ok x y
  have e := reads (twice w ++ spell g)
  rw [feed_append,Joint.run m ok,reach,repeat_bit m (must_read p a bad ok d false res).2.1,
      reads,twice,(Joint.append _ _ _ _).2,(Joint.append _ _ w w).2] at e
  have key : ∀ t u v k, (sign v ^^ k) = sign (prod t (prod t u u) v) →
      k = sign (sq t u) := by decide +kernel
  exact key _ _ _ _ e

abbrev Label := Fin 8
def label (g : G) : Label := ⟨g.val%4 + 4*(g.val/8),by omega⟩
def testSquare (s : Send) (g : G) := sign (sq false (away false s (spell g)))

theorem square_word (s : Send) (w : Path) :
    sign (sq false (away false s w)) = testSquare s (home w) := by
  apply congrArg sign
  apply (by decide : ∀ i j, Two.vis i = Two.vis j → sq false i = sq false j)
  rw [visible_word,visible_word false s (spell _),reach]

-- All 21 unordered pairs of distinct nonzero labels can be the
-- support of the square sign. Only unsigned letters are needed.
def simple (j : Fin 4) : E := if j = 0 then 0 else if j = 1 then 1 else if j = 2 then 4 else 5
theorem pairs : ∀ i j : Label, i ≠ 0 → j ≠ 0 → i ≠ j →
    ∃ a b c : Fin 4, let s := triple (simple a) (simple b) (simple c)
      (∃ k l : Key, away false s [k,l] ≠ away false s [l,k]) ∧
      ∀ g, testSquare s g = true ↔ label g = i ∨ label g = j := by decide +kernel

theorem omitted (xs : List Label) (h : xs.length ≤ 5) :
    ∃ i j : Label, i ≠ 0 ∧ j ≠ 0 ∧ i ≠ j ∧ i ∉ xs ∧ j ∉ xs := by
  classical
  have miss (ys : List Label) (h : ys.length < 8) : ∃ i, i ∉ ys := by
    apply Classical.byContradiction; intro no
    have sub : List.finRange 8 ⊆ ys := fun i _ => Classical.byContradiction fun r => no ⟨i,r⟩
    have z := (by decide : (List.finRange 8).Nodup).length_le_of_subset sub
    rw [List.length_finRange] at z; omega
  obtain ⟨j,r⟩ := miss (0::xs) (by simp; omega)
  obtain ⟨i,q⟩ := miss (j::0::xs) (by simp; omega)
  simp only [List.mem_cons,not_or] at q r
  exact ⟨i,j,q.2.1,r.1,q.1,q.2.2,r.2⟩

theorem five_fail (ok : m.Test) (x : X) (ws : List Path) (len : ws.length ≤ 5) :
    ∃ A c d, Decorates zero tt 0 0 A ∧ Legal A c ∧ Sensitive c ∧ ¬ SameLaw c ∧
      Resolved m x c (feed m x d false) ∧ ∀ w ∈ ws, ∀ y, splitAt m d y w = false := by
  obtain ⟨i,j,hi,hj,n,l,r⟩ := omitted (ws.map fun w => label (home w)) (by simpa)
  obtain ⟨u,v,w,⟨k,o,ne⟩,hitOnly⟩ := pairs i j hi hj n
  let s := triple (simple u) (simple v) (simple w)
  obtain ⟨_,A,dec,flat,_⟩ := Two.independent
  obtain ⟨c,legal,p⟩ := (realizations (t := false) flat).2 s
  have a := (sensitive p).mpr (show Active false s from ⟨[k],[o],ne⟩)
  have bad : ¬ SameLaw c := fun e => Bool.false_ne_true (((Joint.exact p ok x a).2.2.2 e).1)
  obtain ⟨d,res,eq⟩ := store_sign p a bad ok x
  refine ⟨A,c,d,dec,legal,a,bad,res,fun q h y => ?_⟩
  rw [eq,square_word]
  apply Bool.eq_false_iff.mpr
  intro z
  rcases (hitOnly _).mp z with e|e
  · exact l (List.mem_map.mpr ⟨q,h,e⟩)
  · exact r (List.mem_map.mpr ⟨q,h,e⟩)

end Auxiliary

/- Additional reading. Lift the reversible basis update by its
permutation matrix, with no additional phases. Matrices use exact real
rational entries. A block is indexed by two field basis labels and
has the two boundary indices left open. -/
namespace Auxiliary.Back
open Joint Return
abbrev Block := Bool → Bool → Rat
abbrev Matrix (F : Type) := F → F → Rat
abbrev JointState (F : Type) := F → F → Block
def trace (D : Block) := D false false + D true true
def contrast (D : Block) := D false true + D true false
def sameBlock (D E : Block) := trace D = trace E ∧ contrast D = contrast E
def basis (b : Bool) : Block := fun i j => if i = b ∧ j = b then 1 else 0
def even : Block := fun _ _ => 1/2
def odd : Block := fun i j => if i = j then 1/2 else -1/2
def shift (l r : Bool) (D : Block) : Block := fun i j => D (i ^^ l) (j ^^ r)
def scale (r : Rat) (D : Block) : Block := fun i j => r * D i j
def add (D E : Block) : Block := fun i j => D i j + E i j
def transpose (D : Block) : Block := fun i j => D j i

theorem tr_shift (D : Block) (l r : Bool) :
    trace (shift l r D) = if l = r then trace D else contrast D := by
  cases l <;> cases r <;> simp [trace,shift,contrast,Rat.add_comm]

theorem co_shift (D : Block) (l r : Bool) :
    contrast (shift l r D) = if l = r then contrast D else trace D := by
  cases l <;> cases r <;> simp [trace,shift,contrast,Rat.add_comm]

theorem scaled (r : Rat) (D : Block) :
    trace (scale r D) = r * trace D ∧ contrast (scale r D) = r * contrast D := by
  simp [trace,scale,contrast,Rat.mul_add]

variable {F : Type} {m : Machine} {d : Update}
def product (Y : Matrix F) (D : Block) : JointState F := fun i j => scale (Y i j) D
def reduce (ρ : JointState F) : Matrix F := fun i j => trace (ρ i j)
-- At output labels corresponding to input labels i,j, the block has
-- undergone one boundary permutation on each of its two indices.
def controlled (f : F → Bool) (ρ : JointState F) : JointState F :=
  fun i j => shift (f i) (f j) (ρ i j)

theorem reduced (Y : Matrix F) (D : Block) (f : F → Bool) (i j : F) :
    reduce (controlled f (product Y D)) i j =
      Y i j * (if f i = f j then trace D else contrast D) := by
  simp only [reduce,controlled,product,tr_shift,(scaled _ _).1,(scaled _ _).2]
  split <;> rfl

theorem injective_word (m : Machine) (w : Path) (y z : X)
    (h : Joint.actual m y w = Joint.actual m z w) : y = z := by
  induction w with
  | nil => exact h
  | cons i w ih =>
    rw [Joint.actual,Joint.actual] at h
    apply ih
    split at h
    · exact m.p.2.1 _ _ h
    · split at h
      · exact m.q.2.1 _ _ h
      · exact m.r.2.1 _ _ h

theorem inverse_word (ok : m.Test) (w : Path) (y : X) :
    Joint.actual m (Joint.actual m y w) (w ++ w ++ w) = y := by
  rw [← at_append]
  apply (same m ok y _ []).mpr
  simp only [(Joint.append false (wired false) _ _).1]
  exact (unitG (home w)).2.2.1

def undo (m : Machine) (w : Path) (y : X) := Joint.actual m y (w ++ w ++ w)
def pull (m : Machine) (d : Update) (w : Path) (ρ : JointState X) : JointState X :=
  fun i j r s => ρ (undo m w i) (undo m w j)
    (feed m (undo m w i) d r w) (feed m (undo m w j) d s w)

theorem pull_block (ok : m.Test) (form : Toggles d) (w : Path) (ρ : JointState X)
    (y z : X) :
    pull m d w ρ (Joint.actual m y w) (Joint.actual m z w) =
      controlled (toggleAt m d w) ρ y z := by
  funext i j
  simp only [pull,undo,inverse_word ok,toggle_word m form,controlled,shift]

theorem distinct (m : Machine) (d : Update) (y : X) (w : Path)
    (e : splitAt m d y w = true) : y ≠ Joint.actual m y w := by
  intro h; unfold splitAt at e; rw [← h] at e; simp at e

-- A balanced superposition on two distinct field labels.
noncomputable def arms (y z : F) : Matrix F := by
  classical
  exact fun i j => if (i = y ∨ i = z) ∧ (j = y ∨ j = z) then 1/2 else 0
def plus (Y : Matrix F) (i j : F) := (Y i i + Y i j + Y j i + Y j j)/2
noncomputable def test (m : Machine) (d : Update) (y : X) (w : Path) (D : Block) :=
  let z := Joint.actual m y w
  plus (reduce (pull m d w (product (arms y z) D))) (Joint.actual m y w) (Joint.actual m z w)

theorem fringe (ok : m.Test) (form : Toggles d) (y : X) (w : Path)
    (e : splitAt m d y w = true) (D : Block) :
    test m d y w D = (trace D + contrast D)/2 := by
  have n : toggleAt m d w y ≠ toggleAt m d w (Joint.actual m y w) := by
    intro h; unfold splitAt at e; rw [h] at e; simp at e
  simp only [test,plus,reduce,pull_block ok form]
  simp only [controlled,tr_shift,product,(scaled _ _).1,(scaled _ _).2]
  simp [arms,n,Ne.symm n]
  grind
end Auxiliary.Back

/- Which part of the boundary record can act back? Include arbitrary
additive operations on the fields (also unnormalised outcome branches),
reference labels, and adaptive control from the whole reduced matrix.
A local boundary operation is an explicit extra capability. -/
namespace Auxiliary.Back
open Joint Return

-- Algebraic hypotheses satisfied by real rational channels. We only
-- use linearity, transpose compatibility and trace preservation.
structure Local where
  op : Block → Block
  linear : ∀ D E, op (add D E) = add (op D) (op E)
  scalar : ∀ r D, op (scale r D) = scale r (op D)
  trans : ∀ D, op (transpose D) = transpose (op D)
  norm : ∀ D, trace (op D) = trace D

def idle : Local where
  op := id
  linear := by intros; rfl
  scalar := by intros; rfl
  trans := by intros; rfl
  norm := by intros; rfl

def ReadsValue (L : Local) := contrast (L.op (basis false)) ≠ contrast (L.op (basis true))

theorem preserve (L : Local) (quiet : ¬ ReadsValue L) (D E : Block)
    (h : sameBlock D E) : sameBlock (L.op D) (L.op E) := by
  have eq := Classical.byContradiction (p := contrast (L.op (basis false)) =
    contrast (L.op (basis true))) quiet
  let r := 2 * (E false false - D false false)
  have balance : add (add D (transpose D)) (scale r (basis false)) =
      add (add E (transpose E)) (scale r (basis true)) := by
    obtain ⟨a,b⟩ := h
    unfold trace at a
    unfold contrast at b
    funext i j
    cases i <;> cases j <;> simp [r,add,scale,basis,transpose] <;> grind
  have sum (A B : Block) : contrast (add A B) = contrast A + contrast B := by
    unfold contrast add; grind
  have sym (A : Block) : contrast (transpose A) = contrast A := Rat.add_comm _ _
  have z := congrArg contrast (congrArg L.op balance)
  simp only [L.linear,L.trans,L.scalar,sum,sym,(scaled _ _).2,eq] at z
  exact ⟨by rw [L.norm,L.norm,h.1],by grind⟩

variable {F : Type}
def agree (ρ σ : JointState F) := ∀ i j, sameBlock (ρ i j) (σ i j)
def cross (ρ : JointState F) : Matrix F := fun i j => contrast (ρ i j)

theorem agree_iff (ρ σ : JointState F) :
    agree ρ σ ↔ reduce ρ = reduce σ ∧ cross ρ = cross σ := by
  constructor
  · intro h
    exact ⟨funext fun i => funext fun j => (h i j).1,funext fun i => funext fun j => (h i j).2⟩
  · rintro ⟨a,b⟩ i j
    exact ⟨congrFun (congrFun a i) j,congrFun (congrFun b i) j⟩

structure FieldMap (F : Type) where
  op : Matrix F → Matrix F
  additive : ∀ D E, op (fun i j => D i j + E i j) = fun i j => op D i j + op E i j
def act (T : FieldMap F) (ρ : JointState F) : JointState F :=
  fun i j r s => T.op (fun x y => ρ x y r s) i j

theorem act_agree (T : FieldMap F) (ρ σ : JointState F) (h : agree ρ σ) :
    agree (act T ρ) (act T σ) := by
  have a (r : JointState F) : reduce (act T r) = T.op (reduce r) ∧
      cross (act T r) = T.op (cross r) := by
    unfold reduce trace cross contrast act
    rw [T.additive,T.additive]
    exact ⟨rfl,rfl⟩
  rw [agree_iff,(a ρ).1,(a σ).1,(a ρ).2,(a σ).2]
  rw [agree_iff] at h
  rw [h.1,h.2]; exact ⟨rfl,rfl⟩

inductive Step (F : Type) where
  | field (T : FieldMap F)
  | interact (f : F → Bool)
  | boundary

def advance (L : Local) (ρ : JointState F) : Step F → JointState F
  | .field T => act T ρ
  | .interact f => controlled f ρ
  | .boundary => fun i j => L.op (ρ i j)

theorem keep (L : Local) (q : ¬ ReadsValue L) (ρ σ : JointState F) (h : agree ρ σ)
    (a : Step F) : agree (advance L ρ a) (advance L σ a) := by
  cases a with
  | field T => exact act_agree T ρ σ h
  | interact f =>
    intro i j
    simp only [advance,controlled,sameBlock,tr_shift,co_shift,(h i j).1,(h i j).2,and_self]
  | boundary => exact fun i j => preserve L q _ _ (h i j)

abbrev Plan (F : Type) := List (Matrix F → Step F)
def observeAll (L : Local) (ρ : JointState F) : Plan F → List (Matrix F)
  | [] => [reduce ρ]
  | f::fs => reduce ρ :: observeAll L (advance L ρ (f (reduce ρ))) fs

theorem all_plans (L : Local) (q : ¬ ReadsValue L) (ρ σ : JointState F) (h : agree ρ σ)
    (plan : Plan F) : observeAll L ρ plan = observeAll L σ plan := by
  have e := ((agree_iff _ _).mp h).1
  induction plan generalizing ρ σ with
  | nil => simp [observeAll,e]
  | cons f fs ih =>
    simp only [observeAll,e]
    have k := keep L q ρ σ h (f (reduce σ))
    exact congrArg _ (ih _ _ k ((agree_iff _ _).mp k).1)

theorem product_agree (Y : Matrix F) (D E : Block) (h : sameBlock D E) :
    agree (product Y D) (product Y E) := by
  intro i j
  simp only [product,sameBlock,(scaled _ _).1,(scaled _ _).2,h.1,h.2,and_self]

theorem hidden (L : Local) (q : ¬ ReadsValue L) (Y : Matrix F) (plan : Plan F) :
    observeAll L (product Y (basis false)) plan = observeAll L (product Y (basis true)) plan :=
  all_plans _ q _ _ (product_agree Y _ _ (by unfold sameBlock; decide +kernel)) plan

theorem idle_hidden (Y : Matrix F) (plan : Plan F) :
    observeAll idle (product Y (basis false)) plan = observeAll idle (product Y (basis true)) plan :=
  hidden idle (by unfold ReadsValue; decide +kernel) Y plan
end Auxiliary.Back

/- With a local change of basis, the same words that write the
record also read its value. No new coupling to the fields is used. -/
namespace Auxiliary.Back
open Joint Return
variable {m : Machine} {c : Kit} {t : Bool} {s : Send} {d : Update} {x : X} {b : Bool}

-- A field relabelling after the controlled flip gives the actual
-- permutation of the pair of records. Thus these plans include all
-- the original commands, including their action on field coherences.
def relabel (m : Machine) (w : Path) : FieldMap X where
  op Y i j := Y (undo m w i) (undo m w j)
  additive _ _ := rfl

theorem command (m : Machine) (form : Toggles d) (w : Path) (ρ : JointState X) :
    pull m d w ρ = act (relabel m w) (controlled (toggleAt m d w) ρ) := by
  funext i j r k
  simp only [pull,toggle_word m form,act,relabel,controlled,shift]

-- H D Hᵀ, with H the normalized two-point Fourier transform.
-- The density map is rational even though the amplitude scale is not.
def fourier (D : Block) : Block := fun i j =>
  (D false false + (if j then -D false true else D false true) +
    (if i then -D true false else D true false) +
    (if i = j then D true true else -D true true)) / 2

def mix : Local where
  op := fourier
  linear D E := by
    funext i j; cases i <;> cases j <;> simp [fourier,add] <;> grind
  scalar r D := by
    funext i j; cases i <;> cases j <;> simp [fourier,scale] <;> grind
  trans D := by
    funext i j; cases i <;> cases j <;> simp [fourier,transpose] <;> grind
  norm D := by simp [trace,fourier]; grind

theorem mix_twice (D : Block) : mix.op (mix.op D) = D := by
  funext i j; cases i <;> cases j <;> simp [mix,fourier] <;> grind

theorem mix_basis : mix.op (basis false) = even ∧ mix.op (basis true) = odd := by
  constructor <;> funext i j <;> cases i <;> cases j <;> decide +kernel

theorem forced_response (p : Models c t s) (a : Sensitive c) (bad : ¬ SameLaw c)
    (ok : m.Test) (res : Resolved m x c (feed m x d b)) (y : X) :
    ∃ w ∈ sample, y ≠ Joint.actual m y w ∧
      test m d y w even = 1 ∧ test m d y w odd = 0 ∧
      (∀ r, test m d y w (basis r) = 1/2) ∧
      (∀ r, test m d y w (mix.op (basis r)) = if r then 0 else 1) := by
  obtain ⟨w,h,e⟩ := hit p a bad ok res y
  have f := fringe ok (must_read p a bad ok d b res).2.1 y w e
  refine ⟨w,h,distinct _ _ _ _ e,?_⟩
  simp only [f]
  decide +kernel

-- One use of a local operation followed by a single tested block,
-- versus arbitrarily many uses in a field-controlled protocol.
def VisibleValue (L : Local) := ∃ (Y : Matrix X) (plan : Plan X),
  observeAll L (product Y (basis false)) plan ≠ observeAll L (product Y (basis true)) plan

theorem local_iff (p : Models c t s) (a : Sensitive c) (bad : ¬ SameLaw c)
    (ok : m.Test) (res : Resolved m x c (feed m x d b)) (y : X) (L : Local) :
    (VisibleValue L ↔ ReadsValue L) ∧
    (ReadsValue L ↔ ∃ w ∈ sample, y ≠ Joint.actual m y w ∧
      test m d y w (L.op (basis false)) ≠ test m d y w (L.op (basis true))) := by
  have form := (must_read p a bad ok d b res).2.1
  have one (h : ReadsValue L) : ∃ w ∈ sample, y ≠ Joint.actual m y w ∧
      test m d y w (L.op (basis false)) ≠ test m d y w (L.op (basis true)) := by
    obtain ⟨w,k,e⟩ := hit p a bad ok res y
    refine ⟨w,k,distinct _ _ _ _ e,?_⟩
    rw [fringe ok form y w e,fringe ok form y w e,L.norm,L.norm,
      show trace (basis false) = trace (basis true) by decide +kernel]
    unfold ReadsValue at h; grind
  have signal (w : Path)
      (ne : test m d y w (L.op (basis false)) ≠ test m d y w (L.op (basis true))) :
      VisibleValue L := by
    let Y := arms y (Joint.actual m y w)
    let plan : Plan X := [fun _ => .boundary,fun _ => .interact (toggleAt m d w),
      fun _ => .field (relabel m w)]
    have prep (r) : advance L (product Y (basis r)) .boundary = product Y (L.op (basis r)) := by
      funext i j; exact L.scalar _ _
    refine ⟨Y,plan,fun e => ne ?_⟩
    simp only [plan,observeAll,prep,List.cons.injEq] at e
    simp only [test,command _ form]
    exact congrArg (fun M => plus M (Joint.actual m y w)
      (Joint.actual m (Joint.actual m y w) w)) e.2.2.2.1
  have need : VisibleValue L → ReadsValue L := by
    rintro ⟨Y,plan,n⟩
    exact Classical.byContradiction fun q => n (hidden L q Y plan)
  exact ⟨⟨need,fun h => by obtain ⟨w,_,_,n⟩ := one h; exact signal w n⟩,
    one,fun ⟨w,_,_,n⟩ => need (signal w n)⟩

end Auxiliary.Back

/- Loss of a field distinction from a fixed blank bit. The lost
coherence cannot be restored by choosing phases on the basis lift.
The entrywise argument permits arbitrary weights, including a separate
weight for every joint matrix entry. -/
namespace Auxiliary.Back
open Joint Return
variable {m : Machine} {c : Kit} {t : Bool} {s : Send} {d : Update} {x : X} {b : Bool}

-- Two opposite relative signs on the same arms.
def pairState (y z : X) (minus : Bool) : Matrix X := fun i j =>
  if (i = y ∨ i = z) ∧ (j = y ∨ j = z) then
    if minus && i != j then -1/2 else 1/2
  else 0

theorem orthogonal_test (y z : X) (ne : y ≠ z) :
    plus (pairState y z false) y z = 1 ∧ plus (pairState y z true) y z = 0 := by
  simp [plus,pairState,ne,Ne.symm ne]; decide +kernel

-- A multiplier on each matrix entry, applied after the permutation.
-- Linear combination of real and imaginary parts can equivalently
-- be treated component by component for real input matrices.
def weighted (m : Machine) (d : Update) (w : Path) (r : Bool) (K : JointState X) (Y : Matrix X) :=
  let ρ := pull m d w (product Y (basis r))
  reduce (fun i j a b => K i j a b * ρ i j a b)

theorem diagonal_loss (m : Machine) (form : Toggles d) (y : X) (w : Path)
    (hitW : splitAt m d y w = true) (r : Bool) (i j : X) (a : Bool) :
    pull m d w (product (pairState y (Joint.actual m y w) false) (basis r)) i j a a =
    pull m d w (product (pairState y (Joint.actual m y w) true) (basis r)) i j a a := by
  have ne : toggleAt m d w y ≠ toggleAt m d w (Joint.actual m y w) := by
    intro h; unfold splitAt at hitW; rw [h] at hitW; simp at hitW
  have aux (u v : X) :
      pairState y (Joint.actual m y w) false u v *
        basis r (a ^^ toggleAt m d w u) (a ^^ toggleAt m d w v) =
      pairState y (Joint.actual m y w) true u v *
        basis r (a ^^ toggleAt m d w u) (a ^^ toggleAt m d w v) := by
    by_cases eq : u = v
    · subst v; simp [pairState]
    by_cases onArms : (u = y ∨ u = Joint.actual m y w) ∧ (v = y ∨ v = Joint.actual m y w)
    · have diff : toggleAt m d w u ≠ toggleAt m d w v := by grind
      have n : ¬ ((a ^^ toggleAt m d w u) = r ∧ (a ^^ toggleAt m d w v) = r) :=
        (by decide : ∀ a k l r : Bool, k ≠ l → ¬ ((a ^^ k) = r ∧ (a ^^ l) = r)) _ _ _ _ diff
      simp only [basis,ite_eq_right n,Rat.mul_zero]
    · simp [pairState,onArms]
  simp only [pull,toggle_word m form,product,scale]
  exact aux _ _

theorem loss (p : Models c t s) (a : Sensitive c) (bad : ¬ SameLaw c)
    (ok : m.Test) (res : Resolved m x c (feed m x d b)) (y : X) :
    ∃ w ∈ sample, let z := Joint.actual m y w
      plus (pairState y z false) y z = 1 ∧ plus (pairState y z true) y z = 0 ∧
      ∀ r K, weighted m d w r K (pairState y z false) =
        weighted m d w r K (pairState y z true) := by
  obtain ⟨w,h,e⟩ := hit p a bad ok res y
  have o := orthogonal_test _ _ (distinct _ _ _ _ e)
  refine ⟨w,h,o.1,o.2,fun r K => ?_⟩
  funext i j
  simp only [weighted,reduce,trace,diagonal_loss m (must_read p a bad ok d b res).2.1 y w e]

-- For the unphased model the pair test loses its distinction exactly
-- when the stored values on the two paths differ.
def channel (m : Machine) (d : Update) (w : Path) (r : Bool) (Y : Matrix X) :=
  reduce (pull m d w (product Y (basis r)))

theorem retain (ok : m.Test) (form : Toggles d) (y : X) (w : Path) (r : Bool)
    (e : splitAt m d y w = false) :
    let z := Joint.actual m y w
    y ≠ z → channel m d w r (pairState y z false) ≠ channel m d w r (pairState y z true) := by
  intro z ne eq
  have same : toggleAt m d w y = toggleAt m d w z :=
    (by decide : ∀ i j : Bool, (i ^^ j) = false → i = j) _ _ e
  have k := congrFun (congrFun eq (Joint.actual m y w)) (Joint.actual m z w)
  simp only [channel,reduce,pull_block ok form,controlled,tr_shift,same,ite_true,product,
    (scaled _ _).1,show trace (basis r) = 1 by cases r <;> decide +kernel] at k
  simp [pairState,ne] at k
  grind

theorem sample_distinct (m : Machine) (ok : m.Test) (y : X) (w : Path) (h : w ∈ sample) :
    y ≠ Joint.actual m y w := by
  intro e
  have zero := (same m ok y [] w).mp e
  have k := sample_return w h
  rw [← zero,home] at k
  exact (by decide : ObeliskV6.Bridges.QuaternionFourClass.gmul 0 0 ≠ z) k

def Keeps (m : Machine) (d : Update) (y : X) (ws : List Path) :=
  ∀ w ∈ ws, let z := Joint.actual m y w
    y ≠ z → channel m d w false (pairState y z false) ≠
      channel m d w false (pairState y z true)

theorem criterion (p : Models c t s) (a : Sensitive c) (ok : m.Test) (x y : X) :
    (∃ d, Resolved m x c (feed m x d false) ∧ Keeps m d y sample) ↔ SameLaw c := by
  constructor
  · rintro ⟨d,res,k⟩
    apply Classical.byContradiction; intro bad
    obtain ⟨w,h,e⟩ := hit p a bad ok res y
    apply k w h (sample_distinct _ ok _ _ h)
    funext i j
    simp only [channel,reduce,trace,diagonal_loss m (must_read p a bad ok d false res).2.1 y w e]
  · intro law
    let d : Update := fun _ _ r => r
    have form : Toggles d := by intro i j r; simp [d]
    have blank (w : Path) (z : X) : toggleAt m d w z = false := by
      unfold toggleAt
      induction w with
      | nil => rfl
      | cons i w ih => exact ih
    refine ⟨d,fun u v h _ => (sufficient_iff p a ok x).mpr law u v h,fun w _ => ?_⟩
    exact retain ok form _ _ _ (by simp [splitAt,blank])

end Auxiliary.Back

/- Tie field coherence, the exact size of the probe menu and the
stored-value control back to legal rank-one transports. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace Auxiliary.Back
open Joint Return
variable {m : Machine} {c : Kit} {A : Dec}

def Passes (m : Machine) (x y : X) (c : Kit) (ws : List Path) :=
  ∃ d, Resolved m x c (feed m x d false) ∧ Keeps m d y ws

theorem classification (f : Bulk) (hf : Blind f) (d : G) (hd : Central d) (oddD : aa d = 1)
    (i : Fin 4) (l : I) (ha : Decorates f d i l A) (ok : m.Test) (x y : X)
    (legal : Legal A c) (a : Sensitive c) :
    (Passes m x y c sample ↔ SameLaw c) ∧
    (Passes m x y c sample ↔ Effect m x c) ∧
    (Passes m x y c sample → Least m x c 16 ∧ Table A H ∧ Matches f twist ∧ Changes f d i) ∧
    (¬ Passes m x y c sample → Least m x c 32) := by
  obtain ⟨t,table⟩ := available f hf d hd oddD i l ha
  obtain ⟨s,p⟩ := (realizations table).1 c legal
  obtain ⟨_,e,h,j,k,_⟩ := selection f hf d hd oddD i l ha ok x legal a
  have r : Passes m x y c sample ↔ SameLaw c := criterion p a ok x y
  exact ⟨r,r.trans (e.trans h).symm,fun u => j (h.mpr (r.mp u)),
    fun n => (k (fun u => n (r.mpr (h.mp u)))).1⟩

theorem exists_iff (f : Bulk) (hf : Blind f) (d : G) (hd : Central d) (oddD : aa d = 1)
    (i : Fin 4) (l : I) (ha : Decorates f d i l A) (ok : m.Test) (x y : X) :
    (∃ kit, Legal A kit ∧ Sensitive kit ∧ Passes m x y kit sample) ↔ Matches f twist := by
  constructor
  · rintro ⟨kit,h,a,k⟩
    exact ((classification f hf d hd oddD i l ha ok x y h a).2.2.1 k).2.2.1
  · intro e
    obtain ⟨kit,h,k⟩ := (possible_effect f hf d hd oddD i l ha ok x).mpr e
    have a : Sensitive kit := by
      obtain ⟨u,v,q⟩ := k
      refine ⟨u,v,fun r => ?_⟩
      obtain ⟨_,_,n⟩ := q (u++v) r
      exact n rfl
    exact ⟨kit,h,a,(classification f hf d hd oddD i l ha ok x y h a).2.1.mpr k⟩

-- Every proposed shorter list fails, including lists using longer words.
theorem minimum (ok : m.Test) (x : X) (ws : List Path) (len : ws.length < sample.length) :
    ∃ A c, Decorates zero tt 0 0 A ∧ Legal A c ∧ Sensitive c ∧ ¬ SameLaw c ∧
      ∀ y, Passes m x y c ws := by
  obtain ⟨A,c,d,h,l,a,bad,res,e⟩ := five_fail ok x ws (by
    rw [show sample.length = 6 by decide] at len; omega)
  obtain ⟨t,table⟩ := available zero controls.1 tt (by unfold Central; decide) (by decide) 0 0 h
  obtain ⟨s,p⟩ := (realizations table).1 c l
  have form := (must_read p a bad ok d false res).2.1
  exact ⟨A,c,h,l,a,bad,fun y => ⟨d,res,fun w k => retain ok form y w false (e w k y)⟩⟩

-- Both histories end at x. Prepare the same field probe after either
-- history. One local basis change on the boundary gives perfect
-- discrimination. With no change, every field-only plan is blind.
theorem zero_feedback (ok : m.Test) :
    ∃ A c, Decorates zero tt 0 0 A ∧ Table A D ∧ Legal A c ∧ Sensitive c ∧ ¬ SameLaw c ∧
      ∀ x, let recorded := fun w => basis (feed m x countStep false w)
        Least m x c 32 ∧ Resolved m x c (feed m x countStep false) ∧
        Joint.actual m x [0,0,1,1] = Joint.actual m x [] ∧ ¬ Equivalent c [0,0,1,1] [] ∧
        (∀ (Y : Matrix X) (plan : Plan X),
          observeAll idle (product Y (recorded [])) plan =
          observeAll idle (product Y (recorded [0,0,1,1])) plan) ∧
        (∃ w ∈ sample, x ≠ Joint.actual m x w ∧
          test m countStep x w (mix.op (recorded [])) = 1 ∧
          test m countStep x w (mix.op (recorded [0,0,1,1])) = 0) := by
  obtain ⟨A,c,h,flat,l,a,p,bad,r⟩ := flat_control ok
  refine ⟨A,c,h,flat,l,a,bad,fun x => ?_⟩
  obtain ⟨sz,_,res,eq,e,n⟩ := r x
  obtain ⟨w,k,ne,_,_,_,read⟩ := forced_response p a bad ok res x
  simp only [e]
  exact ⟨sz,res,eq,n,idle_hidden, w,k,ne,read false,read true⟩

end Auxiliary.Back

/- Remove the single-bit budget. A separate reversible four-state
device can retain the missing information without any coupling to the
fields. Three states do not suffice for this independence. -/
namespace Auxiliary.Back
open Joint Return
variable {m : Machine} {c : Kit} {t : Bool} {s : Send} {x : X}

abbrev Pair := Bool × Bool
def total (D : Pair → Pair → Rat) :=
  D (false,false) (false,false) + D (false,true) (false,true) +
  D (true,false) (true,false) + D (true,true) (true,true)
def fourth (d : Rule Pair) (w : Path) (q : Pair) :=
  scan d w (scan d w (scan d w (scan d w q)))

theorem four_cycle (t : Bool) (s : Send) (w : Path) (q : Pair) :
    fourth (pairRule t s) w q = q := by
  have shape (u : Path) : ∃ a : Bool, ∃ f : Bool → Bool, ∀ x : Pair,
      scan (pairRule t s) u x = (x.1 ^^ a,x.2 ^^ f x.1) := by
    induction u with
    | nil => exact ⟨false,fun _ => false,fun x => by simp [scan]⟩
    | cons i u ih =>
      obtain ⟨a,f,h⟩ := ih
      exact ⟨a ^^ parity (code t s) (mark i),fun r => f r ^^ toggle t s i (r ^^ a),
        fun x => by simp only [scan,h,pairRule,Bool.xor_assoc]⟩
  obtain ⟨a,f,h⟩ := shape w
  simp only [fourth,h]
  rcases q with ⟨q,r⟩
  cases a <;> cases q <;> cases r <;> cases h₀ : f false <;> cases h₁ : f true <;>
    simp [h₀,h₁]

-- Trace out the auxiliary after a product input. Output coordinates
-- are pulled back along the field permutation.
def independentOutput (d : Rule Pair) (w : Path) (Y : Matrix X) (D : Matrix Pair) : Matrix X :=
  fun i j => total (fun q r => Y i j * D (scan d (w ++ w ++ w) q) (scan d (w ++ w ++ w) r))

theorem preserved (t : Bool) (s : Send) (w : Path) (Y : Matrix X) (D : Matrix Pair)
    (norm : total D = 1) : independentOutput (pairRule t s) w Y D = Y := by
  have step (i : Key) (K : Matrix Pair) :
      total (fun q r => K (pairRule t s i q) (pairRule t s i r)) = total K := by
    unfold total pairRule
    cases ha : parity (code t s) (mark i) <;> cases hb : toggle t s i false <;>
      cases hc : toggle t s i true <;> simp [hb,hc] <;> grind
  have anyWord (v : Path) (K : Matrix Pair) :
      total (fun q r => K (scan (pairRule t s) v q) (scan (pairRule t s) v r)) = total K := by
    induction v generalizing K with
    | nil => rfl
    | cons i v ih =>
      exact (ih (fun q r => K (pairRule t s i q) (pairRule t s i r))).trans (step i K)
  funext i j
  have h := anyWord (w ++ w ++ w) (fun q r => Y i j * D q r)
  refine h.trans ?_
  unfold total at norm ⊢
  rw [← Rat.mul_add,← Rat.mul_add,← Rat.mul_add,norm,Rat.mul_one]

theorem cost (p : Models c t s) (a : Sensitive c) (bad : ¬ SameLaw c)
    (ok : m.Test) (x : X) :
    (∀ (Y : Type) (enc : Y → R), (∀ i j, enc i = enc j → i = j) →
      ∀ (d : Rule Y) y, ¬ Resolved m x c (fun w => scan d w y)) ∧
    ∃ d : Rule Pair, Resolved m x c (fun w => scan d w (false,false)) ∧
      (∀ w q, fourth d w q = q) ∧
      ∀ w Y D, total D = 1 → independentOutput d w Y D = Y := by
  obtain ⟨u,v,e,n,h⟩ := collision p a bad ok x
  exact ⟨fun Y enc inj d y res => n (res u v e (h Y enc inj d y)),
    pairRule t s,four_states p ok x,four_cycle t s,preserved t s⟩
end Auxiliary.Back

namespace Auxiliary.Back
open Joint Return

def repeatsKept (t : Bool) (s : Send) :=
  ([0,1,2] : List Key).filter (fun i => sq t (s i) == 2)

/-- For the two aligned wirings, count the single-letter squares.
The interference criterion itself must still test six blocks. -/
theorem repeat_comparison :
    (∃ A c, Decorates zero tt 0 0 A ∧ Table A D ∧ Legal A c ∧ Sensitive c ∧
      Models c false (wired false) ∧ (repeatsKept false (wired false)).length = 1 ∧
      Least example16 (0,0) c 32 ∧ ∀ y, ¬ Passes example16 (0,0) y c sample) ∧
    (∃ A c, Decorates twist tt 0 0 A ∧ Table A H ∧ Legal A c ∧ Sensitive c ∧
      Models c true (wired false) ∧ (repeatsKept true (wired false)).length = 3 ∧
      Least example16 (0,0) c 16 ∧ ∀ y, Passes example16 (0,0) y c sample) := by
  constructor
  · obtain ⟨A,c,d,t,l,s,m,k,n,_,lo⟩ := survives realized (0,0)
    exact ⟨A,c,d,t,l,s,m,by decide,⟨k,lo⟩,
      fun y h => n ((criterion m s realized (0,0) y).mp h)⟩
  · obtain ⟨A,c,d,t,l,s,m,_,law,_,_⟩ := shared_twist_witness
    have pass := fun y => (criterion m s realized (0,0) y).mpr law
    have low := (classification twist controls.2.1 tt (by unfold Central; decide)
      (by decide) 0 0 d realized (0,0) (0,0) l s).2.2.1 (pass (0,0))
    exact ⟨A,c,d,t,l,s,m,by decide,low.1,pass⟩

/-- On the concrete return machine a single trivial-bulk kit passes the
first five comparisons and fails the full test at every preparation. -/
theorem five_block_witness :
    ∃ A c, Decorates zero tt 0 0 A ∧ Legal A c ∧ Sensitive c ∧ ¬ SameLaw c ∧
      Least example16 (0,0) c 32 ∧
      ∀ y, Passes example16 (0,0) y c (sample.take 5) ∧
        ¬ Passes example16 (0,0) y c sample := by
  obtain ⟨A,c,dec,l,s,bad,five⟩ := Auxiliary.Back.minimum realized (0,0) (sample.take 5) (by decide)
  have cls (y : X) := classification zero controls.1 tt (by unfold Central; decide)
    (by decide) 0 0 dec realized (0,0) y l s
  have no (y : X) : ¬ Passes example16 (0,0) y c sample := fun p => bad ((cls y).1.mp p)
  exact ⟨A,c,dec,l,s,bad,(cls (0,0)).2.2.2 (no (0,0)),fun y => ⟨five y,no y⟩⟩

end Auxiliary.Back
end ObeliskV6.Bridges.ExchangeSelectors
