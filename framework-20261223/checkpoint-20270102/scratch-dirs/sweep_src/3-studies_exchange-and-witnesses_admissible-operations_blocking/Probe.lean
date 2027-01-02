import Obelisk
import Generation
namespace Blocking
open Generation
set_option maxRecDepth 10000
set_option maxHeartbeats 3000000
variable {C : Type} (B : C → C → Bool)

-- A charge represents the capacity exactly on every distinct rival.
def Represents (F : C → C → C) (a z : C) :=
  ∀ p, p ≠ a → (Blocks B F a p ↔ B z p = true)
def Shift (F : C → C → C) (a z : C) :=
  ∀ x, B a x = true → ∀ p, B (F a x) p = (B x p != B z p)

theorem realizes (F : C → C → C) {a z : C}
    (law : Shift B F a z)
    (meet : ∀ p, p ≠ a → B z p = true → ∃ x, B a x = true ∧ B x p = true) :
    Represents B F a z := by
  intro p ne
  constructor
  · rintro ⟨_,x,h,k,l⟩
    rw [law x h p,k] at l
    cases e : B z p <;> simp_all
  · intro yes
    obtain ⟨x,h,k⟩ := meet p ne yes
    exact ⟨ne,x,h,k,by rw [law x h p,k,yes]; rfl⟩

theorem self (sym : ∀ q p, B q p = B p q) (alt : ∀ q, B q q = false)
    (cl : Closed B) (F : C → C → C) {a : C} (law : Shift B F a a) :
    Represents B F a a := by
  apply realizes B F law
  intro p _ hit
  obtain ⟨c,_,ac,pc⟩ := commonCentre B sym alt cl hit
  exact ⟨c,ac,(sym c p).trans pc⟩


-- Enough distinct tests to reconstruct a missing value at a. This is
-- a condition only on the static comparison table.
def Room (a x : C) :=
  ∃ p r s, p ≠ a ∧ r ≠ a ∧ s ≠ a ∧
    B a p = false ∧ B a r = false ∧ B a s = false ∧
    B x p = true ∧ B x r = true ∧ B x s = true ∧
    ∀ w, B w a = ((B w p != B w r) != B w s)

theorem restore (F : C → C → C) {a x : C} (cov : Covers B F a a)
    (hit : B a x = true) (rich : Room B a x) :
    ∀ p, B a p = false → B x p = true → B (F a x) p = true := by
  have keep (p : C) (ne : p ≠ a) (ap : B a p = false) (xp : B x p = true) :
      B (F a x) p = true := by
    cases e : B (F a x) p with
    | true => rfl
    | false =>
      have bad := cov p ⟨ne,x,hit,xp,e⟩
      rw [ap] at bad
      contradiction
  intro v av xv
  by_cases e : v = a
  · subst v
    obtain ⟨p,r,s,np,nr,ns,ap,ar,as',xp,xr,xs,join⟩ := rich
    rw [join,keep p np ap xp,keep r nr ar xr,keep s ns as' xs]
    rfl
  · exact keep v e av xv

theorem rigidity (sym : ∀ q p, B q p = B p q) (alt : ∀ q, B q q = false)
    (cl : Closed B) (F : C → C → C) {a : C}
    (room : ∀ x, B a x = true → Room B a x)
    (moves : ∀ x, B a x = true → B (F a x) ≠ B x)
    (cov : Covers B F a a) : Shift B F a a := by
  intro x hit
  have h := restore B F cov hit (room x hit)
  have ya := h a (alt a) ((sym x a).trans hit)
  have ay := (sym a (F a x)).trans ya
  have quiet (d : C) (da : B d a = false) (dx : B d x = false) :
      B d (F a x) = false := by
    obtain ⟨u,hu⟩ := cl a d
    have au : B a u = false := by rw [sym,hu,alt,da]; rfl
    have xu : B x u = true := by rw [sym,hu,hit,dx]; rfl
    have yu := h u au xu
    rw [sym,hu,ay] at yu
    cases g : B d (F a x) <;> simp [g] at yu ⊢
  have eq := Capacity.confinement B sym alt (project B cl) hit quiet
  cases k : B x (F a x) with
  | false =>
    apply False.elim
    apply moves x hit
    funext p
    simp [eq p,ay,k]
  | true =>
    intro p
    simp [eq p,ay,k]

theorem equivalence (sym : ∀ q p, B q p = B p q) (alt : ∀ q, B q q = false)
    (cl : Closed B) (F : C → C → C) {a : C}
    (room : ∀ x, B a x = true → Room B a x)
    (moves : ∀ x, B a x = true → B (F a x) ≠ B x) :
    Covers B F a a ↔ Represents B F a a := by
  constructor
  · exact fun h => self B sym alt cl F (rigidity B sym alt cl F room moves h)
  · intro h p blocked
    exact (h p blocked.1).mp blocked

-- For any actual opening, the effect is an existing row in the completed
-- space. Its dependence on the target is independent of existence.
def Effect (F : C → C → C) (a x : C) (p : C) := B (F a x) p != B x p
theorem event (cl : Closed B) (F : C → C → C) (a x : C) :
    ∃ z, ∀ p, B z p = Effect B F a x p := cl (F a x) x

theorem uniform (cl : Closed B) (F : C → C → C) {a x : C} (hit : B a x = true) :
    (∃ z, Shift B F a z) ↔
      ∀ t, B a t = true → Effect B F a t = Effect B F a x := by
  constructor
  · rintro ⟨z,h⟩ t ht
    funext p
    unfold Effect
    rw [h t ht p,h x hit p]
    cases B t p <;> cases B x p <;> cases B z p <;> rfl
  · intro h
    obtain ⟨z,hz⟩ := event B cl F a x
    refine ⟨z,?_⟩
    intro t ht p
    rw [hz,← h t ht,Effect]
    cases B t p <;> cases B (F a t) p <;> rfl


-- The shears here are relabelings of the comparison table. They are
-- never presumed to be the physical writes.
def Shears (T : C → C → C) :=
  (∀ d v, T d (T d v) = v) ∧
  (∀ d v, B v d = false → T d v = v) ∧
  (∀ d v w, B (T d v) (T d w) = B v w) ∧
  (∀ d v, B v d = true → B v (T d v) = true)

theorem rename (F T : C → C → C) (h : Shears B T) {a p d : C}
    (fix : B a d = false) (nat : Capacity.respects F (T d))
    (blk : Blocks B F a p) : Blocks B F a (T d p) := by
  obtain ⟨ne,x,hit,xp,lost⟩ := blk
  have fa := h.2.1 d a fix
  have neq : T d p ≠ a := by
    intro eq
    apply ne
    exact (h.1 d p).symm.trans ((congrArg (T d) eq).trans fa)
  have hx := h.2.2.1 d a x
  have hy := h.2.2.1 d (F a x) p
  rw [fa] at hx
  rw [← nat,fa] at hy
  exact ⟨neq,T d x,hx.trans hit,(h.2.2.1 d x p).trans xp,hy.trans lost⟩

theorem forcedActor (alt : ∀ v, B v v = false)
    (F T : C → C → C) (h : Shears B T) {a z : C}
    (nat : ∀ d, B a d = false → Capacity.respects F (T d))
    (rep : Represents B F a z) : Covers B F a a := by
  intro p blk
  cases e : B a p with
  | true => rfl
  | false =>
    have zp := (rep p blk.1).mp blk
    have tz := h.2.2.2 p z zp
    have ne : T p z ≠ a := by
      intro bad
      have za := (h.1 p z).symm.trans ((congrArg (T p) bad).trans (h.2.1 p a e))
      rw [za,e] at zp
      contradiction
    have bl := rename B F T h e (nat p e) ((rep _ ne).mpr tz)
    rw [h.1] at bl
    have bad := (rep z bl.1).mp bl
    rw [alt] at bad
    contradiction

theorem collapse (sym : ∀ q p, B q p = B p q) (alt : ∀ q, B q q = false)
    (cl : Closed B) (F T : C → C → C) (h : Shears B T) {a : C}
    (nat : ∀ d, B a d = false → Capacity.respects F (T d))
    (room : ∀ x, B a x = true → Room B a x)
    (moves : ∀ x, B a x = true → B (F a x) ≠ B x) :
    (∃ z, Represents B F a z) ↔ Shift B F a a := by
  constructor
  · rintro ⟨z,rep⟩
    exact rigidity B sym alt cl F room moves (forcedActor B alt F T h nat rep)
  · exact fun law => ⟨a,self B sym alt cl F law⟩


-- This direction uses no binary completion, symmetry group, or motion.
theorem necessary (alt : ∀ q, B q q = false) (F : C → C → C) {a p : C}
    (rep : Represents B F a a) (ap : B a p = true) :
    ∃ x, B a x = true ∧ B x p = true ∧ New B a x (F a x) := by
  have ne : p ≠ a := by intro h; rw [h,alt] at ap; contradiction
  obtain ⟨_,x,h,k,l⟩ := (rep p ne).mpr ap
  exact ⟨x,h,k,lostEnough B ⟨p,by simp [joint,Obelisk.BinarySign.crossing_eq_and,ap,k],l⟩⟩

theorem copyCannot (alt : ∀ q, B q q = false) {a p : C} (ap : B a p = true) :
    ¬ Represents B (Capacity.copy B) a a := by
  intro rep
  obtain ⟨x,h,_,n⟩ := necessary B alt _ rep ap
  exact noBirth B ⟨a,x,h,n⟩

-- No assumption about availability of the output as another initial probe.
def On (S : C → Prop) (F : C → C → C) (a p : C) :=
  p ≠ a ∧ ∃ x, S x ∧ B a x = true ∧ B x p = true ∧ B (F a x) p = false
theorem triangle (alt : ∀ q, B q q = false) (S : C → Prop) (F : C → C → C) (a p : C)
    (law : ∀ x, S x → B a x = true → B (F a x) p = (B x p != B a p)) :
    On B S F a p ↔ B a p = true ∧ ∃ x, S x ∧ B a x = true ∧ B x p = true := by
  constructor
  · rintro ⟨_,x,h,j,k,l⟩
    rw [law x h j,k] at l
    refine ⟨?_,x,h,j,k⟩
    cases g : B a p <;> simp_all
  · rintro ⟨hit,x,h,j,k⟩
    have ne : p ≠ a := by intro u; rw [u,alt] at hit; contradiction
    exact ⟨ne,x,h,j,k,by rw [law x h j,k,hit]; rfl⟩

-- Directly test a single retained record and a binary supplement.
theorem price {U V : Type} (r : Bool → U) (same : r false = r true)
    (f : Bool → V) :
    Capacity.Recover (fun i => (r i,f i)) id ↔ f false ≠ f true := by
  unfold Capacity.Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun h e => Bool.noConfusion (h false true (Prod.ext same e))
  · intro e i j h
    have t : f i = f j := congrArg Prod.snd h
    cases i <;> cases j <;> simp_all

-- General exact test for an indispensable contact. All sensors except the
-- selected contact may be supplied. The complete panel is always adequate
-- when the target factors through the answers on that panel.
theorem essential {X I Y : Type} (read : X → I → Bool) (target : X → Y)
    (panel : I → Prop) {x y : X} (diff : target x ≠ target y)
    (eq : ∀ i, panel i → read x i = read y i) :
    ¬ Capacity.Recover (fun w (i : {j // panel j}) => read w i.val) target := by
  unfold Capacity.Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact fun h => diff (h x y (funext fun i => eq i.val i.property))

theorem panelExact {X I Y : Type} (read : X → I → Bool) (target : X → Y)
    (index : I → Prop) (ok : ∀ x y, (∀ i, index i → read x i = read y i) → target x = target y)
    (rivals : ∀ i, index i → ∃ x y, target x ≠ target y ∧ ∀ j, j ≠ i → read x j = read y j)
    (panel : I → Prop) :
    Capacity.Recover (fun w (i : {j // panel j}) => read w i.val) target ↔
      ∀ i, index i → panel i := by
  unfold Capacity.Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h i k
    apply Classical.byContradiction
    intro missing
    obtain ⟨x,y,ne,all⟩ := rivals i k
    exact ne (h x y (funext fun j => all j.val (fun e => missing (e ▸ j.property))))
  · exact fun h x y e => ok x y (fun i k => congrFun e ⟨i,h i k⟩)

-- Exact arbitrary-supplement bound for a chart with 10 free residual bits.
-- The chart is independently checked on every subset in audit.py.
abbrev Tail := Fin 10 → Bool
abbrev Direct := Fin 4 → Bool
theorem chartCost {U : Type} (f : Direct × Tail → U) :
    Capacity.Recover (fun s => (s.1,f s)) (fun s => s.2) ↔
      ∀ d : Direct, Function.Injective (fun u => f (d,u)) := by
  unfold Capacity.Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun h d u v eq => h (d,u) (d,v) (Prod.ext rfl eq)
  · rintro h ⟨d,u⟩ ⟨e,v⟩ same
    have de : d = e := congrArg Prod.fst same
    subst e
    exact h d (congrArg Prod.snd same)

-- Concrete copying obstruction, including the omitted diagonal.
def lostCopy (p : Nat) := p != 1 && (List.range 16).any fun x =>
  Capacity.paired 1 x && Capacity.paired x p && !Capacity.paired 1 p
theorem obstruction :
    (lostCopy 5 && lostCopy 8 && lostCopy 13) = true ∧
    ((List.range 16).any fun z =>
      Capacity.paired z 5 && Capacity.paired z 8 && Capacity.paired z 13) = false := by
  decide +kernel

def shared (l : List Nat) (u v : Nat) :=
  l.any fun x => positive u x && positive x v
def enough (l : List Nat) :=
  l.all fun u => l.all fun v => !positive u v || shared l u v
theorem repairA :
    positive 4 128 = true ∧ shared start 4 128 = false ∧
    enough start = false ∧ enough (21 :: start) = true ∧
    enough (start.set 6 70) = false ∧ enough (start.set 2 64) = true := by
  decide +kernel


-- Generate the necessary test permutations directly from row completion.
def Permutes (g : C → C) := (∀ v, g (g v) = v) ∧ ∀ v w, B (g v) (g w) = B v w
def Neutral (F : C → C → C) (a : C) :=
  ∀ g, Permutes B g → g a = a → Capacity.respects F g

theorem makeShears (sym : ∀ q p, B q p = B p q) (alt : ∀ q, B q q = false)
    (cl : Closed B) (sep : ∀ u v, B u = B v → u = v) :
    ∃ T, Shears B T := by
  let T (d v : C) := if B v d then Classical.choose (cl v d) else v
  have act (d v w : C) : B (T d v) w = (B v w != (B v d && B d w)) := by
    unfold T
    split
    · rename_i h
      simpa [h] using Classical.choose_spec (cl v d) w
    · rename_i h
      simp [h]
  refine ⟨T,?_,?_,?_,?_⟩
  · intro d v
    apply sep
    funext w
    rw [act,act,act,alt]
    cases B v w <;> cases B v d <;> cases B d w <;> rfl
  · intro d v h
    simp [T,h]
  · intro d v w
    rw [act,sym v (T d w),act,sym d (T d w),act,alt,sym w v,sym d v]
    cases B v w <;> cases B v d <;> cases B w d <;> rfl
  · intro d v h
    rw [sym,act,alt,h,sym d v,h]
    rfl

theorem fromTable (sym : ∀ q p, B q p = B p q) (alt : ∀ q, B q q = false)
    (cl : Closed B) (sep : ∀ u v, B u = B v → u = v)
    (F : C → C → C) {a : C} (neutral : Neutral B F a)
    (room : ∀ x, B a x = true → Room B a x)
    (moves : ∀ x, B a x = true → B (F a x) ≠ B x) :
    (∃ z, Represents B F a z) ↔ Shift B F a a := by
  obtain ⟨T,h⟩ := makeShears B sym alt cl sep
  exact collapse B sym alt cl F T h
    (fun d e => neutral (T d) ⟨h.1 d,h.2.2.1 d⟩ (h.2.1 d a e)) room moves

-- Directly realize the blocking test by an attempted second write.
theorem mechanism (sym : ∀ q p, B q p = B p q)
    (F : C → C → C) (m : motion B F) {a x p : C}
    (law : Shift B F a a) (ax : F a x ≠ x) (px : F p x ≠ x) :
    F p (F a x) = F a x ↔ F a p ≠ p := by
  have hit := (m a x).mp ax
  have seen := (sym x p).trans ((m p x).mp px)
  have back : F p (F a x) = F a x ↔ ¬ (F p (F a x) ≠ F a x) :=
    ⟨fun eq ne => ne eq,fun k => Classical.byContradiction k⟩
  rw [back, m p (F a x), m a p, sym p (F a x), law x hit p, seen]
  cases B a p <;> decide


-- Actor mask 1. Rivals exclude 0 and 1. A word is any finite parity
-- query on these rivals, allowing repetitions and the empty word.
abbrev Rival := {p : Nat // p ∈ Generation.rivals}
abbrev Word := List Rival
def parity (f : Rival → Bool) (l : Word) := l.foldr (fun p b => f p != b) false
def test (z : Nat) (p : Rival) := Capacity.paired z p.val
def direct (l : Word) (z : Fin 16) := parity (test z.val) l
def basis (i : Nat) : Word :=
  (if i.testBit 0 then [⟨3,by decide⟩] else []) ++
  (if i.testBit 0 != i.testBit 1 then [⟨2,by decide⟩] else []) ++
  (if i.testBit 2 then [⟨4,by decide⟩] else []) ++
  (if i.testBit 3 then [⟨8,by decide⟩] else [])
def fit (u v w t : Bool) : Fin 16 :=
  ⟨(if v then 1 else 0) + (if u != v then 2 else 0) +
   (if t then 4 else 0) + (if w then 8 else 0),by
    cases u <;> cases v <;> cases w <;> cases t <;> decide⟩
def candidate (f : Rival → Bool) :=
  fit (f ⟨3,by decide⟩) (f ⟨2,by decide⟩) (f ⟨4,by decide⟩) (f ⟨8,by decide⟩)

theorem spanCheck : (Generation.rivals.all fun i => (List.range 16).all fun z =>
    parity (test z) (basis i) == Capacity.paired z i) = true := by decide +kernel
theorem fitCheck : ∀ u v w t : Bool,
    Capacity.paired (fit u v w t).val 3 = u ∧ Capacity.paired (fit u v w t).val 2 = v ∧
    Capacity.paired (fit u v w t).val 4 = w ∧ Capacity.paired (fit u v w t).val 8 = t := by
  decide +kernel

theorem onBasis (f : Rival → Bool) (i : Nat) :
    parity f (basis i) = parity (test (candidate f).val) (basis i) := by
  have h := fitCheck (f ⟨3,by decide⟩) (f ⟨2,by decide⟩) (f ⟨4,by decide⟩) (f ⟨8,by decide⟩)
  unfold parity basis candidate test
  split <;> split <;> split <;> split <;>
    simp only [List.nil_append,List.cons_append,List.foldr_cons,List.foldr_nil,
      h.1,h.2.1,h.2.2.1,h.2.2.2]

-- The converse builds the charge explicitly from four independent rivals.
theorem representation (f : Rival → Bool) :
    Capacity.Recover direct (parity f) ↔ ∃ z : Fin 16, f = test z.val := by
  unfold Capacity.Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro constant
    refine ⟨candidate f,?_⟩
    funext i
    have eq : direct [i] = direct (basis i.val) := by
      funext z
      have h := eq_of_beq (List.all_eq_true.mp
        (List.all_eq_true.mp spanCheck _ i.property) z.val (List.mem_range.mpr z.isLt))
      simpa [direct,parity,test] using h.symm
    have h := (constant _ _ eq).trans (onBasis f i.val)
    rw [← show parity (test (candidate f).val) [i] =
        parity (test (candidate f).val) (basis i.val) from congrFun eq (candidate f)] at h
    simpa [parity] using h
  · rintro ⟨z,rfl⟩ l r eq
    exact congrFun eq z

def copyAnswer (p : Rival) := lostCopy p.val
def triple : Word := [⟨5,by decide⟩,⟨8,by decide⟩,⟨13,by decide⟩]
theorem witness : direct [] = direct triple ∧ parity copyAnswer [] ≠ parity copyAnswer triple := by
  constructor
  · funext z
    have h : ∀ v : Fin 16, direct [] v = direct triple v := by decide +kernel
    exact h z
  · decide +kernel

theorem chargeFailure : ¬ Capacity.Recover direct (parity copyAnswer) := by
  unfold Capacity.Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact fun h => witness.2 (h [] triple witness.1)

def oddWord := parity (fun _ => true)
theorem complement (i : Rival) : copyAnswer i = !(test 1 i) := by
  have h : (Generation.rivals.all fun p => lostCopy p == !(Capacity.paired 1 p)) = true := by
    decide +kernel
  exact eq_of_beq (List.all_eq_true.mp h _ i.property)

theorem decode (w : Word) : parity copyAnswer w = (oddWord w != direct w 1) := by
  induction w with
  | nil => rfl
  | cons p w ih =>
    change (copyAnswer p != parity copyAnswer w) =
      ((true != oddWord w) != (test 1 p != direct w 1))
    rw [complement,ih]
    cases test 1 p <;> cases oddWord w <;> cases direct w 1 <;> rfl

theorem oneBit : Capacity.Recover (fun w => (direct w,oddWord w)) (parity copyAnswer) := by
  unfold Capacity.Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro x y h
  have v : direct x = direct y := congrArg Prod.fst h
  have u : oddWord x = oddWord y := congrArg Prod.snd h
  rw [decode,decode,u,v]

theorem minimum {U : Type} (m : Word → U) :
    Capacity.Recover (fun w => (direct w,m w)) (parity copyAnswer) ↔
      ∀ x y, direct x = direct y → m x = m y → oddWord x = oddWord y := by
  unfold Capacity.Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h x y same aux
    have ans := h x y (Prod.ext same aux)
    rw [decode,decode,same] at ans
    revert ans
    cases oddWord x <;> cases oddWord y <;> cases direct y 1 <;> decide
  · intro h x y eq
    have same : direct x = direct y := congrArg Prod.fst eq
    rw [decode,decode,h x y same (congrArg Prod.snd eq),same]


-- One extra alternating pair represents the complement. This preserves
-- all original pair comparisons while splitting a former linear dependency.
abbrev Lift (X : Type) := X × Bool × Bool
def lifted (u v : Lift C) : Bool :=
  ((B u.1 v.1 != Obelisk.BinarySign.crossing u.2.1 v.2.2) !=
     Obelisk.BinarySign.crossing u.2.2 v.2.1)
def old (v : C) : Lift C := (v,true,false)
def shadow (v : C) : Lift C := (v,false,true)
theorem extraPair (u v : C) :
    lifted B (old u) (old v) = B u v ∧
    lifted B (shadow u) (old v) = !(B u v) := by
  simp only [lifted,old,shadow,Obelisk.BinarySign.crossing_eq_and]
  cases B u v <;> decide

-- Any completion preserving the original responses has this obstruction.
-- The closure allows arbitrary additions, even ones on silent contacts.
inductive Generated (S : C → Prop) : C → Prop
  | atom {v : C} : S v → Generated S v
  | add {u v z : C} : Generated S u → Generated S v →
      (∀ t, B z t = (B u t != B v t)) → Generated S z

def vanishes (p r s v : C) := ((B v p != B v r) != B v s) = false
theorem spanInvariant (S : C → Prop) (p r s : C)
    (init : ∀ v, S v → vanishes B p r s v)
    {z : C} (gen : Generated B S z) : vanishes B p r s z := by
  induction gen with
  | atom h => exact init _ h
  | @add u v z _ _ h ih jh =>
    unfold vanishes at *
    rw [h,h,h]
    revert ih jh
    cases B u p <;> cases B u r <;> cases B u s <;>
      cases B v p <;> cases B v r <;> cases B v s <;> decide

theorem cannotGenerate (S : C → Prop) (p r s : C)
    (init : ∀ v, S v → vanishes B p r s v) {z : C}
    (hp : B z p = true) (hr : B z r = true) (hs : B z s = true) :
    ¬ Generated B S z := by
  intro gen
  have bad := spanInvariant B S p r s init gen
  unfold vanishes at bad
  rw [hp,hr,hs] at bad
  contradiction

-- Forced Gram matrix on labels 2,3,4,8,6 and a proposed representative of 1.
def mult (rows : List Nat) (x : Nat) :=
  (List.range 6).foldl (fun r i => if x.testBit i then r ^^^ rows.getD i 0 else r) 0
def gram := [2,17,40,52,10,12]
def inv := [46,1,49,17,44,21]
theorem gramSource :
    (let l := [2,3,4,8,6]
     (l.map fun u => (l.map (Capacity.paired u)) ++ [lostCopy u]) ++
       [(l.map lostCopy) ++ [false]]) =
    (gram.map fun r => (List.range 6).map (fun i => r.testBit i)) := by decide +kernel
theorem inverseGram : ((List.range 64).all fun x => mult inv (mult gram x) == x) = true := by
  decide +kernel
theorem sixRequired :
    Capacity.Recover (fun x : Fin 64 => mult gram x.val) (fun x => x.val) := by
  unfold Capacity.Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  have h (x : Fin 64) : mult inv (mult gram x.val) = x.val :=
    eq_of_beq (List.all_eq_true.mp inverseGram x.val (List.mem_range.mpr x.isLt))
  exact fun x y e => (h x).symm.trans ((congrArg (mult inv) e).trans (h y))

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms realizes
#print axioms self
#print axioms restore
#print axioms rigidity
#print axioms equivalence
#print axioms event
#print axioms uniform
#print axioms rename
#print axioms forcedActor
#print axioms collapse
#print axioms necessary
#print axioms copyCannot
#print axioms triangle
#print axioms price
#print axioms essential
#print axioms panelExact
#print axioms chartCost
#print axioms obstruction
#print axioms repairA
#print axioms makeShears
#print axioms fromTable
#print axioms mechanism
#print axioms spanCheck
#print axioms fitCheck
#print axioms onBasis
#print axioms representation
#print axioms witness
#print axioms chargeFailure
#print axioms complement
#print axioms decode
#print axioms oneBit
#print axioms minimum
#print axioms extraPair
#print axioms spanInvariant
#print axioms cannotGenerate
#print axioms gramSource
#print axioms inverseGram
#print axioms sixRequired
end Blocking
