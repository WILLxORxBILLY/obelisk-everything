import Vacancy

namespace Paired
open Vacancy FirstVisit Relational BoundaryFoundation
open CommonOnly (idx I)
open ObeliskV6.Bridges.QuaternionClass (Q)
set_option autoImplicit false
set_option maxHeartbeats 4200000
set_option maxRecDepth 18000
abbrev L := Fin 4
def flip (a u : L) : L := ⟨(a.val ^^^ u.val)%4,Nat.mod_lt _ (by decide)⟩
def walk (u : L) (b : Bool) := flip (if b then 2 else 1) u
def point (w : W) : L := w.foldl walk 0
def incoming (b : Bool) : L := if b then 1 else 3
def Matching (p : L → L) := ∀ i, p i≠i ∧ p (p i)=i

theorem step (w : W) (b : Bool) : point (w++[b])=walk (point w) b := by
  simp only [point,List.foldl_append,List.foldl_cons,List.foldl_nil]

theorem pure : (∀ b, Matching (fun i => walk i b)) ∧
    (∀ i, walk i false≠walk i true) ∧
    (∀ i, walk (walk i false) true=walk (walk i true) false) := by
  unfold Matching
  decide +kernel

def view (q : Q) : L := ⟨q.val%4,Nat.mod_lt _ (by decide)⟩
theorem bridge (w : W) : point w=view (C w) := by
  have t : ∀ q : Q, ∀ b : Bool, walk (view q) b=view (Receiver.shift q b) := by decide +kernel
  induction w using List.reverseRecOn with
  | nil => rfl
  | append_singleton w b ih =>
    rw [step,ih,t]
    unfold C
    rw [BoundaryFoundation.join,Receiver.multiplication]
    simp only [BoundaryFoundation.code,(ObeliskV6.Bridges.QuaternionClass.one_mul _).2]

def loc (i : I) := point (Vacancy.rep i)
theorem position (w : W) : point w=loc (idx w) := by
  rw [loc,bridge,bridge,productRep w]

def table (a b c d : L) (i : L) : L := match i.val with
  | 0 => a | 1 => b | 2 => c | _ => d
theorem flips (p : L → L) (h : Matching p) : p 0 ≠ 0 ∧ p=flip (p 0) := by
  have q : ∀ a b c d : L, Matching (table a b c d) →
      ∀ i, table a b c d i=flip a i := by unfold Matching; decide +kernel
  have v : table (p 0) (p 1) (p 2) (p 3)=p := by
    funext i
    rcases (by decide : ∀ j : L, j=0 ∨ j=1 ∨ j=2 ∨ j=3) i with rfl|rfl|rfl|rfl <;> rfl
  exact ⟨(h _).1, v.symm.trans (funext (q (p 0) (p 1) (p 2) (p 3) (v.symm ▸ h)))⟩

-- The event is a comparison on an edge. No persistence or square law assumed.
def mismatch (p : L → L) (w : W) (c : Bool) := p (point w) != incoming c
def seen (p : L → L) (w : W) : Bool :=
  (w.foldl (fun z c => (walk z.1 c,z.2 || (p z.1 != incoming c))) ((0 : L),false)).2
theorem run (p : L → L) (w : W) :
    w.foldl (fun z c => (walk z.1 c,z.2 || (p z.1 != incoming c))) ((0 : L),false)
    =(point w,seen p w) := by
  refine Prod.ext ?_ rfl
  induction w using List.reverseRecOn with
  | nil => rfl
  | append_singleton w b ih =>
    simp only [List.foldl_append,List.foldl_nil,List.foldl_cons,step] at *
    rw [ih]
theorem next (p : L → L) (w : W) (b : Bool) :
    seen p (w++[b])=(seen p w || mismatch p w b) := by
  rw [seen,List.foldl_append,run]
  rfl

-- Predicted records for all three perfect matchings.
def label (t : L) (i : I) : Bool :=
  if t=1 then lamp 1 i else if t=2 then i != 0 else i != 0 && i != 1

theorem classes (p : L → L) (h : Matching p) (w : W) :
    seen p w=label (p 0) (idx w) := by
  obtain ⟨a,k⟩ := flips _ h
  have q : ∀ t : L, t≠0 → ∀ i : I, ∀ b,
      (label t i || (flip t (loc i) != incoming b))=label t (action i b) := by decide +kernel
  induction w using List.reverseRecOn with
  | nil => exact (by decide +kernel : ∀ t : L, false=label t 0) _
  | append_singleton w b ih =>
    rw [next,ih,mismatch,position,CommonOnly.splits w [b]]
    rw [congrFun k (loc (idx w))]
    exact q _ a _ _

theorem squares (p : L → L) (h : Matching p) : Doubles (seen p) := by
  have e (u v : W) (d : idx u=idx v) : seen p u=seen p v := by
    rw [classes p h u,classes p h v,d]
  intro u
  exact ⟨funext (fun t => e _ _ (congrFun (CommonOnly.valid u).1 t)),
    funext (fun t => e _ _ (congrFun (CommonOnly.valid u).2 t))⟩

theorem keeps (p : L → L) : Holds (seen p) := by
  intro u v k
  induction v using List.reverseRecOn with
  | nil => simpa using k
  | append_singleton v b ih => rw [← List.append_assoc,next,ih];rfl

def left (t : L) : W := if t=3 then B else A
def right (t : L) : W := if t=1 then BAB else if t=2 then B else AB
def cover (m : M) (S : W → Prop) :=
  ∀ w, m w=true ↔ ∃ v, S v ∧ After v w

def ExactPair (m : M) (a b : W) :=
  a≠b ∧ cover m (fun w => w=a ∨ w=b) ∧
    (∀ S, cover m S → S a ∧ S b) ∧ ¬OneSource m

def fromRow (v : W) (i : I) : Bool :=
  let w := Vacancy.rep i
  let u := CommonOnly.bb++w.drop 2
  idx (v++w.drop v.length)==i || idx (v++u.drop v.length)==i

theorem liftWord (v w : W) (h : fromRow v (idx w)=true) : After v w := by
  simp only [fromRow,Bool.or_eq_true,beq_iff_eq] at h
  rcases h with h|h
  · exact ⟨_,(exactSame _ _).mpr h.symm⟩
  · exact ⟨_,(exactSame _ _).mpr h.symm⟩

theorem generated (p : L → L) (h : Matching p) :
    cover (seen p) (fun w => w=left (p 0) ∨ w=right (p 0)) := by
  have a := (flips _ h).1
  have z : ∀ t : L, t≠0 →
      label t (idx (left t))=true ∧ label t (idx (right t))=true ∧
      ∀ i : I, label t i=true → fromRow (left t) i=true ∨ fromRow (right t) i=true :=
    by decide +kernel
  obtain ⟨l,r,j⟩ := z (p 0) a
  intro w
  constructor
  · intro g
    rw [classes p h] at g
    rcases j (idx w) g with k|k
    · exact ⟨_,Or.inl rfl,liftWord _ _ k⟩
    · exact ⟨_,Or.inr rfl,liftWord _ _ k⟩
  · rintro ⟨v,e,t,s⟩
    have g : seen p v=true := by
      rw [classes p h]
      rcases e with rfl|rfl
      · exact l
      · exact r
    exact (s _ (squares p h)).trans (keeps p v t g)

def isolated (t : L) (u : W) :=
  (idx u).val<8 ∧ ∀ j : Fin u.length, label t (idx (u.take j.val))=false
theorem indispensable (p : L → L) (h : Matching p) (S : W → Prop) (e : cover (seen p) S)
    (u : W) (i : isolated (p 0) u) (g : seen p u=true) : S u := by
  obtain ⟨v,j,t,s⟩ := (e u).mp g
  have a := (uniqueSpelling u).mpr i.1 _ s
  have k := (e v).mpr ⟨v,j,[],(exactSame _ _).mpr (by rw [List.append_nil])⟩
  rw [classes p h] at k
  have l := congrArg List.length a
  rw [List.length_append] at l
  by_cases b : t=[]
  · rw [a,b,List.append_nil];exact j
  · have d : t.length>0 := List.length_pos_iff.mpr b
    have z := i.2 ⟨v.length,by omega⟩
    simp only [a,List.take_left] at z
    exact Bool.noConfusion (k.symm.trans z)

theorem twoSources (p : L → L) (h : Matching p) :
    ExactPair (seen p) (left (p 0)) (right (p 0)) := by
  have f : ∀ t : L, t≠0 → left t≠right t ∧ isolated t (left t) ∧ isolated t (right t) := by
    unfold isolated; decide +kernel
  obtain ⟨d,l,r⟩ := f (p 0) (flips _ h).1
  have k := generated p h
  have m (S : W → Prop) (g : cover (seen p) S) : S (left (p 0)) ∧ S (right (p 0)) :=
    ⟨indispensable p h S g _ l ((k _).mpr ⟨_,Or.inl rfl,[],(exactSame _ _).mpr (by simp)⟩),
     indispensable p h S g _ r ((k _).mpr ⟨_,Or.inr rfl,[],(exactSame _ _).mpr (by simp)⟩)⟩
  refine ⟨d,k,m,?_⟩
  rintro ⟨v,vh,g⟩
  have c : cover (seen p) (fun w => w=v) := by
    intro w
    constructor
    · exact fun j => ⟨v,rfl,g w j⟩
    · rintro ⟨_,rfl,t,e⟩
      exact (e _ (squares p h)).trans (keeps p _ _ vh)
  have q := m _ c
  exact d (q.1.trans q.2.symm)
end Paired
