import Obelisk
import Address

namespace Unresolved
open Futures Weights Refinement RecursiveReader
set_option autoImplicit false
local notation "A" => false
local notation "B" => true
local notation "E" => RecursiveReader.code
local notation "C" => scan none
variable {T : Type} {f : Word → T}

def Paired (x : Word) := rest none x = none
def Rule (g : Word → T) := ∀ x, Paired x → g x = g (C x)
def Mirror (g : Word → T) := ∀ x : Word, g x.reverse = g x
def Live (g : Word → T) := ∃ x, g x ≠ g []
def Same (g : Word → T) (x y : Word) := ∀ v : Word, g (x++v) = g (y++v)
def Blind (g : Word → T) (p q : Word) :=
  ∀ l r z : Word, g (p ++ (l ++ (E z ++ (r ++ q)))) = g (p ++ (l ++ (r ++ q)))

theorem paired (x : Word) : Paired x ↔ x.length % 2 = 0 := by
  match x with
  | [] => exact iff_of_true rfl rfl
  | [_] => exact iff_of_false (by intro h; cases h) (by simp)
  | _::_::xs =>
    change Paired xs ↔ (xs.length+1+1)%2 = 0
    rw [paired xs]
    omega

theorem reversePair {x : Word} (h : Paired x) : Paired x.reverse := by
  simpa only [paired,List.length_reverse] using h

theorem shrink (p : Word) :
    ∃ u v : Word, Paired (p++u) ∧ Paired (v++p) ∧
      2*(C (p++u)).length ≤ p.length ∧ 2*(C (v++p)).length ≤ p.length+1 ∧
      (p ≠ [] → (C (v++p)).length < p.length) := by
  match p with
  | [] => exact ⟨[],[],rfl,rfl,by decide,by decide,fun h => False.elim (h rfl)⟩
  | [a] => exact ⟨[a],[a],rfl,rfl,by simp [scan],by simp [scan],by simp [scan]⟩
  | a::b::xs =>
    obtain ⟨u,_,e,_,s,_⟩ := shrink xs
    let v : Word := if xs.length % 2 = 0 then [] else [A]
    have n : v.length ≤ 1 := by unfold v; split <;> decide
    have t := RecursiveStorage.contract (v ++ (a::b::xs))
    rw [List.length_append] at t
    refine ⟨u,v,e,?_,?_,by omega,?_⟩
    · rw [paired,List.length_append]
      unfold v
      split <;> simp only [List.length_cons,List.length_nil] <;> omega
    · change 2 * (if a = b then C (xs++u) else a::C (xs++u)).length ≤ xs.length+1+1
      split
      · omega
      · rw [List.length_cons]; omega
    · simp only [List.length_cons] at t ⊢
      omega

theorem frame (h : Rule f) {x y : Word} (hx : Paired x) (hy : Paired y) (z : Word) :
    f (x ++ (E z ++ y)) = f (C x ++ (z ++ C y)) := by
  unfold Paired at hx hy
  rw [h _ (by unfold Paired; rw [Address.restJoin,hx,(decode _ _).2,hy]),
      joinScan,hx,(decode _ _).1]

theorem collapse (h : Rule f) (p q : Word) (d : Blind f p q) : ∀ z, f z = f [] := by
  by_cases zero : p = [] ∧ q = []
  · obtain ⟨rfl,rfl⟩ := zero
    intro z
    have m := frame h (x:=[]) (y:=[]) rfl rfl z
    simp only [List.nil_append,List.append_nil,scan] at m
    exact m.symm.trans (by simpa only [List.nil_append,List.append_nil] using d [] [] z)
  obtain ⟨u,_,e,_,s,_⟩ := shrink p
  obtain ⟨_,v,_,i,_,t,k⟩ := shrink q
  apply collapse h (C (p++u)) (C (v++q))
  intro l r z
  rw [← List.append_assoc (E z) r (C (v++q)),← List.append_assoc l (E z ++ r) (C (v++q))]
  rw [← frame h e i,← List.append_assoc l r (C (v++q)),← frame h e i]
  simpa only [FiniteLaw.codeJoin,List.append_assoc] using d (u++E l) (E r++v) (E z)
termination_by p.length + q.length
decreasing_by
  by_cases eq : q = []
  · subst q
    simp only [List.length_nil] at t
    have np : p.length ≠ 0 := fun ep => zero ⟨List.eq_nil_of_length_eq_zero ep,rfl⟩
    omega
  · specialize k eq
    omega

theorem shifted (u v : Word) (a : Bool) (e : ¬Paired u) :
    C (u ++ a::(!a)::(!a)::a::v) = C (u ++ a::a::v) := by
  rw [joinScan,joinScan none u (a::a::v)]
  unfold Paired at e
  cases eq : rest none u with
  | none => contradiction
  | some b => simp [scan]

theorem bothEnds (m : Mirror f) {x y : Word} (s : Same f x y) (v : Word) :
    f (x ++ (v ++ x.reverse)) = f (y ++ (v ++ y.reverse)) := by
  rw [s,← m (y ++ (v ++ x.reverse)),← m (y ++ (v ++ y.reverse))]
  simp only [List.reverse_append,List.reverse_reverse,List.append_assoc]
  exact s _

theorem phase (h : Rule f) (m : Mirror f) (n : Live f) {x y : Word}
    (s : Same f x y) (e : Paired x) : Paired y := by
  by_contra bad
  have ins (l r : Word) (a : Bool) :
      f (C x ++ (l ++ (a::(!a)::(r ++ C x.reverse)))) =
      f (C x ++ (l ++ (r ++ C x.reverse))) := by
    let u := y ++ E l
    let v := E r ++ y.reverse
    have odd : ¬Paired u := by
      unfold u
      rw [paired,List.length_append]
      have el := (paired (E l)).mp (by simpa only [Paired,List.append_nil,rest] using (decode l []).2)
      rw [paired] at bad
      omega
    have ev (w : Word) (ew : Paired w) : Paired (y ++ (w ++ y.reverse)) := by
      rw [paired,List.length_append,List.length_append,List.length_reverse]
      rw [paired] at ew
      omega
    have ce (z : Word) : Paired (E z) := by
      simpa only [Paired,List.append_nil,rest] using (decode z []).2
    have k := frame h e (reversePair e) (l ++ (a::(!a)::r))
    rw [bothEnds m s, h _ (ev _ (ce _))] at k
    have aux : f (x ++ ((E l ++ (a::a::E r)) ++ x.reverse)) =
        f (C x ++ (l ++ (r ++ C x.reverse))) := by
      have ex := e
      unfold Paired at ex
      simp only [List.append_assoc,List.cons_append]
      rw [h _ (by
        unfold Paired
        rw [Address.restJoin,ex,(decode _ _).2]
        exact ((decode r x.reverse).2).trans (reversePair e)),
        joinScan,ex,(decode _ _).1]
      simp only [scan,ite_true,(decode _ _).1]
    have pair : Paired (E l ++ (a::a::E r)) := by
      unfold Paired
      rw [(decode _ _).2]
      exact ce r
    rw [bothEnds m s,h _ (ev _ pair)] at aux
    have sh := shifted u v a odd
    simp only [u,v,List.append_assoc] at sh
    simp only [FiniteLaw.codeJoin,RecursiveReader.code,Bool.not_not,List.append_assoc,List.cons_append] at k aux
    exact k.symm.trans ((congrArg f sh).trans aux)
  have d : Blind f (C x) (C x.reverse) := by
    intro l r z
    induction z with
    | nil => rfl
    | cons a z ih =>
      have t := ins l (E z ++ r) a
      simp only [List.append_assoc] at t
      exact t.trans ih
  obtain ⟨z,nz⟩ := n
  exact nz (collapse h _ _ d z)

theorem child (h : Rule f) {x y : Word} (s : Same f x y) (e : Paired x) (i : Paired y) :
    Same f (C x) (C y) := by
  intro z
  have l := frame h e (y:=[]) rfl z
  have r := frame h i (y:=[]) rfl z
  simp only [scan,List.append_nil] at l r
  exact l.symm.trans ((s _).trans r)

theorem countParity (x : Word) (e : Paired x) : (C x).length % 2 = x.count B % 2 := by
  match x with
  | [] => rfl
  | [_] => cases e
  | a::b::xs =>
    have k := countParity xs e
    cases a <;> cases b <;> simp [scan] <;> omega

theorem twoBits (h : Rule f) (m : Mirror f) (n : Live f) {x y : Word} (s : Same f x y) :
    x.length % 2 = y.length % 2 ∧ x.count B % 2 = y.count B % 2 := by
  have parity {p q : Word} (k : Same f p q) : p.length % 2 = q.length % 2 := by
    have z := show Paired p ↔ Paired q from
      ⟨phase h m n k, phase h m n (fun v => (k v).symm)⟩
    rw [paired,paired] at z
    omega
  have base := parity s
  refine ⟨base,?_⟩
  by_cases e : Paired x
  · have i := phase h m n s e
    rw [← countParity x e,← countParity y i]
    exact parity (child h s e i)
  · have t : Same f (x++[A]) (y++[A]) := fun v => by simp only [List.append_assoc]; exact s _
    have p : Paired (x++[A]) := by
      rw [paired] at e
      simp only [paired,List.length_append,List.length_cons,List.length_nil]
      omega
    have q := phase h m n t p
    have k := parity (child h t p q)
    rw [countParity _ p,countParity _ q] at k
    simpa using k

theorem oneEdit (h : Rule f) (m : Mirror f) (n : Live f) (u v : Word) (a : Bool) :
    (¬ Same f (u ++ a::v) (u++v)) ∧ (¬ Same f (u ++ a::v) (u ++ (!a)::v)) := by
  constructor
  · intro s
    have k := (twoBits h m n s).1
    simp only [List.length_append,List.length_cons] at k
    omega
  · intro s
    have k := (twoBits h m n s).2
    cases a <;> simp at k <;> omega

theorem pass (h : Rule f) {x y : Word} (s : Same f x y) {a b : Bool}
    (u : rest none x = some a) (v : rest none y = some b) :
    Same f (C x) (C y ++ (if b = a then [] else [b])) := by
  have t : Same f (x++[a]) (y++[a]) := fun z => by simp only [List.append_assoc]; exact s _
  have k := child h t (by unfold Paired; rw [Address.restJoin,u]; rfl)
    (by unfold Paired; rw [Address.restJoin,v]; rfl)
  simpa only [joinScan,u,v,scan,ite_true,List.append_nil] using k

theorem descend (h : Rule f) (m : Mirror f) (n : Live f) {x y : Word} (s : Same f x y) :
    rest none x = rest none y ∧ Same f (C x) (C y) := by
  cases u : rest none x with
  | none =>
    have e := phase h m n s u
    exact ⟨Eq.symm e,child h s u e⟩
  | some a =>
    cases v : rest none y with
    | none =>
      have e := phase h m n (x:=y) (y:=x) (fun z => (s z).symm) v
      exact False.elim (by unfold Paired at e; rw [e] at u; contradiction)
    | some b =>
      have k := pass h s u v
      by_cases eq : b = a
      · subst b
        exact ⟨rfl,by simpa using k⟩
      have j := pass h (x:=y) (y:=x) (fun z => (s z).symm) v u
      simp only [ite_eq_right eq,ite_eq_right (Ne.symm eq)] at k j
      have loop : Same f (C x) (C x ++ [a,b]) := by
        intro z
        exact (k z).trans (by simpa only [List.append_assoc,List.cons_append,List.nil_append] using j (b::z))
      have r := (twoBits h m n loop).2
      cases a <;> cases b <;> simp_all <;> omega

theorem forced (h : Rule f) (m : Mirror f) (n : Live f) {x y : Word} (s : Same f x y)
    (d : ℕ) : live d x = live d y := by
  induction d generalizing x y with
  | zero => rfl
  | succ d ih =>
    obtain ⟨e,i⟩ := descend h m n s
    rw [live,live,e,ih i]

theorem reflected (x : Word) (e : Paired x) :
    C x.reverse = (C x).reverse.map Bool.not ∧ C (x.map Bool.not) = (C x).map Bool.not := by
  match x with
  | [] => exact ⟨rfl,rfl⟩
  | [_] => cases e
  | a::b::xs =>
    have t : Paired xs := e
    obtain ⟨r,u⟩ := reflected xs t
    have p : rest none xs.reverse = none := reversePair t
    rw [List.reverse_cons,List.reverse_cons,List.append_assoc,joinScan,p,r]
    cases a <;> cases b <;> simp [scan,u]

theorem symmetries (x : Word) : Address.closed x.reverse = Address.closed x ∧
    Address.closed (x.map Bool.not) = Address.closed x := by
  by_cases z : x = []
  · subst x; exact ⟨rfl,rfl⟩
  have k := RecursiveStorage.contract x
  have p : x.length ≠ 0 := fun a => z (List.eq_nil_of_length_eq_zero a)
  have t := symmetries (C x)
  have u := symmetries (C x).reverse
  have l (w : Word) : Address.closed w ↔ w.length % 2 = 0 ∧ Address.closed (C w) := by
    rw [← paired]
    exact Address.unfoldClosed _
  constructor <;> apply propext <;> rw [l,l x] <;>
    simp only [List.length_map,List.length_reverse] <;> apply and_congr_right <;> intro e
  · rw [(reflected _ ((paired _).mpr e)).1,u.2,t.1]
  · rw [(reflected _ ((paired _).mpr e)).2,t.2]
termination_by x.length
decreasing_by
  all_goals
    have : (C x).reverse.length = (C x).length := List.length_reverse
    omega

theorem closedRule : Rule Address.closed := by
  intro x e
  exact propext ((Address.unfoldClosed _).trans (and_iff_right e))

theorem closedMirror : Mirror Address.closed := fun x => (symmetries x).1

theorem closedLive : Live Address.closed := by
  refine ⟨[A],fun e => ?_⟩
  have t : Address.closed [] := by rw [Address.closed]; simp
  have k := (Address.unfoldClosed [A]).mp (e.symm ▸ t : Address.closed [A])
  cases k.1

theorem guarded (x y : Word) :
    ObeliskSearch.SameFuture question (future (pack x)) (future (pack y)) := by
  have irr : ObeliskSearch.Irredundant question :=
    fun _ j n => ⟨j,rfl,fun e => n (Eq.symm e)⟩
  rw [ObeliskSearch.memory_iff irr]
  exact fun _ => by rw [show future (pack x) = future (pack y) from Elapsed.sameMenu _ _]

-- On a common extension the number of unequal pairs determines how deep
-- the extension reaches. Its definition uses no extra component of state.
def hops : List Cell → Bool → ℕ
  | [], _ => 0
  | none::_, _ => 0
  | some a::s, b => if a = b then 0 else hops s a + 1

theorem bounded (s : List Cell) (b : Bool) : hops s b ≤ s.length := by
  induction s generalizing b with
  | nil => exact Nat.le_refl _
  | cons q s ih =>
    cases q with
    | none => exact Nat.zero_le _
    | some a =>
      simp only [hops,List.length_cons]
      split
      · exact Nat.zero_le _
      · exact Nat.succ_le_succ (ih a)

theorem undo (d : ℕ) (b : Bool) (x y : Word)
    (post : live d (x++[b]) = live d (y++[b]))
    (eq : hops (live d x) b = hops (live d y) b) : live d x = live d y := by
  induction d generalizing x y b with
  | zero => rfl
  | succ d ih =>
    simp only [live,Address.restJoin,joinScan,List.cons.injEq] at post
    rw [live,live] at eq ⊢
    cases b <;> cases u : rest none x with
    | none =>
      cases v : rest none y <;> simp [u,v,Elapsed.storeNext,rest,scan] at post ⊢
      exact post
    | some a =>
      cases a <;> cases v : rest none y with
      | none => simp [u,v,rest,Elapsed.storeNext] at post
      | some c =>
        cases c <;> simp [u,v,hops,scan,rest,Elapsed.storeNext] at post eq ⊢
        first | exact post | exact ih _ _ _ post eq

def tower : ℕ → Bool → Word
  | 0,b => [b]
  | n+1,b => E (tower n (!b)) ++ [!b]

theorem depth (d n : ℕ) (b : Bool) : hops (live d (tower n b)) b = min n d := by
  induction d generalizing b n with
  | zero => simp [live,hops]
  | succ d ih =>
    cases n with
    | zero => simp [tower,live,rest,Elapsed.storeNext,hops]
    | succ n =>
      rw [tower,live,(decode _ _).1,(decode _ _).2]
      cases b <;> simp [rest,scan,Elapsed.storeNext,hops,ih]

theorem vanish (n : ℕ) (b : Bool) : Address.response (tower n b ++ [b]) = Address.response [] := by
  induction n generalizing b with
  | zero =>
    apply (Address.eqv _ _).mpr
    intro v
    rw [Address.unfoldClosed,Address.unfoldClosed ([] ++ v)]
    simp [tower,rest,Elapsed.storeNext,scan]
  | succ n ih =>
    apply (Address.eqv _ _).mpr
    intro v
    rw [Address.unfoldClosed,Address.unfoldClosed ([] ++ v)]
    have k := (Address.eqv _ _).mp (ih (!b)) (C v)
    simp only [List.append_assoc,List.nil_append,List.cons_append] at k
    simp only [tower,List.append_assoc,List.nil_append,List.cons_append,(decode _ _).1,(decode _ _).2]
    cases b <;> simp [rest,Elapsed.storeNext,scan] at k ⊢ <;> exact fun _ => k

def tag (d : ℕ) (b : Bool) (x : Word) : Fin (d+1) :=
  ⟨hops (live d x) b,Nat.lt_succ_of_le (by simpa only [liveSize] using bounded (live d x) b)⟩

def after (b : Bool) (x : Word) := Address.response (x ++ [b])

theorem exactRepair (d : ℕ) (b : Bool) :
    (∀ (Z : Type) [Fintype Z] (t : Word → Z),
      Native.Rec (fun x => (after b x,t x)) (live d) → d+1 ≤ Fintype.card Z) ∧
    Native.Rec (fun x => (after b x,tag d b x)) (live d) := by
  constructor
  · intro Z inst t ok
    have k := (Obelisk.recovery_iff_constant_on_fibres _ _).mp ok
    rw [← Fintype.card_fin (d+1)]
    apply Fintype.card_le_of_injective (fun i : Fin (d+1) => t (tower i.val b))
    intro i j eq
    have r := k (tower i.val b) (tower j.val b) (Prod.ext ((vanish _ _).trans (vanish _ _).symm) eq)
    have l := congrArg (fun s => hops s b) r
    change hops (live d (tower i.val b)) b = hops (live d (tower j.val b)) b at l
    rw [depth,depth] at l
    exact Fin.ext (by omega)
  · unfold Native.Rec
    rw [Obelisk.recovery_iff_constant_on_fibres]
    intro x y eq
    obtain ⟨post,t⟩ := Prod.mk.inj eq
    exact undo d b x y (forced closedRule closedMirror closedLive
      (fun z => congrFun post z) d) (congrArg Fin.val t)

-- A symmetric static incidence relation. Both marked alternatives have the same
-- unmarked neighbour. No orientation or varying side output labels the edges.
def adjacent (x y : Cell) : Prop := x.isSome ≠ y.isSome

theorem bare : some A ≠ some B ∧ (∀ x y, adjacent x y ↔ adjacent y x) ∧
    (∀ b : Bool, adjacent (some b) none) ∧
    (∀ x y, adjacent (x.map Bool.not) (y.map Bool.not) ↔ adjacent x y) := by
  exact ⟨by decide,fun _ _ => ne_comm,fun _ => by simp [adjacent],
    fun x y => by cases x <;> cases y <;> rfl⟩

-- An answer symmetric under reversal and exchange. A single common letter
-- destroys a latent difference with identical immediate replies.
def flash (x : Word) : Prop := x = [A,A,A] ∨ x = [B,B,B]

theorem transient : Live flash ∧ Mirror flash ∧ (∀ w, flash (w.map Bool.not) = flash w) ∧
    flash [A] = flash [B] ∧ ¬ Same flash [A] [B] ∧
    flash [A,A] = flash [B,A] ∧ ¬ Same flash [A,A] [B,A] ∧
    Same flash [A,A,B] [B,A,B] ∧ ¬ Rule flash := by
  refine ⟨⟨[A,A,A],by simp [flash]⟩,?_,?_,by simp [flash],?_,by simp [flash],?_,?_,?_⟩
  · intro x
    have k (b : Bool) : x.reverse = [b,b,b] ↔ x = [b,b,b] := by
      constructor
      · intro e
        simpa using congrArg List.reverse e
      · intro e
        rw [e]; rfl
    simp only [flash,k]
  · intro w
    have k (b : Bool) : w.map Bool.not = [b,b,b] ↔ w = [!b,!b,!b] := by
      constructor
      · intro e
        simpa [Function.comp_def] using congrArg (List.map Bool.not) e
      · intro e
        simp [e]
    simp only [flash,k,Bool.not_true,Bool.not_false,or_comm]
  · intro s
    have t := s [A,A]
    simp [flash] at t
  · intro s
    have t := s [A]
    simp [flash] at t
  · intro z
    simp [flash]
  · intro h
    have t := h [A,B,A,B,A,B] rfl
    simp [flash,scan] at t

-- The common persistent content of the entire family of tests.
theorem allLevels {x y : Word} (p : ∀ d, live d x = live d y) :
    Address.response x = Address.response y := by
  let d := x.length + y.length
  have k : d < 2^d := Nat.lt_two_pow_self
  have a : x.length < 2^d := lt_of_le_of_lt (Nat.le_add_right _ _) k
  have b : y.length < 2^d := lt_of_le_of_lt (Nat.le_add_left _ _) k
  rw [Address.normal d x a,Address.normal d y b,p d]

theorem least {x y : Word} :
    Address.response x = Address.response y ↔
    ∃ g : Word → Prop, Rule g ∧ Mirror g ∧ Live g ∧ Same g x y := by
  constructor
  · intro e
    exact ⟨Address.closed,closedRule,closedMirror,closedLive,fun z => congrFun e z⟩
  · rintro ⟨g,h,m,n,s⟩
    exact allLevels (forced h m n s)

theorem differential (h : Rule f) (m : Mirror f) (n : Live f) {x y : Word} (b : Bool)
    (before : Address.response x ≠ Address.response y)
    (post : Same f (x++[b]) (y++[b])) :
    ∃ d, hops (live d x) b ≠ hops (live d y) b := by
  by_contra! e
  exact before (allLevels fun d => undo d b x y (forced h m n post d) (e d))

theorem saturated (x : Word) (b : Bool) (i j : ℕ) (p : x.length ≤ i) (q : x.length ≤ j) :
    hops (live i x) b = hops (live j x) b := by
  by_cases e : x = []
  · subst x
    cases i <;> cases j <;> rfl
  have a : x.length ≠ 0 := fun z => e (List.eq_nil_of_length_eq_zero z)
  have k := RecursiveStorage.contract x
  cases i with
  | zero => omega
  | succ i =>
    cases j with
    | zero => omega
    | succ j =>
      rw [live,live]
      cases s : rest none x with
      | none => rfl
      | some c =>
        rw [hops,hops,saturated (C x) c i j (by omega) (by omega)]
termination_by x.length
decreasing_by omega

def total (b : Bool) (x : Word) := hops (live x.length x) b

theorem fullRepair (b : Bool) :
    (∀ (Z : Type) [Fintype Z] (t : Word → Z),
      ¬ Native.Rec (fun x => (after b x,t x)) Address.response) ∧
    Native.Rec (fun x => (after b x,total b x)) Address.response := by
  constructor
  · intro Z inst t ok
    have a := (Obelisk.recovery_iff_constant_on_fibres _ _).mp ok
    have k := (exactRepair (Fintype.card Z) b).1 Z t (by
      unfold Native.Rec
      rw [Obelisk.recovery_iff_constant_on_fibres]
      intro x y e
      exact forced closedRule closedMirror closedLive (fun z => congrFun (a x y e) z) _)
    omega
  · unfold Native.Rec
    rw [Obelisk.recovery_iff_constant_on_fibres]
    intro x y eq
    obtain ⟨post,t⟩ := Prod.mk.inj eq
    let d := x.length + y.length
    have p : x.length ≤ d := Nat.le_add_right _ _
    have q : y.length ≤ d := Nat.le_add_left _ _
    have a := forced closedRule closedMirror closedLive (x:=x++[b]) (y:=y++[b])
      (fun z => congrFun post z) d
    have r := undo d b x y a ((saturated x b d _ p le_rfl).trans
      (t.trans (saturated y b _ d le_rfl q)))
    have k : d < 2^d := Nat.lt_two_pow_self
    rw [Address.normal d x (lt_of_le_of_lt p k),Address.normal d y (lt_of_le_of_lt q k),r]

-- The common content is sharp. An additional odd-word distinction can evaporate.
def motif (x : Word) : Prop := x = [A,B,A] ∨ x = [B,A,B]

def extra (x : Word) : Prop :=
  if x = [] then False else if x.length % 2 = 0 then extra (C x) else motif x
termination_by x.length
decreasing_by
  have := RecursiveStorage.contract x
  have : x.length ≠ 0 := fun h => by rename_i ne _; exact ne (List.eq_nil_of_length_eq_zero h)
  omega

theorem extraRule : Rule extra := by
  intro x e
  by_cases z : x = []
  · subst x; rfl
  rw [extra,ite_eq_right z,ite_eq_left ((paired _).mp e)]

theorem extraOdd (x : Word) (e : x.length % 2 ≠ 0) : extra x = motif x := by
  have z : x ≠ [] := by intro t; simp [t] at e
  rw [extra,ite_eq_right z,ite_eq_right e]

theorem extraSym (x : Word) : extra x.reverse = extra x ∧ extra (x.map Bool.not) = extra x := by
  by_cases z : x = []
  · subst x; exact ⟨rfl,rfl⟩
  by_cases e : x.length % 2 = 0
  · have k := RecursiveStorage.contract x
    have p : x.length ≠ 0 := fun a => z (List.eq_nil_of_length_eq_zero a)
    have t := extraSym (C x)
    have u := extraSym (C x).reverse
    have a := (paired _).mpr e
    rw [extraRule _ (reversePair a),extraRule x a,
      extraRule (x.map Bool.not) (by simpa only [paired,List.length_map] using e),
      (reflected _ a).1,(reflected _ a).2,u.2,t.1,t.2]
    exact ⟨rfl,rfl⟩
  · have r (a b : Bool) : x.reverse = [a,b,a] ↔ x = [a,b,a] := by
      constructor
      · intro t
        simpa using congrArg List.reverse t
      · intro t
        rw [t]; rfl
    have s (a b : Bool) : x.map Bool.not = [a,b,a] ↔ x = [!a,!b,!a] := by
      constructor
      · intro t
        simpa [Function.comp_def] using congrArg (List.map Bool.not) t
      · intro t
        simp [t]
    rw [extraOdd _ (by simpa only [List.length_reverse] using e),extraOdd x e,
      extraOdd (x.map Bool.not) (by simpa only [List.length_map] using e)]
    simp only [motif,r,s,Bool.not_true,Bool.not_false,or_comm,and_self]
termination_by x.length
decreasing_by
  all_goals
    have : (C x).reverse.length = (C x).length := List.length_reverse
    omega

theorem extraLive : Live extra := by
  have k : extra [] = False := by rw [extra,ite_eq_left rfl]
  refine ⟨[A,B,A],?_⟩
  rw [extraOdd _ (by decide),k]
  simp [motif]

theorem extraLoss :
    extra [A] = extra [A,A,A] ∧ ¬ Same extra [A] [A,A,A] ∧
    (∀ d, live d [A] = live d [A,A,A]) ∧
    total A [A] = total A [A,A,A] ∧ Same extra [A,A] [A,A,A,A] := by
  refine ⟨?_,?_,?_,rfl,?_⟩
  · rw [extraOdd _ (by decide),extraOdd [A,A,A] (by decide)]
    simp [motif]
  · intro s
    have t := s [B,A]
    rw [extraOdd _ (by decide),extraOdd ([A,A,A]++[B,A]) (by decide)] at t
    simp [motif] at t
  · intro d
    cases d <;> rfl
  · intro v
    by_cases p : v.length % 2 = 0
    · rw [extraRule _ (by simp only [paired,List.length_append,List.length_cons,List.length_nil]; omega),
        extraRule ([A,A,A,A]++v) (by simp only [paired,List.length_append,List.length_cons,List.length_nil]; omega)]
      rfl
    · rw [extraOdd _ (by simp only [List.length_append,List.length_cons,List.length_nil]; omega),
        extraOdd ([A,A,A,A]++v) (by simp only [List.length_append,List.length_cons,List.length_nil]; omega)]
      simp [motif]

def prior (i : Bool) : Word := if i then [A,A,A] else [A]
def old (i : Bool) := fun v : Word => extra (prior i ++ v)
def remaining (i : Bool) := ((fun v : Word => extra ((prior i ++ [A]) ++ v)), total A (prior i))

theorem oneBit :
    (¬ Native.Rec remaining old) ∧
    (∀ (Z : Type) (t : Bool → Z), Native.Rec (fun i => (remaining i,t i)) old ↔ t A ≠ t B) ∧
    Native.Rec (fun i => (remaining i,i)) old := by
  have c : remaining A = remaining B :=
    Prod.ext (funext extraLoss.2.2.2.2) extraLoss.2.2.2.1
  have d : old A ≠ old B := fun e => extraLoss.2.1 (fun z => congrFun e z)
  refine ⟨fun h => d ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h A B c),?_,
    ⟨fun z => old z.val.2,fun _ => rfl⟩⟩
  intro Z t
  unfold Native.Rec
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun h e => d (h A B (Prod.ext c e))
  · intro ne i j e
    have k := (Prod.mk.inj e).2
    cases i <;> cases j
    · rfl
    · exact False.elim (ne k)
    · exact False.elim (ne k.symm)
    · rfl


theorem iffHops (b : Bool) (x y : Word) (post : after b x = after b y) :
    Address.response x = Address.response y ↔ total b x = total b y := by
  constructor
  · intro e
    let d := x.length + y.length
    have t := forced closedRule closedMirror closedLive (x:=x) (y:=y) (fun z => congrFun e z) d
    unfold total
    rw [saturated x b _ d le_rfl (Nat.le_add_right _ _),
        saturated y b _ d le_rfl (Nat.le_add_left _ _),t]
  · intro e
    exact (Obelisk.recovery_iff_constant_on_fibres _ _).mp (fullRepair b).2 x y (Prod.ext post e)

-- The earlier ternary capacity lower bound needs no special odd-word reply.
theorem capacity (h : Rule f) (m : Mirror f) (n : Live f) (d : ℕ)
    (Z : Type) [Fintype Z] (t : Address.Short d → Z)
    (ok : Native.Rec (fun w => (Address.observable d w,t w))
      (fun w => fun v : Word => f (w.val++v))) : 3^d ≤ Fintype.card Z := by
  have a := (Obelisk.recovery_iff_constant_on_fibres _ _).mp ok
  apply (Address.minimum d).1 Z t
  unfold Native.Rec
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro x y e
  exact allLevels (forced h m n (x:=x.val) (y:=y.val) (fun z => congrFun (a x y e) z))

end Unresolved

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskSearch.memory_iff
#print axioms RecursiveReader.loops
#print axioms RecursiveStorage.contract
#print axioms Unresolved.paired
#print axioms Unresolved.reversePair
#print axioms Unresolved.shrink
#print axioms Unresolved.frame
#print axioms Unresolved.collapse
#print axioms Unresolved.shifted
#print axioms Unresolved.bothEnds
#print axioms Unresolved.phase
#print axioms Unresolved.child
#print axioms Unresolved.countParity
#print axioms Unresolved.twoBits
#print axioms Unresolved.oneEdit
#print axioms Unresolved.pass
#print axioms Unresolved.descend
#print axioms Unresolved.forced
#print axioms Unresolved.reflected
#print axioms Unresolved.symmetries
#print axioms Unresolved.closedRule
#print axioms Unresolved.closedMirror
#print axioms Unresolved.closedLive
#print axioms Unresolved.guarded
#print axioms Unresolved.bounded
#print axioms Unresolved.undo
#print axioms Unresolved.depth
#print axioms Unresolved.vanish
#print axioms Unresolved.exactRepair
#print axioms Unresolved.bare
#print axioms Unresolved.transient
#print axioms Unresolved.allLevels
#print axioms Unresolved.least
#print axioms Unresolved.differential
#print axioms Unresolved.saturated
#print axioms Unresolved.fullRepair
#print axioms Unresolved.extraRule
#print axioms Unresolved.extraOdd
#print axioms Unresolved.extraSym
#print axioms Unresolved.extraLive
#print axioms Unresolved.extraLoss
#print axioms Unresolved.oneBit
#print axioms Unresolved.iffHops
#print axioms Unresolved.capacity
