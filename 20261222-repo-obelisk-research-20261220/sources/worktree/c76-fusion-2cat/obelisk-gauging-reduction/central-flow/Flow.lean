import Obelisk.Recovery
import ObeliskV6.Bridges.CosetTransport

/- Closed path semantics of oriented dual pairs in the two-site free boundary.
   The proof uses a larger class of paths and matchings than the typed planar ones.
   No bound on list length, nesting, coefficients or number of vacuum cuts. -/
namespace Cups
open ObeliskV6.Bridges
open QuaternionClass (Q mul x y)
set_option maxHeartbeats 10000000
set_option maxRecDepth 8000

def X (g : Q) := x g == 1
def Y (g : Q) := y g == 1
def inv (g : Q) := mul (mul g g) g
def phase (t e : Bool) (g a : Q) := t && e && X g && X a
theorem multiplier : ∀ t l p e g a, CosetTransport.B t l (p ^^ e) g a % 4 =
    (CosetTransport.B t l p g a + 2 * (phase t e g a).toNat) % 4 := by
  have h : ∀ t e g a, CosetTransport.factor t e g a =
      2 * (phase t e g a).toNat := by decide +kernel
  intro t l p e g a
  rw [CosetTransport.multiplier,h]
theorem regular_action : ∀ t e g h a,
    (phase t e h a ^^ phase t e g (mul h a)) =
    (phase t e g h ^^ phase t e (mul g h) a) := by decide +kernel

-- A free arrow retains its original index on dualization.
structure Wire where
  a : Q
  e : Bool
  rev : Bool
  deriving DecidableEq
def dual (z : Wire) : Wire := ⟨z.a,z.e,!z.rev⟩
def src (z : Wire) := Y z.a ^^ (z.rev && z.e)
def dst (z : Wire) := src z ^^ z.e
def act (g : Q) (z : Wire) : Wire := ⟨mul g z.a,z.e,z.rev⟩
theorem reverse_wire (z : Wire) :
    src (dual z) = dst z ∧ dst (dual z) = src z ∧ dual (dual z) = z := by
  rcases z with ⟨a,e,d⟩
  exact (by decide +kernel : ∀ a e d, src (dual ⟨a,e,d⟩) = dst ⟨a,e,d⟩ ∧
    dst (dual ⟨a,e,d⟩) = src ⟨a,e,d⟩ ∧ dual (dual ⟨a,e,d⟩) = ⟨a,e,d⟩) a e d
theorem natural_wire (g : Q) (z : Wire) :
    act g (dual z) = dual (act g z) ∧ src (act g z) = (src z ^^ Y g) ∧
    dst (act g z) = (dst z ^^ Y g) := by
  rcases z with ⟨a,e,d⟩
  exact (by decide +kernel : ∀ g a e d, act g (dual ⟨a,e,d⟩) = dual (act g ⟨a,e,d⟩) ∧
      src (act g ⟨a,e,d⟩) = (src ⟨a,e,d⟩ ^^ Y g) ∧
      dst (act g ⟨a,e,d⟩) = (dst ⟨a,e,d⟩ ^^ Y g)) g a e d

abbrev Path := List Wire
def move (g : Q) (w : Path) := w.map (act g)
def star (w : Path) := w.reverse.map dual
def par (f : Q → Bool) : Path → Bool
  | [] => false
  | z::w => (z.e && f z.a) ^^ par f w
def Closed (w : Path) := par (fun _ => true) w = false
inductive Walk : Bool → Path → Bool → Prop where
  | empty (p) : Walk p [] p
  | step (z : Wire) {w q} : Walk (dst z) w q → Walk (src z) (z::w) q
theorem boundary {p q : Bool} {w} (h : Walk p w q) :
    par (fun _ => true) w = (p ^^ q) := by
  induction h with
  | empty p => simp [par]
  | @step z w q _ ih =>
    rw [par,ih]
    unfold dst
    exact (by decide +kernel : ∀ a b c : Bool,
      ((a && true) ^^ ((b ^^ a) ^^ c)) = (b ^^ c)) _ _ _
theorem loop {p w} (h : Walk p w p) : Closed w := by
  unfold Closed
  rw [boundary h,Bool.xor_self]

def Same (u v : Path) := ∀ f, par f u = par f v
theorem cat (f : Q → Bool) (u v : Path) :
    par f (u++v) = (par f u ^^ par f v) := by
  induction u with
  | nil => simp [par]
  | cons z u ih => simp only [List.cons_append,par,ih,Bool.xor_assoc]
theorem rev (w : Path) : Same (star w) w := by
  intro f
  induction w with
  | nil => rfl
  | cons z w ih =>
    unfold star at *
    rw [List.reverse_cons,List.map_append,cat,ih]
    simp [par,dual,Bool.xor_comm]
theorem slide (f : Q → Bool) (g : Q) (w : Path) :
    par f (move g w) = par (fun a => f (mul g a)) w := by
  induction w with
  | nil => rfl
  | cons z w ih =>
    unfold move at *
    simp only [List.map_cons,par,ih,act]
theorem preserves (g : Q) (w : Path) (h : Closed w) : Closed (move g w) := by
  unfold Closed; rw [slide]; exact h
theorem comp (g h : Q) (w : Path) : move g (move h w) = move (mul g h) w := by
  have r : ∀ z, act g (act h z) = act (mul g h) z := by
    intro z; simp [act,QuaternionClass.mul_assoc]
  simp [move,List.map_map,Function.comp_def,r]
theorem neutral (w : Path) : move 0 w = w := by
  have r : act 0 = id := by
    funext z
    simp [act,(QuaternionClass.one_mul z.a).1]
  simp [move,r]

-- Bare diagrams are closed under context, adjoints, tensor product,
-- bending whole words, and finite composition. Cyclic shifts are allowed too.
inductive Bare : Path → Path → Prop where
  | wire (w) : Bare w w
  | cup (w) : Bare [] (w ++ star w)
  | cap (w) : Bare (star w ++ w) []
  | rotate (u v) : Bare (u++v) (v++u)
  | reflect (w) : Bare w (star w)
  | tensor {u v a b} : Bare u v → Bare a b → Bare (u++a) (v++b)
  | turn {u v} : Bare u v → Bare (star v) (star u)
  | adj {u v} : Bare u v → Bare v u
  | seq {u v w} : Bare u v → Bare v w → Bare u w

theorem conserved {u v} (b : Bare u v) : Same u v := by
  intro f
  induction b with
  | wire => rfl
  | cup w => rw [cat,rev w f,Bool.xor_self]; rfl
  | cap w => rw [cat,rev w f,Bool.xor_self]; rfl
  | rotate u v => rw [cat,cat,Bool.xor_comm]
  | reflect w => exact (rev w f).symm
  | tensor _ _ ih ik => rw [cat,cat,ih,ik]
  | @turn u v _ ih => rw [rev v f,rev u f,ih]
  | adj _ ih => exact ih.symm
  | seq _ _ ih ik => exact ih.trans ik

-- The sign of a whole invariant-space cut.
def charge (g : Q) (w : Path) := X g && par X w
def localBits (t : Bool) (g : Q) : Path → Bool
  | [] => false
  | z::w => phase t z.e g z.a ^^ localBits t g w
theorem factor (t : Bool) (g : Q) (w : Path) :
    localBits t g w = (t && charge g w) := by
  induction w with
  | nil => simp [localBits,charge,par]
  | cons z w ih =>
    rw [localBits,ih]
    unfold phase charge
    rw [par]
    exact (by decide +kernel : ∀ t e g a b : Bool,
      ((t && e && g && a) ^^ (t && (g && b))) = (t && (g && ((e && a) ^^ b)))) _ _ _ _ _
theorem shifted (h : Q) (w : Path) :
    par X (move h w) = ((X h && par (fun _ => true) w) ^^ par X w) := by
  have add : ∀ a b, X (mul a b) = (X a ^^ X b) := by decide +kernel
  induction w with
  | nil => simp [move,par]
  | cons z w ih =>
    unfold move at *
    simp only [List.map_cons,par,act,ih,add]
    exact (by decide +kernel : ∀ e h a b c : Bool,
      ((e && (h ^^ a)) ^^ ((h && b) ^^ c)) =
      ((h && ((e && true) ^^ b)) ^^ ((e && a) ^^ c))) _ _ _ _ _
theorem cocycle (g h : Q) {w : Path} (hw : Closed w) :
    charge (mul g h) w = (charge h w ^^ charge g (move h w)) := by
  have add : ∀ a b, X (mul a b) = (X a ^^ X b) := by decide +kernel
  unfold charge
  unfold Closed at hw
  rw [shifted,hw,add]
  exact (by decide +kernel : ∀ a b c : Bool,
    ((a ^^ b) && c) = ((b && c) ^^ (a && ((b && false) ^^ c)))) _ _ _

-- Numerical parity, not a permutation assumption. A sign cannot be left
-- behind on any return even if the individual matched pairs change.
def tag (g a : Q) := X g && X a && (a.val >= 4)
theorem halves (g : Q) (w : Path) :
    charge g w = (par (tag g) w ^^ par (tag g) (move g (move g w))) := by
  have z : ∀ g a, (X g && X a) = (tag g a ^^ tag g (mul g (mul g a))) := by decide +kernel
  induction w with
  | nil => simp [charge,par,move]
  | cons u w ih =>
    unfold move charge at *
    simp only [par,List.map_cons,act]
    exact (by decide +kernel : ∀ i j e a b c d p : Bool,
      (i && j) = (a ^^ b) → (i && p) = (c ^^ d) →
      (i && ((e && j) ^^ p)) = (((e && a) ^^ c) ^^ ((e && b) ^^ d)))
      _ _ _ _ _ _ _ _ (z g u.a) ih
theorem fixed_sign (g : Q) (w : Path) (h : Same (move g w) w) :
    charge g w = false := by
  have r : par (tag g) (move g (move g w)) = par (tag g) (move g w) := by
    rw [slide,slide (tag g) g w]; exact h _
  rw [halves,r,h _,Bool.xor_self]


theorem moved {u v} (s : Same u v) (g : Q) : Same (move g u) (move g v) := by
  intro f
  rw [slide,slide,s _]
theorem undo (g : Q) (w : Path) : move (inv g) (move g w) = w := by
  rw [comp,(by decide +kernel : ∀ g, mul (inv g) g = 0) g,neutral]
theorem unique_sign (g h : Q) {w} (hw : Closed w)
    (s : Same (move g w) (move h w)) : charge g w = charge h w := by
  have p := moved s (inv h)
  rw [undo,comp] at p
  have q := fixed_sign _ _ p
  have r := cocycle (inv h) h hw
  rw [(by decide +kernel : ∀ a, mul (inv a) a = 0) h] at r
  rw [cocycle _ _ hw] at q
  have c : charge (inv h) (move g w) = charge (inv h) (move h w) := by
    unfold charge; rw [s X]
  rw [c] at q
  have z : charge 0 w = false := rfl
  rw [z] at r
  exact (by decide +kernel : ∀ a b c : Bool, (a ^^ c) = false →
    false = (b ^^ c) → a = b) _ _ _ q r

-- A sign choice on each orbit of parity profiles, made once for all diagrams.
def orbit (u v : Path) := ∃ g, Same (move g u) v
theorem refl (w : Path) : orbit w w := ⟨0,by rw [neutral]; exact fun _ => rfl⟩
theorem back {u v} (h : orbit u v) : orbit v u := by
  obtain ⟨g,p⟩ := h
  have k := moved p (inv g)
  rw [undo] at k
  exact ⟨inv g,fun f => (k f).symm⟩
theorem chain {u v w} (p : orbit u v) (q : orbit v w) : orbit u w := by
  obtain ⟨g,h⟩ := p
  obtain ⟨a,b⟩ := q
  refine ⟨mul a g,?_⟩
  rw [← comp]
  exact fun f => (moved h a f).trans (b f)
theorem orbits {u v} (h : orbit u v) : orbit u = orbit v := by
  funext w
  exact propext ⟨chain (back h),chain h⟩
noncomputable def root (w : Path) := Classical.epsilon (orbit w)
theorem rooted (w : Path) : orbit w (root w) := Classical.epsilon_spec (Exists.intro w (refl w))
noncomputable def gauge (w : Path) := charge (Classical.choose (rooted w)) w

theorem switch {u v} (g : Q) (hu : Closed u) (h : Same (move g u) v) :
    gauge u = (charge g u ^^ gauge v) := by
  let a := Classical.choose (rooted v)
  have z : root u = root v := congrArg Classical.epsilon (orbits ⟨g,h⟩)
  have k : Same (move (mul a g) u) (root u) := by
    rw [← comp,z]
    exact fun f => (moved h a f).trans (Classical.choose_spec (rooted v) f)
  have p : gauge u = charge (mul a g) u :=
    unique_sign _ _ hu (fun f => (Classical.choose_spec (rooted u) f).trans (k f).symm)
  rw [p,cocycle a g hu]
  have q : charge a (move g u) = gauge v := by
    change (X a && par X (move g u)) = (X a && par X v)
    rw [h X]
  rw [q]

theorem no_change {u v} (hu : Closed u) (h : Same u v) : gauge u = gauge v := by
  have s := switch (v:=v) 0 hu (by rw [neutral]; exact h)
  rw [show charge 0 u = false from rfl,Bool.false_xor] at s
  exact s

-- Tensoring bare maps, taking mates and adding further cuts are all
-- permitted. A cut acts on the entire current boundary circle.
inductive History : Path → Path → Bool → Prop where
  | bare {u v} : Bare u v → History u v false
  | cut (g : Q) (w : Path) : History w (move g w) (localBits true g w)
  | seq {u v w b c} : History u v b → History v w c → History u w (b ^^ c)
  | adj {u v b} : History u v b → History v u b
theorem ends {u v b} (h : History u v b) : Closed u ↔ Closed v := by
  induction h with
  | bare e => unfold Closed; rw [conserved e _]
  | cut g w => unfold Closed; rw [slide]
  | seq _ _ ih ik => exact ih.trans ik
  | adj _ ih => exact ih.symm

theorem all_paths {u v b} (h : History u v b) (hu : Closed u) :
    b = (gauge u ^^ gauge v) := by
  induction h with
  | bare e => rw [no_change hu (conserved e),Bool.xor_self]
  | cut g w =>
    have s := switch (v:=move g w) g hu (fun _ => rfl)
    rw [factor,s]
    simp
  | seq e _ ih ik =>
    rw [ih hu,ik ((ends e).mp hu)]
    simp
  | adj e ih => rw [ih ((ends e).mpr hu),Bool.xor_comm]
theorem obstruction {w b} (hw : Closed w) (h : History w w b) : b = false := by
  rw [all_paths h hw,Bool.xor_self]
theorem no_vacuum_witness {b} (h : History [] [] b) : b = false :=
  obstruction (w:=[]) (by rfl) h

-- An entry of an arbitrary finite linear combination of histories. Int
-- gives cleared denominators. The individual sign result is coefficient-free.
def sign (b : Bool) : Int := if b then -1 else 1

def Recover {Y : Type} (r : Bool → Y) :=
  ∃ f : {y // ∃ x, r x = y} → Bool, ∀ x, f ⟨r x,x,rfl⟩ = x

-- The split acts on R R | R* R*. Insert a, a* around b, c*.
-- After the independent transports remove the middle pair, then trace.
-- The output fixes b, c exactly when b = ga and c = ha.
def outer (a b c : Q) : Path :=
  [⟨a,Y a ^^ Y b,false⟩,⟨b,Y b ^^ Y a,false⟩,⟨c,Y c ^^ Y a,true⟩,⟨a,Y a ^^ Y b,true⟩]
def half (a b : Q) : Path := [⟨a,Y a ^^ Y b,false⟩,⟨b,Y b ^^ Y a,false⟩]
def core (a b c : Q) : Path := [⟨b,Y b ^^ Y a,false⟩,⟨c,Y c ^^ Y a,true⟩]
theorem outer_cup (a b c : Q) : Bare (core a b c) (outer a b c) := by
  let w : Path := [⟨a,Y a ^^ Y b,false⟩]
  have e := Bare.tensor (Bare.wire (core a b c)) (Bare.cup (star w))
  rw [List.append_nil] at e
  exact Bare.seq e (Bare.rotate (core a b c ++ star w) w)

def good (g h : Q) := (Y g == Y h) && (mul g g == mul h h)
def cutEntry (t : Bool) (a g h : Q) : Int :=
  let b := mul g a
  let c := mul h a
  if Y g = Y h ∧ mul g b = mul h c then
    sign (localBits t g (half a b) ^^ localBits t h (star (half a c)))
  else 0
def reduced (t : Bool) (g h : Q) : Int :=
  if good g h then sign (t && Y g && (X g ^^ X h)) else 0
theorem closes (t : Bool) (a g h : Q) : cutEntry t a g h = reduced t g h := by
  exact (by decide +kernel : ∀ t a g h, cutEntry t a g h = reduced t g h) t a g h
def sumQ (f : Q → Int) := ((List.finRange 8).map f).sum
def raw (t : Bool) := sumQ fun a => sumQ fun g => sumQ fun h => cutEntry t a g h
def splitTrace (t : Bool) := raw t / 32
theorem size_group :
    ((List.finRange 8).map (fun g => ((List.finRange 8).filter
      fun h => Y g == Y h).length)).sum = 32 := by decide +kernel
theorem count (t : Bool) : raw t = if t then 64 else 192 := by
  simp only [raw,closes]
  cases t <;> decide +kernel
theorem answer (t : Bool) : splitTrace t = if t then 2 else 6 := by
  rw [splitTrace,count]; cases t <;> decide +kernel

-- Certify the full trace conditions before eliminating b,c. No matching
-- label or endomorphism is used in this four-wire operation.
def matchCut (a b c g h : Q) :=
  (Y b == Y c) && (Y g == Y h) && (mul g b == mul h c) &&
    (mul g a == b) && (mul h a == c)
theorem forced_indices (a b c g h : Q) :
    matchCut a b c g h = true ↔ b = mul g a ∧ c = mul h a ∧ good g h = true := by
  have yy : ∀ g h a, Y g = Y h → Y (mul g a) = Y (mul h a) := by decide +kernel
  have sq : ∀ g h a, mul g (mul g a) = mul h (mul h a) ↔ mul g g = mul h h := by
    decide +kernel
  simp only [matchCut,good,Bool.and_eq_true,beq_iff_eq]
  constructor
  · rintro ⟨⟨⟨⟨_,r⟩,p⟩,u⟩,v⟩
    subst b; subst c
    exact ⟨rfl,rfl,r,(sq _ _ _).mp p⟩
  · rintro ⟨rfl,rfl,r,p⟩
    exact ⟨⟨⟨⟨yy _ _ _ r,r⟩,(sq _ _ _).mpr p⟩,rfl⟩,rfl⟩

theorem typed_half (a b : Q) : Walk (Y a) (half a b) (Y a) := by
  have r : ∀ a b : Q,
      dst ⟨a,Y a ^^ Y b,false⟩ = src ⟨b,Y b ^^ Y a,false⟩ ∧
      dst ⟨b,Y b ^^ Y a,false⟩ = Y a := by decide +kernel
  have k := Walk.step ⟨b,Y b ^^ Y a,false⟩ (Walk.empty _)
  rw [(r a b).2,← (r a b).1] at k
  have m := Walk.step ⟨a,Y a ^^ Y b,false⟩ k
  simpa only [half,src,Bool.false_and,Bool.xor_false] using m
theorem split_input {a b c : Q} (h : Y b = Y c) :
    outer a b c = half a b ++ star (half a c) := by
  change [_,_,_,(⟨a,Y a ^^ Y b,true⟩ : Wire)] =
    [_,_,_,(⟨a,Y a ^^ Y c,true⟩ : Wire)]
  rw [h]; rfl
theorem inner_cap {a b c g h : Q} (ok : matchCut a b c g h = true) :
    Bare (move g (half a b) ++ move h (star (half a c))) (core a b c) := by
  simp only [matchCut,Bool.and_eq_true,beq_iff_eq] at ok
  obtain ⟨⟨⟨⟨e,_⟩,q⟩,r⟩,s⟩ := ok
  let w : Path := [⟨mul g b,Y b ^^ Y a,false⟩]
  let l : Path := [⟨b,Y b ^^ Y a,false⟩]
  let k : Path := [⟨c,Y c ^^ Y a,true⟩]
  have f := Bare.tensor (Bare.wire l) (Bare.tensor (Bare.adj (Bare.cup w)) (Bare.wire k))
  simp only [move,half,star,List.reverse_cons,List.reverse_nil,
    List.map_cons,List.map_nil,List.cons_append,List.nil_append,dual,act,Bool.not_false,
    r,s,← q,← e,Bool.xor_comm (Y a) (Y b),core] 
  unfold l k w star dual at f
  rw [← e] at f; exact f
theorem live_split : matchCut 0 2 3 2 3 = true ∧
    cutEntry false 0 2 3 = 1 ∧ cutEntry true 0 2 3 = -1 := by decide +kernel

end Cups

/- Extension of the frozen Cups calculation above. Labels are group elements
   on the route from the outermost induced summand to a seed. Horizontal
   juxtaposition concatenates the leaf lists. One tag around a composite
   prefixes the same group element to every leaf of that summand. -/
namespace Tower
open Cups
open ObeliskV6.Bridges.QuaternionClass (Q mul mul_assoc one_mul)
set_option maxHeartbeats 12000000
set_option maxRecDepth 8000

def val : List Q → Q
  | [] => 0
  | g::s => mul g (val s)
def debt : List Q → Bool
  | [] => false
  | g::s => (X g && X (val s)) ^^ debt s
def merge (g : Q) : List Q → List Q
  | [] => [g]
  | h::s => mul g h :: s
theorem merge_val (g : Q) (s : List Q) : val (merge g s) = mul g (val s) := by
  cases s with
  | nil => rfl
  | cons h s => exact mul_assoc _ _ _
theorem merge_debt (g : Q) (s : List Q) :
    debt (g::s) = ((X g && X (s.headD 0)) ^^ debt (merge g s)) := by
  cases s with
  | nil => simp [debt,merge,show X 0 = false from rfl]
  | cons h s =>
    have hx : ∀ a b, X (mul a b) = (X a ^^ X b) := by decide +kernel
    simp only [debt,val,merge,List.headD_cons,hx]
    exact (by decide +kernel : ∀ g h k d : Bool,
      ((g && (h ^^ k)) ^^ ((h && k) ^^ d)) =
      ((g && h) ^^ (((g ^^ h) && k) ^^ d))) _ _ _ _

structure Leaf where
  tags : List Q
  e : Bool
  rev : Bool
abbrev Forest := List Leaf
def flatten (u : Forest) : Path := u.map fun z => ⟨val z.tags,z.e,z.rev⟩
def push (g : Q) (u : Forest) : Forest := u.map fun z => { z with tags := g::z.tags }
def eps (g : Q) (u : Forest) : Forest := u.map fun z => { z with tags := merge g z.tags }
def eta := push 0
def mate (u : Forest) : Forest := u.reverse.map fun z => { z with rev := !z.rev }
def cost : Forest → Bool
  | [] => false
  | z::u => (z.e && debt z.tags) ^^ cost u
def exponent (t : Bool) (g : Q) : Forest → Bool
  | [] => false
  | z::u => phase t z.e g (z.tags.headD 0) ^^ exponent t g u

theorem tag_flat (g : Q) (u : Forest) : flatten (push g u) = move g (flatten u) := by
  simp only [flatten,push,move,List.map_map]
  rfl
theorem eps_flat (g : Q) (u : Forest) : flatten (eps g u) = move g (flatten u) := by
  simp only [flatten,eps,move,List.map_map,Function.comp_def,merge_val,act]
theorem tag_cost (g : Q) (u : Forest) :
    cost (push g u) = (localBits true g (flatten u) ^^ cost u) := by
  induction u with
  | nil => rfl
  | cons z u ih =>
    unfold push flatten at *
    simp only [List.map_cons,cost,debt,ih,localBits,phase]
    exact (by decide +kernel : ∀ e g a d p q : Bool,
      ((e && ((g && a) ^^ d)) ^^ (p ^^ q)) =
      (((true && e && g && a) ^^ p) ^^ ((e && d) ^^ q))) _ _ _ _ _ _
theorem eps_cost (g : Q) (u : Forest) :
    cost (push g u) = (exponent true g u ^^ cost (eps g u)) := by
  induction u with
  | nil => rfl
  | cons z u ih =>
    unfold push eps at *
    simp only [List.map_cons,cost,merge_debt,ih,exponent,phase]
    exact (by decide +kernel : ∀ e g a d p q : Bool,
      ((e && ((g && a) ^^ d)) ^^ (p ^^ q)) =
      (((true && e && g && a) ^^ p) ^^ ((e && d) ^^ q))) _ _ _ _ _ _
theorem no_twist (g : Q) (u : Forest) : exponent false g u = false := by
  induction u with
  | nil => rfl
  | cons z u ih => simp [exponent,phase,ih]
theorem offset_phase (t : Bool) (g h : Q) (u : Forest) :
    exponent t g (push h u) =
      phase t (par (fun _ => true) (flatten u)) g h := by
  induction u with
  | nil => simp [push,exponent,flatten,par,phase]
  | cons z u ih =>
    unfold push flatten at *
    simp only [List.map_cons,exponent,ih,par,List.headD_cons,phase]
    exact (by decide +kernel : ∀ t e g h f : Bool,
      ((t && e && g && h) ^^ (t && f && g && h)) =
      (t && ((e && true) ^^ f) && g && h)) _ _ _ _ _
theorem eta_flat (u : Forest) : flatten (eta u) = flatten u := by
  rw [eta,tag_flat,neutral]
theorem eta_cost (u : Forest) : cost (eta u) = cost u := by
  rw [eta,tag_cost,factor,show charge 0 (flatten u) = false from rfl]
  simp
theorem tensor_cost (u v : Forest) : cost (u++v) = (cost u ^^ cost v) := by
  induction u with
  | nil => simp [cost]
  | cons z u ih => simp only [List.cons_append,cost,ih,Bool.xor_assoc]
theorem tensor_flat (u v : Forest) : flatten (u++v) = flatten u ++ flatten v :=
  List.map_append
theorem mate_cost (u : Forest) : cost (mate u) = cost u := by
  induction u with
  | nil => rfl
  | cons z u ih =>
    unfold mate at *
    rw [List.reverse_cons,List.map_append,tensor_cost,ih]
    simp [cost,Bool.xor_comm]
theorem mate_flat (u : Forest) : flatten (mate u) = star (flatten u) := by
  simp only [flatten,mate,star,List.map_reverse,List.map_map]
  rfl

-- The first triangle acts on a free summand g. The second acts on a
-- restricted equivariant word (all its leaves carry a top tag).
def Ready (u : Forest) := ∀ z ∈ u, z.tags ≠ []
theorem triangle_free (g : Q) (u : Forest) (t : Bool) :
    eps g (eta u) = push g u ∧ exponent t g (eta u) = false := by
  constructor
  · simp only [eta,eps,push,List.map_map,Function.comp_def,merge,(one_mul g).2]
  · rw [eta,offset_phase]; simp [phase,show X 0 = false from rfl]
theorem triangle_restrict (u : Forest) (h : Ready u) (t : Bool) :
    eps 0 u = u ∧ exponent t 0 u = false := by
  induction u with
  | nil => exact ⟨rfl,rfl⟩
  | cons z u ih =>
    obtain ⟨p,q⟩ := ih (fun a ha => h a (by simp [ha]))
    have s : z.tags ≠ [] := h z (by simp)
    have k : merge 0 z.tags = z.tags := by
      cases b : z.tags with
      | nil => exact False.elim (s b)
      | cons g l => simp [merge,(one_mul g).1]
    unfold eps at *
    simp [p,k,exponent,phase,show X 0 = false from rfl,q]

-- Use a superset of well-typed diagrams. A term is a nonzero matrix
-- summand before summation. Arbitrary tag-free slot maps are allowed.
def Plain (u : Forest) := ∀ z ∈ u, z.tags = []
def total (u : Forest) := par (fun _ => true) (flatten u)
theorem plain_values {u : Forest} (p : Plain u) :
    cost u = false ∧ ∀ f, par f (flatten u) = (total u && f 0) := by
  induction u with
  | nil => simp [total,cost,par,flatten]
  | cons z u ih =>
    obtain ⟨a,b⟩ := ih (fun x hx => p x (by simp [hx]))
    have s := p z (by simp)
    constructor
    · simp [cost,s,debt,a]
    · intro f
      change ((z.e && f (val z.tags)) ^^ par f (flatten u)) =
        (((z.e && true) ^^ total u) && f 0)
      rw [s,b f]
      exact (by decide +kernel : ∀ e u y : Bool,
        ((e && y) ^^ (u && y)) = (((e && true) ^^ u) && y)) _ _ _

inductive Generated : Forest → Forest → Bool → Prop where
  | wire (u) : Generated u u false
  | base {u v} : Plain u → Plain v → total u = total v → Generated u v false
  | unit (u) : Generated u (eta u) false
  | counit (g u) : Generated (push g u) (eps g u) (exponent true g u)
  | induce (g) {u v b} : Generated u v b → Generated (push g u) (push g v) b
  | cup (u) : Generated [] (u ++ mate u) false
  | cap (u) : Generated (mate u ++ u) [] false
  | rotate (u v) : Generated (u++v) (v++u) false
  | reflect (u) : Generated u (mate u) false
  | tensor {u v a d b c} : Generated u v b → Generated a d c → Generated (u++a) (v++d) (b ^^ c)
  | turn {u v b} : Generated u v b → Generated (mate v) (mate u) b
  | adj {u v b} : Generated u v b → Generated v u b
  | seq {u v w b c} : Generated u v b → Generated v w c → Generated u w (b ^^ c)

theorem flattening {u v b} (p : Generated u v b) :
    Same (flatten u) (flatten v) ∧ b = (cost u ^^ cost v) := by
  induction p with
  | wire => exact ⟨fun _ => rfl,by simp⟩
  | base p q e =>
    obtain ⟨a,b⟩ := plain_values p
    obtain ⟨c,d⟩ := plain_values q
    exact ⟨fun f => by rw [b,d,e],by rw [a,c]; rfl⟩
  | unit u => rw [eta_flat,eta_cost]; exact ⟨fun _ => rfl,by simp⟩
  | counit g u =>
    rw [tag_flat,eps_flat,eps_cost]
    exact ⟨fun _ => rfl,by simp⟩
  | @induce g u v b _ ih =>
    rw [tag_flat,tag_flat,tag_cost,tag_cost]
    refine ⟨moved ih.1 g,?_⟩
    have e : localBits true g (flatten u) = localBits true g (flatten v) := by
      rw [factor,factor]; unfold charge; rw [ih.1 X]
    rw [e,ih.2]
    exact (by decide +kernel : ∀ a b c : Bool, (b ^^ c) = ((a ^^ b) ^^ (a ^^ c))) _ _ _
  | cup u =>
    rw [tensor_flat,mate_flat,tensor_cost,mate_cost]
    exact ⟨conserved (.cup _),by simp [cost]⟩
  | cap u =>
    rw [tensor_flat,mate_flat,tensor_cost,mate_cost]
    exact ⟨conserved (.cap _),by simp [cost]⟩
  | rotate u v =>
    rw [tensor_flat,tensor_flat,tensor_cost,tensor_cost]
    exact ⟨conserved (.rotate _ _),by rw [Bool.xor_comm (cost v) (cost u)]; simp⟩
  | reflect u =>
    rw [mate_flat,mate_cost]
    exact ⟨conserved (.reflect _),by simp⟩
  | tensor _ _ ih ik =>
    rw [tensor_flat,tensor_flat,tensor_cost,tensor_cost,ih.2,ik.2]
    exact ⟨fun f => by rw [cat,cat,ih.1 f,ik.1 f],(by decide +kernel :
      ∀ a b c d : Bool, ((a ^^ b) ^^ (c ^^ d)) = ((a ^^ c) ^^ (b ^^ d))) _ _ _ _⟩
  | turn _ ih =>
    rw [mate_flat,mate_flat,mate_cost,mate_cost]
    exact ⟨fun f => by rw [rev _ f,rev _ f,ih.1 f],by rw [ih.2,Bool.xor_comm]⟩
  | adj _ ih => exact ⟨fun f => (ih.1 f).symm,by rw [ih.2,Bool.xor_comm]⟩
  | seq _ _ ih ik =>
    exact ⟨fun f => (ih.1 f).trans (ik.1 f),by rw [ih.2,ik.2]; simp⟩

-- Whole-circle vacuum projectors can be interspersed arbitrarily. This
-- is deliberately distinct from independently projecting two subwords.
inductive Run : Forest → Forest → Bool → Prop where
  | gate {u v b} : Generated u v b → Run u v b
  | vacuum (g u) : Run u (eps g u) (exponent true g u)
  | seq {u v w a b} : Run u v a → Run v w b → Run u w (a ^^ b)
  | adj {u v b} : Run u v b → Run v u b

noncomputable def correction (u : Forest) := cost u ^^ gauge (flatten u)
theorem endpoints {u v b} (r : Run u v b) :
    (Closed (flatten u) ↔ Closed (flatten v)) ∧
    (Closed (flatten u) → b = (correction u ^^ correction v)) := by
  induction r with
  | gate p =>
    obtain ⟨s,e⟩ := flattening p
    refine ⟨by unfold Closed; rw [s _],fun h => ?_⟩
    unfold correction
    rw [e,no_change h s]
    exact (by decide +kernel : ∀ a b c : Bool, (a ^^ b) = ((a ^^ c) ^^ (b ^^ c))) _ _ _
  | vacuum g u =>
    refine ⟨by unfold Closed; rw [eps_flat,slide],fun h => ?_⟩
    have m := all_paths (.cut g (flatten u)) h
    have k := eps_cost g u
    rw [tag_cost,m] at k
    unfold correction
    rw [eps_flat]
    exact (by decide +kernel : ∀ a b c d e : Bool,
      ((a ^^ b) ^^ c) = (d ^^ e) → d = ((c ^^ a) ^^ (e ^^ b))) _ _ _ _ _ k
  | seq _ _ ih ik =>
    refine ⟨ih.1.trans ik.1,fun h => ?_⟩
    rw [ih.2 h,ik.2 (ih.1.mp h)]; simp
  | adj _ ih =>
    refine ⟨ih.1.symm,fun h => ?_⟩
    rw [ih.2 (ih.1.mpr h),Bool.xor_comm]

theorem every_return {u b} (h : Closed (flatten u)) (r : Run u u b) : b = false := by
  rw [(endpoints r).2 h,Bool.xor_self]

open ObeliskV6.Bridges.CosetTransport (powI site)

def payload : Forest := [⟨[0],true,false⟩,⟨[2],true,false⟩]
theorem retag_missing (n : Fin 4) (h : n ≠ 0) (b : Bool) :
    ¬ Generated (eta payload) (push (powI n) payload) b := by
  intro p
  have k := (flattening p).1 (fun a => a == 0)
  have z : ∀ n : Fin 4, n ≠ 0 →
      par (fun a => a == 0) (flatten (push (powI n) payload)) = false := by decide +kernel
  rw [z n h] at k
  have bad : true = false := k
  contradiction

def liftPath (w : Path) : Forest := w.map (fun z => ⟨[z.a],z.e,z.rev⟩)
theorem lift_flat (w : Path) : flatten (liftPath w) = w := by
  induction w with
  | nil => rfl
  | cons z w ih =>
    unfold flatten liftPath at *
    simp only [List.map_cons,ih,val,(one_mul z.a).2]
theorem local_counit (t : Bool) (g : Q) (w : Path) :
    exponent t g (liftPath w) = localBits t g w := by
  induction w with
  | nil => rfl
  | cons z w ih =>
    unfold liftPath at *
    simp only [List.map_cons,exponent,localBits,List.headD_cons,ih]
theorem local_output (g : Q) (w : Path) :
    flatten (eps g (liftPath w)) = move g w := by rw [eps_flat,lift_flat]

-- Equality on individual paths in the closed half, before taking a trace.
theorem on_half : ∀ t a b h (n : Fin 4),
    (localBits t h (half a b) ^^
     exponent t (powI n) (liftPath (move h (half a b)))) =
       localBits t (mul (powI n) h) (half a b) := by
  simp only [local_counit]
  decide +kernel
theorem relative_pair : ∀ g h, Y g = Y h ↔
    ∃ n, g = mul (powI n) h := by decide +kernel
theorem distinct : ∀ (n m : Fin 4) h, mul (powI n) h = mul (powI m) h → n = m := by
  decide +kernel

def stepBit (t : Bool) (n : Fin 4) (h a b c : Q) : Bool :=
    localBits t h (half a b) ^^ localBits t h (star (half a c)) ^^
    exponent t (powI n) (liftPath (move h (half a b)))
def contribution (t : Bool) (n : Fin 4) (h a : Q) : Int :=
  let b := mul (powI n) (mul h a)
  let c := mul h a
  if mul (powI n) (mul h b) = mul h c then sign (stepBit t n h a b c) else 0
theorem reduction (t : Bool) (n : Fin 4) (h a : Q) :
    contribution t n h a = cutEntry t a (mul (powI n) h) h := by
  have y : ∀ n h, Y (mul (powI n) h) = Y h := by decide +kernel
  simp only [contribution,cutEntry,stepBit,← mul_assoc,y,true_and]
  have e := on_half t a (mul (mul (powI n) h) a) h n
  rw [← e]
  rw [Bool.xor_assoc, Bool.xor_comm (localBits t h (star _)), ← Bool.xor_assoc]
def response (t : Bool) (n : Fin 4) : Int :=
  sumQ (fun a => sumQ (fun h => contribution t n h a))
theorem trace_table : ∀ t n, response t n =
    if n.val % 2 = 0 then 64 else if t then -32 else 32 := by
  simp only [response,reduction,closes]
  decide +kernel

-- Signed action on each component of an arbitrary restricted word.
theorem eps_ready (g : Q) (u : Forest) : Ready (eps g u) := by
  intro z h
  obtain ⟨v,_,rfl⟩ := List.mem_map.mp h
  cases e : v.tags <;> simp [merge]
theorem multiplication (g h : Q) (u : Forest) :
    eps g (eps h u) = eps (mul g h) u := by
  have e (s : List Q) : merge g (merge h s) = merge (mul g h) s := by
    cases s with
    | nil => rfl
    | cons k w => simp [merge,mul_assoc]
  simp only [eps,List.map_map,Function.comp_def,e]
theorem twist_law (t : Bool) (g h : Q) (u : Forest) :
    (exponent t h u ^^ exponent t g (eps h u)) =
    (phase t (total u) g h ^^ exponent t (mul g h) u) := by
  induction u with
  | nil => simp [eps,exponent,total,flatten,par,phase]
  | cons z u ih =>
    have ht : (merge h z.tags).headD 0 = mul h (z.tags.headD 0) := by
      cases e : z.tags <;> simp [merge,(one_mul h).2]
    have c : total (z::u) = (z.e ^^ total u) := by
      change ((z.e && true) ^^ total u) = _
      simp
    have o : phase t (z.e ^^ total u) g h = (phase t z.e g h ^^ phase t (total u) g h) := by
      unfold phase
      exact (by decide +kernel : ∀ a b c d f : Bool,
       (a && (b ^^ c) && d && f) = ((a && b && d && f) ^^ (a && c && d && f))) _ _ _ _ _
    have r := regular_action t z.e g h (z.tags.headD 0)
    have s : eps h (z::u) = {z with tags := merge h z.tags} :: eps h u := rfl
    rw [c,o,s]
    simp only [exponent,ht]
    exact (by decide +kernel : ∀ a b c d e f i j : Bool,
      (a ^^ c) = (e ^^ i) → (b ^^ d) = (f ^^ j) →
      ((a ^^ b) ^^ (c ^^ d)) = ((e ^^ f) ^^ (i ^^ j))) _ _ _ _ _ _ _ _ r ih

-- A coefficient of a map from an induced summand g into a target row
-- indexed by g.w, written in the moving basis. The seed column is fixed.
abbrev Column := Q → Forest → Int
def Equivariant (t : Bool) (k : Column) :=
  ∀ g h u, Ready u →
  sign (phase t (total u) g h) * k (mul g h) u =
  sign (exponent t g (eps h u)) * k h u
def extend (t : Bool) (f : Forest → Int) : Column :=
  fun g u => sign (exponent t g u) * f u
theorem equivariant_extension (t : Bool) (f : Forest → Int) :
    Equivariant t (extend t f) := by
  intro g h u _
  have s : ∀ a b c d : Bool, (a ^^ b) = (c ^^ d) →
      sign c * sign d = sign b * sign a := by decide +kernel
  unfold extend
  rw [← Int.mul_assoc,← Int.mul_assoc,s _ _ _ _ (twist_law t g h u)]
theorem restrict_extend (t : Bool) (f : Forest → Int) (u : Forest) (hu : Ready u) :
    extend t f 0 u = f u := by
  rw [extend,(triangle_restrict u hu t).2]; simp [sign]
theorem extend_restrict (t : Bool) (k : Column) (hk : Equivariant t k)
    (g : Q) (u : Forest) (hu : Ready u) : extend t (k 0) g u = k g u := by
  have r := hk g 0 u hu
  rw [(one_mul g).2,(triangle_restrict u hu t).1] at r
  have e : phase t (total u) g 0 = false := by simp [phase,show X 0 = false from rfl]
  rw [e,show sign false = 1 from rfl,Int.one_mul] at r
  exact r.symm


-- A fixed-theory obstruction to the matrix itself, including whole-circle cuts.
def Balanced (u : Forest) := ∀ f, par f (flatten u) = false
theorem balance {u v b} (r : Run u v b) : Balanced u ↔ Balanced v := by
  induction r with
  | gate p => exact ⟨fun h f => ((flattening p).1 f).symm.trans (h f), fun h f => ((flattening p).1 f).trans (h f)⟩
  | vacuum g w =>
    unfold Balanced
    simp only [eps_flat]
    constructor
    · intro h f; rw [slide]; exact h _
    · intro h f
      have m := h (fun a => f (mul (inv g) a))
      rw [slide] at m
      have e : ∀ g a, mul (inv g) (mul g a) = a := by decide +kernel
      simp only [e] at m
      exact m
  | adj _ ih => exact ih.symm
  | seq _ _ ih ik => exact ih.trans ik

def pair (g h : Q) := move g (half 0 2) ++ move h (star (half 0 2))
theorem fixed_missing (b : Bool) :
    ¬ Run (liftPath (pair 0 0)) (liftPath (pair 1 0)) b := by
  intro r
  have e : Balanced (liftPath (pair 0 0)) := by
    intro f
    rw [lift_flat,pair,neutral,neutral,cat,rev _ f,Bool.xor_self]
  have h := (balance r).mp e (fun a => a == 0)
  rw [lift_flat] at h
  exact (by decide +kernel : par (fun a => a == 0) (pair 1 0) ≠ false) h

-- The unnormalized independent projection has exactly one term here.
def atPair (t : Bool) :=
  sumQ fun g => sumQ fun h =>
    if Y g = Y h ∧ pair g h = pair 1 0 then
      sign (localBits t g (half 0 2) ^^ localBits t h (star (half 0 2))) else 0
theorem fixed_present : ∀ t, atPair t = 1 := by decide +kernel

end Tower

namespace Mono
open Cups Tower
open ObeliskV6.Bridges.QuaternionClass (Q mul one_mul)
open ObeliskV6.Bridges.CosetTransport (powI)
set_option maxHeartbeats 16000000
set_option maxRecDepth 8000

-- Tag matrix of F(XY) → FX FY. Work entrywise on the seed payloads.
-- The tag of F 1 is retained explicitly even though its payload is empty.
abbrev Fork := Q → Q → Q → Int
def delta : Fork := fun a i j => if i = a ∧ j = a then 1 else 0
def mateAtUnit (k : Fork) := ∀ i j, k 0 i j = delta 0 i j
def intertwines (t e f : Bool) (k : Fork) :=
  ∀ g a i j,
    sign (phase t (e ^^ f) g a) * k (mul g a) (mul g i) (mul g j) =
    sign (phase t e g i ^^ phase t f g j) * k a i j

theorem tensor_phase : ∀ t e f g a, phase t (e ^^ f) g a =
    (phase t e g a ^^ phase t f g a) := by decide +kernel
theorem delta_equivariant (t e f : Bool) : intertwines t e f delta := by
  have cancel : ∀ g a i, mul g i = mul g a ↔ i = a := by decide +kernel
  intro g a i j
  simp only [delta,cancel]
  split
  · next h => rw [h.1,h.2,tensor_phase]
  · simp
theorem forced (t e f : Bool) (k : Fork) :
    (mateAtUnit k ∧ intertwines t e f k) ↔ k = delta := by
  constructor
  · rintro ⟨m,w⟩
    funext a i j
    have quot : ∀ a i, mul a (mul (inv a) i) = i := by decide +kernel
    have u := w a 0 (mul (inv a) i) (mul (inv a) j)
    have v := delta_equivariant t e f a 0 (mul (inv a) i) (mul (inv a) j)
    rw [m] at u
    have h := u.trans v.symm
    rw [(one_mul a).2,quot,quot,show phase t (e ^^ f) a 0 = false by simp [phase,show X 0 = false from rfl]] at h
    simpa [sign] using h
  · rintro rfl
    exact ⟨fun _ _ => rfl,delta_equivariant t e f⟩

def foldUnit (_ : Q) : Int := 1
theorem unit_forced (k : Q → Int) :
    (k 0 = 1 ∧ ∀ g a, k (mul g a) = k a) ↔ k = foldUnit := by
  constructor
  · rintro ⟨u,a⟩
    funext g
    have h := (a g 0).trans u
    rw [(one_mul g).2] at h; exact h
  · rintro rfl; exact ⟨rfl,fun _ _ => rfl⟩

-- The transpose combines only equal tags. These are basis equations
-- for associativity, both unit laws, specialness and the Frobenius law.
def combine (i j : Q) : Option Q := if i = j then some i else none
theorem frobenius :
    (∀ i j a, delta a i j ≠ 0 ↔ combine i j = some a) ∧
    (∀ i, combine i i = some i) ∧
    (∀ i j k, (combine i j).bind (fun a => combine a k) =
        (combine j k).bind (combine i)) ∧
    (∀ i j, (combine i j).map (fun a => (a,a)) =
        (combine i j).map (fun a => (i,a)) ∧
      (combine i j).map (fun a => (a,a)) =
        (combine i j).map (fun a => (a,j))) ∧
    (∀ a i, sumQ (fun j => delta a i j * foldUnit j) = (if i = a then 1 else 0) ∧
      sumQ (fun j => foldUnit j * delta a j i) = (if i = a then 1 else 0)) := by
  decide +kernel
theorem unequal_zero : ∀ a i j, i ≠ j → delta a i j = 0 := by decide +kernel

theorem distribute (g : Q) (u v : Forest) :
    push g (u ++ v) = push g u ++ push g v := List.map_append
theorem diagonal (g : Q) (u v : Forest) :
    eps g (u ++ v) = eps g u ++ eps g v := List.map_append
theorem signs (t : Bool) (g : Q) (u v : Forest) :
    exponent t g (u ++ v) = (exponent t g u ^^ exponent t g v) := by
  induction u with
  | nil => simp [exponent]
  | cons a u ih => simp only [List.cons_append,exponent,ih,Bool.xor_assoc]
theorem paired (g : Q) (u : Forest) :
    mate (push g u) = push g (mate u) := by
  simp only [mate,push,List.map_reverse,List.map_map]
  rfl

-- Projection formula (both orders) and its inverse. The inverse of a
-- signed permutation uses the sign at the preimage, even on odd offsets.
def back (g : Q) (v : Forest) := eps (inv g) v
theorem leftInverse (g : Q) (v : Forest) (hv : Ready v) :
    back g (eps g v) = v := by
  rw [back,multiplication,(by decide +kernel : ∀ g, mul (inv g) g = 0) g]
  exact (triangle_restrict _ hv false).1
theorem rightInverse (g : Q) (v : Forest) (hv : Ready v) :
    eps g (back g v) = v := by
  rw [back,multiplication,(by decide +kernel : ∀ g, mul g (inv g) = 0) g]
  exact (triangle_restrict _ hv false).1
theorem inverse_phase (t : Bool) (g : Q) (v : Forest) (hv : Ready v) :
    exponent t g (back g v) =
      (phase t (total v) g (inv g) ^^ exponent t (inv g) v) := by
  have e := twist_law t g (inv g) v
  rw [(by decide +kernel : ∀ g, mul g (inv g) = 0) g,(triangle_restrict _ hv t).2] at e
  unfold back
  rw [Bool.xor_false] at e
  rw [← e]
  exact (by decide +kernel : ∀ a b : Bool, b = ((a ^^ b) ^^ a)) _ _

-- Includes more arrows than a typed diagram can use. The two sides of
-- the right adjunction are transposes in the matched orthonormal bases.
inductive Map : Forest → Forest → Bool → Prop where
  | old {u v b} : Generated u v b → Map u v b
  | fork (g i j : Q) (u v) : delta g i j ≠ 0 →
      Map (push g (u++v)) (push i u ++ push j v) false
  | join (g i j : Q) (u v) : delta g i j ≠ 0 →
      Map (push i u ++ push j v) (push g (u++v)) false
  | nullary (g : Q) : Map (push g []) [] false
  | restrictTensor (u v) : Map (u++v) (u++v) false
  | duality (g u) : Map (mate (push g u)) (push g (mate u)) false
  | left (g u v) : Map (push g (u++v)) (push g u ++ eps g v) (exponent true g v)
  | right (g u v) : Map (push g (u++v)) (eps g u ++ push g v) (exponent true g u)
  | induce (g) {u v b} : Map u v b → Map (push g u) (push g v) b
  | tensor {u v a d b c} : Map u v b → Map a d c → Map (u++a) (v++d) (b ^^ c)
  | turn {u v b} : Map u v b → Map (mate v) (mate u) b
  | adj {u v b} : Map u v b → Map v u b
  | seq {u v w b c} : Map u v b → Map v w c → Map u w (b ^^ c)

theorem fork_indices (g i j : Q) (a : delta g i j ≠ 0) : i = g ∧ j = g := by
  apply Classical.byContradiction; intro h
  simp [delta,h] at a
theorem eliminate {u v b} (m : Map u v b) : Generated u v b := by
  induction m with
  | old h => exact h
  | fork g i j u v a =>
    obtain ⟨rfl,rfl⟩ := fork_indices g i j a
    rw [distribute]; exact .wire _
  | join g i j u v a =>
    obtain ⟨rfl,rfl⟩ := fork_indices g i j a
    rw [distribute]; exact .wire _
  | nullary g => exact .wire []
  | restrictTensor u v => exact .wire _
  | duality g u => rw [paired]; exact .wire _
  | left g u v =>
    rw [distribute]
    simpa using Generated.tensor (.wire (push g u)) (.counit g v)
  | right g u v =>
    rw [distribute]
    simpa using Generated.tensor (.counit g u) (.wire (push g v))
  | induce g _ e => exact .induce g e
  | tensor _ _ a b => exact .tensor a b
  | turn _ e => exact .turn e
  | adj _ e => exact .adj e
  | seq _ _ a b => exact .seq a b

theorem projection_inverse (g : Q) (u v : Forest) (h : Ready v) :
    Map (push g u ++ v) (push g (u ++ back g v)) (exponent true g (back g v)) := by
  have m := Map.adj (Map.left g u (back g v))
  rw [rightInverse g v h] at m; exact m
theorem fusion (g h : Q) (u v : Forest) :
    Map (push g (u ++ push h v)) (push g u ++ push (mul g h) v)
      (phase true (total v) g h) := by
  have k := Map.left g u (push h v)
  have e : eps g (push h v) = push (mul g h) v := by
    simp only [eps,push,List.map_map,Function.comp_def,merge]
  rw [e,offset_phase] at k
  exact k

-- The two projection formulas through FUX give the central comparison
-- F1 X → X F1. The tag is external to the forest of payload leaves.
theorem central (g : Q) (v : Forest) (h : Ready v) :
    Map (push g [] ++ v) (v ++ push g []) false := by
  have a := projection_inverse g [] v h
  have b := Map.right g (back g v) []
  rw [rightInverse g v h,List.append_nil] at b
  simp only [List.nil_append] at a
  have c := Map.seq a b
  rw [Bool.xor_self] at c
  exact c

-- Give even an arbitrary permutation of naked unit tags after projection.
-- Undoing projection at a *different* tag transports the payload back.
def change (g h : Q) (v : Forest) := back h (eps g v)
def fee (t : Bool) (g h : Q) (v : Forest) :=
  exponent t g v ^^ exponent t h (change g h v)
theorem coherent_change (g h : Q) (v : Forest) :
    Map (push g v) (push h (change g h v)) (fee true g h v) := by
  have a := Map.left g [] v
  have b := projection_inverse h [] (eps g v) (eps_ready g v)
  simp only [push,List.map_nil,List.nil_append] at a b
  exact Map.seq a b
theorem cancellation (t : Bool) (g h : Q) (v : Forest) :
    eps h (change g h v) = eps g v ∧
    (fee t g h v ^^ exponent t h (change g h v)) = exponent t g v := by
  exact ⟨rightInverse h _ (eps_ready g v),by simp [fee]⟩
theorem helper_identity (t : Bool) (h : Q) (v : Forest) (a : Ready v) :
    eps h (change 0 h v) = v ∧
    (fee t 0 h v ^^ exponent t h (change 0 h v)) = false := by
  have z := cancellation t 0 h v
  rw [(triangle_restrict v a t).1,(triangle_restrict v a t).2] at z
  exact z
theorem changing_is_not_exchange (i : Fin 4) (h : i ≠ 0) :
    change 0 (powI i) payload ≠ payload := by
  intro bad
  have e := coherent_change 0 (powI i) payload
  rw [bad] at e
  exact retag_missing i h _ (eliminate e)
theorem bare_forbidden (i : Fin 4) (hi : i ≠ 0) (b : Bool) :
    ¬ Map (eta payload) (push (powI i) payload) b :=
  fun e => retag_missing i hi b (eliminate e)

-- The normalized whole-circle projection is allowed on the current
-- closed word. It is never applied independently to a chosen subword.
inductive HistoryM : Forest → Forest → Bool → Prop where
  | gate {u v b} : Map u v b → HistoryM u v b
  | vacuum (g u) : HistoryM u (eps g u) (exponent true g u)
  | seq {u v w b c} : HistoryM u v b → HistoryM v w c → HistoryM u w (b ^^ c)
  | adj {u v b} : HistoryM u v b → HistoryM v u b
theorem strip {u v b} (h : HistoryM u v b) : Run u v b := by
  induction h with
  | gate m => exact .gate (eliminate m)
  | vacuum g v => exact .vacuum g v
  | seq _ _ a b => exact .seq a b
  | adj _ h => exact .adj h
theorem same_support {u v b} : HistoryM u v b ↔ Run u v b := by
  refine ⟨strip,?_⟩
  intro h
  induction h with
  | gate m => exact .gate (.old m)
  | vacuum g v => exact .vacuum g v
  | seq _ _ a b => exact .seq a b
  | adj _ a => exact .adj a
theorem missing (t b : Bool) :
    atPair t = 1 ∧ ¬ HistoryM (liftPath (Tower.pair 0 0)) (liftPath (Tower.pair 1 0)) b :=
  ⟨fixed_present t,fun e => fixed_missing _ (strip e)⟩
theorem endpoints {u v b} (h : HistoryM u v b) (z : Closed (flatten u)) :
    b = (correction u ^^ correction v) := (Tower.endpoints (strip h)).2 z

structure Program where
  u : Forest
  ok : Closed (flatten u)
  paths : List {q : Bool × Int // HistoryM u u q.1}
def observe (t : Bool) (p : Program) :=
  (p.paths.map (fun q => sign (t && q.val.1) * q.val.2)).sum
theorem collision : observe false = observe true := by
  funext p
  unfold observe
  apply congrArg List.sum
  apply congrArg (fun f => p.paths.map f)
  funext q
  rw [every_return p.ok (strip q.property)]
  rfl
theorem impossible : ¬ Recover observe := by
  intro h
  have z := (Obelisk.recovery_iff_constant_on_fibres _ id).mp h false true collision
  contradiction
theorem no_detector : ¬ ∃ p, ∀ t, observe t p = splitTrace t := by
  rintro ⟨p,h⟩
  have z := congrFun collision p
  rw [h,h,answer,answer] at z
  contradiction


end Mono

namespace Separate
open Cups Tower
open ObeliskV6.Bridges.QuaternionClass (Q mul)
open ObeliskV6.Bridges.CosetTransport (powI)
set_option maxHeartbeats 16000000
set_option maxRecDepth 8000

-- Within one site block the two basis sets I,J include all multiplicities.
-- Outputs come first. These are the two matrix-unit commutation equations.
abbrev Kernel (I J : Type) := I → J → I → J → Int
variable {I J : Type}
def helper [DecidableEq I] (k : Kernel I J) :=
  ∀ a b i j x y, (if i = a then k b j x y else 0) =
    (if x = b then k i j a y else 0)
def detector [DecidableEq J] (k : Kernel I J) :=
  ∀ a b i j x y, (if j = a then k i b x y else 0) =
    (if y = b then k i j x a else 0)
def plain [DecidableEq I] [DecidableEq J] (k : Kernel I J) :=
  helper k ∧ detector k

theorem factor_helper [DecidableEq I] (k : Kernel I J) (a : helper k)
    (c i : I) (j : J) (x : I) (y : J) :
    k i j x y = if i = x then k c j c y else 0 := by
  by_cases h : i = x
  · subst x; simpa using (a i c i j c y).symm
  · simpa [h,Ne.symm h] using (a i i i j x y)
theorem factor_detector [DecidableEq J] (k : Kernel I J) (a : detector k)
    (c : J) (i : I) (j : J) (x : I) (y : J) :
    k i j x y = if j = y then k i c x c else 0 := by
  by_cases h : j = y
  · subst y; simpa using (a j c i j x c).symm
  · simpa [h,Ne.symm h] using (a j j i j x y)
def scalar [DecidableEq I] [DecidableEq J] (s : Int) : Kernel I J :=
  fun i j x y => if i = x ∧ j = y then s else 0
theorem plain_iff [DecidableEq I] [DecidableEq J] (k : Kernel I J) (c : I) (d : J) :
    plain k ↔ k = scalar (k c d c d) := by
  constructor
  · intro h
    funext i j x y
    rw [factor_helper k h.1 c i j x y,factor_detector k h.2 d c j c y]
    by_cases m : i = x <;> simp [scalar,m]
  · intro h
    generalize k c d c d = s at h
    rw [h]
    constructor
    · intro a b i j x y
      by_cases e : i = a <;> by_cases f : x = b <;> simp [scalar,e,f] <;> grind
    · intro a b i j x y
      by_cases e : j = a <;> by_cases f : y = b <;> simp [scalar,e,f] <;> grind
theorem plain_support [DecidableEq I] [DecidableEq J] {k : Kernel I J}
    (h : plain k) {i j x y} (nz : k i j x y ≠ 0) : i = x ∧ j = y := by
  have e := congrFun (congrFun (congrFun (congrFun
    ((plain_iff k i j).mp h) i) j) x) y
  apply Classical.byContradiction; intro n
  exact nz (by rw [e]; simp [scalar,n])

-- One naturality square with the inclusion of the invariant vector of
-- the tensor unit into F 1. The entries of this inclusion are all one.
def square (k : Kernel Q J) (u : J → J → Int) :=
  ∀ i j y, sumQ (fun x => k i j x y) = u j y
def frame (k : Kernel Q J) :=
  ∀ (s : Q → Bool) i j x y, sign (s i ^^ s x) * k i j x y = k i j x y
def unitTrivial [DecidableEq J] (k : Kernel Q J) :=
  square k (fun j y => if j = y then 1 else 0)
theorem uniform_return (k : Kernel Q J) (u : J → J → Int) (a : square k u) (j y : J) :
    sumQ (fun i => sumQ (fun x => k i j x y)) = 8 * u j y := by
  have e : (fun i => sumQ (fun x => k i j x y)) = (fun _ : Q => u j y) := funext fun i => a i j y
  rw [e]
  simp [sumQ,show List.finRange 8 = [0,1,2,3,4,5,6,7] from rfl] <;> omega

theorem off {k : Kernel Q J} (p : frame k) {i x : Q} (a : i ≠ x) (j y : J) :
    k i j x y = 0 := by
  have e := p (fun v => v == i) i j x y
  simp [sign,Ne.symm a] at e
  omega
theorem select_row (i : Q) (a : Int) :
    sumQ (fun x => if i = x then a else 0) = a := by
  have e : ∀ i : Q, i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 ∨ i=6 ∨ i=7 := by
    decide +kernel
  rcases e i with h|h|h|h|h|h|h|h <;> subst i <;>
    simp (config := {decide := true}) [sumQ,show List.finRange 8 = [0,1,2,3,4,5,6,7] from rfl]
theorem fixed_factor {k : Kernel Q J} (p : frame k) {u} (a : square k u) (i j x y) :
    k i j x y = if i = x then u j y else 0 := by
  have b : (fun z => k i j z y) = (fun z => if i = z then k i j i y else 0) := by
    funext z
    by_cases n : i = z
    · subst z; simp
    · simp [off p n,n]
  have q := a i j y
  rw [b,select_row] at q
  rw [← q]
  exact congrFun b x
theorem fixed_unit [DecidableEq J] {k : Kernel Q J} (p : frame k) (a : unitTrivial k) :
    k = scalar 1 := by
  funext i j x y
  rw [fixed_factor p a]
  by_cases h : i = x <;> simp [scalar,h]
theorem fixed_support [DecidableEq J] {k : Kernel Q J} (p : frame k) (a : unitTrivial k)
    {i j x y} (nz : k i j x y ≠ 0) : i = x ∧ j = y := by
  apply Classical.byContradiction
  intro m
  exact nz (by rw [fixed_unit p a]; simp [scalar,m])

-- Naturality along orbit maps from the free helper. For each column x
-- choose the equivariant map |g> ↦ g·x. Its identity column is x.
def byOrbits [DecidableEq I] (k : Kernel I J) (q : Kernel Q J) :=
  ∀ x, ∃ f : I → Q → Int, (∀ i, f i 0 = if i = x then 1 else 0) ∧
    ∀ i j y, k i j x y = sumQ (fun z => f i z * q z j 0 y)
theorem all_helpers [DecidableEq I] {k : Kernel I J} {q : Kernel Q J}
    (o : byOrbits k q) (p : frame q) {u} (a : square q u) (i j x y) :
    k i j x y = if i = x then u j y else 0 := by
  obtain ⟨f,h,v⟩ := o x
  rw [v]
  have m : (fun z => f i z * q z j 0 y) =
      (fun z : Q => if 0 = z then f i 0 * u j y else 0) := by
    funext z
    rw [fixed_factor p a]
    by_cases t : z = 0
    · subst z; simp
    · simp [t,Ne.symm t]
  rw [m,select_row,h]
  by_cases t : i = x <;> simp [t]
theorem orbit_support [DecidableEq I] [DecidableEq J] {k : Kernel I J} {q : Kernel Q J}
    (o : byOrbits k q) (p : frame q) (a : unitTrivial q)
    {i j x y} (nz : k i j x y ≠ 0) : i = x ∧ j = y := by
  rw [all_helpers o p a] at nz
  by_cases m : i = x <;> simp_all

-- The previous helper-controlled operation fails even this one square
-- on the detector's regular four-dimensional orbit.
abbrev L := Fin 4
def oldPolicy : Q → L := fun g => if g = 1 then 1 else if g = 4 then 2 else if g = 5 then 3 else 0
def oldGate : Kernel Q L := fun i j x y =>
  if i = x ∧ j = oldPolicy i + y then 1 else 0
theorem old_fails : ¬ ∃ u, square oldGate u := by
  rintro ⟨u,h⟩
  have b := (h 0 0 0).trans (h 1 0 0).symm
  exact (by decide +kernel : sumQ (fun x => oldGate 0 0 x 0) ≠
     sumQ (fun x => oldGate 1 0 x 0)) b

-- Expanded terms, including arbitrary finite contexts under F.
inductive Local : Forest → Forest → Bool → Prop where
  | old {u v b} : Mono.Map u v b → Local u v b
  | free {I J : Type} [DecidableEq I] [DecidableEq J] (lab : I → J → Forest)
      {k : Kernel I J} {i j x y} : plain k → k i j x y ≠ 0 →
        Local (lab x y) (lab i j) false
  | fixed {J : Type} [DecidableEq J] (lab : Q → J → Forest)
      {k : Kernel Q J} {i j x y} : frame k → unitTrivial k → k i j x y ≠ 0 →
        Local (lab x y) (lab i j) false
  | orbit {I J : Type} [DecidableEq I] [DecidableEq J] (lab : I → J → Forest)
      {k : Kernel I J} {q : Kernel Q J} {i j x y} : byOrbits k q → frame q →
        unitTrivial q → k i j x y ≠ 0 → Local (lab x y) (lab i j) false
  | induce (g) {u v b} : Local u v b → Local (push g u) (push g v) b
  | tensor {u v a d b c} : Local u v b → Local a d c → Local (u++a) (v++d) (b ^^ c)
  | turn {u v b} : Local u v b → Local (mate v) (mate u) b
  | adj {u v b} : Local u v b → Local v u b
  | seq {u v w b c} : Local u v b → Local v w c → Local u w (b ^^ c)
theorem erase {u v b} (h : Local u v b) : Mono.Map u v b := by
  induction h with
  | old p => exact p
  | free lab a nz =>
    obtain ⟨rfl,rfl⟩ := plain_support a nz
    exact .old (.wire _)
  | fixed lab p a nz =>
    obtain ⟨rfl,rfl⟩ := fixed_support p a nz
    exact .old (.wire _)
  | orbit lab o p a nz =>
    obtain ⟨rfl,rfl⟩ := orbit_support o p a nz
    exact .old (.wire _)
  | induce g _ a => exact .induce g a
  | tensor _ _ a b => exact .tensor a b
  | turn _ a => exact .turn a
  | adj _ a => exact .adj a
  | seq _ _ a b => exact .seq a b

inductive Route : Forest → Forest → Bool → Prop where
  | gate {u v b} : Local u v b → Route u v b
  | vacuum (g u) : Route u (eps g u) (exponent true g u)
  | seq {u v w b c} : Route u v b → Route v w c → Route u w (b ^^ c)
  | adj {u v b} : Route u v b → Route v u b
theorem strip {u v b} (r : Route u v b) : Mono.HistoryM u v b := by
  induction r with
  | gate p => exact .gate (erase p)
  | vacuum g u => exact .vacuum g u
  | adj _ a => exact .adj a
  | seq _ _ a b => exact .seq a b
structure Experiment where
  start : Forest
  closed : Closed (flatten start)
  terms : List {q : Bool × Int // Route start start q.1}
def read (t : Bool) (e : Experiment) :=
  (e.terms.map fun q => sign (t && q.val.1) * q.val.2).sum
theorem collision : read false = read true := by
  funext e
  unfold read
  apply congrArg List.sum
  apply congrArg (fun f => e.terms.map f)
  funext q
  rw [every_return e.closed (Mono.strip (strip q.property))]
  rfl
theorem impossible : ¬ Recover read := by
  intro a
  have z := (Obelisk.recovery_iff_constant_on_fibres _ id).mp a false true collision
  contradiction

-- On a regular C4 x C4 orbit separate right translations already force
-- a convolution. Its coefficient at the input (0,0) determines all entries.
abbrev Coeff := L → L → Int
def invariant (k : Kernel L L) :=
  (∀ a i j x y, k (i+a) j (x+a) y = k i j x y) ∧
  (∀ b i j x y, k i (j+b) x (y+b) = k i j x y)
def regular (c : Coeff) : Kernel L L := fun i j x y => c (i-x) (j-y)
theorem determined (k : Kernel L L) :
    invariant k ↔ k = regular (fun i j => k i j 0 0) := by
  have r : ∀ i x : L, (i-x)+x = i ∧ 0+x=x := by decide +kernel
  have s : ∀ i x a : L, (i+a)-(x+a) = i-x := by decide +kernel
  constructor
  · intro h
    funext i j x y
    have a := h.1 x (i-x) j 0 y
    have b := h.2 y (i-x) (j-y) 0 0
    rw [(r i x).1,(r i x).2] at a
    rw [(r j y).1,(r j y).2] at b
    exact a.trans b
  · intro h
    generalize (fun i j => k i j 0 0) = c at h
    rw [h]
    constructor <;> intros <;> simp only [regular,s]

-- Integral numerators, denominators outside. Arbitrary modules represented
-- by addition and integer scaling. h,d act on the two tensor factors.
structure ModuleOps (V : Type) where
  plus : V → V → V
  times : Int → V → V
variable {V W : Type}
def four (m : ModuleOps V) (f : L → V) :=
  m.plus (m.plus (f 0) (f 1)) (m.plus (f 2) (f 3))
def actSum (m : ModuleOps V) (k : Coeff) (h d : L → V → V) (v : V) :=
  four m fun a => four m fun b => m.times (k a b) (h a (d b v))
structure Linear (m : ModuleOps V) (n : ModuleOps W) (f : V → W) : Prop where
  plus : ∀ x y, f (m.plus x y) = n.plus (f x) (f y)
  times : ∀ z x, f (m.times z x) = n.times z (f x)
variable {m : ModuleOps V} {n : ModuleOps W} {f : V → W}
theorem map_four (hf : Linear m n f) (g : L → V) :
    f (four m g) = four n (fun i => f (g i)) := by simp only [four,hf.plus]
-- Includes f_H tensor id and id tensor f_A, also maps between dimensions.
theorem natural (k : Coeff) (hf : Linear m n f)
    {h d : L → V → V} {h' d' : L → W → W}
    (a : ∀ i v, f (h i v) = h' i (f v)) (b : ∀ i v, f (d i v) = d' i (f v)) (v : V) :
    f (actSum m k h d v) = actSum n k h' d' (f v) := by
  simp only [actSum,map_four hf,hf.times,a,b]

def delta (a : L) : Int := if a = 0 then 1 else 0
def w (b : L) : Int := if b = 2 then -1 else 1
def p (a : L) : Int := delta a - (if a = 2 then 1 else 0)
def unary : Coeff := fun a b => delta a * w b
def binary : Coeff := fun a b => 4 * delta a * delta b + p a * (w b - 2 * delta b)
def sum4 (g : L → Int) := g 0 + g 1 + g 2 + g 3
def conv (k : Coeff) (a b : L) :=
  sum4 fun i => sum4 fun j => k i j * k (a-i) (b-j)
def uniform (k : Coeff) (b : L) := sum4 fun a => k a b
def fixed (a : L) := sumQ fun x => if mul (powI a) x = x then 1 else 0
def traced (k : Coeff) (b : L) := sum4 fun a => fixed a * k a b

theorem symmetries : ∀ a b, unary (-a) b = unary a b ∧ unary a (-b) = unary a b ∧
    binary (-a) b = binary a b ∧ binary a (-b) = binary a b := by decide +kernel
theorem involutions : ∀ a b, conv unary a b = 4 * delta a * delta b ∧
    conv binary a b = 16 * delta a * delta b := by decide +kernel
theorem both_units : ∀ b, uniform binary b = 4 * delta b ∧
    sum4 (binary b) = 4 * delta b := by decide +kernel
theorem genuine : binary 2 1 = -1 ∧
    binary 0 0 * binary 2 1 ≠ binary 0 1 * binary 2 0 := by decide +kernel
theorem moves_helper : ¬ helper (regular binary) := by
  intro h
  have a := factor_helper (regular binary) h 0 2 1 0 0
  exact (by decide +kernel : regular binary 2 1 0 0 ≠
    if (2 : L) = 0 then regular binary 0 1 0 0 else 0) a
theorem count_tags : ∀ a, fixed a = 8 * delta a := by decide +kernel
theorem trace_reduction (k : Coeff) (b : L) : traced k b = 8 * k 0 b := by
  simp only [traced,sum4,count_tags]
  simp (config := {decide := true}) [delta]

def score (c : L → Int) (t : Bool) := sum4 fun b => c b * response t b
theorem gap (c : L → Int) :
    score c false - score c true = 64 * (c 1 + c 3) := by
  simp only [score,sum4,trace_table]
  change (c 0 * 64 + c 1 * 32 + c 2 * 64 + c 3 * 32) -
    (c 0 * 64 + c 1 * (-32) + c 2 * 64 + c 3 * (-32)) = _
  omega
theorem sharp (c : L → Int) :
    Recover (fun t => (read t,score c t)) ↔ c 1 + c 3 ≠ 0 := by
  change (∃ d : {y // ∃ t, (read t,score c t) = y} → Bool,
    ∀ t, d ⟨(read t,score c t),t,rfl⟩ = id t) ↔ _
  rw [Obelisk.recovery_iff_constant_on_fibres]
  have z := gap c
  constructor
  · intro a e
    have j := a false true (Prod.ext collision (by change score c false = score c true; omega))
    contradiction
  · intro h a b e
    have j : score c a = score c b := congrArg Prod.snd e
    cases a <;> cases b <;> first | rfl | omega

def solo (t : Bool) := score (uniform unary) t / 16
def prepared (t : Bool) := score (uniform binary) t / 32
def coupled (t : Bool) := score (traced binary) t / 256
theorem readings : ∀ t, solo t = (if t then -4 else 4) ∧ prepared t = 8 ∧
    coupled t = (if t then 2 else 6) := by
  simp only [solo,prepared,coupled,score,trace_table,trace_reduction]
  decide +kernel
theorem minimum : (¬ Recover read) ∧
    (∀ t, decide (solo t < 0) = t) ∧ (∀ t, decide (coupled t < 4) = t) ∧
    ¬ Recover (fun t => (read t,prepared t)) := by
  refine ⟨impossible,?_,?_,?_⟩
  · intro t; rw [(readings t).1]; cases t <;> decide +kernel
  · intro t; rw [(readings t).2.2]; cases t <;> decide +kernel
  · intro a
    have e : (read false,prepared false) = (read true,prepared true) :=
      Prod.ext collision ((readings false).2.1.trans (readings true).2.1.symm)
    have z := (Obelisk.recovery_iff_constant_on_fibres _ id).mp a false true e
    contradiction

-- Universal determination from one regular column. F is the tensor
-- product of the two orbit maps. The statement permits arbitrary codomains.
def column (m : ModuleOps V) (k : Coeff) (basis : L → L → V) :=
  four m fun a => four m fun b => m.times (k a b) (basis a b)
theorem universal (k : Coeff) (basis : L → L → V) (hf : Linear m n f)
    (reg : V → V) (gate : W → W) (h d : L → W → W) (v : W)
    (orbit : ∀ a b, f (basis a b) = h a (d b v))
    (col : reg (basis 0 0) = column m k basis)
    (sq : f (reg (basis 0 0)) = gate v) :
    gate v = actSum n k h d v := by
  rw [← sq,col]
  simp only [column,actSum,map_four hf,hf.times,orbit]

-- Every trace insertion here is a linear combination of the actual
-- four-wire returns. Trace the regular shift on a helper tag regardless
-- of which detector exponent occurs. No tag controls that exponent.
def traceEntry (k : Coeff) (a b : L) (x : Q) :=
  if mul (powI a) x = x then k a b else 0
theorem actual_trace (k : Coeff) (b : L) :
    (sum4 fun a => sumQ (traceEntry k a b)) = traced k b := by
  have h : ∀ a, sumQ (traceEntry k a b) = fixed a * k a b := by
    intro a
    have e : ∀ l : List Q, (l.map (traceEntry k a b)).sum =
        (l.map (fun x => if mul (powI a) x = x then (1 : Int) else 0)).sum * k a b := by
      intro l
      induction l with
      | nil => simp
      | cons x l ih =>
        simp only [List.map_cons,List.sum_cons,ih,Int.add_mul]
        by_cases j : mul (powI a) x = x <;> simp [traceEntry,j]
    exact e (List.finRange 8)
  simp only [traced,h]
theorem traced_iff (k : Coeff) :
    Recover (fun t => (read t,score (traced k) t)) ↔ k 0 1 + k 0 3 ≠ 0 := by
  rw [sharp,trace_reduction,trace_reduction]
  omega
theorem prepared_no (k : Coeff) (r : Int) (unit : ∀ b, uniform k b = r * delta b) :
    ¬ Recover (fun t => (read t,score (uniform k) t)) := by
  rw [sharp,unit,unit]
  simp (config := {decide := true}) [delta]

-- Equivariance under the nontrivial chart change. Orbit powers are
-- conjugated to inverse powers. Reindex both finite sums.
theorem inv_four (s : ModuleOps V)
    (exchange : ∀ a b c d, s.plus (s.plus a b) (s.plus c d) =
      s.plus (s.plus a d) (s.plus c b)) (g : L → V) :
    four s (fun a => g (-a)) = four s g := by
  exact exchange (g 0) (g 3) (g 2) (g 1)
theorem chart_change (k : Coeff) (hk : ∀ a b, k (-a) (-b) = k a b)
    (hf : Linear m n f) (exchange : ∀ a b c d, n.plus (n.plus a b) (n.plus c d) =
      n.plus (n.plus a d) (n.plus c b)) {h d : L → V → V} {h' d' : L → W → W}
    (a : ∀ i v, f (h i v) = h' (-i) (f v))
    (b : ∀ i v, f (d i v) = d' (-i) (f v)) (v : V) :
    f (actSum m k h d v) = actSum n k h' d' (f v) := by
  simp only [actSum,map_four hf,hf.times,a,b]
  let g := fun i j => n.times (k i j) (h' i (d' j (f v)))
  have e : ∀ i, four n (fun j => n.times (k i j) (h' (-i) (d' (-j) (f v)))) =
      four n (g (-i)) := by
    intro i
    rw [← inv_four n exchange (g (-i))]
    simp only [g,hk]
  simp only [e]
  exact inv_four n exchange (fun i => four n (g i))
theorem chart_hyp : (∀ a b, unary (-a) (-b) = unary a b) ∧
    (∀ a b, binary (-a) (-b) = binary a b) := by decide +kernel

-- A second cost, the number of simple products in the action algebra.
-- Denominator r is arbitrary and nonzero. Unit laws in BOTH variables
-- force a single product to be a scalar identity.
def productForm (k : Coeff) := ∃ a b : L → Int, ∀ i j, k i j = a i * b j
def twoProducts (k : Coeff) := ∃ a b c d : L → Int,
  ∀ i j, k i j = a i * b j + c i * d j
theorem one_rigid {k : Coeff} {r : Int} (hr : r ≠ 0)
    (u : ∀ j, uniform k j = r * delta j) (v : ∀ i, sum4 (k i) = r * delta i)
    (one : productForm k) : ∀ i j, k i j = r * delta i * delta j := by
  obtain ⟨a,b,e⟩ := one
  have du : ∀ j, sum4 a * b j = r * delta j := by
    intro j
    simpa only [uniform,sum4,e,Int.add_mul] using u j
  have dv : ∀ i, a i * sum4 b = r * delta i := by
    intro i
    simpa only [sum4,e,Int.mul_add] using v i
  have nz : sum4 a ≠ 0 := by
    intro n
    have z := du 0
    rw [n,Int.zero_mul,show delta 0 = 1 by rfl,Int.mul_one] at z
    exact hr z.symm
  have nz' : sum4 b ≠ 0 := by
    intro n
    have z := dv 0
    rw [n,Int.mul_zero,show delta 0 = 1 by rfl,Int.mul_one] at z
    exact hr z.symm
  intro i j
  by_cases t : i = 0
  · subst i
    have g : a 0 = sum4 a := by
      have z := dv 0
      have s : sum4 a * sum4 b = r * delta 0 := by
        unfold sum4
        rw [Int.mul_add,Int.mul_add,Int.mul_add]
        change sum4 a * b 0 + sum4 a * b 1 + sum4 a * b 2 + sum4 a * b 3 = _
        rw [du,du,du,du]
        simp (config := {decide := true}) [delta]
      exact Int.eq_of_mul_eq_mul_right nz' (z.trans s.symm)
    rw [e,g,du,show delta 0 = 1 by rfl,Int.mul_one]
  · have z := dv i
    simp [delta,t] at z
    have a0 : a i = 0 := Int.eq_of_mul_eq_mul_right nz' (by rw [Int.zero_mul]; exact z)
    simp [e,a0,delta,t]
theorem rank_minimum : twoProducts binary ∧
    ∀ k r, r ≠ 0 → (∀ j, uniform k j = r * delta j) →
      (∀ i, sum4 (k i) = r * delta i) →
      Recover (fun t => (read t,score (traced k) t)) → ¬ productForm k := by
  constructor
  · exact ⟨fun i => 4 * delta i,delta,p,fun j => w j - 2 * delta j,fun _ _ => rfl⟩
  · intro k r hr u v h f
    have a := one_rigid hr u v f
    rw [traced_iff,a,a] at h
    simp (config := {decide := true}) [delta] at h
theorem attained : twoProducts binary ∧ ¬ productForm binary ∧
    Recover (fun t => (read t,score (traced binary) t)) := by
  have h : Recover (fun t => (read t,score (traced binary) t)) :=
    (traced_iff binary).mpr (by decide +kernel)
  exact ⟨rank_minimum.1,rank_minimum.2 binary 4 (by decide +kernel)
    (fun i => (both_units i).1) (fun i => (both_units i).2) h,h⟩
end Separate

namespace TC
open Obelisk.Readings.ClosureMemory
open ObeliskV6.Bridges.QuaternionClass (Q mul)
open Cups
set_option maxRecDepth 10000
set_option maxHeartbeats 18000000

def odd (a : E) := a.val % 2 == 1
theorem grading : ∀ t a b, odd (prod t a b) = (odd a ^^ odd b) ∧
    shift (prod t a b) = (shift a ^^ shift b) := by decide +kernel

-- Any homomorphism into a cancellative commutative phase group kills
-- the common square of the rotation. No exponent bound is needed.
theorem factors {P : Type} (plus : P → P → P)
    (comm : ∀ a b, plus a b = plus b a)
    (cancel : ∀ a b c, plus a c = plus b c → a = b)
    (t : Bool) (f : E → P) (h : ∀ a b, f (prod t a b) = plus (f a) (f b)) :
    (∀ a, plus (f a) (f a) = f 0) ∧
    (∀ a b, odd a = odd b → shift a = shift b → f a = f b) := by
  have e : f 1 = f 3 := by
    apply cancel _ _ (f 4)
    rw [← h,comm (f 3),← h]
    exact congrArg f ((by decide +kernel : ∀ u, prod u 1 4 = prod u 4 3) t)
  have d : f 2 = f 0 := by
    have s : prod t 1 1 = 2 ∧ prod t 1 3 = 0 := by cases t <;> decide +kernel
    rw [← s.1,← s.2,h,h,e]
  have z : ∀ a, f (prod t a 2) = f a := by
    intro a
    rw [h,d,← h]
    exact congrArg f ((by decide +kernel : ∀ u x, prod u x 0 = x) t a)
  constructor
  · intro a
    rw [← h]
    rcases (by decide +kernel : ∀ u x, prod u x x = 0 ∨ prod u x x = 2) t a with h0|h2
    · rw [h0]
    · rw [h2,d]
  · intro a b r s
    rcases (by decide +kernel : ∀ u x y, odd x = odd y → shift x = shift y →
        x = y ∨ prod u x 2 = y) t a b r s with h0|h2
    · rw [h0]
    · rw [← h2,z]

def character (t : Bool) (f : E → Bool) :=
  ∀ a b, f (prod t a b) = (f a ^^ f b)
def rep (x y : Bool) : E := if x then (if y then 5 else 1) else (if y then 4 else 0)
theorem form (t : Bool) (f : E → Bool) (h : character t f) (a : E) :
    f a = ((odd a && f 1) ^^ (shift a && f 4)) := by
  have c := factors Bool.xor Bool.xor_comm (by decide +kernel) t f h
  have eq : odd a = odd (rep (odd a) (shift a)) ∧
      shift a = shift (rep (odd a) (shift a)) := by
    exact (by decide +kernel : ∀ b, odd b = odd (rep (odd b) (shift b)) ∧
      shift b = shift (rep (odd b) (shift b))) a
  have r : f 5 = (f 1 ^^ f 4) := by
    rw [← h]
    exact congrArg f (by cases t <;> rfl)
  have u : f 0 = false := (c.1 0).symm.trans (Bool.xor_self _)
  rw [c.2 a (rep (odd a) (shift a)) eq.1 eq.2]
  cases odd a <;> cases shift a <;> simp [rep,u,r]

abbrev Gate := E → E → Bool
def Bi (t : Bool) (j : Gate) :=
  (∀ b, character t (fun a => j a b)) ∧ (∀ a, character t (j a))
def Tensorator (t : Bool) (j : Gate) :=
  (∀ a, j 0 a = false ∧ j a 0 = false) ∧
  ∀ a b c, (j a b ^^ j (prod t a b) c) = (j b c ^^ j a (prod t b c))
theorem coherent {t j} (b : Bi t j) : Tensorator t j := by
  constructor
  · intro a
    constructor
    · simpa [odd,shift] using form t _ (b.1 a) 0
    · simpa [odd,shift] using form t _ (b.2 a) 0
  · intro a x c
    have z : j (prod t a x) c = (j a c ^^ j x c) := b.1 c a x
    rw [z,b.2 a]
    exact (by decide +kernel : ∀ i k l : Bool, (i ^^ (k ^^ l)) = (l ^^ (i ^^ k))) _ _ _

-- Four independent entries on the two generators.
structure Code where
  p : Bool
  q : Bool
  r : Bool
  s : Bool
  deriving DecidableEq
def phaseBit (k : Code) (x e y f : Bool) :=
  (x && ((y && k.p) ^^ (f && k.q))) ^^ (e && ((y && k.r) ^^ (f && k.s)))
def gate (k : Code) : Gate := fun a b => phaseBit k (odd a) (shift a) (odd b) (shift b)
def extract (j : Gate) : Code := ⟨j 1 1,j 1 4,j 4 1,j 4 4⟩
theorem classify {t : Bool} {j : Gate} (h : Bi t j) : j = gate (extract j) := by
  funext a b
  have e : j a b = ((odd a && j 1 b) ^^ (shift a && j 4 b)) := form t _ (h.1 b) a
  rw [e,form t _ (h.2 1) b,form t _ (h.2 4) b]
  rfl
theorem distinct (k : Code) : extract (gate k) = k := by
  exact (by decide +kernel : ∀ p q r s : Bool, extract (gate ⟨p,q,r,s⟩) = ⟨p,q,r,s⟩) k.p k.q k.r k.s
theorem bi (t : Bool) (k : Code) : Bi t (gate k) := by
  constructor
  · intro c a b
    simp only [gate,(grading t a b).1,(grading t a b).2,phaseBit]
    exact (by decide +kernel : ∀ x y u v w l : Bool,
      (((x ^^ y) && w) ^^ ((u ^^ v) && l)) =
      (((x && w) ^^ (u && l)) ^^ ((y && w) ^^ (v && l)))) _ _ _ _ _ _
  · intro c a b
    simp only [gate,(grading t a b).1,(grading t a b).2,phaseBit]
    have e : ∀ x y z : Bool, ((x ^^ y) && z) = ((x && z) ^^ (y && z)) := by decide +kernel
    have f : ∀ x y z : Bool, (z && (x ^^ y)) = ((z && x) ^^ (z && y)) := by decide +kernel
    simp only [e,f]
    exact (by decide +kernel : ∀ a b c d e f g h : Bool,
      (((a ^^ b) ^^ (c ^^ d)) ^^ ((e ^^ f) ^^ (g ^^ h))) =
      (((a ^^ c) ^^ (e ^^ g)) ^^ ((b ^^ d) ^^ (f ^^ h)))) _ _ _ _ _ _ _ _
theorem exactly {t : Bool} (j : Gate) : Bi t j ↔ ∃ k, j = gate k ∧ ∀ v, j = gate v → v = k := by
  constructor
  · intro h
    refine ⟨extract j,classify h,?_⟩
    intro k e
    rw [e,distinct]
  · rintro ⟨k,rfl,_⟩; exact bi t k

-- The previous reflection has a concrete failure in the detector slot.
def old (a b : E) := odd a && (b == 2)
theorem old_fails (t : Bool) : ¬ Bi t old ∧ ¬ Tensorator t old := by
  constructor
  · intro h
    have z := h.2 1 1 1
    exact (by decide +kernel : ∀ t, old 1 (prod t 1 1) ≠ (old 1 1 ^^ old 1 1)) t z
  · intro h
    have z := h.2 1 1 1
    exact (by decide +kernel : ∀ t, (old 1 1 ^^ old (prod t 1 1) 1) ≠
      (old 1 1 ^^ old 1 (prod t 1 1))) t z

-- Use the mixed form. On a matrix block it applies Z to the first
-- factor exactly when the endpoints of the second differ.
def mixed : Code := ⟨false,true,false,false⟩
def symmetric : Code := ⟨true,false,false,false⟩
def idle : Code := ⟨false,false,false,false⟩
theorem laws (t : Bool) :
    (Bi t (gate mixed) ∧ Tensorator t (gate mixed)) ∧
    (Bi t (gate symmetric) ∧ Tensorator t (gate symmetric)) ∧
    (∀ a b, gate mixed a b = (odd a && shift b)) ∧
    (∀ a b, gate symmetric a b = (odd a && odd b)) :=
  ⟨⟨bi t _,coherent (bi t _)⟩,⟨bi t _,coherent (bi t _)⟩,by decide +kernel,by decide +kernel⟩

def z (u : Bool) (a : Q) := if u then mul 4 a else a
theorem central : (∀ u v a, z u (z v a) = z (u ^^ v) a) ∧
    (∀ u a, X (z u a) = X a ∧ Y (z u a) = Y a) ∧
    (∀ u g a, z u (mul g a) = mul g (z u a)) ∧
    (∀ t e u g a, phase t e g (z u a) = phase t e g a) ∧
    (∀ t e a, phase t e 4 a = false) :=
  ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel⟩
theorem natural {V W : Type} (f : V → W) (Z : V → V) (Z' : W → W)
    (intertwines : ∀ a, f (Z a) = Z' (f a)) (e : Bool) (v : V) :
    f (if e then Z v else v) = (if e then Z' (f v) else f v) := by
  cases e
  · rfl
  · exact intertwines _
theorem on_wires : (∀ a b e, (z e a,z e b) = (if e then (mul 4 a,mul 4 b) else (a,b))) ∧
    (∀ a e f, z (e ^^ f) a = z e (z f a)) :=
  ⟨by decide +kernel,fun a e f => (central.1 e f a).symm⟩

-- Loop basis (a,b), both arrows of offset e = y(a) xor y(b).
-- Shared translation g, local central shifts, cyclic rotation, trace.
def ebit (a b : Q) := Y a ^^ Y b
def entry (t e u v : Bool) (g a b : Q) : Int :=
  if ebit a b = e ∧ b = z u (mul g a) ∧ a = z v (mul g b) then
    sign (phase t e g a ^^ phase t e g b)
  else 0
def selected (t e u v : Bool) (g a : Q) :=
  entry t e u v g a (z u (mul g a))
theorem only_pair (t e u v : Bool) (g a b : Q) :
    entry t e u v g a b =
    if b = z u (mul g a) then selected t e u v g a else 0 := by
  by_cases h : b = z u (mul g a)
  · subst b; simp [selected]
  · simp [entry,h]
theorem collapse : ∀ t e u v g a, selected t e u v g a =
    if Y g = e ∧ mul g g = z (u ^^ v) 0 then sign (t && e && X g) else 0 := by
  decide +kernel
def branch (t e u v : Bool) := sumQ fun g => sumQ (selected t e u v g)
def answer (t e d : Bool) : Int := if e then (if d && !t then 32 else 0) else 16
theorem branches : ∀ t e u v, branch t e u v = answer t e (u ^^ v) := by
  decide +kernel

-- Walsh expansion of an arbitrary interaction in the two involutions.
def sum2 (f : Bool → Int) := f false + f true
def coeff (k : Code) (e u v : Bool) :=
  sum2 fun x => sum2 fun y =>
    sign (phaseBit k x e y e ^^ (u && x) ^^ (v && y))
def sector (k : Code) (t e : Bool) :=
  sum2 fun u => sum2 fun v => coeff k e u v * branch t e u v
def signal (k : Code) := k.p ^^ k.q ^^ k.r
def num (k : Code) (t : Bool) := sector k t false + sector k t true
def scalar (k : Code) (t : Bool) := num k t / 32
theorem inverse_walsh (k : Code) (e x y : Bool) :
    (sum2 fun u => sum2 fun v => coeff k e u v * sign ((u && x) ^^ (v && y))) =
    4 * sign (phaseBit k x e y e) := by
  have m : ∀ a b c d x y : Bool,
      (sum2 fun u => sum2 fun v =>
        (sum2 fun i => sum2 fun j => sign ((if i then (if j then a else b) else
          (if j then c else d)) ^^ (u && i) ^^ (v && j))) *
           sign ((u && x) ^^ (v && y))) =
        4 * sign (if x then (if y then a else b) else (if y then c else d)) := by decide +kernel
  have h := m (phaseBit k true e true e) (phaseBit k true e false e)
    (phaseBit k false e true e) (phaseBit k false e false e) x y
  cases x <;> cases y <;> exact h

theorem sectors (k : Code) (t : Bool) :
    sector k t false = 64 ∧ sector k t true =
       (if signal k && !t then 128 * sign k.s else 0) := by
  have h : ∀ p q r s t : Bool, sector ⟨p,q,r,s⟩ t false = 64 ∧
      sector ⟨p,q,r,s⟩ t true = (if (p ^^ q ^^ r) && !t then 128 * sign s else 0) := by
    simp only [sector,branches]
    decide +kernel
  exact h k.p k.q k.r k.s t
theorem formula (k : Code) (t : Bool) :
    scalar k t = if signal k && !t then (if k.s then -2 else 6) else 2 := by
  rw [scalar,num,(sectors k t).1,(sectors k t).2]
  cases signal k <;> cases k.s <;> cases t <;> decide +kernel

def record (k : Code) (t : Bool) := (Separate.read t,scalar k t)
theorem exact_test (k : Code) : Recover (record k) ↔ signal k = true := by
  change (∃ d : {y // ∃ t, record k t = y} → Bool, ∀ t, d ⟨record k t,t,rfl⟩ = id t) ↔ _
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h
    cases h0 : signal k
    · have a : record k false = record k true :=
        Prod.ext Separate.collision (by change scalar k false = scalar k true; simp [formula,h0])
      have z := h false true a
      contradiction
    · rfl
  · intro h a b e
    have r : scalar k a = scalar k b := congrArg Prod.snd e
    cases a <;> cases b <;> cases s : k.s <;> simp [formula,h,s] at r ⊢
theorem decode (k : Code) (h : signal k = true) (t : Bool) :
    decide (scalar k t = 2) = t := by
  rw [formula,h]
  cases t <;> cases k.s <;> decide +kernel

-- Single central action, with no Walsh expansion needed.
def direct (t : Bool) :=
  (branch t false false false + branch t true true false) / 8
theorem observed (t : Bool) :
    scalar idle t = 2 ∧ direct t = scalar mixed t ∧
    direct t = scalar symmetric t ∧ direct t = (if t then 2 else 6) := by
  simp only [direct,branches,formula]
  cases t <;> decide +kernel

def ProductSign (j : Gate) :=
  ∃ f g : E → Bool, ∀ a b, j a b = (f a ^^ g b)
theorem pure_trivial {t : Bool} {j : Gate} (h : Tensorator t j) (p : ProductSign j) :
    j = gate idle := by
  obtain ⟨f,g,w⟩ := p
  funext a b
  have u := (h.1 b).1
  have v := (h.1 a).2
  have l := (h.1 0).1
  rw [w] at u v l
  rw [w]
  have o : (f a ^^ g b) = false := (by decide +kernel : ∀ x y z k : Bool,
    (x ^^ k) = false → (z ^^ y) = false → (x ^^ y) = false → (z ^^ k) = false) _ _ _ _ u v l
  rw [o]
  simp [gate,idle,phaseBit]
theorem minimum :
    (¬ Recover Separate.read) ∧ (¬ Recover (record idle)) ∧
    (∀ t, Tensorator t (gate mixed) ∧ Bi t (gate mixed) ∧ decide (direct t = 2) = t) ∧
    (∀ t k, Bi t (gate k) → ProductSign (gate k) → ¬ Recover (record k)) := by
  refine ⟨Separate.impossible,?_,?_,?_⟩
  · rw [exact_test]; decide +kernel
  · intro t
    exact ⟨coherent (bi t _),bi t _,by rw [(observed t).2.1];exact decode mixed rfl t⟩
  · intro t k b p
    have h := congrArg extract (pure_trivial (coherent b) p)
    rw [distinct,distinct] at h
    rw [h,exact_test]
    decide +kernel

-- Reversing the lift of the central involution interchanges the two
-- exchange grades while keeping the rotation grades.
def shear (k : Code) : Code :=
  ⟨k.p,k.q ^^ k.p,k.r ^^ k.p,k.s ^^ signal k⟩
theorem lift_change (k : Code) (x e y f : Bool) :
    phaseBit (shear k) x e y f = phaseBit k (x ^^ e) e (y ^^ f) f := by
  exact (by decide +kernel : ∀ p q r s x e y f : Bool,
      phaseBit (shear ⟨p,q,r,s⟩) x e y f =
      phaseBit ⟨p,q,r,s⟩ (x ^^ e) e (y ^^ f) f) k.p k.q k.r k.s x e y f
theorem signal_lift (k : Code) : signal (shear k) = signal k :=
  (by decide +kernel : ∀ p q r s : Bool, signal (shear ⟨p,q,r,s⟩) =
    signal ⟨p,q,r,s⟩) k.p k.q k.r k.s
theorem fixed_lift (k : Code) (h : shear k = k) : ¬ Recover (record k) := by
  have e : (k.s ^^ signal k) = k.s := congrArg Code.s h
  rw [exact_test]
  exact (by decide +kernel : ∀ x y : Bool, (x ^^ y) = x → y ≠ true) _ _ e
theorem robust (t lift : Bool) :
    decide (scalar (if lift then shear mixed else mixed) t = 2) = t ∧
    decide (scalar (if lift then shear symmetric else symmetric) t = 2) = t := by
  rw [formula,formula]
  cases t <;> cases lift <;> decide +kernel

-- Every one of the 16 gates is a scalar coboundary on each fusion law.
-- The experimental comparison treats the gate as an operation, not a
-- cohomology class. The trivialization may depend on the fusion law.
def rephase (t : Bool) (k : Code) (a : E) :=
  let e := (shift a).toNat
  let x := (odd a).toNat
  (k.p.toNat*x + (k.q.toNat+k.r.toNat)*(a.val%4+t.toNat*e) +
    2*k.q.toNat*x*e + k.s.toNat*e)%4
theorem gauge (t : Bool) (k : Code) (a b : E) :
    (rephase t k a + rephase t k b)%4 =
      (rephase t k (prod t a b) + 2*(gate k a b).toNat)%4 := by
  exact (by decide +kernel : ∀ (t p q r s : Bool) (a b : E),
    (rephase t ⟨p,q,r,s⟩ a + rephase t ⟨p,q,r,s⟩ b)%4 =
    (rephase t ⟨p,q,r,s⟩ (prod t a b) + 2*(gate ⟨p,q,r,s⟩ a b).toNat)%4)
    t k.p k.q k.r k.s a b

-- On the old diagonal helper circuit only powers 0 and 2 occur.
def oldRow (k : Code) (n : Fin 4) :=
  if n = 0 then coeff k false false false else
  if n = 2 then coeff k false false true else 0
theorem old_blind (k : Code) :
    ¬ Recover (fun t => (Separate.read t,Separate.score (oldRow k) t)) := by
  rw [Separate.sharp]
  simp (config := {decide := true}) [oldRow]

-- Unit-normalized mixed sign has product rank exactly two.
def splitTerm (x y : Bool) : Int :=
  (if y then 0 else 1) + sign x * (if y then 1 else 0)
theorem rank_two (t : Bool) :
    (∀ a b, sign (gate mixed a b) = splitTerm (odd a) (shift b)) ∧
    ¬ ProductSign (gate mixed) := by
  constructor
  · decide +kernel
  · intro h
    exact minimum.2.2.2 t mixed (bi t _) h ((exact_test mixed).mpr rfl)

-- Actual diagonal sum before solving for the second input label.
theorem contraction (t e u v : Bool) (g a : Q) :
    sumQ (entry t e u v g a) = selected t e u v g a := by
  have r : entry t e u v g a =
      (fun b => if z u (mul g a) = b then selected t e u v g a else 0) := by
    funext b
    rw [only_pair]
    by_cases h : b = z u (mul g a)
    · subst b; simp
    · simp [h,Ne.symm h]
  rw [r,Separate.select_row]
def loopTrace (t e u v : Bool) :=
  sumQ fun g => sumQ fun a => sumQ (entry t e u v g a)
theorem physical (t : Bool) :
    (loopTrace t false false false + loopTrace t true true false) / 8 =
    (if t then 2 else 6) := by
  simp only [loopTrace,contraction]
  exact (observed t).2.2.2
-- Swap of the cyclic starting point and the mixed action preserve the
-- closed-loop grades. There is no independently chosen global shift.
theorem closed_maps :
    (∀ a b, ebit a b = ebit b a) ∧
    (∀ g a b, ebit (mul g a) (mul g b) = ebit a b) ∧
    (∀ a b, ebit (z (ebit a b) a) b = ebit a b) ∧
    (∀ t e g a b, (phase t e g a ^^ phase t e g b) =
      (phase t e g b ^^ phase t e g a)) :=
  ⟨by decide +kernel,by decide +kernel,by decide +kernel,
    fun _ _ _ _ _ => Bool.xor_comm _ _⟩
def menu : List Code :=
  [false,true].flatMap fun p => [false,true].flatMap fun q =>
    [false,true].flatMap fun r => [false,true].map fun s => ⟨p,q,r,s⟩
theorem census :
    menu.length = 16 ∧ menu.Nodup ∧ (menu.filter signal).length = 8 ∧
    (∀ p q r s, (⟨p,q,r,s⟩ : Code) ∈ menu) := by decide +kernel
-- A class-only observation must agree with the trivial class on every
-- coboundary. The trivial class is given a common reading in both charts.
def Coboundary (t : Bool) (j : Gate) :=
  ∃ c : E → Nat, c 0 = 0 ∧ ∀ a b, (c a + c b)%4 =
    (c (prod t a b) + 2*(j a b).toNat)%4
theorem all_trivial {t : Bool} {j : Gate} (h : Bi t j) : Coboundary t j := by
  rw [classify h]
  refine ⟨rephase t (extract j),?_,gauge t (extract j)⟩
  have z : ∀ t p q r s, rephase t ⟨p,q,r,s⟩ 0 = 0 := by decide +kernel
  exact z t _ _ _ _
theorem class_collision {Y : Type} (see : Bool → Gate → Y) (base : Y)
    (h : ∀ t j, Coboundary t j → see t j = base) :
    ¬ Recover (fun t => (Separate.read t, fun k => see t (gate k))) := by
  intro r
  have e : (Separate.read false,fun k => see false (gate k)) =
      (Separate.read true,fun k => see true (gate k)) := by
    apply Prod.ext Separate.collision
    funext k
    exact (h false _ (all_trivial (bi false k))).trans (h true _ (all_trivial (bi true k))).symm
  have w := (Obelisk.recovery_iff_constant_on_fibres _ id).mp r false true e
  contradiction
-- An unsigned instrument sees the magnitude only. The central lift
-- is unknown but fixed across queries in a single experiment.
def flipped (k : Code) (l : Bool) := if l then shear k else k
def mag (k : Code) (l t : Bool) := (scalar (flipped k l) t).natAbs
def other : Code := ⟨false,true,false,true⟩
def unsignedOne (k : Code) (x : Bool × Bool) := (Separate.read x.1,mag k x.2 x.1)
theorem hide (k : Code) :
    unsignedOne k (false,!k.s) = unsignedOne k (true,!k.s) := by
  apply Prod.ext Separate.collision
  change mag k (!k.s) false = mag k (!k.s) true
  simp only [mag,formula]
  exact (by decide +kernel : ∀ p q r s : Bool,
    let u := flipped ⟨p,q,r,s⟩ (!s)
    (if signal u && !false then (if u.s then (-2 : Int) else 6) else 2).natAbs =
    (if signal u && !true then (if u.s then (-2 : Int) else 6) else 2).natAbs)
    k.p k.q k.r k.s
theorem unsigned_lower (k : Code) :
    ¬ (∃ d : {y // ∃ x, unsignedOne k x = y} → Bool,
       ∀ x, d ⟨unsignedOne k x,x,rfl⟩ = x.1) := by
  intro p
  have e := (Obelisk.recovery_iff_constant_on_fibres _ Prod.fst).mp p
    (false,!k.s) (true,!k.s) (hide k)
  contradiction
theorem unsigned_upper (l t : Bool) :
    decide (mag mixed l t + mag other l t = 4) = t := by
  simp only [mag,formula]
  cases l <;> cases t <;> decide +kernel
end TC

namespace IC
open Cups Tower
open ObeliskV6.Bridges.QuaternionClass (Q mul)
open TC (Code shear phaseBit)
set_option maxHeartbeats 18000000
set_option maxRecDepth 10000

-- Both inputs are relabelled at once, even when their offsets differ.
def Fixed (k : Code) : Prop := shear k = k
instance (k : Code) : Decidable (Fixed k) := inferInstanceAs (Decidable (shear k = k))
theorem fixed_rule (k : Code) :
    Fixed k ↔ k.p = false ∧ k.q = k.r :=
  (by decide +kernel : ∀ p q r s, Fixed ⟨p,q,r,s⟩ ↔ p = false ∧ q = r) k.p k.q k.r k.s
theorem four : (TC.menu.filter (fun k => decide (Fixed k))).length = 4 := by
  decide +kernel
def weight (k : Code) (e f u v : Bool) : Int :=
  TC.sum2 fun x => TC.sum2 fun y =>
    sign (phaseBit k x e y f ^^ (u && x) ^^ (v && y))
theorem paired (k : Code) (h : Fixed k) (e f u v : Bool) :
    weight k e f u v = if u = (k.q && f) ∧ v = (k.q && e)
      then 4 * sign (k.s && e && f) else 0 := by
  obtain ⟨a,b⟩ := (fixed_rule k).mp h
  cases k with
  | mk p q r s =>
    change p = false at a
    change q = r at b
    subst p; subst r
    exact (by decide +kernel : ∀ q s e f u v,
      weight ⟨false,q,q,s⟩ e f u v = if u = (q && f) ∧ v = (q && e)
        then 4 * sign (s && e && f) else 0) q s e f u v
theorem even_support (k : Code) (h : Fixed k) (e f u v : Bool)
    (nz : weight k e f u v ≠ 0) : (u && e) = (v && f) := by
  rw [paired k h] at nz
  split at nz
  · next r =>
      rw [r.1,r.2]
      exact (by decide +kernel : ∀ q e f : Bool, ((q && f) && e) = ((q && e) && f)) _ _ _
  · contradiction
theorem support_iff (k : Code) :
    Fixed k ↔ ∀ e f u v, weight k e f u v ≠ 0 → (u && e) = (v && f) := by
  exact (by decide +kernel : ∀ p q r s, Fixed ⟨p,q,r,s⟩ ↔
    ∀ e f u v, weight ⟨p,q,r,s⟩ e f u v ≠ 0 → (u && e) = (v && f))
    k.p k.q k.r k.s

-- Replace full tag conservation by parity for all tests whose finite
-- difference along the centre is constant.
def Compatible (f : Q → Bool) (d : Bool) := ∀ a, f (mul 4 a) = (f a ^^ d)
def Match (u v : Path) := ∀ f d, Compatible f d → par f u = par f v
theorem constant_ok : Compatible (fun _ => true) false := by unfold Compatible; decide +kernel
theorem x_ok : Compatible X false := by unfold Compatible; decide +kernel
theorem y_ok : Compatible Y false := by unfold Compatible; decide +kernel
theorem translate {u v : Path} (m : Match u v) (g : Q) : Match (move g u) (move g v) := by
  intro f d h
  rw [slide,slide]
  apply m _ d
  intro a
  change f (mul g (mul 4 a)) = _
  rw [show mul g (mul 4 a) = mul 4 (mul g a) from (TC.central.2.2.1 true g a).symm]
  exact h _
theorem par_xor (w : Path) (f g : Q → Bool) :
    par (fun a => f a ^^ g a) w = (par f w ^^ par g w) := by
  induction w with
  | nil => rfl
  | cons z w ih =>
    rw [par,par,par,ih]
    exact (by decide +kernel : ∀ i j k l m : Bool,
      ((i && (j ^^ k)) ^^ (l ^^ m)) = (((i && j) ^^ l) ^^ ((i && k) ^^ m))) _ _ _ _ _
theorem par_mask (w : Path) (f : Q → Bool) (b : Bool) :
    par (fun a => b && f a) w = (b && par f w) := by
  induction w with
  | nil => simp [par]
  | cons z w ih =>
    rw [par,par,ih]
    exact (by decide +kernel : ∀ i j k l : Bool,
      ((i && (j && k)) ^^ (j && l)) = (j && ((i && k) ^^ l))) _ _ _ _
theorem par_const (w : Path) (b : Bool) :
    par (fun _ => b) w = (b && par (fun _ => true) w) := by
  simpa using par_mask w (fun _ => true) b

-- A block may acquire a central shift even under further induction.
def spin (b : Bool) (u : Forest) := if b then eps 4 u else u
theorem spin_cost (b : Bool) (u : Forest) : cost (spin b u) = cost u := by
  cases b
  · rfl
  · have h := eps_cost 4 u
    rw [tag_cost,factor] at h
    have a : ∀ w, exponent true 4 w = false := by
      intro w
      induction w with
      | nil => rfl
      | cons z w ih => rw [exponent,TC.central.2.2.2.2,ih]; rfl
    rw [a] at h
    simpa [spin,charge,show X 4 = false from rfl] using h.symm
theorem spin_effect (f : Q → Bool) (d : Bool) (h : Compatible f d)
    (b : Bool) (u : Forest) :
    par f (flatten (spin b u)) = (par f (flatten u) ^^ (d && (b && total u))) := by
  cases b
  · simp [spin]
  · change par f (flatten (eps 4 u)) = _
    rw [eps_flat,slide]
    have z : (fun a => f (mul 4 a)) = (fun a => f a ^^ d) := funext h
    rw [z,par_xor,par_const]
    simp [total]

abbrev Blocks := List (Bool × Forest)
def source : Blocks → Forest
  | [] => []
  | (_,u)::l => u ++ source l
def target : Blocks → Forest
  | [] => []
  | (b,u)::l => spin b u ++ target l
def net : Blocks → Bool
  | [] => false
  | (b,u)::l => (b && total u) ^^ net l
theorem blocks_cost (l : Blocks) : cost (target l) = cost (source l) := by
  induction l with
  | nil => rfl
  | cons z l ih =>
    rcases z with ⟨b,u⟩
    rw [source,target,tensor_cost,tensor_cost,spin_cost,ih]
theorem blocks_effect (l : Blocks) (f : Q → Bool) (d : Bool) (h : Compatible f d) :
    par f (flatten (target l)) = (par f (flatten (source l)) ^^ (d && net l)) := by
  induction l with
  | nil => simp [source,target,net]
  | cons z l ih =>
    rcases z with ⟨b,u⟩
    rw [source,target,net,tensor_flat,tensor_flat,cat,cat,spin_effect f d h,ih]
    exact (by decide +kernel : ∀ a b c d e : Bool,
      ((a ^^ (d && b)) ^^ (c ^^ (d && e))) = ((a ^^ c) ^^ (d && (b ^^ e)))) _ _ _ _ _

-- This overapproximation grants every parity-balanced block shift, in
-- any arity, with arbitrary common coefficients.
inductive Local : Forest → Forest → Bool → Prop where
  | old {u v b} : Separate.Local u v b → Local u v b
  | balanced (l : Blocks) : net l = false → Local (source l) (target l) false
  | induce (g) {u v b} : Local u v b → Local (push g u) (push g v) b
  | tensor {u v a d b c} : Local u v b → Local a d c → Local (u++a) (v++d) (b ^^ c)
  | turn {u v b} : Local u v b → Local (mate v) (mate u) b
  | adj {u v b} : Local u v b → Local v u b
  | seq {u v w b c} : Local u v b → Local v w c → Local u w (b ^^ c)
theorem admitted (k : Code) (h : Fixed k) (u v : Forest) (i j : Bool)
    (nz : weight k (total u) (total v) i j ≠ 0) :
    Local (u ++ v) (spin i u ++ spin j v) false := by
  have b := even_support k h _ _ _ _ nz
  have n : net [(i,u),(j,v)] = false := by simp [net,b]
  simpa [source,target] using Local.balanced _ n

theorem conserved {u v b} (a : Local u v b) :
    Match (flatten u) (flatten v) ∧ b = (cost u ^^ cost v) := by
  induction a with
  | old p =>
    obtain ⟨s,r⟩ := flattening (Mono.eliminate (Separate.erase p))
    exact ⟨fun f _ _ => s f,r⟩
  | balanced l h =>
    refine ⟨fun f d e => ?_,?_⟩
    · rw [blocks_effect l f d e,h]; simp
    · rw [blocks_cost]; simp
  | @induce g u v b _ ih =>
    rw [tag_flat,tag_flat,tag_cost,tag_cost]
    refine ⟨translate ih.1 g,?_⟩
    have e : localBits true g (flatten u) = localBits true g (flatten v) := by
      rw [factor,factor]; unfold charge; rw [ih.1 X false x_ok]
    rw [e,ih.2]
    exact (by decide +kernel : ∀ a b c : Bool, (b ^^ c) = ((a ^^ b) ^^ (a ^^ c))) _ _ _
  | tensor _ _ ih ik =>
    rw [tensor_flat,tensor_flat,tensor_cost,tensor_cost,ih.2,ik.2]
    refine ⟨?_,(by decide +kernel : ∀ a b c d : Bool,
      ((a ^^ b) ^^ (c ^^ d)) = ((a ^^ c) ^^ (b ^^ d))) _ _ _ _⟩
    intro f d h
    rw [cat,cat,ih.1 f d h,ik.1 f d h]
  | turn _ ih =>
    rw [mate_flat,mate_flat,mate_cost,mate_cost]
    exact ⟨fun f d h => by rw [rev _ f,rev _ f,ih.1 f d h],by rw [ih.2,Bool.xor_comm]⟩
  | adj _ ih => exact ⟨fun f d h => (ih.1 f d h).symm,by rw [ih.2,Bool.xor_comm]⟩
  | seq _ _ ih ik =>
    exact ⟨fun f d h => (ih.1 f d h).trans (ik.1 f d h),by rw [ih.2,ik.2]; simp⟩

-- Explicit endpoint correction for the shared translation on a closed path.
def mark (b : Bool) (a : Q) := decide (4 ≤ a.val) ^^ (!b && X a && Y a)
def potential (w : Path) := par X w && par (mark (par Y w)) w
theorem mark_ok : ∀ b, Compatible (mark b) true := by unfold Compatible; decide +kernel
theorem mark_rule : ∀ b g a, mark b (mul g a) =
    (((mark b a ^^ mark b g) ^^ ((X g ^^ (b && Y g)) && X a)) ^^
      ((Y g ^^ (!b && X g)) && Y a)) := by decide +kernel
theorem stable {u v : Path} (h : Match u v) : potential u = potential v := by
  unfold potential
  rw [h X false x_ok,h Y false y_ok,h _ true (mark_ok _)]
theorem delta (g : Q) (w : Path) (hw : Closed w) :
    charge g w = (potential w ^^ potential (move g w)) := by
  have a : par X (move g w) = par X w := by rw [shifted,hw]; simp
  have b : par Y (move g w) = par Y w := by
    have e : (fun k => Y (mul g k)) = (fun k => Y k ^^ Y g) :=
      funext ((by decide +kernel : ∀ g k, Y (mul g k) = (Y k ^^ Y g)) g)
    rw [slide,e,par_xor,par_const,hw]; simp
  have c : (fun k => mark (par Y w) (mul g k)) =
      (fun k => ((mark (par Y w) k ^^ mark (par Y w) g) ^^
        ((X g ^^ (par Y w && Y g)) && X k)) ^^
          ((Y g ^^ (!par Y w && X g)) && Y k)) :=
    funext (mark_rule (par Y w) g)
  unfold potential charge
  rw [a,b,slide,c,par_xor,par_xor,par_xor,par_const,hw,par_mask,par_mask,Bool.and_false]
  exact (by decide +kernel : ∀ x y p u v : Bool,
    (u && x) = ((x && p) ^^ (x &&
      (((p ^^ (false && false)) ^^ ((u ^^ (y && v)) && x)) ^^ ((v ^^ (!y && u)) && y))))) _ _ _ _ _

inductive Route : Forest → Forest → Bool → Prop where
  | gate {u v b} : Local u v b → Route u v b
  | vacuum (g u) : Route u (eps g u) (exponent true g u)
  | seq {u v w b c} : Route u v b → Route v w c → Route u w (b ^^ c)
  | adj {u v b} : Route u v b → Route v u b
def correction (u : Forest) := cost u ^^ potential (flatten u)
theorem telescope {u v b} (r : Route u v b) :
    (Closed (flatten u) ↔ Closed (flatten v)) ∧
    (Closed (flatten u) → b = (correction u ^^ correction v)) := by
  induction r with
  | gate p =>
    obtain ⟨s,e⟩ := conserved p
    refine ⟨by unfold Closed; rw [s _ false constant_ok],fun _ => ?_⟩
    unfold correction
    rw [e,stable s]
    exact (by decide +kernel : ∀ a b c : Bool, (a ^^ b) = ((a ^^ c) ^^ (b ^^ c))) _ _ _
  | vacuum g u =>
    refine ⟨by unfold Closed; rw [eps_flat,slide],fun h => ?_⟩
    have k := eps_cost g u
    rw [tag_cost,factor,delta g _ h,Bool.true_and] at k
    unfold correction
    rw [eps_flat]
    exact (by decide +kernel : ∀ a b c d e : Bool,
      ((a ^^ b) ^^ c) = (d ^^ e) → d = ((c ^^ a) ^^ (e ^^ b))) _ _ _ _ _ k
  | seq _ _ ih ik =>
    refine ⟨ih.1.trans ik.1,fun h => ?_⟩
    rw [ih.2 h,ik.2 (ih.1.mp h)]; simp
  | adj _ ih =>
    refine ⟨ih.1.symm,fun h => ?_⟩
    rw [ih.2 (ih.1.mpr h),Bool.xor_comm]
theorem all_depth {u b} (h : Closed (flatten u)) (r : Route u u b) : b = false := by
  rw [(telescope r).2 h,Bool.xor_self]
structure Experiment where
  start : Forest
  closed : Closed (flatten start)
  terms : List {q : Bool × Int // Route start start q.1}
def read (t : Bool) (e : Experiment) :=
  (e.terms.map fun q => sign (t && q.val.1) * q.val.2).sum
theorem collision : read false = read true := by
  funext e
  unfold read
  apply congrArg List.sum
  apply congrArg (fun f => e.terms.map f)
  funext q
  rw [all_depth e.closed q.property]
  rfl
theorem impossible : ¬ Recover read := by
  intro a
  have z := (Obelisk.recovery_iff_constant_on_fibres _ id).mp a false true collision
  contradiction

-- A second closure catches the nonsymmetric rules with p=1 that
-- the bare two-wire cycle misses. Trace F1 on the right of the first
-- wire. The helper returns iff its central translation fixes its tag.
def fixes (v : Bool) := sumQ fun a => if TC.z v a = a then 1 else 0
theorem helper : fixes false = 8 ∧ fixes true = 0 := by decide +kernel
def traceWeight (k : Code) (e u : Bool) :=
  TC.sum2 fun v => weight k e false u v * fixes v
def withHelper (k : Code) (t : Bool) :=
  (TC.sum2 fun e => TC.sum2 fun u =>
    traceWeight k e u * TC.loopTrace t e u false) / 256
theorem plain_branch (t e u v : Bool) :
    TC.loopTrace t e u v = TC.answer t e (u ^^ v) := by
  simp only [TC.loopTrace,TC.contraction]
  exact TC.branches t e u v
theorem helper_values (k : Code) (h : k.p = true) (t : Bool) :
    withHelper k t = if t then 2 else if k.r then 0 else 4 := by
  have z : ∀ q r s t, withHelper ⟨true,q,r,s⟩ t =
      if t then 2 else if r then 0 else 4 := by
    simp only [withHelper,plain_branch]
    decide +kernel
  cases k with
  | mk p q r s =>
    change p = true at h
    subst p
    exact z q r s t
def test (k : Code) (l t : Bool) :=
  if k.p then withHelper (TC.flipped k l) t else TC.scalar (TC.flipped k l) t

theorem single (k : Code) (l t : Bool) :
    decide (test k l t = 2) = (decide (Fixed k) || t) := by
  have p : (TC.flipped k l).p = k.p := by cases l <;> rfl
  have h : TC.signal (TC.flipped k l) = TC.signal k := by
    cases l
    · rfl
    · exact TC.signal_lift k
  by_cases a : k.p = true
  · have f : ¬ Fixed k := fun b => Bool.false_ne_true (((fixed_rule k).mp b).1.symm.trans a)
    rw [test,ite_eq_left a,helper_values _ (p.trans a),decide_eq_false f]
    cases t <;> cases (TC.flipped k l).r <;> decide +kernel
  · have p0 : k.p = false := Bool.eq_false_iff.mpr a
    rw [test,ite_eq_right a,TC.formula,h]
    by_cases f : Fixed k
    · have m : TC.signal k = false := by
        simp [TC.signal,p0,((fixed_rule k).mp f).2]
      simp [f,m]
    · have m : TC.signal k = true := by
        have n : k.q ≠ k.r := fun b => f ((fixed_rule k).mpr ⟨p0,b⟩)
        unfold TC.signal
        rw [p0]
        exact (by decide +kernel : ∀ x y : Bool, x ≠ y → (false ^^ x ^^ y) = true) _ _ n
      rw [m,decide_eq_false f]
      cases t <;> cases (TC.flipped k l).s <;> decide +kernel

def augmented (k : Code) (x : Bool × Bool) := (read x.1,test k x.2 x.1)
theorem exact_boundary (k : Code) :
    (∃ d : {y // ∃ x, augmented k x = y} → Bool,
      ∀ x, d ⟨augmented k x,x,rfl⟩ = x.1) ↔ ¬ Fixed k := by
  constructor
  · intro h f
    have e : ∀ t, test k false t = 2 := by
      intro t
      apply of_decide_eq_true
      rw [single,decide_eq_true f]; rfl
    have a : augmented k (false,false) = augmented k (true,false) :=
      Prod.ext collision ((e false).trans (e true).symm)
    have z := (Obelisk.recovery_iff_constant_on_fibres _ Prod.fst).mp h _ _ a
    contradiction
  · intro h
    refine ⟨fun y => decide (y.val.2 = 2),fun x => ?_⟩
    change decide (test k x.2 x.1 = 2) = x.1
    rw [single,decide_eq_false h]; rfl

theorem minimum :
    (¬ Recover read) ∧ (∀ l t, decide (test TC.mixed l t = 2) = t) ∧
    (∀ k, ¬ Fixed k → ∀ l t, decide (test k l t = 2) = t) := by
  refine ⟨impossible,fun l t => ?_,fun k h l t => ?_⟩
  · rw [single,decide_eq_false (by decide +kernel : ¬ Fixed TC.mixed)]; rfl
  · rw [single,decide_eq_false h]; rfl
-- Stronger version for a common normalized scalar tensorator.
-- Here we drop multiplicativity in either slot. We do demand that
-- the *same* numerical table obey both pentagons and the relabellings.
open Obelisk.Readings.ClosureMemory (E prod shift)
def perm (i a : E) : E :=
  ⟨(((if i.val < 4 then a.val % 4 else 4 - a.val % 4) +
      (i.val % 4) * (a.val / 4)) % 4 + 4*(a.val/4))%8,Nat.mod_lt _ (by decide)⟩
theorem automorphisms :
    (∀ i a, shift (perm i a) = shift a) ∧
    (∀ t i a b, perm i (prod t a b) = prod t (perm i a) (perm i b)) ∧
    (∀ i a b, perm i a = perm i b → a = b) ∧
    (∀ i a, TC.odd (perm i a) = (TC.odd a ^^ (TC.odd i && shift a))) :=
  ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel⟩
theorem fixed_iff_perms (k : Code) :
    Fixed k ↔ ∀ i a b, TC.gate k (perm i a) (perm i b) = TC.gate k a b := by
  constructor
  · intro h i a b
    unfold TC.gate
    rw [automorphisms.1,automorphisms.1,automorphisms.2.2.2,automorphisms.2.2.2]
    cases TC.odd i
    · simp
    · simp only [Bool.true_and,← TC.lift_change,show shear k = k from h]
  · intro h
    have m : TC.gate (shear k) = TC.gate k := by
      funext a b
      have e := h 1 a b
      unfold TC.gate at *
      rw [automorphisms.1,automorphisms.1,automorphisms.2.2.2,automorphisms.2.2.2,
        show TC.odd 1 = true from rfl,Bool.true_and,Bool.true_and] at e
      rw [TC.lift_change,e]
    have e := congrArg TC.extract m
    rw [TC.distinct,TC.distinct] at e
    exact e

structure Common {P : Type} (op : P → P → P) (o : P) (j : E → E → P) : Prop where
  idl : ∀ a, op o a = a
  idr : ∀ a, op a o = a
  left : ∀ a b c, op a b = op a c → b = c
  right : ∀ a b c, op b a = op c a → b = c
  unit : ∀ a, j 0 a = o ∧ j a 0 = o
  pent : ∀ t a b c, op (j a b) (j (prod t a b) c) = op (j b c) (j a (prod t b c))
  inv : ∀ i a b, j (perm i a) (perm i b) = j a b

variable {P : Type} {op : P → P → P} {o : P} {j : E → E → P}
theorem common_neutral (h : Common op o j) (a : E) (ha : shift a = false) :
    j 2 a = o ∧ j a 2 = o := by
  have r : prod true 4 a = prod false 4 a ∧ prod true a 4 = prod false a 4 :=
    (by decide +kernel : ∀ x, shift x = false →
      prod true 4 x = prod false 4 x ∧ prod true x 4 = prod false x 4) a ha
  have u := h.pent true 4 4 a
  have v := h.pent true a 4 4
  rw [r.1,← h.pent false 4 4 a] at u
  rw [r.2,h.pent false a 4 4] at v
  exact ⟨(h.left _ _ _ u).trans (h.unit a).1,
    (h.left _ _ _ v.symm).trans (h.unit a).2⟩

theorem common_central (h : Common op o j) (a : E) : j 2 a = o ∧ j a 2 = o := by
  by_cases e : shift a = false
  · exact common_neutral h a e
  have neut := common_neutral h 1 rfl
  have p : j 3 4 = j 1 4 := h.inv 4 1 4
  have q : j 1 6 = j 1 4 := h.inv 2 1 4
  have r : j 4 3 = j 4 1 := h.inv 4 4 1
  have s : j 6 1 = j 4 1 := h.inv 2 4 1
  have u : op (j 1 2) (j 3 4) = op (j 2 4) (j 1 6) := h.pent false 1 2 4
  have v : op (j 4 2) (j 6 1) = op (j 2 1) (j 4 3) := h.pent false 4 2 1
  rw [neut.2,p,q] at u
  rw [neut.1,r,s] at v
  obtain ⟨i,hi,hi'⟩ := (by decide +kernel :
    ∀ x, shift x ≠ false → ∃ i, perm i 2 = 2 ∧ perm i 4 = x) a e
  have l := h.inv i 2 4
  have m := h.inv i 4 2
  rw [hi,hi'] at l m
  exact ⟨l.trans (h.right _ _ _ u.symm),m.trans (h.right _ _ _ v)⟩

theorem descends (h : Common op o j) (a b : E) :
    j a b = j (TC.rep (TC.odd a) (shift a)) (TC.rep (TC.odd b) (shift b)) := by
  have l := h.pent false 2 a b
  rw [(common_central h a).1,(common_central h _).1,h.idl,h.idr] at l
  have r (x : E) := h.pent false x b 2
  have u (x : E) : j x b = j x (prod false b 2) := by
    have q := r x
    rw [(common_central h _).2,(common_central h _).2,h.idr,h.idl] at q
    exact q
  have m : ∀ x, (TC.rep (TC.odd x) (shift x) = x ∨ TC.rep (TC.odd x) (shift x) = prod false 2 x) ∧
      (TC.rep (TC.odd x) (shift x) = x ∨ TC.rep (TC.odd x) (shift x) = prod false x 2) := by
    decide +kernel
  calc
    _ = j (TC.rep (TC.odd a) (shift a)) b := by
      rcases (m a).1 with z|z
      · rw [z]
      · rw [z,l]
    _ = _ := by
      rcases (m b).2 with z|z
      · rw [z]
      · rw [z,← u]

def component (j : E → E → P) (e f x y : Bool) :=
  j (TC.rep x e) (TC.rep y f)
theorem simultaneous (h : Common op o j) (e f x y : Bool) :
    component j e f (x ^^ e) (y ^^ f) = component j e f x y := by
  have m := h.inv 1 (TC.rep x e) (TC.rep y f)
  have r : ∀ x e, TC.odd (perm 1 (TC.rep x e)) = (x ^^ e) ∧
      shift (perm 1 (TC.rep x e)) = e := by decide +kernel
  rw [descends h (perm 1 _) (perm 1 _),(r x e).1,(r y f).1,(r x e).2,(r y f).2] at m
  exact m

-- Test a formal Walsh coefficient by any integer function on its values.
-- In particular each phase has as many positive as negative occurrences
-- whenever the shift would violate the even condition.
def formal (j : E → E → P) (readout : P → Int) (e f u v : Bool) :=
  TC.sum2 fun x => TC.sum2 fun y =>
    sign ((u && x) ^^ (v && y)) * readout (component j e f x y)
theorem walsh_cancel (h : Common op o j) (readout : P → Int) (e f u v : Bool)
    (bad : (u && e) ≠ (v && f)) : formal j readout e f u v = 0 := by
  have a := congrArg readout (simultaneous h e f false false)
  have b := congrArg readout (simultaneous h e f false true)
  have c := congrArg readout (simultaneous h e f true false)
  cases e <;> cases f <;> cases u <;> cases v <;>
    simp [formal,TC.sum2,sign] at bad a b c ⊢ <;> omega
theorem common_admitted (h : Common op o j) (u v : Forest) (i l : Bool)
    (r : P → Int) (nz : formal j r (total u) (total v) i l ≠ 0) :
    Local (u ++ v) (spin i u ++ spin l v) false := by
  have b : (i && total u) = (l && total v) := by
    apply Classical.byContradiction
    exact fun a => nz (walsh_cancel h r _ _ _ _ a)
  have n : net [(i,u),(l,v)] = false := by simp [net,b]
  simpa [source,target] using Local.balanced _ n

theorem common_gate (k : Code) (h : Fixed k) : Common Bool.xor false (TC.gate k) := by
  refine ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    (TC.coherent (TC.bi false k)).1,fun t => (TC.coherent (TC.bi t k)).2,
    (fixed_iff_perms k).mp h⟩
-- A nonidentity joint shift is admitted. The sign of each shared k
-- translation is negative on this example, but the two signs cancel.
def ex (a b : Q) : Forest := [⟨[a],true,false⟩,⟨[b],true,false⟩]
def both : Code := ⟨false,true,true,false⟩
theorem nonempty : Fixed both ∧
    Route (ex 0 7) (ex 0 7) false ∧ Closed (flatten (ex 0 7)) := by
  have f : Fixed both := by decide +kernel
  let a : Forest := [⟨[3],true,false⟩]
  let b : Forest := [⟨[0],true,false⟩]
  have s : Local (ex 3 0) (ex 7 4) false :=
    admitted both f a b true true (by decide +kernel)
  have u : Route (ex 0 7) (ex 3 0) true := .vacuum 3 (ex 0 7)
  have v : Route (ex 7 4) (ex 0 7) true := .vacuum 3 (ex 7 4)
  exact ⟨f, Route.seq (Route.seq u (Route.gate s)) v,rfl⟩

-- All adaptive classical strategies using only this record also collide.
theorem post {Y : Type} (protocol : (Experiment → Int) → Y) :
    protocol (read false) = protocol (read true) := congrArg protocol collision

-- Both settings used with a hidden but promised nonfixed gate.
-- Neither setting alone is a decoder in that restricted two-setting menu.
def setting (h : Bool) (k : Code) (l t : Bool) :=
  if h then withHelper (TC.flipped k l) t else TC.scalar (TC.flipped k l) t
theorem hidden_lower (h : Bool) : ∃ k, ¬ Fixed k ∧ setting h k false false = setting h k false true := by
  cases h
  · refine ⟨⟨true,false,true,false⟩,by decide +kernel,?_⟩
    simp only [setting,TC.formula]
    decide +kernel
  · refine ⟨TC.mixed,by decide +kernel,?_⟩
    simp only [setting,withHelper,plain_branch]
    decide +kernel
theorem hidden_upper (k : Code) (h : ¬ Fixed k) (l t : Bool) :
    (decide (setting false k l t = 2) && decide (setting true k l t = 2)) = t := by
  have r : ∀ p q r s l t : Bool, ¬ Fixed ⟨p,q,r,s⟩ →
      (decide (setting false ⟨p,q,r,s⟩ l t = 2) &&
        decide (setting true ⟨p,q,r,s⟩ l t = 2)) = t := by
    simp only [setting,TC.formula,withHelper,plain_branch]
    decide +kernel
  exact r k.p k.q k.r k.s l t h
end IC

namespace SR
open Cups Tower
open ObeliskV6.Bridges.QuaternionClass (Q mul)
open IC (Compatible constant_ok x_ok y_ok mark mark_ok potential correction
  Blocks source target net blocks_cost blocks_effect)
set_option maxHeartbeats 16000000
set_option maxRecDepth 10000

-- The last index is the total shear parity. No neutrality condition
-- on any insertion, tensor factor, prefix, or intermediate memory.
inductive Op : Forest → Forest → Bool → Bool → Prop where
  | earlier {u v b} : IC.Local u v b → Op u v b false
  | shifts (l : Blocks) : Op (source l) (target l) false (net l)
  | induce (g) {u v b n} : Op u v b n → Op (push g u) (push g v) b n
  | tensor {u v a d b c n m} : Op u v b n → Op a d c m → Op (u++a) (v++d) (b ^^ c) (n ^^ m)
  | turn {u v b n} : Op u v b n → Op (mate v) (mate u) b n
  | adj {u v b n} : Op u v b n → Op v u b n
  | seq {u v w b c n m} : Op u v b n → Op v w c m → Op u w (b ^^ c) (n ^^ m)

theorem binary (u v : Forest) (i j : Bool) :
    Op (u++v) (IC.spin i u ++ IC.spin j v) false ((i && total u) ^^ (j && total v)) := by
  simpa [source,target,net] using Op.shifts [(i,u),(j,v)]

-- Fourier coefficients under simultaneous change of lift.
theorem shear_weight (k : TC.Code) (e f i j : Bool) :
    IC.weight (TC.shear k) e f i j =
      sign ((i && e) ^^ (j && f)) * IC.weight k e f i j := by
  exact (by decide +kernel : ∀ p q r s e f i j,
    IC.weight (TC.shear ⟨p,q,r,s⟩) e f i j =
      sign ((i && e) ^^ (j && f)) * IC.weight ⟨p,q,r,s⟩ e f i j)
    k.p k.q k.r k.s e f i j

def Difference (u v : Path) (n : Bool) :=
  ∀ f d, Compatible f d → par f v = (par f u ^^ (d && n))
theorem backwards {u v n} (h : Difference u v n) : Difference v u n := by
  intro f d hd
  rw [h f d hd]; simp

theorem transport {u v n} (h : Difference u v n) (g : Q) :
    Difference (move g u) (move g v) n := by
  intro f d hd
  rw [slide,slide]
  apply h _ d
  intro a
  change f (mul g (mul 4 a)) = _
  rw [show mul g (mul 4 a) = mul 4 (mul g a) from (TC.central.2.2.1 true g a).symm]
  exact hd _

theorem locality {u v b n} (o : Op u v b n) :
    Difference (flatten u) (flatten v) n ∧ b = (cost u ^^ cost v) := by
  induction o with
  | earlier h =>
    obtain ⟨r,c⟩ := IC.conserved h
    exact ⟨fun f d hd => by rw [r f d hd]; simp,c⟩
  | shifts l => exact ⟨blocks_effect l,by rw [blocks_cost]; simp⟩
  | @induce g u v b n _ ih =>
    rw [tag_flat,tag_flat,tag_cost,tag_cost]
    refine ⟨transport ih.1 g,?_⟩
    have e : localBits true g (flatten v) = localBits true g (flatten u) := by
      rw [factor,factor]; unfold charge; rw [ih.1 X false x_ok]; simp
    rw [e,ih.2]
    exact (by decide +kernel : ∀ a b c : Bool, (b ^^ c) = ((a ^^ b) ^^ (a ^^ c))) _ _ _
  | tensor _ _ ih ik =>
    rw [tensor_flat,tensor_flat,tensor_cost,tensor_cost,ih.2,ik.2]
    refine ⟨?_,(by decide +kernel : ∀ a b c d : Bool,
      ((a ^^ b) ^^ (c ^^ d)) = ((a ^^ c) ^^ (b ^^ d))) _ _ _ _⟩
    intro f d h
    rw [cat,cat,ih.1 f d h,ik.1 f d h]
    exact (by decide +kernel : ∀ a b d n m : Bool,
      ((a ^^ (d && n)) ^^ (b ^^ (d && m))) = ((a ^^ b) ^^ (d && (n ^^ m)))) _ _ _ _ _
  | turn _ ih =>
    rw [mate_flat,mate_flat,mate_cost,mate_cost]
    exact ⟨fun f d h => by rw [rev _ f,rev _ f]; exact backwards ih.1 f d h,
      by rw [ih.2,Bool.xor_comm]⟩
  | adj _ ih => exact ⟨backwards ih.1,by rw [ih.2,Bool.xor_comm]⟩
  | seq _ _ ih ik =>
    refine ⟨?_,by rw [ih.2,ik.2]; simp⟩
    intro f d h
    rw [ik.1 f d h,ih.1 f d h]
    exact (by decide +kernel : ∀ a d n m : Bool,
      ((a ^^ (d && n)) ^^ (d && m)) = (a ^^ (d && (n ^^ m)))) _ _ _ _

def sector (u : Forest) := par X (flatten u)
theorem jump {u v n} (h : Difference u v n) :
    potential v = (potential u ^^ (par X u && n)) := by
  unfold potential
  rw [h X false x_ok,h Y false y_ok]
  simp only [Bool.false_and,Bool.xor_false]
  rw [h _ true (mark_ok _)]
  exact (by decide +kernel : ∀ a c n : Bool,
    (a && (c ^^ (true && n))) = ((a && c) ^^ (a && n))) _ _ _

inductive Pathway : Forest → Forest → Bool → Bool → Prop where
  | op {u v b n} : Op u v b n → Pathway u v b n
  | vacuum (g u) : Pathway u (eps g u) (exponent true g u) false
  | seq {u v w b c n m} : Pathway u v b n → Pathway v w c m → Pathway u w (b ^^ c) (n ^^ m)
  | adj {u v b n} : Pathway u v b n → Pathway v u b n

theorem identity {u v b n} (r : Pathway u v b n) :
    (Closed (flatten u) ↔ Closed (flatten v)) ∧
    (Closed (flatten u) → sector v = sector u ∧
      b = (IC.correction u ^^ IC.correction v ^^ (sector u && n))) := by
  induction r with
  | op p =>
    obtain ⟨s,e⟩ := locality p
    refine ⟨by unfold Closed; rw [s _ false constant_ok]; simp,fun _ => ?_⟩
    refine ⟨by unfold sector; rw [s X false x_ok]; simp,?_⟩
    unfold IC.correction sector
    rw [e,jump s]
    exact (by decide +kernel : ∀ a b c d : Bool,
      (a ^^ b) = (((a ^^ c) ^^ (b ^^ (c ^^ d))) ^^ d)) _ _ _ _
  | vacuum g u =>
    have a := IC.telescope (IC.Route.vacuum g u)
    refine ⟨a.1,fun h => ⟨?_,by rw [a.2 h]; simp⟩⟩
    unfold sector
    rw [eps_flat,shifted,h]; simp
  | seq _ _ ih ik =>
    refine ⟨ih.1.trans ik.1,fun h => ?_⟩
    obtain ⟨a,b⟩ := ih.2 h
    obtain ⟨c,d⟩ := ik.2 (ih.1.mp h)
    refine ⟨c.trans a,?_⟩
    rw [b,d,a]
    exact (by decide +kernel : ∀ x y z a n m : Bool,
      (((x ^^ y) ^^ (a && n)) ^^ ((y ^^ z) ^^ (a && m))) =
      ((x ^^ z) ^^ (a && (n ^^ m)))) _ _ _ _ _ _
  | adj _ ih =>
    refine ⟨ih.1.symm,fun h => ?_⟩
    obtain ⟨a,b⟩ := ih.2 (ih.1.mpr h)
    exact ⟨a.symm,by rw [a,b,Bool.xor_comm (IC.correction _) (IC.correction _)]⟩

theorem holonomy {u b n} (h : Closed (flatten u)) (p : Pathway u u b n) :
    b = (sector u && n) := by
  rw [(identity p).2 h |>.2]; simp

-- Each term may contain several closed contractions. We even allow
-- the unknown global lift to act only after all terms are summed.
structure Cycle where
  start : Forest
  closed : Closed (flatten start)
  b : Bool
  n : Bool
  path : Pathway start start b n

def parity (f : Cycle → Bool) : List Cycle → Bool
  | [] => false
  | x::xs => f x ^^ parity f xs
def Linked (cs : List Cycle) := ∃ a, ∀ c ∈ cs, sector c.start = a
theorem common_sector (cs : List Cycle) (a : Bool) (h : ∀ c ∈ cs, sector c.start = a) :
    parity Cycle.b cs = (a && parity Cycle.n cs) := by
  induction cs with
  | nil => simp [parity]
  | cons c cs ih =>
    have e := holonomy c.closed c.path
    rw [h c (by simp)] at e
    rw [parity,parity,e,ih (fun d hd => h d (by simp [hd]))]
    exact (by decide +kernel : ∀ x y z : Bool,
      ((x && y) ^^ (x && z)) = (x && (y ^^ z))) _ _ _
theorem one (c : Cycle) : Linked [c] :=
  ⟨sector c.start,fun d hd => by simp at hd; subst d; rfl⟩
theorem necessary (cs : List Cycle) (h : parity Cycle.n cs = false)
    (b : parity Cycle.b cs = true) :
    (∃ c ∈ cs, sector c.start = false ∧ c.n = true) ∧
    (∃ c ∈ cs, sector c.start = true ∧ c.n = true) := by
  have aux : ∀ (l : List Cycle) (a : Bool),
      (parity Cycle.b l ^^ (a && parity Cycle.n l)) = true →
      ∃ c ∈ l, sector c.start = !a ∧ c.n = true := by
    intro l a
    induction l with
    | nil => simp [parity]
    | cons c l ih =>
      rw [parity,parity,holonomy c.closed c.path]
      intro e
      have f := (by decide +kernel : ∀ x n b a m : Bool,
        (((x && n) ^^ b) ^^ (a && (n ^^ m))) = true →
        (x = (!a) ∧ n = true) ∨ (b ^^ (a && m)) = true) _ _ _ _ _ e
      rcases f with f | f
      · exact ⟨c,by simp,f⟩
      · obtain ⟨d,hd,q⟩ := ih f
        exact ⟨d,by simp [hd],q⟩
  exact ⟨aux cs true (by simp [h,b]),aux cs false (by simp [h,b])⟩

structure Term where
  cs : List Cycle
  w : Int
def eval (t r : Bool) (c : Term) : Int :=
  sign ((t && parity Cycle.b c.cs) ^^ (r && parity Cycle.n c.cs)) * c.w
def sum (t r : Bool) : List Term → Int
  | [] => 0
  | c::cs => eval t r c + sum t r cs

theorem pair_sum (c : Term) (h : Linked c.cs) :
    eval false false c + eval false true c = eval true false c + eval true true c := by
  obtain ⟨a,h⟩ := h
  unfold eval
  rw [common_sector _ a h]
  cases parity Cycle.n c.cs <;> cases a <;> simp [sign,Int.add_comm]
theorem global (cs : List Term) (h : ∀ c ∈ cs, Linked c.cs) :
    sum false false cs + sum false true cs = sum true false cs + sum true true cs := by
  induction cs with
  | nil => rfl
  | cons c cs ih =>
    have r := pair_sum c (h c (by simp))
    have q := ih (fun d hd => h d (by simp [hd]))
    simp only [sum]
    omega

-- This assumes only final scalar invariance in BOTH worlds.
structure Test where
  terms : List Term
  link : ∀ c ∈ terms, Linked c.cs
  inv : ∀ t, sum t false terms = sum t true terms
def record (t : Bool) (x : Test) := sum t false x.terms
theorem all_depth : record false = record true := by
  funext x
  have h := global x.terms x.link
  have p := x.inv false
  have q := x.inv true
  unfold record
  omega
theorem impossible : ¬ Recover record := by
  intro d
  exact Bool.false_ne_true ((Obelisk.recovery_iff_constant_on_fibres _ id).mp d _ _ all_depth)
theorem continuation {Y : Type} (f : (Test → Int) → Y) :
    f (record false) = f (record true) := congrArg f all_depth

-- The local choice is genuinely not fixed. A negative path with one
-- flip and its matched, twice-flipped, invariant version.
def first : Forest := [⟨[3],true,false⟩]
def last : Forest := [⟨[0],true,false⟩]

def strand (a : Q) : Forest := [⟨[a],true,false⟩]
theorem rotate_pair (a b : Q) :
    Pathway (IC.ex a b) (IC.ex b a) false false :=
  .op (.earlier (.old (.old (.old (.rotate (strand a) (strand b))))))

def jCycle : Cycle := by
  have a : Pathway (IC.ex 0 6) (IC.ex 2 0) false false := .vacuum 2 _
  have b : Pathway (IC.ex 2 0) (IC.ex 6 0) false true :=
    .op (binary (strand 2) last true false)
  exact ⟨IC.ex 0 6,rfl,false,true,(a.seq b).seq (rotate_pair 6 0)⟩
def kCycle : Cycle := by
  have a : Pathway (IC.ex 0 7) (IC.ex 3 0) true false := .vacuum 3 _
  have b : Pathway (IC.ex 3 0) (IC.ex 7 0) false true :=
    .op (binary first last true false)
  exact ⟨IC.ex 0 7,rfl,true,true,(a.seq b).seq (rotate_pair 7 0)⟩
theorem opposite :
    sector jCycle.start = false ∧ sector kCycle.start = true ∧
    parity Cycle.n [jCycle,kCycle] = false ∧ parity Cycle.b [jCycle,kCycle] = true :=
  ⟨rfl,rfl,rfl,rfl⟩

def pairedTerm : Term := ⟨[kCycle,kCycle],1⟩
def exampleTest : Test where
  terms := [pairedTerm]
  link := by
    intro c h
    simp at h
    subst c
    exact ⟨sector kCycle.start,fun d hd => by simp [pairedTerm] at hd; subst d; rfl⟩
  inv := by intro t; cases t <;> rfl
theorem live : record true exampleTest = 1 ∧ kCycle.n = true ∧ kCycle.b = true :=
  ⟨rfl,rfl,rfl⟩

-- A boundary wire with grade (a,d) controls a lift on the other
-- two arguments. d=false disables the device. d=true really controls
-- the mixed rule by the exchange reference's own central eigenvalue.
def relative (a d x e y f : Bool) :=
  TC.phaseBit (if d then TC.flipped TC.mixed a else TC.idle) x e y f
theorem relative_law (t a d : Bool) :
    TC.Bi t (TC.gate (if d then TC.flipped TC.mixed a else TC.idle)) ∧
    TC.Tensorator t (TC.gate (if d then TC.flipped TC.mixed a else TC.idle)) :=
  ⟨TC.bi t _,TC.coherent (TC.bi t _)⟩
theorem relative_control :
    (∀ a d x e y f, relative a d (x ^^ e) e (y ^^ f) f =
      relative (a ^^ d) d x e y f) ∧
    (∀ a d x e y f, relative a d x e y f =
      ((x && (f && d)) ^^ (a && (e && f && d)))) ∧
    relative false true false true false true ≠ relative true true false true false true :=
  ⟨by decide +kernel,by decide +kernel,by decide +kernel⟩
theorem internal (h u v : Forest) :
    IC.Local (h ++ (u ++ v))
      (IC.spin (total u && total v && total h) h ++
        (IC.spin (total v && total h) u ++ v)) false := by
  let l := [(total u && total v && total h,h),(total v && total h,u),(false,v)]
  have z : net l = false := by
    simp only [l,net]
    exact (by decide +kernel : ∀ a b c : Bool,
      (((a && b && c) && c) ^^ (((b && c) && a) ^^ ((false && b) ^^ false))) =
      false) _ _ _
  simpa [l,source,target,IC.spin] using IC.Local.balanced l z
theorem cup_sector (u : Forest) : sector (u ++ mate u) = false := by
  unfold sector
  rw [tensor_flat,mate_flat,cat,rev]; simp

-- Arbitrary memory spaces. Flip is the involution on reference
-- amplitudes. On a shift block of parity n it anticommutes iff n.
structure Frame (V : Type) where
  flip : V → V
  neg : V → V
  twice : ∀ x, flip (flip x) = x
  cancel : ∀ x, neg (neg x) = x
  commute : ∀ x, flip (neg x) = neg (flip x)
  init : V
  ready : flip init = init
  close : V → Int
  blind : ∀ x, close (flip x) = close x
  linear : ∀ x, close (neg x) = -close x

variable {V : Type}
def Cov (f : Frame V) (n : Bool) (g : V → V) :=
  (∀ x, g (f.neg x) = f.neg (g x)) ∧
  ∀ x, f.flip (g x) = if n then f.neg (g (f.flip x)) else g (f.flip x)
theorem compose {f : Frame V} {n m g h} (a : Cov f n g) (b : Cov f m h) :
    Cov f (n ^^ m) (h ∘ g) := by
  constructor
  · intro x; simp only [Function.comp_apply,a.1,b.1]
  · intro x
    cases n <;> cases m <;>
      simp [Function.comp_apply,b.2,a.2,b.1,f.cancel]
theorem neutral {f : Frame V} {g} (a : Cov f true g) : f.close (g f.init) = 0 := by
  have h := f.blind (g f.init)
  rw [a.2,f.ready,ite_eq_left rfl,f.linear] at h
  omega
theorem memory_loop {f : Frame V} {g} (c : Cycle) (a : Cov f c.n g) :
    sign c.b * f.close (g f.init) = f.close (g f.init) := by
  rw [holonomy c.closed c.path]
  cases h : c.n
  · simp [sign]
  · rw [h] at a
    rw [neutral a,Int.mul_zero]

-- The two branches swap. The symmetric preparation/readout require
-- no choice of orientation. Integers store unnormalised amplitudes.
abbrev Two := Bool → Int
def swapFrame : Frame Two where
  flip x a := x (!a)
  neg x a := -x a
  twice x := by funext a; simp
  cancel x := by funext a; simp
  commute _ := rfl
  init _ := 1
  ready := rfl
  close x := x false + x true
  blind x := Int.add_comm _ _
  linear x := by simp; omega
def branchMap (k : TC.Code) (e f i j : Bool) (x : Two) : Two :=
  fun a => IC.weight (TC.flipped k a) e f i j * x a
theorem swap_covariant (k : TC.Code) (e f i j : Bool) :
    Cov swapFrame ((i && e) ^^ (j && f)) (branchMap k e f i j) := by
  constructor
  · intro x; funext a; simp [branchMap,swapFrame,Int.mul_neg]
  · intro x
    cases h : ((i && e) ^^ (j && f)) <;>
      funext a <;> cases a <;>
        simp [swapFrame,branchMap,TC.flipped,shear_weight,h,sign,Int.neg_mul]

-- One average performed independently per copy while a common
-- reference is still live. This primitive is absent from Pathway.
def response (t : Bool) (x : Two) : Two :=
  fun a => TC.scalar (TC.flipped TC.mixed a) t * x a
theorem values (t a : Bool) :
    TC.scalar (TC.flipped TC.mixed a) t =
      if t then 2 else if a then -2 else 6 := by
  rw [TC.formula]; cases t <;> cases a <;> rfl

def once (t : Bool) := swapFrame.close (response t swapFrame.init) / 2
def twice (t : Bool) :=
  swapFrame.close (response t (response t swapFrame.init)) / 2
theorem amplitudes (t : Bool) :
    once t = 2 ∧ twice t = if t then 4 else 20 := by
  simp only [once,twice,swapFrame,response,values]
  cases t <;> decide +kernel
theorem independent (t : Bool) : once t * once t = 4 := by
  rw [(amplitudes t).1]; rfl
theorem two_repair :
    (¬ Recover record) ∧ Recover twice ∧
    (∀ t, decide (twice t = 4) = t) ∧
    (¬ ∃ f : (Test → Int) → Int, ∀ t, f (record t) = twice t) := by
  refine ⟨impossible,⟨fun x => decide (x.val = 4),?_⟩,?_,?_⟩
  · intro t
    change decide (twice t = 4) = t
    rw [(amplitudes t).2]; cases t <;> rfl
  · intro t
    rw [(amplitudes t).2]; cases t <;> rfl
  · rintro ⟨f,h⟩
    have a := continuation f
    rw [h,h,(amplitudes false).2,(amplitudes true).2] at a
    contradiction

-- A second, choice-free repair averages every coherent code.
def ideal (k : TC.Code) (t : Bool) :=
  if TC.signal k && !t then (if k.s then (-2 : Int) else 6) else 2
def uniform (t l : Bool) :=
  (TC.menu.map fun k =>
    let y := TC.scalar (TC.flipped k l) t
    y*y).sum / 16
theorem no_code (t l : Bool) :
    uniform t l = if t then 4 else 12 := by
  have f : TC.scalar = ideal := funext fun k => funext (TC.formula k)
  unfold uniform
  rw [f]
  cases t <;> cases l <;> decide +kernel

-- Averaging the diagonal action of all coherent signs is precisely
-- equality of the two ordered grade tensors.
def signature (x e y f : Bool) := (x && y,x && f,e && y,e && f)
theorem comparison : ∀ x e y f a d b g,
    (TC.menu.map fun k => sign (TC.phaseBit k x e y f ^^ TC.phaseBit k a d b g)).sum =
      if signature x e y f = signature a d b g then 16 else 0 := by decide +kernel
theorem comparison_invariant : ∀ x e y f a d b g,
    signature (x ^^ e) e (y ^^ f) f = signature (a ^^ d) d (b ^^ g) g ↔
    signature x e y f = signature a d b g := by decide +kernel

-- Even the otherwise hidden nonfixed type can be handled by one
-- fixed linear combination per return, without asking which setting.
def combine (k : TC.Code) (t : Bool) :=
  TC.scalar k t + IC.withHelper k t - 2
def second (k : TC.Code) (t : Bool) :=
  (combine k t * combine k t + combine (TC.shear k) t * combine (TC.shear k) t) / 2
theorem helper_formula (k : TC.Code) (t : Bool) :
    IC.withHelper k t = if k.p && !t then (if k.r then 0 else 4) else 2 := by
  have a : ∀ p q r s t, IC.withHelper ⟨p,q,r,s⟩ t =
      if p && !t then (if r then 0 else 4) else 2 := by
    simp only [IC.withHelper,IC.plain_branch]
    decide +kernel
  exact a k.p k.q k.r k.s t
theorem hidden (k : TC.Code) (t : Bool) :
    combine k t + combine (TC.shear k) t = 4 ∧
    (second k t = 4 ↔ IC.Fixed k ∨ t = true) := by
  have f : TC.scalar = ideal := funext fun k => funext (TC.formula k)
  have h : IC.withHelper = fun k t =>
      if k.p && !t then (if k.r then 0 else 4) else 2 :=
    funext fun k => funext (helper_formula k)
  unfold second combine
  rw [h,f]
  cases k with
  | mk p q r s => cases p <;> cases q <;> cases r <;> cases s <;> cases t <;> decide +kernel

-- Count separate boundary closures per term, never elementary gates.
-- r is an arbitrary simultaneous relabelling of every insert.
def Budget (n : Nat) (p : List Term) :=
  (∀ c ∈ p, c.cs.length ≤ n) ∧ (∀ t, sum t false p = sum t true p)
def observation (p : List Term) (t : Bool) := sum t false p
theorem lower {p} (h : Budget 1 p) : ¬ Recover (observation p) := by
  have z : ∀ c ∈ p, Linked c.cs := by
    intro c hc
    have m := h.1 c hc
    cases e : c.cs with
    | nil => exact ⟨false,by simp⟩
    | cons x xs =>
      cases xs with
      | nil => exact one x
      | cons y ys => simp [e] at m
  let x : Test := ⟨p,z,h.2⟩
  have q : observation p false = observation p true := congrFun all_depth x
  intro f
  exact Bool.false_ne_true ((Obelisk.recovery_iff_constant_on_fibres _ id).mp f _ _ q)

-- Full RR trace decomposes into the neutral, j, and k contributions,
-- each with multiplicity two after division by the group order.
def parts : List Term := [⟨[],2⟩,⟨[jCycle],2⟩,⟨[kCycle],2⟩]
theorem full_trace (t l : Bool) :
    sum t l parts = TC.scalar (TC.flipped TC.mixed l) t := by
  rw [values]; cases t <;> cases l <;> rfl
def cross : List Term :=
  parts.flatMap fun x => parts.map fun y => ⟨x.cs ++ y.cs, x.w * y.w⟩
-- Both orientations are prepared and closed coherently. Add the
-- opposite orientation with its Walsh sign, then divide by two.
def average (c : Term) : Term :=
  ⟨c.cs, (c.w + sign (parity Cycle.n c.cs) * c.w) / 2⟩
def shared := cross.map average
theorem expansion (t r : Bool) :
    sum t r cross = sum t r parts * sum t r parts ∧
    sum t r shared = (sum t false cross + sum t true cross) / 2 ∧
    sum t r shared = twice t := by
  rw [(amplitudes t).2]
  cases t <;> cases r <;> exact ⟨rfl,rfl,rfl⟩
theorem attained : Budget 2 shared ∧ Recover (observation shared) := by
  refine ⟨⟨?_,fun t => (expansion t false).2.2.trans (expansion t true).2.2.symm⟩,?_⟩
  · intro c h
    simp [shared,cross,parts] at h
    rcases h with h|h|h|h|h|h|h|h|h <;> subst c <;> decide +kernel
  · have e : observation shared = twice := funext fun t => (expansion t false).2.2
    rw [e]; exact two_repair.2.1
theorem minimum (n : Nat) :
    (∃ p, Budget n p ∧ Recover (observation p)) ↔ 2 ≤ n := by
  constructor
  · rintro ⟨p,⟨h,i⟩,r⟩
    by_cases a : n ≤ 1
    · exact False.elim (lower ⟨fun c m => Nat.le_trans (h c m) a,i⟩ r)
    · omega
  · intro h
    exact ⟨shared,⟨fun c m => Nat.le_trans (attained.1.1 c m) h,attained.1.2⟩,attained.2⟩
end SR

namespace BE
open Cups Tower
open SR (Pathway sector)
open ObeliskV6.Bridges.QuaternionClass (Q mul)
set_option maxHeartbeats 24000000
set_option maxRecDepth 12000

-- A ket runs i → o, the effect connects o to p, and the bra
-- runs j → p. The preparation density connects j to i.
structure Cell where
  i : Forest
  j : Forest
  o : Forest
  p : Forest
  closed : Closed (flatten i)
  bK : Bool
  nK : Bool
  bE : Bool
  nE : Bool
  bB : Bool
  nB : Bool
  bD : Bool
  nD : Bool
  ket : Pathway i o bK nK
  effect : Pathway o p bE nE
  bra : Pathway j p bB nB
  density : Pathway j i bD nD
  coeff : Int

def bit (c : Cell) := c.bK ^^ c.bE ^^ c.bB ^^ c.bD
def liftBit (c : Cell) := c.nK ^^ c.nE ^^ c.nB ^^ c.nD
theorem fold (c : Cell) : Pathway c.i c.i (bit c) (liftBit c) :=
  ((c.ket.seq c.effect).seq c.bra.adj).seq c.density
theorem rule (c : Cell) : bit c = (sector c.i && liftBit c) :=
  SR.holonomy c.closed (fold c)
theorem no_bridge {u v b n} (s : Closed (flatten u)) (d : sector v ≠ sector u) :
    ¬ Pathway u v b n := fun p => d ((SR.identity p).2 s).1
theorem prep_block {v b n} (p : Pathway [] v b n) : sector v = false :=
  ((SR.identity p).2 rfl).1
theorem same_sector (c : Cell) : sector c.i = sector c.j ∧ sector c.o = sector c.p := by
  have a := (SR.identity c.ket).1.mp c.closed
  exact ⟨((SR.identity c.density.adj).2 c.closed).1.symm,
    ((SR.identity c.effect).2 a).1.symm⟩

def term (c : Cell) : SR.Term :=
  ⟨[⟨c.i,c.closed,bit c,liftBit c,fold c⟩],c.coeff⟩
def entry (t l : Bool) (c : Cell) : Int :=
  sign ((t && bit c) ^^ (l && liftBit c)) * c.coeff
theorem entry_eq (t l : Bool) (c : Cell) :
    SR.eval t l (term c) = entry t l c := by
  simp [term,SR.eval,SR.parity,entry]
def weight (t l : Bool) (cs : List Cell) := (cs.map (entry t l)).sum
theorem expansion (t l : Bool) (cs : List Cell) :
    SR.sum t l (cs.map term) = weight t l cs := by
  induction cs with
  | nil => rfl
  | cons a s ih =>
    rw [List.map_cons,SR.sum,entry_eq,ih]
    simp [weight]
structure Effect where
  cells : List Cell
  invariant : ∀ t, weight t false cells = weight t true cells
def compile (e : Effect) : SR.Test where
  terms := e.cells.map term
  link := by
    intro x hx
    obtain ⟨a,_,rfl⟩ := List.mem_map.mp hx
    exact SR.one _
  inv t := by rw [expansion,expansion,e.invariant]
def read (t : Bool) (e : Effect) := weight t false e.cells
theorem born_blind : read false = read true := by
  funext e
  have h := congrFun SR.all_depth (compile e)
  unfold SR.record compile at h
  rw [expansion,expansion] at h
  exact h
theorem impossible : ¬ Recover read := by
  intro d
  exact Bool.false_ne_true ((Obelisk.recovery_iff_constant_on_fibres _ id).mp d _ _ born_blind)
theorem adaptive {Y : Type} (f : (Effect → Int) → Y) :
    f (read false) = f (read true) := congrArg f born_blind
def sample : Cell :=
  ⟨SR.kCycle.start,SR.kCycle.start,SR.kCycle.start,SR.kCycle.start,
   SR.kCycle.closed,true,true,false,false,true,true,false,false,SR.kCycle.path,
   .op (.earlier (.old (.old (.old (.wire _))))),SR.kCycle.path,
   .op (.earlier (.old (.old (.old (.wire _))))),1⟩
def live : Effect := ⟨[sample],by intro t; cases t <;> rfl⟩
theorem nonempty : read false live = 1 ∧ sample.bK = true ∧ sample.bB = true :=
  ⟨rfl,rfl,rfl⟩

-- Rebuild the two-wire invariant Hilbert space from 64 free pairs.
-- Relative coordinate d, orbit coordinate a, tag pair (a,a*d).
def diff (a b : Q) := mul (Cups.inv a) b
def basis (t : Bool) (a d : Q) := t && Y d && X a && X d
def out (d : Q) := TC.z (Y d) (Cups.inv d)
def chi (t l : Bool) (d : Q) := Y d && ((t && X d) ^^ l)
theorem coords : (∀ a d, diff a (mul a d) = d) ∧
    (∀ a b, mul a (diff a b) = b) ∧
    (∀ a d, TC.ebit a (mul a d) = Y d) ∧
    (∀ g a d, mul g (mul a d) = mul (mul g a) d) :=
  ⟨by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel⟩
theorem vacuum : ∀ t g a d,
    (basis t a d ^^ phase t (Y d) g a ^^ phase t (Y d) g (mul a d)) =
      basis t (mul g a) d := by decide +kernel
theorem unique (t : Bool) (d : Q) (w : Q → Int)
    (h : ∀ g a, w (mul g a) =
        sign (phase t (Y d) g a ^^ phase t (Y d) g (mul a d)) * w a)
    (a : Q) : w a = sign (basis t a d) * w 0 := by
  have e := h a 0
  have x : mul a 0 = a := (by decide +kernel : ∀ z, mul z 0 = z) a
  have y : (phase t (Y d) a 0 ^^ phase t (Y d) a (mul 0 d)) = basis t a d :=
    (by decide +kernel : ∀ t a d,
      (phase t (Y d) a 0 ^^ phase t (Y d) a (mul 0 d)) = basis t a d) t a d
  rwa [x,y] at e
theorem action : ∀ t l a d,
    mul (mul a d) (out d) = TC.z (Y d) a ∧
    (basis t a d ^^ (l && Y d)) = (chi t l d ^^ basis t (mul a d) (out d)) :=
  by decide +kernel
theorem unitary : (∀ d, out (out d) = d) ∧ (∀ t l d, chi t l (out d) = chi t l d) :=
  ⟨by decide +kernel,by decide +kernel⟩
def diag (t l : Bool) (d : Q) : Int := if out d = d then sign (chi t l d) else 0
def tr (t l : Bool) := sumQ (diag t l)
theorem trace (t l : Bool) : tr t l = TC.scalar (TC.flipped TC.mixed l) t := by
  rw [SR.values]; cases t <;> cases l <;> decide +kernel
theorem contributions (t l : Bool) :
    tr t l = 2 + 2 * sign l + 2 * sign (l ^^ t) := by
  cases t <;> cases l <;> decide +kernel

-- Orthogonal even and odd Kraus components of the orbit twirl.
def amp (t minus : Bool) :=
  (tr t false + sign minus * tr t true) / 2
theorem orbit : ∀ t,
    amp t false = 2 ∧ amp t true = (if t then 0 else 4) ∧
    (tr t false)^2 + (tr t true)^2 = 2 * ((amp t false)^2 + (amp t true)^2) :=
  by decide +kernel
def clicks (t : Bool) := (amp t false)^2 + (amp t true)^2
theorem choi (t : Bool) :
    clicks t = SR.twice t ∧ clicks t = (if t then 4 else 20) ∧ 0 ≤ clicks t ∧ clicks t ≤ 64 := by
  rw [(SR.amplitudes t).2]
  cases t <;> decide +kernel
theorem repair :
    (¬ Recover read) ∧ Recover clicks ∧ (∀ t, decide (clicks t = 4) = t) ∧
    (¬ ∃ f : (Effect → Int) → Int, ∀ t, f (read t) = clicks t) := by
  refine ⟨impossible,⟨fun x => decide (x.val = 4),?_⟩,?_,?_⟩
  · intro t; change decide (clicks t = 4) = t; cases t <;> decide +kernel
  · intro t; cases t <;> decide +kernel
  · rintro ⟨f,h⟩
    have a := adaptive f
    rw [h,h] at a
    exact (by decide +kernel : clicks false ≠ clicks true) a
end BE
namespace BE
open Cups
open ObeliskV6.Bridges.QuaternionClass (Q mul)
set_option maxHeartbeats 12000000
-- Ordinary rotation sends the relative tag to its inverse.
def oddTag (d : Q) := Y d && X d
def root (d : Q) := decide (d = 7)
theorem bare : ∀ t a d,
    mul (mul a d) (Cups.inv d) = a ∧
    basis t a d = ((t && oddTag d) ^^ basis t (mul a d) (Cups.inv d)) :=
  by decide +kernel
theorem phase_twin : ∀ d, (root d ^^ root (Cups.inv d)) = oddTag d :=
  by decide +kernel
def bareSum (t f : Bool) := sumQ fun d =>
  sign ((t && oddTag d) ^^ (f && root d) ^^ (f && root (Cups.inv d)))
theorem false_lead : bareSum false false = 8 ∧ bareSum true false = 4 ∧
    bareSum false true = bareSum true false ∧ bareSum true true = bareSum false false :=
  by decide +kernel

-- On exchange labels the mixed operation followed by the cycle is
-- diagonal. Thus even arbitrary phases cancel against the matched cap.
theorem exchange_fixed : ∀ d, Y d = true → out d = d := by decide +kernel
theorem neutral_orbits :
    out 0 = 0 ∧ out 4 = 4 ∧ out 1 = 5 ∧ out 5 = 1 ∧
    (∀ d, Y d = false ↔ d = 0 ∨ d = 4 ∨ d = 1 ∨ d = 5) := by decide +kernel
theorem diagonal_exchange (t l : Bool) :
    (sumQ fun d => if Y d then sign (chi t l d) else 0) =
      if t then 0 else 4 * sign l := by
  cases t <;> cases l <;> decide +kernel
end BE

namespace CT
open Cups
open ObeliskV6.Bridges.QuaternionClass (Q mul)
set_option maxHeartbeats 24000000
set_option maxRecDepth 16000
structure Mask where
  a : Bool
  b : Bool
  s : Bool
  r : Bool
  deriving DecidableEq
def plus (u v : Mask) : Mask :=
  ⟨u.a ^^ v.a,u.b ^^ v.b,u.s ^^ v.s,u.r ^^ v.r⟩
def zero : Mask := ⟨false,false,false,false⟩
def encode (k : TC.Code) (r : Bool) : Mask := ⟨k.p,TC.signal k,k.s,r⟩
def flip (l : Bool) (u : Mask) : Mask := ⟨u.a,u.b,u.s ^^ (l && u.b),u.r⟩
def turn (u : Mask) (d : Q) :=
  TC.z (if Y d then u.b else u.a) (if u.r then Cups.inv d else d)
def power (t : Bool) (u : Mask) (d : Q) :=
  (u.s && Y d) ^^ (t && u.r && BE.oddTag d)
def run (t : Bool) (u : Mask) (q : Q × Bool) :=
  (turn u q.1,q.2 ^^ power t u q.1)
theorem central_relative : ∀ a d i j,
    BE.diff (TC.z i a) (TC.z j (mul a d)) = TC.z (i ^^ j) d ∧
    ∀ t, BE.basis t (TC.z i a) (TC.z (i ^^ j) d) = BE.basis t a d :=
  by decide +kernel
-- On a vacuum vector both central eigenvalues coincide.
theorem diagonal (k : TC.Code) (x e : Bool) :
    TC.phaseBit k x e x e =
      ((x && (if e then TC.signal k else k.p)) ^^ (k.s && e)) :=
  (by decide +kernel : ∀ p q r s x e : Bool,
    TC.phaseBit ⟨p,q,r,s⟩ x e x e =
    ((x && (if e then TC.signal ⟨p,q,r,s⟩ else p)) ^^ (s && e))) k.p k.q k.r k.s x e
theorem surj (u : Mask) :
    encode ⟨u.a,u.a ^^ u.b,false,u.s⟩ u.r = u := by
  cases u; simp [encode,TC.signal]
theorem lifts (k : TC.Code) (r l : Bool) :
    encode (TC.flipped k l) r = flip l (encode k r) := by
  exact (by decide +kernel : ∀ p q a b r l, encode (TC.flipped ⟨p,q,a,b⟩ l) r =
    flip l (encode ⟨p,q,a,b⟩ r)) k.p k.q k.r k.s r l
theorem turn_add (u v : Mask) (d : Q) : turn v (turn u d) = turn (plus u v) d :=
  (by decide +kernel : ∀ a b r c f s d,
    turn ⟨c,f,false,s⟩ (turn ⟨a,b,false,r⟩ d) = turn (plus ⟨a,b,false,r⟩ ⟨c,f,false,s⟩) d)
    u.a u.b u.r v.a v.b v.r d
theorem grades (u : Mask) (d : Q) :
    Y (turn u d) = Y d ∧ BE.oddTag (turn u d) = BE.oddTag d :=
  (by decide +kernel : ∀ a b r d,
    Y (turn ⟨a,b,false,r⟩ d) = Y d ∧
    BE.oddTag (turn ⟨a,b,false,r⟩ d) = BE.oddTag d) u.a u.b u.r d
theorem comp (t : Bool) (u v : Mask) (x : Q × Bool) :
    run t v (run t u x) = run t (plus u v) x := by
  simp only [run,turn_add,power,(grades u x.1).1,(grades u x.1).2,plus]
  congr 1
  exact (by decide +kernel : ∀ p s e t r k a b : Bool,
    (p ^^ ((s && e) ^^ (t && r && k)) ^^ ((a && e) ^^ (t && b && k))) =
    (p ^^ (((s ^^ a) && e) ^^ (t && (r ^^ b) && k)))) _ _ _ _ _ _ _ _
def word : List Mask → Mask
  | [] => zero
  | u::us => plus u (word us)
theorem all_depth (t : Bool) (us : List Mask) (x : Q × Bool) :
    us.foldl (fun y u => run t u y) x = run t (word us) x := by
  induction us generalizing x with
  | nil => simp [word,zero,run,turn,power,TC.z]
  | cons u us ih =>
    rw [List.foldl_cons,ih,word,comp]
theorem mixed : ∀ t l d,
    run t (flip l (encode TC.mixed true)) (d,false) = (BE.out d,BE.chi t l d) :=
  by decide +kernel

-- Explicit normalized pure states after dividing by sqrt(8).
-- Both have two units of weight on J and K separately.
def re (t : Bool) (d : Q) : Int :=
  if Y d then 1 else if t && X d then 0 else if d.val < 4 then 1 else -1
def im (t : Bool) (d : Q) : Int := if t && !(Y d) && !(X d) then re t d else 0
def overlap (t : Bool) (u : Mask) : Int :=
  sumQ fun d => sign (power t u d) *
    (re t d * re t (turn u d) + im t d * im t (turn u d))
theorem twin_size : ∀ t,
    overlap t zero = 8 ∧
    (sumQ fun d => if Y d && !X d then re t d * re t d + im t d * im t d else 0) = 2 ∧
    (sumQ fun d => if Y d && X d then re t d * re t d + im t d * im t d else 0) = 2 :=
  by decide +kernel
def char (u : Mask) := u.a ^^ u.s
theorem twins (u : Mask) : overlap true u = sign (char u) * overlap false u :=
  (by decide +kernel : ∀ a b s r, overlap true ⟨a,b,s,r⟩ =
    sign (char ⟨a,b,s,r⟩) * overlap false ⟨a,b,s,r⟩) u.a u.b u.s u.r
theorem character (u v : Mask) : char (plus u v) = (char u ^^ char v) :=
  (by decide +kernel : ∀ a b c d : Bool,
    ((a ^^ b) ^^ (c ^^ d)) = ((a ^^ c) ^^ (b ^^ d))) u.a v.a u.s v.s
-- Intermediate success tests split an amplitude into products.
-- Failure tests expand I-P as a difference. Both keep total degree.
inductive Protocol : Mask → Int → Int → Prop where
  | block (u) : Protocol u (overlap false u) (overlap true u)
  | scale {u x y} (z : Int) : Protocol u x y → Protocol u (z*x) (z*y)
  | seq {u v x y p q} : Protocol u x y → Protocol v p q → Protocol (plus u v) (x*p) (y*q)
  | add {u x y p q} : Protocol u x y → Protocol u p q → Protocol u (x+p) (y+q)
theorem same_degree {u x y} (p : Protocol u x y) : y = sign (char u) * x := by
  induction p with
  | block u => exact twins u
  | scale z _ ih => rw [ih,Int.mul_left_comm z]
  | @seq u v x y p q _ _ ih ik =>
    rw [ih,ik,character,show ∀ a b, sign (a ^^ b) = sign a * sign b from by decide +kernel]
    simp only [Int.mul_assoc]; rw [Int.mul_left_comm x]
  | add _ _ ih ik => rw [ih,ik,Int.mul_add]
theorem identical {u x y} (p : Protocol u x y) : y*y = x*x := by
  rw [same_degree p]; cases char u <;> simp [sign,Int.neg_mul,Int.mul_neg]
end CT

namespace Noise
open Cups Tower SR
open ObeliskV6.Bridges.QuaternionClass (Q mul)
set_option maxHeartbeats 16000000

-- A common environment index is contracted, regardless of its charge.
theorem split_sector (x e : Forest) :
    sector (x ++ e) = (sector x ^^ sector e) := by
  unfold sector
  rw [tensor_flat,cat]
def rr (a d : Q) : Forest := [⟨[a],Y d,false⟩,⟨[mul a d],Y d,false⟩]
theorem local_grade : ∀ a d, Closed (flatten (rr a d)) ∧ sector (rr a d) = BE.oddTag d :=
  by unfold Closed; decide +kernel
theorem trace_pair {x y e b c n m}
    (p : Pathway [] (x ++ e) b n) (q : Pathway [] (y ++ e) c m) :
    sector x = sector y := by
  have a := BE.prep_block p
  have d := BE.prep_block q
  rw [split_sector] at a d
  exact (by decide +kernel : ∀ i j k : Bool,
    (i ^^ k) = false → (j ^^ k) = false → i = j) _ _ _ a d
theorem trace_rr {a d f g e b c n m}
    (p : Pathway [] (rr a d ++ e) b n) (q : Pathway [] (rr f g ++ e) c m) :
    BE.oddTag d = BE.oddTag g := by
  rw [← (local_grade a d).2,← (local_grade f g).2]
  exact trace_pair p q

-- Effect branches can carry charge to an arbitrary common detector output.
theorem kraus_shift {x y e h b n}
    (p : Pathway (x ++ e) (y ++ h) b n) (cl : Closed (flatten (x ++ e))) :
    sector y = (sector x ^^ (sector e ^^ sector h)) := by
  have a := ((identity p).2 cl).1
  rw [split_sector,split_sector] at a
  exact (by decide +kernel : ∀ i j k l : Bool,
    (i ^^ k) = (j ^^ l) → i = (j ^^ (l ^^ k))) _ _ _ _ a
theorem kraus_pair {x y u v e h b c n m}
    (p : Pathway (x ++ e) (u ++ h) b n) (q : Pathway (y ++ e) (v ++ h) c m)
    (cx : Closed (flatten (x ++ e))) (cy : Closed (flatten (y ++ e))) :
    (sector u ^^ sector v) = (sector x ^^ sector y) := by
  rw [kraus_shift p cx,kraus_shift q cy]
  exact (by decide +kernel : ∀ a b d : Bool, ((a ^^ d) ^^ (b ^^ d)) = (a ^^ b)) _ _ _
theorem independent_effect {x y u e h b c n m}
    (p : Pathway (x ++ e) (u ++ h) b n) (q : Pathway (y ++ e) (u ++ h) c m)
    (cx : Closed (flatten (x ++ e))) (cy : Closed (flatten (y ++ e))) :
    sector x = sector y := by
  have g := kraus_pair p q cx cy
  rw [Bool.xor_self] at g
  exact (by decide +kernel : ∀ a b : Bool, false = (a ^^ b) → a = b) _ _ g

-- A complete history starts at the empty boundary. Store all discarded
-- labels until the trace. The ket and bra may follow unrelated paths.
structure History where
  output : Forest
  x : Bool
  y : Bool
  n : Bool
  m : Bool
  ket : Pathway [] output x n
  bra : Pathway [] output y m
theorem same_phase (u : History) : u.x = u.y := by
  have k := ((identity u.ket).2 rfl).2
  have b := ((identity u.bra).2 rfl).2
  rw [k,b]
  rfl
def phaseBit (t l : Bool) (u : History) :=
  (t && (u.x ^^ u.y)) ^^ (l && (u.n ^^ u.m))
theorem pointwise (l : Bool) (u : History) :
    phaseBit false l u = phaseBit true l u := by simp [phaseBit,same_phase u]
def branches (t : Bool) := phaseBit t
theorem impossible : ¬ Recover branches := by
  intro d
  have a : branches false = branches true := funext fun l => funext (pointwise l)
  exact Bool.false_ne_true ((Obelisk.recovery_iff_constant_on_fibres _ id).mp d _ _ a)
theorem every_record {V : Type} (obs : (Bool → History → Bool) → V) :
    obs (branches false) = obs (branches true) :=
  congrArg obs (funext fun l => funext (pointwise l))
def empty : History :=
  ⟨[],false,false,false,false,.op (.earlier (.old (.old (.old (.wire _))))),
    .op (.earlier (.old (.old (.old (.wire _)))))⟩
theorem inhabited : phaseBit true true empty = false := rfl

-- The sector bit on each side of a density entry supplies the relative sign.
theorem density_sign (u : CT.Mask) (i j : Q) :
    (CT.power true u i ^^ CT.power true u j) =
      ((CT.power false u i ^^ CT.power false u j) ^^
       (u.r && (BE.oddTag i ^^ BE.oddTag j))) := by
  simp only [CT.power,Bool.true_and,Bool.false_and,Bool.xor_false]
  exact (by decide +kernel : ∀ a b r x y : Bool,
    ((a ^^ (r && x)) ^^ (b ^^ (r && y))) =
    ((a ^^ b) ^^ (r && (x ^^ y)))) _ _ _ _ _
end Noise
namespace Noise
open Cups CT
open ObeliskV6.Bridges.QuaternionClass (Q)
set_option maxHeartbeats 20000000
-- In the central ± eigenbasis, η distinguishes symmetric and antisymmetric modes.
def flips (u : Mask) (d : Q) :=
  (if Y d then u.b else u.a) ^^ (u.r && (X d || Y d))
theorem pairs (u : Mask) (d : Q) : turn u d = TC.z (flips u d) d :=
  (by decide +kernel : ∀ a b r d, turn ⟨a,b,false,r⟩ d =
    TC.z (flips ⟨a,b,false,r⟩ d) d) u.a u.b u.r d
def eigen (t : Bool) (u : Mask) (d : Q) (η : Bool) :=
  power t u d ^^ (η && flips u d)
theorem partner (t : Bool) (u : Mask) (d : Q) :
    power t u (TC.z true d) = power t u d ∧
    flips u (TC.z true d) = flips u d := by
  simp [power,BE.oddTag,flips,(TC.central.2.1 true d).1,(TC.central.2.1 true d).2]
theorem exchange_qubit (t : Bool) (u : Mask) :
    (eigen t u 2 false ^^ eigen t u 3 false) = (t && u.r) :=
  (by decide +kernel : ∀ t s r, (eigen t ⟨false,false,s,r⟩ 2 false ^^
     eigen t ⟨false,false,s,r⟩ 3 false) = (t && r)) t u.s u.r
def rival (t : Bool) : Q := if t then 1 else 0
def relative (t : Bool) (u : Mask) (i : Q) :=
  eigen t u i true ^^ eigen t u 3 false
theorem unknown_pair (u : Mask) :
    relative false u (rival false) = relative true u (rival true) ∧
    ∀ t, relative false u (rival t) ≠ relative true u (rival t) ↔ u.r = true :=
  (by decide +kernel : ∀ a b s r, let v : Mask := ⟨a,b,s,r⟩;
                                  relative false v (rival false) = relative true v (rival true) ∧
                                  ∀ t, relative false v (rival t) ≠ relative true v (rival t) ↔ r = true)
    u.a u.b u.s u.r
end Noise

namespace Ref
open Cups Tower SR BE
open ObeliskV6.Bridges.QuaternionClass (Q)
set_option maxHeartbeats 16000000
set_option maxRecDepth 15000

-- Entangled reference completely unrestricted in size. Coherence in
-- the data alone must be accompanied by the same change in the reference.
theorem compensation {x y r s b c n m}
    (p : Pathway [] (x ++ r) b n) (q : Pathway [] (y ++ s) c m) :
    (sector x ^^ sector y) = (sector r ^^ sector s) := by
  have k := prep_block p
  have h := prep_block q
  rw [Noise.split_sector] at k h
  exact (by decide +kernel : ∀ i j u v : Bool,
    (i ^^ u) = false → (j ^^ v) = false → (i ^^ j) = (u ^^ v)) _ _ _ _ k h

-- Generated reference, unrelated arms of the evolution and a common
-- final trace. The output apparatus and all parked wires remain in z.
structure Linked where
  x : Forest
  y : Forest
  r : Forest
  s : Forest
  z : Forest
  b : Bool
  c : Bool
  d : Bool
  e : Bool
  n : Bool
  m : Bool
  f : Bool
  g : Bool
  sourceL : Pathway [] (x ++ r) b n
  sourceR : Pathway [] (y ++ s) c m
  left : Pathway (x ++ r) z d f
  right : Pathway (y ++ s) z e g

def link (a : Linked) : Noise.History :=
  ⟨a.z,a.b ^^ a.d,a.c ^^ a.e,a.n ^^ a.f,a.m ^^ a.g,
    a.sourceL.seq a.left,a.sourceR.seq a.right⟩
theorem linked (a : Linked) :
    (sector a.x ^^ sector a.y) = (sector a.r ^^ sector a.s) ∧
    (a.b ^^ a.d) = (a.c ^^ a.e) :=
  ⟨compensation a.sourceL a.sourceR,Noise.same_phase (link a)⟩
def generated (t : Bool) (a : Linked) (l : Bool) := Noise.phaseBit t l (link a)
theorem all_depth : generated false = generated true := by
  funext a l; exact Noise.pointwise l (link a)
theorem no_decoder : ¬ Recover generated := by
  intro h
  exact Bool.false_ne_true ((Obelisk.recovery_iff_constant_on_fibres _ id).mp h _ _ all_depth)

-- A cup can have a locally odd arm. Its total sector is still zero.
def K := Noise.rr 0 3
theorem cup (x : Forest) : Pathway [] (x ++ mate x) false false :=
  .op (.earlier (.old (.old (.old (.cup x)))))
def test : Linked :=
  ⟨K,K,mate K,mate K,[],false,false,false,false,false,false,false,false,
    cup K,cup K,(cup K).adj,(cup K).adj⟩
theorem real_cup : sector test.x = true ∧ sector test.r = true ∧
    sector (test.x ++ test.r) = false := by decide +kernel

-- Phase balancing of two off-diagonal ordered edges. Reusing one
-- private mask across the two slots can retain only a reversed edge.
def both (t l : Bool) (i j : Q) : Int :=
  if i = j then 0 else
  if out i = i ∧ out j = j then sign (chi t l i ^^ chi t l j) else 0
def count (t l : Bool) := sumQ fun i => sumQ fun j => both t l i j
theorem counts : ∀ t, count t false + count t true = if t then -4 else 28 :=
  by decide +kernel
theorem parts : ∀ t,
    (sumQ fun i => sumQ fun j =>
      if Y i && Y j then both t false i j + both t true i j else 0) =
        (if t then -8 else 24) ∧
    (sumQ fun i => sumQ fun j =>
      if !(Y i || Y j) then both t false i j + both t true i j else 0) = 4 :=
  by decide +kernel
theorem mixed_cancel : ∀ t i j, Y i ≠ Y j → both t false i j + both t true i j = 0 :=
  by decide +kernel
theorem joint_flip : ∀ i j, (oddTag i ^^ oddTag j) = (oddTag j ^^ oddTag i) :=
  by decide +kernel
theorem differential : ∀ i j, ((oddTag i ^^ oddTag j) ^^ (oddTag j ^^ oddTag i)) = false ∧
    (chi false false i ^^ chi false false j ^^ chi true false i ^^ chi true false j) =
    (oddTag i ^^ oddTag j) := by decide +kernel
def corr (t : Bool) := count t false + count t true
theorem repair : Recover corr ∧ (∀ t, decide (corr t < 0) = t) := by
  have k : ∀ t, decide (corr t < 0) = t := by
    intro t; unfold corr; rw [counts]; cases t <;> rfl
  exact ⟨⟨fun a => decide (a.val < 0),k⟩,k⟩
-- Connect the private phase chart to the genuine two-wire action.
theorem chart : ∀ t l (i : Q),
    out i = (if i=1 then 5 else if i=5 then 1 else i) ∧
    chi t l i = ((decide (2 ≤ i.val%4)) && ((t && decide (i.val%2 = 1)) ^^ l)) :=
  by decide +kernel

-- Static quadrature collision. In a full-support source all entries
-- are real. The meter has phase i exactly on K. Its real component
-- is unchanged while the imaginary component can only reverse.
def component (v : Bool) (t : Bool) (u : CT.Mask) : Int :=
  sumQ fun d => if oddTag (CT.turn u d) = v then sign (CT.power t u d) else 0
def powerRead (t : Bool) (u : CT.Mask) :=
  component false t u ^ 2 + component true t u ^ 2
theorem static_collision (u : CT.Mask) : powerRead false u = powerRead true u :=
  (by decide +kernel : ∀ a b z r, powerRead false ⟨a,b,z,r⟩ =
    powerRead true ⟨a,b,z,r⟩) u.a u.b u.s u.r

-- Two masks act on the same coordinate d. Fixed points of their
-- difference are exactly the indices with identical output label.
theorem fixed (u v : CT.Mask) (d : Q) :
    CT.turn (CT.plus u v) d = d ↔ CT.turn u d = CT.turn v d := by
  have inv (x : Q) : CT.turn v (CT.turn v x) = x := by
    rw [CT.turn_add]
    simp [CT.plus,CT.turn,TC.z]
  rw [← CT.turn_add]
  constructor
  · intro h; exact (inv (CT.turn u d)).symm.trans (congrArg (CT.turn v) h)
  · intro h; rw [h,inv]
theorem combined (u v : CT.Mask) (t : Bool) (d : Q) :
    (CT.power t u d ^^ CT.power t v d) = CT.power t (CT.plus u v) d :=
  (by decide +kernel : ∀ a b r s x y z,
    (((a && x) ^^ (y && r && z)) ^^ ((b && x) ^^ (y && s && z))) =
    (((a ^^ b) && x) ^^ (y && (r ^^ s) && z))) u.s v.s u.r v.r (Y d) t (oddTag d)
def scoreMask (t : Bool) (u : CT.Mask) :=
  (sumQ fun i => if CT.turn u i = i then sign (CT.power t u i) else 0)^2 -
  (sumQ fun i => if CT.turn u i = i then 1 else 0)
def twoLifts (t : Bool) (u v : CT.Mask) :=
  let f := fun l m => scoreMask t (CT.plus (CT.flip l u) (CT.flip m v))
  f false false + f false true + f true false + f true true
theorem menu (u v : CT.Mask) :
    (twoLifts false u v ≠ twoLifts true u v ↔ u.b ≠ v.b ∧ u.r ≠ v.r) ∧
    (u.b ≠ v.b → u.r ≠ v.r → twoLifts false u v = 56 ∧ twoLifts true u v = -8) :=
  (by decide +kernel : ∀ a b z r c d w s,
    let x : CT.Mask := ⟨a,b,z,r⟩
    let y : CT.Mask := ⟨c,d,w,s⟩
    (twoLifts false x y ≠ twoLifts true x y ↔ b ≠ d ∧ r ≠ s) ∧
    (b ≠ d → r ≠ s → twoLifts false x y = 56 ∧ twoLifts true x y = -8))
    u.a u.b u.s u.r v.a v.b v.s v.r

end Ref

namespace Address
open Cups Tower SR
open ObeliskV6.Bridges.QuaternionClass (Q mul)
set_option maxHeartbeats 18000000
set_option maxRecDepth 16000

-- A conservative enlargement for the lower bound. The parked word is
-- unchanged. The active closed block may run an arbitrary old history.
-- Termwise bounds even grant nonphysical summand choices.
def clean (u : Forest) := Closed (flatten u) ∧ sector u = false
theorem null_cost {u v b n} (p : Pathway u v b n) (h : clean u) :
    clean v ∧ b = (cost u ^^ cost v) := by
  obtain ⟨e,f⟩ := SR.identity p
  obtain ⟨g,k⟩ := f h.1
  have z := g.trans h.2
  refine ⟨⟨e.mp h.1,z⟩,?_⟩
  unfold sector at z
  have x := h.2
  unfold sector at x
  simpa [IC.correction,IC.potential,sector,x,z] using k

theorem tiny (u : Forest) (h : Closed (flatten u)) (len : u.length ≤ 1) :
    sector u = false := by
  cases u with
  | nil => rfl
  | cons a as =>
    cases as with
    | nil =>
      have e : a.e = false := by simpa [Closed,flatten,par] using h
      simp [sector,flatten,par,e]
    | cons b bs => simp at len

theorem clean_parts (u r : Forest) (a : Closed (flatten u)) (b : Closed (flatten r))
    (w : u.length + r.length ≤ 3) (h : clean (u ++ r)) :
    clean u ∧ clean r := by
  have q := h.2
  rw [Noise.split_sector] at q
  have eq : sector u = sector r :=
    (by decide +kernel : ∀ x y : Bool, (x ^^ y) = false → x=y) _ _ q
  have k : sector u = false := by
    by_cases z : u.length ≤ 1
    · exact tiny u a z
    · exact eq.trans (tiny r b (by omega))
  exact ⟨⟨a,k⟩,b,eq.symm.trans k⟩

-- Width is measured at the cut, counting every parked wire.
inductive Route (width : Nat) : Forest → Forest → Bool → Bool → Prop where
  | ordinary {u v b n} : Pathway u v b n → Route width u v b n
  | cut {u v b n} (r : Forest) : Closed (flatten u) → Closed (flatten r) →
      u.length + r.length ≤ width → Pathway u v b n →
      Route width (u++r) (v++r) b n
  | seq {u v w b c n m} : Route width u v b n → Route width v w c m →
      Route width u w (b ^^ c) (n ^^ m)

theorem short {width u v b n} (w : width ≤ 3) (p : Route width u v b n)
    (h : clean u) : clean v ∧ b = (cost u ^^ cost v) := by
  induction p with
  | ordinary a => exact null_cost a h
  | @cut u v b n r a d len p =>
    obtain ⟨s,t⟩ := clean_parts u r a d (Nat.le_trans len w) h
    obtain ⟨k,y⟩ := null_cost p s
    refine ⟨⟨?_,?_⟩,?_⟩
    · unfold Closed at *
      rw [tensor_flat,cat,k.1,d]; rfl
    · rw [Noise.split_sector,k.2,t.2]; rfl
    · rw [tensor_cost,tensor_cost,y]
      exact (by decide +kernel : ∀ i j l : Bool,
        (i ^^ j) = ((i ^^ l) ^^ (j ^^ l))) _ _ _
  | seq _ _ ih ik =>
    obtain ⟨s,t⟩ := ih h
    obtain ⟨a,d⟩ := ik s
    refine ⟨a,?_⟩
    rw [t,d]
    exact (by decide +kernel : ∀ i j k : Bool,
      ((i ^^ j) ^^ (j ^^ k)) = (i ^^ k)) _ _ _

structure History (width : Nat) where
  out : Forest
  b : Bool
  c : Bool
  n : Bool
  m : Bool
  ket : Route width [] out b n
  bra : Route width [] out c m

def profile (w : Nat) (t : Bool) (h : History w) (l : Bool) :=
  (t && (h.b ^^ h.c)) ^^ (l && (h.n ^^ h.m))
def emptyHistory (w : Nat) : History w :=
  ⟨[],false,false,false,false,.ordinary Noise.empty.ket,.ordinary Noise.empty.bra⟩
theorem blind {w} (s : w ≤ 3) : profile w false = profile w true := by
  funext h l
  have k := (short s h.ket ⟨rfl,rfl⟩).2
  have b := (short s h.bra ⟨rfl,rfl⟩).2
  simp [profile,k,b]
theorem obstruction {w} (s : w ≤ 3) : ¬ Recover (profile w) := by
  intro h
  exact Bool.false_ne_true ((Obelisk.recovery_iff_constant_on_fibres _ id).mp h _ _ (blind s))

-- Two or more separately scheduled outputs do not themselves yield
-- a coherent return with a live spectator.
theorem scheduling {A : Type} (f : (Ref.Linked → Bool → Bool) → A) :
    ¬ Recover (fun t => f (Ref.generated t)) := by
  intro d
  exact Bool.false_ne_true ((Obelisk.recovery_iff_constant_on_fibres _ id).mp d
    false true (congrArg f Ref.all_depth))

-- A double wire and its ordinary dual. A translation is internal to the
-- local average. It must restore the starting site after the cyclic turn.
def leg (a : Q) (e : Bool) : Forest := [⟨[a],e,false⟩]
def pair (a b : Q) (e : Bool) := leg a e ++ leg b e
def turn (g a b : Q) (e : Bool) :=
  pair (mul g b) (TC.z e (mul g a)) e
def exponentBit (g a b : Q) (e : Bool) := phase true e g a ^^ phase true e g b
theorem action (g a b : Q) (e : Bool) :
    Pathway (pair a b e) (turn g a b e) (exponentBit g a b e) e := by
  have vac : Pathway (pair a b e) (pair (mul g a) (mul g b) e)
      (exponentBit g a b e) false := by
    have k := Pathway.vacuum g (pair a b e)
    simpa [pair,leg,eps,merge,exponent,exponentBit] using k
  have mid : Pathway (pair (mul g a) (mul g b) e)
      (pair (TC.z e (mul g a)) (mul g b) e) false e := by
    have m := Pathway.op (SR.binary (leg (mul g a) e) (leg (mul g b) e) e false)
    cases e <;> simpa [pair,leg,IC.spin,TC.z,eps,merge,total,flatten,par] using m
  have rot : Pathway (pair (TC.z e (mul g a)) (mul g b) e) (turn g a b e) false false :=
    .op (.earlier (.old (.old (.old (.rotate (leg (TC.z e (mul g a)) e) (leg (mul g b) e))))))
  simpa using (vac.seq mid).seq rot

theorem site : ∀ a b g, TC.ebit a b = Y g →
    Y (mul g b) = Y a ∧ Y (TC.z (Y g) (mul g a)) = Y b := by decide +kernel

theorem loopPair (a b : Q) (e : Bool) :
    Closed (flatten (pair a b e)) ∧ Closed (flatten (mate (pair a b e))) := by
  cases e <;> exact ⟨rfl,rfl⟩
theorem fourWires (g a b : Q) (e : Bool)
    (x : b = TC.z e (mul g a)) (y : a = mul g b) :
    Route 4 [] [] (exponentBit g a b e) e := by
  let u := pair a b e
  have z : turn g a b e = u := by unfold turn; rw [← x,← y]
  have p := action g a b e
  rw [z] at p
  have q := loopPair a b e
  have step := Route.cut (width := 4) (mate u) q.1 q.2 (by exact Nat.le_refl 4) p
  have c := Ref.cup u
  simpa using ((Route.ordinary c).seq step).seq (.ordinary c.adj)

-- Sum over ALL a,b and the independent last offset f of the two-step
-- path. Nothing in the input selects a sector. The local return must
-- be closed and restore the site. The dual is never translated.
def active (g a b : Q) (f : Bool) : Bool :=
  (f == TC.ebit a b) && (Y g == f) && (a == mul g b) && (b == TC.z f (mul g a))
def cell (t l : Bool) (g a b : Q) (f : Bool) : Int :=
  if active g a b f then sign ((t && exponentBit g a b f) ^^ (l && f)) else 0
theorem realized {g a b f} (h : active g a b f = true) :
    Route 4 [] [] (exponentBit g a b f) f ∧
    TC.ebit a b = f ∧ Y g = f ∧
    Y (mul g b) = Y a ∧ Y (TC.z f (mul g a)) = Y b := by
  simp [active] at h
  obtain ⟨⟨⟨a1,b1⟩,c⟩,d⟩ := h
  exact ⟨fourWires g a b f d c,a1.symm,b1,by rw [← c],by rw [← d]⟩
theorem moving : ∀ a b g, TC.ebit a b = Y g →
    let d := BE.diff a b
    let c := mul g b
    let f := TC.ebit a b
    mul c (BE.out d) = TC.z f (mul g a) ∧
    (exponentBit g a b f ^^ BE.basis true a d) =
    (BE.chi true false d ^^ BE.basis true c (BE.out d)) := by decide +kernel

def rawRow (t l : Bool) (g : Q) := sumQ fun a => sumQ fun b =>
  cell t l g a b false + cell t l g a b true
def coeff (t l : Bool) (g : Q) : Int :=
  if mul g g = TC.z (Y g) 0 then sign ((t && Y g && X g) ^^ (l && Y g)) else 0
theorem row : ∀ t l g, rawRow t l g = 8 * coeff t l g := by decide +kernel
def numerator (t l : Bool) := sumQ (rawRow t l)
theorem raw_sum (t l : Bool) :
    numerator t l = 8 * TC.scalar (TC.flipped TC.mixed l) t := by
  have e : rawRow t l = fun g => 8 * coeff t l g := funext (row t l)
  rw [numerator,e,SR.values]
  cases t <;> cases l <;> decide +kernel
theorem cup_size :
    ((List.finRange 8).flatMap fun a => (List.finRange 8).flatMap fun b =>
      [false,true].map fun f => (a,b,f)).length = 128 ∧
    (∀ e : Bool, ((List.finRange 8).filter fun g => Y g == e).length = 4) :=
  by decide +kernel

-- Normalize a wire cup and its cap by their joint norm factor 128.
-- The coherent return uses a four-term site average. The hidden lift
-- is averaged on probabilities. Units for the result are 1/524288.
def clickNum (t : Bool) := numerator t false ^ 2 + numerator t true ^ 2
theorem click_eq (t : Bool) :
    clickNum t = (if t then 512 else 2560) ∧
    clickNum t = 128 * BE.clicks t := by
  rw [clickNum,raw_sum,raw_sum,SR.values,SR.values,(BE.choi t).2.1]
  cases t <;> decide +kernel
theorem minimum :
    (∀ w, w < 4 → ¬ Recover (profile w)) ∧
    (∀ g a b f, active g a b f = true → Route 4 [] [] (exponentBit g a b f) f) ∧
    (∃ g a b f, active g a b f = true ∧ exponentBit g a b f = true) ∧
    Recover clickNum ∧ (∀ t, decide (clickNum t < 1536) = t) := by
  have r : ∀ t, decide (clickNum t < 1536) = t := by
    intro t; rw [(click_eq t).1]; cases t <;> rfl
  exact ⟨fun _ h => obstruction (by omega),fun _ _ _ _ h => (realized h).1,
    ⟨3,0,7,true,rfl,rfl⟩,⟨fun x => decide (x.val < 1536),r⟩,r⟩

-- Uniform randomization over the full coherent menu, forgetting which
-- interaction ran, removes even the choice of mixed interaction.
theorem uniform (l : Bool) :
    Recover (fun t => SR.uniform t l) ∧
      (∀ t, SR.uniform t l = if t then 4 else 12) := by
  refine ⟨⟨fun a => decide (a.val = 4),?_⟩,fun t => SR.no_code t l⟩
  intro t
  change decide (SR.uniform t l = 4) = t
  rw [SR.no_code]
  cases t <;> rfl

-- An unobserved record of g dephases different environmental classes.
-- Works for arbitrary pointer sets, including a singleton.
variable {E : Type} [DecidableEq E]
def same (d : Q → E) (i j : Q) : Int := if d i = d j then 1 else 0
def interference (d : Q → E) (t : Bool) :=
  sumQ fun i => sumQ fun j => same d i j *
    (coeff t false i * coeff t false j + coeff t true i * coeff t true j)
def cross (d : Q → E) :=
  same d 2 3 + same d 2 7 + same d 6 3 + same d 6 7
def within (d : Q → E) := same d 0 4 + same d 2 6 + same d 3 7
theorem diag (d : Q → E) (i : Q) : same d i i = 1 := by simp [same]
theorem sym (d : Q → E) (i j : Q) : same d i j = same d j i := by
  simp [same,eq_comm]
theorem sum_eight (f : Q → Int) :
    sumQ f = f 0 + f 1 + f 2 + f 3 + f 4 + f 5 + f 6 + f 7 := by
  change f 0 + (f 1 + (f 2 + (f 3 + (f 4 + (f 5 + (f 6 + (f 7 + 0))))))) = _
  omega
theorem leakage (d : Q → E) (t : Bool) :
    interference d t = 12 + 4 * within d + (if t then -4 else 4) * cross d := by
  have table : ∀ t l, coeff t l =
      fun i => if i=0 ∨ i=4 then 1 else
        if i=2 ∨ i=6 then sign l else if i=3 ∨ i=7 then sign (t ^^ l) else 0 := by
    intro x y; funext i
    exact (by decide +kernel : ∀ t l i, coeff t l i =
      if i=0 ∨ i=4 then 1 else if i=2 ∨ i=6 then sign l else
        if i=3 ∨ i=7 then sign (t ^^ l) else 0) x y i
  unfold interference cross within
  simp only [sum_eight,table]
  cases t <;> simp (config := {decide := true}) [sign,diag,
    sym d 4 0,sym d 6 2,sym d 7 3,sym d 3 2,sym d 7 2,sym d 3 6,sym d 7 6] <;> omega
def bridge (d : Q → E) := d 2 = d 3 ∨ d 2 = d 7 ∨ d 6 = d 3 ∨ d 6 = d 7
theorem bounds (d : Q → E) (i j : Q) :
    0 ≤ same d i j ∧ same d i j ≤ 1 := by
  unfold same; split <;> decide +kernel
theorem has_cross (d : Q → E) : bridge d ↔ 1 ≤ cross d := by
  unfold cross
  have a := bounds d 2 3
  have b := bounds d 2 7
  have c := bounds d 6 3
  have f := bounds d 6 7
  constructor
  · intro h
    rcases h with h|h|h|h
    · have : same d 2 3 = 1 := by simp [same,h]
      omega
    · have : same d 2 7 = 1 := by simp [same,h]
      omega
    · have : same d 6 3 = 1 := by simp [same,h]
      omega
    · have : same d 6 7 = 1 := by simp [same,h]
      omega
  · intro h
    by_cases x : d 2 = d 3
    · exact Or.inl x
    by_cases y : d 2 = d 7
    · exact Or.inr (Or.inl y)
    by_cases z : d 6 = d 3
    · exact Or.inr (Or.inr (Or.inl z))
    by_cases w : d 6 = d 7
    · exact Or.inr (Or.inr (Or.inr w))
    simp [same,x,y,z,w] at h

-- Unknown leakage pattern. If a cross pair survives, equality of
-- pointer values forces the within-sector count below the cross count.
theorem dominance (d : Q → E) (h : 1 ≤ cross d) : within d ≤ cross d := by
  have n := bounds d 0 4
  unfold within
  unfold cross at *
  by_cases a : d 2 = d 6
  · have s (k : Q) : same d 2 k = same d 6 k := by simp [same,a]
    have q : same d 2 6 = 1 := by simp [same,a]
    rw [s 3,s 7] at h ⊢
    by_cases b : d 3 = d 7
    · have e : same d 6 3 = same d 6 7 := by simp [same,b]
      have r := bounds d 3 7
      omega
    · have : same d 3 7 = 0 := by simp [same,b]
      omega
  · have q : same d 2 6 = 0 := by simp [same,a]
    by_cases b : d 3 = d 7
    · have s (k : Q) : same d k 3 = same d k 7 := by simp [same,b]
      have r := bounds d 3 7
      rw [s 2,s 6] at h ⊢
      omega
    · have : same d 3 7 = 0 := by simp [same,b]
      omega

theorem universal (d : Q → E) (h : bridge d) (t : Bool) :
    decide (interference d t ≤ 12) = t := by
  have z := (has_cross d).mp h
  have b := dominance d z
  have w : 0 ≤ within d := by
    unfold within
    have x := bounds d 0 4
    have y := bounds d 2 6
    have a := bounds d 3 7
    omega
  rw [leakage]
  cases t <;> simp <;> omega

theorem criterion (d : Q → E) : Recover (interference d) ↔ bridge d := by
  constructor
  · intro h
    apply (has_cross d).mpr
    have p := (Obelisk.recovery_iff_constant_on_fibres _ id).mp h
    have k : interference d false ≠ interference d true :=
      fun e => Bool.false_ne_true (p false true e)
    rw [leakage,leakage] at k
    have z : 0 ≤ cross d := by
      unfold cross
      have a := bounds d 2 3
      have b := bounds d 2 7
      have c := bounds d 6 3
      have f := bounds d 6 7
      omega
    simp at k
    omega
  · intro h
    exact ⟨fun x => decide (x.val ≤ 12),universal d h⟩
theorem fullLeak (t : Bool) : interference (fun i => i) t = 12 := by
  rw [leakage]
  cases t <;> decide +kernel
theorem noLeak (t : Bool) : clickNum t = 64 * interference (fun _ => ()) t := by
  rw [leakage,(click_eq t).1]
  cases t <;> decide +kernel
theorem onePair :
    let d := fun i : Q => if i=3 then (2 : Q) else i
    cross d = 1 ∧ interference d false = 16 ∧ interference d true = 8 ∧
    Recover (interference d) := by
  dsimp
  rw [criterion,leakage,leakage]
  unfold bridge
  decide +kernel

end Address
namespace Sampled
open Cups Tower SR
open ObeliskV6.Bridges.QuaternionClass (Q mul)
set_option maxHeartbeats 19000000
set_option maxRecDepth 14000

-- A log stores internal path data. Only the sampled g is classical.
-- A and B may differ between internal histories of the same experiment.
structure Entry where
  g : Q
  A : Bool
  B : Bool
  deriving DecidableEq
def grade (u : Forest) := par Y (flatten u)
def markBit (u : Forest) := cost u ^^ par (IC.mark false) (flatten u)
def corner (u : Forest) := par (fun i => X i && Y i) (flatten u)
def item (g : Q) (u : Forest) : Entry := ⟨g,sector u,grade u⟩
def twist (s : Entry) := X s.g && s.A
def residue (s : Entry) := (X s.g ^^ Y s.g) && s.B
def change (s : Entry) := (Y s.g && s.A) ^^ (X s.g && s.B)
def chargeSum (f : Entry → Bool) : List Entry → Bool
  | [] => false
  | h::t => f h ^^ chargeSum f t
theorem add (f : Entry → Bool) (u v : List Entry) :
    chargeSum f (u++v) = (chargeSum f u ^^ chargeSum f v) := by
  induction u with
  | nil => simp [chargeSum]
  | cons a u ih => simp [chargeSum,ih]
theorem xy_ok : IC.Compatible (fun a => X a && Y a) false := by
  unfold IC.Compatible; decide +kernel

-- This linear mark is different from the old nonlinear potential.
-- A shift by the centre changes it by precisely the lift parity.
theorem delta (g : Q) (w : Path) (h : Closed w) :
    par (IC.mark false) (move g w) = (par (IC.mark false) w ^^
      (X g && par X w) ^^ ((X g ^^ Y g) && par Y w)) := by
  have e : (fun a => IC.mark false (mul g a)) =
      (fun a => ((IC.mark false a ^^ IC.mark false g) ^^ (X g && X a)) ^^
        ((X g ^^ Y g) && Y a)) := by
    funext a
    exact (by decide +kernel : ∀ g a, IC.mark false (mul g a) =
      (((IC.mark false a ^^ IC.mark false g) ^^ (X g && X a)) ^^
        ((X g ^^ Y g) && Y a))) g a
  rw [slide,e,IC.par_xor,IC.par_xor,IC.par_xor,IC.par_const,h,IC.par_mask,IC.par_mask]
  simp
theorem deltaXY (g : Q) (w : Path) (h : Closed w) :
    par (fun i => X i && Y i) (move g w) =
      (par (fun i => X i && Y i) w ^^ ((Y g && par X w) ^^ (X g && par Y w))) := by
  have e : (fun a => X (mul g a) && Y (mul g a)) =
      (fun a => ((X a && Y a) ^^ (X g && Y g)) ^^
        ((Y g && X a) ^^ (X g && Y a))) := by
    funext a
    exact (by decide +kernel : ∀ g a, (X (mul g a) && Y (mul g a)) =
      (((X a && Y a) ^^ (X g && Y g)) ^^
        ((Y g && X a) ^^ (X g && Y a)))) g a
  rw [slide,e,IC.par_xor,IC.par_xor,IC.par_xor,IC.par_const,h,IC.par_mask,IC.par_mask]
  simp

-- The active interval and the parked interval may vary at each call.
-- A list is in expansion order. Under an adjoint the original labels
-- are kept in the log as names of the adjointed branches.
inductive Run : Forest → Forest → Bool → Bool → List Entry → Prop where
  | gate {u v b n} : Op u v b n → Run u v b n []
  | draw (g : Q) (u r : Forest) : Closed (flatten u) →
      Run (u++r) (eps g u ++ r) (exponent true g u) false [item g u]
  | seq {u v w b c n m s t} : Run u v b n s → Run v w c m t →
      Run u w (b ^^ c) (n ^^ m) (s++t)
  | adj {u v b n s} : Run u v b n s → Run v u b n s

  | hide {u v b n g} : Run u v b n [⟨g,false,false⟩] → Run u v b n []

-- Both total sector bits stay zero on reachable outputs. This permits
-- unrestricted coherent whole-word returns between local samples.
theorem conserved {u v b n s} (p : Run u v b n s) :
    sector v = sector u ∧ grade v = grade u := by
  induction p with
  | gate a =>
    have h := (locality a).1
    exact ⟨by simpa [sector] using h X false IC.x_ok,
      by simpa [grade] using h Y false IC.y_ok⟩
  | draw g u r h =>
    have yy : par Y (move g (flatten u)) = par Y (flatten u) := by
      have e : (fun a => Y (mul g a)) = (fun a => Y g ^^ Y a) := by
        funext a
        exact (by decide +kernel : ∀ g a, Y (mul g a) = (Y g ^^ Y a)) _ _
      rw [slide,e,IC.par_xor,IC.par_const,h]
      simp
    unfold Closed at h
    simp [sector,grade,tensor_flat,cat,eps_flat,shifted,h,yy]
  | seq _ _ a b => exact ⟨b.1.trans a.1,b.2.trans a.2⟩
  | adj _ a => exact ⟨a.1.symm,a.2.symm⟩
  | hide _ a => exact a

theorem freeGlobal {u b n s} (p : Run [] u b n s) (c : Closed (flatten u)) (g : Q) :
    Run u (eps g u) (exponent true g u) false [] := by
  have h : item g u = ⟨g,false,false⟩ := by
    rw [item,(conserved p).1,(conserved p).2]; rfl
  have z := Run.draw g u [] c
  rw [h,List.append_nil,List.append_nil] at z
  exact .hide z

theorem telescope {u v b n s} (p : Run u v b n s) :
    b = (cost u ^^ cost v ^^ chargeSum twist s) ∧
    (b ^^ n) = (markBit u ^^ markBit v ^^ chargeSum residue s) ∧
    (corner u ^^ corner v) = chargeSum change s := by
  induction p with
  | gate a =>
    obtain ⟨e,f⟩ := locality a
    have m := e _ true (IC.mark_ok false)
    have d := e _ false xy_ok
    simp only [markBit,corner,chargeSum,m,d,f,Bool.true_and,Bool.false_and,Bool.xor_false,
      Bool.xor_self]
    refine ⟨trivial,?_,trivial⟩
    exact (by decide +kernel : ∀ i j k l : Bool,
      ((i ^^ j) ^^ l) = ((i ^^ k) ^^ (j ^^ (k ^^ l)))) _ _ _ _
  | draw g u r h =>
    have c := eps_cost g u
    rw [tag_cost,factor,Bool.true_and] at c
    unfold charge at c
    simp only [markBit,corner,chargeSum,twist,item,sector,residue,change,grade,tensor_cost,
      tensor_flat,cat,eps_flat,delta g _ h,deltaXY g _ h,Bool.xor_false]
    have z := (by decide +kernel : ∀ a b c d e : Bool, (a ^^ b) = (c ^^ d) →
        c = ((b ^^ e) ^^ (d ^^ e) ^^ a))
      _ _ _ _ (cost r) c
    refine ⟨z,?_,?_⟩
    · rw [z]
      exact (by decide +kernel : ∀ p q a i j k : Bool,
        (p ^^ q ^^ a) =
          ((p ^^ (i ^^ j)) ^^ (q ^^ ((i ^^ a ^^ k) ^^ j)) ^^ k)) _ _ _ _ _ _
    · exact (by decide +kernel : ∀ i j k : Bool,
        ((i ^^ j) ^^ ((i ^^ k) ^^ j)) = k) _ _ _
  | seq _ _ ih ik =>
    rw [add,add,add]
    have x : ∀ a b c d e : Bool,
        ((a ^^ b ^^ d) ^^ (b ^^ c ^^ e)) = (a ^^ c ^^ (d ^^ e)) := by decide +kernel
    constructor
    · rw [ih.1,ik.1,x]
    constructor
    · rw [show ∀ a b c d : Bool, ((a ^^ b) ^^ (c ^^ d)) =
        ((a ^^ c) ^^ (b ^^ d)) from by decide +kernel,ih.2.1,ik.2.1,x]
    · rw [← ih.2.2,← ik.2.2]; simp
  | adj _ ih =>
    rw [Bool.xor_comm (cost _),Bool.xor_comm (markBit _),Bool.xor_comm (corner _)]
    exact ih

  | hide _ ih => simpa [chargeSum,twist,residue,change] using ih

-- At a genuine two-wire cyclic return the sampler restores the seam.
-- The second bit B is forced by its label, before the hidden tag sum.
def standard (e : Entry) := e.B = Y e.g
theorem pairGrade : ∀ a b,
    grade (Address.pair a b (TC.ebit a b)) = TC.ebit a b := by decide +kernel
theorem actual {a b g} (h : TC.ebit a b = Y g) :
    standard (item g (Address.pair a b (TC.ebit a b))) := by
  exact (pairGrade a b).trans h

-- A full instance of the measured turn, with spectator w. The initial
-- and final offsets agree on the active block and its lift bit is e.
theorem one (a b g : Q) (w : Forest) (h : TC.ebit a b = Y g) :
    let e := TC.ebit a b
    let u := Address.pair a b e
    Run (u++w) (Address.turn g a b e ++ w) (Address.exponentBit g a b e) e [item g u] ∧
    standard (item g u) := by
  dsimp only
  refine ⟨?_,actual h⟩
  generalize TC.ebit a b = e
  have q := Run.draw g (Address.pair a b e) w (Address.loopPair a b e).1
  have mid : Op (Address.pair (mul g a) (mul g b) e)
      (Address.pair (TC.z e (mul g a)) (mul g b) e) false e := by
    have m := SR.binary (Address.leg (mul g a) e) (Address.leg (mul g b) e) e false
    cases e <;> simpa [Address.pair,Address.leg,IC.spin,TC.z,eps,merge,total,flatten,par] using m
  have rot : Op (Address.pair (TC.z e (mul g a)) (mul g b) e) (Address.turn g a b e) false false :=
    .earlier (.old (.old (.old (.rotate (Address.leg (TC.z e (mul g a)) e) (Address.leg (mul g b) e)))))
  have passive : Op w w false false := .earlier (.old (.old (.old (.wire _))))
  have eq : eps g (Address.pair a b e) = Address.pair (mul g a) (mul g b) e := rfl
  rw [eq] at q
  have k := q.seq (.gate ((mid.seq rot).tensor passive))
  simpa [Address.exponentBit,exponent,Address.pair,Address.leg] using k

-- Equal records of the classical draws are compared even when every
-- draw is exposed. The quantum output, memory and discarded registers
-- are matched by the final trace. No reset is used.
structure History where
  output : Forest
  b : Bool
  c : Bool
  n : Bool
  m : Bool
  left : List Entry
  right : List Entry
  ket : Run [] output b n left
  bra : Run [] output c m right
  draws : left.map Entry.g = right.map Entry.g

def defect (h : History) := chargeSum residue h.left ^^ chargeSum residue h.right
def signal (h : History) := h.b ^^ h.c
def flip (h : History) := h.n ^^ h.m
theorem master (h : History) :
    signal h = (flip h ^^ defect h) ∧
    signal h = (chargeSum twist h.left ^^ chargeSum twist h.right) ∧
    chargeSum change h.left = chargeSum change h.right := by
  obtain ⟨a,b,c⟩ := telescope h.ket
  obtain ⟨d,e,f⟩ := telescope h.bra
  refine ⟨?_,?_,c.symm.trans f⟩
  · unfold signal flip defect
    exact (by decide +kernel : ∀ i j u v x y r : Bool,
      (i ^^ u) = (r ^^ x) → (j ^^ v) = (r ^^ y) →
      (i ^^ j) = ((u ^^ v) ^^ (x ^^ y))) _ _ _ _ _ _ _ b e
  · unfold signal
    rw [a,d]
    exact (by decide +kernel : ∀ i j k : Bool,
      ((i ^^ j) ^^ (i ^^ k)) = (j ^^ k)) _ _ _

def raw (t l : Bool) (h : History) := (t && signal h) ^^ (l && flip h)
def valid (s : List Entry) := ∀ a ∈ s, standard a
def foldG : List Q → Bool
  | [] => false
  | g::gs => ((X g ^^ Y g) && Y g) ^^ foldG gs
theorem seen (s : List Entry) (h : valid s) :
    chargeSum residue s = foldG (s.map Entry.g) := by
  induction s with
  | nil => rfl
  | cons a xs ih =>
    have p : a.B = Y a.g := h a (by simp)
    have q : valid xs := fun i hi => h i (by simp [hi])
    simp [chargeSum,residue,p,foldG,ih q]
def Standard (h : History) := valid h.left ∧ valid h.right
theorem cancel (h : History) (a : Standard h) : defect h = false := by
  rw [defect,seen h.left a.1,seen h.right a.2,h.draws,Bool.xor_self]
theorem switch (h : History) (l : Bool) :
    raw true l h = (raw false (!l) h ^^ defect h) := by
  unfold raw
  rw [(master h).1]
  exact (by decide +kernel : ∀ l i j : Bool,
    ((true && (i ^^ j)) ^^ (l && i)) =
    (((false && (i ^^ j)) ^^ ((!l) && i)) ^^ j)) _ _ _

-- Entire balanced record and stronger equivalence under the nuisance
-- convention. Signs, not just particular probabilities, agree.
def profile (t l : Bool) (h : {a : History // Standard a}) := raw t l h.val
theorem whole (l : Bool) : profile true l = profile false (!l) := by
  funext h
  rw [profile,profile,switch,cancel h.val h.property,Bool.xor_false]
def uncalibrated (w : Bool × Bool) := profile w.1 w.2
theorem collision :
    ¬ ∃ d : {y // ∃ w, uncalibrated w = y} → Bool,
        ∀ w, d ⟨uncalibrated w,w,rfl⟩ = w.1 := by
  intro a
  exact Bool.false_ne_true ((Obelisk.recovery_iff_constant_on_fibres _ Prod.fst).mp a
    (true,false) (false,true) (whole false)).symm

def balanced (t : Bool) (h : {a : History // Standard a}) :=
  sign (profile t false h) + sign (profile t true h)
theorem equal : balanced false = balanced true := by
  funext h
  unfold balanced
  rw [whole,whole]
  exact Int.add_comm _ _
theorem impossible : ¬ Recover balanced := by
  intro d
  exact Bool.false_ne_true ((Obelisk.recovery_iff_constant_on_fibres _ id).mp d _ _ equal)

-- Each node may be any common processing of the full path data. A
-- controller selects the next experiment after an arbitrary history.
-- A direct sum over internal branches may be taken after the proof.
abbrev Profile := {a : History // Standard a} → Bool
inductive Tree (A : Type) where
  | stop : Tree A
  | ask (test : Profile → A) (next : A → Tree A) : Tree A
def transcript {A} (t l : Bool) : Tree A → List A
  | .stop => []
  | .ask f k => f (profile t l) :: transcript t l (k (f (profile t l)))
theorem adaptive {A} (l : Bool) (s : Tree A) :
    transcript true l s = transcript false (!l) s := by
  induction s with
  | stop => rfl
  | ask f k ih =>
    simp only [transcript,whole]
    exact congrArg (List.cons _) (ih _)
theorem invariant {A V : Type} (s : Tree A) (f : List A → V)
    (h : f (transcript false false s) = f (transcript false true s)) :
    f (transcript false false s) = f (transcript true false s) := by
  rw [adaptive]; exact h
theorem adaptiveBlind {A : Type} (s : Tree A) (p : List A → Int) :
    ¬ Recover (fun t => p (transcript t false s) + p (transcript t true s)) := by
  intro d
  apply Bool.false_ne_true
  apply (Obelisk.recovery_iff_constant_on_fibres _ id).mp d false true
  simp only [adaptive]
  exact Int.add_comm _ _

-- Arbitrary closed segments, without assuming B known. One sampled
-- return never works. The same holds at every depth within one axis.
def axis (x y : Bool) (s : List Entry) :=
  ∀ e ∈ s, (X e.g = false ∧ Y e.g = false) ∨ (X e.g = x ∧ Y e.g = y)
theorem axes (s : List Entry) (x y : Bool) (p : axis x y s) :
    (x = false → chargeSum twist s = false) ∧
    (y = false → chargeSum residue s = chargeSum change s) ∧
    (x = y → chargeSum residue s = false) := by
  induction s with
  | nil => exact ⟨fun _ => rfl,fun _ => rfl,fun _ => rfl⟩
  | cons a l ih =>
    obtain ⟨i,j,k⟩ := ih (fun e he => p e (by simp [he]))
    have h := p a (by simp)
    rcases h with ⟨u,v⟩|⟨u,v⟩
    all_goals
      refine ⟨?_,?_,?_⟩
      · intro z; simp [chargeSum,twist,u,i z,z]
      · intro z; simp [chargeSum,residue,change,u,v,j z,z]
      · intro z; simp [chargeSum,residue,u,v,k z,z]

theorem sameAxis (h : History) {x y} (a : axis x y h.left) (b : axis x y h.right)
    (e : flip h = false) : signal h = false := by
  obtain ⟨i,j,k⟩ := axes _ _ _ a
  obtain ⟨p,q,r⟩ := axes _ _ _ b
  obtain ⟨u,v,w⟩ := master h
  cases x
  · rw [v,i rfl,p rfl]; rfl
  cases y
  · rw [u,e,defect,j rfl,q rfl,w,Bool.xor_self]; rfl
  · rw [u,e,defect,k rfl,r rfl]; rfl

theorem single (h : History) (len : h.left.length ≤ 1) (e : flip h = false) :
    signal h = false := by
  have g := h.draws
  generalize l : h.left = s at g len
  generalize r : h.right = t at g
  cases s with
  | nil =>
    have z : t = [] := by simpa using g.symm
    apply sameAxis h (x:=false) (y:=false) _ _ e
    · simp [axis,l]
    · simp [axis,r,z]
  | cons a s =>
    cases s with
    | cons u us => simp at len
    | nil =>
      cases t with
      | nil => simp at g
      | cons b t =>
        obtain ⟨z,w⟩ : a.g = b.g ∧ t = [] := by simpa using g
        apply sameAxis h (x:=X a.g) (y:=Y a.g) _ _ e
        · simp [axis,l]
        · simp [axis,r,w,z]

-- A nonempty example has both a sampled k term and an odd lift.
def witness : History := by
  let u := Address.pair 0 7 true
  have c : Run [] (u++mate u) false false [] :=
    .gate (.earlier (.old (.old (.old (.cup u)))))
  have q := (one 0 7 3 (mate u) rfl).1
  have a := (c.seq q).seq c.adj
  exact ⟨[],true,true,true,true,_,_,a,a,rfl⟩
theorem nonempty : Standard witness ∧ witness.left.length = 1 := by
  constructor
  · constructor <;> intro a h <;> simp [witness] at h <;> subst a <;> rfl
  · rfl
theorem knownLift (h : History) (a : Standard h) (z : flip h = false) (l : Bool) :
    raw true l h = raw false l h := by
  simp [raw,(master h).1,cancel h a,z]

-- Exact criterion even if internal B has no deterministic readout.
-- Compare two lifts by summing signs. The physical factor 1/2 is external.
def mean (t : Bool) (h : History) := sign (raw t false h) + sign (raw t true h)
def bad (h : History) := !flip h && defect h
theorem gap (h : History) : mean false h - mean true h =
    if bad h then 4 else 0 := by
  unfold mean raw bad
  rw [(master h).1]
  cases flip h <;> cases defect h <;> decide +kernel
def score (t : Bool) (xs : List (History × Int)) :=
  (xs.map fun p => p.2 * mean t p.1).sum
def mass (xs : List (History × Int)) :=
  (xs.map fun p => if bad p.1 then p.2 else 0).sum
theorem contrast (xs : List (History × Int)) :
    score false xs - score true xs = 4 * mass xs := by
  induction xs with
  | nil => rfl
  | cons p ps ih =>
    have z : p.2 * mean false p.1 - p.2 * mean true p.1 =
        4 * (if bad p.1 then p.2 else 0) := by
      rw [← Int.mul_sub,gap]
      cases bad p.1 <;> simp [Int.mul_comm]
    simp only [score,mass,List.map_cons,List.sum_cons] at *
    omega
theorem exactTest (xs : List (History × Int)) :
    Recover (fun t => score t xs) ↔ mass xs ≠ 0 := by
  unfold Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  have h := contrast xs
  constructor
  · intro d e
    exact Bool.false_ne_true (d false true (by omega))
  · intro e a b k
    cases a <;> cases b <;> first | rfl | omega
def squares (t l : Bool) := Cups.sumQ fun g => Address.rawRow t l g ^ 2
theorem sampledScore (t l : Bool) : squares t l = 384 := by
  have e : Address.rawRow t l = fun g => 8 * Address.coeff t l g :=
    funext (Address.row t l)
  rw [squares,e]
  cases t <;> cases l <;> decide +kernel

-- It suffices for B to agree at each sampled position. It can be
-- computed from the common history, without being a fixed function of g.
def stamp (a : Entry) := (a.g,a.B)
def aligned (h : History) := h.left.map stamp = h.right.map stamp
theorem alignRule (s : List Entry) :
    chargeSum residue s = ((s.map stamp).map fun a =>
      (X a.1 ^^ Y a.1) && a.2).foldr Bool.xor false := by
  induction s with
  | nil => rfl
  | cons a s ih => simp [chargeSum,residue,stamp,ih]
theorem alignZero (h : History) (a : aligned h) : defect h = false := by
  rw [defect,alignRule,alignRule,a,Bool.xor_self]
theorem alignedBlind :
    ¬ Recover (fun t (h : {p : History // aligned p}) => mean t h.val) := by
  intro f
  apply Bool.false_ne_true
  apply (Obelisk.recovery_iff_constant_on_fibres _ id).mp f false true
  funext h
  have d := gap h.val
  rw [bad,alignZero h.val h.property,Bool.and_false] at d
  exact Int.sub_eq_zero.mp d

-- Two equally offset oriented wires. Restoring the old seam after a
-- one-step turn requires Y g = e. The orientation flags are public.
theorem oriented : ∀ a b g e r s,
    dst ⟨a,e,r⟩ = src ⟨b,e,s⟩ → Y g = e →
    par Y [⟨a,e,r⟩,⟨b,e,s⟩] = (Y g && (r == s)) := by decide +kernel
theorem seam : ∀ a b g e r s,
    dst ⟨a,e,r⟩ = src ⟨b,e,s⟩ →
    src (act g ⟨b,e,s⟩) = src ⟨a,e,r⟩ → Y g = e := by
  decide +kernel

theorem minimum :
    (∀ (A : Type) (s : Tree A) (p : List A → Int),
      ¬ Recover (fun t => p (transcript t false s) + p (transcript t true s))) ∧
    (∀ (d : Q → Q), Recover (Address.interference d) ↔ Address.bridge d) ∧
    (∃ d : Q → Q, Address.cross d = 1 ∧ Recover (Address.interference d)) := by
  exact ⟨fun _ => adaptiveBlind, Address.criterion,
    ⟨fun i => if i=3 then 2 else i,Address.onePair.1,Address.onePair.2.2.2⟩⟩

-- A fixed split can be reused on either side. Even if neither charge
-- is read out, only the XOR of the sampled quotient labels matters.
def fixed (s : List Entry) (a b : Bool) := ∀ e ∈ s, e.A = a ∧ e.B = b
def parity (f : Q → Bool) : List Q → Bool
  | [] => false
  | g::gs => f g ^^ parity f gs
theorem collapse (s : List Entry) (a b : Bool) (p : fixed s a b) :
    let x := parity X (s.map Entry.g)
    let y := parity Y (s.map Entry.g)
    chargeSum twist s = (x && a) ∧
    chargeSum residue s = ((x ^^ y) && b) ∧
    chargeSum change s = ((y && a) ^^ (x && b)) := by
  induction s with
  | nil => exact ⟨rfl,rfl,rfl⟩
  | cons e s ih =>
    obtain ⟨u,v⟩ := p e (by simp)
    obtain ⟨i,j,k⟩ := ih (fun z hz => p z (by simp [hz]))
    simp only [List.map_cons,parity,chargeSum,twist,residue,change,u,v,i,j,k]
    exact (by decide +kernel : ∀ p q x y a b : Bool,
      ((p && a) ^^ (x && a)) = ((p ^^ x) && a) ∧
      (((p ^^ q) && b) ^^ ((x ^^ y) && b)) = (((p ^^ x) ^^ (q ^^ y)) && b) ∧
      (((q && a) ^^ (p && b)) ^^ ((y && a) ^^ (x && b))) =
        (((q ^^ y) && a) ^^ ((p ^^ x) && b))) _ _ _ _ _ _
def stable (h : History) := ∃ a b c d, fixed h.left a b ∧ fixed h.right c d
theorem stableZero (h : History) (p : stable h) (z : flip h = false) :
    signal h = false := by
  obtain ⟨a,b,c,d,l,r⟩ := p
  obtain ⟨i,j,k⟩ := collapse _ _ _ l
  obtain ⟨u,v,w⟩ := collapse _ _ _ r
  obtain ⟨f,g,t⟩ := master h
  rw [i,u,h.draws] at g
  rw [z,Bool.false_xor,defect,j,v,h.draws] at f
  rw [k,w,h.draws] at t
  exact (by decide +kernel : ∀ x y a b c d s : Bool,
    s = ((x && a) ^^ (x && c)) →
    s = (((x ^^ y) && b) ^^ ((x ^^ y) && d)) →
    ((y && a) ^^ (x && b)) = ((y && c) ^^ (x && d)) → s = false)
      _ _ _ _ _ _ _ g f t
theorem stableBlind :
    ¬ Recover (fun t (h : {p : History // stable p}) => mean t h.val) := by
  intro f
  apply Bool.false_ne_true
  apply (Obelisk.recovery_iff_constant_on_fibres _ id).mp f false true
  funext h
  cases a : flip h.val with
  | false => simp [mean,raw,stableZero _ h.property a]
  | true =>
    unfold mean raw
    rw [a]
    cases signal h.val <;> decide +kernel
theorem split (u r : Forest) {b n s} (p : Run [] (u++r) b n s) (g k : Q) :
    (item g u).A = (item k r).A ∧ (item g u).B = (item k r).B := by
  obtain ⟨h,d⟩ := conserved p
  have eq : ∀ i j : Bool, (i ^^ j) = false → i=j := by decide +kernel
  rw [sector,tensor_flat,cat] at h
  rw [grade,tensor_flat,cat] at d
  exact ⟨eq _ _ h,eq _ _ d⟩
end Sampled
namespace Moving
open Cups
open ObeliskV6.Bridges.QuaternionClass (Q mul)
set_option maxHeartbeats 18000000
set_option maxRecDepth 12000

-- An R R* block, with the intermediate site retained.
structure Tile where
  a : Q
  b : Q
  m : Bool
  deriving DecidableEq
def rev (u : Tile) : Tile := ⟨u.b,u.a,u.m⟩
def go (g : Q) (u : Tile) : Tile := ⟨mul g u.a,mul g u.b,Y g ^^ u.m⟩
def bit (u : Tile) := Y u.a ^^ Y u.b
def A (u : Tile) := ((Y u.a ^^ u.m) && X u.a) ^^ ((Y u.b ^^ u.m) && X u.b)
def wires (u : Tile) : Path :=
  [⟨u.a,Y u.a ^^ u.m,false⟩,⟨u.b,Y u.b ^^ u.m,true⟩]
theorem rawBlock (u : Tile) :
    Walk (Y u.a) (wires u) (Y u.b) ∧
    wires (rev u) = star (wires u) ∧ par X (wires u) = A u ∧
    par (fun _ => true) (wires u) = bit u := by
  refine ⟨?_,rfl,by simp [wires,A,par],?_⟩
  · let a : Wire := ⟨u.a,Y u.a ^^ u.m,false⟩
    let b : Wire := ⟨u.b,Y u.b ^^ u.m,true⟩
    have c : dst a = src b := by
      simp only [dst,src,a,b,Bool.false_and,Bool.true_and,Bool.xor_false]
      cases Y u.a <;> cases Y u.b <;> cases u.m <;> rfl
    have d : dst b = Y u.b := by
      simp only [dst,src,b,Bool.true_and]
      cases Y u.b <;> cases u.m <;> rfl
    have v : Walk (src b) [b] (Y u.b) := .step b (by rw [d]; exact .empty _)
    have w : Walk (src a) [a,b] (Y u.b) := .step a (c.symm ▸ v)
    simpa [a,b,src,wires] using w
  · simp only [wires,par,bit,Bool.and_true,Bool.xor_false]
    cases Y u.a <;> cases Y u.b <;> cases u.m <;> rfl
theorem yadd : ∀ g a, Y (mul g a) = (Y g ^^ Y a) := by decide +kernel
theorem translated (u : Tile) (g : Q) :
    wires (go g u) = move g (wires u) ∧
    A (go g u) = (A u ^^ (X g && bit u)) := by
  have k : ∀ a b c : Bool, ((a ^^ b) ^^ (a ^^ c)) = (b ^^ c) := by decide +kernel
  have xa : ∀ g a, X (mul g a) = (X g ^^ X a) := by decide +kernel
  constructor
  · simp [go,wires,move,act,yadd,k]
  · simp only [A,go,yadd,k,xa,bit]
    exact (by decide +kernel : ∀ a b c d e f : Bool,
      (((a ^^ b) && (c ^^ d)) ^^ ((e ^^ b) && (c ^^ f))) =
      ((((a ^^ b) && d) ^^ ((e ^^ b) && f)) ^^ (c && (a ^^ e)))) _ _ _ _ _ _
theorem reverseA (u : Tile) : A (rev u) = A u := by
  unfold A rev; exact Bool.xor_comm _ _
theorem free (g h : Q) (u : Tile) : go g u = go h u ↔ g = h := by
  constructor
  · intro p
    exact (by decide +kernel : ∀ g h a, mul g a = mul h a → g=h) _ _ u.a (congrArg Tile.a p)
  · intro p; rw [p]
theorem undo (g : Q) (u : Tile) : go (inv g) (go g u) = u := by
  have k : ∀ g a, mul (inv g) (mul g a) = a := by decide +kernel
  have y : ∀ g a, (Y (inv g) ^^ (Y g ^^ a)) = a := by decide +kernel
  simp [go,k,y]
theorem cancelGo (g : Q) {u v : Tile} (h : go g u = go g v) : u = v := by
  simpa only [undo] using congrArg (go (inv g)) h
theorem selfRev (u : Tile) : rev (rev u) = u := rfl
theorem revEq (u v : Tile) : rev u = rev v ↔ u = v := by
  exact ⟨fun h => congrArg rev h,congrArg rev⟩
theorem compose (g h : Q) (u : Tile) : go g (go h u) = go (mul g h) u := by
  simp only [go,yadd,ObeliskV6.Bridges.QuaternionClass.mul_assoc,Bool.xor_assoc]
theorem unitGo (u : Tile) : go 0 u = u := by
  have p : ∀ i, mul 0 i = i := by decide +kernel
  simp [go,p,show Y 0 = false from rfl]

-- false is nested N, true is the disjoint pairing D.
structure Four where
  w : Tile
  x : Tile
  y : Tile
  z : Tile
def prep (p : Bool) (u v : Tile) : Four :=
  if p then ⟨u,rev u,v,rev v⟩ else ⟨u,v,rev v,rev u⟩
def cap (p : Bool) (f : Four) :=
  if p then f.w = rev f.x ∧ f.y = rev f.z else f.w = rev f.z ∧ f.x = rev f.y
instance (p : Bool) (f : Four) : Decidable (cap p f) := by unfold cap; split <;> infer_instance
-- g=i on WX without a turn. h=j on XY, exchanging its two blocks.
-- The last rotation places the returned four blocks in Y X Z W order.
def out (f : Four) : Four := ⟨go 2 f.y,go 2 (go 1 f.x),f.z,go 1 f.w⟩
def phaseBit (f : Four) := (X 1 && (A f.w ^^ A f.x)) ^^
    (X 2 && (A (go 1 f.x) ^^ A f.y))
def allowed (p : Bool) (u v : Tile) :=
  bit u = true ∧ bit v = true ∧ Y v.a = (if p then Y u.a else Y u.b)
instance (p : Bool) (u v : Tile) : Decidable (allowed p u v) := by unfold allowed; infer_instance
theorem closedForm (p q : Bool) (u v : Tile) :
    cap q (out (prep p u v)) ↔ p=q ∧ v=go (if p then 1 else 3) u := by
  have eq (g : Q) (w : Tile) : go g (rev w) = rev (go g w) := rfl
  have k : go 2 (go 3 u) = go 1 u := compose 2 3 u
  have m : go 2 (go 1 (go 3 u)) = u := by
    rw [compose,compose]; exact unitGo u
  cases p <;> cases q <;> simp only [cap,out,prep,eq,revEq,selfRev,Bool.false_eq_true,
    Bool.true_eq_false,ite_true,ite_false,true_and,false_and,iff_false]
  · constructor
    · intro z; exact cancelGo 2 (z.1.trans k.symm)
    · rintro rfl; exact ⟨k,m⟩
  · intro z
    exact (by decide +kernel : (2 : Q) ≠ mul 2 1) ((free _ _ v).mp (z.1.trans (compose 2 1 v)))
  · intro z
    have r := z.2
    have c := z.1
    rw [← r,eq,revEq,compose,compose] at c
    exact (by decide +kernel : mul 2 (mul 2 1) ≠ (1 : Q)) ((free _ _ u).mp c)
  · constructor
    · intro z; exact cancelGo 2 z.1
    · rintro rfl; exact ⟨rfl,rfl⟩

theorem rowPhase (p : Bool) (u : Tile) (e : bit u = true) :
    phaseBit (prep p u (go (if p then 1 else 3) u)) = !p := by
  cases p <;> simp [phaseBit,prep,reverseA,(translated u 3).2,e,
    show X 1 = true from rfl, show X 2 = false from rfl,show X 3 = true from rfl]
theorem admissible (p : Bool) (u : Tile) :
    allowed p u (go (if p then 1 else 3) u) ↔ bit u = true := by
  cases p <;> simp [allowed,bit,go,yadd,show Y 1 = false from rfl,show Y 3 = true from rfl] <;>
    cases Y u.a <;> cases Y u.b <;> decide +kernel
def sumT (f : Tile → Int) :=
  sumQ fun a => sumQ fun b => f ⟨a,b,false⟩ + f ⟨a,b,true⟩
theorem sumPoint (u : Tile) (z : Int) :
    sumT (fun v => if v = u then z else 0) = z := by
  have point (i : Q) (k : Int) : sumQ (fun j => if j=i then k else 0) = k := by
    have h : ∀ i : Q, sumQ (fun j => if j=i then (1:Int) else 0) = 1 := by decide +kernel
    conv => rhs;  rw [← Int.one_mul k,← h i]
    unfold sumQ
    change _ = (((List.finRange 8).map fun j => if j=i then (1:Int) else 0).sum * k)
    generalize List.finRange 8 = l
    induction l with
    | nil => simp
    | cons j l ih => simp only [List.map_cons,List.sum_cons,Int.add_mul,ih]; split <;> simp
  have eq : (fun a => sumQ fun b =>
      (if (⟨a,b,false⟩ : Tile) = u then z else 0) +
      (if (⟨a,b,true⟩ : Tile) = u then z else 0)) =
      (fun a => if a=u.a then z else 0) := by
    funext a
    rw [← point u.b (if a=u.a then z else 0)]
    apply congrArg sumQ
    funext b
    rcases u with ⟨i,j,r⟩
    by_cases h : a=i <;> by_cases g : b=j <;> cases r <;> simp [h,g]
  unfold sumT
  rw [eq,point]

def term (t p q : Bool) (u v : Tile) : Int :=
  if allowed p u v ∧ cap q (out (prep p u v)) then sign (t && phaseBit (prep p u v)) else 0
def block (t p q : Bool) := sumT fun u => sumT (term t p q u)
theorem slice (t p q : Bool) (u : Tile) :
    sumT (term t p q u) =
      if p=q ∧ bit u = true then sign (t && !p) else 0 := by
  have r : term t p q u = (fun v =>
      if v=go (if p then 1 else 3) u then
        (if p=q ∧ bit u = true then sign (t && !p) else 0) else 0) := by
    funext v
    rw [term]
    simp only [closedForm]
    by_cases k : v=go (if p then 1 else 3) u
    · subst v
      cases e : bit u
      · simp [admissible,e]
      · simp [admissible,e,rowPhase p u e]
    · simp [k]
  rw [r,sumPoint]
theorem components (t p q : Bool) :
    block t p q = if p=q then 64 * sign (t && !p) else 0 := by
  have r : (fun u => sumT (term t p q u)) =
      (fun u => if p=q ∧ bit u = true then sign (t && !p) else 0) := funext (slice t p q)
  rw [block,r]
  cases t <;> cases p <;> cases q <;> decide +kernel

def amp (t : Bool) := block t false false + block t false true +
  block t true false + block t true true
def click (t : Bool) := amp t ^ 2
theorem amplitude (t : Bool) : amp t = if t then 0 else 128 := by
  simp only [amp,components]
  cases t <;> decide +kernel
theorem pooled (t : Bool) : click t = if t then 0 else 16384 := by
  rw [click,amplitude]; cases t <;> decide +kernel
theorem singular (p q : Bool) : block false p q ^ 2 = block true p q ^ 2 := by
  rw [components,components]; cases p <;> cases q <;> decide +kernel
def short (t : Bool) (h : {h : Sampled.History // h.left.length ≤ 1}) := Sampled.mean t h.val
theorem below : short false = short true := by
  funext h
  unfold short Sampled.mean Sampled.raw
  cases e : Sampled.flip h.val with
  | false => rw [Sampled.single _ h.property e]; rfl
  | true => cases Sampled.signal h.val <;> decide +kernel

theorem minimum : (¬ Recover short) ∧ Recover click ∧
    (∀ t, decide (click t = 0) = t) := by
  have d : ∀ t, decide (click t = 0) = t := by
    intro t; rw [pooled]; cases t <;> decide +kernel
  refine ⟨?_,⟨fun x => decide (x.val = 0),d⟩,d⟩
  intro f
  exact Bool.false_ne_true ((Obelisk.recovery_iff_constant_on_fibres _ id).mp f _ _ below)
-- Moving an arbitrary shared cut without a coherent sum of layouts.
-- A strand records ket and bra sites at each end and their two X labels.
-- Work in frames which absorb independent whole-circle translations.
abbrev Site := Bool × Bool
structure Strand where
  a : Site
  b : Site
  x : Bool
  y : Bool
def ht (a : Site) : Int := (a.1 ^^ a.2).toInt
def dist (v : Strand) := ht v.b - ht v.a
def dualS (v : Strand) : Strand := ⟨v.b,v.a,v.x,v.y⟩
def pot (v : Strand) : Int :=
  dist v * v.x.toInt + 2 * (v.a.2 ^^ v.b.2).toInt * (v.x ^^ v.y).toInt * v.x.toInt
def shiftS (x y : Bool) (v : Strand) : Strand :=
  ⟨(v.a.1 ^^ y,v.a.2 ^^ y),(v.b.1 ^^ y,v.b.2 ^^ y),v.x ^^ x,v.y ^^ x⟩
def phaseS (x : Bool) (v : Strand) :=
  x && (((v.a.1 ^^ v.b.1) && v.x) ^^ ((v.a.2 ^^ v.b.2) && v.y))
theorem strandRule : ∀ a b c d i j x y : Bool,
    let v : Strand := ⟨(a,b),(c,d),i,j⟩
    (pot (shiftS x y v) - pot v - x.toInt * dist v) % 4 =
    2 * (phaseS x v).toInt := by decide +kernel
theorem strandDual : ∀ a b c d i j : Bool,
    let v : Strand := ⟨(a,b),(c,d),i,j⟩
    (pot (dualS v) + pot v) % 4 = 0 := by decide +kernel
abbrev Net := List Strand
def H (s : Net) := (s.map pot).sum
def height (s : Net) := (s.map dist).sum
def sgn (x : Bool) : Net → Bool
  | [] => false
  | v :: s => phaseS x v ^^ sgn x s
inductive Trail : Site → Net → Site → Prop where
  | nil (i) : Trail i [] i
  | cons (v : Strand) {s k} : Trail v.b s k → Trail v.a (v::s) k
theorem ends {i j s} (p : Trail i s j) : height s = ht j - ht i := by
  induction p with
  | nil => simp [height]
  | cons _ _ h =>
    simp only [height,List.map_cons,List.sum_cons,dist] at *
    omega
theorem sheet (s : Net) (x y : Bool) :
    (H (s.map (shiftS x y)) - H s - x.toInt * height s) % 4 = 2 * (sgn x s).toInt := by
  induction s with
  | nil => simp [H,height,sgn]
  | cons v s ih =>
    obtain ⟨⟨a,b⟩,⟨c,d⟩,i,j⟩ := v
    have z := strandRule a b c d i j x y
    dsimp only at z
    simp only [H,height,List.map_cons,List.sum_cons,Int.mul_add,sgn] at *
    cases h : phaseS x ⟨(a,b),(c,d),i,j⟩ <;> cases k : sgn x s <;>
      rw [h] at z <;> rw [k] at ih <;> simp at * <;> omega
theorem joinH (s r : Net) : H (s++r) = H s + H r := by
  simp [H,List.sum_append]
def mirror (s : Net) := s.reverse.map dualS
theorem cups (s : Net) : (H s + H (mirror s)) % 4 = 0 := by
  induction s with
  | nil => rfl
  | cons v s ih =>
    obtain ⟨⟨a,b⟩,⟨c,d⟩,i,j⟩ := v
    have z := strandDual a b c d i j
    dsimp only at z
    simp only [mirror,List.reverse_cons,List.map_append,joinH] at *
    simp only [H,List.map_cons,List.sum_cons,List.map_nil,List.sum_nil] at *
    omega

-- Arbitrary permutations, matched planar diagrams, and moving common draws.
inductive Shared : Net → Net → Bool → Prop where
  | perm {u v} : List.Perm u v → Shared u v false
  | cup (s) : Shared [] (s ++ mirror s) false
  | draw (x y : Bool) {i s} : Trail i s i →
      Shared s (s.map (shiftS x y)) (sgn x s)
  | tensor {u v r w b c} : Shared u v b → Shared r w c → Shared (u++r) (v++w) (b ^^ c)
  | adj {u v b} : Shared u v b → Shared v u b
  | seq {u v w b c} : Shared u v b → Shared v w c → Shared u w (b ^^ c)
theorem parityJoin {i j k : Int} {b c : Bool}
    (f : (j - i) % 4 = 2*b.toInt) (g : (k - j) % 4 = 2*c.toInt) :
    (k-i) % 4 = 2*(b ^^ c).toInt := by
  cases b <;> cases c <;> simp at * <;> omega
theorem permH {u v : Net} (p : List.Perm u v) : H u = H v := by
  induction p with
  | nil => rfl
  | cons _ _ ih => simp [H] at *; exact ih
  | swap => simp [H]; omega
  | trans _ _ i j => exact i.trans j
theorem invariantH {u v b} (p : Shared u v b) :
    (H v - H u) % 4 = 2*b.toInt := by
  induction p with
  | perm h => rw [permH h]; simp
  | cup s => rw [joinH,show H [] = 0 from rfl,Int.sub_zero,cups]; rfl
  | @draw x y i s p =>
    have z := sheet s x y
    rw [ends p,Int.sub_self,Int.mul_zero,Int.sub_zero] at z
    exact z
  | @tensor u v r w b c _ _ f g =>
    rw [joinH,joinH]
    cases b <;> cases c <;> simp at * <;> omega
  | @adj u v b _ h => cases b <;> simp at * <;> omega
  | seq _ _ f g => exact parityJoin f g
theorem sharedZero {b} (p : Shared [] [] b) : b = false := by
  have h := invariantH p
  cases b <;> first | rfl | contradiction

-- Even a traced register may remain live. If its two raw copies agree,
-- or their frames differ by a simultaneous relative shift, height is
-- zero on each strand and the charge controls the remaining term.
def terminal (d : Bool) (v : Strand) :=
  dist v = 0 ∧ (v.x ^^ v.y) = d
def xpar : Net → Bool
  | [] => false
  | v::s => ((v.a.2 ^^ v.b.2) && v.x) ^^ xpar s
theorem terminalRule (d : Bool) (s : Net) (p : ∀ v ∈ s, terminal d v) :
    H s % 4 = 2 * (d && xpar s).toInt := by
  induction s with
  | nil => cases d <;> rfl
  | cons v s ih =>
    have m := ih (fun w h => p w (by simp [h]))
    obtain ⟨a,b⟩ := p v (by simp)
    have eq : pot v = 2 * (d && ((v.a.2 ^^ v.b.2) && v.x)).toInt := by
      rw [pot,a,b,Int.zero_mul,Int.zero_add]
      cases v.a.2 ^^ v.b.2 <;> cases v.x <;> cases d <;> decide +kernel
    rw [show H (v::s) = pot v + H s from rfl,eq,xpar]
    cases d <;> cases h : xpar s <;> cases (v.a.2 ^^ v.b.2) && v.x <;> simp [h] at m ⊢ <;> omega
theorem traced {s : Net} {b d : Bool} (p : Shared [] s b)
    (f : ∀ v ∈ s, terminal d v) (clean : d = false ∨ xpar s = false) : b = false := by
  have h := invariantH p
  rw [show H [] = 0 from rfl,Int.sub_zero,terminalRule d s f] at h
  rcases clean with z | z <;> rw [z] at h <;> cases b <;> simp_all

open Tower Sampled
def flat (u : Tile) : Forest := [⟨[u.a],Y u.a ^^ u.m,false⟩,⟨[u.b],Y u.b ^^ u.m,true⟩]
def full (s : Four) : Forest := flat s.w ++ flat s.x ++ flat s.y ++ flat s.z
theorem make (p : Bool) (u v : Tile) : SR.Op [] (full (prep p u v)) false false := by
  have c (w : Forest) : SR.Op [] (w++mate w) false false :=
    .earlier (.old (.old (.old (.cup w))))
  cases p
  · exact c (flat u ++ flat v)
  · exact (c (flat u)).tensor (c (flat v))
theorem pivot (s r : Forest) : SR.Op (s++r) (r++s) false false :=
  .earlier (.old (.old (.old (.rotate s r))))
theorem form (p : Bool) (s : Four) (h : cap p s) :
    SR.Op [] (full s) false false := by
  rcases s with ⟨a,b,c,d⟩
  cases p <;> simp [cap] at h
  · obtain ⟨rfl,rfl⟩ := h
    exact make false (rev d) (rev c)
  · obtain ⟨rfl,rfl⟩ := h
    exact make true (rev b) (rev d)

def seed : Tile := ⟨0,2,false⟩
def source4 (p : Bool) := prep p seed (go (if p then 1 else 3) seed)
def lft (f : Four) := flat f.w ++ flat f.x
def mid (f : Four) := eps 1 (flat f.x) ++ flat f.y
def log2 (p : Bool) := [item 1 (lft (source4 p)), item 2 (mid (source4 p))]
theorem flatGo (g : Q) (u : Tile) : flat (go g u) = eps g (flat u) := by
  have e : ∀ a b c : Bool, ((a ^^ b) ^^ (a ^^ c)) = (b ^^ c) := by decide +kernel
  simp [flat,eps,go,yadd,e,merge]
theorem realized (p : Bool) : Run [] [] (!p) false (log2 p) := by
  let v := go (if p then 1 else 3) seed
  let s := source4 p
  have start := make p seed v
  have stop := form p (out s) ((closedForm p p seed v).mpr ⟨rfl,rfl⟩)
  have c : Closed (flatten (lft s)) := (by intro j; cases j <;> unfold Closed <;> decide +kernel : ∀ j, Closed (flatten (lft (source4 j)))) p
  have d : Closed (flatten (mid s)) := (by intro j; cases j <;> unfold Closed <;> decide +kernel : ∀ j, Closed (flatten (mid (source4 j)))) p
  have first := Run.draw 1 (lft s) (flat s.y ++ flat s.z) c
  have turn := pivot (eps 1 (flat s.w)) (eps 1 (flat s.x) ++ flat s.y ++ flat s.z)
  have second := Run.draw 2 (mid s) (flat s.z ++ eps 1 (flat s.w)) d
  have swap := (pivot (eps 2 (eps 1 (flat s.x))) (eps 2 (flat s.y))).tensor
    (show SR.Op (flat s.z ++ eps 1 (flat s.w)) (flat s.z ++ eps 1 (flat s.w)) false false from
      .earlier (.old (.old (.old (.wire _)))))
  have q := (((Run.gate start).seq first).seq (.gate turn)).seq second
  have endEq : full (out s) = (eps 2 (flat s.y) ++ eps 2 (eps 1 (flat s.x))) ++
      (flat s.z ++ eps 1 (flat s.w)) := by
    simp only [full,out,flatGo,List.append_assoc]
  rw [endEq] at stop
  have finish := (q.seq (.gate swap)).seq (.gate stop.adj)
  have r : ∀ j, (false ^^ exponent true 1 (lft (source4 j)) ^^ false ^^ exponent true 2 (mid (source4 j)) ^^
      (false ^^ false) ^^ false) = !j := by decide +kernel
  rw [r p] at finish
  exact finish
def pairHistory : History :=
  ⟨[],true,false,false,false,log2 false,log2 true,realized false,realized true,rfl⟩
theorem breaks :
    pairHistory.left.map Entry.g = [1,2] ∧ pairHistory.left.length = 2 ∧
    defect pairHistory = true ∧ flip pairHistory = false ∧ signal pairHistory = true ∧
    mass [(pairHistory,1)] = 1 := by
  exact ⟨rfl,rfl,rfl,rfl,rfl,rfl⟩

-- Relative sign may be unknown if the two ends use the same convention.
def signed (t l r : Bool) := (block t false false + sign l * sign r * block t true true)^2
theorem matched (t l : Bool) : signed t l l = click t := by
  rw [signed,components,components,pooled]
  cases t <;> cases l <;> decide +kernel
theorem mismatch : signed false false true = signed true false false := by
  simp only [signed,components]; decide +kernel

-- The two seam checks, before any use of a cap or of the twist.
def fits (s : Four) : Prop :=
  Y s.w.b = Y s.x.a ∧ Y s.x.b = Y s.y.a ∧
  Y s.y.b = Y s.z.a ∧ Y s.z.b = Y s.w.a
def accepts (s : Four) : Prop :=
  fits s ∧ bit s.w = bit s.x ∧ bit s.x = bit s.y ∧ bit s.x = true
theorem seams (p : Bool) (u v : Tile) :
    accepts (prep p u v) ↔ allowed p u v := by
  cases p <;> simp only [accepts,prep,fits,bit,rev,allowed,Bool.false_eq_true,ite_false,ite_true] <;>
    cases Y u.a <;> cases Y u.b <;> cases Y v.a <;> cases Y v.b <;> decide +kernel
theorem siteReturn (s : Four) (h : accepts s) : fits (out s) := by
  simp only [accepts,fits,bit] at h
  obtain ⟨⟨a,b,c,d⟩,e,f,g⟩ := h
  simp only [fits,out,go,yadd,show Y 1 = false from rfl,show Y 2 = true from rfl]
  rw [a] at e
  rw [b] at g e f
  rw [c] at f
  rw [d]
  cases h₁ : Y s.w.a <;> cases h₂ : Y s.x.a <;> cases h₃ : Y s.y.a <;> cases h₄ : Y s.z.a <;>
    simp_all

-- The unmarked sum of the two unit-weight cup diagrams has norm
-- squared 8192+8192+2*128. Two sampler amplitudes each contribute 1/2.
def denom : Int := (4 * (8192 + 8192 + 2 * 128)) ^ 2
theorem units : denom = 270400 * click false ∧ click true = 0 := by
  rw [pooled,pooled]; decide +kernel

-- In the positive-coefficient experiment every other outcome has
-- some number of positive and negative paths under the twist.
def other (t : Bool) (a : Nat × Nat) : Int :=
    ((a.1 : Int) + sign t * (a.2 : Int)) ^ 2
theorem dominance (a : Nat × Nat) : other true a ≤ other false a := by
  have k : 0 ≤ (a.1 : Int) * (a.2 : Int) := Int.mul_nonneg (by omega) (by omega)
  have h : 0 ≤ (a.2 : Int) * (a.1 : Int) := Int.mul_nonneg (by omega) (by omega)
  simp only [other,sign,ite_true,Bool.false_eq_true,ite_false,Int.one_mul,Int.neg_mul,
    Int.pow_succ,Int.pow_zero,Int.add_mul,Int.mul_add,Int.mul_neg]
  omega
def rest (t : Bool) (xs : List (Nat × Nat)) := (xs.map (other t)).sum
theorem allOther (xs : List (Nat × Nat)) : rest true xs ≤ rest false xs := by
  induction xs with
  | nil => exact Int.le_refl _
  | cons a l ih =>
    simp only [rest,List.map_cons,List.sum_cons] at *
    exact Int.add_le_add (dominance a) ih
theorem forgotten (xs : List (Nat × Nat)) :
    Recover (fun t => click t + rest t xs) := by
  have h := allOther xs
  have s : click true + rest true xs < click false + rest false xs := by
    rw [pooled,pooled]; simp; omega
  refine ⟨fun a => decide (a.val < click false + rest false xs),?_⟩
  intro t
  cases t <;> simp [s]
end Moving
namespace Cyclic
open Moving Cups
set_option maxHeartbeats 13000000
set_option maxRecDepth 12000

-- Cross parity of one X label with the difference of exchange bits.
-- i=false reads the ket, true the bra. The sites are paired.
def gap (a : Site) := a.1 ^^ a.2
def de (v : Strand) := gap v.a ^^ gap v.b
def mark (i : Bool) (v : Strand) := (if i then v.y else v.x) && de v
def fold (f : Strand → Bool) : Net → Bool
  | [] => false
  | v::s => f v ^^ fold f s
theorem append (f : Strand → Bool) (a b : Net) :
    fold f (a++b) = (fold f a ^^ fold f b) := by
  induction a with
  | nil => simp [fold]
  | cons v s h => simp [fold,h]
theorem shuffle (f : Strand → Bool) {s r : Net} (p : List.Perm s r) :
    fold f s = fold f r := by
  induction p with
  | nil => rfl
  | cons _ _ h => simp [fold,h]
  | swap => simp [fold,Bool.xor_left_comm]
  | trans _ _ h k => exact h.trans k
theorem reversed (i : Bool) (s : Net) :
    fold (mark i) (mirror s) = fold (mark i) s := by
  induction s with
  | nil => rfl
  | cons v s ih =>
    rw [show mirror (v::s) = mirror s ++ [dualS v] by
      simp [mirror],append,ih]
    simp [fold,mark,dualS,de,Bool.xor_comm]
theorem boundary {a b : Site} {s} (h : Trail a s b) :
    fold de s = (gap a ^^ gap b) := by
  induction h with
  | nil => simp [fold]
  | cons v p ih => rw [fold,ih,de]; simp
-- A translation may be chosen independently on the two copies.
def slide (x y z t : Bool) (v : Strand) : Strand :=
  ⟨(v.a.1 ^^ y,v.a.2 ^^ t),(v.b.1 ^^ y,v.b.2 ^^ t),v.x ^^ x,v.y ^^ z⟩
theorem step (i x y z t : Bool) (v : Strand) :
    mark i (slide x y z t v) =
    (mark i v ^^ ((if i then z else x) && de v)) := by
  have q : de (slide x y z t v) = de v := by
    unfold de slide gap
    exact (by decide +kernel : ∀ a b c d e f : Bool,
      (((a ^^ e) ^^ (b ^^ f)) ^^ ((c ^^ e) ^^ (d ^^ f))) =
        ((a ^^ b) ^^ (c ^^ d))) _ _ _ _ _ _
  rw [mark,q,mark]
  cases i <;> simp only [slide,Bool.false_eq_true,ite_false,ite_true] <;>
    exact (by decide +kernel : ∀ a b c : Bool,
      ((a ^^ b) && c) = ((a && c) ^^ (b && c))) _ _ _
theorem along (i x y z t : Bool) (s : Net) :
    fold (mark i) (s.map (slide x y z t)) =
    (fold (mark i) s ^^ ((if i then z else x) && fold de s)) := by
  induction s with
  | nil => simp [fold]
  | cons v s ih =>
    rw [List.map_cons,fold,step,ih,fold,fold]
    exact (by decide +kernel : ∀ a b c d e : Bool,
      ((a ^^ (b && c)) ^^ (d ^^ (b && e))) =
        ((a ^^ d) ^^ (b && (c ^^ e)))) _ _ _ _ _
theorem shared (i : Bool) {s r b} (p : Shared s r b) :
    fold (mark i) s = fold (mark i) r := by
  induction p with
  | perm h => exact shuffle _ h
  | cup s => rw [append,reversed,Bool.xor_self]; rfl
  | @draw x y a s h =>
    change _ = fold _ (s.map (slide x y x y))
    rw [along,boundary h]; simp
  | tensor _ _ h k => rw [append,append,h,k]
  | adj _ h => exact h.symm
  | seq _ _ h k => exact h.trans k

-- Even permit different translations on a common closed interval
-- and replacement of paths with constant X labels and fixed endpoints.
def uniform (x y : Bool) (s : Net) := ∀ v ∈ s, v.x = x ∧ v.y = y
theorem constantX (i x y : Bool) (s : Net) (p : uniform x y s) :
    fold (mark i) s = ((if i then y else x) && fold de s) := by
  induction s with
  | nil => simp [fold]
  | cons v s ih =>
    obtain ⟨a,b⟩ := p v (by simp)
    rw [fold,mark,a,b,ih (fun w h => p w (by simp [h])),fold]
    exact (by decide +kernel : ∀ a b c : Bool,
      ((a && b) ^^ (a && c)) = (a && (b ^^ c))) _ _ _
inductive Route : Net → Net → Prop where
  | old {s r b} : Shared s r b → Route s r
  | translate {a s} (x y z t) : Trail a s a → Route s (s.map (slide x y z t))
  | seed {a b s r x y} : Trail a s b → Trail a r b →
      uniform x y s → uniform x y r → Route s r
  | join {s r u v} : Route s r → Route u v → Route (s++u) (r++v)
  | back {s r} : Route s r → Route r s
  | seq {s r u} : Route s r → Route r u → Route s u
theorem conserved (i : Bool) {s r} (p : Route s r) :
    fold (mark i) s = fold (mark i) r := by
  induction p with
  | old h => exact shared _ h
  | translate _ _ _ _ h => rw [along,boundary h]; simp
  | seed h k a b => rw [constantX _ _ _ _ a,constantX _ _ _ _ b,boundary h,boundary k]
  | join _ _ h k => rw [append,append,h,k]
  | back _ h => exact h.symm
  | seq _ _ h k => exact h.trans k

def paired (a b : Wire) : Strand := ⟨(src a,src b),(dst a,dst b),X a.a,X b.a⟩
theorem raw (a b : Wire) : de (paired a b) = (a.e ^^ b.e) := by
  unfold de paired gap dst
  exact (by decide +kernel : ∀ a b c d : Bool,
    ((a ^^ b) ^^ ((a ^^ c) ^^ (b ^^ d))) = (c ^^ d)) _ _ _ _
def word (s : Four) := wires s.w ++ wires s.x ++ wires s.y ++ wires s.z
def pair (s r : Four) : Net := List.zipWith paired (word s) (word r)
def reachable (s r : Four) := ∃ env : Net, (∀ v ∈ env, de v = false) ∧
    Route [] (pair s r ++ env)
theorem trace (i : Bool) (s : Net) (h : ∀ v ∈ s, de v = false) :
    fold (mark i) s = false := by
  induction s with
  | nil => rfl
  | cons v s ih =>
    rw [fold,mark,h _ (by simp),ih (fun w p => h w (by simp [p]))]; simp
theorem zero (i : Bool) {s r} (p : reachable s r) :
    fold (mark i) (pair s r) = false := by
  obtain ⟨env,e,h⟩ := p
  have k := conserved i h
  rw [append,trace i _ e,Bool.xor_false] at k
  exact k.symm

-- Explicit composable output words, each unique to one matching.
def a0 : Tile := ⟨0,0,false⟩
def n := prep false ⟨1,0,false⟩ a0
def d := prep true ⟨0,0,true⟩ a0
theorem physical : fits n ∧ fits d ∧ cap false n ∧ ¬ cap true n ∧
    cap true d ∧ ¬ cap false d := by
  unfold fits
  decide +kernel
theorem obstruction : ¬ reachable n d := by
  intro h
  exact Bool.false_ne_true (zero false h).symm

-- A necessary support condition. It permits arbitrary branch weights.
-- Any common processing mapping all-zero entries to zero preserves it.
def Supported {K : Type} [Zero K] (m : Four → Four → K) :=
  ∀ s r, m s r ≠ 0 → reachable s r
theorem classical {K I : Type} [Zero K] (m : I → Four → Four → K)
    (good : ∀ i, Supported (m i)) (combine : (I → K) → K)
    (h : combine (fun _ => 0) = 0) :
    Supported (fun s r => combine (fun i => m i s r)) := by
  intro s r nz
  by_cases a : reachable s r
  · exact a
  · have q : (fun i => m i s r) = (fun _ => 0) := by
      funext i
      exact Classical.byContradiction (fun ne => a (good i s r ne))
    exact False.elim (nz ((congrArg combine q).trans h))
theorem other : ¬ reachable d n := by
  intro h
  exact Bool.false_ne_true (zero true h).symm
theorem offDiagonal {K : Type} [Zero K] {m : Four → Four → K} (h : Supported m) :
    m n d = 0 ∧ m d n = 0 :=
  ⟨Classical.byContradiction fun z => obstruction (h _ _ z),
   Classical.byContradiction fun z => other (h _ _ z)⟩

-- These are unnormalised orbit coordinates. Only composable words are
-- physical. The formulas extend to all words for the rotation identities.
def turn (s : Four) : Four := ⟨s.x,s.y,s.z,s.w⟩
theorem order (s : Four) : turn (turn (turn (turn s))) = s := rfl
theorem cyclicSites (s : Four) : fits (turn s) ↔ fits s := by
  simp only [fits,turn]
  exact ⟨fun h => ⟨h.2.2.2,h.1,h.2.1,h.2.2.1⟩,
         fun h => ⟨h.2.1,h.2.2.1,h.2.2.2,h.1⟩⟩
theorem flipRev (a b : Tile) : a = rev b ↔ b = rev a :=
  ⟨fun h => (congrArg rev h).symm, fun h => (congrArg rev h).symm⟩
theorem rotateCups (s : Four) (p : Bool) : cap p (turn s) ↔ cap (!p) s := by
  cases p <;> simp [cap,turn]
  · rw [flipRev s.x s.w,flipRev s.y s.z]; simp
  · rw [flipRev s.z s.w,and_comm]
def cup (p : Bool) (s : Four) : Int := if cap p s then 1 else 0
def plus (s : Four) := cup false s + cup true s
def target (s r : Four) := plus s * plus r
def mixture (s r : Four) := cup false s * cup false r + cup true s * cup true r
theorem turnCup (p : Bool) (s : Four) : cup p (turn s) = cup (!p) s := by
  simp only [cup,rotateCups]
theorem turnPlus (s : Four) : plus (turn s) = plus s := by
  unfold plus; rw [turnCup,turnCup]; exact Int.add_comm _ _
theorem turnMix (s r : Four) : mixture (turn s) (turn r) = mixture s r := by
  simp only [mixture,turnCup,Bool.not_true,Bool.not_false]
  exact Int.add_comm _ _
theorem projection (s : Four) :
    cup false s + cup false (turn s) + cup false (turn (turn s)) +
       cup false (turn (turn (turn s))) = 2 * plus s := by
  simp only [plus,turnCup,Bool.not_true,Bool.not_false]
  omega
theorem entries : cup false n = 1 ∧ cup true n = 0 ∧ cup false d = 0 ∧ cup true d = 1 := by
  decide +kernel
theorem separation : target n d = 1 ∧ mixture n d = 0 := by decide +kernel
theorem noPrep : ¬ Supported target := by
  intro h
  exact obstruction (h _ _ (by rw [separation.1]; decide +kernel))
theorem noScale {K : Type} [Zero K] (m : Four → Four → K) (a : K) (ha : a ≠ 0)
    (eq : ∀ s r, fits s → fits r → target s r = 1 → m s r = a) : ¬ Supported m := by
  intro h
  exact ha ((eq n d physical.1 physical.2.1 separation.1).symm.trans (offDiagonal h).1)
-- In an arbitrary coefficient system the two exclusive entries read
-- the two off-diagonal coefficients directly, including complex ones.
theorem noCross {K : Type} [Zero K] (m : Four → Four → K) (c : Bool → Bool → K)
    (basis : ∀ p q s r, fits s → fits r →
      cap p s → ¬ cap (!p) s → cap q r → ¬ cap (!q) r → m s r = c p q)
    (h : Supported m) : c false true = 0 ∧ c true false = 0 := by
  obtain ⟨f,g,a,b,x,y⟩ := physical
  exact ⟨(basis false true n d f g a b x y).symm.trans (offDiagonal h).1,
         (basis true false d n g f x y a b).symm.trans (offDiagonal h).2⟩

-- Converse at the level of the support condition.
def zipTile (a b : Tile) : Net := List.zipWith paired (wires a) (wires b)
theorem revZip (u v : Tile) : zipTile (rev u) (rev v) = mirror (zipTile u v) := by
  have k (a b : Wire) : paired (dual a) (dual b) = dualS (paired a b) := by
    simp only [paired,dualS,(reverse_wire a).1,(reverse_wire a).2.1,
      (reverse_wire b).1,(reverse_wire b).2.1]; rfl
  rw [zipTile,(rawBlock u).2.1,(rawBlock v).2.1]
  simp [wires,star,mirror,zipTile,k]
theorem decomposition (s r : Four) : pair s r =
    zipTile s.w r.w ++ zipTile s.x r.x ++ zipTile s.y r.y ++ zipTile s.z r.z := rfl
theorem diagonal {p s r} (a : cap p s) (b : cap p r) : reachable s r := by
  refine ⟨[],by simp,?_⟩
  rw [List.append_nil,decomposition]
  cases p <;> simp [cap] at a b
  · rw [a.1,a.2,b.1,b.2,revZip,revZip]
    exact .old (.cup (mirror (zipTile s.z r.z) ++ mirror (zipTile s.y r.y)))
  · rw [a.1,a.2,b.1,b.2,revZip,revZip]
    exact .join (.old (.cup (mirror (zipTile s.x r.x)))) (.old (.cup (mirror (zipTile s.z r.z))))
theorem twirlOK : Supported mixture := by
  intro s r nz
  by_cases h : cap false s ∧ cap false r
  · exact diagonal h.1 h.2
  by_cases j : cap true s ∧ cap true r
  · exact diagonal j.1 j.2
  exfalso
  apply nz
  simp only [mixture,cup]; by_cases i : cap false s <;> by_cases k : cap true s <;> by_cases l : cap false r <;> by_cases m : cap true r <;> simp_all

def record (coh : Bool) := if coh then target else mixture
def fixedRecord (t : Bool) := ∀ s r, record t (turn s) (turn r) = record t s r
theorem invariant (t : Bool) : fixedRecord t := by
  intro s r
  cases t
  · exact turnMix _ _
  · change plus (turn s) * plus (turn r) = plus s * plus r
    rw [turnPlus,turnPlus]
theorem minimum : ¬ Recover fixedRecord ∧ Recover (fun t => record t n d) ∧
    ¬ Supported target ∧ (∀ s, plus s = cup false s + cup false (turn s)) := by
  refine ⟨?_,?_,noPrep,fun s => by rw [turnCup]; rfl⟩
  · intro h
    exact Bool.false_ne_true ((Obelisk.recovery_iff_constant_on_fibres _ id).mp h false true
      (propext ⟨fun _ => invariant _,fun _ => invariant _⟩))
  · refine ⟨fun a => decide (a.val = 1),?_⟩
    intro t; cases t <;> decide +kernel

-- Orbital operators on the actual nonorthogonal N,D pair.
def kernel (a b c d' : Int) (s r : Four) :=
  a * cup false s * cup false r + b * cup false s * cup true r +
  c * cup true s * cup false r + d' * cup true s * cup true r
theorem exactOrbit (a b c d' : Int) :
    Supported (kernel a b c d') ↔ b = 0 ∧ c = 0 := by
  constructor
  · intro h
    obtain ⟨r,s⟩ := offDiagonal h
    obtain ⟨i,j,k,l⟩ := entries
    simp [kernel,i,j,k,l] at r s
    exact ⟨r,s⟩
  · rintro ⟨rfl,rfl⟩ s r nz
    apply twirlOK
    intro z
    apply nz
    simp only [kernel,cup]
    simp only [mixture,cup] at z
    by_cases i : cap false s <;> by_cases k : cap true s <;>
      by_cases l : cap false r <;> by_cases m : cap true r <;> simp_all
theorem fixedOrbit (a d' : Int) :
    (∀ s r, kernel a 0 0 d' (turn s) (turn r) = kernel a 0 0 d' s r) ↔ a = d' := by
  constructor
  · intro h
    have v := h n n
    simp [kernel,turnCup,entries.1,entries.2.1] at v
    exact v.symm
  · rintro rfl s r
    simp [kernel,turnCup,Int.add_comm]

-- Independent check of the finite matching used in the fidelity bound.
-- Code = X mask + 4 * exchange mask (each mask is two bits).
def dot2 (a b : Nat) :=
  ((a % 2) * (b % 2) + (a / 2 % 2) * (b / 2 % 2)) % 2
def forbidden (i j : Fin 16) :=
  dot2 (i.val % 4) (j.val / 4) = 1 ∨ dot2 (i.val / 4) (j.val % 4) = 1
instance (i j : Fin 16) : Decidable (forbidden i j) := by unfold forbidden; infer_instance
def match16 (i : Fin 16) : Fin 16 :=
  [0,13,12,9,15,11,5,8,14,10,7,3,6,4,2,1].getD i.val 0
theorem certificate :
    (∀ i j, match16 i = match16 j → i = j) ∧
    (∀ i, i ≠ 0 → match16 i ≠ 0 ∧ forbidden i (match16 i)) ∧
    (∀ i, ¬ forbidden i 0 ∧ ¬ forbidden 0 i) ∧
    13 * (16640 - 15 * 512) = 7 * 16640 := by decide +kernel
end Cyclic

namespace Flow
open Moving Cups
set_option maxHeartbeats 18000000
set_option maxRecDepth 12000

-- 64 times a site-resolved local vacuum projection on WX. YZ are spectators.
def localSum (p : Bool) (s : Four) : Int :=
  if s.w = rev s.x then sumT fun u =>
    if Y u.a = Y s.w.a then Cyclic.cup p ⟨u,rev u,s.y,s.z⟩ else 0
  else 0
theorem sites : ∀ j : Bool, sumT (fun u => if Y u.a=j then (1:Int) else 0) = 64 := by
  decide +kernel
theorem nested (s : Four) (hs : fits s) :
    localSum false s = Cyclic.cup true s := by
  unfold localSum
  split
  next h =>
    have e : (fun u : Tile => if Y u.a = Y s.w.a then
        Cyclic.cup false ⟨u,rev u,s.y,s.z⟩ else 0) =
        (fun u => if u = rev s.z then Cyclic.cup true s else 0) := by
      funext u
      by_cases k : u = rev s.z
      · subst u
        have y : Y (rev s.z).a = Y s.w.a := hs.2.2.2
        simp [Cyclic.cup,cap,revEq,y,h,show rev s.z = s.y ↔ s.y = rev s.z from eq_comm]
      · simp [Cyclic.cup,cap,k]
    rw [e,sumPoint]
  next h => simp [Cyclic.cup,cap,h]
theorem disjoint (s : Four) : localSum true s = 64 * Cyclic.cup true s := by
  unfold localSum
  split
  next h =>
    by_cases k : s.y = rev s.z
    · simp [Cyclic.cup,cap,k,h,sites,show ∀ u, rev (rev u) = u from fun _ => rfl]
    · simp [Cyclic.cup,cap,k,sumT,sumQ,List.finRange]
  next h => simp [Cyclic.cup,cap,h]

abbrev V := Int × Int
def P (v : V) : V := (0,v.1 + 64*v.2)
def Qc (v : V) : V := (64*v.1,-v.1)
def evalV (v : V) (s : Four) := v.1*Cyclic.cup false s + v.2*Cyclic.cup true s
theorem physical (v : V) (s : Four) (h : fits s) :
    v.1 * localSum false s + v.2 * localSum true s = evalV (P v) s ∧
    evalV (P v) s + evalV (Qc v) s = 64 * evalV v s := by
  rw [nested s h,disjoint]
  simp only [evalV,P,Qc,Int.add_mul,Int.mul_add,Int.neg_mul,Int.zero_mul,
    ← Int.mul_assoc,Int.mul_comm v.2 64]
  omega
theorem sharp (v : V) :
    P (P v) = (0,64*(P v).2) ∧ P (Qc v) = (0,0) ∧ Qc (P v) = (0,0) ∧
    Qc (Qc v) = (64*(Qc v).1,64*(Qc v).2) := by
  simp [P,Qc,Int.mul_neg]; omega

def arm (on b : Bool) : V :=
  if on then (if b then Qc (1,0) else P (1,0)) else if b then (64,0) else (0,0)
def pinched (s r : Four) :=
  evalV (arm true false) s * evalV (arm true false) r +
  evalV (arm true true) s * evalV (arm true true) r
theorem leak : pinched Cyclic.n Cyclic.d = -64 ∧ ¬ Cyclic.Supported pinched := by
  have e : pinched Cyclic.n Cyclic.d = -64 := by decide +kernel
  refine ⟨e,fun h => ?_⟩
  have l := (Cyclic.offDiagonal h).1
  omega

def contraction (t : Bool) (v w : V) :=
  v.1*w.1*block t false false + v.1*w.2*block t false true +
  v.2*w.1*block t true false + v.2*w.2*block t true true
theorem diag (t : Bool) (v w : V) :
    contraction t v w = v.1*w.1*(64 * sign t) + v.2*w.2*64 := by
  simp [contraction,components,show sign false = 1 from rfl]
def sq (l r t a b : Bool) := contraction t (arm l a) (arm r b) ^ 2
def forget (l r t : Bool) := sq l r t false false + sq l r t false true +
  sq l r t true false + sq l r t true true
theorem gap (l r : Bool) :
    forget l r false - forget l r true = if l && r then 67108864 else 0 := by
  simp only [forget,sq,diag]
  cases l <;> cases r <;> decide +kernel
theorem exact (l r : Bool) : Recover (forget l r) ↔ l = true ∧ r = true := by
  have e := gap l r
  constructor
  · intro h
    have k := (Obelisk.recovery_iff_constant_on_fibres _ id).mp h false true
    apply Classical.byContradiction
    intro g
    simp [g] at e
    exact Bool.false_ne_true (k (by omega))
  · rintro ⟨rfl,rfl⟩
    refine ⟨fun a => decide (a.val = forget true true true),?_⟩
    have k : forget true true false ≠ forget true true true := by simp at e; omega
    intro t; cases t <;> simp [k]

-- Sharp measurements alternate freely with the cyclic turn. Each outcome
-- has a single projective direction regardless of the preceding vector.
inductive Branch : V → Prop where
  | start : Branch (1,0)
  | rotate {v} : Branch v → Branch (v.2,v.1)
  | yes {v} : Branch v → Branch (P v)
  | no {v} : Branch v → Branch (Qc v)
  | scale {v} (k : Int) : Branch v → Branch (k*v.1,k*v.2)
def rays (v : V) := v.1=0 ∨ v.2=0 ∨ v.1= -64*v.2 ∨ v.2= -64*v.1
theorem four {v : V} (h : Branch v) : rays v := by
  induction h with
  | start => exact Or.inr (Or.inl rfl)
  | rotate _ ih => simp only [rays] at *; omega
  | yes => exact Or.inl rfl
  | no => simp only [rays,Qc]; omega
  | @scale v k _ ih =>
    rcases ih with e|e|e|e
    · exact Or.inl (by simp [e])
    · exact Or.inr (Or.inl (by simp [e]))
    · exact Or.inr (Or.inr (Or.inl (by
        simp only [e,← Int.mul_assoc,Int.mul_comm k (-64)])))
    · exact Or.inr (Or.inr (Or.inr (by
        simp only [e,← Int.mul_assoc,Int.mul_comm k (-64)])))
theorem noPlus {v : V} (h : Branch v) (e : v.1=v.2) : v=(0,0) := by
  have r := four h
  unfold rays at r
  exact Prod.ext (by simp only; omega) (by simp only; omega)

-- Clear the denominator of P + (a/b) Qc. All points on the plus ray.
def weak (a b : Int) : V :=
  (b*(P (1,0)).1 + a*(Qc (1,0)).1,b*(P (1,0)).2 + a*(Qc (1,0)).2)
theorem tuned (a b : Int) : (weak a b).1 = (weak a b).2 ↔ b=65*a := by
  simp only [weak,P,Qc,Int.mul_zero,Int.mul_one,Int.zero_add,Int.add_zero,Int.mul_neg]
  omega
theorem prepare (s : Four) :
    evalV (weak 1 65) s = 64*Cyclic.plus s := by
  change 64*Cyclic.cup false s + 64*Cyclic.cup true s = _
  exact (Int.mul_add _ _ _).symm
theorem success : 16640*2080 = 8192*65^2 := by decide +kernel

-- Equal denominators, arbitrary classical correlations in the on/off choices.
def diff (l r t : Bool) := forget l r false - forget l r t
def pooledDiff (a b c d : Int) (t : Bool) :=
  a * diff false false t + b * diff false true t +
  c * diff true false t + d * diff true true t
theorem calibrated (a b c d : Int) (t : Bool) :
    pooledDiff a b c d t = if t then d * 67108864 else 0 := by
  cases t <;> simp [pooledDiff,diff,gap]
theorem uniform (a b c d : Int) (hd : d ≠ 0) (t : Bool) :
    decide (pooledDiff a b c d t ≠ 0) = t := by
  rw [calibrated]
  cases t
  · simp
  · have h : d * 67108864 ≠ 0 := by omega
    simp [h]
theorem blind (a b c : Int) : ¬ Recover (pooledDiff a b c 0) := by
  intro h
  exact Bool.false_ne_true ((Obelisk.recovery_iff_constant_on_fibres _ id).mp h false true
    (by simp [calibrated]))
theorem normalization :
    (67108864 : Nat)*268435456 = 16*8192^2*64^4 ∧
    (8 : Nat)*33554432 = 268435456 := by decide +kernel

-- Each helper uses four elementary wires. The first two are R,R*.
-- Given the starting site, there are eight choices for each successive wire.
def countW (s r : Bool) :=
  sumQ fun a => (if src ⟨a,false,r⟩ = s then (1 : Int) else 0) +
    (if src ⟨a,true,r⟩ = s then (1 : Int) else 0)
theorem degree : ∀ s r, countW s r = 8 := by decide +kernel
-- Of 64 choices (i,j) in a nested helper, the 8 with j=i* project.
-- Their images on the first pair are disjoint for distinct spectator pairs.
theorem smallWeight : (8 : Nat)*8=64 ∧ (8:Nat)*8*64=64*8^2 := by decide +kernel

-- p,a,b mean vacuum. Keep the OR and reject the AND.
def keep (p a b : Bool) := (p || a) && !(a && b)
def weight (x y z w : Bool) : Int :=
  (if x then 3969 else 0) + (if y then 63 else 0) +
  (if z then 63 else 0) + (if w then 1 else 0)
def total (k : Bool → Bool → Bool → Bool) (p : Bool) :=
  weight (k p false false) (k p false true) (k p true false) (k p true true)
def outV (k : Bool → Bool → Bool → Bool) := weak (total k false) (total k true)
theorem counts : total keep true = 4095 ∧ total keep false = 63 := by decide +kernel
theorem synth (s : Four) :
    evalV (outV keep) s = 4032 * Cyclic.plus s := by
  change 4032*Cyclic.cup false s + 4032*Cyclic.cup true s = _
  exact (Int.mul_add _ _ _).symm
theorem classification : ∀ x y z w i j k l : Bool,
    (weight x y z w = 65 * weight i j k l ∧ weight i j k l ≠ 0) ↔
    (x=true ∧ y=true ∧ z=true ∧ w=false ∧ i=false ∧ j≠k ∧ l=false) := by
  intro x y z w
  cases x <;> cases y <;> cases z <;> cases w <;> decide +kernel
theorem unique (f : Bool → Bool → Bool → Bool) :
    ((outV f).1 = (outV f).2 ∧ total f false ≠ 0) ↔
    (f true false false=true ∧ f true false true=true ∧ f true true false=true ∧
     f true true true=false ∧ f false false false=false ∧
     f false false true≠f false true false ∧ f false true true=false) := by
  rw [outV,tuned]
  exact classification _ _ _ _ _ _ _ _
theorem needsBoth (f : Bool → Bool → Bool → Bool)
    (h : (outV f).1 = (outV f).2 ∧ total f false ≠ 0) :
    f true false true ≠ f true true true ∧ f true true false ≠ f true true true ∧
    f false false false ≠ f true false false := by
  obtain ⟨a,b,c,d,e,_⟩ := (unique f).mp h
  simp [a,b,c,d,e]

-- Every product of commuting unary or binary tests is a conjunction.
-- A single factor omits a variable, so cannot suffice.
def omits (f : Bool → Bool → Bool → Bool) :=
  (∀ a b, f false a b = f true a b) ∨ (∀ p b, f p false b = f p true b) ∨
  (∀ p a, f p a false = f p a true)
theorem binaryMin :
    (∀ f, omits f → ¬ ((outV f).1 = (outV f).2 ∧ total f false ≠ 0)) ∧
    (∃ f g, omits f ∧ omits g ∧ (∀ p a b, keep p a b = (f p a b && g p a b))) ∧
    ((outV keep).1 = (outV keep).2 ∧ total keep false ≠ 0) := by
  refine ⟨?_,⟨fun p a _ => p || a,fun _ a b => !(a && b),
    Or.inr (Or.inr (fun _ _ => rfl)),Or.inl (fun _ _ => rfl),fun _ _ _ => rfl⟩,?_⟩
  · intro f u h
    obtain ⟨a,b,c⟩ := needsBoth f h
    rcases u with e|e|e
    · exact c (e false false)
    · exact a (e true true)
    · exact b (e true true)
  · decide +kernel
-- If the two helper labels leak, their three surviving histories
-- yield P, P, and identity. The exclusive matrix entry vanishes.
def tagged (a b : Bool) := weak (if keep false a b then 1 else 0)
  (if keep true a b then 1 else 0)
theorem privateLog : ∀ a b, evalV (tagged a b) Cyclic.n * evalV (tagged a b) Cyclic.d = 0 := by
  decide +kernel

-- Real parts of the three overlaps with the unique Q branch, in common units.
theorem rigidity (a b c u : Int) (ha : a ≤ u) (hb : b ≤ u) (hc : c ≤ u) :
    63*a + b + c = 65*u ↔ a=u ∧ b=u ∧ c=u := by omega
theorem synthProb :
    (63:Nat)^2 * 16640 * 536870912 = 4096^2 * 8192 * 257985 := by decide +kernel

-- The second register sits at the initial site. Its middle projection
-- is the WX projection in rotated coordinates.
def preturn (s : Four) : Four := ⟨go 1 s.w,go 2 s.y,go 2 (go 1 s.x),s.z⟩
theorem base (s : Four) (h : accepts s) :
    fits (preturn s) ∧ Y (preturn s).w.a = Y s.w.a ∧
    Cyclic.turn (preturn s) = out s := by
  have f := siteReturn s h
  exact ⟨⟨f.2.2.2,f.1,f.2.1,f.2.2.1⟩,by
    simp [preturn,go,yadd,show Y 1=false from rfl],rfl⟩
theorem foldCap (s : Four) (h : accepts s) :
    Cyclic.cup true (preturn s) = Cyclic.cup false (out s) ∧
    localSum false (Cyclic.turn (preturn s)) = Cyclic.cup true (out s) ∧
    Cyclic.cup false (preturn s) = Cyclic.cup true (out s) :=
  ⟨(Cyclic.turnCup false (preturn s)).symm,nested (out s) (siteReturn s h),
    (Cyclic.turnCup true (preturn s)).symm⟩
def joint (t : Bool) :=
  (block t true true)^2 + (4096 * block t false false - block t true true)^2
theorem jointGap : joint true - joint false = 67108864 := by
  simp only [joint,components]
  decide +kernel
def old (t : Bool) (b : {b : Bool // Shared [] [] b}) := sign (t && b.val)
theorem oneJoint : ¬ Recover old ∧ Recover joint := by
  constructor
  · intro h
    apply Bool.false_ne_true
    apply (Obelisk.recovery_iff_constant_on_fibres _ id).mp h false true
    funext b
    simp [old,sharedZero b.property]
  · refine ⟨fun a => decide (a.val = joint true),?_⟩
    have h := jointGap
    have k : joint false ≠ joint true := by omega
    intro t; cases t <;> simp [k]
end Flow
-- Axiom audit
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Cups.multiplier
#print axioms Cups.regular_action
#print axioms Cups.reverse_wire
#print axioms Cups.natural_wire
#print axioms Cups.boundary
#print axioms Cups.loop
#print axioms Cups.cat
#print axioms Cups.rev
#print axioms Cups.slide
#print axioms Cups.preserves
#print axioms Cups.comp
#print axioms Cups.neutral
#print axioms Cups.conserved
#print axioms Cups.factor
#print axioms Cups.shifted
#print axioms Cups.cocycle
#print axioms Cups.halves
#print axioms Cups.fixed_sign
#print axioms Cups.moved
#print axioms Cups.undo
#print axioms Cups.unique_sign
#print axioms Cups.refl
#print axioms Cups.back
#print axioms Cups.chain
#print axioms Cups.orbits
#print axioms Cups.rooted
#print axioms Cups.switch
#print axioms Cups.no_change
#print axioms Cups.ends
#print axioms Cups.all_paths
#print axioms Cups.obstruction
#print axioms Cups.no_vacuum_witness
#print axioms Cups.outer_cup
#print axioms Cups.closes
#print axioms Cups.size_group
#print axioms Cups.count
#print axioms Cups.answer
#print axioms Cups.forced_indices
#print axioms Cups.typed_half
#print axioms Cups.split_input
#print axioms Cups.inner_cap
#print axioms Cups.live_split
#print axioms Tower.merge_val
#print axioms Tower.merge_debt
#print axioms Tower.tag_flat
#print axioms Tower.eps_flat
#print axioms Tower.tag_cost
#print axioms Tower.eps_cost
#print axioms Tower.no_twist
#print axioms Tower.offset_phase
#print axioms Tower.eta_flat
#print axioms Tower.eta_cost
#print axioms Tower.tensor_cost
#print axioms Tower.tensor_flat
#print axioms Tower.mate_cost
#print axioms Tower.mate_flat
#print axioms Tower.triangle_free
#print axioms Tower.triangle_restrict
#print axioms Tower.plain_values
#print axioms Tower.flattening
#print axioms Tower.endpoints
#print axioms Tower.every_return
#print axioms Tower.retag_missing
#print axioms Tower.lift_flat
#print axioms Tower.local_counit
#print axioms Tower.local_output
#print axioms Tower.on_half
#print axioms Tower.relative_pair
#print axioms Tower.distinct
#print axioms Tower.reduction
#print axioms Tower.trace_table
#print axioms Tower.eps_ready
#print axioms Tower.multiplication
#print axioms Tower.twist_law
#print axioms Tower.equivariant_extension
#print axioms Tower.restrict_extend
#print axioms Tower.extend_restrict
#print axioms Tower.balance
#print axioms Tower.fixed_missing
#print axioms Tower.fixed_present
#print axioms Mono.tensor_phase
#print axioms Mono.delta_equivariant
#print axioms Mono.forced
#print axioms Mono.unit_forced
#print axioms Mono.frobenius
#print axioms Mono.unequal_zero
#print axioms Mono.distribute
#print axioms Mono.diagonal
#print axioms Mono.signs
#print axioms Mono.paired
#print axioms Mono.leftInverse
#print axioms Mono.rightInverse
#print axioms Mono.inverse_phase
#print axioms Mono.fork_indices
#print axioms Mono.eliminate
#print axioms Mono.projection_inverse
#print axioms Mono.fusion
#print axioms Mono.central
#print axioms Mono.coherent_change
#print axioms Mono.cancellation
#print axioms Mono.helper_identity
#print axioms Mono.changing_is_not_exchange
#print axioms Mono.bare_forbidden
#print axioms Mono.strip
#print axioms Mono.same_support
#print axioms Mono.missing
#print axioms Mono.endpoints
#print axioms Mono.collision
#print axioms Mono.impossible
#print axioms Mono.no_detector
#print axioms Separate.factor_helper
#print axioms Separate.factor_detector
#print axioms Separate.plain_iff
#print axioms Separate.plain_support
#print axioms Separate.uniform_return
#print axioms Separate.off
#print axioms Separate.select_row
#print axioms Separate.fixed_factor
#print axioms Separate.fixed_unit
#print axioms Separate.fixed_support
#print axioms Separate.all_helpers
#print axioms Separate.orbit_support
#print axioms Separate.old_fails
#print axioms Separate.erase
#print axioms Separate.strip
#print axioms Separate.collision
#print axioms Separate.impossible
#print axioms Separate.determined
#print axioms Separate.map_four
#print axioms Separate.natural
#print axioms Separate.symmetries
#print axioms Separate.involutions
#print axioms Separate.both_units
#print axioms Separate.genuine
#print axioms Separate.moves_helper
#print axioms Separate.count_tags
#print axioms Separate.trace_reduction
#print axioms Separate.gap
#print axioms Separate.sharp
#print axioms Separate.readings
#print axioms Separate.minimum
#print axioms Separate.universal
#print axioms Separate.actual_trace
#print axioms Separate.traced_iff
#print axioms Separate.prepared_no
#print axioms Separate.inv_four
#print axioms Separate.chart_change
#print axioms Separate.chart_hyp
#print axioms Separate.one_rigid
#print axioms Separate.rank_minimum
#print axioms Separate.attained
#print axioms TC.grading
#print axioms TC.factors
#print axioms TC.form
#print axioms TC.coherent
#print axioms TC.classify
#print axioms TC.distinct
#print axioms TC.bi
#print axioms TC.exactly
#print axioms TC.old_fails
#print axioms TC.laws
#print axioms TC.central
#print axioms TC.natural
#print axioms TC.on_wires
#print axioms TC.only_pair
#print axioms TC.collapse
#print axioms TC.branches
#print axioms TC.inverse_walsh
#print axioms TC.sectors
#print axioms TC.formula
#print axioms TC.exact_test
#print axioms TC.decode
#print axioms TC.observed
#print axioms TC.pure_trivial
#print axioms TC.minimum
#print axioms TC.lift_change
#print axioms TC.signal_lift
#print axioms TC.fixed_lift
#print axioms TC.robust
#print axioms TC.gauge
#print axioms TC.old_blind
#print axioms TC.rank_two
#print axioms TC.contraction
#print axioms TC.physical
#print axioms TC.closed_maps
#print axioms TC.census
#print axioms TC.all_trivial
#print axioms TC.class_collision
#print axioms TC.hide
#print axioms TC.unsigned_lower
#print axioms TC.unsigned_upper
#print axioms IC.fixed_rule
#print axioms IC.four
#print axioms IC.paired
#print axioms IC.even_support
#print axioms IC.support_iff
#print axioms IC.constant_ok
#print axioms IC.x_ok
#print axioms IC.y_ok
#print axioms IC.translate
#print axioms IC.par_xor
#print axioms IC.par_mask
#print axioms IC.par_const
#print axioms IC.spin_cost
#print axioms IC.spin_effect
#print axioms IC.blocks_cost
#print axioms IC.blocks_effect
#print axioms IC.admitted
#print axioms IC.conserved
#print axioms IC.mark_ok
#print axioms IC.mark_rule
#print axioms IC.stable
#print axioms IC.delta
#print axioms IC.telescope
#print axioms IC.all_depth
#print axioms IC.collision
#print axioms IC.impossible
#print axioms IC.helper
#print axioms IC.plain_branch
#print axioms IC.helper_values
#print axioms IC.single
#print axioms IC.exact_boundary
#print axioms IC.minimum
#print axioms IC.automorphisms
#print axioms IC.fixed_iff_perms
#print axioms IC.common_neutral
#print axioms IC.common_central
#print axioms IC.descends
#print axioms IC.simultaneous
#print axioms IC.walsh_cancel
#print axioms IC.common_admitted
#print axioms IC.common_gate
#print axioms IC.nonempty
#print axioms IC.post
#print axioms IC.hidden_lower
#print axioms IC.hidden_upper
#print axioms SR.binary
#print axioms SR.shear_weight
#print axioms SR.backwards
#print axioms SR.transport
#print axioms SR.locality
#print axioms SR.jump
#print axioms SR.identity
#print axioms SR.holonomy
#print axioms SR.common_sector
#print axioms SR.one
#print axioms SR.necessary
#print axioms SR.pair_sum
#print axioms SR.global
#print axioms SR.all_depth
#print axioms SR.impossible
#print axioms SR.continuation
#print axioms SR.rotate_pair
#print axioms SR.opposite
#print axioms SR.live
#print axioms SR.relative_law
#print axioms SR.relative_control
#print axioms SR.internal
#print axioms SR.cup_sector
#print axioms SR.compose
#print axioms SR.neutral
#print axioms SR.memory_loop
#print axioms SR.swap_covariant
#print axioms SR.values
#print axioms SR.amplitudes
#print axioms SR.independent
#print axioms SR.two_repair
#print axioms SR.no_code
#print axioms SR.comparison
#print axioms SR.comparison_invariant
#print axioms SR.helper_formula
#print axioms SR.hidden
#print axioms SR.lower
#print axioms SR.full_trace
#print axioms SR.expansion
#print axioms SR.attained
#print axioms SR.minimum
#print axioms BE.fold
#print axioms BE.rule
#print axioms BE.no_bridge
#print axioms BE.prep_block
#print axioms BE.same_sector
#print axioms BE.entry_eq
#print axioms BE.expansion
#print axioms BE.born_blind
#print axioms BE.impossible
#print axioms BE.adaptive
#print axioms BE.nonempty
#print axioms BE.coords
#print axioms BE.vacuum
#print axioms BE.unique
#print axioms BE.action
#print axioms BE.unitary
#print axioms BE.trace
#print axioms BE.contributions
#print axioms BE.orbit
#print axioms BE.choi
#print axioms BE.repair
#print axioms BE.bare
#print axioms BE.phase_twin
#print axioms BE.false_lead
#print axioms BE.exchange_fixed
#print axioms BE.neutral_orbits
#print axioms BE.diagonal_exchange
#print axioms CT.central_relative
#print axioms CT.diagonal
#print axioms CT.surj
#print axioms CT.lifts
#print axioms CT.turn_add
#print axioms CT.grades
#print axioms CT.comp
#print axioms CT.all_depth
#print axioms CT.mixed
#print axioms CT.twin_size
#print axioms CT.twins
#print axioms CT.character
#print axioms CT.same_degree
#print axioms CT.identical
#print axioms Noise.split_sector
#print axioms Noise.local_grade
#print axioms Noise.trace_pair
#print axioms Noise.trace_rr
#print axioms Noise.kraus_shift
#print axioms Noise.kraus_pair
#print axioms Noise.independent_effect
#print axioms Noise.same_phase
#print axioms Noise.pointwise
#print axioms Noise.impossible
#print axioms Noise.every_record
#print axioms Noise.inhabited
#print axioms Noise.density_sign
#print axioms Noise.pairs
#print axioms Noise.partner
#print axioms Noise.exchange_qubit
#print axioms Noise.unknown_pair
#print axioms Ref.compensation
#print axioms Ref.linked
#print axioms Ref.all_depth
#print axioms Ref.no_decoder
#print axioms Ref.cup
#print axioms Ref.real_cup
#print axioms Ref.counts
#print axioms Ref.parts
#print axioms Ref.mixed_cancel
#print axioms Ref.joint_flip
#print axioms Ref.differential
#print axioms Ref.repair
#print axioms Ref.chart
#print axioms Ref.static_collision
#print axioms Ref.fixed
#print axioms Ref.combined
#print axioms Ref.menu
#print axioms Address.null_cost
#print axioms Address.tiny
#print axioms Address.clean_parts
#print axioms Address.short
#print axioms Address.blind
#print axioms Address.obstruction
#print axioms Address.scheduling
#print axioms Address.action
#print axioms Address.site
#print axioms Address.loopPair
#print axioms Address.fourWires
#print axioms Address.realized
#print axioms Address.moving
#print axioms Address.row
#print axioms Address.raw_sum
#print axioms Address.cup_size
#print axioms Address.click_eq
#print axioms Address.minimum
#print axioms Address.uniform
#print axioms Address.diag
#print axioms Address.sym
#print axioms Address.sum_eight
#print axioms Address.leakage
#print axioms Address.bounds
#print axioms Address.has_cross
#print axioms Address.dominance
#print axioms Address.universal
#print axioms Address.criterion
#print axioms Address.fullLeak
#print axioms Address.noLeak
#print axioms Address.onePair
#print axioms Sampled.add
#print axioms Sampled.xy_ok
#print axioms Sampled.delta
#print axioms Sampled.deltaXY
#print axioms Sampled.conserved
#print axioms Sampled.freeGlobal
#print axioms Sampled.telescope
#print axioms Sampled.pairGrade
#print axioms Sampled.actual
#print axioms Sampled.one
#print axioms Sampled.master
#print axioms Sampled.seen
#print axioms Sampled.cancel
#print axioms Sampled.switch
#print axioms Sampled.whole
#print axioms Sampled.collision
#print axioms Sampled.equal
#print axioms Sampled.impossible
#print axioms Sampled.adaptive
#print axioms Sampled.invariant
#print axioms Sampled.adaptiveBlind
#print axioms Sampled.axes
#print axioms Sampled.sameAxis
#print axioms Sampled.single
#print axioms Sampled.nonempty
#print axioms Sampled.knownLift
#print axioms Sampled.gap
#print axioms Sampled.contrast
#print axioms Sampled.exactTest
#print axioms Sampled.sampledScore
#print axioms Sampled.alignRule
#print axioms Sampled.alignZero
#print axioms Sampled.alignedBlind
#print axioms Sampled.oriented
#print axioms Sampled.seam
#print axioms Sampled.minimum
#print axioms Sampled.collapse
#print axioms Sampled.stableZero
#print axioms Sampled.stableBlind
#print axioms Sampled.split
#print axioms Moving.rawBlock
#print axioms Moving.yadd
#print axioms Moving.translated
#print axioms Moving.reverseA
#print axioms Moving.free
#print axioms Moving.undo
#print axioms Moving.cancelGo
#print axioms Moving.selfRev
#print axioms Moving.revEq
#print axioms Moving.compose
#print axioms Moving.unitGo
#print axioms Moving.closedForm
#print axioms Moving.rowPhase
#print axioms Moving.admissible
#print axioms Moving.sumPoint
#print axioms Moving.slice
#print axioms Moving.components
#print axioms Moving.amplitude
#print axioms Moving.pooled
#print axioms Moving.singular
#print axioms Moving.below
#print axioms Moving.minimum
#print axioms Moving.strandRule
#print axioms Moving.strandDual
#print axioms Moving.ends
#print axioms Moving.sheet
#print axioms Moving.joinH
#print axioms Moving.cups
#print axioms Moving.parityJoin
#print axioms Moving.permH
#print axioms Moving.invariantH
#print axioms Moving.sharedZero
#print axioms Moving.terminalRule
#print axioms Moving.traced
#print axioms Moving.make
#print axioms Moving.pivot
#print axioms Moving.form
#print axioms Moving.flatGo
#print axioms Moving.realized
#print axioms Moving.breaks
#print axioms Moving.matched
#print axioms Moving.mismatch
#print axioms Moving.seams
#print axioms Moving.siteReturn
#print axioms Moving.units
#print axioms Moving.dominance
#print axioms Moving.allOther
#print axioms Moving.forgotten
#print axioms Cyclic.append
#print axioms Cyclic.shuffle
#print axioms Cyclic.reversed
#print axioms Cyclic.boundary
#print axioms Cyclic.step
#print axioms Cyclic.along
#print axioms Cyclic.shared
#print axioms Cyclic.constantX
#print axioms Cyclic.conserved
#print axioms Cyclic.raw
#print axioms Cyclic.trace
#print axioms Cyclic.zero
#print axioms Cyclic.physical
#print axioms Cyclic.obstruction
#print axioms Cyclic.classical
#print axioms Cyclic.other
#print axioms Cyclic.offDiagonal
#print axioms Cyclic.order
#print axioms Cyclic.cyclicSites
#print axioms Cyclic.flipRev
#print axioms Cyclic.rotateCups
#print axioms Cyclic.turnCup
#print axioms Cyclic.turnPlus
#print axioms Cyclic.turnMix
#print axioms Cyclic.projection
#print axioms Cyclic.entries
#print axioms Cyclic.separation
#print axioms Cyclic.noPrep
#print axioms Cyclic.noScale
#print axioms Cyclic.noCross
#print axioms Cyclic.revZip
#print axioms Cyclic.decomposition
#print axioms Cyclic.diagonal
#print axioms Cyclic.twirlOK
#print axioms Cyclic.invariant
#print axioms Cyclic.minimum
#print axioms Cyclic.exactOrbit
#print axioms Cyclic.fixedOrbit
#print axioms Cyclic.certificate
#print axioms Flow.sites
#print axioms Flow.nested
#print axioms Flow.disjoint
#print axioms Flow.physical
#print axioms Flow.sharp
#print axioms Flow.leak
#print axioms Flow.diag
#print axioms Flow.gap
#print axioms Flow.exact
#print axioms Flow.four
#print axioms Flow.noPlus
#print axioms Flow.tuned
#print axioms Flow.prepare
#print axioms Flow.success
#print axioms Flow.calibrated
#print axioms Flow.uniform
#print axioms Flow.blind
#print axioms Flow.normalization
#print axioms Flow.degree
#print axioms Flow.smallWeight
#print axioms Flow.counts
#print axioms Flow.synth
#print axioms Flow.classification
#print axioms Flow.unique
#print axioms Flow.needsBoth
#print axioms Flow.binaryMin
#print axioms Flow.privateLog
#print axioms Flow.rigidity
#print axioms Flow.synthProb
#print axioms Flow.base
#print axioms Flow.foldCap
#print axioms Flow.jointGap
#print axioms Flow.oneJoint
