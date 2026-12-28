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


-- An alternative repair. A single extra map acts diagonally on the
-- eight tags of U F 1. On the payload it executes the selected action.
-- It never exchanges tags and commutes with every scalar on each tag.
abbrev Policy := Q → Fin 4
def naturalControl : Policy := fun g =>
  if g = 1 then 1 else if g = 4 then 2 else if g = 5 then 3 else 0
theorem intrinsic : ∀ g, powI (naturalControl g) = if Y g then 0 else g := by
  decide +kernel
def control (f : Policy) (g : Q) (v : Forest) :=
  (g,eps (powI (f g)) v)
def controlSign (t : Bool) (f : Policy) (g : Q) (v : Forest) :=
  exponent t (powI (f g)) v
theorem phase_safe {α : Type} (z : Q → α) (f : Policy) (g : Q) (v : Forest) :
    z (control f g v).1 = z g ∧ Y (powI (f g)) = false :=
  ⟨rfl,(by decide +kernel : ∀ a, Y (powI a) = false) _⟩
theorem reversible (t : Bool) (f : Policy) (g : Q) (v : Forest) (h : Ready v) :
    back (powI (f g)) (control f g v).2 = v ∧
    (controlSign t f g v ^^ controlSign t f g
      (back (powI (f g)) (control f g v).2)) = false := by
  have e : back (powI (f g)) (control f g v).2 = v := leftInverse _ _ h
  rw [e,Bool.xor_self]; exact ⟨rfl,rfl⟩
theorem breaks_balance (b : Bool) :
    ¬ HistoryM (payload ++ mate payload)
        ((control naturalControl 1 payload).2 ++ mate payload) b := by
  exact fun e => fixed_missing b (strip e)

-- A helper from the nullary map and its transpose. The extra control
-- affects the first half of the old four-wire return, with all tags summed.
def branch (t : Bool) (f : Policy) (g h a : Q) : Int :=
  let l := powI (f g)
  let b := mul l (mul h a)
  let c := mul h a
  let u := liftPath (move h (half a b))
  if mul l (mul h b) = mul h c then
     sign (localBits t h (half a b) ^^ localBits t h (star (half a c)) ^^
       controlSign t f g u)
  else 0
theorem branch_formula (t : Bool) (f : Policy) (g h a : Q) :
    branch t f g h a = cutEntry t a (mul (powI (f g)) h) h :=
  reduction t (f g) h a
def rawScore (f : Policy) (t : Bool) :=
  sumQ fun g => sumQ fun a => sumQ fun h => branch t f g h a
def odd (i : Fin 4) : Int := if i.val % 2 = 0 then 0 else 1
def hits (f : Policy) := sumQ fun g => odd (f g)
def reading (f : Policy) (t : Bool) := rawScore f t / 64
theorem affine (f : Policy) (t : Bool) :
    rawScore f t = 512 - (if t then 96 else 32) * hits f := by
  have e (l : List Q) :
      (l.map fun g => response t (f g)).sum =
      64 * (l.length : Int) - (if t then 96 else 32) * (l.map fun g => odd (f g)).sum := by
    induction l with
    | nil => simp
    | cons g l ih =>
      simp only [List.map_cons,List.sum_cons,List.length_cons,Int.natCast_add,
        Int.natCast_one,ih]
      rw [trace_table t (f g)]
      cases t <;> by_cases h : (f g).val % 2 = 0 <;> simp [odd,h] <;> omega
  exact e (List.finRange 8)
theorem gap (f : Policy) : rawScore f false - rawScore f true = 64 * hits f := by
  rw [affine,affine]; simp; omega
theorem sharp (f : Policy) :
    Recover (fun t => (observe t,rawScore f t)) ↔ hits f ≠ 0 := by
  change (∃ d : {y // ∃ t, (observe t,rawScore f t) = y} → Bool,
    ∀ t, d ⟨(observe t,rawScore f t),t,rfl⟩ = id t) ↔ _
  rw [Obelisk.recovery_iff_constant_on_fibres]
  have z := gap f
  constructor
  · intro a e
    have j := a false true (Prod.ext collision (by change rawScore f false = rawScore f true; omega))
    contradiction
  · intro h a b e
    have j : rawScore f a = rawScore f b := congrArg Prod.snd e
    cases a <;> cases b <;> first | rfl | omega

def idle : Policy := fun _ => 0
theorem values : ∀ t, rawScore idle t = 512 ∧ reading idle t = 8 ∧
    rawScore naturalControl t = (if t then 320 else 448) ∧
    reading naturalControl t = (if t then 5 else 7) := by
  simp only [reading,affine]
  decide +kernel
def answerBit (t : Bool) := decide (reading naturalControl t < 6)
theorem decode (t : Bool) : answerBit t = t := by
  rw [answerBit,(values t).2.2.2]; cases t <;> decide +kernel
theorem minimum : (¬ Recover observe) ∧ Recover (fun t => (observe t,answerBit t)) :=
  ⟨impossible,⟨fun z => z.val.2,decode⟩⟩
end Mono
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
#print axioms Mono.intrinsic
#print axioms Mono.phase_safe
#print axioms Mono.reversible
#print axioms Mono.breaks_balance
#print axioms Mono.branch_formula
#print axioms Mono.affine
#print axioms Mono.gap
#print axioms Mono.sharp
#print axioms Mono.values
#print axioms Mono.decode
#print axioms Mono.minimum
