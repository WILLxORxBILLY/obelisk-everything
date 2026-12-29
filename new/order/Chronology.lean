import Oriented
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry

namespace Chronology
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable {M : P n → Prop} {w v p s : List (P n)} {a b x : P n}
local notation "B" => pairD D
local notation "T" => turnProfile D
local infixl:65 " +ₒ " => otherProfile

-- Independence in terms of ordinary readings against original inputs.
def Readable (M : P n → Prop) :=
  ∀ f : P n → Bool, ∃ x, ∀ a, M a → B a x = f a
def Uses (M : P n → Prop) (w : List (P n)) := ∀ a ∈ w, M a

def net (w : List (P n)) (x : P n) := run D x w
local notation "N" => net D

-- This is a query on the endpoint operator alone.
def Exposed (U : P n → P n) (a : P n) := ∃ x, Row D (delta U x) a

-- Equivalence generated solely by swapping adjacent silent actors.
inductive Quiet : List (P n) → List (P n) → Prop where
  | refl (w : List (P n)) : Quiet w w
  | swap (a b : P n) (w : List (P n)) (h : B a b = false) : Quiet (a::b::w) (b::a::w)
  | cons (a : P n) {u v : List (P n)} : Quiet u v → Quiet (a::u) (a::v)
  | rev {u v : List (P n)} : Quiet u v → Quiet v u
  | join {u v w : List (P n)} : Quiet u v → Quiet v w → Quiet u w

theorem cons (a x : P n) (s : List (P n)) : N (a::s) x = N s (T a x) := rfl

theorem app (x : P n) (p s : List (P n)) : N (p ++ s) x = N s (N p x) := by
  induction p generalizing x with
  | nil => rfl
  | cons a p ih => rw [List.cons_append,cons,cons,ih]

theorem no_hits (q : ∀ b ∈ w, B b x = false) : N w x = x := by
  induction w with
  | nil => rfl
  | cons a w ih =>
    rw [cons,show T a x = x by simp [turnProfile,q a List.mem_cons_self]]
    exact ih (fun b m => q b (List.mem_cons_of_mem _ m))

-- One chosen actor hits. Other earlier actors see zero. Later actors
-- see precisely the bits needed to be silent after that chosen hit.
theorem single (read : Readable D M) (use : Uses M (p ++ a :: s))
    (nd : (p ++ a :: s).Nodup) :
    ∃ x, N (p ++ a :: s) x = x +ₒ a ∧ B a x = true ∧
      (∀ b ∈ p, B b x = false) ∧ (∀ b ∈ s, B b x = B b a) := by
  classical
  let f (b : P n) := if b = a then true else if b ∈ p then false else B b a
  obtain ⟨y,e⟩ := read f
  have m := List.nodup_append.mp nd
  have pre (b) (i : b ∈ p) : B b y = false := by
    rw [e b (use _ (List.mem_append.mpr (.inl i)))]
    simp [f,m.2.2 _ i a List.mem_cons_self,i]
  have hit : B a y = true := by
    rw [e a (use _ (List.mem_append.mpr (.inr List.mem_cons_self)))]
    simp [f]
  have post (b) (i : b ∈ s) : B b y = B b a := by
    rw [e b (use _ (List.mem_append.mpr (.inr (List.mem_cons_of_mem a i))))]
    have ne : b ≠ a := fun h => (List.nodup_cons.mp m.2.1).1 (h ▸ i)
    have no : b ∉ p := fun j => m.2.2 _ j _ (List.mem_cons_of_mem _ i) rfl
    simp [f,ne,no]
  refine ⟨y,?_,hit,pre,post⟩
  rw [app,no_hits D pre,cons,turnProfile,ite_eq_left hit]
  apply no_hits
  intro b i
  rw [Routing.addR,post b i,Bool.xor_self]

theorem shown (read : Readable D M) (use : Uses M w) (nd : w.Nodup) (m : a ∈ w) :
    ∃ x, delta (N w) x = a := by
  obtain ⟨p,s,rfl⟩ := List.append_of_mem m
  obtain ⟨x,g,_⟩ := single D read use nd
  exact ⟨x, by rw [delta,g,Activity.cancel]⟩

theorem actor_lift (read : Readable D M) (use : Uses M w) (nd : w.Nodup) (m : a ∈ w) :
    Exposed D (N w) a := by
  obtain ⟨x,e⟩ := shown D read use nd m
  exact ⟨x,fun r => by rw [e]⟩

-- A probe silent to the actors has identical readings before and after.
theorem invariant (r x : P n) (q : ∀ b ∈ w, B b r = false) (sr : ∀ b, B r b = B b r) :
    B r (N w x) = B r x := by
  induction w generalizing x with
  | nil => rfl
  | cons a w ih =>
    rw [cons,ih _ (fun b i => q _ (List.mem_cons_of_mem _ i)),turnProfile]
    split
    · rw [Routing.addR,sr a,q a List.mem_cons_self,Bool.xor_false]
    · rfl

include sym
-- No restriction on repetitions for this direction.
theorem necessary (read : Readable D M) (use : Uses M w) (ready : M a)
    (e : Exposed D (N w) a) : a ∈ w := by
  classical
  apply Classical.byContradiction
  intro missing
  obtain ⟨x,r⟩ := e
  obtain ⟨z,g⟩ := read (fun b => decide (b = a))
  have q (b) (i : b ∈ w) : B b z = false := by
    have ne : b ≠ a := fun h => missing (h ▸ i)
    simpa [ne] using g b (use b i)
  have f := r z
  rw [delta,Routing.addR,invariant D z x q (pairD_symm D sym z),Bool.xor_self,
    pairD_symm D sym z a,g a ready] at f
  simp at f

theorem support (read : Readable D M) (use : Uses M w) (nd : w.Nodup) (ready : M a) :
    Exposed D (N w) a ↔ a ∈ w :=
  ⟨necessary D sym read use ready,actor_lift D read use nd⟩

include diag
theorem recover (read : Readable D M) (use : Uses M (p ++ a :: s))
    (nd : (p ++ a :: s).Nodup) (e : Row D (delta (N (p ++ a :: s)) x) a) :
    B a x = true ∧ (∀ b ∈ p, B b x = false) ∧ (∀ b ∈ s, B b x = B b a) := by
  obtain ⟨y,g,hit,pre,post⟩ := single D read use nd
  let U := N (p ++ a :: s)
  have k : Keeps D U := Consequences.every_word D sym diag _
  have d : delta U y = a := by unfold U; rw [delta,g,Activity.cancel]
  have r (b) (m : b ∈ p ++ a :: s) : B b x = B b y := by
    obtain ⟨z,v⟩ := shown D read use nd m
    change delta U z = b at v
    rw [← v,transport D k,transport D k z y,d]
    exact e (U z)
  exact ⟨(r _ (List.mem_append.mpr (.inr List.mem_cons_self))).trans hit,
    fun b m => (r _ (List.mem_append.mpr (.inl m))).trans (pre b m),
    fun b m => (r _ (List.mem_append.mpr (.inr (List.mem_cons_of_mem _ m)))).trans (post b m)⟩


-- Recognition of a possible first actor uses only the pool, endpoint
-- response matrix and B. It does not require the original list.
def CanLead (M : P n → Prop) (U : P n → P n) (a : P n) : Prop :=
  M a ∧ Exposed D U a ∧ ∀ x, Row D (delta U x) a →
    ∀ b, M b → Exposed D U b → b ≠ a → B b x = B b a

theorem lead_split (read : Readable D M) (use : Uses M (p ++ a :: s))
    (nd : (p ++ a :: s).Nodup) :
    CanLead D M (N (p ++ a :: s)) a ↔ ∀ b ∈ p, B b a = false := by
  have m : a ∈ p ++ a :: s := List.mem_append.mpr (.inr List.mem_cons_self)
  constructor
  · rintro ⟨_,⟨x,e⟩,g⟩ b i
    have b0 := (recover D sym diag read use nd e).2.1 b i
    have bm : b ∈ p ++ a :: s := List.mem_append.mpr (.inl i)
    have ba := (List.nodup_append.mp nd).2.2 _ i _ (List.mem_cons_self (a:=a))
    exact (g x e b (use _ bm) (actor_lift D read use nd bm) ba).symm.trans b0
  · intro q
    refine ⟨use _ m,actor_lift D read use nd m,?_⟩
    intro z e b r h ne
    obtain ⟨_,i,j⟩ := recover D sym diag read use nd e
    rcases List.mem_append.mp (necessary D sym read use r h) with m|m
    · exact (i b m).trans (q b m).symm
    · exact j b ((List.mem_cons.mp m).resolve_left ne)

variable {U V : P n → P n}
omit sym diag in
theorem congr_delta (same : Same D U V) (x a : P n) :
    Row D (delta U x) a ↔ Row D (delta V x) a := by
  have eq : ∀ r, B r (U x) = B r (V x) := same x
  simp only [Row,delta,Routing.addR,eq]

omit sym diag in
theorem congrExposed (same : Same D U V) (a : P n) :
    Exposed D U a ↔ Exposed D V a := by
  simp only [Exposed,congr_delta D same]

omit sym diag in
theorem congrLead (same : Same D U V) :
    CanLead D M U a ↔ CanLead D M V a := by
  simp only [CanLead,congrExposed D same,congr_delta D same]

-- Adjacent silent actors commute as full functions on raw coordinates.
theorem quiet_eq (q : Quiet D w v) : N w = N v := by
  induction q with
  | refl => rfl
  | rev _ ih => exact ih.symm
  | join _ _ ih ig => exact ih.trans ig
  | cons _ _ ih => funext x;rw [cons,cons,ih]
  | swap u t s h =>
    funext x
    rw [cons,cons,cons,cons,Oriented.cross D sym diag u t,show T u t = t by simp [turnProfile,h]]

omit sym diag in
theorem quiet_perm (q : Quiet D w v) : w.Perm v := by
  induction q with
  | refl => exact List.Perm.rfl
  | rev _ ih => exact ih.symm
  | join _ _ ih ig => exact ih.trans ig
  | cons a _ ih => exact ih.cons a
  | swap u t s _ => exact List.Perm.swap t u s

omit sym diag in
theorem move_front (s : List (P n)) (silent : ∀ b ∈ p, B b a = false) :
    Quiet D (p ++ a :: s) (a :: (p ++ s)) := by
  induction p with
  | nil => exact .refl _
  | cons b p ih =>
    exact .join (.cons b (ih (fun y m => silent y (List.mem_cons_of_mem _ m))))
      (.swap b a _ (silent b List.mem_cons_self))

theorem lead_iff (read : Readable D M) (use : Uses M w) (nd : w.Nodup) :
    CanLead D M (N w) a ↔ ∃ t, Quiet D w (a::t) := by
  constructor
  · intro f
    have m := necessary D sym read use f.1 f.2.1
    obtain ⟨i,j,rfl⟩ := List.append_of_mem m
    exact ⟨_,move_front D j ((lead_split D sym diag read use nd).mp f)⟩
  · rintro ⟨t,q⟩
    have pm := quiet_perm D q
    rw [quiet_eq D sym diag q]
    exact (lead_split D sym diag (p:=[]) (a:=a) (s:=t) read
      (fun b h => use b (pm.mem_iff.mpr h)) (pm.nodup nd)).mpr (by simp)

omit diag in
theorem contains (read : Readable D M) (uw : Uses M w) (nd : w.Nodup)
    (uv : Uses M v) (same : Same D (N w) (N v)) : w ⊆ v := by
  intro t m
  exact necessary D sym read uv (uw _ m)
    ((congrExposed D same t).mp (actor_lift D read uw nd m))

omit diag in
theorem lower_bound (read : Readable D M) (uw : Uses M w) (nd : w.Nodup)
    (uv : Uses M v) (same : Same D (N w) (N v)) : w.length ≤ v.length :=
  nd.length_le_of_subset (contains D sym read uw nd uv same)

theorem without_head (a : P n) (same : Same D (N (a::w)) (N (a::v))) :
    Same D (N w) (N v) := by
  intro x
  have e := same (T a x)
  rw [cons,cons,show T a (T a x) = x from Consequences.cancellation D sym diag a x] at e
  exact e

omit sym diag in
theorem tight_perm {α : Type} {l k : List α} (nd : l.Nodup) (sub : l ⊆ k)
    (len : k.length ≤ l.length) : l.Perm k := by
  induction l generalizing k with
  | nil =>
    have z : k = [] := by simpa using len
    rw [z]
  | cons a l ih =>
    obtain ⟨i,j,rfl⟩ := List.append_of_mem (sub List.mem_cons_self)
    have pm : (i ++ a :: j).Perm (a :: (i ++ j)) := List.perm_middle
    rw [pm.length_eq,List.length_cons,List.length_cons] at len
    have m := List.nodup_cons.mp nd
    have tail : l ⊆ i ++ j := by
      intro b h
      rcases List.mem_cons.mp (pm.subset (sub (List.mem_cons_of_mem _ h))) with rfl|o
      · exact False.elim (m.1 h)
      · exact o
    exact ((ih m.2 tail (Nat.le_of_succ_le_succ len)).cons a).trans pm.symm

-- Sharply characterize shortest implementations in the independent pool.
-- The alternative implementation may initially contain repetitions.
theorem shortest (read : Readable D M) (uw : Uses M w) (nd : w.Nodup) :
    (Uses M v ∧ Same D (N w) (N v) ∧ v.length ≤ w.length) ↔ Quiet D w v := by
  constructor
  · rintro ⟨uv,e,len⟩
    induction v generalizing w with
    | nil =>
      cases w with
      | nil => exact .refl _
      | cons b w =>
        have m := contains D sym read uw nd uv e List.mem_cons_self
        contradiction
    | cons a v ih =>
      have sub := contains D sym read uw nd uv e
      have tailUse : Uses M v := fun b i => uv b (List.mem_cons_of_mem _ i)
      have tight := tight_perm nd sub len
      have nd' := tight.nodup nd
      have first := (lead_iff D sym diag read uv nd' (a:=a)).mpr ⟨v,.refl _⟩
      have lead := (congrLead D e).mpr first
      obtain ⟨i,j,rfl⟩ := List.append_of_mem (tight.mem_iff.mpr List.mem_cons_self)
      have silent := (lead_split D sym diag read uw nd).mp lead
      have q := move_front D j silent
      have pm := quiet_perm D q
      have uw' : Uses M (i ++ j) :=
        fun b m => uw b (pm.mem_iff.mpr (List.mem_cons_of_mem _ m))
      have nd' := (List.nodup_cons.mp (pm.nodup nd)).2
      rw [quiet_eq D sym diag q] at e
      rw [pm.length_eq,List.length_cons,List.length_cons] at len
      exact .join q (.cons a (ih uw' nd' tailUse (without_head D sym diag a e) (Nat.le_of_succ_le_succ len)))
  · intro q
    have pm := quiet_perm D q
    refine ⟨fun b h => uw b (pm.mem_iff.mpr h),?_,Nat.le_of_eq pm.length_eq.symm⟩
    rw [quiet_eq D sym diag q]
    intro _ _
    rfl


-- The pool need not be exhausted by either of the candidate words.
theorem complete (read : Readable D M) (uw : Uses M w) (uv : Uses M v)
    (nw : w.Nodup) (nv : v.Nodup) :
    Same D (N w) (N v) ↔ Quiet D w v := by
  constructor
  · intro e
    have r : Same D (N v) (N w) := fun y z => (e y z).symm
    exact (shortest D sym diag read uw nw).mp
      ⟨uv,e,lower_bound D sym read uv nv uw r⟩
  · intro q
    exact ((shortest D sym diag read uw nw).mpr q).2.1

theorem possible_first (read : Readable D M) (uw : Uses M w) (nd : w.Nodup) :
    CanLead D M (N w) a ↔ ∃ t, Uses M (a::t) ∧ Same D (N w) (N (a::t)) ∧
      (a::t).length ≤ w.length := by
  rw [lead_iff D sym diag read uw nd]
  exact exists_congr (fun _ => (shortest D sym diag read uw nd).symm)

def Linked (w : List (P n)) := ∀ p a b s, w = p ++ a :: b :: s → B a b = true

omit sym diag in
theorem linked_tail (e : Linked D (a :: w)) : Linked D w :=
  fun p x y s eq => e (a :: p) x y s (congrArg (List.cons a) eq)

omit diag in
theorem isolated (q : Quiet D w v) :
    (Linked D w → w = v) ∧ (Linked D v → w = v) := by
  induction q with
  | refl _ => exact ⟨fun _ => rfl,fun _ => rfl⟩
  | rev _ ih => exact ⟨fun e => (ih.2 e).symm,fun e => (ih.1 e).symm⟩
  | join _ _ ih ig =>
    constructor
    · intro e
      have r := ih.1 e
      exact r.trans (ig.1 (r ▸ e))
    · intro e
      have r := ig.2 e
      exact (ih.2 (r.symm ▸ e)).trans r
  | cons a _ ih =>
    exact ⟨fun e => congrArg (List.cons a) (ih.1 (linked_tail D e)),
      fun e => congrArg (List.cons a) (ih.2 (linked_tail D e))⟩
  | swap a b s h =>
    exact ⟨fun e => False.elim (Bool.noConfusion (h.symm.trans (e [] a b s rfl))),
      fun e => False.elim (Bool.noConfusion (h.symm.trans
        ((pairD_symm D sym a b).trans (e [] b a s rfl))))⟩

omit sym diag in
theorem swap_inside (p s : List (P n)) (q : B a b = false) :
    Quiet D (p ++ a :: b :: s) (p ++ b :: a :: s) := by
  induction p with
  | nil => exact .swap a b _ q
  | cons c p ih => exact .cons c ih

-- The net operator has a unique shortest pool implementation precisely
-- when every consecutive pair of actors compares positively.
theorem rigid (read : Readable D M) (uw : Uses M w) (nd : w.Nodup) :
    (∀ v, Uses M v → Same D (N w) (N v) → v.length ≤ w.length → w = v) ↔ Linked D w := by
  constructor
  · intro only p a b s eq
    subst w
    cases h : B a b with
    | true => rfl
    | false =>
      obtain ⟨use,e,l⟩ := (shortest D sym diag read uw nd).mpr (swap_inside D p s h)
      have ab := (List.cons.inj (List.append_cancel_left (only _ use e l))).1
      have absent := (List.nodup_cons.mp (List.nodup_append.mp nd).2.1).1
      exact False.elim (absent (List.mem_cons.mpr (.inl ab)))
  · intro chain t use e l
    exact (isolated D sym ((shortest D sym diag read uw nd).mp ⟨use,e,l⟩)).1 chain

end Chronology
#print axioms Chronology.cons
#print axioms Chronology.app
#print axioms Chronology.no_hits
#print axioms Chronology.single
#print axioms Chronology.shown
#print axioms Chronology.actor_lift
#print axioms Chronology.invariant
#print axioms Chronology.necessary
#print axioms Chronology.support
#print axioms Chronology.recover
#print axioms Chronology.lead_split
#print axioms Chronology.congr_delta
#print axioms Chronology.congrExposed
#print axioms Chronology.congrLead
#print axioms Chronology.quiet_eq
#print axioms Chronology.quiet_perm
#print axioms Chronology.move_front
#print axioms Chronology.lead_iff
#print axioms Chronology.contains
#print axioms Chronology.lower_bound
#print axioms Chronology.without_head
#print axioms Chronology.tight_perm
#print axioms Chronology.shortest
#print axioms Chronology.complete
#print axioms Chronology.possible_first
#print axioms Chronology.linked_tail
#print axioms Chronology.isolated
#print axioms Chronology.swap_inside
#print axioms Chronology.rigid
