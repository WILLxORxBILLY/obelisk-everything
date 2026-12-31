import Init

/-!
Blueprint 09. One self-delimiting ordinal per chronological word of length
at most h. The scan state counts the dimension of the actor span. A digit
names an actor within one of the two menus on that particular prefix.
-/
namespace Joint09
set_option autoImplicit false

/-- Euclidean splitting for a positive group stride. -/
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

structure Edge where
  outer : Bool
  digit : Nat
  deriving DecidableEq, Repr

def advance (r : Nat) (e : Edge) : Nat := if e.outer then r+1 else r

structure Fan where
  inside : Nat → Nat
  outside : Nat → Nat

namespace Fan
variable (M : Fan)

def allowed (r : Nat) (e : Edge) : Prop :=
  e.digit < if e.outer then M.outside r else M.inside r

def legal : Nat → Nat → List Edge → Prop
  | _,_,[] => True
  | 0,_,_::_ => False
  | h+1,r,e::es => M.allowed r e ∧ legal h (advance r e) es

def count : Nat → Nat → Nat
  | 0,_ => 1
  | h+1,r => 1 + M.inside r * count h r + M.outside r * count h (r+1)

def exactCount : Nat → Nat → Nat
  | 0,_ => 1
  | h+1,r => M.inside r * exactCount h r + M.outside r * exactCount h (r+1)

/-- Adding one level to the horizon admits exactly the new deepest layer. -/
theorem new_layer (h r : Nat) : M.count (h+1) r = M.count h r + M.exactCount (h+1) r := by
  induction h generalizing r with
  | zero => simp [count,exactCount,Nat.add_assoc]
  | succ h ih =>
    have now := ih r
    rw [count] at now
    rw [count,ih r,ih (r+1),exactCount.eq_2 M r (h+1)]
    rw [Nat.mul_add,Nat.mul_add]
    omega

theorem positive (h r : Nat) : 0 < M.count h r := by
  cases h <;> rw [count] <;> omega

/-- h is the remaining depth after this edge. -/
def span (h r : Nat) : Nat := M.inside r * M.count h r

def base (h r : Nat) (e : Edge) : Nat :=
  1 + (if e.outer then M.span h r else 0) + e.digit * M.count h (advance r e)

def split (h r x : Nat) : Edge × Nat :=
  if x < M.span h r then
    (⟨false,x/M.count h r⟩,x%M.count h r)
  else
    let y := x - M.span h r
    (⟨true,y/M.count h (r+1)⟩,y%M.count h (r+1))

theorem forward {h r e j} (he : M.allowed r e) (hj : j < M.count h (advance r e)) :
    0 < M.base h r e + j ∧ M.base h r e + j < M.count (h+1) r ∧
    M.split h r (M.base h r e + j - 1) = (e,j) := by
  obtain ⟨b,d⟩ := e
  cases b with
  | false =>
    change d < M.inside r at he
    change j < M.count h r at hj
    obtain ⟨lt,dv,md⟩ := carve he hj
    simp only [count,base,advance,split,span,Bool.false_eq_true,ite_false]
    refine ⟨by omega,by omega,?_⟩
    rw [show 1+0+d*M.count h r+j-1 = d*M.count h r+j by omega,ite_eq_left lt,dv,md]
  | true =>
    change d < M.outside r at he
    change j < M.count h (r+1) at hj
    obtain ⟨lt,dv,md⟩ := carve he hj
    simp only [count,base,advance,split,span,ite_true]
    refine ⟨by omega,by omega,?_⟩
    rw [ite_eq_right (by omega)]
    rw [show 1 + M.inside r*M.count h r + d*M.count h (r+1)+j-1-M.inside r*M.count h r =
      d*M.count h (r+1)+j by omega,dv,md]

theorem backward {h r x} (hx : x+1 < M.count (h+1) r) :
    let u := M.split h r x
    M.allowed r u.1 ∧ u.2 < M.count h (advance r u.1) ∧ M.base h r u.1 + u.2 = x+1 := by
  rw [count] at hx
  by_cases lt : x < M.inside r * M.count h r
  · obtain ⟨d,j,eq⟩ := recombine (M.positive h r) lt
    simp only [split,span,lt,allowed,advance,base,Bool.false_eq_true,ite_true,ite_false]
    exact ⟨d,j,by omega⟩
  · have lt' : x-M.inside r*M.count h r < M.outside r*M.count h (r+1) := by omega
    obtain ⟨d,j,eq⟩ := recombine (M.positive h (r+1)) lt'
    simp only [split,span,lt,allowed,advance,base,ite_false,ite_true]
    exact ⟨d,j,by omega⟩

def code : Nat → Nat → List Edge → Nat
  | h+1,r,e::es => M.base h r e + code h (advance r e) es
  | _,_,_ => 0

/-- Greedy descent stops at zero without reading a duration. -/
def descend : Nat → Nat → Nat → List Edge
  | h+1,r,x+1 =>
    let u := M.split h r x
    u.1 :: descend h (advance r u.1) u.2
  | _,_,_ => []

def decode (h r i : Nat) : Option (List Edge) :=
  if i < M.count h r then some (M.descend h r i) else none

theorem encode_ok {h r es} (ok : M.legal h r es) :
    M.code h r es < M.count h r ∧ M.descend h r (M.code h r es) = es := by
  induction h generalizing r es with
  | zero =>
    cases es with
    | nil => exact ⟨Nat.zero_lt_one,rfl⟩
    | cons => contradiction
  | succ h ih =>
    cases es with
    | nil => exact ⟨M.positive _ _,rfl⟩
    | cons e es =>
      obtain ⟨lt,back⟩ := ih ok.2
      obtain ⟨pos,bound,splitEq⟩ := M.forward ok.1 lt
      refine ⟨bound,?_⟩
      rw [code]
      generalize z : M.base h r e + M.code h (advance r e) es = i at pos splitEq ⊢
      cases i with
      | zero => omega
      | succ i =>
        rw [descend]
        change M.split h r i = _ at splitEq
        rw [splitEq]
        exact congrArg (List.cons e) back

theorem decode_ok {h r i} (hi : i < M.count h r) :
    M.legal h r (M.descend h r i) ∧ M.code h r (M.descend h r i) = i := by
  induction h generalizing r i with
  | zero =>
    rw [count] at hi
    rw [show i = 0 by omega]
    exact ⟨True.intro,rfl⟩
  | succ h ih =>
    cases i with
    | zero => exact ⟨True.intro,rfl⟩
    | succ i =>
      obtain ⟨allowed,lt,eq⟩ := M.backward hi
      obtain ⟨ok,re⟩ := ih lt
      rw [descend]
      refine ⟨⟨allowed,ok⟩,?_⟩
      rw [code,re,eq]

theorem padding {h r i} (hi : M.count h r ≤ i) : M.decode h r i = none := by
  rw [decode,ite_eq_right (by omega)]


/-- Only the rank of the reconstructed prefix enters the next stride. -/
def land : Nat → List Edge → Nat
  | r,[] => r
  | r,e::es => land (advance r e) es

theorem snoc_ok (h r : Nat) (es : List Edge) (e : Edge) :
    M.legal h r (es ++ [e]) ↔
      M.legal h r es ∧ es.length < h ∧ M.allowed (land r es) e := by
  induction h generalizing r es with
  | zero => cases es <;> simp [legal]
  | succ h ih =>
    cases es with
    | nil => simp [legal,land]
    | cons a es =>
      simp only [List.cons_append,legal,ih,List.length_cons,Nat.succ_lt_succ_iff,land,and_assoc]

def offset (h r : Nat) (es : List Edge) (e : Edge) :=
  M.base (h-es.length-1) (land r es) e

/-- This reads the currently live residual, retaining only the last
positive one and the last edge. The first zero ends the traversal. -/
def lastLive : Nat → Nat → Nat → Option (Edge × Nat)
  | h+1,r,x+1 =>
    let u := M.split h r x
    if u.2 = 0 then some (u.1,x+1) else lastLive h (advance r u.1) u.2
  | _,_,_ => none

theorem positive_edge {h r a es} (ok : M.legal h r (a::es)) :
    0 < M.code h r (a::es) := by
  cases h with
  | zero => contradiction
  | succ h =>
    have hj := (M.encode_ok ok.2).1
    exact (M.forward ok.1 hj).1

theorem append_exact {h r es e} (ok : M.legal h r (es ++ [e])) :
    M.code h r (es ++ [e]) = M.code h r es + M.offset h r es e ∧
    M.lastLive h r (M.code h r (es ++ [e])) = some (e,M.offset h r es e) := by
  induction h generalizing r es with
  | zero =>
    have := ((M.snoc_ok _ _ _ _).mp ok).2.1
    omega
  | succ h ih =>
    cases es with
    | nil =>
      have ij : 0 < M.count h (advance r e) := M.positive _ _
      obtain ⟨he,_⟩ := (show M.legal (h+1) r [e] from ok)
      obtain ⟨pos,_,sp⟩ := M.forward he ij
      simp only [List.nil_append,code,offset,land,List.length_nil,Nat.sub_zero,
        Nat.add_zero,Nat.zero_add,Nat.add_sub_cancel] at sp pos ⊢
      refine ⟨True.intro,?_⟩
      generalize M.base h r e = z at pos sp ⊢
      cases z with
      | zero => omega
      | succ z =>
        change M.split h r z = _ at sp
        rw [lastLive,sp]
        rfl
    | cons a es =>
      rw [List.cons_append] at ok ⊢
      have pos := M.positive_edge ok
      obtain ⟨ha,hs⟩ := ok
      obtain ⟨up,down⟩ := ih hs
      have sp := (M.forward ha (M.encode_ok hs).1).2.2
      have hn : 0 < M.code h (advance r a) (es ++ [e]) := by
        cases es with
        | nil => exact M.positive_edge hs
        | cons => exact M.positive_edge hs
      have eq : M.offset (h+1) r (a::es) e = M.offset h (advance r a) es e := by
        simp [offset,land]
      rw [eq,code,code]
      rw [code] at pos
      refine ⟨by omega,?_⟩
      generalize M.base h r a + M.code h (advance r a) (es ++ [e]) = z at pos sp ⊢
      cases z with
      | zero => omega
      | succ z =>
        change M.split h r z = _ at sp
        rw [lastLive,sp]
        simp only [ite_eq_right (Nat.ne_of_gt hn)]
        exact down

/- The list describes local replay work. The stored and returned
    live code is one integer, including its stop decision. -/
instance {r : Nat} {e : Edge} : Decidable (M.allowed r e) := by
  unfold allowed
  infer_instance

def push (h r i : Nat) (e : Edge) : Option Nat :=
  let p := M.descend h r i
  if i < M.count h r ∧ p.length < h ∧
      M.allowed (land r p) e
  then some (i + M.offset h r p e)
  else none

def pop (h r i : Nat) : Option (Nat × Edge) :=
  if i < M.count h r then (M.lastLive h r i).map fun q => (i-q.2,q.1)
  else none

theorem push_ok {h r es e} (ok : M.legal h r (es ++ [e])) :
    M.push h r (M.code h r es) e = some (M.code h r (es ++ [e])) := by
  obtain ⟨hs,lt,hd⟩ := (M.snoc_ok _ _ _ _).mp ok
  obtain ⟨bound,inv⟩ := M.encode_ok hs
  unfold push
  rw [inv]
  exact (ite_eq_left ⟨bound,lt,hd⟩).trans (congrArg some (M.append_exact ok).1.symm)

theorem pop_ok {h r es e} (ok : M.legal h r (es ++ [e])) :
    M.pop h r (M.code h r (es ++ [e])) = some (M.code h r es,e) := by
  obtain ⟨up,down⟩ := M.append_exact ok
  rw [pop,ite_eq_left (M.encode_ok ok).1,down,up]
  simp

theorem push_pop {h r i e j} (f : M.push h r i e = some j) :
    j < M.count h r ∧ M.pop h r j = some (i,e) := by
  unfold push at f
  dsimp only at f
  split at f
  · rename_i good
    obtain ⟨hp,hi⟩ := M.decode_ok good.1
    have ok := (M.snoc_ok h r _ e).mpr ⟨hp,good.2⟩
    have u : j = M.code h r (M.descend h r i ++ [e]) := by
      rw [(M.append_exact ok).1,hi]
      exact (Option.some.inj f).symm
    rw [u]
    exact ⟨(M.encode_ok ok).1,by rw [M.pop_ok ok,hi]⟩
  · contradiction


theorem end_case (es : List Edge) : es = [] ∨ ∃ t a, es = t ++ [a] := by
  induction es with
  | nil => exact Or.inl rfl
  | cons e es ih =>
    rcases ih with h | ⟨t,a,h⟩
    · exact Or.inr ⟨[],e,by rw [h]; rfl⟩
    · exact Or.inr ⟨e::t,a,by rw [h]; rfl⟩

theorem pop_push {h r i} (pos : 0 < i) (hi : i < M.count h r) :
    ∃ j e, M.pop h r i = some (j,e) ∧ M.push h r j e = some i ∧ j < i := by
  obtain ⟨ok,eq⟩ := M.decode_ok hi
  rcases end_case (M.descend h r i) with empty | ⟨t,e,last⟩
  · rw [empty] at eq
    exfalso
    cases h <;> simp [code] at eq <;> omega
  · rw [last] at ok eq
    refine ⟨M.code h r t,e,?_,?_,?_⟩
    · rw [← eq]; exact M.pop_ok ok
    · rw [← eq]; exact M.push_ok ok
    rw [(M.append_exact ok).1] at eq
    unfold offset base at eq
    omega

theorem pop_empty (h r : Nat) : M.pop h r 0 = none := by
  rw [pop,ite_eq_left (M.positive h r)]
  cases h <;> rfl

theorem no_updates {h r i} (hi : M.count h r ≤ i) (e : Edge) :
    M.pop h r i = none ∧ M.push h r i e = none := by
  simp [pop,push,Nat.not_lt_of_ge hi]

/-- Any lossless representation of all legal words, including every stop. -/
def fits (h r k : Nat) : Prop :=
  ∃ enc : List Edge → Nat, ∃ dec : Nat → Option (List Edge),
    ∀ es, M.legal h r es → enc es < k ∧ dec (enc es) = some es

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


theorem minimum (h r k : Nat) : M.fits h r k ↔ M.count h r ≤ k := by
  constructor
  · rintro ⟨enc,dec,good⟩
    apply bounded_map (fun i => enc (M.descend h r i))
    · intro i hi
      exact (good _ (M.decode_ok hi).1).1
    · intro i hi j hj eq
      obtain ⟨u,ui⟩ := M.decode_ok hi
      obtain ⟨v,vj⟩ := M.decode_ok hj
      have same := Option.some.inj
        ((good _ u).2.symm.trans ((congrArg dec eq).trans (good _ v).2))
      exact ui.symm.trans ((congrArg (M.code h r) same).trans vj)
  · intro hcap
    refine ⟨M.code h r,M.decode h r,?_⟩
    intro es ok
    obtain ⟨lt,inv⟩ := M.encode_ok ok
    exact ⟨Nat.lt_of_lt_of_le lt hcap,by rw [decode,ite_eq_left lt,inv]⟩

end Fan

namespace Division

/-- Restoring division against a fixed stride, MSB-first. -/
def run (w : Nat) : Nat → Nat → Nat × Nat
  | 0,x => (0,x)
  | k+1,x =>
    let y := 2^k*w
    if x < y then run w k x
    else
      let u := run w k (x-y)
      (2^k+u.1,u.2)

theorem law {w : Nat} {k x : Nat} (hx : x < 2^k*w) :
    let u := run w k x
    u.1 < 2^k ∧ u.2 < w ∧ u.1*w + u.2 = x := by
  induction k generalizing x with
  | zero =>
    simp only [Nat.pow_zero,Nat.one_mul] at hx
    exact ⟨Nat.zero_lt_one,hx,by simp [run]⟩
  | succ k ih =>
    rw [Nat.pow_succ,Nat.mul_right_comm] at hx
    by_cases lt : x < 2^k*w
    · obtain ⟨q,r,z⟩ := ih lt
      rw [run]
      dsimp only
      rw [ite_eq_left lt,Nat.pow_succ]
      exact ⟨by omega,r,z⟩
    · have lt' : x-2^k*w < 2^k*w := by omega
      obtain ⟨q,r,z⟩ := ih lt'
      rw [run]
      dsimp only
      rw [ite_eq_right lt]
      dsimp only
      rw [Nat.add_mul,Nat.pow_succ]
      exact ⟨by omega,r,by omega⟩

theorem quotient {w : Nat} {k x : Nat} (hx : x < 2^k*w) :
    run w k x = (x/w,x%w) := by
  obtain ⟨q,r,z⟩ := law hx
  obtain ⟨_,dv,md⟩ := carve q r
  rw [z] at dv md
  exact Prod.ext dv.symm md.symm

/-- A subtract that is taken fits the existing residual width. -/
theorem selected {x y cap : Nat} (hx : x < cap) (take : y ≤ x) :
    x-y < cap ∧ (x-y)%cap = x-y ∧ (x-y)+y = x := by
  have lt : x-y < cap := by omega
  exact ⟨lt,Nat.mod_eq_of_lt lt,Nat.sub_add_cancel take⟩

end Division

namespace Fan
variable (M : Fan)

/-- The finite-rank dynamic program. This explicit row cache is the
    constructive lookup method of Report 08. -/
def cache {w : Nat} (f : Fin w → Nat) : Fin w → Nat :=
  let a := (List.ofFn f).toArray
  fun q => a[q.val]?.getD 0

theorem cache_get {w : Nat} (f : Fin w → Nat) (q : Fin w) : cache f q = f q := by
  unfold cache
  have h : q.val < (List.ofFn f).length := by rw [List.length_ofFn]; exact q.isLt
  rw [Array.getElem?_eq_getElem (show q.val < (List.ofFn f).toArray.size from h)]
  change ((List.ofFn f)[q.val]'h) = f q
  rw [List.getElem_ofFn]

def table (n : Nat) : Nat → Fin (n+1) → Nat
  | 0 => fun _ => 1
  | h+1 =>
    let prev := table n h
    cache fun r =>
      1 + M.inside r.val * prev r +
      M.outside r.val * (if p : r.val < n then prev ⟨r.val+1,Nat.succ_lt_succ p⟩ else 0)

theorem table_ok {n : Nat} (last : M.outside n = 0) (h : Nat) (r : Fin (n+1)) :
    M.table n h r = M.count h r.val := by
  induction h generalizing r with
  | zero => rfl
  | succ h ih =>
    rw [table,count]
    rw [cache_get]
    by_cases ht : r.val < n
    · simp only [dite_eq_left ht,ih]
    · have eq : r.val = n := by omega
      simp only [ih,eq,last,Nat.zero_mul]

theorem grows_height {h k : Nat} (hk : h ≤ k) (r : Nat) :
    M.count h r ≤ M.count k r := by
  induction hk with
  | refl => exact Nat.le_refl _
  | step _ ih =>
    rw [M.new_layer]
    omega

theorem decreases_rank {n : Nat}
    (fan : ∀ r, r < n → M.inside (r+1) + M.outside (r+1) ≤ M.inside r + M.outside r)
    (last : M.outside n = 0) (h : Nat) {r : Nat} (hr : r < n) :
    M.count h (r+1) ≤ M.count h r := by
  induction h generalizing r with
  | zero => exact Nat.le_refl _
  | succ h ih =>
    have a := Nat.mul_le_mul_left (M.inside r) (ih hr)
    have b : M.outside (r+1) * M.count h (r+1+1) ≤ M.outside (r+1) * M.count h (r+1) := by
      by_cases hl : r+1 < n
      · exact Nat.mul_le_mul_left _ (ih hl)
      · rw [show r+1 = n by omega,last,Nat.zero_mul,Nat.zero_mul];exact Nat.le_refl _
    have c := Nat.mul_le_mul_right (M.count h (r+1)) (fan r hr)
    rw [Nat.add_mul,Nat.add_mul] at c
    rw [count,count]
    omega

theorem root_bound {n : Nat}
    (fan : ∀ r, r < n → M.inside (r+1) + M.outside (r+1) ≤ M.inside r + M.outside r)
    (last : M.outside n = 0) (h : Nat) {r : Nat} (hr : r ≤ n) :
    M.count h r ≤ M.count h 0 := by
  induction r with
  | zero => exact Nat.le_refl _
  | succ r ih =>
    exact Nat.le_trans (M.decreases_rank fan last h hr) (ih (by omega))

end Fan

namespace Six
def M : Fan := ⟨fun r => 2^r / 2, fun r => 64 - 2^r⟩

theorem last : M.outside 6 = 0 := by decide

theorem decreasing (r : Nat) (h : r < 6) :
    M.inside (r+1) + M.outside (r+1) ≤ M.inside r + M.outside r := by
  have : r = 0 ∨ r = 1 ∨ r = 2 ∨ r = 3 ∨ r = 4 ∨ r = 5 := by omega
  rcases this with rfl | rfl | rfl | rfl | rfl | rfl <;> decide

theorem exact_totals :
    M.count 10 0 = 70964974101017809 ∧ M.count 9 0 = 2149385309137900 ∧
    M.exactCount 10 0 = 68815588791879909 := by
  have a := M.table_ok last 10 ⟨0,by decide⟩
  have b := M.table_ok last 9 ⟨0,by decide⟩
  have t : M.count 10 0 = 70964974101017809 := a.symm.trans (by decide)
  have u : M.count 9 0 = 2149385309137900 := b.symm.trans (by decide)
  refine ⟨t,u,?_⟩
  have e := M.new_layer 9 0
  rw [t,u] at e
  change 70964974101017809 = 2149385309137900 + M.exactCount 10 0 at e
  omega

theorem sharp : ¬ M.fits 10 0 (2^55) ∧ M.fits 10 0 (2^56) := by
  rw [M.minimum,M.minimum,exact_totals.1]
  decide

theorem fits_register {h r : Nat} (hh : h ≤ 10) (hr : r ≤ 6) :
    M.count h r < 2^56 := by
  have a := M.root_bound decreasing last h hr
  have b := M.grows_height hh 0
  rw [exact_totals.1] at b
  omega

theorem fits_trial {h r k : Nat} (hh : h < 10) (hr : r ≤ 6) (hk : k < 6) :
    2^k * M.count h r < 2^56 := by
  have a := M.root_bound decreasing last h hr
  have b := M.grows_height (show h ≤ 9 from by omega) 0
  rw [exact_totals.2.1] at b
  have c : 2^k ≤ 32 := by
    have : k = 0 ∨ k = 1 ∨ k = 2 ∨ k = 3 ∨ k = 4 ∨ k = 5 := by omega
    rcases this with rfl | rfl | rfl | rfl | rfl | rfl <;> decide
  have := Nat.mul_le_mul_right (M.count h r) c
  omega

end Six

namespace Frame
abbrev V := Nat → Bool
def low (n : Nat) (x : V) : Prop := ∀ i, n ≤ i → x i = false
def add (x y : V) : V := fun i => x i ^^ y i
def basis (j : Nat) : V := fun i => decide (i = j)
def linear (f : V → Bool) : Prop := ∀ x y, f (add x y) = (f x ^^ f y)

/-- Inside the span only mu matters. Outside, any coordinate above the
    current rank with value one supplies an independent correction. -/
def reachable (μ : V → Bool) (r : Nat) (b : V) : Prop :=
  ∃ f, linear f ∧ (∀ x, low r x → f x = μ x) ∧ f b = true

theorem inside {μ : V → Bool} (lin : linear μ) {r : Nat} {b : V} (h : low r b) :
    reachable μ r b ↔ μ b = true := by
  constructor
  · rintro ⟨f,_,eq,hit⟩
    exact (eq b h).symm.trans hit
  · intro hit
    exact ⟨μ,lin,fun _ _ => rfl,hit⟩

theorem exchange (a b c d : Bool) :
    ((a ^^ b) ^^ (c ^^ d)) = ((a ^^ c) ^^ (b ^^ d)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem outside {μ : V → Bool} (lin : linear μ) {r j : Nat} {b : V}
    (high : r ≤ j) (bit : b j = true) : reachable μ r b := by
  cases e : μ b with
  | true => exact ⟨μ,lin,fun _ _ => rfl,e⟩
  | false =>
    refine ⟨fun x => μ x ^^ x j,?_,?_,?_⟩
    · intro x y
      simp only [lin x y,add]
      exact exchange _ _ _ _
    · intro x hx
      simp [hx j high]
    · simp [e, bit]

theorem nonzero_after (μ : V → Bool) (B : V → V → Bool) (a : V)
    (hit : μ a = true) (alt : B a a = false) :
    (μ a ^^ B a a) = true := by rw [hit,alt]; rfl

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

theorem low_iff {n r : Nat} (hr : r ≤ n) {x : V} (hx : low n x) :
    low r x ↔ val n x < 2^r := by
  induction n generalizing r x with
  | zero => rw [show r = 0 by omega]; exact iff_of_true hx Nat.zero_lt_one
  | succ n ih =>
    have tl : low n (fun i => x (i+1)) := fun i hi => hx _ (by omega)
    rw [val]
    cases r with
    | zero =>
      have h := ih (r:=0) (Nat.zero_le n) tl
      rw [Nat.pow_zero] at h ⊢
      constructor
      · intro z
        have tail := h.mp (fun i _ => z _ (Nat.zero_le _))
        rw [z 0 (Nat.zero_le 0)]
        simp;omega
      · intro z
        have tail := h.mpr (by omega)
        intro i _
        cases i with
        | zero => cases e : x 0 <;> simp [e] at * <;> omega
        | succ i => exact tail i (Nat.zero_le i)
    | succ r =>
      rw [Nat.pow_succ]
      have h := ih (r:=r) (by omega) tl
      constructor
      · intro z
        have tail := h.mp (fun i hi => z _ (by omega))
        cases x 0 <;> simp <;> omega
      · intro z
        have tail := h.mpr (by omega)
        intro i hi
        have := tail (i-1) (by omega)
        simpa [show i-1+1=i by omega] using this

theorem inside_decode {r p : Nat} (hp : p < r) {μ : V → Bool} (lin : linear μ)
    (pivot : μ (basis p) = true) {d : Nat} (hd : d < 2^(r-1)) (v : Bool) :
    let x := liftHit μ p (bits (r-1) d) v
    low r x ∧ μ x = true ∧ val (r-1) (drop p x) = d :=
  ⟨lift_low hp _ (bits_low _ _) _,insert_hit lin pivot _ _,
    by rw [drop_lift,val_bits hd]⟩

theorem inside_encode {r p : Nat} (hp : p < r) {μ : V → Bool} (lin : linear μ)
    (pivot : μ (basis p) = true) {x : V} (hx : low r x) (hit : μ x = true)
    (v : Bool) :
    let d := val (r-1) (drop p x)
    d < 2^(r-1) ∧ liftHit μ p (bits (r-1) d) v = x :=
  ⟨val_lt _ _,by rw [bits_val (drop_low hp hx),lift_drop lin pivot hit]⟩

theorem outside_decode {n r d : Nat} (hr : r ≤ n) (hd : d < 2^n-2^r) :
    let x := bits n (d+2^r)
    low n x ∧ ¬low r x ∧ val n x - 2^r = d := by
  have h := bits_low n (d+2^r)
  have g := val_bits (n:=n) (d:=d+2^r) (by omega)
  refine ⟨h,?_,?_⟩
  · rw [low_iff hr h,g];omega
  · rw [g];omega

theorem outside_encode {n r : Nat} (hr : r ≤ n) {x : V} (hx : low n x)
    (high : ¬low r x) :
    let d := val n x - 2^r
    d < 2^n-2^r ∧ bits n (d+2^r) = x := by
  rw [low_iff hr hx] at high
  have := val_lt n x
  refine ⟨by omega,?_⟩
  rw [Nat.sub_add_cancel (by omega),bits_val hx]


/-- The outside update replaces pivot column j by the actor c, then
    exchanges j and r. Transport of incoming coordinates is its inverse. -/
def shear (j : Nat) (c x : V) : V :=
  fun i => if i = j then x j else x i ^^ (x j && c i)

def sw (r j : Nat) (x : V) : V :=
  fun i => if i = r then x j else if i = j then x r else x i

def next (r j : Nat) (c x : V) := shear j c (sw r j x)
def transport (r j : Nat) (c x : V) := sw r j (shear j c x)

theorem shear_inv (j : Nat) (c x : V) : shear j c (shear j c x) = x := by
  funext i
  by_cases h : i = j
  · subst i;simp [shear]
  · simp [shear,h]

theorem sw_inv (r j : Nat) (x : V) : sw r j (sw r j x) = x := by
  funext i
  by_cases h : r = j
  · subst j
    by_cases e : i = r <;> simp [sw,e]
  by_cases e : i = r
  · subst i; simp [sw,Ne.symm h]
  by_cases f : i = j
  · subst i; simp [sw,Ne.symm h]
  simp [sw,e,f]

theorem forward_transport (r j : Nat) (c x : V) :
    next r j c (transport r j c x) = x := by rw [next,transport,sw_inv,shear_inv]

theorem reverse_transport (r j : Nat) (c x : V) :
    transport r j c (next r j c x) = x := by rw [next,transport,shear_inv,sw_inv]

theorem append_column {j : Nat} {c : V} (hc : c j = true) (r : Nat) :
    next r j c (basis r) = c := by
  have eq : sw r j (basis r) = basis j := by
    funext i
    by_cases h : i = r
    · subst i
      by_cases z : j = r
      · subst j; simp [sw,basis]
      · simp [sw,basis,z,Ne.symm z]
    by_cases z : i = j
    · subst i; simp [sw,basis,h]
    simp [sw,basis,h,z]
  rw [next,eq]
  funext i
  by_cases h : i = j
  · subst i;simp [shear,basis,hc]
  simp [shear,basis,h]

theorem old_columns {r j : Nat} (high : r ≤ j) (c : V) {x : V} (hx : low r x) :
    next r j c x = x := by
  have eq : sw r j x = x := by
    funext i
    by_cases h : i = r
    · subst i;simp [sw,hx _ high,hx r (Nat.le_refl _)]
    by_cases t : i = j
    · subst i;simp [sw,h,hx _ high,hx r (Nat.le_refl _)]
    simp [sw,h,t]
  rw [next,eq]
  funext i
  by_cases h : i = j
  · subst i;simp [shear]
  simp [shear,h,hx _ high]

theorem shear_linear (j : Nat) (c x y : V) :
    shear j c (add x y) = add (shear j c x) (shear j c y) := by
  funext i
  by_cases h : i = j
  · subst i;simp [shear,add]
  simp only [shear,add,h,ite_false]
  cases c i with
  | false => simp
  | true => simp only [Bool.and_true];exact exchange _ _ _ _

theorem next_linear (r j : Nat) (c x y : V) :
    next r j c (add x y) = add (next r j c x) (next r j c y) := by
  have hs : sw r j (add x y) = add (sw r j x) (sw r j y) := by
    funext i
    simp only [sw,add]
    split
    · rfl
    · split <;> rfl
  rw [next,hs,shear_linear]
  rfl

end Frame
end Joint09

namespace Joint09.Frame

/-- The declared exterior is exactly six coordinates wide. At rank zero
    there is no pivot. At positive rank p is any one hit coordinate. -/
structure Chart where
  r : Nat
  μ : V → Bool
  p : Nat
  bound : r ≤ 6
  lin : linear μ
  pivot : 0 < r → p < r ∧ μ (basis p) = true

namespace Chart
variable (C : Chart)

def edge (x : V) : Edge :=
  if val 6 x < 2^C.r then ⟨false,val (C.r-1) (drop C.p x)⟩
  else ⟨true,val 6 x - 2^C.r⟩

def letter (e : Edge) (v : Bool) : V :=
  if e.outer then bits 6 (e.digit+2^C.r)
  else liftHit C.μ C.p (bits (C.r-1) e.digit) v

theorem half {r : Nat} (hr : 0 < r) : Six.M.inside r = 2^(r-1) := by
  change 2^r/2 = _
  cases r with
  | zero => omega
  | succ r =>
    rw [Nat.pow_succ,Nat.mul_div_cancel _ (by decide)]
    rfl

theorem interior_pos {x : V} (h : low C.r x) (hit : C.μ x = true) : 0 < C.r := by
  by_cases z : C.r = 0
  · have zz : add x x = x := by
      funext i
      simp [add,h i (by omega)]
    have eq := C.lin x x
    rw [zz,hit] at eq
    contradiction
  omega

theorem actor_roundtrip {x : V} (hx : low 6 x) (live : reachable C.μ C.r x) (v : Bool) :
    Six.M.allowed C.r (C.edge x) ∧ C.letter (C.edge x) v = x := by
  by_cases inner : val 6 x < 2^C.r
  · have lo := (low_iff C.bound hx).mpr inner
    have hit := (inside C.lin lo).mp live
    have pos := C.interior_pos lo hit
    obtain ⟨hp,hp'⟩ := C.pivot pos
    rw [edge,ite_eq_left inner]
    simp only [Fan.allowed,letter,Bool.false_eq_true,ite_false,half pos]
    exact inside_encode hp C.lin hp' lo hit v
  · have high := fun h => inner ((low_iff C.bound hx).mp h)
    rw [edge,ite_eq_right inner]
    exact outside_encode C.bound hx high

theorem high_witness {n r : Nat} {x : V} (h : low n x) (u : ¬low r x) :
    ∃ j, r ≤ j ∧ x j = true := by
  induction n with
  | zero => exact False.elim (u (fun i _ => h i (Nat.zero_le _)))
  | succ n ih =>
    by_cases le : r ≤ n
    · cases e : x n with
      | true => exact ⟨n,le,e⟩
      | false =>
        apply ih
        intro i hi
        by_cases z : i = n
        · exact z.symm ▸ e
        exact h i (by omega)
    · exact False.elim (u (fun i hi => h i (by omega)))

theorem edge_roundtrip {e : Edge} (he : Six.M.allowed C.r e) (v : Bool) :
    let x := C.letter e v
    low 6 x ∧ reachable C.μ C.r x ∧ C.edge x = e := by
  obtain ⟨b,d⟩ := e
  cases b with
  | false =>
    change d < Six.M.inside C.r at he
    have pos : 0 < C.r := by
      by_cases h : C.r = 0
      · rw [h] at he
        exact False.elim (Nat.not_lt_zero d he)
      omega
    rw [half pos] at he
    obtain ⟨hp,hp'⟩ := C.pivot pos
    obtain ⟨lo,hit,eq⟩ := inside_decode hp C.lin hp' he v
    have small : low 6 (C.letter ⟨false,d⟩ v) :=
      fun i hi => lo i (Nat.le_trans C.bound hi)
    have k := (low_iff C.bound small).mp lo
    refine ⟨small,(inside C.lin lo).mpr hit,?_⟩
    rw [edge,ite_eq_left k]
    exact congrArg (Edge.mk false) eq
  | true =>
    change d < 2^6-2^C.r at he
    obtain ⟨lo,high,eq⟩ := outside_decode C.bound he
    have k : ¬ val 6 (C.letter ⟨true,d⟩ v) < 2^C.r :=
      fun h => high ((low_iff C.bound lo).mpr h)
    obtain ⟨j,highBit,on⟩ := high_witness lo high
    refine ⟨lo,outside C.lin highBit on,?_⟩
    rw [edge,ite_eq_right k]
    exact congrArg (Edge.mk true) eq

end Chart
end Joint09.Frame

namespace Joint09.Six

/-- Six MSB-first compare/subtract stages suffice on any valid nonzero
    residual. The full-rank outside case is unreachable. -/
def divide (h r x : Nat) : Edge × Nat :=
  if x < M.span h r then
    let t := Division.run (M.count h r) 6 x
    (⟨false,t.1⟩,t.2)
  else
    let t := Division.run (M.count h (r+1)) 6 (x - M.span h r)
    (⟨true,t.1⟩,t.2)

theorem divide_ok {h r x : Nat} (hr : r ≤ 6) (ok : x+1 < M.count (h+1) r) :
    divide h r x = M.split h r x := by
  have fan : M.inside r ≤ 2^6 ∧ M.outside r ≤ 2^6 := by
    have : r=0 ∨ r=1 ∨ r=2 ∨ r=3 ∨ r=4 ∨ r=5 ∨ r=6 := by omega
    rcases this with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> decide
  rw [divide, Fan.split]
  by_cases lt : x < M.span h r
  · have bound := Nat.lt_of_lt_of_le lt (Nat.mul_le_mul_right (M.count h r) fan.1)
    rw [ite_eq_left lt,ite_eq_left lt,Division.quotient bound]
  · rw [Fan.count] at ok
    have small : x - M.span h r < M.outside r * M.count h (r+1) := by
      unfold Fan.span at lt ⊢
      omega
    have bound := Nat.lt_of_lt_of_le small (Nat.mul_le_mul_right (M.count h (r+1)) fan.2)
    rw [ite_eq_right lt,ite_eq_right lt,Division.quotient bound]

end Joint09.Six

#print axioms Joint09.carve
#print axioms Joint09.recombine
#print axioms Joint09.Fan.new_layer
#print axioms Joint09.Fan.positive
#print axioms Joint09.Fan.forward
#print axioms Joint09.Fan.backward
#print axioms Joint09.Fan.encode_ok
#print axioms Joint09.Fan.decode_ok
#print axioms Joint09.Fan.padding
#print axioms Joint09.Fan.snoc_ok
#print axioms Joint09.Fan.positive_edge
#print axioms Joint09.Fan.append_exact
#print axioms Joint09.Fan.push_ok
#print axioms Joint09.Fan.pop_ok
#print axioms Joint09.Fan.push_pop
#print axioms Joint09.Fan.end_case
#print axioms Joint09.Fan.pop_push
#print axioms Joint09.Fan.pop_empty
#print axioms Joint09.Fan.no_updates
#print axioms Joint09.Fan.minimum
#print axioms Joint09.Division.law
#print axioms Joint09.Division.quotient
#print axioms Joint09.Division.selected
#print axioms Joint09.Fan.cache_get
#print axioms Joint09.Fan.table_ok
#print axioms Joint09.Fan.grows_height
#print axioms Joint09.Fan.decreases_rank
#print axioms Joint09.Fan.root_bound
#print axioms Joint09.Six.last
#print axioms Joint09.Six.decreasing
#print axioms Joint09.Six.exact_totals
#print axioms Joint09.Six.sharp
#print axioms Joint09.Six.fits_register
#print axioms Joint09.Six.fits_trial
#print axioms Joint09.Frame.inside
#print axioms Joint09.Frame.exchange
#print axioms Joint09.Frame.outside
#print axioms Joint09.Frame.nonzero_after
#print axioms Joint09.Frame.drop_low
#print axioms Joint09.Frame.lift_low
#print axioms Joint09.Frame.insert_hit
#print axioms Joint09.Frame.lift_other
#print axioms Joint09.Frame.drop_lift
#print axioms Joint09.Frame.equal_hit
#print axioms Joint09.Frame.lift_drop
#print axioms Joint09.Frame.val_lt
#print axioms Joint09.Frame.bits_low
#print axioms Joint09.Frame.val_bits
#print axioms Joint09.Frame.bits_val
#print axioms Joint09.Frame.low_iff
#print axioms Joint09.Frame.inside_decode
#print axioms Joint09.Frame.inside_encode
#print axioms Joint09.Frame.outside_decode
#print axioms Joint09.Frame.outside_encode
#print axioms Joint09.Frame.shear_inv
#print axioms Joint09.Frame.sw_inv
#print axioms Joint09.Frame.forward_transport
#print axioms Joint09.Frame.reverse_transport
#print axioms Joint09.Frame.append_column
#print axioms Joint09.Frame.old_columns
#print axioms Joint09.Frame.shear_linear
#print axioms Joint09.Frame.next_linear
#print axioms Joint09.Frame.Chart.half
#print axioms Joint09.Frame.Chart.interior_pos
#print axioms Joint09.Frame.Chart.actor_roundtrip
#print axioms Joint09.Frame.Chart.high_witness
#print axioms Joint09.Frame.Chart.edge_roundtrip
#print axioms Joint09.Six.divide_ok
