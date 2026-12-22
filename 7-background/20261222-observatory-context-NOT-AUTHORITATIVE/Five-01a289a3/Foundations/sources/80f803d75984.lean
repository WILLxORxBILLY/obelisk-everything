import Obelisk
import Storage

namespace Address
open Futures Weights Refinement RecursiveReader
set_option autoImplicit false
local notation "A" => false
local notation "B" => true
local notation "E" => RecursiveReader.code

-- The only test. A completed comparison at every successive reduction.
def closed (w : Word) : Prop :=
  if w = [] then True else rest none w = none ∧ closed (scan none w)
termination_by w.length
decreasing_by
  have := RecursiveStorage.contract w
  have : w.length ≠ 0 := fun h => by rename_i ne; exact ne (List.eq_nil_of_length_eq_zero h)
  omega

theorem unfoldClosed (w : Word) :
    closed w ↔ rest none w = none ∧ closed (scan none w) := by
  by_cases e : w = []
  · subst w; simp only [rest,scan,true_and]
  · rw [closed,ite_eq_right e]

def response (x : Word) := fun v : Word => closed (x++v)
def Eqv (x y : Word) := response x = response y

theorem eqv (x y : Word) :
    Eqv x y ↔ ∀ v : Word, closed (x++v) ↔ closed (y++v) := by
  exact ⟨fun e v => Iff.of_eq (congrFun e v),fun h => funext fun v => propext (h v)⟩

theorem extend {x y : Word} (e : Eqv x y) (w : Word) : Eqv (x++w) (y++w) := by
  apply (eqv _ _).mpr
  intro v
  simpa only [List.append_assoc] using (eqv _ _).mp e (w++v)

theorem restJoin (q : Cell) (x y : Word) : rest q (x++y) = rest (rest q x) y := by
  induction x generalizing q with
  | nil => rfl
  | cons b x ih => simp only [List.cons_append,rest,ih]

-- Wrapping a word is syntax. No bank of sites occurs in the test or its state.
def mark (b : Bool) : Word := if b then [A] else []
def wrap (b : Bool) (x : Word) := E (E x) ++ mark b

theorem wrapTest (b : Bool) (x v : Word) :
    closed (wrap b x ++ v) ↔
      rest none (mark b ++ v) = none ∧
      rest none (scan none (mark b ++ v)) = none ∧
      closed (x ++ scan none (scan none (mark b ++ v))) := by
  rw [wrap,List.append_assoc,unfoldClosed,(decode _ _).2,(decode _ _).1,
    unfoldClosed (E x ++ _),(decode _ _).2,(decode _ _).1]

theorem wrapEq {x y : Word} (e : Eqv x y) (b : Bool) : Eqv (wrap b x) (wrap b y) := by
  apply (eqv _ _).mpr
  intro v
  rw [wrapTest,wrapTest, (eqv x y).mp e]

-- A short word is a command on the outer comparison and its child.
def Gate (b : Bool) (w : Word) (c : Bool) (u : Word) : Prop :=
  rest none (mark b ++ w) = rest none (mark c) ∧
  rest none (scan none (mark b ++ w)) = none ∧
  scan none (scan none (mark b ++ w)) = u

theorem gateActs {b c : Bool} {w u : Word} (h : Gate b w c u) (x : Word) :
    Eqv (wrap b x ++ w) (wrap c (x++u)) := by
  apply (eqv _ _).mpr
  intro v
  rw [List.append_assoc,wrapTest,wrapTest,← List.append_assoc,
    restJoin none (mark b ++ w),joinScan none (mark b ++ w),h.1,
    restJoin none (scan none (mark b ++ w)),joinScan none (scan none (mark b ++ w)),
    h.2.1,h.2.2,restJoin none (mark c),joinScan none (mark c)]
  have clear : scan none (mark c) = [] := by cases c <;> rfl
  rw [clear,List.nil_append,List.append_assoc]

def pulse : Bool → Word
  | A => [B,B,A,B,B,A]
  | B => [B,A,B,B,A,B,B,A,B,A]
def carry : Word := [B,B,A,A]

theorem elementary :
    (∀ b : Bool, Gate b [A] (!b) []) ∧
    (∀ b a : Bool, Gate b (pulse a) b [a]) ∧
    (∀ b : Bool, Gate b carry b (mark b)) := by
  unfold Gate
  decide +kernel

theorem toggle (b : Bool) (x : Word) : Eqv (wrap b x ++ [A]) (wrap (!b) x) := by
  simpa only [List.append_nil] using gateActs (elementary.1 b) x

def route (w : Word) : Word := w.flatMap pulse

theorem through (b : Bool) (x w : Word) :
    Eqv (wrap b x ++ route w) (wrap b (x++w)) := by
  induction w generalizing x with
  | nil => simp [route,Eqv]
  | cons a w ih =>
    rw [show route (a::w) = pulse a ++ route w from rfl,← List.append_assoc]
    have e := extend (gateActs (elementary.2.1 b a) x) (route w)
    unfold Eqv at *
    rw [e,ih,List.append_assoc,List.singleton_append]

def store : Word → Word
  | [] => []
  | b::s => wrap b (store s)

def flip : ℕ → Word
  | 0 => [A]
  | i+1 => route (flip i)

def change : ℕ → Word → Word
  | _,[] => []
  | 0,b::s => (!b)::s
  | i+1,b::s => b::change i s

theorem address (i : ℕ) (s : Word) (ok : i < s.length) :
    Eqv (store s ++ flip i) (store (change i s)) := by
  induction i generalizing s with
  | zero =>
    cases s with
    | nil => simp at ok
    | cons a s => exact toggle a (store s)
  | succ i ih =>
    cases s with
    | nil => simp at ok
    | cons b s =>
      rw [store,flip,change,store]
      exact Eq.trans (through b _ _) (wrapEq (ih s (Nat.lt_of_succ_lt_succ ok)) b)

theorem appendZero (s : Word) : store (s++[A]) = store s := by
  induction s with
  | nil => rfl
  | cons b s ih => rw [List.cons_append,store,store,ih]

theorem chain {x y z w : Word} (e : Eqv (x++w) y) {v : Word}
    (h : Eqv (y++v) z) : Eqv (x++(w++v)) z := by
  rw [← List.append_assoc]
  exact Eq.trans (extend e v) h

theorem test {x y : Word} (e : Eqv x y) : closed x ↔ closed y := by
  simpa only [List.append_nil] using (eqv _ _).mp e []

theorem endTest (b : Bool) (x : Word) : closed (wrap b x) ↔ b=A ∧ closed x := by
  have e := wrapTest b x []
  cases b <;> simpa [mark,rest,scan,Elapsed.storeNext] using e

def undo : Word → Word
  | [] => []
  | b::s => mark b ++ route (undo s)

theorem addMark (b a : Bool) (x : Word) :
    Eqv (wrap b x ++ mark a) (wrap (b ^^ a) x) := by
  cases a with
  | false => simp [mark,Eqv]
  | true => simpa only [mark,↓reduceIte,Bool.xor_true] using toggle b x

theorem reads (s t : Word) (len : s.length = t.length) :
    closed (store s ++ undo t) ↔ s = t := by
  induction s generalizing t with
  | nil =>
    have : t = [] := List.eq_nil_of_length_eq_zero len.symm
    subst t
    change closed [] ↔ _ 
    rw [closed]
    simp
  | cons b s ih =>
    cases t with
    | nil => simp at len
    | cons a t =>
      rw [store,undo,test (chain (addMark b a _) (through _ _ _)),endTest,
        ih _ (Nat.succ.inj len),List.cons.injEq]
      cases b <;> cases a <;> simp

-- The one physical input word acts without knowing either logical value.
theorem controlled (a b : Bool) (x : Word) :
    Eqv (wrap a (wrap b x) ++ carry) (wrap a (wrap (b ^^ a) x)) :=
  Eq.trans (gateActs (elementary.2.2 a) _) (wrapEq (addMark b a x) a)

def far : ℕ → Word
  | 0 => carry
  | n+1 => carry ++ (route (far n) ++ (carry ++ route (far n)))

theorem distant (a : Bool) (s : Word) (b : Bool) :
    Eqv (wrap a (store (s++[b])) ++ far s.length) (wrap a (store (s++[b ^^ a]))) := by
  induction s generalizing a b with
  | nil => exact controlled a b []
  | cons c s ih =>
    simp only [List.cons_append,List.length_cons,store,far]
    have relay (j k : Bool) :
        Eqv (wrap a (wrap j (store (s++[k]))) ++ route (far s.length))
          (wrap a (wrap j (store (s++[k ^^ j])))) := by
      exact Eq.trans (through a _ _) (wrapEq (ih j k) a)
    have e := chain (controlled a c (store (s++[b])))
      (chain (relay (c ^^ a) b)
        (chain (controlled a (c ^^ a) _) (relay ((c ^^ a) ^^ a) (b ^^ (c ^^ a)))))
    have cancel : ((c ^^ a) ^^ a) = c := by cases a <;> cases c <;> rfl
    have last : ((b ^^ (c ^^ a)) ^^ c) = (b ^^ a) := by cases a <;> cases b <;> cases c <;> rfl
    rw [cancel,last] at e
    exact e

-- The length of the prefix and the remaining gap determine the command,
-- independently of the contents of any of the letters.
def send : ℕ → ℕ → Word
  | 0,k => far k
  | i+1,k => route (send i k)

theorem transfer (u v : Word) (a b : Bool) :
    Eqv (store (u ++ a::(v++[b])) ++ send u.length v.length)
      (store (u ++ a::(v++[b ^^ a]))) := by
  induction u with
  | nil => exact distant a v b
  | cons c u ih =>
    simp only [List.cons_append,List.length_cons,store,send]
    exact Eq.trans (through c _ _) (wrapEq ih c)

theorem copy (u v : Word) (a : Bool) :
    Eqv (store (u ++ a::v) ++ send u.length v.length)
      (store ((u ++ a::v)++[a])) := by
  have e := transfer u v a A
  rw [Bool.false_xor,← List.cons_append,← List.append_assoc,appendZero] at e
  simpa only [List.append_assoc,List.cons_append] using e

theorem eraseCopy (u v : Word) (a : Bool) :
    Eqv (store ((u ++ a::v)++[a]) ++ send u.length v.length)
      (store (u ++ a::v)) := by
  have e := transfer u v a a
  have z : (a ^^ a) = A := by cases a <;> rfl
  rw [z] at e
  have k := appendZero (u ++ a::v)
  rw [List.append_assoc,List.cons_append] at k
  rw [k] at e
  simpa only [List.append_assoc,List.cons_append] using e

-- Observable directly at the boundary, without consulting any stack.
theorem probeCopy (u v : Word) (a : Bool) :
    closed (store (u ++ a::v) ++ send u.length v.length ++ undo ((u ++ a::v)++[B])) ↔ a=B := by
  rw [(eqv _ _).mp (copy u v a),reads _ _ (by simp)]
  simp

-- A single binary meeting returning one of the two bare alternatives and
-- respecting the only nontrivial renaming cannot depend on both inputs.
def neutral (op : Bool → Bool → Bool) :=
  ∀ a b, op (!a) (!b) = !(op a b)

theorem projection :
    ∀ op : Bool → Bool → Bool, neutral op →
      (∃ s : Bool, ∀ a b, op a b = (a ^^ s)) ∨
      (∃ s : Bool, ∀ a b, op a b = (b ^^ s)) := by
  unfold neutral
  decide +kernel

inductive Formula (I : Type) where
  | atom : I → Formula I
  | meet : Formula I → Formula I → Formula I

def eval {I : Type} (op : Bool → Bool → Bool) (x : I → Bool) : Formula I → Bool
  | .atom i => x i
  | .meet a b => op (eval op x a) (eval op x b)

theorem collapses {I : Type} (op : Bool → Bool → Bool) (n : neutral op) (t : Formula I) :
    ∃ (i : I) (b : Bool), ∀ x : I → Bool, eval op x t = (x i ^^ b) := by
  induction t with
  | atom i => exact ⟨i,A,fun x => by simp [eval]⟩
  | meet a b ha hb =>
    rcases projection op n with ⟨s,e⟩|⟨s,e⟩
    · obtain ⟨i,c,h⟩ := ha
      exact ⟨i,c ^^ s,fun x => by rw [eval,e,h,Bool.xor_assoc]⟩
    · obtain ⟨i,c,h⟩ := hb
      exact ⟨i,c ^^ s,fun x => by rw [eval,e,h,Bool.xor_assoc]⟩

-- Full response complexity of the single closure test.
def front (q : Cell) (f : Word → Prop) (w : Word) : Prop :=
  rest q w = none ∧ f (scan q w)

theorem frontSeed (q : Cell) (x : Word) :
    response (E x ++ Elapsed.sample q) = front q (response x) := by
  funext v
  unfold response front
  rw [List.append_assoc,unfoldClosed,(decode _ _).1,(decode _ _).2,
    (ready _ _).1,(ready _ _).2]

theorem clearTest (q : Cell) (f : Word → Prop) (v : Word) :
    front q f (Elapsed.sample q ++ E v) ↔ f v := by
  have h := decode v []
  simp only [List.append_nil,rest,scan] at h
  cases q <;> simp [Elapsed.sample,front,rest,scan,Elapsed.storeNext,h]

theorem finishSeed (s : List Cell) : ∃ w, response (seed s) w := by
  induction s with
  | nil =>
    refine ⟨[],?_⟩
    change closed []
    rw [closed]
    simp
  | cons q s ih =>
    obtain ⟨v,h⟩ := ih
    rw [seed,frontSeed]
    exact ⟨_,(clearTest q _ v).mpr h⟩

theorem oppositeEnd (q r : Cell) (v : Word) (ne : q.isSome ≠ r.isSome) :
    ¬ (rest q v = none ∧ rest r v = none) := by
  induction v generalizing q r with
  | nil => cases q <;> cases r <;> simp_all [rest]
  | cons b w ih =>
    rw [rest,rest]
    apply ih
    cases q <;> cases r <;> simp_all [Elapsed.storeNext]

theorem adjacent (s : List Cell) (b : Bool) (v : Word) :
    ¬ (response (seed s) v ∧ response (seed s) (b::v)) := by
  cases s with
  | nil =>
    change ¬ (closed v ∧ closed (b::v))
    rw [unfoldClosed v,unfoldClosed (b::v)]
    exact fun h => oppositeEnd none (some b) v (by simp) ⟨h.1.1,h.2.1⟩
  | cons q s =>
    rw [seed,frontSeed]
    exact fun h => oppositeEnd q (Elapsed.storeNext q b) v (by cases q <;> simp [Elapsed.storeNext]) ⟨h.1.1,h.2.1⟩

theorem noCycle (s : List Cell) (a b : Bool) (ne : a ≠ b)
    (h : ∀ v, response (seed s) v ↔ response (seed s) (a::b::v)) : False := by
  obtain ⟨v,hv⟩ := finishSeed s
  have one := (h v).mp hv
  have two := (h (a::b::v)).mp one
  cases s with
  | nil =>
    change closed (a::b::v) at one
    change closed (a::b::a::b::v) at two
    rw [unfoldClosed] at one two
    simp only [scan,ite_eq_right ne] at one two
    exact adjacent [] a (a::scan none v) ⟨one.2,two.2⟩
  | cons q s =>
    rw [seed,frontSeed] at hv one two
    unfold front at hv one two
    cases q with
    | none =>
      simp only [scan,ite_eq_right ne] at one
      exact adjacent s a (scan none v) ⟨hv.2,one.2⟩
    | some c =>
      by_cases ca : c = a
      · simp only [scan,ca,↓reduceIte,ite_eq_right ne.symm] at one two
        exact adjacent s b (scan (some b) v) ⟨one.2,two.2⟩
      · have cb : c = b := by cases a <;> cases b <;> cases c <;> simp_all
        subst c
        simp only [scan,ite_eq_right ne.symm] at one
        exact adjacent s b (scan (some b) v) ⟨hv.2,one.2⟩

theorem separate {s t : List Cell} (len : s.length = t.length)
    (eq : response (seed s) = response (seed t)) : s=t := by
  induction s generalizing t with
  | nil => exact (List.eq_nil_of_length_eq_zero len.symm).symm
  | cons q s ih =>
    cases t with
    | nil => simp at len
    | cons r t =>
      obtain ⟨v,hv⟩ := finishSeed (q::s)
      have he := hv
      rw [eq] at he
      rw [seed,frontSeed] at hv he
      rw [seed,seed,frontSeed,frontSeed] at eq
      have phase : q.isSome = r.isSome := Classical.byContradiction
        (fun n => oppositeEnd q r v n ⟨hv.1,he.1⟩)
      have qr : q=r := by
        cases q with
        | none => cases r <;> simp_all
        | some a =>
          cases r with
          | none => contradiction
          | some b =>
            by_cases ab : a=b
            · rw [ab]
            exfalso
            have r1 (w : Word) : response (seed s) w ↔ response (seed t) (b::w) := by
              have k := decode w []
              simp only [List.append_nil,scan,rest] at k
              simpa only [front,rest,scan,Elapsed.storeNext,↓reduceIte,ite_eq_right (Ne.symm ab),
                k.1,k.2,true_and] using Iff.of_eq (congrFun eq (a::E w))
            have r2 (w : Word) : response (seed t) w ↔ response (seed s) (a::w) := by
              have k := decode w []
              simp only [List.append_nil,scan,rest] at k
              simpa only [front,rest,scan,Elapsed.storeNext,↓reduceIte,ite_eq_right ab,
                k.1,k.2,true_and] using Iff.of_eq (congrFun eq.symm (b::E w))
            exact noCycle s a b ab (fun w => (r1 w).trans (r2 (b::w)))
      subst r
      congr 1
      apply ih (Nat.succ.inj len)
      funext w
      apply propext
      rw [← clearTest q (response (seed s)) w,eq,clearTest]

theorem normal (d : ℕ) (w : Word) (l : w.length < 2^d) :
    response w = response (seed (live d w)) := by
  induction d generalizing w with
  | zero =>
    have : w=[] := List.eq_nil_of_length_eq_zero (by simpa using l)
    subst w; rfl
  | succ d ih =>
    have lt : (scan none w).length < 2^d := by
      have := RecursiveStorage.contract w
      rw [pow_succ] at l
      omega
    rw [live,seed,frontSeed,← ih _ lt]
    funext v
    unfold response front
    rw [unfoldClosed,restJoin,joinScan]

theorem shortest (s : List Cell) : (seed s).length < 2^s.length := by
  induction s with
  | nil => decide
  | cons q s ih =>
    rw [seed,List.length_append,OrderMemory.codeLength,List.length_cons,pow_succ]
    cases q <;> simp only [Elapsed.sample,List.length_cons,List.length_nil] <;> omega

theorem noShorter (d : ℕ) (w : Word) : (seed (live d w)).length ≤ w.length := by
  induction d generalizing w with
  | zero => exact Nat.zero_le _
  | succ d ih =>
    rw [live,seed,List.length_append,OrderMemory.codeLength]
    have budget (v : Word) :
        2 * (scan none v).length + (Elapsed.sample (rest none v)).length ≤ v.length := by
      induction v using List.twoStepInduction with
      | nil => decide
      | singleton a => decide +revert
      | cons_cons a b v h =>
        simp only [scan,rest,Elapsed.storeNext,List.length_cons]
        split
        · omega
        · rw [List.length_cons]; omega
    have := budget w
    have := ih (scan none w)
    omega

def seen (w : Word) := (play (Native.path 0) (pack w), Elapsed.menu w)

theorem sameSeen (v w : Word) : seen v = seen w :=
  Prod.ext ((loops _).2.trans (loops _).2.symm) (Elapsed.sameMenu _ _)

theorem legalSupport (x y : Word) :
    ObeliskSearch.SameFuture question (future (pack x)) (future (pack y)) := by
  have irr : ObeliskSearch.Irredundant question :=
    fun _ j n => ⟨j,rfl,fun e => n (Eq.symm e)⟩
  rw [ObeliskSearch.memory_iff irr]
  exact fun _ => by rw [show future (pack x) = future (pack y) from Elapsed.sameMenu _ _]

abbrev Short (d : ℕ) := {w : Word // w.length < 2^d}
def observable (d : ℕ) (w : Short d) := seen w.val
def goal (d : ℕ) (w : Short d) := response w.val
def exampleWord (d : ℕ) (t : Bank d) : Short d :=
  ⟨loadBank t, by simpa only [List.length_ofFn,loadBank] using shortest (List.ofFn t)⟩

theorem recovers (d : ℕ) (Z : Type) (tag : Short d → Z) :
    Native.Rec (fun w => (observable d w,tag w)) (goal d) ↔
      ∀ x y : Short d, tag x = tag y → live d x.val = live d y.val := by
  unfold Native.Rec
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h x y e
    apply separate ((liveSize _ _).trans (liveSize _ _).symm)
    rw [← normal d x.val x.property,← normal d y.val y.property]
    exact h _ _ (Prod.ext (sameSeen _ _) e)
  · intro h x y e
    unfold goal
    rw [normal d x.val x.property,normal d y.val y.property,h _ _ (Prod.mk.inj e).2]

theorem minimum (d : ℕ) :
    (∀ (Z : Type) [Fintype Z] (tag : Short d → Z),
      Native.Rec (fun w => (observable d w,tag w)) (goal d) → 3^d ≤ Fintype.card Z) ∧
    (Fintype.card (Bank d) = 3^d) ∧
    Native.Rec (fun w : Short d => (observable d w,bank d w.val)) (goal d) := by
  refine ⟨?_,size d,⟨fun z => response (seed (List.ofFn z.val.2)),fun x => ?_⟩⟩
  · intro Z inst tag ok
    rw [← size d]
    apply Fintype.card_le_of_injective (fun t : Bank d => tag (exampleWord d t))
    intro s t e
    have k := (Obelisk.recovery_iff_constant_on_fibres _ _).mp ok
      (exampleWord d s) (exampleWord d t) (Prod.ext (sameSeen _ _) e)
    exact List.ofFn_injective (separate (by simp : (List.ofFn s).length = (List.ofFn t).length) k)
  · change response (seed (List.ofFn (bank d x.val))) = response x.val
    rw [fromBank,← normal d x.val x.property]

theorem obstruction : ¬ Native.Rec seen response := by
  intro h
  have e := (Obelisk.recovery_iff_constant_on_fibres _ _).mp h [] [A] (sameSeen _ _)
  have t : closed [] := by rw [closed]; simp
  have bad : closed [A] := (test e).mp t
  have badphase := ((unfoldClosed [A]).mp bad).1
  contradiction

-- A state is any sufficient carrier for the one recursively specified reply.
-- In particular no update rule or data structure is postulated in the bound.
theorem carrier {S : Type} [Fintype S] (state : Word → S) (reply : S → Word → Prop)
    (ok : ∀ h, reply (state h) = response h) (d : ℕ) :
    3^d ≤ Fintype.card S := by
  apply (minimum d).1 S (fun w => state w.val)
  exact ⟨fun z => reply z.val.2,fun x => ok x.val⟩

theorem noFinite {S : Type} [Fintype S] (state : Word → S) (reply : S → Word → Prop) :
    ¬ ∀ h, reply (state h) = response h := by
  intro h
  have a := carrier state reply h (Fintype.card S)
  have b : Fintype.card S < 2^(Fintype.card S) := Nat.lt_two_pow_self
  exact (Nat.not_lt_of_le a) (b.trans_le (Nat.pow_le_pow_left (by decide) _))

-- No condition on the response to unmatched words.
noncomputable section
def self (f : W) : Prop :=
  ∀ w : Word, rest none w = none → f w = f (scan none w)
def row (f : W) (x : Word) : W := fun y => f (x++y)
def space (f : W) := Submodule.span ℝ (Set.range (row f))
def restrict (f : W) : space f →ₗ[ℝ] W where
  toFun z y := z.val (E y)
  map_add' := by intros; rfl
  map_smul' := by intros; rfl

theorem onCode {f : W} (h : self f) (x : Word) : f (E x) = f x := by
  have d := decode x []
  simp only [List.append_nil,scan,rest] at d
  exact (h _ d.2).trans (congrArg _ d.1)

theorem inSpace (f : W) (x : Word) : row f x ∈ space f :=
  Submodule.subset_span ⟨x,rfl⟩

def inside (f : W) (x : Word) : space f := ⟨row f x,inSpace f x⟩

theorem retract {f : W} (h : self f) (x : Word) :
    restrict f (inside f (E x)) = row f x := by
  funext y
  change f (E x ++ E y) = f (x++y)
  rw [← FiniteLaw.codeJoin,onCode h]

theorem injects {f : W} (h : self f) (fin : Module.Finite ℝ (space f)) :
    Function.Injective (restrict f) := by
  let D := restrict f
  have incl : space f ≤ LinearMap.range D := by
    apply Submodule.span_le.mpr
    rintro _ ⟨x,rfl⟩
    exact ⟨inside f (E x),retract h x⟩
  have eq := le_antisymm (LinearMap.finrank_range_le D)
    (LinearMap.finrank_le_finrank_of_injective (Submodule.inclusion_injective incl))
  have full : Function.Surjective D.rangeRestrict :=
    LinearMap.range_eq_top.mp (LinearMap.range_rangeRestrict D)
  have uniq := (LinearMap.injective_iff_surjective_of_finrank_eq_finrank
    (f:=D.rangeRestrict) eq.symm).mpr full
  exact fun _ _ e => uniq (Subtype.ext e)

theorem ties {f : W} (h : self f) (fin : Module.Finite ℝ (space f))
    (x : Word) (a : Bool) (y : Word) : f (x++a::a::y) = f (x++y) := by
  let S : Submodule ℝ (space f) :=
    { carrier := {z | ∀ v : Word, z.val (a::a::v) = z.val v}
      zero_mem' := fun _ => rfl
      add_mem' := by
        intro g k hg hk v
        exact congrArg₂ (· + ·) (hg v) (hk v)
      smul_mem' := by
        intro r g hg v
        exact congrArg (r * ·) (hg v) }
  have incl : space f ≤ LinearMap.range ((restrict f).comp S.subtype) := by
    apply Submodule.span_le.mpr
    rintro _ ⟨w,rfl⟩
    have e : inside f (E w ++ [a,a]) = inside f (E w) := by
      apply injects h fin
      funext v
      change f ((E w ++ [a,a]) ++ E v) = f (E w ++ E v)
      have k := decode v []
      simp only [List.append_nil,rest,scan] at k
      rw [List.append_assoc,List.cons_append,List.cons_append,List.nil_append]
      have p : rest none (E w ++ a::a::E v) = none := by
        rw [(decode _ _).2]; exact k.2
      rw [h _ p,(decode _ _).1,← FiniteLaw.codeJoin,onCode h]
      simp only [scan,↓reduceIte,k.1]
    have mem : inside f (E w) ∈ S := by
      intro v
      have z := congrFun (congrArg Subtype.val e) v
      change f ((E w ++ [a,a]) ++ v) = f (E w ++ v) at z
      rw [List.append_assoc] at z
      exact z
    exact ⟨⟨inside f (E w),mem⟩,retract h w⟩
  have top : S = ⊤ := FiniteLaw.coversAll S (space f) (restrict f) incl rfl
  have mem : inside f x ∈ S := by rw [top]; exact Submodule.mem_top
  exact mem y

theorem flat {f : W} (h : self f) (fin : Module.Finite ℝ (space f)) (x : Word) :
    f x = f [] := by
  have mixed (u v : Word) (a : Bool) : f (u++a::(!a)::v) = f (u++v) := by
    rw [← onCode h (u++a::(!a)::v),FiniteLaw.codeJoin]
    simp only [RecursiveReader.code,Bool.not_not]
    have z := ties h fin (E u ++ [a]) (!a) (a::E v)
    simp only [List.append_assoc,List.cons_append,List.nil_append] at z
    rw [z,ties h fin,← FiniteLaw.codeJoin,onCode h]
  induction x with
  | nil => rfl
  | cons a w ih =>
    rw [← onCode h (a::w),RecursiveReader.code]
    exact (mixed [] (E w) a).trans ((onCode h w).trans ih)

def signal : W := by
  classical
  exact fun w => if closed w then 1 else 0

theorem satisfies : self signal := by
  classical
  intro w h
  have e : closed w ↔ closed (scan none w) := by rw [unfoldClosed w,and_iff_right h]
  unfold signal
  simp only [e]

theorem infiniteRank : ¬ Module.Finite ℝ (space signal) := by
  classical
  intro fin
  have z := flat satisfies fin [A]
  have j : ¬ closed [A] := by rw [unfoldClosed]; simp [rest,Elapsed.storeNext]
  have k : closed [] := by rw [closed]; simp
  simp [signal,j,k] at z
end

-- Any single completion probe succeeds on at most one candidate in a cube.
theorem exclusive (s t : Word) (len : s.length = t.length) (v : Word)
    (a : response (store s) v) (b : response (store t) v) : s = t := by
  induction s generalizing t v with
  | nil => exact (List.eq_nil_of_length_eq_zero len.symm).symm
  | cons x s ih =>
    cases t with
    | nil => simp at len
    | cons y t =>
      unfold response at a b
      rw [store,wrapTest,restJoin] at a b
      have e : x = y := by
        by_contra ne
        exact oppositeEnd (rest none (mark x)) (rest none (mark y)) v
          (by cases x <;> cases y <;> simp_all [mark,rest,Elapsed.storeNext]) ⟨a.1,b.1⟩
      subst y
      exact congrArg (x::·) (ih _ (Nat.succ.inj len) _ a.2.2 b.2.2)

theorem twice (s t : Word) (len : s.length = t.length) :
    Eqv (store s ++ (undo t ++ undo t)) (store s) := by
  induction s generalizing t with
  | nil =>
    have : t = [] := List.eq_nil_of_length_eq_zero len.symm
    subst t; rfl
  | cons b s ih =>
    cases t with
    | nil => simp at len
    | cons a t =>
      rw [store,undo]
      have h := chain (chain (addMark b a (store s)) (through _ _ (undo t)))
        (chain (addMark (b ^^ a) a _) (through _ _ (undo t)))
      have z : ((b ^^ a) ^^ a) = b := by cases a <;> cases b <;> rfl
      rw [z,List.append_assoc (store s)] at h
      exact Eq.trans h (wrapEq (ih t (Nat.succ.inj len)) b)

abbrev Others (i j : ℕ) := (Fin i → Bool) × (Fin j → Bool)
abbrev Input (i j : ℕ) := Bool × Others i j
def arrange {i j : ℕ} (x : Input i j) : Word :=
  List.ofFn x.2.1 ++ x.1 :: List.ofFn x.2.2

theorem arrLen {i j : ℕ} (x : Input i j) : (arrange x).length = i+(j+1) := by
  simp [arrange]

theorem arrInj {i j : ℕ} : Function.Injective (@arrange i j) := by
  rintro ⟨a,s,t⟩ ⟨b,u,v⟩ h
  have l : List.ofFn s = List.ofFn u := by
    simpa [arrange,List.take_append_of_le_length] using congrArg (List.take i) h
  have su := List.ofFn_injective l
  subst u
  simp only [arrange,List.append_cancel_left_eq,List.cons.injEq] at h
  exact Prod.ext h.1 (Prod.ext rfl (List.ofFn_injective h.2))

def answers {i j : ℕ} {Z : Type} (w : Z → Word) (x : Input i j) :=
  fun z => response (store (arrange x)) (w z)
def ask {i j : ℕ} (s : Others i j) := undo (arrange (B,s))

theorem need {i j : ℕ} {Z : Type} (w : Z → Word) :
    Native.Rec (answers (i:=i) (j:=j) w) Prod.fst ↔
      ∃ b : Bool, ∀ u : Others i j, ∃ z, response (store (arrange (b,u))) (w z) := by
  unfold Native.Rec
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro ok
    by_contra! no
    obtain ⟨u,hu⟩ := no A
    obtain ⟨v,hv⟩ := no B
    exact Bool.false_ne_true (ok (A,u) (B,v) (funext fun z =>
      propext ⟨fun a => False.elim (hu z a),fun b => False.elim (hv z b)⟩))
  · rintro ⟨b,h⟩ ⟨x,u⟩ ⟨y,v⟩ e
    by_contra ne
    have imposs (z : Z) (a : answers w (x,u) z) : False := by
      have r := exclusive (arrange (x,u)) (arrange (y,v))
        ((arrLen _).trans (arrLen _).symm) (w z) a (Eq.mp (congrFun e z) a)
      exact ne (congrArg Prod.fst (arrInj r))
    by_cases bx : b=x
    · subst b
      obtain ⟨z,k⟩ := h u
      exact imposs z k
    · have by' : b=y := by cases b <;> cases x <;> cases y <;> simp_all
      subst b
      obtain ⟨z,k⟩ := h v
      exact imposs z (Eq.mpr (congrFun e z) k)

theorem accessCost (i j : ℕ) :
    (∀ (Z : Type) [Fintype Z] (w : Z → Word),
      Native.Rec (answers (i:=i) (j:=j) w) Prod.fst → 2^(i+j) ≤ Fintype.card Z) ∧
    Fintype.card (Others i j) = 2^(i+j) ∧
    Native.Rec (answers (i:=i) (j:=j) (@ask i j)) Prod.fst := by
  have card : Fintype.card (Others i j) = 2^(i+j) := by simp [Others,pow_add]
  refine ⟨?_,card,?_⟩
  · intro Z inst w ok
    obtain ⟨b,h⟩ := (need w).mp ok
    choose z hz using h
    rw [← card]
    apply Fintype.card_le_of_injective z
    intro u v e
    have hu := hz u
    rw [e] at hu
    exact congrArg Prod.snd (arrInj (exclusive _ _ ((arrLen _).trans (arrLen _).symm)
      _ hu (hz v)))
  · apply (need _).mpr
    exact ⟨B,fun u => ⟨u,(reads _ _ rfl).mpr rfl⟩⟩

-- Only the distinction between complete and incomplete is supplied.
-- No location, index, or multiplicity occurs in this recursion law.
theorem uniqueReply {T : Type} (f : Word → T) (u : T)
    (pair : ∀ w, rest none w = none → f w = f (scan none w))
    (unpaired : ∀ w, rest none w ≠ none → f w = u) (w : Word) :
    (closed w → f w = f []) ∧ (¬ closed w → f w = u) := by
  by_cases empty : w = []
  · subst w
    have e : closed [] := by rw [closed];simp
    exact ⟨fun _ => rfl,fun h => False.elim (h e)⟩
  by_cases done : rest none w = none
  · have next := uniqueReply f u pair unpaired (scan none w)
    rw [unfoldClosed w,and_iff_right done,pair w done]
    exact next
  · rw [unfoldClosed w]
    exact ⟨fun h => False.elim (done h.1),fun _ => unpaired w done⟩
termination_by w.length
decreasing_by
  have := RecursiveStorage.contract w
  have : w.length ≠ 0 := fun h => empty (List.eq_nil_of_length_eq_zero h)
  omega

theorem sameBehavior {T : Type} (f : Word → T) (u : T)
    (pair : ∀ w, rest none w = none → f w = f (scan none w))
    (unpaired : ∀ w, rest none w ≠ none → f w = u) (different : f [] ≠ u)
    (x y : Word) :
    (∀ v, f (x++v) = f (y++v)) ↔ Eqv x y := by
  rw [eqv]
  apply forall_congr'
  intro v
  have l := uniqueReply f u pair unpaired (x++v)
  have r := uniqueReply f u pair unpaired (y++v)
  by_cases a : closed (x++v) <;> by_cases b : closed (y++v)
  · simp [a,b,l.1 a,r.1 b]
  · simp [a,b,l.1 a,r.2 b,different]
  · simp [a,b,l.2 a,r.1 b,Ne.symm different]
  · simp [a,b,l.2 a,r.2 b]

-- Equivariance rules out choosing even the first letter from a fixed state.
theorem noFirst {S : Type} (swap : S → S) (s : S) (fixed : swap s = s)
    (select : S → Bool) (respects : ∀ t, select (swap t) = !(select t)) : False := by
  have z := respects s
  rw [fixed] at z
  cases e : select s <;> simp [e] at z

theorem silent : self (fun _ => 0) ∧
    (∀ v w : Word, row (fun _ => 0) v = row (fun _ => 0) w) :=
  ⟨fun _ _ => rfl,fun _ _ => rfl⟩

end Address
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskSearch.memory_iff
#print axioms RecursiveReader.loops
#print axioms RecursiveStorage.contract
#print axioms Address.unfoldClosed
#print axioms Address.eqv
#print axioms Address.extend
#print axioms Address.restJoin
#print axioms Address.wrapTest
#print axioms Address.wrapEq
#print axioms Address.gateActs
#print axioms Address.elementary
#print axioms Address.toggle
#print axioms Address.through
#print axioms Address.address
#print axioms Address.appendZero
#print axioms Address.chain
#print axioms Address.test
#print axioms Address.endTest
#print axioms Address.addMark
#print axioms Address.reads
#print axioms Address.controlled
#print axioms Address.distant
#print axioms Address.transfer
#print axioms Address.copy
#print axioms Address.eraseCopy
#print axioms Address.probeCopy
#print axioms Address.projection
#print axioms Address.collapses
#print axioms Address.frontSeed
#print axioms Address.clearTest
#print axioms Address.finishSeed
#print axioms Address.oppositeEnd
#print axioms Address.adjacent
#print axioms Address.noCycle
#print axioms Address.separate
#print axioms Address.normal
#print axioms Address.shortest
#print axioms Address.noShorter
#print axioms Address.sameSeen
#print axioms Address.legalSupport
#print axioms Address.recovers
#print axioms Address.minimum
#print axioms Address.obstruction
#print axioms Address.carrier
#print axioms Address.noFinite
#print axioms Address.onCode
#print axioms Address.inSpace
#print axioms Address.retract
#print axioms Address.injects
#print axioms Address.ties
#print axioms Address.flat
#print axioms Address.satisfies
#print axioms Address.infiniteRank
#print axioms Address.exclusive
#print axioms Address.twice
#print axioms Address.arrLen
#print axioms Address.arrInj
#print axioms Address.need
#print axioms Address.accessCost
#print axioms Address.uniqueReply
#print axioms Address.sameBehavior
#print axioms Address.noFirst
#print axioms Address.silent
