import Std
namespace Scale

-- d is the parity of missing t. One summary per synchronous block before pooling d.
structure Block where
  m : Bool
  x : Bool
  y : Bool
  d : Bool
  deriving DecidableEq, Repr

def merge (r s : Block) : Block :=
  ⟨r.m ^^ s.m, r.x ^^ s.x, r.y ^^ s.y, r.d ^^ s.d⟩
inductive Op | a | b | delta
def act (o : Op) (s : Block) : Block :=
  match o with
  | .a => {s with x := s.x ^^ s.y ^^ s.m}
  | .b => {s with y := s.y ^^ s.x ^^ s.m}
  | .delta => ⟨s.m, s.y ^^ s.m, s.x ^^ s.m, s.d ^^ s.x ^^ s.y ^^ s.m⟩

theorem compatible (o : Op) (r s : Block) :
    act o (merge r s) = merge (act o r) (act o s) := by
  cases r; cases s; cases o <;> decide +revert

theorem inverse (o : Op) (s : Block) : act o (act o s) = s := by
  cases s; cases o <;> decide +revert

-- F18 on the three comparison bits under the active-orbit hypothesis.
def localTurn (o : Op) (c h t : Bool) : Bool × Bool × Bool :=
  match o with
  | .a => (c ^^ (h && t), h, t)
  | .b => (c, h ^^ (c && t), t)
  | .delta => (c, h, t ^^ (c && h))
def code (p : Bool × Bool × Bool) : Block :=
  ⟨true, p.1 ^^ p.2.2, p.2.1 ^^ p.2.2, !p.2.2⟩
theorem one (o : Op) (c h t : Bool)
    (active : (c && h || c && t || h && t) = true) :
    code (localTurn o c h t) = act o (code (c,h,t)) := by
  revert active; cases o <;> cases c <;> cases h <;> cases t <;> decide

-- d can include an arbitrary outside parity, left alone during probes of this block.
def inspect (s : Block) := (s.d, (act .delta s).d, (act .delta (act .a s)).d)
theorem distinguish (r s : Block) (hm : r.m = s.m) (h : inspect r = inspect s) :
    r = s := by
  revert hm h; cases r; cases s; decide +revert

def summarize : List Block → Block
 | [] => ⟨false,false,false,false⟩
 | x::xs => merge x (summarize xs)
theorem foldStep (o : Op) (xs : List Block) :
    summarize (xs.map (act o)) = act o (summarize xs) := by
  induction xs with
  | nil => cases o <;> rfl
  | cons x xs ih => simp [summarize, ih, compatible]

theorem words (w : List Op) (xs : List Block) :
    summarize (w.foldl (fun ys o => ys.map (act o)) xs) =
    w.foldl (fun s o => act o s) (summarize xs) := by
  induction w generalizing xs with
  | nil => rfl
  | cons o w ih => simp only [List.foldl_cons, ih, foldStep]

#print axioms one
#print axioms compatible
#print axioms inverse
#print axioms distinguish
#print axioms words
end Scale
