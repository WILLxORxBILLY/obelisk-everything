import Uniform

/- Legality of the ordered positive fragment on a fixed starting table.
   A context may contain zero, one, or several copies of its hole. -/
namespace Domain
open Recursive Recursive.Term Uniform
set_option autoImplicit false

variable {A S : Type}

def Legal (D : Table A) : Term A → Prop
  | atom _ => True
  | diff x y => Legal D x ∧ Legal D y ∧ pair D.D x y = true

abbrev Context (A : Type) := Term (Option A)

def plug (s : Term A) : Context A → Term A
  | atom none => s
  | atom (some a) => atom a
  | diff x y => diff (plug s x) (plug s y)

variable {D : Table A} {s t : Term A}

def Permissions (D : Table A) (s t : Term A) : Prop :=
  ∀ C : Context A, Legal D (plug s C) ↔ Legal D (plug t C)

/-- Row agreement passes through every node. The permission assertion
    is conditional on legality of both initial fillings. -/
theorem substitution (hs : Legal D s) (ht : Legal D t)
    (e : Same D.D s t) (C : Context A) :
    Same D.D (plug s C) (plug t C) ∧
      (Legal D (plug s C) ↔ Legal D (plug t C)) := by
  induction C with
  | atom a =>
    cases a with
    | none => exact ⟨e,fun _ => ht,fun _ => hs⟩
    | some a => exact ⟨fun _ => rfl,Iff.rfl⟩
  | diff x y hx hy =>
    rw [plug,plug]
    constructor
    · intro a
      rw [left,left,hx.1 a,hy.1 a]
    · rw [Legal,Legal,hx.2,hy.2,consistent D.sym hx.1 hy.1]

theorem permission_iff (hs : Legal D s) (ht : Legal D t) :
    Permissions D s t ↔ Same D.D s t := by
  constructor
  · intro h a
    have k := h (diff (atom none) (atom (some a)))
    change (Legal D s ∧ True ∧ pair D.D s (atom a) = true) ↔
      (Legal D t ∧ True ∧ pair D.D t (atom a) = true) at k
    exact Bool.eq_iff_iff.mpr ⟨fun b => (k.mp ⟨hs,trivial,b⟩).2.2,
      fun b => (k.mpr ⟨ht,trivial,b⟩).2.2⟩
  · exact fun e C => (substitution hs ht e C).2

/-- Permission is required on every legal pair, including silent pairs.
    The product equation is required only when the node itself is legal. -/
def Implements (D : Table A) (r : Term A → S) : Prop :=
  ∃ (b : S → S → Bool) (op : S → S → S),
    (∀ x y, Legal D x → Legal D y → b (r x) (r y) = pair D.D x y) ∧
    (∀ x y, Legal D (diff x y) → op (r x) (r y) = r (diff x y))

def Kernel (D : Table A) (r : Term A → S) : Prop :=
  (∀ x y, Legal D x → Legal D y → r x = r y → Same D.D x y) ∧
  (∀ x y u v, Legal D (diff x y) → Legal D (diff u v) →
    r x = r u → r y = r v → r (diff x y) = r (diff u v))

theorem kernel_iff (D : Table A) (r : Term A → S) :
    Implements D r ↔ Kernel D r := by
  constructor
  · rintro ⟨b,op,test,fire⟩
    constructor
    · intro x y hx hy e a
      rw [← test x (atom a) hx trivial,← test y (atom a) hy trivial,e]
    · intro x y u v h k e f
      rw [← fire x y h,← fire u v k,e,f]
  · rintro ⟨rows,congr⟩
    classical
    obtain ⟨a,_,_⟩ := D.hit
    have reps (i : S) : ∃ x, Legal D x ∧ (∀ y, Legal D y → r y = i → r x = i) := by
      by_cases h : ∃ y, Legal D y ∧ r y = i
      · obtain ⟨y,hy,e⟩ := h
        exact ⟨y,hy,fun _ _ _ => e⟩
      · exact ⟨atom a,trivial,fun y hy e => False.elim (h ⟨y,hy,e⟩)⟩
    let pick (i : S) := Classical.choose (reps i)
    have ok (i : S) : Legal D (pick i) := (Classical.choose_spec (reps i)).1
    have back (x : Term A) (hx : Legal D x) : r (pick (r x)) = r x :=
      (Classical.choose_spec (reps (r x))).2 x hx rfl
    have test (x y : Term A) (hx : Legal D x) (hy : Legal D y) :
        pair D.D (pick (r x)) (pick (r y)) = pair D.D x y :=
      consistent D.sym (rows _ _ (ok _) hx (back x hx)) (rows _ _ (ok _) hy (back y hy))
    refine ⟨fun i j => pair D.D (pick i) (pick j),
      fun i j => r (diff (pick i) (pick j)),test,?_⟩
    intro x y h
    obtain ⟨hx,hy,hit⟩ := h
    exact congr _ _ _ _ ⟨ok _,ok _,(test x y hx hy).trans hit⟩
      ⟨hx,hy,hit⟩ (back x hx) (back y hy)

def row (D : Table A) (x : Term A) (a : A) := pair D.D x (atom a)

/-- The seed row itself realizes the largest permitted equality. -/
theorem row_implements (D : Table A) : Implements D (row D) := by
  apply (kernel_iff _ _).mpr
  constructor
  · exact fun _ _ _ _ e a => congrFun e a
  · intro x y u v _ _ e f
    funext a
    change xor (row D x a) (row D y a) = xor (row D u a) (row D v a)
    rw [e,f]

def Respects (D : Table A) (r : Term A → S) :=
  ∀ x y, Legal D x → Legal D y → r x = r y → ∀ C : Context A,
    (Legal D (plug x C) ↔ Legal D (plug y C)) ∧
    (Legal D (plug x C) → r (plug x C) = r (plug y C))

private theorem constant (x y : Term A) : plug x (Future.liftTerm y) = y := by
  induction y with
  | atom => rfl
  | diff u v hu hv => rw [Future.liftTerm,plug,hu,hv]

theorem context_iff (D : Table A) (r : Term A → S) :
    Implements D r ↔ Respects D r := by
  rw [kernel_iff]
  constructor
  · rintro ⟨rows,fire⟩ x y hx hy e C
    have h := (permission_iff hx hy).mpr (rows x y hx hy e)
    refine ⟨h C,?_⟩
    induction C with
    | atom a =>
      cases a with
      | none => exact fun _ => e
      | some _ => exact fun _ => rfl
    | diff u v hu hv =>
      intro k
      have g := (h (diff u v)).mp k
      rw [plug,Legal] at k
      exact fire _ _ _ _ k g (hu k.1) (hv k.2.1)
  · intro h
    constructor
    · intro x y hx hy e
      exact (permission_iff hx hy).mp fun C => (h x y hx hy e C).1
    · intro x y u v hxy huv ex ey
      rw [Legal] at hxy huv
      have a := h x u hxy.1 huv.1 ex (diff (atom none) (Future.liftTerm y))
      have b := h y v hxy.2.1 huv.2.1 ey (diff (Future.liftTerm u) (atom none))
      simp only [plug,constant] at a b
      exact (a.2 hxy).trans (b.2 (a.1.mp hxy))

def extend (D : Table A) (d : A → Bool) : Table (Option A) where
  D := Future.add D.D d
  sym := (Future.extension D.sym D.diag d).1
  diag := (Future.extension D.sym D.diag d).2.1
  hit := by
    obtain ⟨a,b,h⟩ := D.hit
    exact ⟨some a,some b,h⟩

theorem old_legal (D : Table A) (d : A → Bool) (x : Term A) :
    Legal (extend D d) (Future.liftTerm x) ↔ Legal D x := by
  induction x with
  | atom => exact Iff.rfl
  | diff x y hx hy =>
    rw [Future.liftTerm,Legal,Legal,hx,hy]
    exact and_congr_right fun _ => and_congr_right fun _ =>
      iff_of_eq (congrArg (· = true) (Future.preserved D.D d x y))

def AllExtensions (D : Table A) (s t : Term A) : Prop :=
  ∀ d, Permissions (extend D d) (Future.liftTerm s) (Future.liftTerm t)

theorem extensions_iff (hs : Legal D s) (ht : Legal D t) :
    AllExtensions D s t ↔ ∀ d, read d s = read d t := by
  have eqv (d : A → Bool) := permission_iff
    ((old_legal D d s).mpr hs) ((old_legal D d t).mpr ht)
  constructor
  · intro h d
    exact (Future.fresh D.D d s).symm.trans
      (((eqv d).mp (h d) none).trans (Future.fresh D.D d t))
  · intro h d
    apply (eqv d).mpr
    intro a
    cases a with
    | none => exact (Future.fresh D.D d s).trans ((h d).trans (Future.fresh D.D d t).symm)
    | some a =>
      exact (Future.preserved D.D d s (atom a)).trans
        ((h (fun i => D.D i a)).trans (Future.preserved D.D d t (atom a)).symm)

theorem mask_iff [DecidableEq A] (all : List A) (covers : ∀ i, i ∈ all)
    (hs : Legal D s) (ht : Legal D t) :
    AllExtensions D s t ↔ ∀ i, read (Future.bit i) s = read (Future.bit i) t :=
  (extensions_iff hs ht).trans (Future.parity all covers s t)

-- No enumeration of A is needed for a pair of finite expressions.
def leaves : Term A → List A
  | atom a => [a]
  | diff x y => leaves x ++ leaves y

private theorem zero_on (x : Term A) (d : A → Bool)
    (h : ∀ a, a ∈ leaves x → d a = false) : read d x = false := by
  induction x with
  | atom a => exact h a (by simp [leaves])
  | diff x y hx hy =>
    rw [Recursive.read,hx (fun a ha => h a (List.mem_append_left _ ha)),
      hy (fun a ha => h a (List.mem_append_right _ ha))]
    rfl

theorem mask_any [DecidableEq A] (hs : Legal D s) (ht : Legal D t) :
    AllExtensions D s t ↔ ∀ i, read (Future.bit i) s = read (Future.bit i) t := by
  rw [extensions_iff hs ht]
  refine ⟨fun e i => e (Future.bit i),?_⟩
  intro e
  have aux (l : List A) (d : A → Bool)
      (support : ∀ i, i ∈ leaves s ++ leaves t → d i = true → i ∈ l) :
      read d s = read d t := by
    induction l generalizing d with
    | nil =>
      have z (i) (hi : i ∈ leaves s ++ leaves t) : d i = false :=
        Bool.eq_false_iff.mpr fun h => List.not_mem_nil (support i hi h)
      rw [zero_on s d (fun a h => z a (List.mem_append_left _ h)),
        zero_on t d (fun a h => z a (List.mem_append_right _ h))]
    | cons a l ih =>
      let rest := fun i => if i = a then false else d i
      have hrest : read rest s = read rest t := by
        apply ih
        intro i hi b
        by_cases ha : i = a
        · simp [rest,ha] at b
        · exact (List.mem_cons.mp (support i hi (by simpa [rest,ha] using b))).resolve_left ha
      cases b : d a with
      | false =>
        have eq : d = rest := by
          funext i
          by_cases h : i = a <;> simp [rest,h,b]
        rw [eq,hrest]
      | true =>
        have eq : d = fun i => xor (Future.bit a i) (rest i) := by
          funext i
          by_cases h : i = a <;> simp [Future.bit,rest,h,b]
        rw [eq,Future.linear,Future.linear,e,hrest]
  exact fun d => aux _ d (fun _ h _ => h)

#print axioms substitution
#print axioms permission_iff
#print axioms kernel_iff
#print axioms row_implements
#print axioms context_iff
#print axioms old_legal
#print axioms extensions_iff
#print axioms mask_iff
#print axioms mask_any
end Domain
