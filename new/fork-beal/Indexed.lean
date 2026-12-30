import Blocks
/- Independent arbitrary-indexed version. No pre-sorting of rows or columns. -/
namespace ForkBeal.Indexed
set_option autoImplicit false
set_option maxHeartbeats 2200000
variable {J : Type}

structure Block where
  T : Type
  P : Pool T
  raw : Bank T
  lin : ∀ q, raw q → Linear P q
  ans : Wire T
  m : Nat
  size : P.size = 2^m

def Odd (b : Block) := 2 ≤ b.m → ∃ u : Int, votes b.P b.ans = 2*u+1

theorem privateBias {b : Block} (a : Odd b) (nontriv : 2 ≤ b.m) :
    Exact b.P b.ans (b.m-1) := by
  have e : b.m = (b.m-2+1+1) := by omega
  have s := b.size
  rw [e] at s
  rw [show b.m - 1 = b.m-2+1 by omega]
  exact oddBias _ s (a nontriv)

def conj : Nat → Block
  | 0 => ⟨Unit,.unit,fun _ => False,fun _ h => h.elim,fun _ => true,0,rfl⟩
  | d+1 => ⟨(bits d).T,(bits d).P,(bits d).raw,(bits d).lin,(bits d).all,d+1,(bits d).size⟩

theorem dim (d : Nat) : (conj d).m = d := by cases d <;> rfl
theorem conjOdd (d : Nat) : Odd (conj d) := by
  intro _
  cases d with
  | zero => exact ⟨0,rfl⟩
  | succ n => exact ⟨0,(bits n).weight⟩

theorem conjMake (d : Nat) : Build (conj d).raw ((conj d).m-1) (WireBank (conj d).ans) := by
  cases d with
  | zero =>
    apply Build.free
    rintro q rfl
    exact .bit true
  | succ n => exact (bits n).gen

variable (B : J → Block)
abbrev Input := (j : J) → (B j).T
def Raw : Bank (Input B) := fun w =>
  ∃ j q, (B j).raw q ∧ w = fun x => q (x j)
abbrev Row (J : Type) := J → Bool
def used (rs : List (Row J)) (j : J) := rs.any (fun r => r j)
def fresh (h c : Row J) : Row J := fun j => c j && !h j
def value (L : List J) (c : Row J) (x : Input B) :=
  L.foldr (fun j b => (c j && (B j).ans (x j)) ^^ b) false
def outputs (L : List J) (rs : List (Row J)) (r : {c // c ∈ rs}) := value B L r.val
def bill (L : List J) (h : Row J) :=
  L.foldr (fun j s => (if h j then (B j).m-1 else 0) + s) 0

theorem decompose (L : List J) (rs : List (Row J)) (c : Row J) :
    bill B L (used (c::rs)) = bill B L (used rs) + bill B L (fresh (used rs) c) := by
  induction L with
  | nil => rfl
  | cons j L ih =>
    change (if used (c::rs) j then _ else _) + bill B L (used (c::rs)) = _
    rw [ih]
    simp only [bill,List.foldr_cons,fresh,used,List.any_cons]
    by_cases a : c j = true <;> by_cases b : rs.any (fun r => r j) = true <;> simp [a,b] <;> omega

theorem value_eq (L : List J) (c : Row J) {x y : Input B}
    (e : ∀ j ∈ L, c j = true → x j = y j) : value B L c x = value B L c y := by
  induction L with
  | nil => rfl
  | cons j L ih =>
    change ((c j && (B j).ans (x j)) ^^ value B L c x) =
      ((c j && (B j).ans (y j)) ^^ value B L c y)
    rw [ih (fun i hi => e _ (List.mem_cons_of_mem _ hi))]
    cases q : c j with
    | false => rfl
    | true => rw [e j List.mem_cons_self q]

-- A private variation of the full raw input suppresses all changes
-- on columns used by the protected rows.
structure Variation (L : List J) (h c : Row J) where
  Z : Type
  P : Pool Z
  map : Input B → Z → Input B
  fix : ∀ x z j, h j = true ∨ j ∉ L → map x z j = x j
  available : ∀ j q, (B j).raw q → Mix (Raw B) P (fun t => q (map t.1 t.2 j))
  mean : ∀ x, Exact P (fun z => value B L c (map x z)) (bill B L (fresh h c))

variable {B} {L : List J} {h c : Row J}

def unchanged (j : J) (base : j ∉ L) (skip : h j = true ∨ c j = false ∨ (B j).m ≤ 1)
    (t : Variation B L h c) : Variation B (j::L) h c where
  Z := t.Z
  P := t.P
  map := t.map
  fix x z i hi := t.fix x z i (by rcases hi with e|e;exact .inl e;exact .inr (fun k => e (List.mem_cons_of_mem _ k)))
  available := t.available
  mean x := by
    have zero : bill B (j::L) (fresh h c) = bill B L (fresh h c) := by
      simp only [bill,List.foldr_cons,fresh]
      rcases skip with e|e|e
      · simp [e]
      · simp [e]
      · rw [show (B j).m - 1 = 0 by omega]; simp
    rw [zero]
    have e (z) : value B (j::L) c (t.map x z) =
        ((c j && (B j).ans (x j)) ^^ value B L c (t.map x z)) := by
      simp only [value,List.foldr_cons,t.fix x z j (.inr base)]
    rw [funext e]
    exact exact_flip (t.mean x) _


section
variable [DecidableEq J]

def put (x : Input B) (j : J) (z : (B j).T) : Input B :=
  fun i => if eq : j = i then eq ▸ z else x i

theorem put_eq (x : Input B) (j : J) (z : (B j).T) : put x j z j = z := by simp [put]

theorem put_ne (x : Input B) {j i : J} (z : (B j).T) (ne : j ≠ i) :
    put x j z i = x i := by simp [put,ne]

def vary (j : J) (base : j ∉ L) (active : h j = false) (here : c j = true)
    (size : 2 ≤ (B j).m) (odd : Odd (B j)) (t : Variation B L h c) :
    Variation B (j::L) h c where
  Z := (B j).T × t.Z
  P := (B j).P.pair t.P
  map x z := put (t.map x z.2) j z.1
  fix x z i hi := by
    have ne : j ≠ i := by
      rintro rfl
      simp [active] at hi
    rw [put_ne _ _ ne]
    apply t.fix
    rcases hi with a|a
    · exact .inl a
    · exact .inr (fun b => a (List.mem_cons_of_mem _ b))
  available i q a := by
    by_cases ne : j = i
    · subst i
      simp only [put_eq]
      refine ⟨_,fun z => q z.1,.bit false,?_,fun _ _ => (Bool.false_xor _).symm⟩
      exact fun u v => (B j).lin q a u.1 v.1
    simp only [put_ne _ _ ne]
    obtain ⟨f,g,fx,gz,e⟩ := t.available _ _ a
    exact ⟨f,fun z => g z.2,fx,fun u v => gz u.2 v.2,fun x z => e x z.2⟩
  mean x := by
    have e (z : (B j).T × t.Z) : value B (j::L) c (put (t.map x z.2) j z.1) =
        ((B j).ans z.1 ^^ value B L c (t.map x z.2)) := by
      change ((c j && (B j).ans (put _ j z.1 j)) ^^ value B L c _) = _
      rw [here,Bool.true_and,put_eq]
      congr 1
      apply value_eq
      exact fun i m _ => put_ne _ _ (fun eq => base (eq.symm ▸ m))
    rw [funext e]
    have cost : bill B (j::L) (fresh h c) = (B j).m - 1 + bill B L (fresh h c) := by
      simp [bill,fresh,active,here]
    rw [cost]
    exact exact_pair (privateBias odd size) (t.mean x)

def select (B : J → Block) (odd : ∀ j, Odd (B j)) (h c : Row J) :
    (L : List J) → L.Nodup → Variation B L h c
  | [], _ =>
    { Z := Unit, P := Pool.unit, map := fun x _ => x, fix := fun _ _ _ _ => rfl
      available := fun j q a => Mix.lift (P:=Pool.unit) (A:=Raw B) (a:=fun x => q (x j)) (.raw ⟨j,q,a,rfl⟩)
      mean := fun _ => ⟨0,rfl⟩ }
  | j::L, nd =>
    let tail := select B odd h c L (List.nodup_cons.mp nd).2
    let ne := (List.nodup_cons.mp nd).1
    if a : h j = true then unchanged j ne (.inl a) tail
    else if b : c j = false then unchanged j ne (.inr (.inl b)) tail
    else if d : (B j).m ≤ 1 then unchanged j ne (.inr (.inr d)) tail
    else vary j ne (by simp [a]) (by simp [b]) (by omega) (odd j) tail
end


def prepend (rs : List (Row J)) (c : Row J) :
    Option {r // r ∈ rs} → {r // r ∈ c::rs}
  | none => ⟨c,List.mem_cons_self⟩
  | some r => ⟨r.val,List.mem_cons_of_mem _ r.property⟩

theorem oddLower [DecidableEq J] (odd : ∀ j, Odd (B j)) (nd : L.Nodup)
    (rs : List (Row J)) : Lower (Raw B) (outputs B L rs) (bill B L (used rs)) := by
  induction rs with
  | nil =>
    have zero : bill B L (used []) = 0 := by
      clear nd
      induction L with
      | nil => rfl
      | cons j L ih =>
        change (if used [] j then _ else _) + bill B L (used []) = 0
        rw [ih]
        rfl
    rw [zero]
    exact fun _ _ => Nat.zero_le _
  | cons r rs ih =>
    intro n p
    let t := select B odd (used rs) r L nd
    let G : Wire (Input B × t.Z) := fun a => value B L r (t.map a.1 a.2)
    let π : Input B × t.Z → Input B := fun a => t.map a.1 a.2
    have eq : pack (outputs B L rs) G =
        fun i a => outputs B L (r::rs) (prepend rs r i) (π a) := by
      funext i ⟨x,z⟩
      cases i with
      | none => rfl
      | some i =>
        change value B L i.val x = value B L i.val (t.map x z)
        apply value_eq
        intro j _ hj
        apply Eq.symm
        apply t.fix
        exact .inl (List.any_eq_true.mpr ⟨i.val,i.property,hj⟩)
    have q : Can (Mix (Raw B) t.P) n (pack (outputs B L rs) G) := by
      rw [eq]
      apply Can.sub p π (prepend rs r)
      rintro _ ⟨j,u,a,rfl⟩
      exact .raw (t.available _ _ a)
    let x : Input B := fun j => (B j).P.point
    obtain ⟨u,mean⟩ := t.mean x
    rw [decompose]
    exact protectedCost x ih mean q

def Shown (B : J → Block) (L : List J) (h : Row J) : Bank (Input B) := fun q =>
  ∃ j ∈ L, h j = true ∧ q = (fun x => (B j).ans (x j))

theorem build (make : ∀ j, Build (B j).raw ((B j).m-1) (WireBank (B j).ans))
    (L : List J) (h : Row J) : Build (Raw B) (bill B L h) (Shown B L h) := by
  induction L with
  | nil =>
    apply Build.free
    rintro _ ⟨j,e,_⟩
    cases e
  | cons j L ih =>
    intro Y I T π k O init cont
    change Can T (((if h j then _ else _) + bill B L h) + k) O
    rw [Nat.add_assoc]
    cases a : h j with
    | false =>
      rw [ite_eq_right (by decide),Nat.zero_add]
      apply ih _ _ T π k O init
      intro D td ds
      apply cont D td
      rintro w ⟨i,m,hi,b⟩
      rcases List.mem_cons.mp m with e|e
      · exact False.elim (by rw [e,a] at hi; contradiction)
      · exact ds w ⟨i,e,hi,b⟩
    | true =>
      simp only [ite_true]
      apply make j _ _ T (fun y => π y j) _ O
      · exact fun w hw => init _ ⟨j,w,hw,rfl⟩
      intro D td havej
      apply ih _ _ D π k O (fun w hw => td.more (init w hw))
      intro E de es
      apply cont E (td.trans de)
      rintro w ⟨i,m,hi,b⟩
      rcases List.mem_cons.mp m with e|e
      · subst i; subst w
        exact de.more (havej _ rfl)
      · exact es w ⟨i,e,hi,b⟩

theorem readRow (r : Row J) (L : List J) (use : ∀ j, r j = true → h j = true) :
    Free (Shown B L h) (value B L r) := by
  induction L with
  | nil => exact .bit false
  | cons j L ih =>
    have right : Free (Shown B (j::L) h) (value B L r) := by
      apply ih.sub id
      rintro w ⟨i,m,a,b⟩
      exact .raw ⟨i,List.mem_cons_of_mem j m,a,b⟩
    change Free _ (fun x => (r j && (B j).ans (x j)) ^^ value B L r x)
    cases a : r j
    · simp only [Bool.false_and,Bool.false_xor]; exact right
    · simp only [Bool.true_and]
      exact Free.other (.raw ⟨j,List.mem_cons_self,use _ a,rfl⟩) right

def Solves (m : J → Nat) (L : List J) (rs : List (Row J)) (n : Nat) :=
  Can (Raw (fun j => conj (m j))) n (outputs (fun j => conj (m j)) L rs)

theorem optimal [DecidableEq J] (m : J → Nat) (L : List J) (nd : L.Nodup)
    (rs : List (Row J)) :
    Least (Solves m L rs) (L.foldr (fun j s => (if used rs j then m j-1 else 0) + s) 0) := by
  let D := fun j => conj (m j)
  have cost : bill D L (used rs) =
      L.foldr (fun j s => (if used rs j then m j-1 else 0) + s) 0 := by
    simp only [bill,D,dim]
  rw [←cost]
  refine ⟨?_,oddLower (B:=D) (fun j => conjOdd (m j)) nd rs⟩
  apply (build (B:=D) (fun j => conjMake (m j)) L (used rs)).finish
  exact fun r => readRow _ _ (fun j h => List.any_eq_true.mpr ⟨r.val,r.property,h⟩)

#print axioms privateBias
#print axioms conjMake
#print axioms decompose
#print axioms vary
#print axioms select
#print axioms oddLower
#print axioms build
#print axioms readRow
#print axioms optimal
end ForkBeal.Indexed


namespace ForkBeal.Indexed
set_option autoImplicit false
variable {J : Type} {w : Nat}

/-- Keep duplicate row indices distinct in the requested output. -/
theorem duplicate_iff (B : J → Block) (L : List J) (rows : Fin w → Row J) (n : Nat) :
    Can (Raw B) n (fun i => value B L (rows i)) ↔
    Can (Raw B) n (outputs B L (List.ofFn rows)) := by
  constructor
  · intro p
    let idx := {r // r ∈ List.ofFn rows}
    let rep : idx → Fin w := fun r => (List.mem_ofFn.mp r.property).choose
    have eq : outputs B L (List.ofFn rows) = fun r => value B L (rows (rep r)) := by
      funext r
      have hr : rows (rep r) = r.val := (List.mem_ofFn.mp r.property).choose_spec
      rw [hr]
      rfl
    rw [eq]
    exact p.sub id rep (self _)
  · intro p
    exact p.sub id (fun i => ⟨rows i,List.mem_ofFn.mpr ⟨i,rfl⟩⟩) (self _)

def Computes (m : J → Nat) (L : List J) (rows : Fin w → Row J) (n : Nat) :=
  Can (Raw (fun j => conj (m j))) n (fun i => value (fun j => conj (m j)) L (rows i))

def cost (m : J → Nat) (L : List J) (rows : Fin w → Row J) :=
  L.foldr (fun j s => (if used (List.ofFn rows) j then m j-1 else 0) + s) 0

theorem cost_iff (rows : Fin w → Row J) (j : J) :
    used (List.ofFn rows) j = true ↔ ∃ i, rows i j = true := by
  simp only [used,List.any_eq_true,List.mem_ofFn]
  constructor
  · rintro ⟨_,⟨i,rfl⟩,e⟩
    exact ⟨i,e⟩
  · rintro ⟨i,e⟩
    exact ⟨rows i,⟨i,rfl⟩,e⟩

theorem displayed [DecidableEq J] (m : J → Nat) (L : List J) (nd : L.Nodup)
    (rows : Fin w → Row J) :
    Least (Computes m L rows) (cost m L rows) := by
  obtain ⟨attain,lower⟩ := optimal m L nd (List.ofFn rows)
  exact ⟨(duplicate_iff _ _ rows _).mpr attain,
    fun n p => lower n ((duplicate_iff _ _ rows _).mp p)⟩

def widths (i : Fin 5) : Nat := #[0,1,2,4,7][i.val]!
def exampleRows (i : Fin 4) (j : Fin 5) : Bool :=
  match i.val with
  | 0 => false
  | 1 => j.val == 2 || j.val == 3
  | _ => j.val < 3

theorem exampleCost :
    Least (Computes widths (List.finRange 5) exampleRows) 4 := by
  have e : cost widths (List.finRange 5) exampleRows = 4 := by decide +kernel
  have t := displayed widths _ (List.nodup_finRange _) exampleRows
  rwa [e] at t

#print axioms duplicate_iff
#print axioms cost_iff
#print axioms displayed
#print axioms exampleCost
end ForkBeal.Indexed
