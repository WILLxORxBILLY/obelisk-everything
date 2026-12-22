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
abbrev Term (u v : Path) := {q : Bool × Int // History u v q.1}
def entry {u v} (t : Bool) (ts : List (Term u v)) : Int :=
  (ts.map (fun q => sign (t && q.val.1) * q.val.2)).sum
theorem conjugate {u v} (hu : Closed u) (ts : List (Term u v)) :
    entry true ts = sign (gauge u ^^ gauge v) * entry false ts := by
  induction ts with
  | nil => simp [entry]
  | cons q ts ih =>
    unfold entry at *
    rw [List.map_cons,List.sum_cons,List.map_cons,List.sum_cons,ih,Int.mul_add]
    simp [all_paths q.property hu,sign]

structure Test where
  w : Path
  ok : Closed w
  terms : List (Term w w)
def read (t : Bool) (d : Test) := entry t d.terms
theorem collision : read false = read true := by
  funext d
  unfold read
  rw [conjugate d.ok,Bool.xor_self]
  simp [sign]
def Recover {Y : Type} (r : Bool → Y) :=
  ∃ f : {y // ∃ x, r x = y} → Bool, ∀ x, f ⟨r x,x,rfl⟩ = x
theorem impossible : ¬ Recover read := by
  intro h
  have z := (Obelisk.recovery_iff_constant_on_fibres _ id).mp h false true collision
  contradiction
theorem exact_repair {Y : Type} (extra : Bool → Y) :
    Recover (fun t => (read t,extra t)) ↔ extra false ≠ extra true := by
  change (∃ f : {y // ∃ t, (read t, extra t) = y} → Bool,
    ∀ t, f ⟨(read t,extra t),t,rfl⟩ = id t) ↔ _
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h e
    have k := h false true (Prod.ext collision e)
    contradiction
  · intro h a b e
    have k : extra a = extra b := congrArg Prod.snd e
    cases a <;> cases b <;> simp_all

-- Count all wires, including stationary wires, modulo two at each index.
def paint (z : Wire) : Wire := ⟨z.a,true,z.rev⟩
def allW (w : Path) := w.map paint
theorem paint_star (w : Path) : allW (star w) = star (allW w) := by
  unfold allW star
  simp only [List.map_reverse,List.map_map]
  rfl
theorem paint_cat (u v : Path) : allW (u++v) = allW u ++ allW v := List.map_append
theorem paint_bare {u v} (h : Bare u v) : Bare (allW u) (allW v) := by
  induction h with
  | wire => exact .wire _
  | cup w => rw [paint_cat,paint_star]; exact .cup _
  | cap w => rw [paint_cat,paint_star]; exact .cap _
  | rotate u v => rw [paint_cat,paint_cat]; exact .rotate _ _
  | reflect w => rw [paint_star]; exact .reflect _
  | tensor _ _ ih ik => rw [paint_cat,paint_cat]; exact .tensor ih ik
  | turn _ ih => rw [paint_star,paint_star]; exact .turn ih
  | adj _ ih => exact .adj ih
  | seq _ _ ih ik => exact .seq ih ik
def Paired (w : Path) := ∀ f, par f (allW w) = false
theorem paired_move (g : Q) (w : Path) (h : Paired w) : Paired (move g w) := by
  have p : allW (move g w) = move g (allW w) := by
    unfold allW move; rw [List.map_map,List.map_map]; rfl
  intro f; rw [p,slide]; apply h
theorem selection {u v b} (h : History u v b) : Paired u ↔ Paired v := by
  induction h with
  | bare e =>
    unfold Paired
    simp only [conserved (paint_bare e) _]
  | cut g w =>
    exact ⟨paired_move g w,fun t => by simpa only [undo] using paired_move (inv g) _ t⟩
  | seq _ _ ih ik => exact ih.trans ik
  | adj _ ih => exact ih.symm

-- In the two-copy slice, d indexes the relative arrow. Both endpoints
-- are admissible even though no diagram connects their left orbits.
def pair (d : Q) : Path := [⟨0,Y d,false⟩,⟨d,Y d,false⟩]
theorem pair_loop (d : Q) : Walk false (pair d) false := by
  have r : ∀ a : Q, dst ⟨0,Y a,false⟩ = src ⟨a,Y a,false⟩ ∧
      dst ⟨a,Y a,false⟩ = false := by decide +kernel
  have h := Walk.empty (dst ⟨d,Y d,false⟩)
  have k := Walk.step ⟨d,Y d,false⟩ h
  rw [(r d).2,← (r d).1] at k
  exact Walk.step ⟨0,Y d,false⟩ k
theorem missing (g h : Q) (b : Bool) :
    ¬ History (move g (pair 0)) (move h (pair 4)) b := by
  intro q
  have p : Paired (pair 0) := by
    intro f
    change ((true && f 0) ^^ ((true && f 0) ^^ false)) = false
    simp
  have v := paired_move (inv h) _ ((selection q).mp (paired_move g _ p))
  rw [undo] at v
  have bad : true = false := v (fun a => a == 0)
  contradiction
theorem zero_entry (t : Bool) (g h : Q)
    (ts : List (Term (move g (pair 0)) (move h (pair 4)))) : entry t ts = 0 := by
  cases ts with
  | nil => rfl
  | cons q _ => exact False.elim (missing g h _ q.property)

-- The excluded balanced endomorphism average from the previous calculation.
-- Use the actual signed permutation on relative arrows. Clear denominator four.
def linked (t : Bool) (d k : Q) : Int :=
  ((List.finRange 4).map (fun n =>
    let h := CosetTransport.powI n
    if mul (mul (inv h) d) (inv h) = k then sign (t && Y d && X h) else 0)).sum
def tr4 (t : Bool) := ((List.finRange 8).map (fun d => linked t d d)).sum
theorem witness : ∀ t, linked t 0 4 = 2 ∧ tr4 t = if t then 8 else 24 := by decide +kernel
theorem not_generated (t : Bool) (ts : List (Term (pair 0) (pair 4))) :
    entry t ts ≠ linked t 0 4 := by
  have z : ∀ b, ¬ History (pair 0) (pair 4) b := by
    intro b
    simpa only [neutral] using missing 0 0 b
  cases ts with
  | nil => rw [(witness t).1]; exact (by decide +kernel : (0:Int) ≠ 2)
  | cons q _ => exact False.elim (z _ q.property)
def extraBit (t : Bool) := decide (tr4 t < 16)
theorem attains : Recover (fun t => (read t,extraBit t)) :=
  (exact_repair extraBit).mpr (by decide +kernel)

-- A real open minus sign. A cup-cap surrounding the cut does not expose it.
def seed : Path := pair 3
theorem live : Closed seed ∧ localBits true 1 seed = true ∧
    localBits true (inv 1) (move 1 seed) = true := by
  exact ⟨loop (pair_loop 3),by decide +kernel,by decide +kernel⟩
theorem nested (w : Path) : History seed seed false := by
  have k := History.seq (History.cut 1 seed) (History.cut (inv 1) (move 1 seed))
  rw [live.2.1,live.2.2,undo] at k
  have p := History.bare (Bare.tensor (Bare.wire seed) (Bare.cup w))
  rw [List.append_nil] at p
  exact History.seq k (History.seq p (History.adj p))

-- An extra primitive, separate from the cap of a wire: project both
-- subwords to vacuum before joining. The two translations must move
-- the seam site together. First show the full lower bound.
def EmptyProfile (w : Path) := ∀ f, par f w = false
theorem short {w : Path} (h : Closed w) (k : w.length < 2) : EmptyProfile w := by
  cases w with
  | nil => exact fun _ => rfl
  | cons a w =>
    cases w with
    | nil =>
      simp [Closed,par] at h
      intro f; simp [par,h]
    | cons b w => simp at k; omega

open Classical
theorem erase_split (g h : Q) (u v : Path) (l : EmptyProfile u ∨ EmptyProfile v) :
    Same (move (if EmptyProfile u then h else g) (u++v)) (move g u ++ move h v) := by
  classical
  intro f
  rw [slide,cat,cat,slide,slide]
  split
  · next he => rw [he _,he _]
  · next he =>
      have r := l.resolve_left he
      rw [r _,r _]

inductive Small : Path → Path → Bool → Prop where
  | ordinary {u v b} : History u v b → Small u v b
  | split (g h : Q) (u v : Path) (cu : Closed u) (cv : Closed v)
      (size : u.length + v.length < 4) :
      Small (u++v) (move g u ++ move h v) (charge g u ^^ charge h v)
  | seq {u v w b c} : Small u v b → Small v w c → Small u w (b ^^ c)
  | adj {u v b} : Small u v b → Small v u b

theorem join_closed {u v} (a : Closed u) (b : Closed v) : Closed (u++v) := by
  unfold Closed at *; rw [cat,a,b]; rfl
theorem short_split {u v b} (p : Small u v b) :
    (Closed u ↔ Closed v) ∧ (Closed u → b = (gauge u ^^ gauge v)) := by
  classical
  induction p with
  | ordinary a => exact ⟨ends a,all_paths a⟩
  | split g h u v cu cv k =>
    refine ⟨iff_of_true (join_closed cu cv) (join_closed (preserves g u cu) (preserves h v cv)),?_⟩
    intro hw
    have z : EmptyProfile u ∨ EmptyProfile v := by
      by_cases r : u.length < 2
      · exact .inl (short cu r)
      · exact .inr (short cv (by omega))
    have q := switch _ hw (erase_split g h u v z)
    rw [q]
    unfold charge
    rw [cat]
    split
    · next e => simp [e X]
    · next e => simp [(z.resolve_left e) X]
  | seq _ _ ih ik =>
    refine ⟨ih.1.trans ik.1,fun h => ?_⟩
    rw [ih.2 h,ik.2 (ih.1.mp h)]
    simp
  | adj _ ih =>
    refine ⟨ih.1.symm,fun h => ?_⟩
    rw [ih.2 (ih.1.mpr h),Bool.xor_comm]
theorem three_blind {w b} (h : Closed w) (p : Small w w b) : b = false := by
  rw [(short_split p).2 h,Bool.xor_self]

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
theorem crosscheck (t : Bool) : 4 * splitTrace t = tr4 t := by
  rw [answer,(witness t).2]; cases t <;> decide +kernel
def splitBit (t : Bool) := decide (splitTrace t < 4)
theorem split_decoder (t : Bool) : splitBit t = t := by
  unfold splitBit; rw [answer]; cases t <;> decide +kernel
theorem one_split : Recover (fun t => (read t,splitBit t)) :=
  (exact_repair splitBit).mpr (by rw [split_decoder,split_decoder]; decide +kernel)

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

-- Derivation from horizontal composition of two vacuum spaces and its
-- transpose. A is R R, and the last two legs are the dual of A.
def rel (a b : Q) := mul (inv a) b
def sliceBit (t : Bool) (a b : Q) :=
  localBits t a (half 0 (rel a b))
theorem relative : ∀ a b g,
    mul a (rel a b) = b ∧ rel a (mul a b) = b ∧
    rel (mul g a) (mul g b) = rel a b := by decide +kernel
theorem transport_slice : ∀ t g a b,
    (sliceBit t a b ^^ sliceBit t (mul g a) (mul g b)) =
    localBits t g (half a b) := by decide +kernel

-- A column (s,r) has coefficients on a,as,bar(cr),bar(c) with Y(a)=Y(c).
-- Each row belongs to one column. The support size is the squared norm.
def column (a b c d : Q) := (rel a b,rel c d)
theorem orthogonal : ∀ a c s r,
    column a (mul a s) c (mul c r) = (s,r) := by
  intro a c s r
  exact Prod.ext (relative a s 0).2.1 (relative c r 0).2.1
theorem column_unique (a b c d s r : Q) :
    column a b c d = (s,r) ↔ b = mul a s ∧ d = mul c r := by
  constructor
  · intro e
    have x : rel a b = s := congrArg Prod.fst e
    have z : rel c d = r := congrArg Prod.snd e
    rw [← x,← z,(relative a b 0).1,(relative c d 0).1]
    simp
  · rintro ⟨rfl,rfl⟩
    exact orthogonal _ _ _ _
def gluedBit (t : Bool) (a b c d : Q) :=
  sliceBit t a b ^^ sliceBit t c d

-- Sum over input a,b,c and over the internal cap d. The first equality
-- of relative labels forces d. Independent second equality tests closure.
def overlap (t : Bool) (a b c d : Q) : Int :=
  if Y b = Y c ∧ column a b a c = column b d c d then
    sign (gluedBit t a b a c ^^ gluedBit t b d c d)
  else 0
theorem forced_cap {t : Bool} {a b c d : Q} (h : overlap t a b c d ≠ 0) :
    d = mul b (rel a b) := by
  unfold overlap at h
  split at h
  · next e =>
      have r : rel a b = rel b d := congrArg Prod.fst e.2
      rw [r,(relative b d 0).1]
  · contradiction
theorem gram_entry : ∀ t a b c,
    overlap t a b c (mul b (rel a b)) =
    cutEntry t a (mul b (inv a)) (mul c (inv a)) := by decide +kernel
theorem change_variables : ∀ a b,
    mul (mul b (inv a)) a = b ∧ mul (mul b a) (inv a) = b := by decide +kernel
def gramRaw (t : Bool) := sumQ fun a => sumQ fun b => sumQ fun c =>
  overlap t a b c (mul b (rel a b))
theorem gram_result : ∀ t, gramRaw t = raw t := by decide +kernel
theorem gluing (t : Bool) : gramRaw t / 32 = if t then 2 else 6 := by
  rw [gram_result]; exact answer t

-- The obstructing split term alone joins equal profiles with opposite sign.
def before : Path := outer 0 2 3
def after : Path := move 2 (half 0 2) ++ move 3 (star (half 0 3))
theorem witness_closed : Closed before := by
  unfold Closed before; decide +kernel
theorem same_ends : Bare before after := by
  have e := inner_cap (a:=0) (b:=2) (c:=3) (g:=2) (h:=3) live_split.1
  exact .seq (.adj (outer_cup 0 2 3)) (.adj e)
theorem negative_split :
    (charge 2 (half 0 2) ^^ charge 3 (star (half 0 3))) = true := by decide +kernel
theorem split_not_generated : ¬ Small before after true := by
  intro h
  have q := (short_split h).2 witness_closed
  rw [no_change witness_closed (conserved same_ends),Bool.xor_self] at q
  contradiction
structure LimitedTest where
  w : Path
  ok : Closed w
  terms : List {q : Bool × Int // Small w w q.1}
def limited (t : Bool) (d : LimitedTest) : Int :=
  (d.terms.map (fun q => sign (t && q.val.1) * q.val.2)).sum
theorem limited_collision : limited false = limited true := by
  funext d
  have z (q : {q : Bool × Int // Small d.w d.w q.1}) :
      sign (false && q.val.1) * q.val.2 = sign (true && q.val.1) * q.val.2 := by
    rw [three_blind d.ok q.property]; rfl
  exact congrArg List.sum (congrArg (fun f => d.terms.map f) (funext z))
theorem minimum_split :
    (¬ Recover limited) ∧ Recover (fun t => (limited t, splitBit t)) := by
  constructor
  · intro h
    have q := (Obelisk.recovery_iff_constant_on_fibres _ id).mp h false true limited_collision
    contradiction
  · exact ⟨fun s => s.val.2,split_decoder⟩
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
structure Experiment where
  start : Forest
  ok : Closed (flatten start)
  terms : List {q : Bool × Int // Run start start q.1}
def record (t : Bool) (d : Experiment) :=
  (d.terms.map (fun q => sign (t && q.val.1) * q.val.2)).sum
theorem collision : record false = record true := by
  funext d
  have z (q : {q : Bool × Int // Run d.start d.start q.1}) :
      sign (false && q.val.1) * q.val.2 = sign (true && q.val.1) * q.val.2 := by
    rw [every_return d.ok q.property]; rfl
  exact congrArg List.sum (congrArg (fun f => d.terms.map f) (funext z))
theorem impossible : ¬ Recover record := by
  intro h
  have k := (Obelisk.recovery_iff_constant_on_fibres _ id).mp h false true collision
  contradiction
theorem forbidden : ¬ ∃ d, ∀ t, record t d = splitTrace t := by
  rintro ⟨d,h⟩
  have e := congrFun collision d
  rw [h,h,answer,answer] at e
  contradiction

open ObeliskV6.Bridges.CosetTransport (powI site)

-- A concrete negative counit coefficient and the cancelling return.
def exampleWord : Forest := [⟨[0],true,false⟩,⟨[3],true,false⟩]
theorem live_gate : Ready exampleWord ∧ Closed (flatten (push 1 exampleWord)) ∧
    exponent true 1 exampleWord = true ∧
    Generated (push 1 exampleWord) (eps 1 exampleWord) true := by
  refine ⟨?_,?_,?_,?_⟩
  · simp [Ready,exampleWord]
  · unfold Closed; decide +kernel
  · decide +kernel
  · exact Generated.counit 1 exampleWord
theorem live_loop : Run (push 1 exampleWord) (push 1 exampleWord) false :=
  .seq (.gate live_gate.2.2.2) (.adj (.gate live_gate.2.2.2))

-- One additional matrix on the restricted free object. It changes only
-- the outer tag. The all-ones block uses all copies of the same plain slot.
def sameSource (h k : Q) := Y h == Y k
theorem block : ∀ h k, sameSource h k = true ↔
    ∃ n, k = mul (powI n) h := by decide +kernel
theorem unlabelled : ∀ h k,
    sameSource h k = true ↔ ∀ p, site p h = site p k := by decide +kernel
theorem ones_squared : ∀ h k,
    ((List.finRange 8).map (fun j =>
      (sameSource h j).toNat * (sameSource j k).toNat)).sum =
      4 * (sameSource h k).toNat := by decide +kernel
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

-- For the full loop first translate by h on all wires. On the first
-- half apply the unit, change the outer tag 1 to l, and use the counit.
-- The local step is expanded in the Tower representation.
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
def avg (t : Bool) := ((List.finRange 4).map (response t)).sum / 32
theorem restored (t : Bool) :
    avg t = splitTrace t ∧ avg t = if t then 2 else 6 := by
  have e : ∀ t, avg t = if t then 2 else 6 := by
    simp only [avg]
    decide +kernel
  rw [e,answer]; exact ⟨rfl,rfl⟩
def bit (t : Bool) := decide (avg t < 4)
theorem decode (t : Bool) : bit t = t := by
  rw [bit,(restored t).2]; cases t <;> decide +kernel
theorem minimum : (¬ Recover record) ∧ Recover (fun t => (record t,bit t)) :=
  ⟨impossible,⟨fun s => s.val.2,decode⟩⟩

-- Complete coefficient test for a single insertion in this wiring.
def score (c : Fin 4 → Int) (t : Bool) :=
  ((List.finRange 4).map fun n => c n * response t n).sum
theorem difference (c : Fin 4 → Int) :
    score c false - score c true = 64 * (c 1 + c 3) := by
  simp only [score,show List.finRange 4 = [0,1,2,3] from rfl,List.map_cons,
    List.map_nil,List.sum_cons,List.sum_nil]
  change c 0 * 64 + (c 1 * 32 + (c 2 * 64 + (c 3 * 32 + 0))) -
      (c 0 * 64 + (c 1 * (-32) + (c 2 * 64 + (c 3 * (-32) + 0)))) = _
  omega
theorem separates_iff (c : Fin 4 → Int) :
    Recover (fun t => (record t,score c t)) ↔ c 1 + c 3 ≠ 0 := by
  change (∃ f : {y // ∃ t, (record t,score c t) = y} → Bool,
    ∀ t, f ⟨(record t,score c t),t,rfl⟩ = id t) ↔ _
  rw [Obelisk.recovery_iff_constant_on_fibres]
  have d := difference c
  constructor
  · intro k e
    have u := k false true (Prod.ext collision (by change score c false = score c true; omega))
    contradiction
  · intro k a b e
    have q : score c a = score c b := congrArg Prod.snd e
    cases a <;> cases b <;> first | rfl | omega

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

-- Observation, filtering and postselection without writing tags: even
-- retaining the entire list of labels sampled by a returning history
-- cannot distinguish t. The two inputs differ only in their phase.
def transcript {Label : Type} (t : Bool) (u : Forest)
    (s : List (Label × {q : Bool × Int // Run u u q.1})) :=
  s.map fun p => (p.1,sign (t && p.2.val.1) * p.2.val.2)
theorem tags_blind {Label : Type} (u : Forest) (hu : Closed (flatten u))
    (s : List (Label × {q : Bool × Int // Run u u q.1})) :
    transcript false u s = transcript true u s := by
  unfold transcript
  apply congrArg (fun f => s.map f)
  funext p
  rw [every_return hu p.2.property]; rfl

-- Permuting the copies has two orbits on ordered pairs: diagonal and
-- off-diagonal. Require invariance under every involutive swap.
abbrev Tag := Fin 4
abbrev Kernel := Tag → Tag → Int
def swap (i j x : Tag) : Tag := if x = i then j else if x = j then i else x
def Anonymous (k : Kernel) :=
  ∀ i j x y, k (swap i j x) (swap i j y) = k x y
def mix (d m : Int) : Kernel := fun x y => if x = y then d else m
theorem anonymous_mix (d m : Int) : Anonymous (mix d m) := by
  have h : ∀ i j x y, swap i j x = swap i j y ↔ x = y := by decide +kernel
  intro i j x y
  simp only [mix,h]
theorem anonymous_form (k : Kernel) (e : Anonymous k) :
    k = mix (k 0 0) (k 0 1) := by
  funext x y
  let z := swap x 0 y
  have a : k 0 z = k x y := by
    have h := e x 0 x y
    rw [show swap x 0 x = 0 by simp [swap]] at h
    exact h
  unfold mix
  split
  · next h =>
      subst y
      simpa [z,swap] using a.symm
  · next h =>
      have n : z ≠ 0 := (by decide +kernel :
        ∀ x y, x ≠ y → swap x 0 y ≠ 0) x y h
      have r := e z 1 0 z
      rw [show swap z 1 0 = 0 by simp [swap,Ne.symm n],
          show swap z 1 z = 1 by simp [swap]] at r
      exact a.symm.trans r.symm

def column0 (k : Kernel) (n : Tag) := k n 0
theorem anonymous_iff (k : Kernel) (e : Anonymous k) :
    Recover (fun t => (record t,score (column0 k) t)) ↔ k 0 1 ≠ 0 := by
  rw [separates_iff]
  have a : column0 k 1 = k 0 1 := congrFun (congrFun (anonymous_form k e) 1) 0
  have b : column0 k 3 = k 0 1 := congrFun (congrFun (anonymous_form k e) 3) 0
  rw [a,b]
  omega
theorem no_offdiagonal (k : Kernel) (e : Anonymous k) (zero : k 0 1 = 0) :
    ∀ n u, column0 k n ≠ 0 → Generated (eta u) (push (powI n) u) false := by
  intro n u hn
  have v : n = 0 := by
    apply Classical.byContradiction; intro h
    have r := congrFun (congrFun (anonymous_form k e) n) 0
    apply hn; unfold column0; rw [r]; simp [mix,h,zero]
  subst n
  exact Generated.wire _
theorem one_unlabelled :
    Anonymous (mix 1 1) ∧ Recover (fun t => (record t,score (column0 (mix 1 1)) t)) :=
  ⟨anonymous_mix 1 1,(anonymous_iff _ (anonymous_mix 1 1)).mpr (by decide +kernel)⟩

-- Resource dichotomy. A scalar multiple of the identity has no new
-- supported transition, even when used deep inside a tower.
def Simulated (k : Kernel) :=
  ∀ i j, k i j ≠ 0 → ∀ u, Generated (push (powI j) u) (push (powI i) u) false
theorem simulated_iff (k : Kernel) (e : Anonymous k) :
    Simulated k ↔ k 0 1 = 0 := by
  constructor
  · intro a
    have h : k 1 0 = k 0 1 := congrFun (congrFun (anonymous_form k e) 1) 0
    apply Classical.byContradiction
    intro m
    exact retag_missing 1 (by decide +kernel) false
      (a 1 0 (by rw [h]; exact m) payload)
  · intro z i j p u
    have h := congrFun (congrFun (anonymous_form k e) i) j
    by_cases a : i = j
    · subst j; exact Generated.wire _
    · exact False.elim (p (by rw [h]; simp [mix,a,z]))
theorem dichotomy (k : Kernel) (e : Anonymous k) :
    (¬ Simulated k) ↔ Recover (fun t => (record t,score (column0 k) t)) := by
  rw [simulated_iff k e,anonymous_iff k e]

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

-- Invariance of a single copy matrix under independent copy signs is
-- stronger than coordinate covariance of the entire circuit.
def Unframed (k : Kernel) :=
  ∀ (f : Tag → Bool) i j, sign (f i ^^ f j) * k i j = k i j
theorem independent_signs (k : Kernel) :
    Unframed k ↔ ∀ i j, i ≠ j → k i j = 0 := by
  constructor
  · intro a i j h
    have e := a (fun r => r == i) i j
    simp [Ne.symm h,sign] at e
    omega
  · intro a f i j
    by_cases h : i = j
    · subst j; simp [sign]
    · rw [a i j h,Int.mul_zero]
theorem unframed_blind (k : Kernel) (h : Unframed k) :
    ¬ Recover (fun t => (record t,score (column0 k) t)) := by
  have d := (independent_signs k).mp h
  rw [separates_iff,column0,column0,d 1 0 (by decide +kernel),d 3 0 (by decide +kernel)]
  simp

end Tower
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
#print axioms Cups.conjugate
#print axioms Cups.collision
#print axioms Cups.impossible
#print axioms Cups.exact_repair
#print axioms Cups.paint_star
#print axioms Cups.paint_cat
#print axioms Cups.paint_bare
#print axioms Cups.paired_move
#print axioms Cups.selection
#print axioms Cups.pair_loop
#print axioms Cups.missing
#print axioms Cups.zero_entry
#print axioms Cups.witness
#print axioms Cups.not_generated
#print axioms Cups.attains
#print axioms Cups.live
#print axioms Cups.nested
#print axioms Cups.short
#print axioms Cups.erase_split
#print axioms Cups.join_closed
#print axioms Cups.short_split
#print axioms Cups.three_blind
#print axioms Cups.outer_cup
#print axioms Cups.closes
#print axioms Cups.size_group
#print axioms Cups.count
#print axioms Cups.answer
#print axioms Cups.crosscheck
#print axioms Cups.split_decoder
#print axioms Cups.one_split
#print axioms Cups.forced_indices
#print axioms Cups.typed_half
#print axioms Cups.split_input
#print axioms Cups.inner_cap
#print axioms Cups.live_split
#print axioms Cups.relative
#print axioms Cups.transport_slice
#print axioms Cups.orthogonal
#print axioms Cups.column_unique
#print axioms Cups.forced_cap
#print axioms Cups.gram_entry
#print axioms Cups.change_variables
#print axioms Cups.gram_result
#print axioms Cups.gluing
#print axioms Cups.witness_closed
#print axioms Cups.same_ends
#print axioms Cups.negative_split
#print axioms Cups.split_not_generated
#print axioms Cups.limited_collision
#print axioms Cups.minimum_split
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
#print axioms Tower.collision
#print axioms Tower.impossible
#print axioms Tower.forbidden
#print axioms Tower.live_gate
#print axioms Tower.live_loop
#print axioms Tower.block
#print axioms Tower.unlabelled
#print axioms Tower.ones_squared
#print axioms Tower.retag_missing
#print axioms Tower.lift_flat
#print axioms Tower.local_counit
#print axioms Tower.local_output
#print axioms Tower.on_half
#print axioms Tower.relative_pair
#print axioms Tower.distinct
#print axioms Tower.reduction
#print axioms Tower.trace_table
#print axioms Tower.restored
#print axioms Tower.decode
#print axioms Tower.minimum
#print axioms Tower.difference
#print axioms Tower.separates_iff
#print axioms Tower.eps_ready
#print axioms Tower.multiplication
#print axioms Tower.twist_law
#print axioms Tower.equivariant_extension
#print axioms Tower.restrict_extend
#print axioms Tower.extend_restrict
#print axioms Tower.tags_blind
#print axioms Tower.anonymous_mix
#print axioms Tower.anonymous_form
#print axioms Tower.anonymous_iff
#print axioms Tower.no_offdiagonal
#print axioms Tower.one_unlabelled
#print axioms Tower.simulated_iff
#print axioms Tower.dichotomy
#print axioms Tower.balance
#print axioms Tower.fixed_missing
#print axioms Tower.fixed_present
#print axioms Tower.independent_signs
#print axioms Tower.unframed_blind
