import Obelisk
import Reciprocal
set_option autoImplicit false
noncomputable section
namespace AccessArrow
open Interior Reciprocal ObeliskSearch

-- There is no chosen physical direction. Fwd is one of two charts.
abbrev Tape := Nat → Bool
def start (s : Int → Bool) : Field := ⟨fun _ => false,s⟩
def atTime (s : Int → Bool) (t : Int) :=
  match t with
  | .ofNat n => Fwd^[n] (start s)
  | .negSucc n => Back^[n+1] (start s)
theorem pos (s : Int → Bool) (n : Nat) : atTime s n = Fwd^[n] (start s) := rfl
theorem neg (s : Int → Bool) (n : Nat) : atTime s (-(n:Int)) = Back^[n] (start s) := by
  cases n <;> rfl
theorem nextTime (s : Int → Bool) (t : Int) : Fwd (atTime s t) = atTime s (t+1) := by
  cases t with
  | ofNat n => exact (Function.iterate_succ_apply' Fwd n _).symm
  | negSucc n =>
    rw [show Int.negSucc n = -(↑(n+1):Int) by omega,
        show -(↑(n+1):Int)+1 = -(n:Int) by omega, neg, neg,
        Function.iterate_succ_apply',(inverse _).2]
theorem prevTime (s : Int → Bool) (t : Int) : Back (atTime s t) = atTime s (t-1) := by
  have h := congrArg Back (nextTime s (t-1))
  rw [(inverse _).1,sub_add_cancel] at h
  exact h.symm
theorem reverseNat (s : Int → Bool) (n : Nat) :
    revT (atTime s n) = atTime s (-(n:Int)) := by
  induction n with
  | zero =>
    apply fields
    · intro i; rfl
    intro i
    change (s i ^^ false ^^ false) = s i
    simp
  | succ n ih =>
    rw [Nat.cast_succ,← nextTime,reversal,ih,prevTime,show -(n:Int)-1 = -(↑n+1) by omega]
theorem flipTime (s : Int → Bool) (t : Int) : revT (atTime s t) = atTime s (-t) := by
  cases t with
  | ofNat n => exact reverseNat s n
  | negSucc n =>
    rw [show Int.negSucc n = -(↑(n+1):Int) by omega,neg_neg,← reverseNat,reverseTwice]

theorem dAt (s : Int → Bool) (t i : Int) : (atTime s t).d i = s (i-t) := by
  have right : ∀ n : Nat, ∀ j : Int, (Fwd^[n] (start s)).d j = s (j-n) := by
    intro n
    induction n with
    | zero => intro j; simp [start]
    | succ n ih =>
      intro j
      rw [Function.iterate_succ_apply']
      simp only [Fwd,ih]
      congr 1; omega
  have left : ∀ n : Nat, ∀ j : Int, (Back^[n] (start s)).d j = s (j+n) := by
    intro n
    induction n with
    | zero => intro j; simp [start]
    | succ n ih =>
      intro j
      rw [Function.iterate_succ_apply']
      simp only [Back,ih]
      congr 1; omega
  cases t with
  | ofNat n => exact right n i
  | negSucc n =>
    rw [show Int.negSucc n = -(↑(n+1):Int) by omega,neg,left,sub_neg_eq_add]
theorem eAt (s : Int → Bool) (t i : Int) : e (atTime s t) i = s (i+t) := by
  change (revT (atTime s t)).d i = _
  rw [flipTime,dAt,sub_neg_eq_add]

def sees (s : Int → Bool) (t : Int) := (atTime s t).p 0
theorem changeAt (s : Int → Bool) (t : Int) :
    sees s (t+1) = (sees s t ^^ s (-1-t) ^^ s t) := by
  unfold sees
  rw [← nextTime,balanced,dAt,eAt,zero_add,zero_sub]
theorem even (s : Int → Bool) (t : Int) : sees s (-t) = sees s t := by
  unfold sees
  rw [← flipTime]; rfl

-- Solve the persistence constraint, allowing arbitrary infinite sequences.
def holds (s : Int → Bool) := ∀ t : Int, sees s t = decide (t ≠ 0)
def pairedTape (b : Tape) : Int → Bool
  | .ofNat n => b n
  | .negSucc n => b n ^^ decide (n=0)
theorem pairLeft (b : Tape) (n : Nat) :
    pairedTape b (-1-(n:Int)) = (b n ^^ decide (n=0)) := by
  rw [show -1-(n:Int) = Int.negSucc n by omega]; rfl
theorem pairRight (b : Tape) (n : Nat) : pairedTape b n = b n := rfl
theorem sustain (b : Tape) : holds (pairedTape b) := by
  have h : ∀ n : Nat, sees (pairedTape b) n = decide (n≠0) := by
    intro n
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [Nat.cast_succ,changeAt,ih,pairLeft,pairRight]
      cases n <;> simp
  intro t
  cases t with
  | ofNat n => simpa using h n
  | negSucc n =>
    rw [show Int.negSucc n = -(↑(n+1):Int) by omega, even,h]
    simp; omega
theorem rigidity (s : Int → Bool) : holds s ↔ ∃ b : Tape, s = pairedTape b := by
  constructor
  · intro h
    refine ⟨fun n => s n,?_⟩
    funext i
    cases i with
    | ofNat n => rfl
    | negSucc n =>
      rw [show Int.negSucc n = -1-(n:Int) by omega,pairLeft]
      have q := changeAt s n
      rw [h,h] at q
      cases n with
      | zero =>
        simp only [Nat.cast_zero,zero_add,ne_eq,Int.one_ne_zero,not_false_eq_true,
          decide_true,not_true_eq_false,decide_false,Bool.false_xor] at q
        exact (by decide +kernel : ∀ a b : Bool, true = (a ^^ b) → a = (b ^^ true)) _ _ q
      | succ n =>
        rw [decide_eq_true (by omega),decide_eq_true (by omega)] at q
        exact (by decide +kernel : ∀ a b : Bool, true = (true ^^ a ^^ b) →
          a = (b ^^ false)) _ _ q
  · rintro ⟨b,rfl⟩
    exact sustain b

-- The actual role test, including the complete guarded continuation family.
theorem distinguish (b : Tape) (t : Int) (side : Bool) :
    tests (sees (pairedTape b) t) side = tests true side ↔ t ≠ 0 := by
  rw [guarded,sustain b t,decide_eq_true_eq]

-- Radius r contains the central level and all the bonds internal to [-r,r].
abbrev Bond (r : Nat) := {i : Int // -(r:Int) ≤ i ∧ i < r}
abbrev Reading (r : Nat) := Bool × (Bond r → Bool × Bool)
def readout (r : Nat) (x : Field) : Reading r :=
  (x.p 0, fun j => (x.d j.val,e x j.val))
def reverseRead {r : Nat} (v : Reading r) : Reading r :=
  (v.1,fun j => (v.2 j).swap)
def snapshot (r : Nat) (b : Tape) (t : Int) := readout r (atTime (pairedTape b) t)
theorem observe (r : Nat) (b : Tape) (t : Int) : snapshot r b t =
    (decide (t≠0), fun j => (pairedTape b (j.val-t),pairedTape b (j.val+t))) := by
  refine Prod.ext (sustain b t) ?_
  funext j
  exact Prod.ext (dAt _ _ _) (eAt _ _ _)
theorem readFlip (r : Nat) (b : Tape) (t : Int) :
    snapshot r b (-t) = reverseRead (snapshot r b t) := by
  rw [observe,observe]
  simp [reverseRead,sub_eq_add_neg]
theorem flipInj (r : Nat) : Function.Injective (@reverseRead r) := by
  intro a b h
  have k := congrArg reverseRead h
  simpa [reverseRead] using k

-- An unlabeled order of testing the two branches works equally well.
-- 'true' denotes the Fwd chart. The detector compares opposing incoming contacts.
def index (f : Bool) (n : Nat) : Int := if f then n else -(n:Int)
def shell {r : Nat} (v : Reading r) (k : Fin r) (f : Bool) : Bool :=
  let left := v.2 ⟨-1-(k.val:Int),by have := k.isLt; omega⟩
  let right := v.2 ⟨k.val,by have := k.isLt; omega⟩
  if f then left.1 ^^ right.2 else left.2 ^^ right.1
theorem defect (b : Tape) (i : Int) :
    (pairedTape b (-1-i) ^^ pairedTape b i) = decide (i=0 ∨ i= -1) := by
  have h : ∀ n : Nat, (pairedTape b (-1-(n:Int)) ^^ pairedTape b n) = decide (n=0) := by
    intro n
    rw [pairLeft,pairRight]
    exact (by decide +kernel : ∀ a b : Bool, (a ^^ b ^^ a) = b) _ _
  cases i with
  | ofNat n =>
    change (pairedTape b (-1-(n:Int)) ^^ pairedTape b n) = decide ((n:Int)=0 ∨ (n:Int)= -1)
    rw [h]
    congr 1; apply propext; omega
  | negSucc n =>
    rw [show Int.negSucc n = -1-(n:Int) by omega,show -1-(-1-(n:Int)) = (n:Int) by omega,
        Bool.xor_comm,h]
    congr 1; apply propext; omega
theorem shells (r : Nat) (b : Tape) (t : Int) (k : Fin r) (f : Bool) :
    shell (snapshot r b t) k f =
      decide ((k.val:Int)+ (if f then t else -t) = 0 ∨
              (k.val:Int)+ (if f then t else -t) = -1) := by
  rw [observe]
  cases f <;> simp only [shell,Bool.false_eq_true,↓reduceIte]
  · rw [show -1-(k.val:Int)+t = -1-((k.val:Int)+ -t) by omega,
        show (k.val:Int)-t = (k.val:Int)+ -t by omega,defect]
  · rw [show -1-(k.val:Int)-t = -1-((k.val:Int)+t) by omega,defect]
theorem detector (r n : Nat) (hn : 0 < n) (b : Tape) (f g : Bool) :
    (∃ k, shell (snapshot r b (index f n)) k g = true) ↔ r ≥ n ∧ f ≠ g := by
  constructor
  · rintro ⟨k,h⟩
    rw [shells,decide_eq_true_eq] at h
    have := k.isLt
    cases f <;> cases g <;> simp [index] at * <;> omega
  · rintro ⟨hr,hfg⟩
    refine ⟨⟨n-1,by omega⟩,?_⟩
    rw [shells,decide_eq_true_eq]
    cases f <;> cases g <;> simp [index] at * <;> omega

-- At smaller radii there is a preparation whose two directions look identical.
def zeroBits : Tape := fun _ => false
theorem blind (r n : Nat) (h : r < n) :
    snapshot r zeroBits n = snapshot r zeroBits (-(n:Int)) := by
  rw [readFlip,observe]
  refine Prod.ext rfl ?_
  funext j
  have := j.property
  have a : pairedTape zeroBits (j.val-n) = false := by
    rw [show j.val-n = -1-(((-1-(j.val-n)).toNat):Int) by omega,pairLeft,
        decide_eq_false (by omega)]
    rfl
  have c : pairedTape zeroBits (j.val+n) = false := by
    rw [show j.val+n = ((j.val+n).toNat:Int) by omega,pairRight]; rfl
  simp [reverseRead,a,c]
theorem rangeExact (r n : Nat) (hn : 0 < n) :
    Recovers (fun x : Bool × Tape => snapshot r x.2 (index x.1 n)) Prod.fst ↔ r ≥ n := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h
    by_contra hl
    exact (by decide +kernel : true ≠ false) (h (true,zeroBits) (false,zeroBits) (blind r n (by omega)))
  · intro hr x y same
    by_contra diff
    obtain ⟨k,hk⟩ := (detector r n hn x.2 x.1 y.1).mpr ⟨hr,diff⟩
    rw [same] at hk
    exact ((detector r n hn y.2 y.1 y.1).mp ⟨k,hk⟩).2 rfl

theorem signRepair {M : Type} (r n : Nat) (hr : r < n) (tag : Bool × Tape → M) :
    (Recovers (fun x : Bool × Tape => (snapshot r x.2 (index x.1 n),tag x)) Prod.fst →
      tag (true,zeroBits) ≠ tag (false,zeroBits)) ∧
    Recovers (fun x : Bool × Tape => (snapshot r x.2 (index x.1 n),x.1)) Prod.fst := by
  simp only [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h e0
    exact (by decide +kernel : true ≠ false) (h (true,zeroBits) (false,zeroBits) (Prod.ext (blind r n hr) e0))
  · exact fun _ _ h => congrArg Prod.snd h

-- Complete passive continuations from age r+m. Both time charts have
-- identical partitions. The sign is an output of the radius test above.
def chart {r : Nat} (f : Bool) (v : Reading r) :=
  if f then v else reverseRead v
theorem chartInj (r : Nat) (f : Bool) : Function.Injective (chart (r:=r) f) := by
  cases f
  · exact flipInj r
  exact fun _ _ h => h
theorem chartTime (r : Nat) (f : Bool) (b : Tape) (t : Int) :
    chart f (snapshot r b t) = snapshot r b (if f then t else -t) := by
  cases f
  · exact (readFlip r b t).symm
  · rfl
def away (r : Nat) (f : Bool) (m : Nat) (b : Tape) (k : Nat) :=
  chart f (snapshot r b ((r:Int)+m+k))
def toward (r : Nat) (f : Bool) (m : Nat) (b : Tape) (k : Nat) :=
  chart f (snapshot r b ((r:Int)+m-k))
def suffix (m : Nat) (b : Tape) : Tape := fun j => b (m+j)
def edge {r : Nat} (hr : 0 < r) : Bond r := ⟨-(r:Int),by omega⟩
theorem readBit (r : Nat) (hr : 0 < r) (b : Tape) (m k : Nat) :
    ((snapshot r b ((r:Int)+m+k)).2 (edge hr)).2 = b (m+k) := by
  rw [observe]
  simp only [edge,show -(r:Int)+((r:Int)+m+k) = ((m+k:Nat):Int) by omega,pairRight]
theorem returnBit (r : Nat) (hr : 0 < r) (b : Tape) (m k : Nat) :
    ((snapshot r b ((r:Int)+m-↑(r+m+r+k))).2 (edge hr)).1 = b k := by
  rw [observe]
  simp only [edge,show -(r:Int)-((r:Int)+m-↑(r+m+r+k)) = (k:Int) by omega,pairRight]
theorem failure (r : Nat) (f : Bool) (m k : Nat) (b : Tape) :
    (toward r f m b k).1 = false ↔ k = r+m := by
  unfold toward
  rw [observe]
  cases f <;> simp [chart,reverseRead] <;> omega

theorem inwardFull (r : Nat) (hr : 0 < r) (f : Bool) (m n : Nat) (a b : Tape) :
    toward r f m a = toward r f n b ↔ m=n ∧ a=b := by
  constructor
  · intro h
    have q := (failure r f m (r+m) a).mpr rfl
    rw [h,failure] at q
    have hm : m=n := by omega
    subst n
    refine ⟨rfl,?_⟩
    funext k
    have z := chartInj r f (congrFun h (r+m+r+k))
    exact (returnBit r hr a m k).symm.trans
      ((congrArg (fun v : Reading r => (v.2 (edge hr)).1) z).trans (returnBit r hr b m k))
  · rintro ⟨rfl,rfl⟩; rfl

-- The first bit at the exceptional pair has the opposite value on the left.
theorem stream (r : Nat) (_hr : 0 < r) (m k : Nat) (b : Tape) (j : Bond r) :
    (snapshot r b ((r:Int)+m+k)).2 j =
      (suffix m b ((r-1-j.val+k:Int).toNat) ^^ decide (m=0 ∧ j.val=r-1 ∧ k=0),
       suffix m b ((r+j.val+k:Int).toNat)) := by
  have hj := j.property
  rw [observe]
  simp only [suffix]
  rw [show j.val-((r:Int)+m+k) = -1-((m+(r-1-j.val+k:Int).toNat:Nat):Int) by omega,
      pairLeft,show j.val+((r:Int)+m+k) = ((m+(r+j.val+k:Int).toNat:Nat):Int) by omega,
      pairRight]
  have c : (m+(r-1-j.val+k:Int).toNat=0) = (m=0 ∧ j.val=r-1 ∧ k=0) := by
    apply propext; omega
  simp only [c]
theorem outwardExact (r : Nat) (hr : 0 < r) (f : Bool) (m n : Nat) (a b : Tape) :
    away r f m a = away r f n b ↔ (m=0 ↔ n=0) ∧ suffix m a = suffix n b := by
  constructor
  · intro h
    have s : suffix m a = suffix n b := by
      funext k
      have z := chartInj r f (congrFun h k)
      exact (readBit r hr a m k).symm.trans
        ((congrArg (fun v : Reading r => (v.2 (edge hr)).2) z).trans (readBit r hr b n k))
    refine ⟨?_,s⟩
    let j : Bond r := ⟨(r:Int)-1,by omega⟩
    have z := congrArg (fun v : Reading r => (v.2 j).1) (chartInj r f (congrFun h 0))
    rw [stream r hr,stream r hr,s] at z
    have hj : j.val = (r:Int)-1 := rfl
    simpa [hj] using z
  · rintro ⟨c,s⟩
    funext k
    apply congrArg (chart f)
    apply Prod.ext
    · rw [observe,observe]
      simp only [decide_eq_true (show (r:Int)+m+k ≠ 0 by omega),
                 decide_eq_true (show (r:Int)+n+k ≠ 0 by omega)]
    · funext j
      rw [stream r hr,stream r hr,s]
      simp only [c]


abbrev Word (m : Nat) := Fin m → Bool
def lost (m : Nat) (b : Tape) : Word m := fun j => b j.val
def prepend {m : Nat} (w : Word m) (s : Tape) : Tape :=
  fun j => if h : j < m then w ⟨j,h⟩ else s (j-m)
theorem restore (m : Nat) (b : Tape) : prepend (lost m b) (suffix m b) = b := by
  funext j
  by_cases h : j < m
  · simp [prepend,h,lost]
  · simp [prepend,h,suffix,Nat.add_sub_of_le (Nat.le_of_not_gt h)]
theorem cut {m : Nat} (w : Word m) (s : Tape) :
    suffix m (prepend w s) = s ∧ lost m (prepend w s) = w := by
  constructor
  · funext j
    simp [suffix,prepend,Nat.not_lt.mpr (Nat.le_add_right m j)]
  · funext j
    simp [lost,prepend,j.isLt]

-- No distribution, independence or choice of binary supplementary probes.
theorem fixedRepair {M : Type} (r : Nat) (hr : 0 < r) (f : Bool) (m : Nat)
    (tag : Tape → M) :
    (Recovers (fun a => (away r f m a,tag a)) (toward r f m) ↔
       ∀ s : Tape, Function.Injective (fun w : Word m => tag (prepend w s))) ∧
    Recovers (fun a => (away r f m a,lost m a)) (toward r f m) := by
  simp only [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · constructor
    · intro h s u v same
      have q : away r f m (prepend u s) = away r f m (prepend v s) :=
        (outwardExact r hr _ _ _ _ _).mpr ⟨Iff.rfl,(cut u s).1.trans (cut v s).1.symm⟩
      have e0 := ((inwardFull r hr _ _ _ _ _).mp (h _ _ (Prod.ext q same))).2
      exact (cut u s).2.symm.trans ((congrArg (lost m) e0).trans (cut v s).2)
    · intro h a b same
      have s := ((outwardExact r hr _ _ _ _ _).mp (congrArg Prod.fst same)).2
      have w : lost m a = lost m b := by
        apply h (suffix m b)
        dsimp only
        rw [← s,restore,s,restore]
        exact congrArg Prod.snd same
      rw [← restore m a,← restore m b,s,w]
  · intro a b same
    have s := ((outwardExact r hr _ _ _ _ _).mp (congrArg Prod.fst same)).2
    have w : lost m a = lost m b := congrArg Prod.snd same
    rw [← restore m a,← restore m b,s,w]
theorem price {M : Type} [Fintype M] (r : Nat) (hr : 0 < r) (f : Bool) (m : Nat)
    (tag : Tape → M) (ok : Recovers (fun a => (away r f m a,tag a)) (toward r f m)) :
    2^m ≤ Fintype.card M ∧ Fintype.card (Word m) = 2^m := by
  have h := ((fixedRepair r hr f m tag).1.mp ok) zeroBits
  have c : Fintype.card (Word m) = 2^m := by simp [Word]
  exact ⟨c ▸ Fintype.card_le_of_injective _ h,c⟩

theorem strict (r : Nat) (hr : 0 < r) (f : Bool) (m : Nat) :
    Recovers (away r f m) (away r f (m+1)) ∧ ¬ Recovers (away r f (m+1)) (away r f m) := by
  simp only [Recovers,Obelisk.recovery_iff_constant_on_fibres,outwardExact r hr]
  constructor
  · intro a b h
    refine ⟨trivial,?_⟩
    funext j
    simpa [suffix,Nat.add_assoc] using congrFun h.2 (1+j)
  · intro h
    have q : suffix (m+1) zeroBits = suffix (m+1) (fun j => decide (j=m)) := by
      funext j
      simp only [suffix,zeroBits,decide_eq_false (show m+1+j ≠ m by omega)]
    have bad := congrFun (h _ _ ⟨trivial,q⟩).2 0
    simp [suffix,zeroBits] at bad

-- The inward branch recovers the whole tape even when the age is unknown.
def full (r : Nat) (f : Bool) (x : Nat × Tape) := toward r f x.1 x.2
def farView (r : Nat) (f : Bool) (x : Nat × Tape) := away r f x.1 x.2
abbrev AnyWord := Σ m : Nat, Word m
def missing (x : Nat × Tape) : AnyWord := ⟨x.1,lost x.1 x.2⟩
theorem complete (r : Nat) (hr : 0 < r) (f : Bool) :
    Recovers (full r f) id ∧ Recovers (fun x => (farView r f x,missing x)) (full r f) := by
  simp only [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · rintro ⟨m,a⟩ ⟨n,b⟩ e0
    have q := (inwardFull r hr f m n a b).mp e0
    exact Prod.ext q.1 q.2
  · rintro ⟨m,a⟩ ⟨n,b⟩ e0
    have q : missing (m,a) = missing (n,b) := congrArg Prod.snd e0
    have eq : m=n := congrArg Sigma.fst q
    subst n
    have w : lost m a = lost m b := eq_of_heq (Sigma.mk.inj q).2
    have s := ((outwardExact r hr f m m a b).mp (congrArg Prod.fst e0)).2
    rw [← restore m a,← restore m b,s,w]


-- The word has variable length if no age is supplied. The empty word is
-- already distinguished by a mismatch in the last visible shell.
abbrev Hidden := Σ m : Nat, Word (m+1)
def hide (s : Tape) (w : Hidden) : Nat × Tape := (w.1+1,prepend w.2 s)
theorem variablePrice {M : Type} (r : Nat) (hr : 0 < r) (f : Bool)
    (tag : Nat × Tape → M)
    (h : Recovers (fun x => (farView r f x,tag x)) (full r f)) (s : Tape) :
    Function.Injective (fun w : Hidden => tag (hide s w)) := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres] at h
  rintro ⟨m,u⟩ ⟨n,v⟩ same
  have q : away r f (m+1) (prepend u s) = away r f (n+1) (prepend v s) :=
    (outwardExact r hr _ _ _ _ _).mpr ⟨by simp,(cut u s).1.trans (cut v s).1.symm⟩
  have z := h (hide s ⟨m,u⟩) (hide s ⟨n,v⟩) (Prod.ext q same)
  obtain ⟨eq,eq'⟩ := (inwardFull r hr f (m+1) (n+1) (prepend u s) (prepend v s)).mp z
  cases Nat.succ.inj eq
  have uv := (cut u s).2.symm.trans ((congrArg (lost (m+1)) eq').trans (cut v s).2)
  rw [uv]
theorem noFinite {M : Type} [Fintype M] (r : Nat) (hr : 0 < r) (f : Bool)
    (tag : Nat × Tape → M) :
    ¬ Recovers (fun x => (farView r f x,tag x)) (full r f) := by
  intro h
  let n := Fintype.card M
  let w : Fin (n+1) → Hidden := fun i => ⟨i.val,fun _ => false⟩
  have hw : Function.Injective w := fun _ _ e0 => Fin.ext (congrArg Sigma.fst e0)
  have bad := Fintype.card_le_of_injective _ ((variablePrice r hr f tag h zeroBits).comp hw)
  rw [Fintype.card_fin] at bad
  unfold n at bad
  omega

-- No law-invariant, time-odd absolute choice at the meeting itself.
theorem noAbsolute (s : Int → Bool) (pick : Field → Bool)
    (odd : ∀ x, pick (revT x) = !(pick x)) : False :=
  Interior.Perspective.no_absolute revT (atTime s 0)
    (by rw [flipTime,neg_zero]) pick odd

-- Active throughout, no event and no arrow.
theorem eternal :
    Fwd (uniform true) = uniform true ∧ Back (uniform true) = uniform true ∧
    revT (uniform true) = uniform true ∧
    (∀ side probe, response ((uniform true).p 0) side probe = (side ^^ probe)) := by
  exact ⟨rfl,rfl,rfl,fun _ _ => rfl⟩

-- Test the bits of a whole record by the actual guarded continuation lemma.
-- Each Boolean question is represented by its own disjoint edge.
theorem continuation {I : Type} (a b : I → Bool) :
    SameFuture (pairs (I:=I)) (select (fun i => a i = true)) (select (fun i => b i = true)) ↔
      a=b := by
  have irr : Irredundant (pairs (I := I)) := by
    intro i j ne
    exact ⟨(j,true),rfl,fun h => ne (Eq.symm h)⟩
  have hit : ∀ (c : I → Bool) i, Hit (pairs i) (select (fun j => c j = true)) ↔ c i = true := by
    intro c i
    constructor
    · rintro ⟨⟨j,_⟩,(rfl : j = i),h,_⟩
      exact h
    · intro h; exact ⟨(i,true),rfl,h,rfl⟩
  rw [memory_iff irr]
  simp only [hit,Bool.eq_iff_iff.symm,funext_iff]

-- No boundary condition at all for this comparison of directions.
-- A class closed under reversal cannot privilege a named ray by refinement.
theorem noPreferred {X Y : Type} (j : X → X) (a b : X → Y)
    (j2 : ∀ x, j (j x) = x)
    (symm : ∀ x y, a x = a y ↔ b (j x) = b (j y)) :
    Recovers a b ↔ Recovers b a := by
  simp only [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  have h : ∀ x y, b x = b y ↔ a (j x) = a (j y) := by
    intro x y; rw [symm,j2,j2]
  constructor
  · intro f x y e0
    exact (symm x y).mpr (f _ _ ((h x y).mp e0))
  · intro f x y e0
    exact (h x y).mpr (f _ _ ((symm x y).mp e0))

def path (f : Bool) : Field → Field := if f then Fwd else Back
def record (r : Nat) (f : Bool) (x : Field) (k : Nat) := readout r ((path f)^[k] x)
theorem stepFlip (f : Bool) (x : Field) : revT (path f x) = path (!f) (revT x) := by
  cases f
  · change revT (Back x) = Fwd (revT x)
    have h := congrArg Fwd (reversal (Back x))
    rw [(inverse _).2,(inverse _).2] at h
    exact h.symm
  · exact reversal x
theorem pathFlip (f : Bool) (x : Field) (k : Nat) :
    revT ((path f)^[k] x) = (path (!f))^[k] (revT x) := by
  induction k with
  | zero => rfl
  | succ k ih => rw [Function.iterate_succ_apply',stepFlip,ih,Function.iterate_succ_apply']
theorem fieldFlip (r : Nat) (x : Field) :
    readout r (revT x) = reverseRead (readout r x) := by
  refine Prod.ext rfl ?_
  funext j
  exact Prod.ext rfl (congrArg (fun z => Field.d z j.val) (reverseTwice x))
theorem recordFlip (r : Nat) (f : Bool) (x : Field) (k : Nat) :
    record r (!f) (revT x) k = reverseRead (record r f x k) := by
  unfold record
  rw [← pathFlip,fieldFlip]
theorem unconditioned (r : Nat) :
    Recovers (record r true) (record r false) ↔ Recovers (record r false) (record r true) := by
  apply noPreferred revT _ _ reverseTwice
  intro x y
  rw [funext_iff,funext_iff]
  apply forall_congr'
  intro k
  change _ ↔ record r (!true) _ _ = record r (!true) _ _
  rw [recordFlip,recordFlip,(flipInj r).eq_iff]

-- The shell is the actual change of the central comparison for every field.
theorem shiftRead (x : Field) (k : Nat) (i : Int) :
    (Fwd^[k] x).d i = x.d (i-k) ∧ e (Fwd^[k] x) i = e x (i+k) := by
  induction k generalizing i with
  | zero => simp
  | succ k ih =>
    rw [Function.iterate_succ_apply',shift]
    exact ⟨(ih (i-1)).1.trans (congrArg x.d (by omega)),
      (ih (i+1)).2.trans (congrArg (e x) (by omega))⟩
theorem forwardShell (r : Nat) (x : Field) (k : Fin r) :
    (Fwd^[k.val+1] x).p 0 =
      ((Fwd^[k.val] x).p 0 ^^ shell (readout r x) k true) := by
  rw [Function.iterate_succ_apply',balanced,(shiftRead _ _ _).1,(shiftRead _ _ _).2,
      zero_sub,zero_add,Bool.xor_assoc]
  rfl
theorem shellChange (r : Nat) (x : Field) (k : Fin r) (g : Bool) :
    ((path g)^[k.val+1] x).p 0 =
      (((path g)^[k.val] x).p 0 ^^ shell (readout r x) k g) := by
  cases g
  · have h := forwardShell r (revT x) k
    change ((path (!false))^[k.val+1] (revT x)).p 0 =
      (((path (!false))^[k.val] (revT x)).p 0 ^^ shell (readout r (revT x)) k true) at h
    rw [← pathFlip,← pathFlip,fieldFlip] at h
    exact h
  · exact forwardShell r x k

-- Arbitrary central histories and independently variable contact data.
def movie (q a : Int → Bool) (t : Int) :=
  pack (fun i => a (t-i)) (fun i => a (t+i) ^^ q (t+i))
theorem lawful (q a : Int → Bool) (t : Int) :
    Fwd (movie q a t) = movie q a (t+1) ∧ Back (movie q a t) = movie q a (t-1) := by
  have h : ∀ j, Fwd (movie q a j) = movie q a (j+1) := by
    intro j
    unfold movie
    rw [← Function.iterate_one Fwd,propagate]
    congr 1
    · funext i; congr 1; omega
    · funext i; rw [show j+(i+↑(1:Nat)) = j+1+i by omega]
  have z := congrArg Back (h (t-1))
  rw [(inverse _).1,sub_add_cancel] at z
  exact ⟨h t,z.symm⟩
theorem movieRead (q a : Int → Bool) (t i : Int) :
    (movie q a t).p 0 = q t ∧
    (movie q a t).d i = (a (t-i) ^^ a (t-i-1)) ∧
    e (movie q a t) i = (a (t+i) ^^ q (t+i) ^^ (a (t+i+1) ^^ q (t+i+1))) := by
  simp only [e,movie,pack,sub_zero,add_zero,show t-(i+1) = t-i-1 by omega,
    show t+(i+1) = t+i+1 by omega]
  refine ⟨?_,trivial,?_⟩
  · exact (by decide +kernel : ∀ a b : Bool, (a ^^ (a ^^ b)) = b) _ _
  · exact (by decide +kernel : ∀ a b c d : Bool,
      (a ^^ b ^^ (a ^^ c) ^^ (b ^^ d)) = (c ^^ d)) _ _ _ _
def bump (j : Int) (b : Bool) (i : Int) := if i=j then b else false
def track (r : Nat) (q : Int → Bool) (t j : Int) (g b : Bool) (k : Nat) :=
  readout r (movie q (bump j b) (t+index g k))
theorem noBump (r : Nat) (q : Int → Bool) (t j : Int) (b : Bool)
    (h : j < t-r ∨ t+r < j) :
    readout r (movie q (bump j b) t) = readout r (movie q (bump j false) t) := by
  refine Prod.ext ((movieRead _ _ _ 0).1.trans (movieRead _ _ _ 0).1.symm) ?_
  funext i
  have := i.property
  simp only [readout,(movieRead _ _ _ _).2.1,(movieRead _ _ _ _).2.2,bump,
    ite_eq_right (show t-i.val ≠ j by omega),ite_eq_right (show t-i.val-1 ≠ j by omega),
    ite_eq_right (show t+i.val ≠ j by omega),ite_eq_right (show t+i.val+1 ≠ j by omega)]
theorem independentRepair {M : Type} (r : Nat) (hr : 0 < r) (q : Int → Bool)
    (t : Int) (g : Bool) (tag : Bool → M) :
    let j := t+index g (r+1)
    (Recovers (fun b => (track r q t j (!g) b,tag b)) (track r q t j g) ↔
      tag false ≠ tag true) ∧ Recovers (fun b => (track r q t j (!g) b,b)) (track r q t j g) := by
  intro j
  have same : track r q t j (!g) true = track r q t j (!g) false := by
    funext k
    apply noBump
    unfold j
    cases g <;> simp [index] <;> omega
  let z : Bond r := ⟨0,by omega⟩
  have get : ∀ b, ((track r q t j g b (r+1)).2 z).1 = b := by
    intro b
    change (movie q _ j).d 0 = _
    rw [(movieRead _ _ _ _).2.1]
    simp [bump,show j-1 ≠ j by omega]
  simp only [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · constructor
    · intro h eq
      have bad := h false true (Prod.ext same.symm eq)
      have u := congrArg (fun v : Nat → Reading r => ((v (r+1)).2 z).1) bad
      exact Bool.false_ne_true ((get _).symm.trans (u.trans (get _)))
    · intro h a b eq
      have ht : tag a = tag b := congrArg Prod.snd eq
      cases a <;> cases b
      · rfl
      · exact (h ht).elim
      · exact (h ht.symm).elim
      · rfl
  · intro a b h
    rw [show a=b from congrArg Prod.snd h]

-- Bridge from chart formulas to the literal repeated operations.
theorem paths (s : Int → Bool) (t : Int) (g : Bool) (k : Nat) :
    (path g)^[k] (atTime s t) = atTime s (t+index g k) := by
  induction k with
  | zero => simp [index]
  | succ k ih =>
    rw [Function.iterate_succ_apply',ih]
    cases g
    · rw [show path false = Back by rfl,prevTime]
      congr 1; simp [index]; omega
    · rw [show path true = Fwd by rfl,nextTime]
      congr 1; simp [index]; omega
theorem twoPaths (r m : Nat) (f : Bool) (b : Tape) :
    let x := atTime (pairedTape b) (index f (r+m))
    record r f x = away r f m b ∧ record r (!f) x = toward r f m b := by
  intro x
  constructor <;> funext k <;> unfold record x <;> rw [paths] <;>
    change snapshot _ _ _ = chart _ (snapshot _ _ _) <;> rw [chartTime] <;>
    congr 1 <;> cases f <;> simp [index] <;> omega
theorem moviePaths (q a : Int → Bool) (t : Int) (g : Bool) (k : Nat) :
    (path g)^[k] (movie q a t) = movie q a (t+index g k) := by
  induction k with
  | zero => simp [index]
  | succ k ih =>
    rw [Function.iterate_succ_apply',ih]
    cases g
    · rw [show path false = Back by rfl,(lawful _ _ _).2]
      congr 1; simp [index]; omega
    · rw [show path true = Fwd by rfl,(lawful _ _ _).1]
      congr 1; simp [index]; omega

-- Initial temporal symmetry plus central blindness already imply a blank
-- global p slice. The location of the meeting can be found from the history.
theorem reference (x : Field) (sym : revT x = x) (off : x.p 0 = false) :
    x = start x.d := by
  have h : ∀ i : Int, x.p i = x.p (i+1) := by
    intro i
    have q := congrArg (fun y => Field.d y i) sym
    exact (by decide +kernel : ∀ a b c : Bool, (a ^^ b ^^ c) = a → b=c) _ _ _ q
  apply fields
  · intro i
    change x.p i = false
    have a : ∀ n : Nat, x.p n = false ∧ x.p (-(n:Int)) = false := by
      intro n
      induction n with
      | zero => simp [off]
      | succ n ih =>
        rw [Nat.cast_succ,← h (n:Int),h (-(↑n+1)),show -((n:Int)+1)+1 = -(n:Int) by omega]
        exact ih
    cases i with
    | ofNat n => exact (a n).1
    | negSucc n =>
      rw [show Int.negSucc n = -(↑(n+1):Int) by omega]; exact (a (n+1)).2
  · intro i; rfl


-- Strong ambiguity. Reverse the free word within the entire observed interval.
-- This works at EVERY record after loss begins, not just a flat field.
def reflectedBits (n : Nat) (b : Tape) : Tape := fun j => b (2*n-1-j)
theorem mimic (r n : Nat) (hr : r < n) (b : Tape) :
    snapshot r b n = snapshot r (reflectedBits n b) (-(n:Int)) := by
  rw [readFlip,observe,observe]
  refine Prod.ext rfl ?_
  funext j
  have := j.property
  let l := ((n:Int)-1-j.val).toNat
  let u := ((n:Int)+j.val).toNat
  have l1 : j.val-n = -1-(l:Int) := by unfold l; omega
  have u1 : j.val+n = (u:Int) := by unfold u; omega
  have hl : l≠0 := by unfold l; omega
  have hl' : 2*n-1-u = l := by unfold l u; omega
  have hu' : 2*n-1-l = u := by unfold l u; omega
  simp only [reverseRead,l1,u1,pairLeft,pairRight,decide_eq_false hl,
    Bool.xor_false,Prod.swap,reflectedBits,hl',hu']
theorem everySignRepair {M : Type} (r n : Nat) (hr : r < n) (tag : Bool × Tape → M) :
    (Recovers (fun x : Bool × Tape => (snapshot r x.2 (index x.1 n),tag x)) Prod.fst →
      ∀ b, tag (true,b) ≠ tag (false,reflectedBits n b)) ∧
    Recovers (fun x : Bool × Tape => (snapshot r x.2 (index x.1 n),x.1)) Prod.fst := by
  simp only [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h b h0
    exact (by decide +kernel : true ≠ false)
      (h (true,b) (false,reflectedBits n b) (Prod.ext (mimic r n hr b) h0))
  · exact fun _ _ h => congrArg Prod.snd h

-- Larger patches contain the boundary strip. The observer may ignore excess bonds.
def outward (r n : Nat) (f : Bool) (b : Tape) :=
  record r f (atTime (pairedTape b) (index f n))
def inward (r n : Nat) (f : Bool) (b : Tape) :=
  record r (!f) (atTime (pairedTape b) (index f n))
theorem crop (r n : Nat) (le : n ≤ r) (f : Bool) (x y : Field)
    (h : record r f x = record r f y) : record n f x = record n f y := by
  funext k
  have hk := congrFun h k
  refine Prod.ext (congrArg (fun v : Reading r => v.1) hk) ?_
  funext i
  let j : Bond r := ⟨i.val,by have := i.property; omega⟩
  exact congrArg (fun v : Reading r => v.2 j) hk
theorem atThreshold (r n : Nat) (hn : 0 < n) (le : n ≤ r) (f : Bool) :
    Recovers (outward r n f) id := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  intro a b h
  have c : outward n n f a = outward n n f b := crop r n le f _ _ h
  unfold outward at c
  have c0 := ((twoPaths n 0 f a).1.symm.trans c).trans (twoPaths n 0 f b).1
  have s := ((outwardExact n hn f 0 0 a b).mp c0).2
  simpa [suffix,funext_iff] using s
theorem complementarity (r n : Nat) (hr : 0 < r) (hn : 0 < n) (f : Bool) :
    (Recovers (outward r n f) (inward r n f) ↔ n ≤ r) ∧
    (Recovers (fun x : Bool × Tape => snapshot r x.2 (index x.1 n)) Prod.fst ↔ n ≤ r) := by
  refine ⟨?_,rangeExact r n hn⟩
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h
    by_contra bad
    obtain ⟨m,rfl⟩ : ∃ m : Nat, n=r+(m+1) := ⟨n-r-1,by omega⟩
    let a : Tape := fun j => decide (j=0)
    have q : suffix (m+1) zeroBits = suffix (m+1) a := by
      funext j
      simp only [suffix,a,zeroBits,decide_eq_false (show m+1+j ≠ 0 by omega)]
    have same : outward r (r+(m+1)) f zeroBits = outward r (r+(m+1)) f a := by
      unfold outward
      rw [(twoPaths _ _ _ _).1,(twoPaths _ _ _ _).1]
      exact (outwardExact r hr _ _ _ _ _).mpr ⟨Iff.rfl,q⟩
    have eq := h _ _ same
    unfold inward at eq
    rw [(twoPaths _ _ _ _).2,(twoPaths _ _ _ _).2] at eq
    exact Bool.false_ne_true (congrFun ((inwardFull r hr _ _ _ _ _).mp eq).2 0)
  · intro le a b h
    have t := atThreshold r n hn le f
    rw [Recovers,Obelisk.recovery_iff_constant_on_fibres] at t
    rw [show a=b from t a b h]

-- AXIOMS
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskSearch.memory_iff
#print axioms pos
#print axioms neg
#print axioms nextTime
#print axioms prevTime
#print axioms reverseNat
#print axioms flipTime
#print axioms dAt
#print axioms eAt
#print axioms changeAt
#print axioms even
#print axioms pairLeft
#print axioms pairRight
#print axioms sustain
#print axioms rigidity
#print axioms distinguish
#print axioms observe
#print axioms readFlip
#print axioms flipInj
#print axioms defect
#print axioms shells
#print axioms detector
#print axioms blind
#print axioms rangeExact
#print axioms signRepair
#print axioms chartInj
#print axioms chartTime
#print axioms readBit
#print axioms returnBit
#print axioms failure
#print axioms inwardFull
#print axioms stream
#print axioms outwardExact
#print axioms restore
#print axioms cut
#print axioms fixedRepair
#print axioms price
#print axioms strict
#print axioms complete
#print axioms variablePrice
#print axioms noFinite
#print axioms noAbsolute
#print axioms eternal
#print axioms continuation
#print axioms noPreferred
#print axioms stepFlip
#print axioms pathFlip
#print axioms fieldFlip
#print axioms recordFlip
#print axioms unconditioned
#print axioms shiftRead
#print axioms forwardShell
#print axioms shellChange
#print axioms lawful
#print axioms movieRead
#print axioms noBump
#print axioms independentRepair
#print axioms paths
#print axioms twoPaths
#print axioms moviePaths
#print axioms reference
#print axioms mimic
#print axioms everySignRepair
#print axioms crop
#print axioms atThreshold
#print axioms complementarity
end AccessArrow
