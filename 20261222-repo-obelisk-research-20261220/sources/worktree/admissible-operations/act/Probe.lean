import Obelisk
import Translation

namespace Acting
open Translation Capacity
set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

-- On an arbitrary carrier, interpreting the result itself as the composite
-- is precisely associativity. The right side is not function associativity.
theorem equalsComposite {X : Type} (F : X → X → X) :
    (∀ a b, F (F a b) = F a ∘ F b) ↔
    (∀ a b x, F (F a b) x = F a (F b x)) :=
  ⟨fun h a b => congrFun (h a b),fun h a b => funext (h a b)⟩

theorem actIdentity {X Y : Type} (A : X → Y → Y) :
    Recover A id ↔ ∀ x y, (∀ t, A x t = A y t) → x = y := by
  unfold Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h x y e => h x y (funext e), fun h x y e => h x y (congrFun e)⟩

-- When the actual actions are signed words on states, the guarded composition
-- theorem computes their serial behaviour directly.
open Obelisk.BinarySign in
theorem serial {n : Nat} (a b : Word n) :
    (fun s : Mask n × Fin 4 => (a.mul b).act s.1 s.2) =
    (fun s : Mask n × Fin 4 => a.act s.1 s.2) ∘
    (fun s : Mask n × Fin 4 => b.act s.1 s.2) :=
  funext fun s => compiled_action a b s.1 s.2

variable {C : Type} {T : Table C}
structure Acts (T : Table C) where
  F : C → C → C
  fix : ∀ a x, F a x = x ↔ T.B a x = false
  quiet : ∀ a b, T.B a b = false → ∀ t, F a (F b t) = F b (F a t)
  live : ∀ a b, T.B a b = true → ∃ t, T.B (F a b) t = true

namespace Acts
variable (A : Acts T) {a b p x : C}
theorem faithful : Recover A.F id := by
  rw [actIdentity]
  intro a b e
  apply T.sep
  funext t
  have k := A.fix a t
  rw [e t,A.fix] at k
  cases i : T.B a t <;> cases j : T.B b t <;> simp_all

theorem confined (a b p : C) (pa : T.B p a = false) (pb : T.B p b = false) :
    T.B p (A.F a b) = false := by
  apply (A.fix _ _).mp
  rw [A.quiet _ _ pa,(A.fix _ _).mpr pb]

theorem options (h : T.B a b = true) : A.F a b = a ∨ A.F a b = T.add a b := by
  by_cases e : A.F a b = a
  · exact Or.inl e
  right
  have cl : Generation.Closed T.B := fun x y => ⟨_,T.row x y⟩
  have k := newAnswer T.B T.sym T.alt (Generation.project T.B cl) h
    (A.confined a b) (A.live a b h) (fun t => e (T.sep t))
    (fun t => Bool.noConfusion (h.symm.trans ((A.fix a b).mp (T.sep t))))
  apply T.sep
  funext p
  rw [k,T.row]
  cases T.B a p <;> cases T.B b p <;> rfl

-- Two silent actors cannot both copy onto one common target.
theorem block (ap : T.B a p = false) (ne : a ≠ p)
    (ax : A.F a x = a) (px : A.F p x = p) : False := by
  have h := A.quiet _ _ ap x
  rw [px,ax,(A.fix _ _).mpr ap,(A.fix _ _).mpr ((T.sym _ _).trans ap)] at h
  exact ne h.symm

theorem spread (ap : T.B a p = false) (ne : a ≠ p)
    (px : T.B p x = true) (ax : A.F a x = a) : A.F a (T.add p x) = a := by
  have h := A.quiet _ _ ap x
  have u := (A.options px).resolve_left (fun e => A.block ap ne ax e)
  rw [u,ax,(A.fix _ _).mpr ((T.sym _ _).trans ap)] at h
  exact h

theorem fork (ax : T.B a x = true) :
    ∃ p, T.B p x = true ∧ T.B a p = false ∧ a ≠ p ∧
       (A.F a x = T.add a x ∨ A.F p x = T.add p x) := by
  obtain ⟨p,xp,ap,ne⟩ := T.room x a ((T.sym x a).trans ax)
  have px := (T.sym p x).trans xp
  refine ⟨p,px,ap,ne,?_⟩
  rcases A.options ax with e|e
  · exact Or.inr ((A.options px).resolve_left (fun f => A.block ap ne e f))
  · exact Or.inl e

-- Uniformity only among actors that see this particular target.
theorem anonymous (ax : T.B a x = true)
    (unmarked : ∀ p, T.B p x = true → A.F a x = a → A.F p x = p) :
    A.F a x = T.add a x := by
  obtain ⟨p,px,ap,ne,_⟩ := A.fork ax
  exact (A.options ax).resolve_left (fun e => A.block ap ne e (unmarked p px e))

theorem triple (h : T.B a b = true) :
    ∃ y, (A.F a ∘ A.F b) y ≠ y ∧ (A.F a ∘ A.F b) b ≠ b ∧
        (A.F a ∘ A.F b) (T.add b y) ≠ T.add b y := by
  obtain ⟨y,by',ay,ne⟩ := T.room b a ((T.sym b a).trans h)
  let z := T.add b y
  have az : T.B a z = true := by rw [T.sym,T.row,T.sym b a,h,T.sym y a,ay]; rfl
  have bz : T.B b z = true := by rw [T.sym,T.row,T.alt,T.sym y b,by']; rfl
  have zy : z ≠ y := by
    intro e
    rw [e] at az
    exact Bool.noConfusion (az.symm.trans ay)
  have first : A.F a b ≠ y := by
    intro e
    rcases A.options h with k|k
    · exact ne (k.symm.trans e)
    · rw [← e,k,T.sym,T.row,T.alt,T.sym b a,h] at ay
      contradiction
  have second : A.F a b ≠ z := by
    intro e
    rcases A.options h with k|k
    · rw [← e,k,T.alt] at az
      contradiction
    · apply ne
      apply T.sep
      funext t
      have r : T.B (T.add a b) t = T.B (T.add b y) t := congrFun (congrArg T.B (k.symm.trans e)) t
      rw [T.row,T.row] at r
      exact (show ∀ i j l : Bool, (i != j) = (j != l) → i = l by decide) _ _ _ r
  refine ⟨y,?_,?_,?_⟩ <;> simp only [Function.comp_apply]
  · rcases A.options by' with e|e
    · rwa [e]
    · rw [e]
      change A.F a z ≠ y
      rcases A.options az with k|k
      · rwa [k]
      · intro u
        have bad := congrArg (fun q => T.B q a) (k.symm.trans u)
        change T.B (T.add a z) a = T.B y a at bad
        rw [T.row,T.alt,T.sym z a,az,T.sym y a,ay] at bad
        contradiction
  · rw [(A.fix _ _).mpr (T.alt _)]
    exact fun e => Bool.noConfusion (h.symm.trans ((A.fix _ _).mp e))
  · change A.F a (A.F b z) ≠ z
    rcases A.options bz with e|e
    · rwa [e]
    · have eq : T.add b z = y := by
        apply T.sep
        funext t
        rw [T.row,T.row]
        cases T.B b t <;> cases T.B y t <;> rfl
      rw [e,eq,(A.fix _ _).mpr ay]
      exact Ne.symm zy

theorem noCharge (h : T.B a b = true) (c : C) : A.F a ∘ A.F b ≠ A.F c := by
  obtain ⟨y,dy,db,dz⟩ := A.triple h
  intro e
  rw [e] at dy db dz
  apply dz
  apply (A.fix _ _).mpr
  rw [T.sym,T.row,T.sym b c,T.sym y c]
  cases i : T.B c b <;> cases j : T.B c y <;> first
    | rfl
    | exact (db ((A.fix _ _).mpr i)).elim
    | exact (dy ((A.fix _ _).mpr j)).elim
end Acts

-- A concrete inhabitant and a nonuniform rival.
def turn (a x : V) := if hit a x then plusV a x else x
def rival (a x : V) := if a = 1 ∧ hit a x = true then a else turn a x

def standard : Acts table where
  F := turn
  fix := by decide +kernel
  quiet := by decide +kernel
  live := by decide +kernel

def mixed : Acts table where
  F := rival
  fix := by decide +kernel
  quiet := by decide +kernel
  live := by decide +kernel

theorem fullTest : ∀ a b : V,
    (hit a b = false ↔ ∀ t, turn a (turn b t) = turn b (turn a t)) ∧
    (hit a b = false ↔ ∀ t, rival a (rival b t) = rival b (rival a t)) := by decide +kernel

theorem twoModels : turn 1 2 = 3 ∧ rival 1 2 = 1 := by decide +kernel

-- Distinguish a generic single charge from an ordered encounter by change bits.
def moves (f : V → V) (x : V) := f x != x
def encounter := turn 1 ∘ turn 2
def test3 (f : V → V) := (moves f 5, moves f 2, moves f 7)
def sample (p : Option V) : V → V := match p with
  | none => encounter
  | some i => turn i

theorem threeEnough : Recover (fun p => test3 (sample p)) Option.isNone := by
  unfold Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro i j h
  cases i with
  | none =>
    cases j with
    | none => rfl
    | some v => exact ((show ∀ t : V, test3 encounter ≠ test3 (turn t) by decide +kernel) v h).elim
  | some v =>
    cases j with
    | none => exact ((show ∀ t : V, test3 encounter ≠ test3 (turn t) by decide +kernel) v h.symm).elim
    | some _ => rfl

theorem twoFail (i j : V) :
    ¬ Recover (fun p => (moves (sample p) i,moves (sample p) j)) Option.isNone := by
  unfold Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  obtain ⟨t,hi,hj⟩ := (show ∀ x y : V, ∃ t : V,
    moves encounter x = moves (turn t) x ∧ moves encounter y = moves (turn t) y by
    decide +kernel) i j
  intro r
  exact Bool.noConfusion (r none (some t) (Prod.ext hi hj))

-- In the standard model, a complete transformation still loses the factorization.
abbrev Pair := {p : V × V // hit p.1 p.2 = true}
def whole (p : Pair) := turn p.val.1 ∘ turn p.val.2
def result (p : Pair) := turn p.val.1 p.val.2
def delta (f : V → V) (x : V) := plusV x (f x)

theorem atActor (p : Pair) : delta (whole p) p.val.1 = result p ∧ result p ≠ 0 :=
  (show ∀ a b : V, hit a b = true →
    delta (turn a ∘ turn b) a = turn a b ∧ turn a b ≠ 0 by decide +kernel) _ _ p.property

theorem range3 (p : Pair) (x : V) :
    delta (whole p) x = 0 ∨ delta (whole p) x = p.val.1 ∨
      delta (whole p) x = p.val.2 ∨ delta (whole p) x = result p :=
  (show ∀ a b : V, hit a b = true → ∀ t : V,
    delta (turn a ∘ turn b) t = 0 ∨ delta (turn a ∘ turn b) t = a ∨
    delta (turn a ∘ turn b) t = b ∨ delta (turn a ∘ turn b) t = turn a b by decide +kernel)
      _ _ p.property x

theorem choices (p q : Pair) (h : whole p = whole q) :
    result q = p.val.1 ∨ result q = p.val.2 ∨ result q = result p := by
  have e := range3 p q.val.1
  rw [h,(atActor q).1] at e
  exact e.resolve_left (atActor q).2

noncomputable def base (p : Pair) := Classical.choose (show ∃ q, whole q = whole p from ⟨p,rfl⟩)
noncomputable def tag (p : Pair) : Fin 3 :=
  if result p = (base p).val.1 then 0 else if result p = (base p).val.2 then 1 else 2

theorem threeLabels : Recover (fun p => (whole p,tag p)) result := by
  unfold Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro p q e
  have h : whole p = whole q := congrArg Prod.fst e
  have hp : whole (base p) = whole p :=
    Classical.choose_spec (show ∃ u, whole u = whole p from ⟨p,rfl⟩)
  have same : base p = base q := by
    unfold base
    simp only [h]
  have cp := choices (base p) p hp
  have cq := choices (base p) q (hp.trans h)
  have ht : tag p = tag q := congrArg Prod.snd e
  unfold tag at ht
  rw [← same] at ht
  split at ht <;> split at ht <;> try split at ht <;> try split at ht
  all_goals first | contradiction | omega | grind

def cycle3 (i : Fin 3) : Pair :=
  if i = 0 then ⟨(1,2),by decide⟩ else if i = 1 then ⟨(2,3),by decide⟩ else ⟨(3,1),by decide⟩

theorem threeNeeded {U : Type} (mark : Pair → U)
    (h : Recover (fun p => (whole p,mark p)) result) :
    ∀ i j : Fin 3, mark (cycle3 i) = mark (cycle3 j) → i = j := by
  unfold Recover at h
  rw [Obelisk.recovery_iff_constant_on_fibres] at h
  intro i j e
  have same : whole (cycle3 i) = whole (cycle3 j) :=
    funext ((show ∀ k l t, whole (cycle3 k) t = whole (cycle3 l) t by decide +kernel) i j)
  exact (show ∀ k l, result (cycle3 k) = result (cycle3 l) → k = l by decide +kernel)
    i j (h _ _ (Prod.ext same e))

theorem withActor : Recover (fun p : Pair => (whole p,p.val.1)) result := by
  unfold Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro p q e
  exact (atActor p).1.symm.trans ((congrArg (fun z => delta z.1 z.2) e).trans (atActor q).1)

-- No vector space, separated rows, occupancy, or total multiplication.
-- In a graph with active outputs, the ability to copy everywhere has an exact criterion.
def Cluster (B : C → C → Bool) :=
  ∀ a p x, B a x = true → B p x = true → a ≠ p → B a p = true
def SameTest (B : C → C → Bool) (F : C → C → C) :=
  (∀ a x, F a x = x ↔ B a x = false) ∧
  (∀ a p, B a p = false ↔ ∀ x, F a (F p x) = F p (F a x))

theorem copyIff (B : C → C → Bool) (sym : ∀ a b, B a b = B b a)
    (alt : ∀ a, B a a = false) :
    SameTest B (Capacity.copy B) ↔ Cluster B := by
  have fix : ∀ a x, copy B a x = x ↔ B a x = false := by
    intro a x
    have k := copyMoves B alt a x
    cases h : B a x <;> simp_all
  constructor
  · rintro ⟨_,q⟩ a p x ax px ne
    cases z : B a p
    · have w := (q a p).mp z x
      have pa := (sym p a).trans z
      simp [copy,ax,px,z,pa] at w
      exact (ne w.symm).elim
    · rfl
  · intro cl
    refine ⟨fix,fun a p => ⟨?_,?_⟩⟩
    · intro z x
      by_cases eq : a = p
      · rw [eq]
      have pa := (sym p a).trans z
      cases i : B a x <;> cases j : B p x
      · simp [copy,i,j]
      · simp [copy,i,j,z]
      · simp [copy,i,j,pa]
      · exact Bool.noConfusion (z.symm.trans (cl _ _ _ i j eq))
    · intro k
      cases z : B a p
      · rfl
      · have w := k a
        have pa := (sym p a).trans z
        simp [copy,alt,z,pa] at w
        rw [w,alt] at z
        contradiction

-- Even a common inert output is allowed. If nothing new ever appears,
-- a copy is impossible on a fork. The remaining erasers all commute.
theorem activeBirth (B : C → C → Bool) (F : C → C → C)
    (same : SameTest B F) (sym : ∀ a b, B a b = B b a)
    (forks : ∀ a x, B a x = true → ∃ p, B p x = true ∧ B a p = false ∧ p ≠ a)
    (edge : ∃ a b, B a b = true)
    (zero : C) (inert : ∀ a, B a zero = false) :
    ∃ a x, B a x = true ∧ F a x ≠ a ∧ F a x ≠ x ∧ F a x ≠ zero := by
  classical
  apply Classical.byContradiction
  intro no
  have small (a x : C) (e : B a x = true) : F a x = a ∨ F a x = zero := by
    by_cases k : F a x = a
    · exact Or.inl k
    right
    exact Classical.byContradiction fun g => no ⟨a,x,e,k,
      fun t => Bool.noConfusion (e.symm.trans ((same.1 _ _).mp t)),g⟩
  have kill (a x : C) (e : B a x = true) : F a x = zero := by
    rcases small a x e with k|k
    · obtain ⟨p,px,ap,ne⟩ := forks a x e
      have w := (same.2 a p).mp ap x
      rw [k,(same.1 _ _).mpr ((sym p a).trans ap)] at w
      rcases small p x px with r|r
      · rw [r,(same.1 _ _).mpr ap] at w
        exact (ne w).elim
      · rw [r,(same.1 _ _).mpr (inert a)] at w
        exact k.trans w.symm
    · exact k
  obtain ⟨a,b,h⟩ := edge
  suffices B a b = false from Bool.noConfusion (h.symm.trans this)
  apply (same.2 _ _).mpr
  intro t
  have za := (same.1 a _).mpr (inert a)
  have zb := (same.1 b _).mpr (inert b)
  cases i : B a t <;> cases j : B b t
  · rw [(same.1 _ _).mpr i,(same.1 _ _).mpr j,(same.1 _ _).mpr i]
  · rw [(same.1 _ _).mpr i,kill b t j,za]
  · rw [(same.1 _ _).mpr j,kill a t i,zb]
  · rw [kill a t i,kill b t j,za,zb]

-- Permutations of the comparison table as mathematical relabelings.
def Natural (F : V → V → V) := ∀ g : V → V, (∀ y, ∃ x, g x = y) → (∀ u v, hit (g u) (g v) = hit u v) →
    ∀ a b, g (F a b) = F (g a) (g b)
theorem rename : ∀ i u v : V, hit (turn i u) (turn i v) = hit u v := by decide +kernel

theorem twice : ∀ i x, turn i (turn i x) = x := by decide +kernel

theorem unique (A : Acts table) (nat : Natural A.F) : A.F = turn := by
  funext a x
  unfold turn
  split
  next ax =>
    obtain ⟨p,px,ap,ne,_⟩ := A.fork ax
    have u : hit a p = false := ap
    have w : hit p x = true := px
    let g := turn (plusV (turn x a) p) ∘ turn x
    have keep : ∀ i j, hit (g i) (g j) = hit i j := by
      intro i j
      simp only [g,Function.comp_apply,rename]
    have m : g a = p ∧ g x = x :=
      (show ∀ i j k : V, hit i j = true → hit k j = true → hit i k = false →
        let r := turn (plusV (turn j i) k) ∘ turn j
        r i = k ∧ r j = j by decide +kernel) a x p ax w u
    apply (A.options (a:=a) (b:=x) ax).resolve_left
    intro e
    have onto : ∀ y, ∃ z, g z = y := by
      intro y
      exact ⟨turn x (turn (plusV (turn x a) p) y),by simp only [g,Function.comp_apply,twice]⟩
    have eq := nat g onto keep a x
    rw [e,m.1,m.2] at eq
    exact A.block ap ne e eq.symm
  next ax =>
    exact (A.fix a x).mpr (show hit a x = false by cases e : hit a x <;> simp_all)

theorem invariant : Natural turn := by
  intro g onto keep a b
  unfold turn
  rw [keep]
  split
  next =>
    apply separates
    intro t
    obtain ⟨u,rfl⟩ := onto t
    have r : ∀ i j k, hit (plusV i j) k = (hit i k != hit j k) := table.row
    rw [keep,r,r,keep,keep]
  next => rfl

theorem zeroStep {F : V → V → V} (nat : Natural F) (i a x : V) (h : F a x = 0) :
    F (turn i a) (turn i x) = 0 := by
  have e := nat (turn i) (fun y => ⟨turn i y,twice i y⟩) (rename i) a x
  rw [← e,h]
  exact (show ∀ j, turn j 0 = 0 by decide +kernel) i

theorem zeroSpread {F : V → V → V} (nat : Natural F)
    (a x p y : V) (ax : hit a x = true) (py : hit p y = true) (h : F a x = 0) :
    F p y = 0 := by
  have xn : x ≠ 0 := fun e => Bool.noConfusion (ax.symm.trans
    (e.symm ▸ (show ∀ i, hit i 0 = false by decide +kernel) a))
  have yn : y ≠ 0 := fun e => Bool.noConfusion (py.symm.trans
    (e.symm ▸ (show ∀ i, hit i 0 = false by decide +kernel) p))
  obtain ⟨z,xz,zy⟩ := (show ∀ i j : V, i ≠ 0 → j ≠ 0 →
    ∃ k, hit i k = true ∧ hit k j = true by decide +kernel) x y xn yn
  have swap : ∀ i j, hit i j = true → turn (plusV i j) i = j := by decide +kernel
  let b := turn (plusV z y) (turn (plusV x z) a)
  have bh : F b y = 0 := by
    have e := zeroStep nat (plusV z y) _ _ (zeroStep nat (plusV x z) _ _ h)
    rw [swap x z xz,swap z y zy] at e
    exact e
  have by' : hit b y = true := by
    have k : hit b (turn (plusV z y) (turn (plusV x z) x)) = true := by
      simp only [b,rename,ax]
    rwa [swap x z xz,swap z y zy] at k
  obtain ⟨u,v,up,vy⟩ := (show ∀ i j k : V, hit i j = true → hit k j = true →
      ∃ u v, turn v (turn u i) = k ∧ turn v (turn u j) = j by decide +kernel) b y p by' py
  have e := zeroStep nat v _ _ (zeroStep nat u _ _ bh)
  rwa [up,vy] at e

theorem fromSame {F : V → V → V} (s : SameTest hit F) (nat : Natural F) : F = turn := by
  have sym : ∀ i j, hit i j = hit j i := table.sym
  have forks : ∀ i j, hit i j = true → ∃ k, hit k j = true ∧ hit i k = false ∧ k ≠ i := by
    intro i j e
    obtain ⟨k,jk,ik,ne⟩ := table.room j i ((sym j i).trans e)
    exact ⟨k,(sym k j).trans jk,ik,Ne.symm ne⟩
  obtain ⟨p,y,py,_,_,nz⟩ := activeBirth hit F s sym forks ⟨1,2,by decide⟩ 0
    (by decide +kernel)
  have live : ∀ i j, hit i j = true → ∃ t, hit (F i j) t = true := by
    intro i j e
    have n : F i j ≠ 0 := fun k => nz (zeroSpread nat i j p y e py k)
    exact (show ∀ q : V, q ≠ 0 → ∃ t, hit q t = true by decide +kernel) _ n
  exact unique ⟨F,s.1,fun a b => (s.2 a b).mp,live⟩ nat

theorem iffTurn (F : V → V → V) :
    (SameTest hit F ∧ Natural F) ↔ F = turn := by
  refine ⟨fun h => fromSame h.1 h.2,?_⟩
  intro e
  subst F
  exact ⟨⟨standard.fix,fun a b => (fullTest a b).1⟩,invariant⟩

-- The active-only reduction. X uses zero-based indexing, so the three
-- representatives (0,0), (0,1), (0,3) encode (1,1), (1,2), (1,4).
namespace Active
abbrev X := Fin 15
def code (a : X) : V := Fin.ofNat 16 (a.val+1)
def idx (a : V) : X := Fin.ofNat 15 (a.val-1)
def B (a b : X) := hit (code a) (code b)
def R (i : V) (a : X) := idx (turn i (code a))
def third (a b : X) := idx (plusV (code a) (code b))
def choose3 (i : Fin 3) (a b : X) := if i = 0 then a else if i = 1 then b else third a b
def rule (i j : Fin 3) (a b : X) :=
  if a = b then a else choose3 (if B a b then j else i) a b
def Free (F : X → X → X) := ∀ i a b, F (R i a) (R i b) = R i (F a b)
def Comm (F : X → X → X) (a b : X) := ∀ x, F a (F b x) = F b (F a x)
def Contrast (F : X → X → X) :=
  (∃ a b, a ≠ b ∧ Comm F a b) ∧ (∃ a b, a ≠ b ∧ ¬ Comm F a b)
theorem relabel : ∀ i : V, (∀ a, R i (R i a) = a) ∧
    (∀ a b, B (R i a) (R i b) = B a b) ∧
    (∀ a b, a ≠ b → third (R i a) (R i b) = R i (third a b)) := by decide +kernel

theorem freeRule (i j : Fin 3) : Free (rule i j) := by
  intro k a b
  obtain ⟨inv,bh,th⟩ := relabel k
  by_cases e : a = b
  · subst b; simp [rule]
  have ne : R k a ≠ R k b := by
    intro eq
    have r := congrArg (R k) eq
    rw [inv,inv] at r
    contradiction
  simp [rule,ne,e,bh,choose3,th _ _ e]
  split <;> split <;> first | rfl | (split <;> rfl)

def Stays (a b c : X) := ∀ i, R i a = a → R i b = b → R i c = c
theorem anchors :
    (∀ c, Stays 0 0 c → c = 0) ∧
    (∀ c, Stays 0 1 c → ∃ j, choose3 j 0 1 = c) ∧
    (∀ c, Stays 0 3 c → ∃ i, choose3 i 0 3 = c) := by
  unfold Stays
  decide +kernel
def height (a b : X) := ([0, 0, 1, 0, 2, 2, 1, 1, 1, 2, 1, 1, 1, 2, 1, 1, 1, 2, 1, 3, 3, 2, 2, 3, 2, 2, 2, 3, 2, 2, 2, 1, 1, 1, 2, 3, 3, 2, 2, 3, 2, 2, 2, 3, 2, 2, 3, 3, 2, 4, 3, 3, 3, 2, 3, 3, 3, 2, 3, 3, 4, 2, 3, 2, 2, 2, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 2, 1, 1, 1, 2, 2, 2, 3, 2, 2, 2, 3, 2, 2, 1, 3, 1, 2, 3, 1, 3, 2, 2, 2, 3, 2, 2, 2, 3, 3, 3, 3, 2, 3, 3, 2, 3, 2, 2, 3, 2, 3, 3, 3, 2, 3, 3, 3, 3, 3, 3, 2, 2, 3, 3, 3, 2, 2, 3, 2, 2, 2, 3, 3, 2, 2, 1, 1, 2, 2, 2, 3, 1, 2, 1, 2, 3, 3, 2, 2, 2, 2, 3, 1, 3, 2, 1, 2, 3, 3, 3, 3, 2, 3, 3, 3, 2, 3, 3, 2, 3, 2, 2, 3, 2, 3, 3, 3, 3, 3, 3, 3, 2, 2, 3, 2, 2, 3, 3, 2, 2, 2, 3, 3, 2, 2, 2, 3, 1, 2, 1, 1, 2, 2, 1, 2, 3, 3, 2, 2, 3, 2, 1, 2, 2, 2, 3, 1] : List Nat).getD (15*a.val+b.val) 0
theorem descend : ∀ a b : X, (a = 0 ∧ (b = 0 ∨ b = 1 ∨ b = 3)) ∨
    ∃ i : V, height (R i a) (R i b) < height a b := by decide +kernel

theorem nine {F : X → X → X} (h : Free F) : ∃ i j, F = rule i j := by
  have stays (a b : X) : Stays a b (F a b) := by
    intro i ha hb
    rw [← h,ha,hb]
  obtain ⟨i,hi⟩ := anchors.2.2 _ (stays 0 3)
  obtain ⟨j,hj⟩ := anchors.2.1 _ (stays 0 1)
  refine ⟨i,j,?_⟩
  suffices ∀ n : Nat, ∀ a b, height a b < n → F a b = rule i j a b from
    funext fun a => funext fun b => this _ a b (Nat.lt_succ_self _)
  intro n
  induction n with
  | zero => intro a b e; omega
  | succ n ih =>
    intro a b hn
    rcases descend a b with ⟨rfl,rfl|rfl|rfl⟩|⟨t,ht⟩
    · exact anchors.1 _ (stays 0 0)
    · exact hj.symm
    · exact hi.symm
    · have e := ih (R t a) (R t b) (by omega)
      rw [h, freeRule i j t a b] at e
      have q := congrArg (R t) e
      rw [(relabel t).1,(relabel t).1] at q
      exact q

theorem onlyOne : ∀ i j, Contrast (rule i j) ↔ i = 1 ∧ j = 2 := by
  unfold Contrast Comm
  decide +kernel

theorem differential (F : X → X → X) :
    Free F ∧ Contrast F ↔ F = rule 1 2 := by
  constructor
  · rintro ⟨h,k⟩
    obtain ⟨i,j,rfl⟩ := nine h
    obtain ⟨rfl,rfl⟩ := (onlyOne i j).mp k
    rfl
  · rintro rfl
    exact ⟨freeRule _ _, (onlyOne _ _).mpr ⟨rfl,rfl⟩⟩

theorem emerge {F : X → X → X} (h : Free F) (k : Contrast F) (a b : X) :
    code (F a b) = turn (code a) (code b) ∧
    (F a b = b ↔ B a b = false) ∧ (Comm F a b ↔ B a b = false) := by
  rw [(differential F).mp ⟨h,k⟩]
  exact (show ∀ i j, code (rule 1 2 i j) = turn (code i) (code j) ∧
    (rule 1 2 i j = j ↔ B i j = false) ∧
    ((∀ x, rule 1 2 i (rule 1 2 j x) = rule 1 2 j (rule 1 2 i x)) ↔ B i j = false)
    by decide +kernel) a b
end Active
-- Audit
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.BinarySign.compiled_action
#print axioms Acting.equalsComposite
#print axioms Acting.actIdentity
#print axioms Acting.serial
#print axioms Acting.Acts.faithful
#print axioms Acting.Acts.confined
#print axioms Acting.Acts.options
#print axioms Acting.Acts.block
#print axioms Acting.Acts.spread
#print axioms Acting.Acts.fork
#print axioms Acting.Acts.anonymous
#print axioms Acting.Acts.triple
#print axioms Acting.Acts.noCharge
#print axioms Acting.standard
#print axioms Acting.mixed
#print axioms Acting.fullTest
#print axioms Acting.twoModels
#print axioms Acting.threeEnough
#print axioms Acting.twoFail
#print axioms Acting.atActor
#print axioms Acting.range3
#print axioms Acting.choices
#print axioms Acting.threeLabels
#print axioms Acting.threeNeeded
#print axioms Acting.withActor
#print axioms Acting.copyIff
#print axioms Acting.activeBirth
#print axioms Acting.rename
#print axioms Acting.twice
#print axioms Acting.unique
#print axioms Acting.invariant
#print axioms Acting.zeroStep
#print axioms Acting.zeroSpread
#print axioms Acting.fromSame
#print axioms Acting.iffTurn
#print axioms Acting.Active.relabel
#print axioms Acting.Active.freeRule
#print axioms Acting.Active.anchors
#print axioms Acting.Active.descend
#print axioms Acting.Active.nine
#print axioms Acting.Active.onlyOne
#print axioms Acting.Active.differential
#print axioms Acting.Active.emerge
end Acting
