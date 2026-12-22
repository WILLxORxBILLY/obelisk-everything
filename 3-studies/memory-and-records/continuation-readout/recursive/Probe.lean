import Obelisk
import Elapsed
namespace RecursiveReader
open Futures Weights Refinement Elapsed
set_option autoImplicit false
abbrev Cell := Option Bool

-- Forget every idle step and every intermediate output.
def scan : Cell → Word → Word
  | _,[] => []
  | none,b::w => scan (some b) w
  | some a,b::w => if a=b then scan none w else a::scan none w

def rest : Cell → Word → Cell
  | q,[] => q
  | q,b::w => rest (storeNext q b) w

theorem step (q : Cell) (b : Bool) (w : Word) :
    scan q (b::w) = sample (emit q b) ++ scan (storeNext q b) w := by
  cases q <;> simp [scan,emit,storeNext,sample]
  split <;> rfl

theorem joinScan (q : Cell) (x y : Word) :
    scan q (x++y) = scan q x ++ scan (rest q x) y := by
  induction x generalizing q with
  | nil => simp [scan,rest]
  | cons b w ih => simp only [List.cons_append,step,rest,ih,List.append_assoc]

def code : Word → Word
  | [] => []
  | a::w => a::(!a)::code w

theorem decode (x y : Word) : scan none (code x ++ y) = x ++ scan none y ∧
    rest none (code x ++ y) = rest none y := by
  induction x with
  | nil => simp [code]
  | cons b w ih => cases b <;> simp [code,scan,rest,storeNext,ih]

theorem ontoCell (q : Cell) : Function.Surjective (scan q) := by
  intro w
  have t : scan none (code w) = w := by simpa [scan] using (decode w []).1
  cases q with
  | none => exact ⟨_,t⟩
  | some a => exact ⟨a::code w,by simp [scan,t]⟩

def out : List Cell → Word → Word
  | [],w => w
  | q::s,w => out s (scan q w)

theorem onto (s : List Cell) : Function.Surjective (out s) := by
  induction s with
  | nil => exact fun w => ⟨w,rfl⟩
  | cons q s ih =>
    intro w
    obtain ⟨x,h⟩ := ih w
    obtain ⟨y,k⟩ := ontoCell q x
    exact ⟨y,by rw [out,k,h]⟩

theorem closed (s : List Cell) (w : Word) :
    lang false (pack (out s w)) ∧
    ObeliskSearch.SameFuture question (future (pack (out s w))) (future []) := by
  have h := (returns (out s w)).1
  exact ⟨h,(guardedReturn _ h).mpr ⟨_,rfl,fun _ e => packInjective e⟩⟩

def blank (d : ℕ) := List.replicate d (none : Cell)
def seed : List Cell → Word
  | [] => []
  | q::s => code (seed s) ++ sample q
def live : ℕ → Word → List Cell
  | 0,_ => []
  | d+1,w => rest none w :: live d (scan none w)

theorem ready (q : Cell) (w : Word) : scan none (sample q ++ w) = scan q w ∧
    rest none (sample q ++ w) = rest q w := by cases q <;> exact ⟨rfl,rfl⟩

theorem reachable (s : List Cell) : live s.length (seed s) = s := by
  induction s with
  | nil => rfl
  | cons q s ih =>
    rw [List.length_cons,seed,live,(decode _ _).1,(decode _ _).2]
    cases q <;> simp [sample,rest,scan,storeNext,ih]

theorem loaded (s : List Cell) (w : Word) :
    out (blank s.length) (seed s ++ w) = out s w := by
  induction s generalizing w with
  | nil => rfl
  | cons q s ih =>
    rw [List.length_cons,show blank (s.length+1) = none::blank s.length from
      List.replicate_succ,seed,List.append_assoc,out,(decode _ _).1,(ready _ _).1,ih,out]

theorem quiet (s : List Cell) : out s [] = [] := by
  induction s with
  | nil => rfl
  | cons q s ih => rw [out,scan,ih]

-- One of two opposite pair phases is silent on any particular last letter.
def phase (q : Cell) (f : Word → Word) :=
  ∀ x b, rest q x = none → f (x++[b]) = f x

theorem opposite (q r : Cell) (h : q.isSome ≠ r.isSome) (x : Word) :
    rest q x = none ∨ rest r x = none := by
  induction x generalizing q r with
  | nil => cases q <;> cases r <;> simp_all [rest]
  | cons b w ih =>
    apply ih (storeNext q b) (storeNext r b)
    cases q <;> cases r <;> simp_all [storeNext]

theorem singlePhase (q r : Cell) (s : List Cell) (h : phase q (out s))
    (k : phase r (out s)) : q.isSome = r.isSome := by
  by_contra bad
  have idle (x : Word) : out s x = [] := by
    induction x using List.reverseRecOn with
    | nil => exact quiet s
    | append_singleton w b ih =>
      rcases opposite q r bad w with a|a
      · exact (h w b a).trans ih
      · exact (k w b a).trans ih
  obtain ⟨x,e⟩ := onto s [true]
  exact List.cons_ne_nil _ _ (e.symm.trans (idle x))

theorem aligned (q : Cell) (s : List Cell) : phase q (out (q::s)) := by
  intro x b h
  simp [out,joinScan,h,scan]

theorem noPrefix (s : List Cell) (b : Bool) :
    ¬ ∀ w, out s (b::w) = out s w := by
  intro e
  cases s with
  | nil => exact List.cons_ne_nil _ _ (e [])
  | cons q s =>
    have k : phase (storeNext q b) (out (q::s)) := by
      intro x a h
      rw [← e (x++[a]),← e x]
      exact aligned q s (b::x) a h
    have z := singlePhase _ _ _ (aligned q s) k
    cases q <;> contradiction

theorem shift (s t : List Cell) (a b : Bool) (ne : a ≠ b)
    (e : out (some a::s) = out (some b::t)) (w : Word) :
    out s (a::b::w) = out s w := by
  have u (x : Word) : scan none (code x) = x := by simpa [scan] using (decode x []).1
  have h := congrFun e (b::code (b::w))
  have k := congrFun e (a::code w)
  simp only [out,scan,u,ite_eq_right ne,ite_eq_right (Ne.symm ne)] at h k
  exact h.trans k.symm

theorem noPair (s : List Cell) (a b : Bool) (ne : a ≠ b) :
    ¬ ∀ w, out s (a::b::w) = out s w := by
  induction s generalizing a b with
  | nil => exact fun h => List.cons_ne_nil _ _ (h [])
  | cons q s ih =>
    intro h
    cases q with
    | none =>
      apply noPrefix s a
      intro v
      obtain ⟨x,u⟩ := ontoCell none v
      simpa only [out,scan,ite_eq_right ne,u] using h x
    | some c =>
      by_cases e : c=a
      · subst c
        apply ih b a ne.symm
        apply shift s s b a ne.symm
        funext x
        simpa [out,scan] using h x
      · apply noPrefix s c
        intro v
        obtain ⟨x,u⟩ := ontoCell none v
        have cb : c=b := by cases a <;> cases b <;> cases c <;> simp_all
        subst c
        simpa [out,scan,e,u] using h (b::x)

theorem outInj {s t : List Cell} (len : s.length = t.length)
    (e : out s = out t) : s = t := by
  induction s generalizing t with
  | nil => cases t <;> simp_all
  | cons q s ih =>
    cases t with
    | nil => simp at len
    | cons r t =>
      have p := singlePhase q r _ (aligned q s) (by rw [e]; exact aligned r t)
      have qr : q=r := by
        cases q with
        | none => cases r <;> simp_all
        | some a =>
          cases r with
          | none => contradiction
          | some b =>
            by_cases ab : a=b
            · rw [ab]
            · exact False.elim (noPair s a b ab (shift s t a b ab e))
      subst r
      congr 1
      apply ih (Nat.succ.inj len)
      funext v
      obtain ⟨x,u⟩ := ontoCell q v
      simpa only [out,u] using congrFun e x

theorem splitOut (d : ℕ) (x y : Word) :
    out (blank d) (x++y) = out (blank d) x ++ out (live d x) y := by
  induction d generalizing x y with
  | zero => rfl
  | succ d ih =>
    rw [show blank (d+1) = none::blank d from List.replicate_succ,out,joinScan,ih,out,live,out]

theorem liveSize (d : ℕ) (x : Word) : (live d x).length = d := by
  induction d generalizing x with
  | zero => rfl
  | succ d ih => simp [live,ih]

-- A concrete legal schedule returning even the labelled table to its beginning.
open Native in
def play : G → Word → G
  | g,[] => g
  | g,b::w => play (turn g (choice b)) w

open Native in
theorem loops (x : Word) :
    words (path 0) ((pack x).map choice) = true ∧ play (path 0) (pack x) = path 0 := by
  have a : turn (path 0) (choice false) = path 0 := by
    funext i j; revert i j; decide +kernel
  have b : turn (turn (path 0) (choice true)) (choice true) = path 0 := by
    funext i j; revert i j; decide +kernel
  have c : legal (turn (path 0) (choice true)) (choice true) = true := by decide +kernel
  induction x with
  | nil => exact ⟨rfl,rfl⟩
  | cons t w ih =>
    cases t <;> simp [pack,words,play,a,b,c,(legalBoth _).1,ih]

def base (d : ℕ) (x : Word) :=
  (play (Native.path 0) (pack x),menu x,out (blank d) x)

def target (d : ℕ) (x : Word) := out (live d x)

theorem exactRepair (d : ℕ) (Z : Type) (tag : Word → Z) :
    Native.Rec (fun x => (base d x,tag x)) (target d) ↔
    ∀ x y, base d x = base d y → tag x = tag y → live d x = live d y := by
  unfold Native.Rec
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun f x y a b => outInj ((liveSize _ _).trans (liveSize _ _).symm)
    (f x y (Prod.ext a b)),fun f x y e => congrArg out (f x y (Prod.mk.inj e).1 (Prod.mk.inj e).2)⟩

abbrev Bank (d : ℕ) := Fin d → Cell
def loadBank {d : ℕ} (s : Bank d) := seed (List.ofFn s)
theorem resetView {d : ℕ} (s : Bank d) :
    live d (loadBank s) = List.ofFn s ∧ base d (loadBank s) = (Native.path 0,menu [],[]) := by
  have a := loaded (List.ofFn s) []
  simp only [List.length_ofFn,List.append_nil,quiet] at a
  exact ⟨by simpa only [List.length_ofFn,loadBank] using reachable (List.ofFn s),
    Prod.ext (loops _).2 (Prod.ext (sameMenu _ _) a)⟩

theorem size (d : ℕ) : Fintype.card (Bank d) = 3^d := by
  simp [Bank,Cell,Fintype.card_option]

theorem lower (d : ℕ) {Z : Type} [Fintype Z] (tag : Word → Z)
    (h : Native.Rec (fun x => (base d x,tag x)) (target d)) :
    3^d ≤ Fintype.card Z := by
  rw [← size d]
  apply Fintype.card_le_of_injective (fun s : Bank d => tag (loadBank s))
  intro s t e
  apply List.ofFn_injective
  rw [← (resetView s).1,← (resetView t).1]
  exact (exactRepair _ _ _).mp h _ _ ((resetView s).2.trans (resetView t).2.symm) e

def bank (d : ℕ) (x : Word) : Bank d :=
  fun i => (live d x).get (Fin.cast (liveSize d x).symm i)

theorem fromBank (d : ℕ) (x : Word) : List.ofFn (bank d x) = live d x := by
  suffices ∀ l : List Cell, ∀ h : l.length = d,
      List.ofFn (fun i : Fin d => l.get (Fin.cast h.symm i)) = l from
    this _ (liveSize _ _)
  intro l h
  subst d
  exact List.ofFn_get l

theorem attain (d : ℕ) : Native.Rec (fun x => (base d x,bank d x)) (target d) := by
  refine ⟨fun z => out (List.ofFn z.val.2),fun x => ?_⟩
  exact congrArg out (fromBank d x)

theorem collision (d : ℕ) : ¬ Native.Rec (base (d+1)) (target (d+1)) := by
  intro h
  let a : Bank (d+1) := fun _ => none
  let b : Bank (d+1) := fun _ => some true
  have eq := (Obelisk.recovery_iff_constant_on_fibres _ _).mp h _ _
    ((resetView a).2.trans (resetView b).2.symm)
  unfold target at eq
  rw [(resetView a).1,(resetView b).1] at eq
  have bad : a=b := List.ofFn_injective (outInj (by simp) eq)
  have no : (none : Cell) = some true := congrFun bad 0
  contradiction

-- Relabel a completed output without changing the multiset of input
-- returns. Even a trailing pending letter is left in place.
def retell : Word → Word → Word
  | [],_ => []
  | [a],_ => [a]
  | a::b::x,v =>
    if a=b then a::b::retell x v
    else match v with
    | [] => a::b::x
    | c::y => c::(!c)::retell x y

theorem transport (x v : Word) (len : v.length = (scan none x).length) :
    scan none (retell x v) = v ∧ (retell x v).Perm x ∧
    retell (retell x v) (scan none x) = x := by
  match x with
  | [] => simp [scan] at len; subst v; exact ⟨rfl,.nil,rfl⟩
  | [a] => simp [scan] at len; subst v; exact ⟨rfl,.refl _,rfl⟩
  | a::b::x =>
    by_cases eq : a=b
    · subst b
      simp only [scan,↓reduceIte] at len
      obtain ⟨i,j,k⟩ := transport x v len
      simp [retell,scan,i,j,k]
    · simp only [scan,ite_eq_right eq] at len
      cases v with
      | nil => simp at len
      | cons c y =>
        obtain ⟨i,j,k⟩ := transport x y (Nat.succ.inj len)
        have perm : (c::(!c)::retell x y).Perm (a::b::x) := by
          cases a <;> cases b <;> cases c <;> try contradiction
          all_goals first | exact .cons _ (.cons _ j) |
            exact (List.Perm.swap _ _ _).trans (.cons _ (.cons _ j))
        have ab : (!a) = b := by cases a <;> cases b <;> simp_all
        rw [retell,ite_eq_right eq]
        refine ⟨?_,perm,?_⟩
        · cases c <;> simp [scan,i]
        · cases c <;> simp [retell,scan,eq,k,ab]

def relay : ℕ → Word → Word → Word
  | 0,_,v => v
  | d+1,x,v => retell x (relay d (scan none x) v)

def top (d : ℕ) := out (blank d)
theorem nextTop (d : ℕ) (x : Word) : top (d+1) x = top d (scan none x) := by
  simp [top,blank,List.replicate_succ,out]

theorem liftAll (d : ℕ) (x v : Word) (len : v.length = (top d x).length) :
    top d (relay d x v) = v ∧ (relay d x v).length = x.length ∧
    relay d (relay d x v) (top d x) = x ∧ (d ≠ 0 → (relay d x v).Perm x) := by
  induction d generalizing x with
  | zero => exact ⟨rfl,len,rfl,fun h => False.elim (h rfl)⟩
  | succ d ih =>
    rw [nextTop] at len
    obtain ⟨i,j,k,_⟩ := ih (scan none x) len
    obtain ⟨r,s,t⟩ := transport _ _ j
    rw [relay,nextTop,r,relay,nextTop,r,k]
    exact ⟨i,s.length_eq,t,fun _ => s⟩


noncomputable section

def fibre (d n : ℕ) (v : Word) :=
  (Finset.univ.image (fun x : Fin n → Bool => List.ofFn x)).filter (fun x => top d x = v)

theorem member (d n : ℕ) (v x : Word) :
    x ∈ fibre d n v ↔ x.length = n ∧ top d x = v := by
  simp only [fibre,Finset.mem_filter,Finset.mem_image,Finset.mem_univ,true_and]
  refine and_congr_left' ⟨?_,?_⟩
  · rintro ⟨y,rfl⟩
    simp
  · intro h
    subst n
    exact ⟨x.get,List.ofFn_get _⟩

def weight (u : W) (d n : ℕ) (v : Word) := ∑ x ∈ fibre d n v, U u x

theorem uniform {u : W} (e : Erases u) (d n : ℕ) (v w : Word)
    (l : v.length = w.length) : weight u (d+1) n v = weight u (d+1) n w := by
  have go (a b x : Word) (ab : a.length = b.length) (m : x ∈ fibre (d+1) n a) :
      relay (d+1) x b ∈ fibre (d+1) n b ∧ relay (d+1) (relay (d+1) x b) a = x ∧
        U u x = U u (relay (d+1) x b) := by
    obtain ⟨r,t⟩ := (member _ _ _ _).mp m
    obtain ⟨i,j,k,p⟩ := liftAll (d+1) x b (by rw [t,ab])
    rw [t] at k
    refine ⟨(member _ _ _ _).mpr ⟨j.trans r,i⟩,k,?_⟩
    simpa only [U,pack,List.nil_append,List.append_nil] using
      swapAll e (p (Nat.succ_ne_zero _)).symm [] []
  exact Finset.sum_bij' (fun x _ => relay (d+1) x w) (fun x _ => relay (d+1) x v)
    (fun x m => (go v w x l m).1) (fun x m => (go w v x l.symm m).1)
    (fun x m => (go v w x l m).2.1) (fun x m => (go w v x l.symm m).2.1)
    (fun x m => (go v w x l m).2.2)

def denom (u : W) (d n k : ℕ) := wordsum (weight u d n) k

theorem flatSum (f : W) (k : ℕ) (c : ℝ) (h : ∀ x, x.length = k → f x = c) :
    wordsum f k = 2^k*c := by
  induction k generalizing f with
  | zero => simp [wordsum,h [] rfl]
  | succ k ih =>
    rw [wordsum,ih _ (fun x l => h _ (by simp [l])),
      ih _ (fun x l => h _ (by simp [l])),pow_succ]
    ring

theorem conditional {u : W} (e : Erases u) (d n : ℕ) (v : Word)
    (h : 0 < denom u (d+1) n v.length) :
    weight u (d+1) n v / denom u (d+1) n v.length = 1 / 2^v.length := by
  rw [div_eq_div_iff h.ne' (by positivity),one_mul,mul_comm]
  exact (flatSum _ _ _ (fun x l => uniform e d n x v l)).symm

theorem available {u : W} (f : faithful u) (e : Erases u) (d : ℕ) (v : Word) :
    ∃ n, 0 < denom u (d+1) n v.length := by
  obtain ⟨x,h⟩ := onto (blank (d+1)) v
  refine ⟨x.length,?_⟩
  unfold denom
  rw [flatSum _ _ _ (fun y l => uniform e d x.length y v l)]
  apply mul_pos (by positivity)
  apply Finset.sum_pos
  · exact fun y _ => (f _).mpr (returns y).1
  · exact ⟨x,(member _ _ _ _).mpr ⟨rfl,h⟩⟩

def fair : W := run (1/2) false
theorem fairWeight (v : Word) : U fair v = 1/2^v.length := by
  induction v with
  | nil => norm_num [U,fair,pack,run]
  | cons b v ih =>
    unfold U fair at *
    cases b <;> simp [pack,run,price,next,pow_succ] at ih ⊢ <;> rw [ih]; ring

-- An ancestor may have a completely different source law. At each
-- length only one feasible observation window is required.
def generated (u v : W) (d : ℕ) :=
  ∀ k : ℕ, ∃ n, 0 < denom u (d+1) n k ∧
    ∀ x : Word, x.length = k → U v x = weight u (d+1) n x / denom u (d+1) n k

theorem ancestor {u v : W} (f : faithful u) (e : Erases u) (l : Law v) (d : ℕ) :
    generated u v d ↔ v = fair := by
  constructor
  · intro h
    apply determined l (lawful (by norm_num) (by norm_num))
    funext x
    obtain ⟨n,a,b⟩ := h x.length
    exact (b x rfl).trans ((conditional e d n x a).trans (fairWeight x).symm)
  · rintro rfl k
    obtain ⟨n,a⟩ := available f e d (List.replicate k false)
    rw [List.length_replicate] at a
    refine ⟨n,a,fun x h => ?_⟩
    subst k
    exact (fairWeight x).trans (conditional e d n x a).symm

theorem feedback {u : W} (l : Law u) (f : faithful u) (e : Erases u) (d : ℕ) :
    generated u u d ↔ calibrates u :=
  (ancestor f e l d).trans (calibration l f e).symm

theorem fairLaw : Law fair ∧ faithful fair ∧ Erases fair := by
  have a : 0 < (1:ℝ)/2 := by norm_num
  have b : (1:ℝ)/2 < 1 := by norm_num
  exact ⟨lawful a b,fun h => (bounds a b _ h).2,erasesRun _⟩

def tower (p : Parameter) : ℕ → W
  | 0 => lawAt p
  | _+1 => fair

theorem forward (p : Parameter) (d : ℕ) :
    Law (tower p d) ∧ faithful (tower p d) ∧ Erases (tower p d) ∧ Reuses (tower p d) ∧
    ∀ k, generated (tower p d) (tower p (d+1)) k := by
  have h : Law (tower p d) ∧ faithful (tower p d) ∧ Erases (tower p d) ∧ Reuses (tower p d) := by
    cases d with
    | zero => exact ⟨lawful p.property.1 p.property.2,
        fun w => (bounds p.property.1 p.property.2 _ w).2,erasesRun _,reuseRun _⟩
    | succ n => exact ⟨fairLaw.1,fairLaw.2.1,fairLaw.2.2,reuseRun _⟩
  exact ⟨h.1,h.2.1,h.2.2.1,h.2.2.2,fun k =>
    (ancestor h.2.1 h.2.2.1 fairLaw.1 k).mpr rfl⟩

def record (p : Parameter) := (reading p,fun n : ℕ => tower p (n+1))

theorem sourceRepair :
    ¬ Native.Rec record lawAt ∧
    (∀ (Z : Type) (tag : Parameter → Z),
      Native.Rec (fun p => (record p,tag p)) lawAt ↔ Function.Injective tag) ∧
    Native.Rec (fun p => (record p,p.val)) lawAt := by
  have same (p q : Parameter) : record p = record q := Prod.ext (Prod.ext (sameRecord p q) rfl) rfl
  have inj : Function.Injective lawAt := fun _ _ z => Subtype.ext (of_not_not fun n => distinct n z)
  refine ⟨?_,fun Z tag => ?_,⟨fun z => run z.val.2 false,fun _ => rfl⟩⟩
  · intro h
    let p : Parameter := ⟨1/4,by norm_num,by norm_num⟩
    let q : Parameter := ⟨1/2,by norm_num,by norm_num⟩
    have bad := congrArg Subtype.val (inj
      ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h p q (same p q)))
    norm_num [p,q] at bad
  · unfold Native.Rec
    rw [Obelisk.recovery_iff_constant_on_fibres]
    exact ⟨fun f p q e => inj (f _ _ (Prod.ext (same _ _) e)),
      fun i _ _ z => congrArg lawAt (i (Prod.mk.inj z).2)⟩
end

-- A four-position exchange cell. The input port is supplied.
namespace Shape
abbrev V := Fin 4
abbrev Graph := V → V → Bool
abbrev Move := V × V
def hub (i j : V) := (i != j) && (i == 0 || j == 0 || (i != 3 && j != 3))
def turn (g : Graph) (p : Move) (x y : V) :=
  if x = y then false else if x = p.2 then g x y ^^ g p.1 y
  else if y = p.2 then g x y ^^ g p.1 x else g x y
def port (b : Bool) : Move := if b then (0,3) else (2,1)
def shape : Cell → Graph
  | none => hub
  | some b => turn hub (port b)
def count (g : Graph) :=
  ([(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)] : List Move).countP (fun p => g p.1 p.2)
def recognize (g : Graph) : Cell :=
  if count g = 4 then none else some (count g == 6)
def route : Cell → Bool → Move
  | none,b => port b
  | some a,_ => port a
def drive (g : Graph) (b : Bool) := turn g (route (recognize g) b)
def signal (g : Graph) (b : Bool) :=
  if count g = 3 && b then some false else
  if count g = 6 && !b then some true else none

theorem shapes : count (shape none) = 4 ∧ count (shape (some false)) = 3 ∧
    count (shape (some true)) = 6 ∧ ∀ q, recognize (shape q) = q := by decide +kernel

theorem cell : ∀ q b, let g := shape q; let p := route (recognize g) b
    g p.1 p.2 = true ∧ (∀ i j, drive g b i j = shape (storeNext q b) i j) ∧
    signal g b = emit q b := by decide +kernel

def feed : Graph → Word → Word × Graph
  | g,[] => ([],g)
  | g,b::w =>
    let z := feed (drive g b) w
    (sample (signal g b) ++ z.1,z.2)

theorem implements (q : Cell) (w : Word) :
    feed (shape q) w = (scan q w,shape (rest q w)) := by
  induction w generalizing q with
  | nil => rfl
  | cons b w ih =>
    have z : drive (shape q) b = shape (storeNext q b) :=
      funext fun i => funext ((cell q b).2.1 i)
    simp only [feed,z,ih,(cell q b).2.2,step,rest]

-- Returning from the complete graph cannot supply a second anonymous bit.
theorem clique : ∀ i j, shape (some true) i j = (i != j) := by decide +kernel
end Shape

-- The contact and its complete before and after graphs can hide the
-- incoming symbol. For the output the missing bit matters only when full.
def motion (q : Cell) (b : Bool) :=
  (Shape.shape q,Shape.route q b,Shape.drive (Shape.shape q) b)
theorem portRepair (q : Cell) :
    (Native.Rec (motion q) (emit q) ↔ q = none) ∧
    (∀ (Z : Type) (tag : Bool → Z),
      Native.Rec (fun b => (motion q b,tag b)) (emit q) ↔
      q = none ∨ tag false ≠ tag true) ∧
    Native.Rec (fun b => (motion q b,b)) (emit q) := by
  have same (a : Bool) (b c : Bool) : motion (some a) b = motion (some a) c := by
    simp only [motion,Shape.drive,Shape.shapes.2.2.2,Shape.route]
  have diff (a : Bool) : emit (some a) false ≠ emit (some a) true := by
    cases a <;> decide +kernel
  refine ⟨?_,fun Z tag => ?_,⟨fun r => Shape.signal r.val.1.1 r.val.2,
    fun b => (Shape.cell q b).2.2⟩⟩
  · unfold Native.Rec
    rw [Obelisk.recovery_iff_constant_on_fibres]
    cases q with
    | none => exact ⟨fun _ => rfl,fun _ _ _ _ => rfl⟩
    | some a => exact ⟨fun h => False.elim (diff a (h _ _ (same a _ _))),fun h => by cases h⟩
  · unfold Native.Rec
    rw [Obelisk.recovery_iff_constant_on_fibres]
    cases q with
    | none => exact ⟨fun _ => Or.inl rfl,fun _ _ _ _ => rfl⟩
    | some a =>
      constructor
      · exact fun h => Or.inr fun z => diff a (h _ _ (Prod.ext (same a _ _) z))
      · intro h b c z
        have ne := h.resolve_left (by simp)
        have eq := (Prod.mk.inj z).2
        cases b <;> cases c
        · rfl
        · exact False.elim (ne eq)
        · exact False.elim (ne eq.symm)
        · rfl

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskSearch.memory_iff
#print axioms Refinement.guardedReturn
#print axioms Elapsed.calibration
#print axioms step
#print axioms joinScan
#print axioms decode
#print axioms ontoCell
#print axioms onto
#print axioms closed
#print axioms ready
#print axioms reachable
#print axioms loaded
#print axioms quiet
#print axioms opposite
#print axioms singlePhase
#print axioms aligned
#print axioms noPrefix
#print axioms shift
#print axioms noPair
#print axioms outInj
#print axioms splitOut
#print axioms liveSize
#print axioms loops
#print axioms exactRepair
#print axioms resetView
#print axioms size
#print axioms lower
#print axioms fromBank
#print axioms attain
#print axioms collision
#print axioms transport
#print axioms nextTop
#print axioms liftAll
#print axioms member
#print axioms uniform
#print axioms flatSum
#print axioms conditional
#print axioms available
#print axioms fairWeight
#print axioms ancestor
#print axioms feedback
#print axioms fairLaw
#print axioms forward
#print axioms sourceRepair
#print axioms Shape.shapes
#print axioms Shape.cell
#print axioms Shape.implements
#print axioms Shape.clique
#print axioms portRepair
end RecursiveReader
