import Effect
open ObeliskUnified ObeliskDictionary ObeliskBridge Preservation SelfAction
namespace OwnFuture

-- Labels for existing expressions. L changes the first target, R the second.
-- C is the F19 crossing and explicitly reorders the factors.
inductive Op where | L | R | C deriving DecidableEq
open Op
abbrev Bits := Bool × Bool
def update : Op → Bits → Bits
  | L, (u,v) => (xor u v,v)
  | R, (u,v) => (u,xor u v)
  | C, (u,v) => (xor u v,u)

theorem inject (s : Op) : ∀ u v r t : Bool,
    update s (u,v) = update s (r,t) → (u,v) = (r,t) := by cases s <;> decide

def emit (b : Bits) := b.1
def future : List Op → Bits → Bool
  | [],b => emit b
  | i::w,b => future w (update i b)
def tape : List Op → Bits → List Bool
  | [],b => [emit b]
  | i::w,b => emit b :: tape w (update i b)

-- Positive pairs give these transitions by bilinearity. The bits are
-- observational coordinates, never supplied to the hidden expression.
section
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
def act (i : Op) (w : P n × P n) : P n × P n := match i with
  | L => (turnProfile D w.2 w.1,w.2)
  | R => (w.1,turnProfile D w.1 w.2)
  | C => pass D w
def bits (r : P n) (w : P n × P n) := (pairD D r w.1,pairD D r w.2)
include sym diag
theorem bridge (i : Op) (r : P n) (w : P n × P n) (h : pairD D w.1 w.2 = true) :
    pairD D (act D i w).1 (act D i w).2 = true ∧
    bits D r (act D i w) = update i (bits D r w) := by
  obtain ⟨a,b,c,e,f⟩ := active D sym diag h
  cases i <;> simp [act,pass,bits,update,e,f,a,b,Routing.addR] <;> exact (by rw [e] at c; exact c)
theorem word (r : P n) (w : P n × P n) (h : pairD D w.1 w.2 = true) (s : List Op) :
    let z := s.foldl (fun p i => act D i p) w
    pairD D z.1 z.2 = true ∧ pairD D r z.1 = future s (bits D r w) := by
  induction s generalizing w with
  | nil => exact ⟨h,rfl⟩
  | cons i s ih =>
    obtain ⟨a,b⟩ := bridge D sym diag i r w h
    simp only [List.foldl_cons,future,← b]
    exact ih _ a
end

-- Even testing only [] and [C] separates all four possible bit pairs.
theorem distinguishing (b c : Bits) :
    (∀ s, future s b = future s c) ↔ b = c := by
  constructor
  · intro h
    have a : b.1 = c.1 := h []
    have f : xor b.1 b.2 = xor c.1 c.2 := h [C]
    rw [a,Bool.xor_right_inj] at f
    exact Prod.ext a f
  · intro e; rw [e]; simp

theorem braid_alone (b c : Bits) :
    (∀ n, future (List.replicate n C) b = future (List.replicate n C) c) ↔ b = c := by
  constructor
  · intro h
    have a : b.1 = c.1 := h 0
    have f : xor b.1 b.2 = xor c.1 c.2 := h 1
    rw [a,Bool.xor_right_inj] at f
    exact Prod.ext a f
  · intro e; rw [e]; simp

theorem head (s : List Op) (b c : Bits) (e : tape s b = tape s c) : b.1 = c.1 := by
  cases s <;> exact (List.cons.inj e).1

-- Exact separation for every supplied finite word.
theorem exact (s : List Op) (b c : Bits) :
    tape s b = tape s c ↔ b.1 = c.1 ∧ ((L ∈ s ∨ C ∈ s) → b.2 = c.2) := by
  induction s generalizing b c with
  | nil => simp [tape,emit]
  | cons i s ih =>
    cases i with
    | R =>
      simp only [tape,List.cons.injEq,emit,ih,update,List.mem_cons]
      by_cases f : b.1 = c.1 <;> simp [f]
    | L =>
      simp only [tape,List.cons.injEq,emit,ih,update,List.mem_cons]
      by_cases f : b.1 = c.1 <;> simp [f] <;> grind
    | C =>
      simp only [tape,List.cons.injEq,emit,ih,update,List.mem_cons]
      by_cases f : b.1 = c.1 <;> simp [f]

-- A path-based stopping test may not secretly depend on the hidden bit.
-- A second possibility with the same first emission forces an exposure
-- in each successful route. No bound on the word length is assumed.
theorem required {X : Type} (b : X → Bits) (route : X → List Op)
    (locality : ∀ x y, tape (route x) (b x) = tape (route x) (b y) → route x = route y)
    (ok : Covers (fun x => (route x,tape (route x) (b x))) b)
    (x y : X) (same : (b x).1 = (b y).1) (diff : (b x).2 ≠ (b y).2) :
    L ∈ route x ∨ C ∈ route x := by
  apply Classical.byContradiction
  intro bad
  have e := (OwnFuture.exact (route x) (b x) (b y)).mpr ⟨same,fun h => False.elim (bad h)⟩
  exact diff (congrArg Prod.snd (ok x y (by simp only [← locality x y e,e])))

-- Direct check of the compiler's tuple representation and future classes.
open Cert_Own
def slots (i : Fin 6) : P 2 × P 2 :=
  let l := case_pairs.getD i.val []
  (l.getD 0 alg_o,l.getD 1 alg_o)
def view (i : Fin 6) := bits modelD (atomProfile 0) (slots i)
theorem emitted :
    (∀ i : Fin 6, pairD modelD (slots i).1 (slots i).2 = true ∧
      cview_16 i = (view i).1.toNat ∧
      ∀ k, (slots (mach_cm_16.apply i 0)).1 k = (pass modelD (slots i)).1 k ∧
           (slots (mach_cm_16.apply i 0)).2 k = (pass modelD (slots i)).2 k) ∧
    (∀ i j, ccls_16 i = ccls_16 j ↔ view i = view j) ∧
    (∀ i j, ccls_24 i = ccls_24 j ↔ i = j) := by decide

theorem ambiguous :
    (∀ i, (view i).1 = false → (view i).2 = true) ∧
    (∀ i, (view i).1 = true → ∃ j, (view j).1 = true ∧ (view j).2 ≠ (view i).2) := by
  decide

-- No clock or deadline. Reusing the same actor choice at a constant
-- exposed value makes that value permanent if it chooses R.
def stream (pick : Bool → Op) (b : Bits) : Nat → Bool
  | 0 => b.1
  | n+1 => stream pick (update (pick b.1) b) n

theorem trapped (pick : Bool → Op) (b : Bits) (h : pick b.1 = R) (n : Nat) :
    stream pick b n = b.1 := by
  induction n generalizing b with
  | zero => rfl
  | succ n ih => rw [stream,h]; exact ih (update R b) h

theorem selector (pick : Bool → Op) :
    Covers (fun i => stream pick (view i)) view ↔ pick true ≠ R := by
  constructor
  · intro ok bad
    have u : (view 1).1 = true := by decide
    have v : (view 2).1 = true := by decide
    have eq := ok 1 2 (funext fun n => (trapped pick _ (u.symm ▸ bad) n).trans
      (u.trans (v.symm.trans (trapped pick _ (v.symm ▸ bad) n).symm)))
    exact (by decide : view 1 ≠ view 2) eq
  · intro h i j e
    have f : (view i).1 = (view j).1 := congrFun e 0
    apply Prod.ext f
    cases a : (view i).1 with
    | false => exact (ambiguous.1 _ a).trans (ambiguous.1 _ (f.symm.trans a)).symm
    | true =>
      have t := congrFun e 1
      have b := f.symm.trans a
      simp only [stream,a,b] at t
      cases g : pick true <;> simp_all [update]

#print axioms inject
#print axioms bridge
#print axioms word
#print axioms distinguishing
#print axioms braid_alone
#print axioms head
#print axioms OwnFuture.exact
#print axioms required
#print axioms emitted
#print axioms ambiguous
#print axioms trapped
#print axioms selector
end OwnFuture
