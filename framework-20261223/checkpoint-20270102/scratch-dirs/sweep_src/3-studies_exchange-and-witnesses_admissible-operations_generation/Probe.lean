import Obelisk
import Capacity
namespace Generation
set_option maxRecDepth 10000
set_option maxHeartbeats 3000000
variable {C : Type} (B : C → C → Bool)

def New (a x y : C) := B y ≠ B a ∧ B y ≠ B x
def Opportunity (F : C → C → C) := ∃ a x, B a x = true ∧ New B a x (F a x)
def joint (a x p : C) := Obelisk.BinarySign.crossing (B a p) (B x p)
def Lost (a x y : C) := ∃ p, joint B a x p = true ∧ B y p = false
def Common (a x y : C) (k : Bool) := ∀ p, B a p = true → B x p = true → B y p = k

-- Works even for a non-injective homomorphism of comparison tables.
theorem copyNatural {D : Type} (R : D → D → Bool) (g : C → D)
    (h : ∀ a x, R (g a) (g x) = B a x) (a x : C) :
    Capacity.copy R (g a) (g x) = g (Capacity.copy B a x) := by
  unfold Capacity.copy
  rw [h]
  split <;> rfl
theorem noBirth : ¬ Opportunity B (Capacity.copy B) := by
  rintro ⟨a,x,h,ne,_⟩
  exact ne (by simp [Capacity.copy,h])
theorem silentOnInputs (a x p : C) (ha : B a p = false) (hx : B x p = false) :
    B (Capacity.copy B a x) p = false := by
  unfold Capacity.copy
  split <;> assumption

theorem lostEnough {a x y : C} (h : Lost B a x y) : New B a x y := by
  obtain ⟨p,hp,k⟩ := h
  rw [joint,Obelisk.BinarySign.crossing_eq_and] at hp
  obtain ⟨u,v⟩ := Bool.and_eq_true_iff.mp hp
  constructor
  · intro e
    rw [e,u] at k
    contradiction
  · intro e
    rw [e,v] at k
    contradiction

-- The structure below concerns representable rows, not a time evolution.
def Closed := ∀ a b : C, ∃ c : C, ∀ t, B c t = (B a t != B b t)
theorem project (cl : Closed B) (p q x : C) :
    ∃ d, ∀ t, B d t = Capacity.projected (B p t) (B p x) (B q t) (B p q) (B x t) := by
  have plus (a b : C) (s : Bool) : ∃ d, ∀ t, B d t = (B a t != (s && B b t)) := by
    cases s with
    | false => exact ⟨a,fun t => by simp⟩
    | true => simpa using cl a b
  obtain ⟨r,hr⟩ := plus p q (B p x)
  obtain ⟨d,hd⟩ := plus r x (B p q)
  exact ⟨d,fun t => by rw [hd,hr]; rfl⟩

theorem commonCentre (sym : ∀ a x, B a x = B x a) (alt : ∀ a, B a a = false)
    (cl : Closed B) {a x : C} (hit : B a x = true) :
    ∃ c, (∀ p, B c p = (B a p != B x p)) ∧ B a c = true ∧ B x c = true := by
  obtain ⟨c,h⟩ := cl a x
  exact ⟨c,h,by rw [sym a c,h,alt,sym x a,hit];rfl,by rw [sym x c,h,alt,hit];rfl⟩

theorem constantForces (sym : ∀ a x, B a x = B x a) (alt : ∀ a, B a a = false)
    (cl : Closed B) {a x y : C} (hit : B a x = true) {k : Bool}
    (h : Common B a x y k) :
    (B a y != B x y) = k ∧
    ∀ p, B y p = ((B x p && B a y) != (B a p && B x y)) := by
  obtain ⟨c,hc,ac,xc⟩ := commonCentre B sym alt cl hit
  have yc := h c ac xc
  rw [sym y c,hc] at yc
  refine ⟨yc,Capacity.confinement B sym alt (project B cl) hit ?_⟩
  intro p pa px
  obtain ⟨d,hd⟩ := cl c p
  have ad : B a d = true := by rw [sym a d,hd,sym c a,ac,pa];rfl
  have xd : B x d = true := by rw [sym x d,hd,sym c x,xc,px];rfl
  have yd := h d ad xd
  rw [sym y d,hd,hc,yc] at yd
  cases k <;> cases e : B p y <;> simp_all

theorem characterize (sym : ∀ a x, B a x = B x a) (alt : ∀ a, B a a = false)
    (cl : Closed B) {a x y : C} (hit : B a x = true) :
    New B a x y ↔ Lost B a x y := by
  refine ⟨?_,lostEnough B⟩
  intro novel
  apply Classical.byContradiction
  intro missing
  have keep : Common B a x y true := by
    intro p ap xp
    cases e : B y p with
    | true => rfl
    | false => exact False.elim (missing ⟨p,by simp [joint,Obelisk.BinarySign.crossing_eq_and,ap,xp],e⟩)
  obtain ⟨bits,prof⟩ := constantForces B sym alt cl hit keep
  cases h : B a y <;> cases t : B x y <;> simp [h,t] at bits prof
  · exact novel.1 (funext prof)
  · exact novel.2 (funext prof)

theorem allLost (sym : ∀ a x, B a x = B x a) (alt : ∀ a, B a a = false)
    (cl : Closed B) {a x y : C} (hit : B a x = true) (active : ∃ p, B y p = true) :
    Common B a x y false ↔ ∀ p, B y p = (B x p != B a p) := by
  constructor
  · intro h
    obtain ⟨bits,prof⟩ := constantForces B sym alt cl hit h
    obtain ⟨p,hp⟩ := active
    cases i : B a y <;> cases j : B x y <;> simp [i,j] at bits prof
    · rw [prof p] at hp
      contradiction
    · exact prof
  · intro h p ap xp
    rw [h,ap,xp]
    rfl

-- If contact means a successful attempted change, the same comparison
-- can be read as a second action that is now unable to change the target.
def motion (F : C → C → C) := ∀ a x, F a x ≠ x ↔ B a x = true
def Inhibits (F : C → C → C) (a x p : C) :=
  B a p = true ∧ F p x ≠ x ∧ F p (F a x) = F a x
theorem inhibits_iff (sym : ∀ a x, B a x = B x a) (F : C → C → C)
    (m : motion B F) (a x : C) :
    (∃ p, Inhibits B F a x p) ↔ Lost B a x (F a x) := by
  constructor
  · rintro ⟨p,ap,px,eq⟩
    refine ⟨p,by rw [joint,Obelisk.BinarySign.crossing_eq_and,ap,sym x p,(m _ _).mp px]; rfl,?_⟩
    rw [sym]
    cases h : B p (F a x) with
    | false => rfl
    | true => exact False.elim ((m _ _ |>.mpr h) eq)
  · rintro ⟨p,j,h⟩
    rw [joint,Obelisk.BinarySign.crossing_eq_and] at j
    obtain ⟨ap,xp⟩ := Bool.and_eq_true_iff.mp j
    refine ⟨p,ap,(m _ _).mpr ((sym p x).trans xp),?_⟩
    apply Classical.byContradiction
    intro ne
    have z := (m _ _).mp ne
    rw [sym,h] at z
    contradiction

theorem possibility (sym : ∀ a x, B a x = B x a) (alt : ∀ a, B a a = false)
    (cl : Closed B) (F : C → C → C) (m : motion B F) :
    Opportunity B F ↔ ∃ a x p, B a x = true ∧ Inhibits B F a x p := by
  constructor
  · rintro ⟨a,x,edge,n⟩
    obtain ⟨p,hp⟩ := (inhibits_iff B sym F m a x).mpr
      ((characterize B sym alt cl edge).mp n)
    exact ⟨a,x,p,edge,hp⟩
  · rintro ⟨a,x,p,edge,hp⟩
    exact ⟨a,x,edge,lostEnough B ((inhibits_iff B sym F m a x).mp ⟨p,hp⟩)⟩

theorem propagate (sym : ∀ a x, B a x = B x a) (alt : ∀ a, B a a = false)
    (cl : Closed B) (sep : ∀ u v, B u = B v → u = v)
    (F T : C → C → C) (fixed : ∀ d a, T d a = a ↔ B d a = false)
    (natural : ∀ d, Capacity.respects F (T d))
    (a b : C) (h : Lost B a b (F a b))
    (orbit : ∀ q x, B q x = true → ∃ g : C → C, Function.Injective g ∧
      Capacity.respects F g ∧ g a = q ∧ g b = x)
    (q x : C) (hit : B q x = true) (active : ∃ t, B (F q x) t = true) :
    ∀ p, B (F q x) p = (B x p != B q p) := by
  have n := lostEnough B h
  have pair : F a b ≠ a ∧ F a b ≠ b :=
    ⟨fun e => n.1 (congrArg B e),fun e => n.2 (congrArg B e)⟩
  exact Capacity.creative B sym alt (project B cl) sep F T fixed natural a b pair orbit q x hit active

-- In this class each output profile is inherited from either participant.
-- Positions, labels and number of simultaneous recipients need not be retained.
variable {I J : Type}
def inherited (x : I → C) (y : J → C) := ∀ j, ∃ i, B (y j) = B (x i)
def Triangle (x : I → C) := ∃ i j k,
  B (x i) (x j) = true ∧ B (x j) (x k) = true ∧ B (x k) (x i) = true
theorem transfers (sym : ∀ a b, B a b = B b a)
    {x : I → C} {y : J → C} (h : inherited B x y) (tri : Triangle B y) :
    Triangle B x := by
  obtain ⟨a,b,c,ab,bc,ca⟩ := tri
  obtain ⟨i,hi⟩ := h a
  obtain ⟨j,hj⟩ := h b
  obtain ⟨k,hk⟩ := h c
  rw [hi,sym,hj,sym] at ab
  rw [hj,sym,hk,sym] at bc
  rw [hk,sym,hi,sym] at ca
  exact ⟨i,j,k,ab,bc,ca⟩
theorem transitive {K : Type} {x : I → C} {y : J → C} {z : K → C}
    (h : inherited B x y) (g : inherited B y z) : inherited B x z := by
  intro k
  obtain ⟨j,t⟩ := g k
  obtain ⟨i,s⟩ := h j
  exact ⟨i,t.trans s⟩

inductive Made (x : I → C) (F : C → C → C) : C → Prop
  | initial (i : I) : Made x F (x i)
  | fire {a b : C} : Made x F a → Made x F b → B a b = true → Made x F (F a b)

theorem ancestor {F : C → C → C} {x : I → C} (no : ¬ Opportunity B F)
    {z : C} (h : Made B x F z) : ∃ i, B z = B (x i) := by
  induction h with
  | initial i => exact ⟨i,rfl⟩
  | @fire a b _ _ hit ha hb =>
    by_cases e : B (F a b) = B a
    · obtain ⟨i,hi⟩ := ha
      exact ⟨i,e.trans hi⟩
    · have eq : B (F a b) = B b := by
        apply Classical.byContradiction
        exact fun t => no ⟨a,b,hit,e,t⟩
      obtain ⟨i,hi⟩ := hb
      exact ⟨i,eq.trans hi⟩

theorem triangleForces (sym : ∀ a b, B a b = B b a)
    {F : C → C → C} {x : I → C} {y : J → C}
    (prior : ¬ Triangle B x) (h : ∀ j, Made B x F (y j)) (now : Triangle B y) :
    Opportunity B F := by
  apply Classical.byContradiction
  exact fun no => prior (transfers B sym (fun j => ancestor B no (h j)) now)


-- A fresh relay to a participant unreachable from the first actor.
-- The outputs u and v may be chosen differently in the two encounters.
theorem reach {a b c d u v : C} (bc : B b c = false) (ad : B a d = false)
    (cd : B c d = false) (uc : B u c = true) (vd : B v d = true) :
    New B a b u ∨ New B u c v := by
  by_cases h : B u = B a
  · right
    constructor
    · intro e
      rw [e,h,ad] at vd
      contradiction
    · intro e
      rw [e,cd] at vd
      contradiction
  · left
    refine ⟨h,?_⟩
    intro e
    rw [e,bc] at uc
    contradiction

-- Local alternatives. A push either copies the actor or adds its row.
def push (a b u : C) (add : Bool) := ∀ p, B u p = (B a p != (add && B b p))
theorem relay {a b c d u v : C} {i j : Bool}
    (ac : B a c = true) (bc : B b c = false) (ad : B a d = false)
    (bd : B b d = true) (cd : B c d = false)
    (first : push B a b u i) (second : push B u c v j) :
    B u c = true ∧ B v d = i := by
  rw [first c,ac,bc,second d,first d,ad,bd,cd]
  cases i <;> cases j <;> decide

-- A positive loop of handoffs to the unchanged starting actor would fail
-- if every successful interaction only copies its actor.
inductive Chain (F : C → C → C) : C → C → Prop where
  | stop (a : C) : Chain F a a
  | next {a b z : C} : B a b = true → Chain F (F a b) z → Chain F a z
theorem chainCopy (F : C → C → C)
    (moves : ∀ a b, B a b = true → B (F a b) ≠ B b)
    (no : ¬ Opportunity B F) {a z : C} (h : Chain B F a z) : B z = B a := by
  induction h with
  | stop => rfl
  | @next a b z ab _ ih =>
    apply ih.trans
    apply Classical.byContradiction
    exact fun ne => no ⟨a,b,ab,ne,moves a b ab⟩
theorem returnForces (alt : ∀ a, B a a = false) (F : C → C → C)
    (moves : ∀ a b, B a b = true → B (F a b) ≠ B b)
    {a z : C} (h : Chain B F a z) (last : B z a = true) : Opportunity B F := by
  apply Classical.byContradiction
  intro no
  rw [chainCopy B F moves no h,alt] at last
  contradiction

-- Exact recovery for any two alternatives having the same observable record.
theorem cost {T U : Type} (read : Bool → T) (same : read true = read false)
    (m : Bool → U) :
    Capacity.Recover (fun b => (read b,m b)) id ↔ m true ≠ m false := by
  unfold Capacity.Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun h e => Bool.noConfusion (h true false (Prod.ext same e))
  · intro ne a b h
    have v : m a = m b := congrArg Prod.snd h
    cases a <;> cases b <;> simp_all
theorem impossible {T : Type} (read : Bool → T) (same : read true = read false) :
    ¬ Capacity.Recover read id := by
  unfold Capacity.Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact fun h => Bool.noConfusion (h true false same)

-- Same complete static table and same actual motion, with arbitrary new
-- trials on reset inputs. Here all three different names see one another.
inductive Name | a | b | c deriving DecidableEq
open Name
def other (q x : Name) := q != x
def third : Name → Name → Name
  | .a,.b | .b,.a => .c
  | .a,.c | .c,.a => .b
  | .b,.c | .c,.b => .a
  | q,_ => q
def policy (s : Bool) := if s then third else Capacity.copy other
theorem exactMotion (s : Bool) : motion other (policy s) := by
  intro q x
  cases s <;> cases q <;> cases x <;> decide +kernel
theorem bothDirections (s : Bool) : Opportunity other (policy s) ↔ s = true := by
  cases s with
  | false => exact iff_of_false (noBirth other) (by decide)
  | true =>
    refine iff_of_true ⟨a,b,rfl,?_,?_⟩ rfl
    · exact fun h => (by decide : other (policy true a b) a ≠ other a a) (congrFun h a)
    · exact fun h => (by decide : other (policy true a b) b ≠ other b b) (congrFun h b)
def read (s : Bool) (q x : Name) := (other q x,policy s q x != x)
theorem sameRead : read true = read false := by
  funext q x
  cases q <;> cases x <;> decide +kernel
theorem staticFailure : ¬ Capacity.Recover read id := by
  unfold Capacity.Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact fun h => Bool.noConfusion (h true false sameRead)
def blocked (s : Bool) := !other (policy s a b) c
theorem repair : Capacity.Recover (fun s => (read s,blocked s)) id := by
  unfold Capacity.Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  have h : ∀ s, blocked s = s := by decide +kernel
  intro i j e
  exact (h i).symm.trans ((congrArg Prod.snd e).trans (h j))


-- Fixed 15-charge test, actor mask 1 and target mask 2. The possible new
-- masks exclude zero and the unchanged target. Probe 15 is also eligible.
def menu := [3,7,11,15]
def choices := [1,3,4,5,6,7,8,9,10,11,12,13,14,15]
def changed (y : Nat) := y != 1
def ask (i j y : Nat) := (Capacity.paired y i,Capacity.paired y j)
def ask3 (y : Nat) := (Capacity.paired y 3,Capacity.paired y 7,Capacity.paired y 11)
def accepted (s : Bool × Bool × Bool) := !(s.1 && s.2.1 && s.2.2)
theorem panelLower :
    (menu.all fun i => menu.all fun j => choices.any fun y =>
       changed y && ask i j y == ask i j 1) = true := by decide +kernel
theorem panelUpper :
    (choices.all fun y => accepted (ask3 y) == changed y) = true := by decide +kernel
abbrev Trial := {v // v ∈ choices}
theorem twoFail (i j : Nat) (hi : i ∈ menu) (hj : j ∈ menu) :
    ¬ Capacity.Recover (fun v : Trial => ask i j v.val) (fun v => changed v.val) := by
  unfold Capacity.Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro h
  obtain ⟨v,hv,eq⟩ := List.any_eq_true.mp
    (List.all_eq_true.mp (List.all_eq_true.mp panelLower i hi) j hj)
  obtain ⟨m,e⟩ := Bool.and_eq_true_iff.mp eq
  have r : changed v = changed 1 := h ⟨v,hv⟩ ⟨1,by decide⟩ (eq_of_beq e)
  rw [m] at r
  exact (by decide : true ≠ changed 1) r
theorem threePass :
    Capacity.Recover (fun v : Trial => ask3 v.val) (fun v => changed v.val) := by
  unfold Capacity.Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro x y e
  have good (z : Trial) : accepted (ask3 z.val) = changed z.val :=
    eq_of_beq (List.all_eq_true.mp panelUpper _ z.property)
  rw [← good x,← good y,e]

-- The concrete 8-position case. Write results, not extra identities.
def positive (a b : Nat) : Bool :=
  let rows := [102,121,193,130,34,211,167,108]
  let v := (List.range 8).foldl (fun m i =>
    if a.testBit i then m ^^^ rows.getD i 0 else m) 0
  (List.range 8).foldl (fun c i => c != (v.testBit i && b.testBit i)) false

def update (flag : Bool) (q x : Nat) := if flag then q ^^^ x else q
def handoff (i j : Bool) (q x r t : Nat) :=
   let u := update i q x
   let v := update j u r
   positive q x && !(positive x r) && positive u r &&
       !(positive r t) && !(positive q t) && positive v t
theorem actual : ∀ i j : Bool, handoff i j 2 68 16 4 = i ∧
    handoff i j 68 4 2 128 = i ∧
    positive (update i 2 68) 10 = !i ∧ positive (update i 2 68) 32 = !i := by
  decide +kernel
theorem readFirst (j : Bool) :
    Capacity.Recover (fun i => handoff i j 2 68 16 4) id := by
  unfold Capacity.Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro x y e
  exact (actual x j).1.symm.trans (e.trans (actual y j).1)

-- A labelled comparison collision with equal lengths. The two input words
-- are (1→0,3→0) for copy and (3→0,6→0) for XOR.
def start := [1,2,4,10,16,32,68,128]
def lead (s : Bool) := if s then 10 else 2
def follow (s : Bool) := if s then 68 else 10
def slot (s : Bool) := update s (lead s) 1
def endMask (s : Bool) := update s (follow s) (slot s)
def endRows (s : Bool) :=
  let t := start.set 0 (endMask s)
  t.map fun u => t.map (positive u)
theorem merge :
    (∀ s : Bool, positive (lead s) 1 = true ∧ positive (follow s) (slot s) = true) ∧
    endMask false = 10 ∧ endMask true = 79 ∧ endRows false = endRows true := by decide +kernel
theorem mergeCost {T : Type} (m : Bool → T) :
    Capacity.Recover (fun s => (endRows s,m s)) id ↔ m true ≠ m false := by
  unfold Capacity.Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun h e => Bool.noConfusion (h true false (Prod.ext merge.2.2.2.symm e))
  · intro ne i j e
    have t : m i = m j := congrArg Prod.snd e
    cases i <;> cases j <;> simp_all

-- Compare effects only on other rivals. No test of the actor after a write.
def Blocks (F : C → C → C) (q p : C) :=
  p ≠ q ∧ ∃ x, B q x = true ∧ B x p = true ∧ B (F q x) p = false
def Covers (F : C → C → C) (q z : C) :=
  ∀ p, Blocks B F q p → B z p = true

theorem copyBlocks (q p : C) :
    Blocks B (Capacity.copy B) q p ↔
      p ≠ q ∧ B q p = false ∧ ∃ x, B q x = true ∧ B x p = true := by
  constructor
  · rintro ⟨ne,x,h,k,e⟩
    exact ⟨ne,by simpa [Capacity.copy,h] using e,x,h,k⟩
  · rintro ⟨ne,e,x,h,k⟩
    exact ⟨ne,x,h,k,by simp [Capacity.copy,h,e]⟩

theorem sumCovers (F : C → C → C) (q : C)
    (law : ∀ x, B q x = true → ∀ p, B (F q x) p = (B q p != B x p)) :
    Covers B F q q := by
  rintro p ⟨_,x,h,k,e⟩
  rw [law x h p,k] at e
  cases g : B q p <;> simp_all

-- A single linear dependency suffices. The three losses need not have
-- the same target. This proof does not even require a covering charge.
theorem twoTargets (F : C → C → C) (q x t p r s : C)
    (qx : B q x = true) (qt : B q t = true)
    (mx : B (F q x) ≠ B x) (mt : B (F q t) ≠ B t)
    (np : p ≠ q) (nr : r ≠ q) (ns : s ≠ q)
    (qp : B q p = false) (qr : B q r = false) (qs : B q s = false)
    (xp : B x p = true) (tr : B t r = true) (xs : B x s = true)
    (limit : ¬ (Blocks B F q p ∧ Blocks B F q r ∧ Blocks B F q s)) :
    New B q x (F q x) ∨ New B q t (F q t) := by
  by_cases h : B (F q x) = B q
  · by_cases k : B (F q t) = B q
    · exact False.elim (limit ⟨⟨np,x,qx,xp,by rw [h,qp]⟩,
        ⟨nr,t,qt,tr,by rw [k,qr]⟩,⟨ns,x,qx,xs,by rw [h,qs]⟩⟩)
    · exact Or.inr ⟨k,mt⟩
  · exact Or.inl ⟨h,mx⟩

theorem forbidTriple (F : C → C → C) {q z p r s : C}
    (cov : Covers B F q z) (dep : B z s = (B z p != B z r)) :
    ¬ (Blocks B F q p ∧ Blocks B F q r ∧ Blocks B F q s) := by
  rintro ⟨i,j,k⟩
  rw [cov p i,cov r j,cov s k] at dep
  contradiction

-- Finite implementation for actor mask 1. Test coverage on all nonzero
-- rivals except 1. A target changes, and its output can be any active mask.
def targets := [2,3,6,7,10,11,14,15]
def rivals := (List.range 14).map (· + 2)
def contain (z x y : Nat) : Bool :=
  rivals.all fun p => !Capacity.paired x p || Capacity.paired y p || Capacity.paired z p
def possibleCopy (z : Nat) := targets.filter fun x => contain z x 1

theorem small : ((List.range 16).all fun z =>
    (possibleCopy z).length ≤ 2) = true := by decide +kernel

theorem sixOfEight (f : Nat → Nat) (z : Nat) (hz : z < 16)
    (cov : ∀ x ∈ targets, contain z x (f x) = true) :
    (targets.filter fun x => f x == 1).length ≤ 2 := by
  have bound : (possibleCopy z).length ≤ 2 :=
    of_decide_eq_true (List.all_eq_true.mp small z (List.mem_range.mpr hz))
  apply Nat.le_trans _ bound
  unfold possibleCopy
  suffices h : ∀ l : List Nat, (∀ x ∈ l, contain z x (f x) = true) →
      (l.filter fun x => f x == 1).length ≤ (l.filter fun x => contain z x 1).length from h targets cov
  intro l
  induction l with
  | nil => intro; exact Nat.le_refl _
  | cons x l ih =>
    intro hc
    have k := ih (fun y hy => hc y (List.mem_cons_of_mem _ hy))
    have h := hc x (by simp)
    by_cases e : f x = 1
    · rw [e] at h
      simpa [List.filter_cons,e,h] using k
    · cases g : contain z x 1 <;> simp [e,g] <;> omega

def sharp (x : Nat) := if x == 2 then 1 else x ^^^ 2
theorem attained :
    (targets.all fun x => sharp x > 0 && sharp x < 16 && sharp x != x &&
       contain 2 x (sharp x)) = true ∧
    (targets.filter fun x => sharp x == 1) = [2,3] ∧
    (rivals.all fun p => (targets.any fun x => Capacity.paired x p &&
      !Capacity.paired (sharp x) p) == Capacity.paired 2 p) = true := by decide +kernel

-- An explicit dynamic witness even when only the two target profiles are
-- known to change. No assumption on the other six responses.
theorem twoAndSix (F : Nat → Nat → Nat)
    (m2 : Capacity.paired (F 1 2) ≠ Capacity.paired 2)
    (m6 : Capacity.paired (F 1 6) ≠ Capacity.paired 6)
    (avoid : ¬ (Blocks Capacity.paired F 1 5 ∧ Blocks Capacity.paired F 1 8 ∧
        Blocks Capacity.paired F 1 13)) :
    New Capacity.paired 1 2 (F 1 2) ∨ New Capacity.paired 1 6 (F 1 6) := by
  exact twoTargets Capacity.paired F 1 2 6 5 8 13 (by decide) (by decide) m2 m6
    (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
    (by decide) (by decide) (by decide) avoid

theorem threeRivals : ((List.range 16).all fun z =>
    Capacity.paired z 13 == (Capacity.paired z 5 != Capacity.paired z 8)) = true := by
  decide +kernel

-- A retained comparison realizes the previously stated merge minimum.
theorem firstRepair :
    Capacity.Recover (fun s => (endRows s,positive 4 (slot s))) id := by
  apply (mergeCost (fun s => positive 4 (slot s))).mpr
  decide +kernel

-- No dimension bound and no common cover assumed. Exclude all three
-- losses only for dependent triples silent to the same actor.
def LineLimit (F : C → C → C) (q : C) :=
  ∀ p r s, B q p = false → B q r = false → B q s = false →
    (∀ w, B w s = (B w p != B w r)) →
    ¬ (Blocks B F q p ∧ Blocks B F q r ∧ Blocks B F q s)

theorem coverImpliesLimit (F : C → C → C) {q z : C} (cov : Covers B F q z) :
    LineLimit B F q := by
  intro p r s _ _ _ h
  exact forbidTriple B F cov (h z)

theorem plusTest (sym : ∀ u v, B u v = B v u) (cl : Closed B) (u v : C) (k : Bool) :
    ∃ s, ∀ w, B w s = (B w u != (k && B w v)) := by
  cases k with
  | false => exact ⟨u,fun w => by simp⟩
  | true =>
    obtain ⟨s,hs⟩ := cl u v
    exact ⟨s,fun w => by rw [sym w s,hs,sym u w,sym v w]; rfl⟩

-- A copied pair has either the same profile or profiles differing by q.
-- Three different copied profiles are consequently impossible.
theorem onlyPartners (sym : ∀ u v, B u v = B v u) (alt : ∀ u, B u u = false)
    (cl : Closed B) (F : C → C → C) {q x t : C}
    (lim : LineLimit B F q) (qx : B q x = true) (qt : B q t = true)
    (cx : B (F q x) = B q) (ct : B (F q t) = B q) :
    ∀ w, (B x w != B t w) = (B x t && B q w) := by
  have xq := (sym x q).trans qx
  have tq := (sym t q).trans qt
  intro w
  apply Classical.byContradiction
  intro diff
  obtain ⟨p,hp⟩ := plusTest B sym cl w x (B q w)
  have qp : B q p = false := by rw [hp,qx]; cases B q w <;> rfl
  have opp : B x p ≠ B t p := by
    rw [hp,hp,alt,sym t x]
    revert diff
    cases B x w <;> cases B t w <;> cases B x t <;> cases B q w <;> decide
  obtain ⟨u,hu⟩ := plusTest B sym cl x t true
  obtain ⟨s,hs⟩ := plusTest B sym cl u q (!B x t)
  have qs : B q s = false := by rw [hs,hu,qx,qt,alt]; simp
  have xs : B x s = true := by rw [hs,hu,alt,xq]; cases B x t <;> rfl
  have ts : B t s = true := by rw [hs,hu,alt,tq,sym t x]; cases B x t <;> rfl
  have ns : s ≠ q := by
    intro eq
    have h := hs w
    rw [eq,hu,sym w x,sym w t,sym w q] at h
    revert diff
    revert h
    cases B x w <;> cases B t w <;> cases B x t <;> cases B q w <;> decide
  obtain ⟨r,hr⟩ := plusTest B sym cl s p true
  have qr : B q r = false := by rw [hr,qs,qp]; rfl
  have dep : ∀ v, B v s = (B v p != B v r) := by
    intro v
    rw [hr]
    cases B v s <;> cases B v p <;> rfl
  have flip : B x r ≠ B t r := by
    rw [hr,hr,xs,ts]
    revert opp
    cases B x p <;> cases B t p <;> decide
  have hit (v : C) (quiet : B q v = false) (split : B x v ≠ B t v) :
      Blocks B F q v := by
    have ne : v ≠ q := by intro e; apply split; rw [e,xq,tq]
    refine ⟨ne,?_⟩
    cases e : B x v with
    | true => exact ⟨x,qx,e,by rw [cx,quiet]⟩
    | false =>
      have tv : B t v = true := by
        cases k : B t v with
        | true => rfl
        | false => exact False.elim (split (e.trans k.symm))
      exact ⟨t,qt,tv,by rw [ct,quiet]⟩
  exact lim p r s qp qr qs dep ⟨hit p qp opp,hit r qr flip,ns,x,qx,xs,by rw [cx,qs]⟩

theorem atMostTwo (sym : ∀ u v, B u v = B v u) (alt : ∀ u, B u u = false)
    (cl : Closed B) (F : C → C → C) {q x t : C}
    (lim : LineLimit B F q) (qx : B q x = true) (qt : B q t = true)
    (cx : B (F q x) = B q) (ct : B (F q t) = B q) (ne : B x ≠ B t) :
    ∀ w, B t w = (B x w != B q w) := by
  have h := onlyPartners B sym alt cl F lim qx qt cx ct
  cases k : B x t with
  | false =>
    apply False.elim
    apply ne
    funext w
    have e := h w
    rw [k] at e
    revert e
    cases B x w <;> cases B t w <;> cases B q w <;> decide
  | true =>
    intro w
    have e := h w
    rw [k] at e
    revert e
    cases B x w <;> cases B t w <;> cases B q w <;> decide

-- Only the named population is permitted to cover losses here.
theorem missingPartner :
    (start.any fun z => positive z 4 && positive z 128) = false ∧
     positive 21 4 = true ∧ positive 21 128 = true := by decide +kernel

theorem localChoice (F : Nat → Nat → Nat)
    (m6 : positive (F 2 68) ≠ positive 68)
    (m3 : positive (F 2 10) ≠ positive 10)
    (together : positive (F 2 68) 4 = false → positive (F 2 10) 128 = false →
      ∃ z ∈ start, positive z 4 = true ∧ positive z 128 = true) :
    New positive 2 68 (F 2 68) ∨ New positive 2 10 (F 2 10) := by
  by_cases i : positive (F 2 68) = positive 2
  · by_cases j : positive (F 2 10) = positive 2
    · obtain ⟨z,hz,e,g⟩ := together (by rw [i]; decide) (by rw [j]; decide)
      have u : (start.any fun v => positive v 4 && positive v 128) = true :=
        List.any_eq_true.mpr ⟨z,hz,by simp [e,g]⟩
      rw [missingPartner.1] at u
      contradiction
    · exact Or.inr ⟨j,m3⟩
  · exact Or.inl ⟨i,m6⟩

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms copyNatural
#print axioms noBirth
#print axioms silentOnInputs
#print axioms lostEnough
#print axioms project
#print axioms commonCentre
#print axioms constantForces
#print axioms characterize
#print axioms allLost
#print axioms inhibits_iff
#print axioms possibility
#print axioms propagate
#print axioms transfers
#print axioms transitive
#print axioms ancestor
#print axioms triangleForces
#print axioms reach
#print axioms relay
#print axioms chainCopy
#print axioms returnForces
#print axioms cost
#print axioms impossible
#print axioms exactMotion
#print axioms bothDirections
#print axioms sameRead
#print axioms staticFailure
#print axioms repair
#print axioms panelLower
#print axioms panelUpper
#print axioms twoFail
#print axioms threePass
#print axioms actual
#print axioms readFirst
#print axioms merge
#print axioms mergeCost
#print axioms copyBlocks
#print axioms sumCovers
#print axioms twoTargets
#print axioms forbidTriple
#print axioms small
#print axioms sixOfEight
#print axioms attained
#print axioms twoAndSix
#print axioms threeRivals
#print axioms firstRepair
#print axioms coverImpliesLimit
#print axioms plusTest
#print axioms onlyPartners
#print axioms atMostTwo
#print axioms missingPartner
#print axioms localChoice
end Generation
