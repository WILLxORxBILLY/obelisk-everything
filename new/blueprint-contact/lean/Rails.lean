import Init
namespace Rails
set_option autoImplicit false
set_option maxRecDepth 4000
set_option maxHeartbeats 8000000
/- Adjacent-pair alternating form, integer little-endian vectors.
   Only 1 and 2 are authorized at word boundaries. -/
def swap (x : Nat) := ((x &&& 21) <<< 1) ||| ((x &&& 42) >>> 1)
def hit (x y : Nat) : Bool :=
  let z := swap x &&& y
  z.testBit 0 ^^ z.testBit 1 ^^ z.testBit 2 ^^ z.testBit 3 ^^ z.testBit 4 ^^ z.testBit 5
def turn (x y : Nat) : Nat := if hit x y then x ^^^ y else y
theorem reversible :
    ((List.range 16).all fun x => (List.range 16).all fun y =>
      turn x y < 16 && turn x (turn x y) == y) = true := by decide
def rail (b : Bool) : Nat := if b then 2 else 1
def actor (x y : Bool) : Char → Nat
  | 'x' => rail x
  | 'y' => rail y
  | '3' => 3
  | '5' => 5
  | '8' => 8
  | _ => 0
abbrev Row := Bool × Bool × Bool
def start (r : Row) := rail r.2.2
def execute (s : List Char) (r : Row) (z : Nat) :=
  s.foldl (fun v c => turn (actor r.1 r.2.1 c) v) z
def four : List Row := [(false,false,false),(false,true,false),(true,false,false),(true,true,false)]
def eight : List Row := four ++ (four.map fun r => (r.1, r.2.1,true))
def width (rows : List Row) (s : List Char) :=
  (List.range (s.length+1)).foldl (fun m i =>
    max m (rows.map (fun r => execute (s.take i) r (start r))).eraseDups.length) 0
def check (rows : List Row) (word : String) (dest : Bool → Bool → Bool → Bool) (peak : Nat) :=
  let s := word.toList
  width rows s == peak &&
    rows.all fun r =>
      let z := rail (dest r.1 r.2.1 r.2.2)
      execute s r (start r) == z && execute s.reverse r z == start r
theorem toggle : check eight "3" (fun _ _ z => !z) 2 = true := by decide
theorem add : check eight "x358x5x5x853x3" (fun x _ z => x ^^ z) 3 = true := by decide
theorem copy : check four "x35x5x3" (fun x _ _ => x) 2 = true := by decide
theorem negate : check four "x35x5x" (fun x _ _ => !x) 2 = true := by decide
theorem xorGate : check four "35x85yx5x85yx3" (fun x y _ => x ^^ y) 3 = true := by decide
theorem andGate : check four "3x5y585x5y385" (fun x y _ => x && y) 3 = true := by decide
theorem orGate : check four "xyx5x385x5y385" (fun x y _ => x || y) 3 = true := by decide

#print axioms reversible
#print axioms toggle
#print axioms add
#print axioms copy
#print axioms negate
#print axioms xorGate
#print axioms andGate
#print axioms orGate
end Rails
namespace Peak
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 3000
variable {α : Type}

def paired (a b c d : α) : Prop :=
  (a = b ∧ c = d) ∨ (a = c ∧ b = d) ∨ (a = d ∧ b = c)
def two (a b c d : α) : Prop :=
  (a=b ∨ a=c ∨ b=c) ∧ (a=b ∨ a=d ∨ b=d) ∧
  (a=c ∨ a=d ∨ c=d) ∧ (b=c ∨ b=d ∨ c=d)

/-- Four repeated experiments. The fixed-actor action is injective.
    The upper bound concerns the image on this support alone. -/
theorem update (f : α → α → α) (h : ∀ i, Function.Injective (f i))
    {a b c d i j k l : α} (ha : paired i j k l) (ht : paired a b c d)
    (p : two (f i a) (f j b) (f k c) (f l d)) :
    paired (f i a) (f j b) (f k c) (f l d) := by
  have inj : ∀ i x y, f i x = f i y → x = y := fun i _ _ e => h i e
  unfold paired at *
  unfold two at p
  grind

/- Every new wire value is a function of previously available wires.
   Allow arbitrary reuse and arbitrary fan-out for this lower bound. -/
inductive Wire : α → α → α → α → Prop
  | input {a b c d} (ok : paired a b c d) : Wire a b c d
  | step (f : α → α → α) (h : ∀ i, Function.Injective (f i))
      {a b c d i j k l} (actor : Wire i j k l) (target : Wire a b c d)
      (p : two (f i a) (f j b) (f k c) (f l d)) :
      Wire (f i a) (f j b) (f k c) (f l d)

theorem preserve {a b c d : α} (w : Wire a b c d) : paired a b c d := by
  induction w with
  | input ok => exact ok
  | step f h _ _ p ia it => exact update f h ia it p

theorem repeated {a b : α} (w : Wire a b b b) : a = b := by
  have p := preserve w
  unfold paired at p
  grind

theorem rect (x y : α) : Wire x x y y ∧ Wire x y x y :=
  ⟨.input (.inl ⟨rfl,rfl⟩), .input (.inr (.inl ⟨rfl,rfl⟩))⟩

/-- Left {1,2} crossed with right {2,4}. On standard fresh leaves,
    one point succeeds. A status rail in this order is impossible. -/
theorem hits : Rails.hit 1 2 ∧ ¬Rails.hit 1 4 ∧ ¬Rails.hit 2 2 ∧ ¬Rails.hit 2 4 := by decide
theorem status : ¬ Wire (2 : Nat) 1 1 1 := by
  intro h
  have x := repeated h
  contradiction
#print axioms update
#print axioms preserve
#print axioms hits
#print axioms status
end Peak

namespace Contact
set_option maxRecDepth 4000
set_option maxHeartbeats 8000000
/- After alias inlining, every direct endpoint is either an installed
   name or a new identity occurring at a fixed allocation position.
   Dynamic expression validity can suppress a result, but cannot change
   a successful allocation's identity to another installed name. -/
inductive Line (ρ : Type) where
  | base (p q : Nat) (ok : ρ → Bool)
  | compose (a b : Line ρ)
def attempt {ρ : Type} (s : ρ) : Line ρ → Option (Nat × Nat)
  | .base p q ok => if ok s && p != q then some (p,q) else none
  | .compose a b => do
      let x ← attempt s a
      let y ← attempt s b
      if x.2 == y.1 && x.1 != y.2 then some (x.1,y.2) else none
def ends {ρ : Type} : Line ρ → Nat × Nat
  | .base p q _ => (p,q)
  | .compose a b => ((ends a).1,(ends b).2)
theorem static {ρ : Type} (s : ρ) (e : Line ρ) {v : Nat × Nat}
    (h : attempt s e = some v) : ends e = v := by
  induction e generalizing v with
  | base p q ok =>
    simp only [attempt] at h
    split at h <;> simp_all [ends]
  | compose a b l r =>
    cases p : attempt s a with
    | none => simp [attempt,p] at h
    | some i =>
      cases q : attempt s b with
      | none => simp [attempt,p,q] at h
      | some j =>
        simp [attempt,p,q] at h
        simp [ends,l p,r q,h]
theorem obstruction {ρ : Type} (s t : ρ) (e : Line ρ) {p q : Nat × Nat}
    (h : attempt s e = some p) (k : attempt t e = some q) : p = q :=
  (static s e h).symm.trans (static t e k)

open Rails
def tap (control target : Bool) : Nat :=
  execute "x358x5x5x853x3".toList (control,false,target) (rail target)
theorem tapWord (control target : Bool) : tap control target = rail (control ^^ target) := by
  cases control <;> cases target <;> decide

def response (a : Nat) (state : Nat → Bool) (i : Nat) :=
  decide (a = i) ^^ state i
theorem wired (a : Nat) (state : Nat → Bool) (i : Nat) :
    tap (decide (a=i)) (state i) = rail (response a state i) := tapWord _ _
theorem engage (a : Nat) (state : Nat → Bool) :
    response a state a = !(state a) ∧
    ∀ i, i ≠ a → response a state i = state i := by
  simp only [response]
  constructor
  · simp
  · intro i ne
    simp [Ne.symm ne]
theorem restore (a : Nat) (state : Nat → Bool) :
    response a (response a state) = state := by
  funext i
  simp [response]

#print axioms static
#print axioms obstruction
#print axioms tapWord
#print axioms wired
#print axioms engage
#print axioms restore
end Contact
