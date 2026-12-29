import Record

/-! Infinite sequences of original single allowed acts. Fairness is a property
of a sequence, separate from what its law permits. -/
namespace Fair
open OnlyThoseTwo OnlyThoseTwo.Thing
set_option autoImplicit false

variable {M : Type} {F : Frame M} {L : Law M} {p : Nat → Rec M}

/-- A stage is the entire finite record before the next act. -/
def Runs (F : Frame M) (L : Law M) (p : Nat → Rec M) :=
  ∀ n, ∃ u v, Allowed F L (p n) u v ∧ p (n+1) = made u v :: p n

/-- Each enabled ordered construction pair is actually performed at some
finite step from then on. A product already present needs no duplicate. -/
def Ordered (F : Frame M) (L : Law M) (p : Nat → Rec M) :=
  ∀ n u v, Allowed F L (p n) u v → ∃ m, n ≤ m ∧ p (m+1) = made u v :: p m

def Occurs (p : Nat → Rec M) (x : Thing M) := ∃ n, x ∈ p n

def Exhaustive (F : Frame M) (L : Law M) (p : Nat → Rec M) :=
  ∀ x, Occurs p x ↔ Makeable F L (p 0) x

def Cofinal (F : Frame M) (L : Law M) (p : Nat → Rec M) :=
  ∀ t, Later F L (p 0) t → ∃ n, ∀ x ∈ t, x ∈ p n

theorem advances (h : Runs F L p) {n m : Nat} (le : n ≤ m) : Later F L (p n) (p m) := by
  obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le le
  clear le
  induction k with
  | zero => exact .refl
  | succ k ih =>
    obtain ⟨u,v,a,d⟩ := h (n+k)
    rw [Nat.add_succ,d]
    exact .act ih a

theorem persistent (h : Runs F L p) {x : Thing M} :
    Occurs p x ↔ ∃ n, ∀ m, n ≤ m → x ∈ p m := by
  constructor
  · rintro ⟨n,d⟩
    exact ⟨n,fun _ le => (advances h le).sub F x d⟩
  · rintro ⟨n,d⟩; exact ⟨n,d n (Nat.le_refl n)⟩

theorem possible (h : Runs F L p) {x : Thing M} (k : Occurs p x) :
    Makeable F L (p 0) x := by
  obtain ⟨n,m⟩ := k
  exact ⟨p n,advances h (Nat.zero_le n),m⟩

/-- Seeing a new tree certifies an actual step with those two children. -/
theorem event (h : Runs F L p) {n : Nat} {u v : Thing M}
    (fresh : made u v ∉ p n) (seen : Occurs p (made u v)) :
    ∃ m, n ≤ m ∧ p (m+1) = made u v :: p m := by
  obtain ⟨k,mem⟩ := seen
  induction k with
  | zero => exact (fresh ((advances h (Nat.zero_le n)).sub F _ mem)).elim
  | succ k ih =>
    by_cases le : n ≤ k
    · obtain ⟨a,b,_,d⟩ := h k
      rw [d] at mem
      rcases List.mem_cons.mp mem with eq|earlier
      · exact ⟨k,le,by rw [eq,d]⟩
      · exact ih earlier
    · exact (fresh ((advances h (show k+1 ≤ n by omega)).sub F _ mem)).elim

theorem necessary (h : Runs F L p) (full : Exhaustive F L p) : Ordered F L p := by
  intro n u v a
  exact event h a.2.2.2.2 ((full _).mpr
    ⟨_,.act (advances h (Nat.zero_le n)) a,List.mem_cons_self⟩)

/-- One common finite stage contains every item of any given finite
continuation. Only record independence of permission is used. -/
theorem cofinal (two : OnlyTwo L) (h : Runs F L p) (fair : Ordered F L p) :
    Cofinal F L p := by
  intro t k
  induction k with
  | refl => exact ⟨0,fun _ d => d⟩
  | @act r u v _ a ih =>
    obtain ⟨n,sub⟩ := ih
    have present : ∃ j, n ≤ j ∧ made u v ∈ p j := by
      by_cases m : made u v ∈ p n
      · exact ⟨n,Nat.le_refl _,m⟩
      obtain ⟨j,le,eq⟩ := fair n u v
        ⟨sub _ a.1,sub _ a.2.1,a.2.2.1,two _ _ _ _ a.2.2.2.1,m⟩
      exact ⟨j+1,by omega,by rw [eq]; exact List.mem_cons_self⟩
    obtain ⟨j,le,mem⟩ := present
    refine ⟨j,?_⟩
    intro x hx
    rcases List.mem_cons.mp hx with rfl|d
    · exact mem
    · exact (advances h le).sub F _ (sub _ d)

theorem sufficient (h : Runs F L p) (co : Cofinal F L p) : Exhaustive F L p := by
  intro x
  refine ⟨possible h,?_⟩
  rintro ⟨t,k,d⟩
  obtain ⟨n,sub⟩ := co t k
  exact ⟨n,sub x d⟩

theorem exact (two : OnlyTwo L) (h : Runs F L p) :
    Ordered F L p ↔ Exhaustive F L p :=
  ⟨fun fair => sufficient h (cofinal two h fair), necessary h⟩

/-- The union contains the result of every persistent permitted positive
pair of items it contains. Membership concerns constructions, not rows. -/
def Closed (F : Frame M) (L : Law M) (p : Nat → Rec M) :=
  ∀ u v, Occurs p u → Occurs p v → F.B (mean F u) (mean F v) = true →
    L (p 0) u v → Occurs p (made u v)

theorem closed_iff (two : OnlyTwo L) (h : Runs F L p) :
    Ordered F L p ↔ Closed F L p := by
  constructor
  · rintro fair u v ⟨i,a⟩ ⟨j,b⟩ pos law
    let n := max i j
    by_cases m : made u v ∈ p n
    · exact ⟨n,m⟩
    obtain ⟨k,_,d⟩ := fair n u v ⟨(advances h (Nat.le_max_left i j)).sub F _ a,
      (advances h (Nat.le_max_right i j)).sub F _ b,pos,two _ _ _ _ law,m⟩
    exact ⟨k+1,by rw [d]; exact List.mem_cons_self⟩
  · intro cl n u v a
    exact event h a.2.2.2.2 (cl u v ⟨n,a.1⟩ ⟨n,a.2.1⟩ a.2.2.1 (two _ _ _ _ a.2.2.2.1))

/-! Existence. A slot refers to a pair of stable positions, counted from the
old end of the record. Revisit each pair at unboundedly many stages, doing
some other allowed act if the designated pair is not currently enabled. -/
private def code (i j : Nat) := (i+j)*(i+j)+i

private theorem inject {i j k l : Nat} (eq : code i j = code k l) : i = k ∧ j = l := by
  have lt (a b d t : Nat) (h : a+b < d+t) : code a b < code d t := by
    have q := Nat.mul_le_mul (show a+b+1 ≤ d+t from h) h
    rw [Nat.succ_mul,Nat.mul_succ] at q
    unfold code
    omega
  have e : i+j = k+l := by
    have n : ¬ i+j < k+l := fun h => Nat.ne_of_lt (lt i j k l h) eq
    have m : ¬ k+l < i+j := fun h => Nat.ne_of_lt (lt k l i j h) eq.symm
    omega
  unfold code at eq
  rw [e] at eq
  omega

private theorem slots : ∃ w : Nat → Nat × Nat, ∀ n i j, ∃ k, n ≤ k ∧ w k = (i,j) := by
  have atTime (k : Nat) :
      ∃ p : Nat × Nat, ∀ n i j, code n (code i j) = k → p = (i,j) := by
    by_cases h : ∃ n i j, code n (code i j) = k
    · obtain ⟨n,i,j,rfl⟩ := h
      refine ⟨(i,j),?_⟩
      intro a b d e
      obtain ⟨rfl,rfl⟩ := inject (inject e).2
      rfl
    · exact ⟨(0,0),fun n i j e => (h ⟨n,i,j,e⟩).elim⟩
  exact ⟨fun k => (atTime k).choose,fun n i j =>
    ⟨code n (code i j),Nat.le_add_left _ _,(atTime _).choose_spec n i j rfl⟩⟩

private theorem stable {r t : Rec M} (k : Later F L r t) {u : Thing M} {i : Nat}
    (h : r.reverse[i]? = some u) : t.reverse[i]? = some u := by
  induction k with
  | refl => exact h
  | act _ _ ih =>
    obtain ⟨lt,_⟩ := List.getElem?_eq_some_iff.mp ih
    rw [List.reverse_cons,List.getElem?_append_left lt,ih]

def Live (F : Frame M) (L : Law M) (r : Rec M) :=
  ∀ t, Later F L r t → ∃ u v, Allowed F L t u v

private def Priority (F : Frame M) (L : Law M) (ij : Nat × Nat) (r t : Rec M) :=
  (∃ u v, Allowed F L r u v ∧ t = made u v :: r) ∧
  ∀ u v, r.reverse[ij.1]? = some u → r.reverse[ij.2]? = some v →
    Allowed F L r u v → t = made u v :: r

private theorem choose_step {r : Rec M} (live : Live F L r) (ij : Nat × Nat)
    (t : {t // Later F L r t}) :
    ∃ z : {t // Later F L r t}, Priority F L ij t.val z.val := by
  by_cases h : ∃ u v, t.val.reverse[ij.1]? = some u ∧ t.val.reverse[ij.2]? = some v ∧
      Allowed F L t.val u v
  · obtain ⟨u,v,i,j,a⟩ := h
    refine ⟨⟨_,.act t.property a⟩,⟨u,v,a,rfl⟩,?_⟩
    intro x y b d _
    cases Option.some.inj (i.symm.trans b)
    cases Option.some.inj (j.symm.trans d)
    rfl
  · obtain ⟨u,v,a⟩ := live t.val t.property
    exact ⟨⟨_,.act t.property a⟩,⟨u,v,a,rfl⟩,fun x y b d k => (h ⟨x,y,b,d,k⟩).elim⟩

def ExistsRun (F : Frame M) (L : Law M) (r : Rec M) :=
  ∃ p, p 0 = r ∧ Runs F L p ∧ Ordered F L p

theorem schedule (two : OnlyTwo L) {r : Rec M} (live : Live F L r) : ExistsRun F L r := by
  obtain ⟨w,hit⟩ := slots
  let build : Nat → {t // Later F L r t} :=
    Nat.rec ⟨r,.refl⟩ (fun n t => (choose_step live (w n) t).choose)
  let q := fun n => (build n).val
  have step (n : Nat) : Priority F L (w n) (q n) (q (n+1)) :=
    (choose_step live (w n) (build n)).choose_spec
  have run : Runs F L q := fun n => (step n).1
  refine ⟨q,rfl,run,?_⟩
  intro n u v a
  apply event run a.2.2.2.2
  obtain ⟨i,x⟩ := List.mem_iff_getElem?.mp (List.mem_reverse.mpr a.1)
  obtain ⟨j,y⟩ := List.mem_iff_getElem?.mp (List.mem_reverse.mpr a.2.1)
  obtain ⟨k,le,d⟩ := hit n i j
  by_cases h : made u v ∈ q k
  · exact ⟨k,h⟩
  have advance := advances run le
  have pick := (step k).2
  rw [d] at pick
  have e := pick u v (stable advance x) (stable advance y)
    ⟨advance.sub F _ a.1,advance.sub F _ a.2.1,a.2.2.1,two _ _ _ _ a.2.2.2.1,h⟩
  exact ⟨k+1,by rw [e]; exact List.mem_cons_self⟩

theorem exists_iff (two : OnlyTwo L) (r : Rec M) : ExistsRun F L r ↔ Live F L r := by
  refine ⟨?_,schedule two⟩
  rintro ⟨q,rfl,h,fair⟩ t reach
  obtain ⟨n,sub⟩ := cofinal two h fair _ reach
  obtain ⟨u,v,a,d⟩ := h n
  obtain ⟨z,k,incl⟩ := order_shuts_nothing F two reach (advances h (Nat.zero_le (n+1)))
  apply Classical.byContradiction
  intro none
  have stuck (s) (g : Later F L t s) : s = t := by
    induction g with
    | refl => rfl
    | @act s x y _ allowed ih =>
      subst s
      exact (none ⟨x,y,allowed⟩).elim
  have e := incl (made u v) (by rw [d]; exact List.mem_cons_self)
  rw [stuck z k] at e
  exact a.2.2.2.2 (sub _ e)

/-- Specialization to the four historical permission hypotheses. Even
infinite fair *existence* requires a positive pair in this actual start. -/
theorem positive_iff (two : OnlyTwo L) (mg : ByMeaning F L)
    (nn : NoNames F L) (act : Acts F L) (r : Rec M) :
    ExistsRun F L r ↔ ∃ u ∈ r, ∃ v ∈ r, F.B (mean F u) (mean F v) = true := by
  rw [exists_iff two]
  constructor
  · intro live
    obtain ⟨u,v,a⟩ := live r .refl
    exact ⟨u,a.1,v,a.2.1,a.2.2.1⟩
  · exact fun edge _ k => never_stops F two mg nn act edge k

theorem positive_closure (two : OnlyTwo L) (mg : ByMeaning F L)
    (nn : NoNames F L) (act : Acts F L) (h : Runs F L p) :
    Ordered F L p ↔ ∀ u v, Occurs p u → Occurs p v →
      F.B (mean F u) (mean F v) = true → Occurs p (made u v) := by
  rw [closed_iff two h]
  exact ⟨fun cl u v a b e => cl u v a b e (every_other F two mg nn act _ _ _ e),
    fun cl u v a b e _ => cl u v a b e⟩

section Tables
open Realize Positive
variable {I V : Type} [Add V] [Zero V] {f : Orbit.Form V}
variable {law : Law V} {q : Nat → Rec V}

theorem tree (two : OnlyTwo law) (mg : ByMeaning (frame f) law)
    (nn : NoNames (frame f) law) (act : Acts (frame f) law)
    (h : Runs (frame f) law q) (fair : Ordered (frame f) law q)
    (s : I → Thing V) (inputs : ∀ i, s i ∈ q 0) (sound : Record.Complete f (q 0))
    (u : Tree I) :
    (∃ n, ∀ m, n ≤ m → Record.write s u ∈ q m) ↔ Works f (fun i => val f (s i)) u := by
  rw [← persistent h,(exact two h).mp fair,Record.exact_tree f two mg nn act s inputs sound]

/-- The same finite recognizer works for every candidate list of inputs.
The negative direction holds even on unfair runs. -/
theorem recognize (two : OnlyTwo law) (mg : ByMeaning (frame f) law)
    (nn : NoNames (frame f) law) (act : Acts (frame f) law)
    (e : I → V) (c : Orbit.Connected f e) (edge : ∃ i j, f.B (e i) (e j) = true)
    (pairs : List (I × I)) (all : ∀ i j, (i,j) ∈ pairs) :
    ∃ u : Tree I, ∀ s : I → Thing V, ∀ p : Nat → Rec V, (∀ i, s i ∈ p 0) →
      Record.Complete f (p 0) → Runs (frame f) law p →
      let matchTable := Local.Match f e (fun i => val f (s i))
      (¬ matchTable → ∀ n, Record.write s u ∉ p n) ∧
      (Ordered (frame f) law p → (matchTable ↔ ∃ n, ∀ m, n ≤ m → Record.write s u ∈ p m)) := by
  obtain ⟨u,k⟩ := Positive.recognize c edge pairs all
  refine ⟨u,?_⟩
  intro s p input sound h
  constructor
  · intro diff n present
    exact diff ((k _).mp (Record.present f s
      (Record.later f sound (advances h (Nat.zero_le n))) u present))
  · intro fair
    exact ((tree two mg nn act h fair s input sound u).trans (k _)).symm

end Tables

#print axioms advances
#print axioms persistent
#print axioms possible
#print axioms event
#print axioms necessary
#print axioms cofinal
#print axioms sufficient
#print axioms exact
#print axioms closed_iff
#print axioms schedule
#print axioms exists_iff
#print axioms positive_iff
#print axioms positive_closure
#print axioms tree
#print axioms recognize
end Fair
