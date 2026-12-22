import Obelisk
import Generation

namespace Translation
open Capacity
set_option maxHeartbeats 3000000
set_option maxRecDepth 10000

structure Table (C : Type) where
  B : C → C → Bool
  add : C → C → C
  sym : ∀ a b, B a b = B b a
  alt : ∀ a, B a a = false
  sep : ∀ {a b}, B a = B b → a = b
  row : ∀ a b p, B (add a b) p = (B a p != B b p)
  room : ∀ a b, B a b = true → ∃ c, B a c = true ∧ B b c = false ∧ b ≠ c

variable {C : Type} {T : Table C}
structure Product (T : Table C) where
  m : C → C → C
  assoc : ∀ a b c, m (m a b) c = m a (m b c)
  quiet : ∀ a b, T.B a b = false → m a b = m b a
  confined : ∀ a b p, T.B p a = false → T.B p b = false → T.B p (m a b) = false
  live : ∀ a b, T.B a b = true → ∃ t, T.B (m a b) t = true
  move : ∀ a b, T.B a b = true → m a b ≠ b

namespace Product
variable (P : Product T) {a b c : C}

theorem options (h : T.B a b = true) :
    P.m a b = a ∨ P.m a b = T.add a b := by
  by_cases e : P.m a b = a
  · exact Or.inl e
  right
  have cl : Generation.Closed T.B := fun x y => ⟨_, T.row x y⟩
  have k := newAnswer T.B T.sym T.alt (Generation.project T.B cl) h
    (P.confined a b) (P.live a b h) (fun t => e (T.sep t)) (fun t => P.move a b h (T.sep t))
  apply T.sep
  funext p
  rw [k,T.row]
  cases T.B a p <;> cases T.B b p <;> rfl

theorem sees (h : T.B a b = true) : T.B (P.m a b) b = true := by
  rcases P.options h with e|e
  · rw [e,h]
  · rw [e,T.row,h,T.alt]; rfl

theorem idem (h : T.B a b = true) (e : P.m a b = a) : P.m a a = a := by
  have f : T.B a (P.m b a) = true := (T.sym _ _).trans (P.sees ((T.sym b a).trans h))
  have w : P.m a (P.m b a) = P.m a a := by rw [← P.assoc,e]
  rcases P.options f with k|k
  · exact w.symm.trans k
  have z := P.confined a a a (T.alt a) (T.alt a)
  rw [← w,k,T.sym,T.row,T.alt,T.sym _ a,f] at z
  contradiction

theorem absorbs (ia : P.m a a = a) (h : T.B a b = true) : P.m a b = a := by
  rcases P.options h with e|e
  · exact e
  have x : T.B a (P.m a b) = true := by rw [e,T.sym,T.row,T.alt,T.sym b a,h]; rfl
  exact False.elim (P.move _ _ x (by rw [← P.assoc,ia]))

theorem neighbour (ia : P.m a a = a) (h : T.B a b = true) :
    P.m (P.m b a) (P.m b a) = P.m b a ∧ T.B a (P.m b a) = true := by
  refine ⟨?_,(T.sym _ _).trans (P.sees ((T.sym b a).trans h))⟩
  rw [P.assoc, ← P.assoc a b a,P.absorbs ia h,ia]

theorem clique (ia : P.m a a = a) (ib : P.m b b = b) (ic : P.m c c = c)
    (ab : T.B a b = true) (ac : T.B a c = true) :
    b = c ∨ T.B b c = true := by
  cases h : T.B b c
  · left
    have bc : P.m b c = b := by
      calc
        _ = P.m (P.m b a) c := by rw [P.absorbs ib ((T.sym b a).trans ab)]
        _ = b := by rw [P.assoc,P.absorbs ia ac,P.absorbs ib ((T.sym b a).trans ab)]
    have cb : P.m c b = c := by
      calc
        _ = P.m (P.m c a) b := by rw [P.absorbs ic ((T.sym c a).trans ac)]
        _ = c := by rw [P.assoc,P.absorbs ia ab,P.absorbs ic ((T.sym c a).trans ac)]
    exact bc.symm.trans ((P.quiet b c h).trans cb)
  · exact Or.inr rfl

theorem turns (ia : P.m a a = a) (ic : P.m c c = c)
    (ab : T.B a b = true) (ac : T.B a c = true) (bc : T.B b c = true)
    (d : T.add a b ≠ c) :
    P.m (T.add a b) a = b ∧ P.m (T.add a b) b = a ∧ P.m (T.add a b) c = c := by
  let u := T.add a b
  have ua : T.B u a = true := by rw [T.row,T.alt,T.sym b a,ab]; rfl
  have ub : T.B u b = true := by rw [T.row,T.alt,ab]; rfl
  have uc : T.B u c = false := by rw [T.row,ac,bc]; rfl
  have ni : P.m u u ≠ u := by
    intro i
    rcases P.clique ia i ic ((T.sym a u).trans ua) ac with h|h
    · exact d h
    · exact Bool.noConfusion (uc.symm.trans h)
  have left : P.m u a = b := by
    rcases P.options ua with e|e
    · exact (ni (P.idem ua e)).elim
    apply T.sep
    funext p
    rw [e,T.row,T.row]
    cases T.B a p <;> cases T.B b p <;> rfl
  have right : P.m u b = a := by
    rcases P.options ub with e|e
    · exact (ni (P.idem ub e)).elim
    apply T.sep
    funext p
    rw [e,T.row,T.row]
    cases T.B a p <;> cases T.B b p <;> rfl
  refine ⟨left,right,?_⟩
  have ca := P.absorbs ic ((T.sym c a).trans ac)
  have cb := P.absorbs ic ((T.sym c b).trans bc)
  change P.m u c = c
  calc
    _ = P.m (P.m u c) a := by rw [P.assoc,ca]
    _ = c := by rw [P.quiet u c uc,P.assoc,left,cb]

theorem impossible (ia : P.m a a = a) (ib : P.m b b = b) (ic : P.m c c = c)
    (ab : T.B a b = true) (ac : T.B a c = true) (bc : T.B b c = true)
    (d : T.add a b ≠ c) : False := by
  have f : T.add a c ≠ b := by
    intro e
    apply d
    apply T.sep
    funext p
    rw [← e,T.row,T.row]
    cases T.B a p <;> cases T.B c p <;> rfl
  let u := T.add a b
  let v := T.add a c
  obtain ⟨ua,_,uc⟩ := P.turns ia ic ab ac bc d
  obtain ⟨va,vc,_⟩ := P.turns ia ib ac ab ((T.sym c b).trans bc) f
  have au : T.B a u = true := by rw [T.sym,T.row,T.alt,T.sym b a,ab]; rfl
  have av : T.B a v = true := by rw [T.sym,T.row,T.alt,T.sym c a,ac]; rfl
  have ta : P.m (P.m u v) a = c := by rw [P.assoc,va,uc]
  have tc : P.m (P.m u v) c = b := by rw [P.assoc,vc,ua]
  have pos : T.B (P.m u v) a = true := by
    cases z : T.B (P.m u v) a
    · rw [P.quiet _ _ z,← P.assoc,P.absorbs ia au,P.absorbs ia av] at ta
      rw [ta,T.alt] at ac
      contradiction
    · rfl
  rcases P.options pos with e|e
  · have same := e.symm.trans ta
    rw [same,ic] at tc
    rw [tc,T.alt] at bc
    contradiction
  · have same : P.m u v = v := by
      apply T.sep
      funext p
      change _ = T.B (T.add a c) p
      rw [← ta,e,T.row,T.row]
      cases T.B (P.m u v) p <;> cases T.B a p <;> rfl
    rw [same,vc] at tc
    rw [tc,T.alt] at ab
    contradiction

theorem force (h : T.B a b = true) : P.m a b = T.add a b := by
  rcases P.options h with e|e
  · have ia := P.idem h e
    let q := P.m b a
    obtain ⟨iq,aq⟩ := P.neighbour ia h
    obtain ⟨y,ay,qy,ne⟩ := T.room a q aq
    obtain ⟨ir,ar⟩ := P.neighbour ia ay
    have neq : q ≠ P.m y a := by
      intro eq
      rcases P.options ((T.sym y a).trans ay) with k|k
      · exact ne (eq.trans k)
      · rw [eq,k,T.row,T.alt,ay] at qy
        contradiction
    have qr := (P.clique ia iq ir aq ar).resolve_left neq
    have d : T.add a q ≠ P.m y a := by
      intro eq
      rcases P.options ((T.sym y a).trans ay) with k|k
      · have t := eq.trans k
        rw [← t,T.sym,T.row,aq,T.alt] at qy
        contradiction
      · apply ne
        apply T.sep
        funext p
        have w := congrArg (fun x => T.B x p) (eq.trans k)
        change T.B (T.add a q) p = T.B (T.add y a) p at w
        rw [T.row,T.row] at w
        exact (show ∀ i j k : Bool, (i != j) = (k != i) → j = k by decide) _ _ _ w
    exact (P.impossible ia iq ir aq ar qr d).elim
  · exact e

end Product

-- Composition may live on a richer set than the comparison profiles.
structure Lift (T : Table C) (D : Type) where
  val : D → C
  rep : C → D
  onto : ∀ x, val (rep x) = x
  mul : D → D → D
  assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)
  comm : ∀ a b, T.B (val a) (val b) = false ↔ mul a b = mul b a
  live : ∀ a b, T.B (val a) (val b) = true → ∃ t, T.B (val (mul a b)) t = true
  move : ∀ a b, T.B (val a) (val b) = true → val (mul a b) ≠ val b

namespace Lift
variable {D : Type} (L : Lift T D)
def read (p : D × D) := (L.val p.1,L.val p.2)
def target (p : D × D) := L.val (L.mul p.1 p.2)

theorem profile (h : Recover L.read L.target) (x y : D) :
    L.val (L.mul (L.rep (L.val x)) (L.rep (L.val y))) = L.val (L.mul x y) := by
  unfold Recover at h
  rw [Obelisk.recovery_iff_constant_on_fibres] at h
  exact h (L.rep (L.val x), L.rep (L.val y)) (x,y) (by simp [read,L.onto])

def down (h : Recover L.read L.target) : Product T where
  m a b := L.val (L.mul (L.rep a) (L.rep b))
  assoc a b c := by
    have i := L.profile h (L.mul (L.rep a) (L.rep b)) (L.rep c)
    have j := L.profile h (L.rep a) (L.mul (L.rep b) (L.rep c))
    rw [L.onto,L.assoc] at i
    rw [L.onto] at j
    exact i.trans j.symm
  quiet a b e := congrArg L.val ((L.comm _ _).mp (by simpa only [L.onto] using e))
  confined a b p x y := by
    have l := (L.comm (L.rep p) (L.rep a)).mp (by rwa [L.onto,L.onto])
    have r := (L.comm (L.rep p) (L.rep b)).mp (by rwa [L.onto,L.onto])
    have w := (L.comm (L.rep p) (L.mul (L.rep a) (L.rep b))).mpr (by
      rw [← L.assoc,l,L.assoc,r,← L.assoc])
    rwa [L.onto] at w
  live a b e := L.live (L.rep a) (L.rep b) (by rwa [L.onto,L.onto])
  move a b e := by
    have w := L.move (L.rep a) (L.rep b) (by rwa [L.onto,L.onto])
    rwa [L.onto] at w

theorem forced (h : Recover L.read L.target) (x y : D) (e : T.B (L.val x) (L.val y) = true) :
    L.val (L.mul x y) = T.add (L.val x) (L.val y) :=
  (L.profile h x y).symm.trans ((L.down h).force e)

theorem distinct (h : Recover L.read L.target) (x y : D) (e : T.B (L.val x) (L.val y) = true) :
    L.mul x y ≠ L.mul y x ∧ L.val (L.mul x y) = L.val (L.mul y x) := by
  refine ⟨fun t => Bool.noConfusion (e.symm.trans ((L.comm x y).mpr t)),?_⟩
  rw [L.forced h x y e,L.forced h y x ((T.sym _ _).trans e)]
  apply T.sep
  funext p
  rw [T.row,T.row]
  cases T.B (L.val x) p <;> cases T.B (L.val y) p <;> rfl

end Lift

-- The lower bound is on distinguishing actual products, with no phase convention.
theorem orderCost {D U : Type} (L : Lift T D) (h : Recover L.read L.target)
    (x y : D) (e : T.B (L.val x) (L.val y) = true) (tag : Bool → U) :
    let w := fun s : Bool => if s then L.mul x y else L.mul y x
    Recover (fun s => (L.val (w s),tag s)) w ↔ tag true ≠ tag false := by
  obtain ⟨ne,same⟩ := L.distinct h x y e
  dsimp only
  unfold Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun f t => ne (f true false (Prod.ext same t))
  · intro diff a b eq
    have k : tag a = tag b := congrArg Prod.snd eq
    cases a <;> cases b <;> simp_all

-- A concrete signed associative lift. Low to high bits are X₁ Z₁ X₂ Z₂.
abbrev V := Fin 16
def plusV (a b : V) : V := Fin.ofNat 16 (a.val ^^^ b.val)
def crossV (a b : V) : Bool :=
  Obelisk.BinarySign.crossing (a.val.testBit 1) (b.val.testBit 0) !=
    Obelisk.BinarySign.crossing (a.val.testBit 3) (b.val.testBit 2)
def hit (a b : V) := crossV a b != crossV b a

theorem coincides : ∀ a b : V, hit a b = paired a.val b.val := by decide +kernel
theorem separates : ∀ a b : V, (∀ c : V, hit a c = hit b c) → a = b := by decide +kernel
def table : Table V where
  B := hit
  add := plusV
  sym := by decide +kernel
  alt := by decide +kernel
  sep := fun {a b} h => separates a b (congrFun h)
  row := by decide +kernel
  room := by decide +kernel

abbrev Signed := V × Bool
def compose (a b : Signed) : Signed :=
  (plusV a.1 b.1, (a.2 != b.2) != crossV a.1 b.1)
theorem cocycle : ∀ a b c : V, (crossV a b != crossV (plusV a b) c) =
    (crossV b c != crossV a (plusV b c)) := by decide +kernel
theorem signedAssoc (a b c : Signed) : compose (compose a b) c = compose a (compose b c) := by
  apply Prod.ext
  · exact (show ∀ x y z : V, plusV (plusV x y) z = plusV x (plusV y z) by decide +kernel) a.1 b.1 c.1
  · simp only [compose]
    exact (show ∀ i j k l x y z : Bool, (i != j) = (k != l) →
        ((((x != y) != i) != z) != j) = ((x != ((y != z) != k)) != l) by decide)
      _ _ _ _ _ _ _ (cocycle _ _ _)

theorem signedComm (a b : Signed) :
    hit a.1 b.1 = false ↔ compose a b = compose b a := by
  have eq : plusV a.1 b.1 = plusV b.1 a.1 :=
    (show ∀ x y : V, plusV x y = plusV y x by decide +kernel) _ _
  simp only [hit,compose,Prod.mk.injEq,eq,true_and]
  exact (show ∀ i j x y : Bool, (i != j) = false ↔
    ((x != y) != i) = ((y != x) != j) by decide) _ _ _ _

def model : Lift table Signed where
  val := Prod.fst
  rep v := (v,false)
  onto _ := rfl
  mul := compose
  assoc := signedAssoc
  comm := signedComm
  live a b := (show ∀ x y : V, hit x y = true → ∃ t : V, hit (plusV x y) t = true
    by decide +kernel) a.1 b.1
  move a b := (show ∀ x y : V, hit x y = true → plusV x y ≠ y by decide +kernel) a.1 b.1

theorem descends : Recover model.read model.target := by
  unfold Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact fun _ _ e => congrArg (fun p : V × V => plusV p.1 p.2) e

theorem concrete (x y : Signed) (h : hit x.1 y.1 = true) :
    (compose x y).1 = plusV x.1 y.1 ∧ compose x y ≠ compose y x :=
  ⟨model.forced descends x y h,(model.distinct descends x y h).1⟩

theorem minSign {U : Type} (tag : Signed → U) :
    Recover (fun w : Signed => (hit w.1,tag w)) id ↔
      ∀ x : V, tag (x,true) ≠ tag (x,false) := by
  unfold Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun f x e => Bool.noConfusion (congrArg Prod.snd (show (x,true) = (x,false) from
      f (x,true) (x,false) (Prod.ext rfl e)))
  · rintro diff ⟨x,i⟩ ⟨y,j⟩ h
    have eq : x = y := separates _ _ (congrFun (show hit x = hit y from congrArg Prod.fst h))
    subst y
    have ne := diff x
    have e : tag (x,i) = tag (x,j) := congrArg Prod.snd h
    cases i <;> cases j <;> simp_all

theorem sufficient : Recover (fun w : Signed => (hit w.1,w.2)) id :=
  (minSign Prod.snd).mpr (fun _ => (show true ≠ false by decide))

-- Same comparisons on the same signed carrier. Change the interpretation
-- of the encounter, keeping even its commutation test exact.
def erase (x y : Signed) := if hit x.1 y.1 then x else compose x y
theorem eraseComm (x y : Signed) : hit x.1 y.1 = false ↔ erase x y = erase y x := by
  have s : hit y.1 x.1 = hit x.1 y.1 := table.sym _ _
  unfold erase
  rw [s]
  cases e : hit x.1 y.1
  · simp [← signedComm,e]
  · have ne : x ≠ y := by
      intro h
      subst y
      exact Bool.noConfusion (e.symm.trans (table.alt _))
    simp [ne]

theorem erases (x y : Signed) (h : hit x.1 y.1 = true) :
    erase x y = x ∧ (erase x y).1 ≠ y.1 ∧ hit (erase x y).1 y.1 = true := by
  have ne : x.1 ≠ y.1 := by
    intro e
    rw [e] at h
    exact Bool.noConfusion (h.symm.trans (table.alt _))
  simp [erase,h,ne]

theorem notGrouped :
    let a : Signed := (1,false)
    let b : Signed := (2,false)
    erase (erase a b) (4,false) ≠ erase a (erase b (4,false)) := by decide +kernel

-- One extra yes/no observation under the explicit two-law promise.
def output (a b : Signed) (s : Bool) := if s then (compose a b).1 else (erase a b).1
theorem lawCost {U : Type} (a b : Signed) (h : hit a.1 b.1 = true) (tag : Bool → U) :
    Recover (fun s => ((hit a.1,hit b.1),tag s)) (output a b) ↔ tag true ≠ tag false := by
  unfold Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro d e
    have k : (compose a b).1 = (erase a b).1 := d true false (Prod.ext rfl e)
    rw [(erases a b h).1] at k
    have v : hit (compose a b).1 a.1 = true := by
      change hit (plusV a.1 b.1) a.1 = true
      exact (show ∀ i j : V, hit i j = true → hit (plusV i j) i = true by decide +kernel) _ _ h
    rw [k] at v
    exact Bool.noConfusion (v.symm.trans (table.alt _))
  · intro ne i j e
    have k : tag i = tag j := congrArg Prod.snd e
    cases i <;> cases j <;> simp_all

theorem oneProbe (a b : Signed) (h : hit a.1 b.1 = true) :
    Recover (fun s => ((hit a.1,hit b.1),hit (output a b s) a.1)) (output a b) := by
  apply (lawCost a b h _).mpr
  change hit (plusV a.1 b.1) a.1 ≠ hit (erase a b).1 a.1
  rw [(erases a b h).1]
  exact (show ∀ i j : V, hit i j = true → hit (plusV i j) i ≠ hit i i by decide +kernel) _ _ h

def tiny (a b : Fin 4) := if a = 0 then b else a
theorem small :
    (∀ a b c, tiny (tiny a b) c = tiny a (tiny b c)) ∧
    (∀ a b : Fin 4, paired a.val b.val = false ↔ tiny a b = tiny b a) ∧
    (∀ a b : Fin 4, paired a.val b.val = true → tiny a b = a ∧ a ≠ b) ∧
    ¬ (∃ c : Fin 4, paired 1 c.val = true ∧ paired 2 c.val = false ∧ 2 ≠ c) := by
  decide +kernel

namespace Product
variable (P : Product T)

theorem square (a t : C) : T.B t (P.m a a) = false := by
  cases h : T.B t a
  · exact P.confined _ _ _ h h
  · have ha := (T.sym a t).trans h
    have k : T.B a (P.m a t) = true := by
      rw [P.force ha,T.sym,T.row,T.alt,h]; rfl
    have eq : P.m (P.m a a) t = t := by
      rw [P.assoc,P.force k,P.force ha]
      apply T.sep
      funext p
      rw [T.row,T.row]
      cases T.B a p <;> cases T.B t p <;> rfl
    rw [T.sym]
    cases z : T.B (P.m a a) t
    · rfl
    · exact (P.move _ _ z eq).elim

theorem undo {a t : C} (h : T.B t a = true) (b : C) : P.m (P.m a b) b = a := by
  have eq : P.m b b = P.m t t := by
    apply T.sep
    funext p
    rw [T.sym,P.square,T.sym,P.square]
  have ht := (T.sym a t).trans h
  have k : T.B (P.m a t) t = true := P.sees ht
  rw [P.assoc,eq,← P.assoc,P.force k,P.force ht]
  apply T.sep
  funext p
  rw [T.row,T.row]
  cases T.B a p <;> cases T.B t p <;> rfl

theorem allRows (a b t : C) : T.B t (P.m a b) = (T.B t a != T.B t b) := by
  cases x : T.B t a <;> cases y : T.B t b
  · exact P.confined _ _ _ x y
  · cases z : T.B t (P.m a b)
    · have eq : P.m a b = P.m b a := by
        cases h : T.B a b
        · exact P.quiet _ _ h
        · rw [P.force h,P.force ((T.sym b a).trans h)]
          apply T.sep
          funext p
          rw [T.row,T.row]
          cases T.B a p <;> cases T.B b p <;> rfl
      rw [eq] at z
      have bad := P.confined _ _ _ z x
      rw [P.undo y] at bad
      exact Bool.noConfusion (y.symm.trans bad)
    · rfl
  · cases z : T.B t (P.m a b)
    · have bad := P.confined _ _ _ z y
      rw [P.undo x] at bad
      exact Bool.noConfusion (x.symm.trans bad)
    · rfl
  · cases z : T.B t (P.m a b)
    · rfl
    · have bt := (T.sym b t).trans y
      have abt : T.B a (P.m b t) = true ∨ T.B a b = true := by
        cases h : T.B a b
        · left
          rw [P.force bt,T.sym,T.row,T.sym b a,h,x]; rfl
        · exact Or.inr rfl
      have at' := (T.sym a t).trans x
      rcases abt with h|h
      · have eq := P.assoc a b t
        rw [P.force ((T.sym _ _).trans z),P.force h,P.force bt] at eq
        have w := congrArg (fun c => T.B c t) eq
        change T.B (T.add (P.m a b) t) t = T.B (T.add a (T.add b t)) t at w
        rw [T.row,T.row,T.row,T.alt,at',bt,T.sym _ t,z] at w
        contradiction
      · rw [P.force h,T.sym,T.row,at',bt] at z
        contradiction

theorem total (a b : C) : P.m a b = T.add a b := by
  apply T.sep
  funext p
  rw [T.sym,P.allRows,T.row,T.sym p a,T.sym p b]

def answers (T : Table C) (a b w : C) := (T.B a w,T.B b w)
theorem dualities {a b : C} (h : T.B a b = true) (w : C) :
    answers T a b (P.m (P.m a b) w) = (!T.B a w,!T.B b w) := by
  unfold answers
  rw [P.allRows,P.allRows,P.allRows,P.allRows,T.alt,T.alt,T.sym b a,h]
  cases T.B a w <;> cases T.B b w <;> rfl

theorem four {a b : C} (h : T.B a b = true) :
    answers T a b a = (false,true) ∧ answers T a b b = (true,false) ∧
    answers T a b (P.m a a) = (false,false) ∧ answers T a b (P.m a b) = (true,true) := by
  unfold answers
  rw [P.square,P.square,P.allRows,P.allRows,T.alt,T.alt,T.sym b a,h]
  exact ⟨rfl,rfl,rfl,rfl⟩
end Product
-- Audit
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.BinarySign.crossing_eq_and
#print axioms Translation.Product.options
#print axioms Translation.Product.sees
#print axioms Translation.Product.idem
#print axioms Translation.Product.absorbs
#print axioms Translation.Product.neighbour
#print axioms Translation.Product.clique
#print axioms Translation.Product.turns
#print axioms Translation.Product.impossible
#print axioms Translation.Product.force
#print axioms Translation.Lift.profile
#print axioms Translation.Lift.down
#print axioms Translation.Lift.forced
#print axioms Translation.Lift.distinct
#print axioms Translation.orderCost
#print axioms Translation.coincides
#print axioms Translation.separates
#print axioms Translation.table
#print axioms Translation.cocycle
#print axioms Translation.signedAssoc
#print axioms Translation.signedComm
#print axioms Translation.model
#print axioms Translation.descends
#print axioms Translation.concrete
#print axioms Translation.minSign
#print axioms Translation.sufficient
#print axioms Translation.eraseComm
#print axioms Translation.erases
#print axioms Translation.notGrouped
#print axioms Translation.lawCost
#print axioms Translation.oneProbe
#print axioms Translation.small
#print axioms Translation.Product.square
#print axioms Translation.Product.undo
#print axioms Translation.Product.allRows
#print axioms Translation.Product.total
#print axioms Translation.Product.dualities
#print axioms Translation.Product.four
end Translation
