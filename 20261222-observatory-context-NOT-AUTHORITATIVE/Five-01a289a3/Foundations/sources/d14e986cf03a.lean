import Dependence
namespace Otherness
open Third Dependence
set_option autoImplicit false
variable {X : Type} {B : X → X → Bool}

-- On the actual argument pairs, neither coordinate alone accounts for otherness.
theorem relationItself (T : Table B) {a b : X} (e : B a b = true) :
    ¬ Rec Prod.fst (fun p : X × X => B p.1 p.2) ∧
    ¬ Rec Prod.snd (fun p : X × X => B p.1 p.2) := by
  constructor
  · intro h
    have eq : B a a = B a b := (Obelisk.recovery_iff_constant_on_fibres _ _).mp h (a,a) (a,b) rfl
    simp [T.diag,e] at eq
  · intro h
    have eq : B b b = B a b := (Obelisk.recovery_iff_constant_on_fibres _ _).mp h (b,b) (a,b) rfl
    simp [T.diag,e] at eq

theorem distinctInputs {a b c : X} (j : joint B a b c) : a ≠ c ∧ b ≠ c := by
  obtain ⟨x,y,h,n⟩ := j.2.1
  obtain ⟨u,v,k,m⟩ := j.2.2
  exact ⟨fun e => n (e ▸ h),fun e => m (e ▸ k)⟩


section
variable [DecidableEq X]
def thick (B : X → X → Bool) (p q : X × Fin 4) :=
  if p.1 = q.1 then p.2 != q.2 else B p.1 q.1

theorem thickTable (T : Table B) : Table (thick B) := by
  refine ⟨?_,?_,?_⟩
  · intro x y
    simp [thick,eq_comm,T.sym,bne_comm]
  · intro x
    simp [thick]
  · rintro ⟨x,i⟩ ⟨y,j⟩ h
    by_cases e : x = y
    · subst y
      symm; simpa [thick] using h (x,i)
    · obtain ⟨k,hk⟩ : ∃ k : Fin 4, i ≠ k := (by decide : ∀ i : Fin 4, ∃ k, i ≠ k) i
      have u := h (x,i)
      have v := h (x,k)
      simp [thick,Ne.symm e] at u v
      simp_all

theorem thickPreserves (T : Table B) (a b : X) : thick B (a,0) (b,0) = B a b := by
  by_cases e : a = b
  · subst b; simp [thick,T.diag]
  · simp [thick,e]

theorem obstruction (a b c : X × Fin 4) (ac : a ≠ c) (bc : b ≠ c) :
    ¬ Rec (fun x => (thick B a x,thick B b x)) (thick B c) := by
  obtain ⟨k,i,j,l⟩ := (by decide +kernel :
    ∀ x y z : Fin 4, ∃ k, x ≠ k ∧ y ≠ k ∧ z ≠ k) a.2 b.2 c.2
  have same (p : X × Fin 4) (pc : p ≠ c) (pk : p.2 ≠ k) :
      thick B p c = thick B p (c.1,k) := by
    by_cases e : p.1 = c.1
    · have n : p.2 ≠ c.2 := fun f => pc (Prod.ext e f)
      simp [thick,e,bne_iff_ne.mpr n,bne_iff_ne.mpr pk]
    · simp [thick,e]
  intro h
  have bad := (Obelisk.recovery_iff_constant_on_fibres _ _).mp h c (c.1,k)
    (Prod.ext (same a ac i) (same b bc j))
  simp [thick,l] at bad

theorem nowhere (a b c : X × Fin 4) : ¬ joint (thick B) a b c := by
  intro j
  obtain ⟨u,v⟩ := distinctInputs j
  exact obstruction a b c u v ((fibre _ _ _).mp j).1
end

-- Formal comparisons generated only at positive pairs.
abbrev Row (X : Type) := X → Bool
def diff (p q : Row X) : Row X := fun x => p x != q x
inductive Gen (B : X → X → Bool) : Row X → (Row X → Bool) → Prop
| atom (x : X) : Gen B (B x) (fun p => p x)
| step {p q f g} : Gen B p f → Gen B q g → f q = true →
    Gen B (diff p q) (diff f g)

variable {p q : Row X} {f g : Row X → Bool}
theorem distrib (u : Gen B p f) (r s : Row X) : f (diff r s) = (f r != f s) := by
  induction u with
  | atom => rfl
  | @step p q f g _ _ _ i j =>
    simp only [diff] at *
    rw [i,j]
    generalize f r = a; generalize f s = b; generalize g r = c; generalize g s = d
    cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem base (T : Table B) (v : Gen B q g) (x : X) : q x = g (B x) := by
  induction v with
  | atom y => exact T.sym y x
  | step _ _ _ i j => simp only [diff,i,j]

theorem mutualEval (T : Table B) (u : Gen B p f) (v : Gen B q g) : f q = g p := by
  induction u with
  | atom x => exact base T v x
  | step _ _ _ i j => rw [distrib v]; simp only [diff,i,j]

theorem silent (T : Table B) (u : Gen B p f) : f p = false := by
  induction u with
  | atom x => exact T.diag x
  | @step p q f g u v _ i j =>
    change (f (diff p q) != g (diff p q)) = false
    rw [distrib u,distrib v,i,j,mutualEval T u v]
    cases g p <;> rfl

def Space (B : X → X → Bool) := {r : Row X // ∃ h, Gen B r h}
noncomputable def ev (a : Space B) := Classical.choose a.property
theorem cert (a : Space B) : Gen B a.val (ev a) := Classical.choose_spec a.property
noncomputable def link (a b : Space B) := ev a b.val
def embed (B : X → X → Bool) (x : X) : Space B := ⟨B x,_,Gen.atom x⟩
theorem readBack (T : Table B) (a : Space B) (x : X) : link a (embed B x) = a.val x :=
  (base T (cert a) x).symm
theorem preserves (T : Table B) (x y : X) : link (embed B x) (embed B y) = B x y :=
  readBack T _ y

theorem fullTable (T : Table B) : Table (link (B := B)) := by
  refine ⟨fun a b => mutualEval T (cert a) (cert b),fun a => silent T (cert a),?_⟩
  intro a b h
  apply Subtype.ext
  funext x
  exact (readBack T a x).symm.trans ((h (embed B x)).trans (readBack T b x))

theorem full (T : Table B) : closed (link (B := B)) := by
  intro a b e
  let c : Space B := ⟨_,_,Gen.step (cert a) (cert b) e⟩
  refine ⟨c,?_⟩
  intro z
  rw [(fullTable T).sym c z,(fullTable T).sym a z,(fullTable T).sym b z]
  change ev z (diff a.val b.val) = (ev z a.val ^^ ev z b.val)
  rw [distrib (cert z)]

theorem everywhere (T : Table B) : inter (link (B := B)) :=
  necessary (fullTable T) (full T)

-- Every closed extension must contain all the generated restrictions.
variable {Y : Type} {D : Y → Y → Bool}
theorem liftEval (S : Table D) (C : closed D) (i : X → Y)
    (h : ∀ x y, D (i x) (i y) = B x y) (u : Gen B p f) :
    ∃ z, (∀ x, D z (i x) = p x) ∧ ∀ w, D z w = f (fun x => D w (i x)) := by
  induction u with
  | atom x => exact ⟨i x,h x,fun w => S.sym _ _⟩
  | @step p q f g _ _ e ih jh =>
    obtain ⟨a,ar,af⟩ := ih
    obtain ⟨b,br,bf⟩ := jh
    have ab : D a b = true := by rw [af,funext br,e]
    obtain ⟨z,hz⟩ := C a b ab
    refine ⟨z,?_,?_⟩
    · intro x
      rw [hz,ar,br]
      unfold diff
      cases p x <;> cases q x <;> rfl
    · intro w
      rw [hz,af,bf]
      unfold diff
      cases f (fun x => D w (i x)) <;> cases g (fun x => D w (i x)) <;> rfl

theorem least (T : Table B) (S : Table D) (C : closed D) (i : X → Y)
    (h : ∀ x y, D (i x) (i y) = B x y) :
    ∃ j : Space B → Y, (∀ a b, D (j a) (j b) = link a b) ∧
      (∀ a b, j a = j b → a = b) ∧ ∀ x, j (embed B x) = i x := by
  have chooseLift (a : Space B) : ∃ z, (∀ x, D z (i x) = a.val x) ∧
      (∀ b : Space B, ∀ w, (∀ x, D w (i x) = b.val x) → D z w = link a b) ∧
      ∀ x, a = embed B x → z = i x := by
    by_cases orig : ∃ x, a = embed B x
    · obtain ⟨x,rfl⟩ := orig
      refine ⟨i x,h x,?_,?_⟩
      · intro b w hw
        rw [S.sym,hw,(fullTable T).sym,readBack T]
      · intro y eq
        exact congrArg i (T.sep x y fun p => congrArg (fun z : Space B => z.val p) eq)
    · obtain ⟨z,zr,zf⟩ := liftEval S C i h (cert a)
      exact ⟨z,zr,fun b w hw => (zf w).trans (congrArg (ev a) (funext hw)),
        fun x eq => (orig ⟨x,eq⟩).elim⟩
  let j (a : Space B) := Classical.choose (chooseLift a)
  have k (a : Space B) := Classical.choose_spec (chooseLift a)
  refine ⟨j,fun a b => (k a).2.1 b (j b) (k b).1,?_,fun x => (k _).2.2 x rfl⟩
  intro a b eq
  apply Subtype.ext
  funext x
  exact ((k a).1 x).symm.trans ((congrArg (fun z => D z (i x)) eq).trans ((k b).1 x))

theorem finiteLeast (T : Table B) (S : Table D) (l : List Y) (all : ∀ y, y ∈ l)
    (I : inter D) (i : X → Y) (h : ∀ x y, D (i x) (i y) = B x y) :
    ∃ j : Space B → Y, (∀ a b, D (j a) (j b) = link a b) ∧
      (∀ a b, j a = j b → a = b) ∧ ∀ x, j (embed B x) = i x :=
  least T S (finiteClosure S I l all) i h

-- Joint predicates as mathematical functions, regardless of representation.
theorem intrinsic (T : Table B) {a b : X} (e : B a b = true) :
    (∃ t : Row X, Rec (fun x => (B a x,B b x)) t ∧ ¬ Rec (B a) t ∧ ¬ Rec (B b) t) ↔
    ∃ x, B a x = B b x := by
  constructor
  · rintro ⟨t,p,n,_⟩
    apply Classical.byContradiction
    intro none
    apply n
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro x y h
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mp p
    refine Prod.ext h ?_
    have nx : B a x ≠ B b x := fun g => none ⟨x,g⟩
    have ny : B a y ≠ B b y := fun g => none ⟨y,g⟩
    rw [h] at nx
    cases i : B a y <;> cases j : B b x <;> cases k : B b y <;> simp_all
  · rintro ⟨x,h⟩
    have self : diff (B a) (B b) x = false := by simp [diff,h]
    have left : diff (B a) (B b) a = true := by simp [diff,T.diag,T.sym b a,e]
    have right : diff (B a) (B b) b = true := by simp [diff,T.diag,e]
    refine ⟨diff (B a) (B b),?_,?_,?_⟩
    · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
      intro u v eq
      obtain ⟨m,n⟩ := Prod.mk.inj eq
      simp [diff,m,n]
    · intro r
      have k := (Obelisk.recovery_iff_constant_on_fibres _ _).mp r
      cases i : B a x with
      | false => exact Bool.false_ne_true (self.symm.trans ((k x a (i.trans (T.diag a).symm)).trans left))
      | true => exact Bool.false_ne_true (self.symm.trans ((k x b (i.trans e.symm)).trans right))
    · intro r
      have k := (Obelisk.recovery_iff_constant_on_fibres _ _).mp r
      cases i : B b x with
      | false => exact Bool.false_ne_true (self.symm.trans ((k x b (i.trans (T.diag b).symm)).trans right))
      | true => exact Bool.false_ne_true (self.symm.trans ((k x a (i.trans ((T.sym b a).trans e).symm)).trans left))

theorem finiteSpace (B : X → X → Bool) (l : List X) (all : ∀ x, x ∈ l) :
    ∃ s : List (Space B), ∀ a, a ∈ s := by
  classical
  have rows (m : List X) : ∃ t : List (Row X), ∀ f : Row X, ∃ g ∈ t, ∀ x ∈ m, g x = f x := by
    induction m with
    | nil => exact ⟨[fun _ => false],fun f => ⟨fun _ => false,by simp,by simp⟩⟩
    | cons x m ih =>
      obtain ⟨t,h⟩ := ih
      let edit (b : Bool) (g : Row X) := fun y => if y = x then b else g y
      refine ⟨t.map (edit false) ++ t.map (edit true),?_⟩
      intro f
      obtain ⟨g,mem,eq⟩ := h f
      refine ⟨edit (f x) g,?_,?_⟩
      · cases f x
        · exact List.mem_append_left _ (List.mem_map.mpr ⟨_,mem,rfl⟩)
        · exact List.mem_append_right _ (List.mem_map.mpr ⟨_,mem,rfl⟩)
      · intro y hy
        by_cases e : y = x
        · simp [edit,e]
        · simp [edit,e,eq y ((List.mem_cons.mp hy).resolve_left e)]
  obtain ⟨t,h⟩ := rows l
  let pack (p : Row X) : Option (Space B) :=
    if k : ∃ f, Gen B p f then some ⟨p,k⟩ else none
  refine ⟨t.filterMap pack,?_⟩
  intro a
  obtain ⟨g,mem,eq⟩ := h a.val
  have e : g = a.val := funext fun x => eq x (all x)
  subst g
  exact List.mem_filterMap.mpr ⟨_,mem,by simp [pack,a.property]; rfl⟩

#print axioms relationItself
#print axioms intrinsic
#print axioms thickTable
#print axioms thickPreserves
#print axioms obstruction
#print axioms nowhere
#print axioms fullTable
#print axioms preserves
#print axioms everywhere
#print axioms finiteSpace
#print axioms finiteLeast

def two (x y : Bool) := x != y
theorem pairOnly :
    Table two ∧ two false true = true ∧
    ¬ ∃ t : Row Bool, Rec (fun x => (two false x,two true x)) t ∧
      ¬ Rec (two false) t ∧ ¬ Rec (two true) t := by
  have t : Table two := by
    exact ⟨by decide,by decide,by decide⟩
  refine ⟨t,rfl,?_⟩
  rw [intrinsic t (by rfl : two false true = true)]
  decide

open Counter.Four in
theorem fourGap :
    (∃ t : Row (Fin 4), Rec (fun x => (cmp 0 x,cmp 1 x)) t ∧
      ¬ Rec (cmp 0) t ∧ ¬ Rec (cmp 1) t) ∧
    ∀ c, ¬ joint cmp 0 1 c := by
  refine ⟨(intrinsic tab (by rfl : cmp 0 1 = true)).mpr ⟨2,rfl⟩,?_⟩
  intro c j
  obtain ⟨u,v⟩ := distinctInputs j
  obtain ⟨d,m,n,k⟩ := (by decide +kernel :
    ∀ z : Fin 4, ∃ d, 0 ≠ d ∧ 1 ≠ d ∧ z ≠ d) c
  have recov := ((fibre _ _ _).mp j).1
  have bad := (Obelisk.recovery_iff_constant_on_fibres _ _).mp recov c d
    (Prod.ext ((bne_iff_ne.mpr u).trans (bne_iff_ne.mpr m).symm)
      ((bne_iff_ne.mpr v).trans (bne_iff_ne.mpr n).symm))
  simp [cmp,k] at bad

#print axioms pairOnly
#print axioms fourGap
end Otherness
