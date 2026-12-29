import Suffix
import Oriented
open WhatIsCounted Suffix Bridge Projection ObeliskDictionary ObeliskBridge Preservation

namespace OrientedPast

-- Bit words index witnesses among existing ordered positive calls. They
-- are neither added to the state nor consulted by the register.
def child (p : Act) : Bool → Act
  | false => (result p, p.1)
  | true => (p.2, result p)

def trail : Act → List Bool → List Act
  | _, [] => []
  | p, i::t => child p i :: trail (child p i) t

theorem length (p : Act) (t : List Bool) : (trail p t).length = t.length := by
  induction t generalizing p with
  | nil => rfl
  | cons i t ih => simp only [trail,List.length_cons,ih]

theorem deeper (p : Act) (i : Bool) :
    depth (result (child p i)) = depth (result p) + 1 := by
  cases i <;> simp only [result,child,depth] <;> omega

theorem split (p : Act) {i j : Bool} (e : child p i = child p j) : i = j := by
  have h := congrArg (fun x : Act => depth x.1) e
  cases i <;> cases j <;> simp only [child,result,depth] at h ⊢ <;> omega

theorem lower (p : Act) (t : List Bool) {q : Act} (m : q ∈ trail p t) :
    depth (result p) < depth (result q) := by
  induction t generalizing p with
  | nil => contradiction
  | cons i t ih =>
    rcases List.mem_cons.mp m with rfl|u
    · rw [deeper]; omega
    · have x := ih (child p i) u
      rw [deeper] at x; omega

theorem inclusion (p : Act) (s t : List Bool) :
    trail p s ⊆ trail p t ↔ s <+: t := by
  induction s generalizing p t with
  | nil => simp [trail]
  | cons i s ih =>
    cases t with
    | nil => simp [trail]
    | cons j t =>
      have away (k : Bool) (h : List Bool) : child p i ∉ trail (child p k) h := by
        intro m
        have bad := lower (child p k) h m
        rw [deeper,deeper] at bad; omega
      constructor
      · intro sub
        have a : child p i ∈ trail p (j::t) := sub List.mem_cons_self
        have eq := split p ((List.mem_cons.mp a).resolve_right (away j t))
        subst j
        have rest : trail (child p i) s ⊆ trail (child p i) t := by
          intro q u
          rcases List.mem_cons.mp (sub (List.mem_cons_of_mem _ u)) with rfl|v
          · exact False.elim (away i s u)
          · exact v
        obtain ⟨w,e⟩ := (ih (child p i) t).mp rest
        exact ⟨w,congrArg (List.cons i) e⟩
      · rintro ⟨w,e⟩
        obtain ⟨rfl,e'⟩ := List.cons.inj e
        exact List.cons_subset_cons _ ((ih _ _).mpr ⟨w,e'⟩)

variable {S : Nat → Prop} {h k : List Act} {p : Act} {ok : Act → Prop}

theorem unused (r : Allowed S ok (h ++ [p])) (first : p ∉ h) (i : Bool) :
    child p i ∉ h ++ [p] := by
  have none : ¬ present S h (result p) := first
  have early : Allowed S ok h := ((runs_append h [] [p]).mp r).1
  intro m
  rcases List.mem_append.mp m with old|new
  · have available := Past.old_ready early old
    cases i
    · exact none available.1
    · exact none available.2.1
  · have bad := congrArg (fun q => depth (result q)) (List.mem_singleton.mp new)
    rw [deeper] at bad
    omega

theorem outside (r : Allowed S ok (h ++ [p])) (first : p ∉ h)
    (t : List Bool) {q : Act} (m : q ∈ trail p t) : q ∉ h ++ [p] := by
  have early : Allowed S ok h := ((runs_append h [] [p]).mp r).1
  have older (w : List Bool) (a : Act) (b : a ∉ h) :
      ∀ x ∈ trail a w, x ∉ h := by
    induction w generalizing a with
    | nil => simp [trail]
    | cons j w hw =>
      have missing : child a j ∉ h := by
        intro c
        have av := Past.old_ready early c
        cases j
        · exact b av.1
        · exact b av.2.1
      intro x y
      rcases List.mem_cons.mp y with rfl|e
      · exact missing
      · exact hw (child a j) missing x e
  intro x
  rcases List.mem_append.mp x with y|y
  · exact older t p first q m y
  · have bad := lower p t m
    rw [List.mem_singleton.mp y] at bad
    exact (Nat.lt_irrefl _ bad)



def permits (S : Nat → Prop) (ok : Act → Prop) (h k : List Act) : Prop :=
  ∀ t, Runs S ok h t → Runs S ok k t

theorem monotone (ret : Past.Returns ok) (r : Allowed S ok h) (s : Allowed S ok k) :
    permits S ok h k ↔ h ⊆ k := by
  constructor
  · intro sub
    rintro ⟨u,v⟩ m
    have readyH := (Past.detect ret r u v).mpr m
    have a := sub [(u,.made u v)] ((runs_cons _ _ _).mpr ⟨readyH,Past.nilRuns _⟩)
    exact (Past.detect ret s u v).mp ((runs_cons _ _ _).mp a).1
  · exact fun sub _ e => runs_mono sub e

variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable (seed : Nat → P n)
local notation "M" => meaning D seed
local notation "pos" => positive D seed
local notation "H" => holds D seed S
local notation "B" => pairD D
local infixl:65 " +ₒ " => otherProfile

-- The current ordered pair defines a function, without applying it.
def operator (p : Act) := Oriented.rot D (M p.1) (M p.2)

theorem hit (e : pos p) : M (result p) = M p.1 +ₒ M p.2 := by
  change produceProfile D _ _ = _
  unfold positive at e
  rw [produceProfile,ite_eq_left e]

include sym diag
theorem advance (r : Allowed S pos h) (past : p ∈ h) (i : Bool) :
    Allowed S pos (h ++ [child p i]) ∧ H h = H (h ++ [child p i]) := by
  have old := Past.old_ready r past
  have a : B (M p.1) (M p.2) = true := old.2.2
  have right := (Answers.endpoints D sym diag (M p.1) (M p.2)).2.trans a
  have second : B (M p.2) (M p.1 +ₒ M p.2) = true :=
    (pairD_symm D sym _ _).trans right
  have presentP : present S h (result p) := past
  have ok : ready S pos h (child p i) ∧ H h (M (result (child p i))) := by
    cases i
    · exact opportunity D sym diag seed r past (q:=child p false) (.inl rfl)
    · refine ⟨⟨old.2.1,presentP,?_⟩,p.1,old.1,?_⟩
      · change B (M p.2) (M (result p)) = true
        rw [hit D seed old.2.2,second]
      · change M p.1 = produceProfile D (M p.2) (M (result p))
        rw [hit D seed old.2.2,produceProfile,ite_eq_left second,Activity.comm (M p.1),
          Activity.cancel]
  refine ⟨(Past.next_iff r _).mpr ok.1,?_⟩
  funext v
  apply propext
  rw [added]
  refine ⟨Or.inl,?_⟩
  rintro (w|w)
  · exact w
  · change M (result (child p i)) = v at w
    exact w ▸ ok.2

theorem paths (r : Allowed S pos h) (past : p ∈ h) (t : List Bool) :
    Allowed S pos (h ++ trail p t) ∧ H h = H (h ++ trail p t) ∧
    domain D seed S h = domain D seed S (h ++ trail p t) := by
  induction t generalizing h p with
  | nil => simp [trail,r]
  | cons i t ih =>
    obtain ⟨a,b⟩ := advance D sym diag seed r past i
    obtain ⟨s,u,_⟩ := ih a (p:=child p i) (by simp)
    have eq : H h = H (h ++ trail p (i::t)) := by simpa [trail] using b.trans u
    exact ⟨by simpa [trail] using s,eq,all_words _ _ _ eq⟩

-- For a fresh root, the exact named future recovers every past bit,
-- and even the order of inclusion of futures has a complete description.
theorem order (r : Allowed S pos (h ++ [p])) (first : p ∉ h) (s t : List Bool) :
    permits S pos (h ++ [p] ++ trail p s) (h ++ [p] ++ trail p t) ↔ s <+: t := by
  have law (w : List Bool) := (paths D sym diag seed r (p:=p) (by simp) w).1
  rw [monotone (available D sym diag seed) (law s) (law t),←inclusion p s t]
  constructor
  · intro sub q m
    exact (List.mem_append.mp (sub (List.mem_append.mpr (.inr m)))).resolve_left
      (outside r first s m)
  · intro sub q m
    exact List.mem_append.mpr ((List.mem_append.mp m).imp_right (fun v => sub v))

theorem exact (r : Allowed S pos (h ++ [p])) (first : p ∉ h) (s t : List Bool) :
    Past.SameFuture S pos (h ++ [p] ++ trail p s) (h ++ [p] ++ trail p t) ↔ s = t := by
  constructor
  · intro e
    have a := (order D sym diag seed r first s t).mp (fun x => (e x).mp)
    have b := (order D sym diag seed r first t s).mp (fun x => (e x).mpr)
    exact a.eq_of_length (Nat.le_antisymm a.length_le b.length_le)
  · rintro rfl x
    exact Iff.rfl


-- The last call, including the root when no additional call was chosen.
def last : Act → List Bool → Act
  | p, [] => p
  | p, i::t => last (child p i) t

def encode : List Bool → List Bool
  | [] => []
  | i::t => i :: (!i) :: encode t

omit sym diag in
theorem size (t : List Bool) : (encode t).length = 2 * t.length := by
  induction t with
  | nil => rfl
  | cons i t ih => simp only [encode,List.length_cons,ih]; omega

omit sym diag in
theorem faithful (s t : List Bool) (eq : encode s = encode t) : s = t := by
  induction s generalizing t with
  | nil => cases t <;> simp_all [encode]
  | cons i s ih =>
    cases t with
    | nil => contradiction
    | cons j t =>
      obtain ⟨rfl,e⟩ := List.cons.inj eq
      exact congrArg (List.cons i) (ih _ (List.cons.inj e).2)

-- These are two actual positive formations in the retained model.
-- The return concerns the ordered profiles, never the item names.
theorem round_trip (e : pos p) (i : Bool) :
    label D seed (child (child p i) (!i)) = label D seed p := by
  have a : B (M p.1) (M p.2) = true := e
  have right := (Answers.endpoints D sym diag (M p.1) (M p.2)).2.trans a
  have second : B (M p.2) (M p.1 +ₒ M p.2) = true :=
    (pairD_symm D sym _ _).trans right
  cases i
  · change (M p.1,produceProfile D (M (result p)) (M p.1)) = (M p.1,M p.2)
    rw [hit D seed e,(Answers.returns D sym diag a).1]
  · change (produceProfile D (M p.2) (M (result p)),M p.2) = (M p.1,M p.2)
    rw [hit D seed e,produceProfile,ite_eq_left second,Activity.comm (M p.1),Activity.cancel]

theorem fixed_phase (r : Allowed S pos h) (past : p ∈ h) (w : List Bool) :
    label D seed (last p (encode w)) = label D seed p := by
  induction w generalizing h p with
  | nil => rfl
  | cons i w ih =>
    have a := (advance D sym diag seed r past i).1
    have b := (advance D sym diag seed a (p:=child p i) (by simp) (!i)).1
    exact (ih b (p:=child (child p i) (!i)) (by simp)).trans
      (round_trip D sym diag seed (Past.old_ready r past).2.2 i)

theorem antichain (r : Allowed S pos (h ++ [p])) (first : p ∉ h) {s t : List Bool}
    (sameSize : s.length = t.length) (different : s ≠ t) :
    ¬ permits S pos (h ++ [p] ++ trail p (encode s)) (h ++ [p] ++ trail p (encode t)) := by
  intro sub
  have pre := (order D sym diag seed r first _ _).mp sub
  exact different (faithful _ _ (pre.eq_of_length (by rw [size,size,sameSize])))


theorem phase_step (e : pos p) (i : Bool) :
    operator D seed p = operator D seed (child p i) := by
  have a : B (M p.1) (M p.2) = true := e
  have u := Oriented.phases D sym diag a
  cases i
  · change operator D seed p = Oriented.rot D (M (result p)) (M p.1)
    rw [hit D seed e]
    exact u.1
  · change operator D seed p = Oriented.rot D (M p.2) (M (result p))
    rw [hit D seed e]
    exact u.2

-- This compares successive two-turn factorizations. It makes no
-- assertion that appending more turns preserves a running product.
theorem all_phases (r : Allowed S pos h) (past : p ∈ h) (t : List Bool) :
    ∀ q ∈ trail p t, operator D seed p = operator D seed q := by
  induction t generalizing h p with
  | nil => simp [trail]
  | cons i t ih =>
    intro q m
    have u := phase_step D sym diag seed (Past.old_ready r past).2.2 i
    rcases List.mem_cons.mp m with eq|n
    · rw [eq]; exact u
    · have a := (advance D sym diag seed r past i).1
      exact u.trans (ih a (p:=child p i) (by simp) q n)

-- The full record of ordered labels also decodes the bits. Keeping
-- the final projected state alone is a strictly different observation.
theorem record (r : Allowed S pos h) (past : p ∈ h) (s t : List Bool)
    (same : (trail p s).map (label D seed) = (trail p t).map (label D seed)) : s = t := by
  induction s generalizing p h t with
  | nil => cases t <;> simp_all [trail]
  | cons i s ih =>
    cases t with
    | nil => contradiction
    | cons j t =>
      obtain ⟨a,b⟩ := List.cons.inj same
      have hit' : B (M p.1) (M p.2) = true := (Past.old_ready r past).2.2
      have diff : M (result p) ≠ M p.2 := by
        intro e
        have bad := (Answers.endpoints D sym diag (M p.1) (M p.2)).2.trans hit'
        rw [←hit D seed (p:=p) (Past.old_ready r past).2.2,e,pairD_self D sym diag] at bad
        contradiction
      have eq : i = j := by
        have u := congrArg Prod.fst a
        cases i <;> cases j
        · rfl
        · exact False.elim (diff u)
        · exact False.elim (diff u.symm)
        · rfl
      subst j
      have legal := (advance D sym diag seed r past i).1
      exact congrArg (List.cons i) (ih legal (p:=child p i) (by simp) t b)

end OrientedPast

#print axioms OrientedPast.length
#print axioms OrientedPast.deeper
#print axioms OrientedPast.split
#print axioms OrientedPast.lower
#print axioms OrientedPast.inclusion
#print axioms OrientedPast.unused
#print axioms OrientedPast.outside
#print axioms OrientedPast.monotone
#print axioms OrientedPast.hit
#print axioms OrientedPast.advance
#print axioms OrientedPast.paths
#print axioms OrientedPast.order
#print axioms OrientedPast.exact
#print axioms OrientedPast.size
#print axioms OrientedPast.faithful
#print axioms OrientedPast.round_trip
#print axioms OrientedPast.fixed_phase
#print axioms OrientedPast.antichain
#print axioms OrientedPast.phase_step
#print axioms OrientedPast.all_phases
#print axioms OrientedPast.record
