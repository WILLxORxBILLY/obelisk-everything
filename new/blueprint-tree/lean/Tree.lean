import Init

/-!
Blueprint 10. Exact rank / unrank of ordered binary shapes, restoration
of both operand values, and the finite joint counting bound. Only Init.
-/
namespace Tree10
set_option autoImplicit false
set_option maxRecDepth 4096
set_option maxHeartbeats 1000000

-- Euclidean splitting, adapted from Report 09 (Joint.lean).

theorem carve {n w d j : Nat} (hd : d < n) (hj : j < w) :
    d*w+j < n*w ∧ (d*w+j)/w = d ∧ (d*w+j)%w = j := by
  have h := Nat.mul_le_mul_right w (show d+1 ≤ n from hd)
  rw [Nat.succ_mul] at h
  refine ⟨by omega,?_,?_⟩
  · rw [Nat.mul_comm d w,Nat.mul_add_div (by omega),Nat.div_eq_of_lt hj,Nat.add_zero]
  · rw [Nat.mul_comm d w,Nat.mul_add_mod,Nat.mod_eq_of_lt hj]

theorem recombine {n w i : Nat} (hw : 0 < w) (hi : i < n*w) :
    i/w < n ∧ i%w < w ∧ (i/w)*w + i%w = i := by
  exact ⟨(Nat.div_lt_iff_lt_mul hw).mpr hi,Nat.mod_lt i hw,
    by rw [Nat.mul_comm,Nat.div_add_mod]⟩

def acc (w : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => acc w n + w n

def locate (w : Nat → Nat) : Nat → Nat → Nat × Nat
  | 0,_ => (0,0)
  | n+1,z => if z < acc w n then locate w n z else (n,z-acc w n)

theorem acc_congr {f g : Nat → Nat} {n : Nat} (e : ∀ i < n, f i = g i) :
    acc f n = acc g n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [acc,acc,e n (by omega),ih (fun i hi => e i (by omega))]

theorem pack {w : Nat → Nat} {i n j : Nat} (hi : i < n) (hj : j < w i) :
    acc w i + j < acc w n ∧ locate w n (acc w i + j) = (i,j) := by
  induction n with
  | zero => omega
  | succ n ih =>
    rw [acc,locate]
    by_cases e : i = n
    · subst i
      rw [ite_eq_right (by omega),Nat.add_sub_cancel_left]
      exact ⟨by omega,rfl⟩
    obtain ⟨b,d⟩ := ih (by omega)
    rw [ite_eq_left b]
    exact ⟨by omega,d⟩

theorem unpack {w : Nat → Nat} {n z : Nat} (hz : z < acc w n) :
    let p := locate w n z
    p.1 < n ∧ p.2 < w p.1 ∧ acc w p.1 + p.2 = z := by
  induction n with
  | zero => rw [acc] at hz; omega
  | succ n ih =>
    rw [acc] at hz
    rw [locate]
    by_cases e : z < acc w n
    · rw [ite_eq_left e]
      obtain ⟨a,b,c⟩ := ih e
      exact ⟨by omega,b,c⟩
    rw [ite_eq_right e]
    dsimp only
    exact ⟨by omega,by omega,by omega⟩

def cat : Nat → Nat
  | 0 => 1
  | n+1 => acc (fun i => if _ : i ≤ n then cat i * cat (n-i) else 0) (n+1)
termination_by n => n

def width (n i : Nat) := cat i * cat (n-i)

theorem cat_zero : cat 0 = 1 := by rw [cat]
theorem cat_succ (n : Nat) : cat (n+1) = acc (width n) (n+1) := by
  rw [cat]
  apply acc_congr
  intro i hi
  simp [width,show i ≤ n by omega]

theorem cat_pos (n : Nat) : 0 < cat n := by
  induction n with
  | zero => rw [cat_zero]; decide
  | succ n ih =>
    rw [cat_succ,acc,width,Nat.sub_self,cat_zero,Nat.mul_one]
    omega

inductive Shape where
  | tip
  | fork (l r : Shape)
  deriving DecidableEq, Repr

namespace Shape

/-- k internal vertices means k+1 leaves. -/
def nodes : Shape → Nat
  | tip => 0
  | fork l r => (nodes l + nodes r) + 1

def localRank : Shape → Nat
  | tip => 0
  | fork l r =>
    acc (width (l.nodes + r.nodes)) l.nodes + (localRank l * cat r.nodes + localRank r)

def unrank : Nat → Nat → Nat → Shape
  | 0,_,_ => tip
  | _+1,0,_ => tip
  | h+1,n+1,z =>
    let (i,j) := locate (width n) (n+1) z
    let w := cat (n-i)
    fork (unrank h i (j/w)) (unrank h (n-i) (j%w))

theorem to_from (s : Shape) (h : Nat) (room : s.nodes ≤ h) :
    s.localRank < cat s.nodes ∧ unrank h s.nodes s.localRank = s := by
  induction s generalizing h with
  | tip => cases h <;> simp [localRank,nodes,cat_zero,unrank]
  | fork l r il ir =>
    rw [nodes] at room ⊢
    cases h with
    | zero => omega
    | succ h =>
      obtain ⟨a,u⟩ := il h (by omega)
      obtain ⟨b,v⟩ := ir h (by omega)
      obtain ⟨t,d,m⟩ := carve a b
      have w : l.localRank * cat r.nodes + r.localRank <
          width (l.nodes + r.nodes) l.nodes := by
        simpa only [width,Nat.add_sub_cancel_left] using t
      obtain ⟨lt,eq⟩ := pack (show l.nodes < (l.nodes + r.nodes)+1 by omega) w
      rw [cat_succ,localRank,unrank,eq]
      simp only [Nat.add_sub_cancel_left,d,m,u,v]
      exact ⟨lt,True.intro⟩

theorem from_to {h n z : Nat} (room : n ≤ h) (ok : z < cat n) :
    (unrank h n z).nodes = n ∧ (unrank h n z).localRank = z := by
  induction h generalizing n z with
  | zero =>
    have e : n = 0 := by omega
    subst n
    rw [cat_zero] at ok
    rw [show z = 0 by omega]
    exact ⟨rfl,rfl⟩
  | succ h ih =>
    cases n with
    | zero =>
      rw [cat_zero] at ok
      rw [show z = 0 by omega]
      exact ⟨rfl,rfl⟩
    | succ n =>
      rw [cat_succ] at ok
      have hu := unpack ok
      rw [unrank]
      generalize locate (width n) (n+1) z = p at hu ⊢
      obtain ⟨i,j⟩ := p
      obtain ⟨a,b,c⟩ := hu
      change i < n+1 at a
      change j < cat i * cat (n-i) at b
      change acc (width n) i + j = z at c
      obtain ⟨l,r,e⟩ := recombine (cat_pos _) b
      obtain ⟨p,q⟩ := ih (by omega) l
      obtain ⟨u,v⟩ := ih (by omega) r
      simp only [nodes,localRank,p,q,u,v,show i+(n-i)=n by omega,e,c]
      exact ⟨True.intro,True.intro⟩
def tag (s : Shape) := 1 + (acc cat s.nodes + s.localRank)

def read (h z : Nat) : Option Shape :=
  if 0 < z ∧ z ≤ acc cat h then
    let p := locate cat h (z-1)
    some (unrank h p.1 p.2)
  else none

theorem read_tag (h : Nat) (s : Shape) (ok : s.nodes < h) :
    s.tag ≤ acc cat h ∧ read h s.tag = some s := by
  obtain ⟨lt,eq⟩ := to_from s h (by omega)
  obtain ⟨lt',eq'⟩ := pack ok lt
  rw [tag,read,ite_eq_left ⟨by omega,by omega⟩,Nat.add_sub_cancel_left,eq']
  exact ⟨by omega,congrArg some eq⟩

theorem tag_read {h z : Nat} (nz : 0 < z) (ok : z ≤ acc cat h) :
    ∃ s, read h z = some s ∧ s.nodes < h ∧ s.tag = z := by
  obtain ⟨lt,lt',e⟩ := unpack (show z-1 < acc cat h by omega)
  obtain ⟨u,v⟩ := from_to (h:=h) (by omega) lt'
  rw [read,ite_eq_left ⟨nz,ok⟩]
  refine ⟨_,rfl,?_,?_⟩
  · rw [u]; assumption
  · rw [tag,u,v,e];omega

theorem tags : acc cat 10 = 6918 := by decide +kernel

theorem alias_test :
    (fork (fork tip tip) tip).tag = 4 ∧ (fork tip (fork tip tip)).tag = 3 := by
  decide +kernel
end Shape

/-- Actual value restore. A chunk carries its decoded initial information
    and actors. S = Unit for spelling-only, or the initial profile for
    pointed restoration. `advance` reads the selected prefix to recover the
    right input. Both code boundaries will be transported below. -/
structure Chunk (A S : Type) where
  initial : S
  word : List A
  shape : Shape

namespace Chunk
variable {A S : Type}

def proper (h : Nat) (u : Chunk A S) : Prop :=
  u.word.length = u.shape.nodes+1 ∧ u.word.length ≤ h

def join (l r : Chunk A S) : Chunk A S :=
  ⟨l.initial,l.word ++ r.word,.fork l.shape r.shape⟩

def split (advance : S → List A → S) (p : Chunk A S) : Option (Chunk A S × Chunk A S) :=
  match p.shape with
  | .tip => none
  | .fork l r =>
    let first := p.word.take (l.nodes+1)
    some (⟨p.initial,first,l⟩,⟨advance p.initial first,p.word.drop (l.nodes+1),r⟩)

theorem split_join {l r : Chunk A S} {h : Nat} (a : l.proper h) (b : r.proper h)
    (room : l.word.length+r.word.length ≤ h) (advance : S → List A → S)
    (meet : advance l.initial l.word = r.initial) :
    (l.join r).proper h ∧ (l.join r).split advance = some (l,r) := by
  have left := a.1
  have right := b.1
  constructor
  · simp only [proper,join,Shape.nodes,List.length_append]
    exact ⟨by omega,by omega⟩
  · simp only [split,join,←left,List.take_left,List.drop_left,meet]

theorem join_split {p : Chunk A S} {h : Nat} (a : p.proper h)
    (advance : S → List A → S) {l r : Chunk A S} (ok : p.split advance = some (l,r)) :
    l.proper h ∧ r.proper h ∧ advance l.initial l.word = r.initial ∧ l.join r = p := by
  cases p with
  | mk x w s =>
    cases s with
    | tip => contradiction
    | fork u v =>
      simp only [split,Option.some.injEq,Prod.mk.injEq] at ok
      obtain ⟨rfl,rfl⟩ := ok
      simp only [proper,Shape.nodes] at a
      simp only [proper,join,List.length_take,List.length_drop,List.take_append_drop]
      exact ⟨⟨by omega,by omega⟩,⟨by omega,by omega⟩,trivial,trivial⟩

/-- Once a pair of equalities between stored and decoded values is supplied,
    lifting the cut-free operation restores the actual codes, including on
    spelling-only operands with separately canonicalized children. -/
theorem transport {C : Type} (enc : Chunk A S → C) (dec : C → Option (Chunk A S))
    (advance : S → List A → S)
    {l r : Chunk A S} {h : Nat} (a : l.proper h) (b : r.proper h)
    (room : l.word.length+r.word.length ≤ h) (meet : advance l.initial l.word = r.initial)
    {left right : C} (hl : enc l = left) (hr : enc r = right)
    (hp : dec (enc (l.join r)) = some (l.join r)) :
    Option.map (fun q => (enc q.1,enc q.2))
      ((dec (enc (l.join r))).bind (split advance)) = some (left,right) := by
  rw [hp,Option.bind_some,(split_join a b room advance meet).2,Option.map_some]
  rw [←hl,←hr]

theorem mismatch {l r : Chunk A S} {h : Nat} (a : l.proper h)
    (advance : S → List A → S) (ne : advance l.initial l.word ≠ r.initial) :
    (l.join r).split advance ≠ some (l,r) := by
  intro eq
  have left := a.1
  simp only [split,join,←left,List.take_left,List.drop_left,
     Option.some.injEq,Prod.mk.injEq] at eq
  exact ne (congrArg Chunk.initial eq.2)
end Chunk
-- The constructive finite pigeonhole argument is reused from
-- Report 07, lean/Exterior.lean, Graph.bounded_map.

private theorem bounded_map {m k : Nat} (f : Nat → Nat)
    (small : ∀ i < m, f i < k)
    (distinct : ∀ i < m, ∀ j < m, f i = f j → i = j) : m ≤ k := by
  induction m generalizing k f with
  | zero => exact Nat.zero_le k
  | succ m ih =>
    have last := small m (by omega)
    cases k with
    | zero => omega
    | succ k =>
      have diff : ∀ i < m, f i ≠ f m := by
        intro i h e
        have eq := distinct i (by omega) m (by omega) e
        omega
      let g := fun i => if f i = k then f m else f i
      apply Nat.succ_le_succ
      apply ih g
      · intro i hi
        have neq := diff i hi
        have lt := small i (by omega)
        by_cases h : f i = k
        · rw [show g i = f m by simp [g,h]]
          omega
        · rw [show g i = f i by simp [g,h]]
          omega
      · intro i hi j hj e
        apply distinct i (by omega) j (by omega)
        have d1 := diff i hi
        have d2 := diff j hj
        change (if f i = k then f m else f i) = (if f j = k then f m else f j) at e
        by_cases x : f i = k
        · rw [ite_eq_left x] at e
          by_cases y : f j = k
          · exact x.trans y.symm
          · rw [ite_eq_right y] at e
            exact False.elim (d2 e.symm)
        · rw [ite_eq_right x] at e
          by_cases y : f j = k
          · rw [ite_eq_left y] at e
            exact False.elim (d1 e)
          · rw [ite_eq_right y] at e
            exact e


/-! Value-count contract. At each size the spelling field is a dense
    ordinal among the possible words (or pointed words) at that size.
    The proofs below do not assume this ordinal is stored on a separate
    physical port. Empty loads occupy their own size-zero block. -/
namespace Count
def shapes : Nat → Nat
  | 0 => 1
  | n+1 => cat n

theorem shapes_pos (n : Nat) : 0 < shapes n := by
  cases n with
  | zero => exact Nat.zero_lt_one
  | succ n => exact cat_pos n

def size : Option Shape → Nat
  | none => 0
  | some s => s.nodes+1
def index : Option Shape → Nat
  | none => 0
  | some s => s.localRank
def reconstruct : Nat → Nat → Option Shape
  | 0,_ => none
  | n+1,z => some (Shape.unrank n n z)

theorem shape_forward (s : Option Shape) :
    index s < shapes (size s) ∧ reconstruct (size s) (index s) = s := by
  cases s with
  | none => exact ⟨Nat.zero_lt_one,rfl⟩
  | some s =>
    obtain ⟨a,b⟩ := s.to_from _ (Nat.le_refl _)
    exact ⟨a,congrArg some b⟩

theorem shape_backward {n i : Nat} (ok : i < shapes n) :
    size (reconstruct n i) = n ∧ index (reconstruct n i) = i := by
  cases n with
  | zero =>
    change i < 1 at ok
    exact ⟨rfl,show 0 = i by omega⟩
  | succ n =>
    obtain ⟨a,b⟩ := Shape.from_to (Nat.le_refl n) ok
    exact ⟨congrArg Nat.succ a,b⟩

abbrev Record := Option Shape × Nat
def width (words : Nat → Nat) (n : Nat) := words n * shapes n
def cap (words : Nat → Nat) (h : Nat) := acc (width words) (h+1)
def admitted (words : Nat → Nat) (h : Nat) (q : Record) :=
  size q.1 ≤ h ∧ q.2 < words (size q.1)
def rank (words : Nat → Nat) (q : Record) :=
  acc (width words) (size q.1) + (q.2 * shapes (size q.1) + index q.1)
def decode (words : Nat → Nat) (h z : Nat) : Record :=
  let p := locate (width words) (h+1) z
  (reconstruct p.1 (p.2 % shapes p.1),p.2 / shapes p.1)

theorem rank_ok {words h q} (ok : admitted words h q) :
    rank words q < cap words h ∧ decode words h (rank words q) = q := by
  obtain ⟨room,v⟩ := ok
  obtain ⟨a,b⟩ := shape_forward q.1
  obtain ⟨lt,d,m⟩ := carve v a
  change _ < width words (size q.1) at lt
  obtain ⟨u,w⟩ := pack (show size q.1 < h+1 from Nat.lt_succ_of_le room) lt
  refine ⟨u,?_⟩
  rw [decode,rank,w]
  dsimp only
  rw [d,m,b]

theorem decode_ok {words h z} (ok : z < cap words h) :
    admitted words h (decode words h z) ∧ rank words (decode words h z) = z := by
  obtain ⟨a,b,c⟩ := unpack ok
  let p := locate (width words) (h+1) z
  change p.2 < words p.1 * shapes p.1 at b
  obtain ⟨v,k,e⟩ := recombine (shapes_pos _) b
  obtain ⟨s,t⟩ := shape_backward k
  simp only [admitted,rank,decode]
  rw [s,t,e,c]
  exact ⟨⟨Nat.le_of_lt_succ a,v⟩,rfl⟩

def fits (words : Nat → Nat) (h k : Nat) : Prop :=
  ∃ enc : Record → Nat, ∃ dec : Nat → Record,
    ∀ q, admitted words h q → enc q < k ∧ dec (enc q) = q

theorem minimum (words : Nat → Nat) (h k : Nat) :
    fits words h k ↔ cap words h ≤ k := by
  constructor
  · rintro ⟨enc,dec,good⟩
    apply bounded_map (fun i => enc (decode words h i))
    · intro i hi
      exact (good _ (decode_ok hi).1).1
    · intro i hi j hj eq
      obtain ⟨u,ui⟩ := decode_ok (words:=words) (h:=h) hi
      obtain ⟨v,vj⟩ := decode_ok (words:=words) (h:=h) hj
      have same := (good _ u).2.symm.trans ((congrArg dec eq).trans (good _ v).2)
      exact ui.symm.trans ((congrArg (rank words) same).trans vj)
  · intro hcap
    refine ⟨rank words,decode words h,?_⟩
    intro q ok
    obtain ⟨a,b⟩ := rank_ok ok
    exact ⟨Nat.lt_of_lt_of_le a hcap,b⟩

def exactWord : Nat → Nat → Nat
  | 0,_ => 1
  | n+1,r => (2^r / 2) * exactWord n r + (64-2^r) * exactWord n (r+1)

def unpointed (n : Nat) := exactWord n 0
def pointed (n : Nat) := 63*32^n

theorem unpointed10 : cap unpointed 10 = 337591329071490261685 := by decide +kernel
theorem pointed10 : cap pointed 10 = 348069662054218204191 := by decide +kernel
theorem final_layer :
    width unpointed 10 = 334581392706120117558 ∧
    width pointed 10 = 344869896865336786944 := by decide +kernel

theorem sharp :
    (¬ fits unpointed 10 (2^68)) ∧ fits unpointed 10 (2^69) ∧
    (¬ fits pointed 10 (2^68)) ∧ fits pointed 10 (2^69) := by
  simp only [minimum,unpointed10,pointed10]
  decide
end Count

-- Primitive hit-pivot and binary packing proofs taken from the prior
-- Joint.lean, Report 09, Frame. The word codec below uses them on all
-- six actor coordinates at each current target, independently of rank.
namespace Frame
abbrev V := Nat → Bool
def low (n : Nat) (x : V) : Prop := ∀ i, n ≤ i → x i = false
def add (x y : V) : V := fun i => x i ^^ y i
def basis (j : Nat) : V := fun i => decide (i = j)
def linear (f : V → Bool) : Prop := ∀ x y, f (add x y) = (f x ^^ f y)
/-- Eliminate a hit pivot p. The temporary value at p is immaterial. -/
def drop (p : Nat) (x : V) : V := fun i => if i < p then x i else x (i+1)
def insert (p : Nat) (d : V) (v : Bool) : V :=
  fun i => if i = p then v else if i < p then d i else d (i-1)
def liftHit (μ : V → Bool) (p : Nat) (d : V) (v : Bool) : V :=
  let x := insert p d v
  if μ x then x else add x (basis p)

theorem drop_low {n p : Nat} (hp : p < n) {x : V} (h : low n x) :
    low (n-1) (drop p x) := by
  intro i hi
  rw [drop,ite_eq_right (by omega),h _ (by omega)]

theorem lift_low {n p : Nat} (hp : p < n) (μ : V → Bool) {d : V}
    (hd : low (n-1) d) (v : Bool) : low n (liftHit μ p d v) := by
  intro i hi
  have hn : i ≠ p := by omega
  have hgt : ¬ i < p := by omega
  have eq : insert p d v i = false := by
    rw [insert,ite_eq_right hn,ite_eq_right hgt,hd _ (by omega)]
  unfold liftHit
  split
  · exact eq
  · simp [add,basis,hn,eq]

theorem insert_hit {μ : V → Bool} (lin : linear μ) {p : Nat}
    (pivot : μ (basis p) = true) (d : V) (v : Bool) :
    μ (liftHit μ p d v) = true := by
  unfold liftHit
  dsimp only
  split
  · assumption
  · rename_i m
    simp [lin _ _,pivot,m]

theorem lift_other {μ : V → Bool} {p i : Nat} (ne : i ≠ p) (d : V) (v : Bool) :
    liftHit μ p d v i = if i < p then d i else d (i-1) := by
  unfold liftHit
  split <;> simp [add,basis,ne,insert]

theorem drop_lift (μ : V → Bool) (p : Nat) (d : V) (v : Bool) :
    drop p (liftHit μ p d v) = d := by
  funext i
  rw [drop]
  split
  · rw [lift_other (by omega),ite_eq_left (by omega)]
  · rw [lift_other (by omega),ite_eq_right (by omega)]
    rfl

theorem equal_hit {μ : V → Bool} (lin : linear μ) {p : Nat}
    (pivot : μ (basis p) = true) {x y : V} (hx : μ x = true) (hy : μ y = true)
    (hd : drop p x = drop p y) : x = y := by
  have same : ∀ i, i ≠ p → x i = y i := by
    intro i ne
    by_cases lt : i < p
    · have q := congrFun hd i
      simpa [drop,lt] using q
    · have q := congrFun hd (i-1)
      have h : ¬ i-1 < p := by omega
      simpa [drop,h,show i-1+1=i by omega] using q
  by_cases e : x p = y p
  · funext i
    by_cases c : i = p
    · subst i; exact e
    exact same i c
  · have h : add x y = basis p := by
      funext i
      by_cases c : i = p
      · subst i
        cases u : x p <;> cases v : y p <;> simp_all [basis,add]
      simp [add,basis,c,same i c]
    rw [← h,lin,hx,hy] at pivot
    contradiction

theorem lift_drop {μ : V → Bool} (lin : linear μ) {p : Nat}
    (pivot : μ (basis p) = true) {x : V} (hit : μ x = true) (v : Bool) :
    liftHit μ p (drop p x) v = x :=
  equal_hit lin pivot (insert_hit lin pivot _ _) hit (drop_lift _ _ _ _)


/-- Little-endian binary packing, with zero extension. -/
def val : Nat → V → Nat
  | 0,_ => 0
  | n+1,x => (x 0).toNat + 2*val n (fun i => x (i+1))

def bits : Nat → Nat → Nat → Bool
  | 0,_,_ => false
  | n+1,d,i => if i = 0 then decide (d%2=1) else bits n (d/2) (i-1)

theorem val_lt (n : Nat) (x : V) : val n x < 2^n := by
  induction n generalizing x with
  | zero => exact Nat.zero_lt_one
  | succ n ih =>
    have := ih (fun i => x (i+1))
    rw [val,Nat.pow_succ]
    cases x 0 <;> simp <;> omega

theorem bits_low (n d : Nat) : low n (bits n d) := by
  induction n generalizing d with
  | zero => exact fun _ _ => rfl
  | succ n ih =>
    intro i hi
    rw [bits,ite_eq_right (by omega)]
    exact ih _ _ (by omega)

theorem val_bits {n d : Nat} (h : d < 2^n) : val n (bits n d) = d := by
  induction n generalizing d with
  | zero => rw [Nat.pow_zero] at h; rw [val]; omega
  | succ n ih =>
    rw [Nat.pow_succ] at h
    have tail : (fun i => bits (n+1) d (i+1)) = bits n (d/2) := by
      funext i
      rw [bits,ite_eq_right (by omega)];rfl
    rw [val,tail,ih (by omega)]
    by_cases eq : d%2 = 1 <;> simp [bits,eq] <;> omega

theorem bits_val {n : Nat} {x : V} (h : low n x) : bits n (val n x) = x := by
  induction n generalizing x with
  | zero =>
    funext i
    exact (h i (Nat.zero_le _)).symm
  | succ n ih =>
    have tl : low n (fun i => x (i+1)) := fun i hi => h _ (by omega)
    have old := ih tl
    have eq : val (n+1) x / 2 = val n (fun i => x (i+1)) := by
      rw [val]; cases x 0 <;> simp <;> omega
    funext i
    cases i with
    | zero =>
      rw [bits,ite_eq_left rfl,val]
      cases x 0 <;> simp <;> omega
    | succ i =>
      rw [bits,ite_eq_right (by omega),eq,old]
      rfl

/-- At a current nonzero target, μ is comparison with this target.
    The first set coefficient is one valid pivot. -/
structure Chart where
  μ : V → Bool
  p : Nat
  finite : p < 6
  lin : linear μ
  pivot : μ (basis p) = true

def Chart.offer (c : Chart) (a : V) := low 6 a ∧ c.μ a = true
def Chart.digit (c : Chart) (a : V) := val 5 (drop c.p a)
def Chart.actor (c : Chart) (d : Nat) := liftHit c.μ c.p (bits 5 d) false

theorem Chart.actor_digit (c : Chart) {a : V} (ok : c.offer a) :
    c.digit a < 32 ∧ c.actor (c.digit a) = a := by
  refine ⟨val_lt _ _,?_⟩
  have h : low 5 (drop c.p a) := drop_low c.finite ok.1
  rw [actor,digit,bits_val h,lift_drop c.lin c.pivot ok.2]

theorem Chart.digit_actor (c : Chart) {d : Nat} (ok : d < 32) :
    c.offer (c.actor d) ∧ c.digit (c.actor d) = d := by
  refine ⟨⟨lift_low c.finite _ (bits_low 5 d) _,insert_hit c.lin c.pivot _ _⟩,?_⟩
  rw [digit,actor,drop_lift,val_bits (show d < 2^5 from ok)]

/-- The live state determines the pivot and the next state. This proof
    works for any such family of charts and deterministic step function. -/
structure Run (S : Type) where
  chart : S → Chart
  step : S → V → S

namespace Run
variable {S : Type} (R : Run S)

def legal : S → List V → Prop
  | _,[] => True
  | s,a::as => (R.chart s).offer a ∧ legal (R.step s a) as

def packDigits : S → List V → Nat
  | _,[] => 0
  | s,a::as => packDigits (R.step s a) as * 32 + (R.chart s).digit a

def restore : S → Nat → Nat → List V
  | _,0,_ => []
  | s,n+1,z =>
    let a := (R.chart s).actor (z%32)
    a :: restore (R.step s a) n (z/32)

theorem packed {s : S} {w : List V} (ok : R.legal s w) :
    R.packDigits s w < 32^w.length ∧ R.restore s w.length (R.packDigits s w) = w := by
  induction w generalizing s with
  | nil => exact ⟨Nat.zero_lt_one,rfl⟩
  | cons a w ih =>
    obtain ⟨ad,act⟩ := (R.chart s).actor_digit ok.1
    obtain ⟨tail,back⟩ := ih ok.2
    obtain ⟨lt,d,m⟩ := carve tail ad
    rw [packDigits,List.length_cons,Nat.pow_succ,restore,m,act,d,back]
    exact ⟨lt,rfl⟩

theorem restored (s : S) {n z : Nat} (ok : z < 32^n) :
    (R.restore s n z).length = n ∧ R.legal s (R.restore s n z) ∧
    R.packDigits s (R.restore s n z) = z := by
  induction n generalizing s z with
  | zero =>
    rw [Nat.pow_zero] at ok
    exact ⟨rfl,trivial,show 0 = z by omega⟩
  | succ n ih =>
    rw [Nat.pow_succ] at ok
    obtain ⟨a,b,c⟩ := recombine (by decide : 0 < 32) ok
    obtain ⟨h,t⟩ := (R.chart s).digit_actor b
    obtain ⟨len,g,l⟩ := ih (R.step s ((R.chart s).actor (z%32))) a
    rw [restore]
    rw [List.length_cons,len,legal,packDigits,l,t,c]
    exact ⟨rfl,⟨h,g⟩,rfl⟩

end Run
end Frame

namespace Layout
def pack69 (tag digits x : Nat) := (tag * 2^50 + digits) * 64 + x
def unpack69 (z : Nat) := (z / 64 / 2^50, z / 64 % 2^50,z%64)

theorem recover {tag digits x : Nat} (t : tag < 2^13) (d : digits < 2^50)
    (s : x < 64) :
    pack69 tag digits x < 2^69 ∧ unpack69 (pack69 tag digits x) = (tag,digits,x) := by
  obtain ⟨a,b,c⟩ := carve t d
  obtain ⟨v,q,r⟩ := carve a s
  rw [pack69,unpack69,q,r,b,c]
  exact ⟨v,rfl⟩

theorem enough {n d : Nat} (h : n ≤ 10) (hd : d < 32^n) :
    d < 2^50 :=
  Nat.lt_of_lt_of_le hd (Nat.pow_le_pow_right (show 0 < 32 by decide) h)

theorem proper69 {S : Type} (R : Frame.Run S) (s : S) (w : List Frame.V)
    (shape : Shape) (len : w.length = shape.nodes + 1) (room : w.length ≤ 10)
    (ok : R.legal s w) {x : Nat} (hx : x < 64) :
    let z := pack69 shape.tag (R.packDigits s w) x
    z < 2^69 ∧ (unpack69 z).2.2 = x ∧
      ((Shape.read 10 (unpack69 z).1).map fun u =>
        (u, R.restore s (u.nodes+1) (unpack69 z).2.1)) = some (shape,w) := by
  obtain ⟨t,e⟩ := Shape.read_tag 10 shape (by omega)
  rw [Shape.tags] at t
  obtain ⟨lt,q⟩ := R.packed ok
  obtain ⟨v,b⟩ := recover (show shape.tag < 2^13 by omega) (enough room lt) hx
  dsimp only
  rw [b]
  dsimp only
  rw [e,Option.map_some]
  rw [←len,q]
  exact ⟨v,rfl,rfl⟩
end Layout

namespace Geometry
open Frame
def pair (x y : V) : Bool :=
  ((x 1 && y 0) ^^ (x 0 && y 1)) ^^
  ((x 3 && y 2) ^^ (x 2 && y 3)) ^^
  ((x 5 && y 4) ^^ (x 4 && y 5))

theorem flip (x y : V) : pair x y = pair y x := by
  unfold pair
  simp only [Bool.and_comm, Bool.xor_comm, Bool.xor_assoc]

theorem alternating (x : V) : pair x x = false := by
  simp [pair,Bool.and_comm]

theorem shuffle (a b c d : Bool) : ((a ^^ b) ^^ (c ^^ d)) =
    ((a ^^ c) ^^ (b ^^ d)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem linear_pair (x : V) : linear (pair x) := by
  intro y z
  simp only [pair,add,Bool.and_xor_distrib_left]
  rw [shuffle (x 1 && y 0),shuffle (x 3 && y 2),shuffle (x 5 && y 4)]
  rw [shuffle ((x 1 && y 0) ^^ (x 0 && y 1)),
      shuffle (((x 1 && y 0) ^^ (x 0 && y 1)) ^^ ((x 3 && y 2) ^^ (x 2 && y 3)))]

def active (x : V) : Prop := ∃ i, i < 6 ∧ x i = true
def pick (x : V) : Nat :=
  if x 1 then 0 else if x 0 then 1 else if x 3 then 2 else
  if x 2 then 3 else if x 5 then 4 else 5

theorem has_pivot {x : V} (ok : active x) :
    pick x < 6 ∧ pair x (basis (pick x)) = true := by
  unfold pick
  split
  · simp_all [pair,basis]
  split
  · simp_all [pair,basis]
  split
  · simp_all [pair,basis]
  split
  · simp_all [pair,basis]
  split
  · simp_all [pair,basis]
  · obtain ⟨i,h,b⟩ := ok
    have : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 := by omega
    rcases this with rfl|rfl|rfl|rfl|rfl|rfl <;> simp_all [pair,basis]

theorem active_hit {x a : V} (ok : pair x a = true) : active x := by
  by_cases q0 : x 0 = true
  · exact ⟨0,by decide,q0⟩
  by_cases q1 : x 1 = true
  · exact ⟨1,by decide,q1⟩
  by_cases q2 : x 2 = true
  · exact ⟨2,by decide,q2⟩
  by_cases q3 : x 3 = true
  · exact ⟨3,by decide,q3⟩
  by_cases q4 : x 4 = true
  · exact ⟨4,by decide,q4⟩
  by_cases q5 : x 5 = true
  · exact ⟨5,by decide,q5⟩
  simp [pair,q0,q1,q2,q3,q4,q5] at ok

theorem hits_again {x a : V} (ok : pair x a = true) : active (add x a) := by
  apply active_hit (a:=a)
  rw [flip,linear_pair _ _ _,alternating,flip,ok]
  rfl

-- Only used to make the functions total on bits. Zero is rejected on
-- entry for every positive word. No legal trajectory reaches this branch.
def chooseChart (x : V) : Chart :=
  if h : pick x < 6 ∧ pair x (basis (pick x)) = true then
    ⟨pair x,pick x,h.1,linear_pair x,h.2⟩
  else ⟨pair (basis 1),0,by decide,linear_pair _,by decide⟩

def living : Run V := ⟨chooseChart,add⟩

theorem chart_on {x : V} (ok : active x) :
    (living.chart x).μ = pair x ∧ (living.chart x).p = pick x := by
  simp [living,chooseChart,has_pivot ok]

def guarded : V → List V → Prop
  | _,[] => True
  | x,a::w => low 6 a ∧ pair x a = true ∧ guarded (add x a) w

theorem legal_iff {x : V} (ok : active x) (w : List V) :
    living.legal x w ↔ guarded x w := by
  induction w generalizing x with
  | nil => exact Iff.rfl
  | cons a w ih =>
    rw [Run.legal,Chart.offer,(chart_on ok).1,guarded]
    constructor
    · rintro ⟨⟨lo,h⟩,t⟩
      exact ⟨lo,h,(ih (hits_again h)).mp t⟩
    · rintro ⟨lo,h,t⟩
      exact ⟨⟨lo,h⟩,(ih (hits_again h)).mpr t⟩

def store (x : V) (s : Shape) (w : List V) :=
  Layout.pack69 s.tag (living.packDigits x w) (val 6 x)

def readValue (z : Nat) : Option (V × Shape × List V) :=
  let p := Layout.unpack69 z
  let x := bits 6 p.2.2
  (Shape.read 10 p.1).map fun u => (x,u,living.restore x (u.nodes+1) p.2.1)

/-- The address is the only input to readValue. The chosen chart's
    starting coordinate is recovered internally, before the first actor. -/
theorem exact_payload {x : V} (lo : low 6 x) (ok : active x)
    (s : Shape) {w : List V} (len : w.length = s.nodes+1) (room : w.length ≤ 10)
    (g : guarded x w) : store x s w < 2^69 ∧ readValue (store x s w) = some (x,s,w) := by
  obtain ⟨a,b,c⟩ := Layout.proper69 living x w s len room ((legal_iff ok w).mpr g) (val_lt 6 x)
  refine ⟨a,?_⟩
  rw [readValue,store]
  rw [b,bits_val lo]
  simpa only [Option.map_map,Function.comp_def,Option.map_some] using congrArg (Option.map (fun p => (x,p))) c

end Geometry

namespace Port
open Frame Geometry


def advance (x : V) (w : List V) := w.foldl add x

theorem guard_append (x : V) (l r : List V) :
    guarded x (l ++ r) ↔ guarded x l ∧ guarded (advance x l) r := by
  induction l generalizing x with
  | nil => simp [guarded,advance]
  | cons a l ih =>
    rw [List.cons_append,guarded,guarded,ih]
    simp only [advance,List.foldl_cons,and_assoc]

/-- Operations on valid nonempty codes. Guards for range, positive
    length and canonicality are the caller's preconditions here. -/
def select (pointed : Bool) (canon : List V → V) (x : V) (w : List V) :=
  if pointed then x else canon w

structure Fields where
  store : V → Shape → List V → Nat
  readValue : Nat → Option (V × Shape × List V)
  exact_payload : ∀ {x}, low 6 x → active x →
    ∀ (u : Shape) {w}, List.length w = u.nodes+1 → List.length w ≤ 10 →
    guarded x w → store x u w < 2^69 ∧ readValue (store x u w) = some (x,u,w)

def application : Fields := ⟨store,readValue,exact_payload⟩

variable (f : Fields)

def join69 (pointed : Bool) (canon : List V → V) (l r : Nat) : Option Nat :=
  match f.readValue l, f.readValue r with
  | some (x,u,p),some (y,v,q) =>
    if p.length + q.length ≤ 10 ∧
        (pointed = false ∨ val 6 (advance x p) = val 6 y) then
      some (f.store (select pointed canon x (p++q)) (.fork u v) (p++q))
    else none
  | _,_ => none

def split69 (pointed : Bool) (canon : List V → V) (z : Nat) : Option (Nat × Nat) :=
  match f.readValue z with
  | some (x,.fork u v,w) =>
    let p := w.take (u.nodes+1)
    let q := w.drop (u.nodes+1)
    some (f.store (select pointed canon x p) u p,
          f.store (select pointed canon (advance x p) q) v q)
  | _ => none

def valid (x : V) (w : List V) := low 6 x ∧ active x ∧ guarded x w

theorem joint {m : Bool} {c : List V → V}
    {x y : V} {p q : List V} {u v : Shape}
    (a : valid x p) (b : valid y q)
    (left : p.length = u.nodes+1) (right : q.length = v.nodes+1)
    (room : p.length + q.length ≤ 10)
    (meet : m = true → advance x p = y)
    (source : m = false → c p = x ∧ c q = y)
    (combined : m = false → valid (c (p++q)) (p++q)) :
    let l := f.store x u p
    let r := f.store y v q
    let z := f.store (select m c x (p++q)) (.fork u v) (p++q)
    z < 2^69 ∧ join69 f m c l r = some z ∧ split69 f m c z = some (l,r) := by
  have lp := (f.exact_payload a.1 a.2.1 u left (by omega) a.2.2).2
  have rp := (f.exact_payload b.1 b.2.1 v right (by omega) b.2.2).2
  have jointOk : valid (select m c x (p++q)) (p++q) := by
    cases m with
    | false => exact combined rfl
    | true =>
      refine ⟨a.1,a.2.1,(guard_append _ _ _).mpr ⟨a.2.2,?_⟩⟩
      change guarded (advance x p) q
      rw [meet rfl]
      exact b.2.2
  obtain ⟨lt,back⟩ := f.exact_payload jointOk.1 jointOk.2.1 (.fork u v)
    (by rw [List.length_append,Shape.nodes];omega)
    (by rw [List.length_append]; exact room) jointOk.2.2
  have compatible : m = false ∨ val 6 (advance x p) = val 6 y := by
    cases m with
    | false => exact Or.inl rfl
    | true => exact Or.inr (congrArg _ (meet rfl))
  refine ⟨lt,?_,?_⟩
  · simp only [join69,lp,rp,room,compatible,and_self,ite_true]
  · simp only [split69,back]
    simp only [←left,List.take_left,List.drop_left]
    cases m with
    | true => simp only [select,ite_true,meet rfl]
    | false =>
      obtain ⟨cp,cq⟩ := source rfl
      simp only [select,Bool.false_eq_true,ite_false,cp,cq]

theorem pointed_mismatch {x y : V} {p q : List V} {u v : Shape} (c : List V → V)
    (lp : f.readValue (f.store x u p) = some (x,u,p))
    (rp : f.readValue (f.store y v q) = some (y,v,q))
    (mis : val 6 (advance x p) ≠ val 6 y) :
    join69 f true c (f.store x u p) (f.store y v q) = none := by
  simp [join69,lp,rp,mis]

theorem anonymous_example :
    store (basis 1) (.fork (.fork .tip .tip) .tip) [basis 0,basis 0,basis 0] =
      4*2^56+2 ∧
    store (basis 1) (.fork .tip (.fork .tip .tip)) [basis 0,basis 0,basis 0] =
      3*2^56+2 := by decide +kernel

/-- A chronological decoder cannot return both cuts, even with the
    entire leaf list available. -/
theorem no_cut (splitter : List Nat → Nat) :
    ¬ (splitter [1,1,1] = 1 ∧ splitter [1,1,1] = 2) := by omega

def compose (a b : Nat × Nat) : Option (Nat × Nat) :=
  if a.1 ≠ a.2 ∧ a.2 = b.1 ∧ b.1 ≠ b.2 ∧ a.1 ≠ b.2 then some (a.1,b.2)
  else none

theorem four_port :
    compose (0,1) (1,3) = some (0,3) ∧
    compose (0,2) (2,3) = some (0,3) ∧
    compose (0,2) (1,3) = none := by decide

theorem junction_obstruction {p q r s : Nat} (ne : q ≠ s)
    (restore : Nat × Nat → (Nat × Nat) × (Nat × Nat)) :
    ¬ (restore (p,r) = ((p,q),(q,r)) ∧ restore (p,r) = ((p,s),(s,r))) := by
  rintro ⟨a,b⟩
  exact ne (congrArg (fun t => t.1.2) (a.symm.trans b))

end Port

end Tree10

#print axioms Tree10.carve
#print axioms Tree10.recombine
#print axioms Tree10.acc_congr
#print axioms Tree10.pack
#print axioms Tree10.unpack
#print axioms Tree10.cat_zero
#print axioms Tree10.cat_succ
#print axioms Tree10.cat_pos
#print axioms Tree10.Shape.to_from
#print axioms Tree10.Shape.from_to
#print axioms Tree10.Shape.read_tag
#print axioms Tree10.Shape.tag_read
#print axioms Tree10.Shape.tags
#print axioms Tree10.Shape.alias_test
#print axioms Tree10.Chunk.split_join
#print axioms Tree10.Chunk.join_split
#print axioms Tree10.Chunk.transport
#print axioms Tree10.Chunk.mismatch
#print axioms Tree10.Count.shapes_pos
#print axioms Tree10.Count.shape_forward
#print axioms Tree10.Count.shape_backward
#print axioms Tree10.Count.rank_ok
#print axioms Tree10.Count.decode_ok
#print axioms Tree10.Count.minimum
#print axioms Tree10.Count.unpointed10
#print axioms Tree10.Count.pointed10
#print axioms Tree10.Count.final_layer
#print axioms Tree10.Count.sharp
#print axioms Tree10.Frame.drop_low
#print axioms Tree10.Frame.lift_low
#print axioms Tree10.Frame.insert_hit
#print axioms Tree10.Frame.lift_other
#print axioms Tree10.Frame.drop_lift
#print axioms Tree10.Frame.equal_hit
#print axioms Tree10.Frame.lift_drop
#print axioms Tree10.Frame.val_lt
#print axioms Tree10.Frame.bits_low
#print axioms Tree10.Frame.val_bits
#print axioms Tree10.Frame.bits_val
#print axioms Tree10.Frame.Chart.actor_digit
#print axioms Tree10.Frame.Chart.digit_actor
#print axioms Tree10.Frame.Run.packed
#print axioms Tree10.Frame.Run.restored
#print axioms Tree10.Layout.recover
#print axioms Tree10.Layout.enough
#print axioms Tree10.Layout.proper69
#print axioms Tree10.Geometry.flip
#print axioms Tree10.Geometry.alternating
#print axioms Tree10.Geometry.shuffle
#print axioms Tree10.Geometry.linear_pair
#print axioms Tree10.Geometry.has_pivot
#print axioms Tree10.Geometry.active_hit
#print axioms Tree10.Geometry.hits_again
#print axioms Tree10.Geometry.chart_on
#print axioms Tree10.Geometry.legal_iff
#print axioms Tree10.Geometry.exact_payload
#print axioms Tree10.Port.guard_append
#print axioms Tree10.Port.joint
#print axioms Tree10.Port.pointed_mismatch
#print axioms Tree10.Port.anonymous_example
#print axioms Tree10.Port.no_cut
#print axioms Tree10.Port.four_port
#print axioms Tree10.Port.junction_obstruction
