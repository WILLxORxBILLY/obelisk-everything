import Obelisk
import Unresolved

namespace Intrinsic
open Futures Weights Refinement RecursiveReader
set_option autoImplicit false
variable {X Y : Type}

-- No equivalence relation on states is an input.
structure Law (S : Type) where
  see : S → S → Bool
  act : S → S → S

inductive Tree (S : Type) where
  | slot
  | fixed (s : S)
  | join (l r : Tree S)

open Intrinsic.Tree
def eval (M : Law X) (x : X) : Tree X → X
  | slot => x
  | fixed c => c
  | join t u => M.act (eval M x t) (eval M x u)

def insertAt (p : Tree X) : Tree X → Tree X
  | slot => p
  | fixed c => fixed c
  | join t u => join (insertAt p t) (insertAt p u)

def record (M : Law X) (x : X) (t u : Tree X) :=
  M.see (eval M x t) (eval M x u)

-- A proposed encoding can reproduce the answer and the next code solely from codes.
def Works (M : Law X) (k : X → Y) : Prop :=
  ∀ a b c d, k a = k b → k c = k d →
    M.see a c = M.see b d ∧ k (M.act a c) = k (M.act b d)

theorem substitution (M : Law X) (x : X) (p t : Tree X) :
    eval M x (insertAt p t) = eval M (eval M x p) t := by
  induction t with
  | slot | fixed => rfl
  | join l r i j => simp only [insertAt,eval,i,j]

theorem nested (M : Law X) {x y : X} (e : record M x = record M y) (p : Tree X) :
    record M (eval M x p) = record M (eval M y p) := by
  funext t u
  have h := congrFun (congrFun e (insertAt p t)) (insertAt p u)
  simpa only [record,substitution] using h

theorem available (M : Law X) : Works M (record M) := by
  intro a b c d ab cd
  constructor
  · exact (congrFun (congrFun ab slot) (fixed c)).trans (congrFun (congrFun cd (fixed b)) slot)
  · exact (nested M ab (join slot (fixed c))).trans (nested M cd (join (fixed b) slot))

theorem inevitable {M : Law X} {k : X → Y} (h : Works M k) {x y : X} (e : k x = k y) :
    record M x = record M y := by
  have keep (t : Tree X) : k (eval M x t) = k (eval M y t) := by
    induction t with
    | slot => exact e
    | fixed => rfl
    | join l r i j => exact (h _ _ _ _ i j).2
  funext t u
  exact (h _ _ _ _ (keep t) (keep u)).1

theorem possible (M : Law X) (x y : X) :
    record M x = record M y ↔ ∃ (S : Type) (k : X → S), Works M k ∧ k x = k y :=
  ⟨fun e => ⟨_,record M,available M,e⟩,fun ⟨_,_,h,e⟩ => inevitable h e⟩

theorem commonFacts (M : Law X) (f : X → Y) :
    (∀ (S : Type) (k : X → S), Works M k → Native.Rec k f) ↔ Native.Rec (record M) f := by
  constructor
  · exact fun h => h _ _ (available M)
  · intro h S k good
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro x y e
    exact (Obelisk.recovery_iff_constant_on_fibres _ _).mp h _ _ (inevitable good e)

-- For a bare symmetric table, no change law is needed. Retain the left argument.
def bare (B : X → X → Bool) : Law X := ⟨B,fun a _ => a⟩
theorem bareRows (B : X → X → Bool) (s : ∀ a b, B a b = B b a) (x y : X) :
    record (bare B) x = record (bare B) y ↔ B x = B y := by
  constructor
  · intro e
    exact funext fun c => congrFun (congrFun e slot) (fixed c)
  · intro e
    apply inevitable (k:=B) _ e
    intro a b c d p q
    change B a c = B b d ∧ B a = B b
    exact ⟨(congrFun p c).trans ((s b c).trans ((congrFun q b).trans (s d b))),p⟩

-- Native triangle. A mask is a singleton (false) or its two-element complement (true).
abbrev Hue := Fin 3
abbrev Point := Hue × Bool
def third (a b : Hue) : Hue := ⟨(6 - a.val - b.val) % 3,by omega⟩
def reduced : Law Hue :=
  ⟨fun a b => decide (a ≠ b),fun a b => if a = b then a else third a b⟩
def full : Law Point :=
  ⟨fun x y => reduced.see x.1 y.1,fun x y =>
    if x.1 = y.1 then x else (third x.1 y.1, !(x.2 ^^ y.2))⟩
def atom (a : Hue) : Point := (a,false)
def twin (x : Point) : Point := (x.1,!x.2)
def mask (x : Point) (i : Hue) : Bool := decide (x.1 = i) ^^ x.2

theorem exactMask : ∀ x y : Point, ∀ i : Hue, mask (full.act x y) i =
    if full.see x y then mask x i ^^ mask y i else mask x i := by decide +kernel

theorem nativePair : ∀ x y : Point, full.see x y =
    ((mask x 0 && (mask y 1 ^^ mask y 2)) ^^
     (mask x 1 && (mask y 0 ^^ mask y 2)) ^^
     (mask x 2 && (mask y 0 ^^ mask y 1))) := by decide +kernel

theorem project : ∀ x y : Point, (full.act x y).1 = reduced.act x.1 y.1 := by decide +kernel

theorem smallWorks : Works full Prod.fst := by
  intro a b c d ab cd
  change a.1 = b.1 at ab
  change c.1 = d.1 at cd
  exact ⟨by change reduced.see a.1 c.1 = reduced.see b.1 d.1; rw [ab,cd],
    (project _ _).trans (by rw [ab,cd,project])⟩

theorem records (x y : Point) : record full x = record full y ↔ x.1 = y.1 := by
  constructor
  · intro e
    have k : full.see x x = full.see y x := congrFun (congrFun e slot) (fixed x)
    change decide (x.1 ≠ x.1) = decide (y.1 ≠ x.1) at k
    by_contra n
    have q := Ne.symm n
    simp [q] at k
  · exact inevitable smallWorks

theorem reversible : (∀ x y : Point, full.act (full.act x y) y = x) ∧
    (∀ x y : Hue, reduced.act (reduced.act x y) y = x) := by decide +kernel

theorem generated : ∀ x : Point, x = atom x.1 ∨
    ∃ a b : Hue, full.see (atom a) (atom b) = true ∧ full.act (atom a) (atom b) = x := by
  decide +kernel

theorem reachable : ∀ x y : Point, ∃ a b : Hue, full.act (full.act x (atom a)) (atom b) = y ∨
    ∃ c : Hue, full.act (full.act (full.act x (atom a)) (atom b)) (atom c) = y := by
  decide +kernel

def circuit (x : Point) := full.act (full.act (full.act x (atom 1)) (atom 0)) (atom 2)

theorem loop : ∀ b : Bool, circuit (0,b) = (0,!b) ∧
    full.see (0,b) (atom 1) = true ∧ full.see (full.act (0,b) (atom 1)) (atom 0) = true ∧
    full.see (full.act (full.act (0,b) (atom 1)) (atom 0)) (atom 2) = true := by decide +kernel

theorem propagation : ∀ x z : Point, ∃ a : Hue,
    (full.act x (atom a) = z ∧ full.act (twin x) (atom a) = twin z) ∨
    (full.act x (atom a) = twin z ∧ full.act (twin x) (atom a) = z) := by decide +kernel

theorem partner : ∀ x y : Point, x.1 = y.1 → x ≠ y → y = twin x := by decide +kernel

-- Quantify over all encodings, with no equivalence relation or state budget supplied.
theorem dichotomy {k : Point → Y} (h : Works full k) :
    Function.Injective k ∨ ∀ x y : Point, k x = k y ↔ x.1 = y.1 := by
  by_cases i : Function.Injective k
  · exact Or.inl i
  right
  unfold Function.Injective at i
  push Not at i
  obtain ⟨a,b,e,n⟩ := i
  have ab := (records a b).mp (inevitable h e)
  rw [partner a b ab n] at e
  intro x y
  refine ⟨fun t => (records x y).mp (inevitable h t),?_⟩
  intro xy
  by_cases q : x = y
  · rw [q]
  rw [partner x y xy q]
  obtain ⟨p,alt⟩ := propagation a x
  have t := (h a (twin a) (atom p) (atom p) e rfl).2
  rcases alt with ⟨l,r⟩ | ⟨l,r⟩
  · rwa [l,r] at t
  · rw [l,r] at t
    exact t.symm

theorem largeWorks : Works full id := by
  intro a b c d e g
  change a = b at e
  change c = d at g
  subst b; subst d
  exact ⟨rfl,rfl⟩

theorem repair :
    (¬ Native.Rec (record full) id) ∧
    (∀ (Z : Type) (t : Point → Z), Native.Rec (fun x => (record full x,t x)) id ↔
      ∀ a : Hue, t (a,false) ≠ t (a,true)) ∧
    Native.Rec (fun x => (record full x,x.2)) id := by
  have t (Z : Type) (k : Point → Z) : Native.Rec (fun x => (record full x,k x)) id ↔
      ∀ a : Hue, k (a,false) ≠ k (a,true) := by
    unfold Native.Rec
    rw [Obelisk.recovery_iff_constant_on_fibres]
    constructor
    · intro h a e
      have g : (a,false) = (a,true) := h _ _ (Prod.ext ((records _ _).mpr rfl) e)
      cases g
    · intro h x y e
      obtain ⟨p,q⟩ := Prod.mk.inj e
      have ab := (records x y).mp p
      obtain ⟨a,b⟩ := x
      obtain ⟨c,d⟩ := y
      change a = c at ab
      subst c
      cases b <;> cases d
      · rfl
      · exact False.elim (h a q)
      · exact False.elim (h a q.symm)
      · rfl
  refine ⟨?_,t,(t Bool Prod.snd).mpr (fun _ => Bool.false_ne_true)⟩
  intro h
  have e : ((0,false) : Point) = (0,true) :=
    (Obelisk.recovery_iff_constant_on_fibres _ _).mp h _ _ ((records _ _).mpr rfl)
  cases e

-- A learner who treats otherness as all literal inequality supplied separation.
theorem separated (B : X → X → Bool) (s : ∀ a b, B a b = B b a) :
    Native.Rec (record (bare B)) id ↔ ∀ a b, a ≠ b → ∃ c, B a c ≠ B b c := by
  unfold Native.Rec
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h a b n
    by_contra! k
    exact n (h a b ((bareRows B s a b).mpr (funext k)))
  · intro h x y e
    by_contra n
    obtain ⟨c,k⟩ := h x y n
    exact k (congrFun ((bareRows B s x y).mp e) c)

-- Reversibility does not supply a representative that respects the named seeds.
theorem noLift : ¬ ∃ s : Hue → Point, (∀ i, s i = atom i) ∧
    ∀ i j, s (reduced.act i j) = full.act (s i) (s j) := by
  rintro ⟨s,e,h⟩
  have k := h 0 1
  rw [e,e,e] at k
  exact (by decide +kernel : atom (reduced.act 0 1) ≠ full.act (atom 0) (atom 1)) k

-- Without marked seeds even the choice of one representative has a symmetry obstruction.
def swapTwo (i : Hue) (x : Point) : Point := if x.1 = i then x else twin x

theorem internalSymmetry : ∀ i : Hue, ∀ x y : Point,
    swapTwo i (swapTwo i x) = x ∧
    full.see (swapTwo i x) (swapTwo i y) = full.see x y ∧
    full.act (swapTwo i x) (swapTwo i y) = swapTwo i (full.act x y) := by decide +kernel

theorem noFixedChoice : ¬ ∃ s : Hue → Point, (∀ a, (s a).1 = a) ∧
    ∀ i a, swapTwo i (s a) = s a := by
  rintro ⟨s,p,h⟩
  have k := h 1 0
  have q : ∀ x : Point, x.1 = 0 → swapTwo 1 x ≠ x := by decide +kernel
  exact q _ (p 0) k

-- Even a single nonconstant fibre of a new effect suffices after routing.
def readings (g : Point → Y) (x : Point) := (record full x,fun a : Hue => g (full.act x (atom a)))

theorem anyLeak (g : Point → Y) : Native.Rec (readings g) id ↔ ∃ z, g z ≠ g (twin z) := by
  unfold Native.Rec
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h
    by_contra! k
    have q : ((0,false) : Point) = (0,true) := by
      apply h (0,false) (0,true)
      refine Prod.ext ((records _ _).mpr rfl) ?_
      funext a
      have j : ∀ a : Hue, full.act (0,true) (atom a) = twin (full.act (0,false) (atom a)) := by
        decide +kernel
      change g (full.act (0,false) (atom a)) = g (full.act (0,true) (atom a))
      rw [j a]
      exact k _
    cases q
  · rintro ⟨z,hz⟩ x y e
    obtain ⟨p,q⟩ := Prod.mk.inj e
    by_cases n : x = y
    · exact n
    have u := partner x y ((records x y).mp p) n
    obtain ⟨a,w⟩ := propagation x z
    have s : g (full.act x (atom a)) = g (full.act y (atom a)) := congrFun q a
    rw [u] at s
    rcases w with ⟨l,r⟩ | ⟨l,r⟩
    · rw [l,r] at s
      exact False.elim (hz s)
    · rw [l,r] at s
      exact False.elim (hz s.symm)

-- Switch models explicitly. This section uses the preceding ordered word study.
open Unresolved
local notation "A" => false
local notation "B" => true
local notation "C" => scan none

def reflectTest (x : Word) : Prop :=
  if x = [] then False else
  if x.length % 2 = 0 then reflectTest (C x) else x.reverse = x
termination_by x.length
decreasing_by
  have := RecursiveStorage.contract x
  have : x.length ≠ 0 := fun h => by rename_i ne _; exact ne (List.eq_nil_of_length_eq_zero h)
  omega

theorem reflectRule : Rule reflectTest := by
  intro x e
  by_cases z : x = []
  · subst x; rfl
  rw [reflectTest,ite_eq_right z,ite_eq_left ((paired _).mp e)]

theorem reflectOdd (x : Word) (e : x.length % 2 ≠ 0) :
    reflectTest x = (x.reverse = x) := by
  have z : x ≠ [] := by intro t; simp [t] at e
  rw [reflectTest,ite_eq_right z,ite_eq_right e]

theorem reflectSym (x : Word) :
    reflectTest x.reverse = reflectTest x ∧ reflectTest (x.map Bool.not) = reflectTest x := by
  by_cases z : x = []
  · subst x; exact ⟨rfl,rfl⟩
  by_cases e : x.length % 2 = 0
  · have k := RecursiveStorage.contract x
    have p : x.length ≠ 0 := fun a => z (List.eq_nil_of_length_eq_zero a)
    have t := reflectSym (C x)
    have u := reflectSym (C x).reverse
    have a := (paired _).mpr e
    rw [reflectRule _ (reversePair a),reflectRule x a,
      reflectRule (x.map Bool.not) (by simpa only [paired,List.length_map] using e),
      (reflected _ a).1,(reflected _ a).2,u.2,t.1,t.2]
    exact ⟨rfl,rfl⟩
  · rw [reflectOdd _ (by simpa only [List.length_reverse] using e),reflectOdd x e,
        reflectOdd (x.map Bool.not) (by simpa only [List.length_map] using e)]
    rw [List.reverse_reverse,← List.map_reverse]
    refine ⟨propext eq_comm,propext ⟨?_,fun q => congrArg (List.map Bool.not) q⟩⟩
    intro h
    simpa [Function.comp_def] using congrArg (List.map Bool.not) h
termination_by x.length
decreasing_by
  all_goals
    have : (C x).reverse.length = (C x).length := List.length_reverse
    omega

theorem reflectLive : Live reflectTest := by
  have t : reflectTest [] = False := by rw [reflectTest,ite_eq_left rfl]
  refine ⟨[A],?_⟩
  rw [reflectOdd _ (by decide),t]
  simp

-- Two possible middle letters force the boundary of a reflected word.
theorem middle (x y l r : Word) (k : ∀ b : Bool, x ++ b::l = y ++ b::r) : x = y := by
  induction x generalizing y with
  | nil =>
    cases y with
    | nil => rfl
    | cons b y =>
      have h := k (!b)
      cases b <;> simp at h
  | cons a x ih =>
    cases y with
    | nil =>
      have h := k (!a)
      cases a <;> simp at h
    | cons b y =>
      have s (i : Bool) := List.cons.inj (k i)
      exact congrArg₂ List.cons (s A).1 (ih y fun i => (s i).2)

theorem reflectsAll (x y : Word) : Same reflectTest x y ↔ x = y := by
  constructor
  · intro s
    have p := (twoBits reflectRule (fun w => (reflectSym w).1) reflectLive s).1
    apply middle x y y.reverse x.reverse
    intro b
    have u := s (b::x.reverse)
    rw [reflectOdd _ (by simp only [List.length_append,List.length_cons,List.length_reverse]; omega),
      reflectOdd (y ++ b::x.reverse) (by
        simp only [List.length_append,List.length_cons,List.length_reverse]; omega)] at u
    have v : (x ++ b::x.reverse).reverse = x ++ b::x.reverse := by simp
    have w := u.mp v
    simpa using w
  · rintro rfl v
    rfl

theorem allTests (x y : Word) :
    (∀ g : Word → Prop, Rule g → Mirror g → Live g → Same g x y) ↔ x = y := by
  constructor
  · intro h
    exact (reflectsAll _ _).mp
      (h reflectTest reflectRule (fun w => (reflectSym w).1) reflectLive)
  · rintro rfl g _ _ _ v
    rfl

theorem quantifiers :
    (∃ g : Word → Prop, Rule g ∧ Mirror g ∧ Live g ∧ Same g [A] [A,A,A]) ∧
    ¬ (∀ g : Word → Prop, Rule g → Mirror g → Live g → Same g [A] [A,A,A]) := by
  rw [← least,allTests]
  exact ⟨allLevels extraLoss.2.2.1,by decide⟩

theorem sameMenu (x y : Word) :
    ObeliskSearch.SameFuture question (future (pack x)) (future (pack y)) := by
  have irr : ObeliskSearch.Irredundant question :=
    fun _ j n => ⟨j,rfl,fun e => n (Eq.symm e)⟩
  rw [ObeliskSearch.memory_iff irr]
  exact fun _ => by rw [show future (pack x) = future (pack y) from Elapsed.sameMenu _ _]

-- No particular output function. A common word of length exactly two suffices.
def twice (x : Point) (a b : Hue) := full.act (full.act x (atom a)) (atom b)
def views (g : Point → Y) (x : Point) (a b : Hue) := g (twice x a b)
def flat (g : Point → Y) := ∀ z, g z = g ((0,false) : Point)

theorem sixValues (g : Point → Y)
    (h1 : g (1,false) = g (0,false)) (h2 : g (2,false) = g (0,false))
    (h3 : g (0,true) = g (0,false)) (h4 : g (1,true) = g (0,false))
    (h5 : g (2,true) = g (0,false)) : flat g := by
  rintro ⟨a,b⟩
  fin_cases a <;> cases b
  · rfl
  · exact h3
  · exact h1
  · exact h4
  · exact h2
  · exact h5

theorem spread (g : Point → Y) (x y : Point) (n : x.1 ≠ y.1)
    (e : views g x = views g y) : flat g := by
  have h (a b : Hue) : g (twice x a b) = g (twice y a b) := congrFun (congrFun e a) b
  obtain ⟨i,p⟩ := x
  obtain ⟨j,q⟩ := y
  fin_cases i <;> cases p <;> fin_cases j <;> cases q
  · exact False.elim (n rfl)
  · exact False.elim (n rfl)
  · exact sixValues g
      ((h 0 0).symm)
      (((h 2 0).trans ((h 1 2).symm.trans (h 0 1))))
      (((h 1 2).symm.trans (h 0 1)))
      (((h 0 2).trans (h 0 1)))
      ((h 0 1))
  · exact sixValues g
      (((h 1 0).trans ((h 0 2).symm.trans (h 0 0).symm)))
      (((h 0 2).symm.trans (h 0 0).symm))
      (((h 0 1).symm.trans (h 1 2)))
      ((h 0 0).symm)
      ((h 1 2))
  · exact sixValues g
      (((h 1 0).trans ((h 2 1).symm.trans (h 0 2))))
      ((h 0 0).symm)
      (((h 2 1).symm.trans (h 0 2)))
      ((h 0 2))
      (((h 0 1).trans (h 0 2)))
  · exact sixValues g
      (((h 0 1).symm.trans (h 0 0).symm))
      (((h 2 0).trans ((h 0 1).symm.trans (h 0 0).symm)))
      (((h 0 2).symm.trans ((h 1 2).symm.trans (h 0 0).symm)))
      (((h 1 2).symm.trans (h 0 0).symm))
      ((h 0 0).symm)
  · exact False.elim (n rfl)
  · exact False.elim (n rfl)
  · exact sixValues g
      (((h 2 1).trans (h 0 1)))
      ((h 0 1))
      (((h 1 2).symm.trans (h 0 1)))
      (((h 1 0).trans ((h 2 0).trans ((h 1 2).symm.trans (h 0 1)))))
      (((h 2 0).trans ((h 1 2).symm.trans (h 0 1))))
  · exact sixValues g
      (((h 2 1).trans (h 2 0)))
      ((h 1 2))
      (((h 0 1).symm.trans (h 1 2)))
      (((h 1 0).trans (h 1 2)))
      ((h 2 0))
  · exact sixValues g
      ((h 0 2))
      (((h 1 2).trans (h 0 2)))
      (((h 2 1).symm.trans (h 0 2)))
      (((h 0 1).symm.trans ((h 1 2).trans (h 0 2))))
      (((h 2 0).trans ((h 0 1).symm.trans ((h 1 2).trans (h 0 2)))))
  · exact sixValues g
      ((h 2 1))
      (((h 1 2).trans (h 1 0)))
      (((h 0 2).symm.trans (h 2 1)))
      ((h 1 0))
      (((h 1 1).symm.trans ((h 0 2).symm.trans (h 2 1))))
  · exact sixValues g
      ((h 0 0))
      (((h 2 0).symm.trans ((h 1 2).trans (h 0 1).symm)))
      (((h 1 2).trans (h 0 1).symm))
      (((h 0 2).symm.trans (h 0 1).symm))
      ((h 0 1).symm)
  · exact sixValues g
      (((h 2 1).symm.trans (h 0 1).symm))
      ((h 0 1).symm)
      (((h 1 2).trans (h 0 1).symm))
      (((h 1 0).symm.trans ((h 2 0).symm.trans ((h 1 2).trans (h 0 1).symm))))
      (((h 2 0).symm.trans ((h 1 2).trans (h 0 1).symm)))
  · exact False.elim (n rfl)
  · exact False.elim (n rfl)
  · exact sixValues g
      (((h 1 2).symm.trans ((h 1 0).symm.trans (h 0 2))))
      (((h 2 1).trans ((h 1 0).symm.trans (h 0 2))))
      (((h 1 0).symm.trans (h 0 2)))
      ((h 0 1).symm)
      ((h 0 2))
  · exact sixValues g
      ((h 0 1).symm)
      ((h 2 1))
      (((h 2 0).trans (h 0 1).symm))
      (((h 1 2).symm.trans ((h 2 0).trans (h 0 1).symm)))
      ((h 1 0))
  · exact sixValues g
      (((h 1 0).symm.trans ((h 0 2).trans (h 0 0))))
      (((h 0 2).trans (h 0 0)))
      (((h 0 1).trans (h 1 2).symm))
      ((h 0 0))
      ((h 1 2).symm)
  · exact sixValues g
      (((h 2 1).symm.trans (h 2 0).symm))
      ((h 1 2).symm)
      (((h 0 1).trans (h 1 2).symm))
      (((h 1 0).symm.trans (h 1 2).symm))
      ((h 2 0).symm)
  · exact False.elim (n rfl)
  · exact False.elim (n rfl)
  · exact sixValues g
      ((h 1 2).symm)
      ((h 0 2))
      (((h 1 0).symm.trans (h 0 2)))
      (((h 1 1).trans (h 0 2)))
      (((h 2 1).trans ((h 1 0).symm.trans (h 0 2))))
  · exact sixValues g
      ((h 2 0).symm)
      ((h 1 0))
      (((h 0 1).trans (h 2 0).symm))
      ((h 1 2).symm)
      ((h 2 1))
  · exact sixValues g
      (((h 1 0).symm.trans ((h 2 1).trans (h 0 2).symm)))
      ((h 0 0))
      (((h 2 1).trans (h 0 2).symm))
      ((h 0 2).symm)
      (((h 0 1).symm.trans (h 0 2).symm))
  · exact sixValues g
      ((h 0 2).symm)
      (((h 1 2).symm.trans (h 0 2).symm))
      (((h 2 1).trans (h 0 2).symm))
      (((h 0 1).trans ((h 1 2).symm.trans (h 0 2).symm)))
      (((h 2 0).symm.trans ((h 0 1).trans ((h 1 2).symm.trans (h 0 2).symm))))
  · exact sixValues g
      (((h 1 2).trans ((h 1 0).trans (h 0 2).symm)))
      (((h 2 1).symm.trans ((h 1 0).trans (h 0 2).symm)))
      (((h 1 0).trans (h 0 2).symm))
      ((h 0 1))
      ((h 0 2).symm)
  · exact sixValues g
      ((h 1 2))
      ((h 0 2).symm)
      (((h 1 0).trans (h 0 2).symm))
      (((h 1 1).symm.trans (h 0 2).symm))
      (((h 2 1).symm.trans ((h 1 0).trans (h 0 2).symm)))
  · exact False.elim (n rfl)
  · exact False.elim (n rfl)
  · exact sixValues g
      (((h 0 1).trans (h 0 0)))
      (((h 2 0).symm.trans ((h 0 1).trans (h 0 0))))
      (((h 0 2).trans ((h 1 2).trans (h 0 0))))
      (((h 1 2).trans (h 0 0)))
      ((h 0 0))
  · exact sixValues g
      ((h 2 1).symm)
      (((h 1 2).symm.trans (h 1 0).symm))
      (((h 0 2).trans (h 2 1).symm))
      ((h 1 0).symm)
      (((h 1 1).trans ((h 0 2).trans (h 2 1).symm)))
  · exact sixValues g
      ((h 0 1))
      ((h 2 1).symm)
      (((h 2 0).symm.trans (h 0 1)))
      (((h 1 2).trans ((h 2 0).symm.trans (h 0 1))))
      ((h 1 0).symm)
  · exact sixValues g
      ((h 2 0))
      ((h 1 0).symm)
      (((h 0 1).symm.trans (h 2 0)))
      ((h 1 2))
      ((h 2 1).symm)
  · exact False.elim (n rfl)
  · exact False.elim (n rfl)

theorem twoCover : ∀ x z : Point, ∃ a b : Hue,
    (twice x a b = z ∧ twice (twin x) a b = twin z) ∨
    (twice x a b = twin z ∧ twice (twin x) a b = z) := by decide +kernel

theorem noChosenAnswer (g : Point → Y) (n : ¬ flat g) (x y : Point) :
    views g x = views g y ↔
    x = y ∨ (x.1 = y.1 ∧ ∀ z, g z = g (twin z)) := by
  constructor
  · intro e
    by_cases eq : x = y
    · exact Or.inl eq
    have p : x.1 = y.1 := Classical.byContradiction fun ne => n (spread g x y ne e)
    refine Or.inr ⟨p,?_⟩
    rw [partner x y p eq] at e
    intro z
    obtain ⟨a,b,r⟩ := twoCover x z
    have u : g (twice x a b) = g (twice (twin x) a b) := congrFun (congrFun e a) b
    rcases r with ⟨l,r⟩ | ⟨l,r⟩
    · rwa [l,r] at u
    · rw [l,r] at u
      exact u.symm
  · rintro (rfl | ⟨p,k⟩)
    · rfl
    funext a b
    have q : (twice x a b).1 = (twice y a b).1 := by
      simp only [twice,project,p]
    unfold views
    by_cases e : twice x a b = twice y a b
    · rw [e]
    rw [partner _ _ q e]
    exact k _

def markOne (x : Point) := decide (x = ((2,false) : Point))

theorem sharp :
    markOne (0,false) = markOne (1,false) ∧
    (∀ a, markOne (full.act (0,false) (atom a)) = markOne (full.act (1,false) (atom a))) ∧
    markOne (twice (0,false) 2 0) ≠ markOne (twice (1,false) 2 0) := by decide +kernel

theorem exactTwo (g : Point → Y) :
    Native.Rec (views g) id ↔ ∃ z, g z ≠ g (twin z) := by
  unfold Native.Rec
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h
    by_contra! k
    have bad : views g (0,false) = views g (0,true) := by
      funext a b
      have t : ∀ a b : Hue, twice (0,true) a b = twin (twice (0,false) a b) := by decide +kernel
      unfold views
      rw [t]
      exact k _
    have e : ((0,false) : Point) = (0,true) := h _ _ bad
    cases e
  · rintro ⟨z,k⟩ x y e
    have n : ¬ flat g := fun t => k ((t z).trans (t (twin z)).symm)
    exact ((noChosenAnswer g n x y).mp e).resolve_right fun p => k (p.2 z)

end Intrinsic

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskSearch.memory_iff
#print axioms RecursiveReader.loops
#print axioms RecursiveStorage.contract
#print axioms Intrinsic.substitution
#print axioms Intrinsic.nested
#print axioms Intrinsic.available
#print axioms Intrinsic.inevitable
#print axioms Intrinsic.possible
#print axioms Intrinsic.commonFacts
#print axioms Intrinsic.bareRows
#print axioms Intrinsic.exactMask
#print axioms Intrinsic.nativePair
#print axioms Intrinsic.project
#print axioms Intrinsic.smallWorks
#print axioms Intrinsic.records
#print axioms Intrinsic.reversible
#print axioms Intrinsic.generated
#print axioms Intrinsic.reachable
#print axioms Intrinsic.loop
#print axioms Intrinsic.propagation
#print axioms Intrinsic.partner
#print axioms Intrinsic.dichotomy
#print axioms Intrinsic.largeWorks
#print axioms Intrinsic.repair
#print axioms Intrinsic.separated
#print axioms Intrinsic.noLift
#print axioms Intrinsic.internalSymmetry
#print axioms Intrinsic.noFixedChoice
#print axioms Intrinsic.anyLeak
#print axioms Intrinsic.reflectRule
#print axioms Intrinsic.reflectOdd
#print axioms Intrinsic.reflectSym
#print axioms Intrinsic.reflectLive
#print axioms Intrinsic.middle
#print axioms Intrinsic.reflectsAll
#print axioms Intrinsic.allTests
#print axioms Intrinsic.quantifiers
#print axioms Intrinsic.sameMenu
#print axioms Intrinsic.sixValues
#print axioms Intrinsic.spread
#print axioms Intrinsic.twoCover
#print axioms Intrinsic.noChosenAnswer
#print axioms Intrinsic.sharp
#print axioms Intrinsic.exactTwo
