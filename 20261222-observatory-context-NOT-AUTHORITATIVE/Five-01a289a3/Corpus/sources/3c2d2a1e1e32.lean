import ObeliskV6.Bridges.TwoBoundaryReadings

/-! The choice here is the field and history comparison experiments, retaining the supplied order reading. -/

namespace ObeliskV6.Bridges.ExchangeSelectors
open Obelisk.Readings.ClosureMemory
open Obelisk.Readings.PortRecovery (V xor F)
open ObeliskV6.Bridges.QuaternionFourClass
open ObeliskV6.Bridges.GluingRecovery
open ObeliskV6.Bridges.CosetTransport
/-! A comparison of the two orders, realized using only the original
letters. Existence is derived from reuse. We keep every representative
of the same operation and every ordered pair of distinct letters. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace React
open Joint Return Privilege Auxiliary
variable {m : Machine} {x y z : X} {d u v : Path} {i j k : Key}
set_option maxHeartbeats 6000000

abbrev act (m : Machine) (w : Path) (x : X) := Joint.actual m x w
def Swap (m : Machine) (i j : Key) (d : Path) :=
  i ≠ j ∧ ∀ y, act m d (step m j (step m i y)) = step m i (step m j y)

theorem onto (r : Reuse m x) (y z : X) : ∃ w, act m w y = z := by
  rcases some_pass (reusable (unif r) y) with h|h|h
  · exact orbit_full (by unfold perm; decide) h z
  · exact orbit_full (by unfold perm; decide) h z
  · exact orbit_full (by unfold perm; decide) h z

theorem letterOn (m : Machine) (i : Key) (y : X) : ∃ z, step m i z = y := by
  rcases (by decide : ∀ a : Key, a = 0 ∨ a = 1 ∨ a = 2) i with rfl|rfl|rfl
  · exact m.p.2.2 _
  · exact m.q.2.2 _
  · exact m.r.2.2 _

theorem wordOn (m : Machine) (d : Path) (y : X) : ∃ z, act m d z = y := by
  induction d generalizing y with
  | nil => exact ⟨y,rfl⟩
  | cons a w ih =>
    obtain ⟨s,rfl⟩ := letterOn m a y
    obtain ⟨t,rfl⟩ := ih s
    exact ⟨t,rfl⟩

theorem exists_swap (r : Reuse m x) (h : i ≠ j) : ∃ d, Swap m i j d := by
  obtain ⟨w,e⟩ := onto r (step m j (step m i x)) (step m i (step m j x))
  refine ⟨w,h,fun y => ?_⟩
  have a := unif r (w ++ [j,i]) [i,j] x (by rw [at_append]; exact e) y
  rw [at_append] at a
  exact a

theorem unique (p : Swap m i j u) (q : Swap m i j v) (y : X) :
    act m u y = act m v y := by
  obtain ⟨s,rfl⟩ := letterOn m j y
  obtain ⟨t,rfl⟩ := letterOn m i s
  exact (p.2 _).trans (q.2 _).symm

theorem free (h : Swap m i j d) (y : X) : act m d y ≠ y := by
  obtain ⟨s,rfl⟩ := letterOn m j y
  obtain ⟨t,rfl⟩ := letterOn m i s
  rw [h.2]
  obtain ⟨k,g⟩ := (by unfold perm; decide : ∀ a b : Key, a ≠ b → ∃ c, perm a b c) i j h.1
  exact order m g t

theorem visible (m : Machine) (a : Key) (y : X) :
    (step m a y).1 = xor y.1 (if a = 0 then 1 else if a = 1 then 2 else 3) := by
  rcases (by decide : ∀ b : Key, b = 0 ∨ b = 1 ∨ b = 2) a with rfl|rfl|rfl
  · exact m.p.1 _
  · exact m.q.1 _
  · exact m.r.1 _

theorem hidden (h : Swap m i j d) (y : X) : (act m d y).1 = y.1 := by
  obtain ⟨s,rfl⟩ := letterOn m j y
  obtain ⟨t,rfl⟩ := letterOn m i s
  rw [h.2,visible,visible,visible,visible]
  exact (by decide : ∀ a b c : V, xor (xor a b) c = xor (xor a c) b) _ _ _

def change (d : Path) : Path → Path
  | [] => []
  | a::w => d ++ (a :: change d w)
def Works (m : Machine) (x : X) (d : Path) :=
  Reads (Joint.actual m x) (fun w => act m (change d w) x)

theorem next (m : Machine) (d : Path) (a : Key) (w : Path) (x : X) :
    act m (change d (a::w)) x = act m d (step m a (act m (change d w) x)) := by
  rw [change]; exact at_append _ _ _ _

theorem obstruction (h : Swap m i j d) (a b c : Key)
    (e : step m a x = step m b (step m c x)) :
    act m (change d [a]) x ≠ act m (change d [b,c]) x := by
  rw [next,next,next,change]
  change act m d (step m a x) ≠ act m d (step m b (act m d (step m c x)))
  rw [e]
  exact fun f => free h _ ((inj m b _ _ (Back.injective_word m d _ _ f)).symm)

theorem necessary (r : Reuse m x) (h : Swap m i j d) (ok : Works m x d) : m.Regular := by
  have bad (a b c : Key) (e : step m a x = step m b (step m c x)) : False :=
    obstruction h a b c e ((fibres _ _).mp ok [a] [b,c] e)
  have all (a b c : Key) : Pass m x a b c :=
    (decode _ _ _ _).mpr ⟨bad a b c,bad a c b⟩
  exact (classification r).2.1.mp ⟨all _ _ _,all _ _ _,all _ _ _⟩

end React

/-! The endpoint transformation, when it exists, is a uniquely determined
involution. The extra parity coordinate is derived from regularity. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace React
open Joint Return Privilege Auxiliary
variable {m : Machine} {x y z : X} {d u v : Path} {i j k : Key}
set_option maxHeartbeats 6000000

def shear (g : G) := if aa g = 1 then gmul (4 : G) g else g

theorem label (ok : m.Test) (h : Swap m i j d) : home d = (4 : G) := by
  have a := (same m ok (0,0) (d ++ [j,i]) [i,j]).mp (by rw [at_append]; exact h.2 _)
  rw [(Joint.append false (wired false) _ _).1] at a
  exact (by decide +kernel : ∀ i j : Key, i ≠ j → ∀ g,
    gmul g (home [j,i]) = home [i,j] → g = (4 : G)) i j h.1 _ a

theorem action (ok : m.Test) (h : Swap m i j d) (w : Path) :
    home (change d w) = shear (home w) := by
  induction w with
  | nil => rfl
  | cons a w ih =>
    rw [change,(Joint.append false (wired false) _ _).1,label ok h,home,ih,home]
    exact (by decide +kernel : ∀ i : Key, ∀ g : G,
      gmul (4 : G) (gmul (mark i) (shear g)) = shear (gmul (mark i) g)) _ _

theorem works_iff (r : Reuse m x) (h : Swap m i j d) : Works m x d ↔ m.Regular := by
  refine ⟨necessary r h,fun reg => (fibres _ _).mpr ?_⟩
  have ok := m.regular_iff.mpr reg
  intro u v e
  apply (same m ok x _ _).mpr
  rw [action ok h,action ok h,(same m ok x u v).mp e]

def Implements (m : Machine) (x : X) (d : Path) (f : Move) :=
  f x = x ∧ ∀ a y, f (step m a y) = act m d (step m a (f y))

theorem run_switch {f : Move} (p : Implements m x d f) (w : Path) :
    f (act m w x) = act m (change d w) x := by
  induction w with
  | nil => exact p.1
  | cons a w ih =>
    rw [next,← ih]
    exact p.2 _ _

theorem switch_iff (r : Reuse m x) (h : Swap m i j d) :
    (∃ f, Implements m x d f) ↔ m.Regular := by
  constructor
  · rintro ⟨f,p⟩
    apply necessary r h
    exact (fibres _ _).mpr fun u v e => (run_switch p u).symm.trans
      ((congrArg f e).trans (run_switch p v))
  · intro reg
    obtain ⟨dec,t⟩ := (works_iff r h).mpr reg
    let f : Move := fun y => dec ⟨y,onto r x y⟩
    have eval (w) : f (act m w x) = act m (change d w) x := t w
    refine ⟨f,eval [],fun a y => ?_⟩
    obtain ⟨w,rfl⟩ := onto r x y
    rw [eval,← next]
    exact eval (a::w)

theorem rigidity (r : Reuse m x) (h : Swap m i j d) {f : Move} (p : Implements m x d f) :
    (∀ y, f (f y) = y) ∧ (∀ g, Implements m x d g → g = f) ∧
    (∀ y, (f y).1 = y.1) ∧ (∀ a, f (step m a x) ≠ step m a x) := by
  have ok := m.regular_iff.mpr ((switch_iff r h).mp ⟨_,p⟩)
  refine ⟨fun y => ?_,fun g b => ?_,fun y => ?_,fun a => ?_⟩
  · obtain ⟨w,rfl⟩ := onto r x y
    rw [run_switch p,run_switch p]
    apply (same m ok x _ _).mpr
    rw [action ok h,action ok h]
    exact (by decide +kernel : ∀ g, shear (shear g) = g) _
  · funext y
    obtain ⟨w,rfl⟩ := onto r x y
    rw [run_switch p,run_switch b]
  · obtain ⟨w,rfl⟩ := onto r x y
    induction w with
    | nil => exact congrArg Prod.fst p.1
    | cons a w ih =>
      change (f (step m a (act m w x))).1 = (step m a (act m w x)).1
      rw [p.2,hidden h,visible,visible,ih]
  · rw [p.2,p.1]; exact free h _

end React

/-! Paired reachability and cancellation. The two copies can be driven
by a common word. No inverse command is added to the language. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace React
open Joint Return Privilege Auxiliary
variable {m : Machine} {x y z : X} {d u v : Path} {i j k : Key}
set_option maxHeartbeats 6000000

def Pair (m : Machine) (x : X) (d : Path) (a b : X) :=
  ∃ w, act m w x = a ∧ act m (change d w) x = b

theorem forward (a : Key) (p : Pair m x d y z) :
    Pair m x d (step m a y) (act m d (step m a z)) := by
  obtain ⟨w,rfl,rfl⟩ := p
  exact ⟨a::w,rfl,next _ _ _ _ _⟩

theorem same_view (h : Swap m i j d) (p : Pair m x d y z) : z.1 = y.1 := by
  obtain ⟨w,rfl,rfl⟩ := p
  induction w with
  | nil => rfl
  | cons a w ih =>
    change (act m (change d (a::w)) x).1 = (step m a (act m w x)).1
    rw [next,hidden h,visible,visible,ih]

theorem pack_state (x : X) : state (name x) = x := by
  rcases x with ⟨a,b⟩; revert a b; decide

def encode (s : X × X) : Fin 256 := ⟨(name s.1).val + 16*(name s.2).val,by omega⟩
def unpack (n : Fin 256) : X × X :=
  (state ⟨n.val%16,by omega⟩,state ⟨n.val/16,by omega⟩)
theorem unpack_encode (s : X × X) : unpack (encode s) = s := by
  have e (a b : G) : (a.val + 16*b.val)%16 = a.val ∧ (a.val + 16*b.val)/16 = b.val := by omega
  obtain ⟨p,q⟩ := e (name s.1) (name s.2)
  unfold unpack encode
  exact Prod.ext ((congrArg state (Fin.ext p)).trans (pack_state s.1))
    ((congrArg state (Fin.ext q)).trans (pack_state s.2))

theorem backwards (P : X × X → Prop) (f : X × X → X × X)
    (injF : ∀ a b, f a = f b → a = b) (cl : ∀ s, P s → P (f s))
    (s : X × X) (p : P (f s)) : P s := by
  classical
  let code := fun a => encode (f a)
  let l := (List.finRange 256).filter (fun n => decide (P (unpack n)))
  have mem (t) : encode t ∈ l ↔ P t := by simp [l,unpack_encode]
  have un (n : Fin 256) : encode (unpack n) = n :=
    (by decide +kernel : ∀ j, encode (unpack j) = j) n
  have nd : l.Nodup := List.Pairwise.filter _ (List.nodup_finRange 256)
  have good : (l.map (fun n => code (unpack n))).Nodup := by
    apply List.pairwise_map.mpr
    refine List.Pairwise.imp (fun {a b} ne eq => ne ?_) nd
    have e := injF _ _ ((unpack_encode _).symm.trans
      ((congrArg unpack eq).trans (unpack_encode _)))
    exact (un a).symm.trans ((congrArg encode e).trans (un b))
  by_cases t : code s ∈ l.map (fun n => code (unpack n))
  · obtain ⟨n,u,v⟩ := List.mem_map.mp t
    have eq := injF _ _ ((unpack_encode _).symm.trans
      ((congrArg unpack v).trans (unpack_encode _)))
    rw [← eq]; exact of_decide_eq_true (List.mem_filter.mp u).2
  · have sub : code s :: l.map (fun n => code (unpack n)) ⊆ l := by
      intro n u
      rcases List.mem_cons.mp u with rfl|a
      · exact (mem _).mpr p
      obtain ⟨j,v,rfl⟩ := List.mem_map.mp a
      exact (mem _).mpr (cl _ (of_decide_eq_true (List.mem_filter.mp v).2))
    have lt := (List.nodup_cons.mpr ⟨t,good⟩).length_le_of_subset sub
    rw [List.length_cons,List.length_map] at lt
    omega

theorem cancel_step (a : Key) :
    Pair m x d (step m a y) (act m d (step m a z)) ↔ Pair m x d y z := by
  refine ⟨?_,forward a⟩
  apply backwards (fun s => Pair m x d s.1 s.2)
    (fun s => (step m a s.1,act m d (step m a s.2))) _ (fun _ => forward a) (y,z)
  intro u v e
  exact Prod.ext (inj m a _ _ (congrArg Prod.fst e))
    (inj m a _ _ (Back.injective_word m d _ _ (congrArg Prod.snd e)))

end React

/-! A short collision makes the extra move independently available over
every original endpoint. This costs two choices if it is a central
involution and all four hidden values otherwise. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace React
open Joint Return Privilege Auxiliary
variable {m : Machine} {x y z : X} {d u v : Path} {i j k : Key}
set_option synthInstance.maxSize 4096
set_option maxHeartbeats 6000000

def CentralTwo (m : Machine) (d : Path) :=
  (∀ y, act m d (act m d y) = y) ∧
  ∀ a y, act m d (step m a y) = step m a (act m d y)

theorem short (r : Reuse m x) (bad : ¬m.Regular) :
    ∃ a b c, ∀ y, step m a y = step m b (step m c y) := by
  apply Classical.byContradiction
  intro no
  have miss (a b c : Key) (e : step m a x = step m b (step m c x)) : False :=
    no ⟨a,b,c,unif r [a] [b,c] x e⟩
  have pass (a b c : Key) : Pass m x a b c :=
    (decode _ _ _ _).mpr ⟨miss a b c,miss a c b⟩
  exact bad ((classification r).2.1.mp ⟨pass _ _ _,pass _ _ _,pass _ _ _⟩)

theorem independent (r : Reuse m x) (bad : ¬m.Regular) (y z : X) :
    Pair m x d y (act m d z) ↔ Pair m x d y z := by
  obtain ⟨a,b,c,e⟩ := short r bad
  obtain ⟨s,rfl⟩ := letterOn m c y
  obtain ⟨t,rfl⟩ := letterOn m c z
  rw [cancel_step c,← cancel_step (m := m) (x := x) (d := d) (y := s) (z := t) a,e,e,cancel_step b]

theorem together (r : Reuse m x) (bad : ¬m.Regular) (w : Path) (y z : X) :
    Pair m x d (act m w y) (act m w z) ↔ Pair m x d y z := by
  induction w with
  | nil => rfl
  | cons a w ih =>
    change Pair m x d (step m a (act m w y)) (step m a (act m w z)) ↔ _
    rw [← independent r bad,cancel_step,ih]

theorem diagonal (r : Reuse m x) (bad : ¬m.Regular) (d : Path) (y : X) :
    Pair m x d y y := by
  obtain ⟨w,rfl⟩ := onto r x y
  exact (together r bad w _ _).mpr ⟨[],rfl,rfl⟩

theorem thin (r : Reuse m x) (bad : ¬m.Regular) (c : CentralTwo m d) (y z : X) :
    Pair m x d y z ↔ z = y ∨ z = act m d y := by
  constructor
  · rintro ⟨w,rfl,rfl⟩
    induction w with
    | nil => exact Or.inl rfl
    | cons a w ih =>
      change act m (change d (a::w)) x = step m a (act m w x) ∨
        act m (change d (a::w)) x = act m d (step m a (act m w x))
      rw [next]
      rcases ih with e|e
      · exact Or.inr (by rw [e])
      · exact Or.inl (by rw [e,← c.2,c.1])
  · rintro (rfl|rfl)
    · exact diagonal r bad _ _
    · exact (independent r bad _ _).mpr (diagonal r bad _ _)

theorem forced_two (r : Reuse m x) (bad : ¬m.Regular) (h : Swap m i j d)
    (limit : ∀ y z, Pair m x d y z → z = y ∨ z = act m d y) : CentralTwo m d := by
  have pair (y) := (independent (d := d) r bad y y).mpr (diagonal r bad _ _)
  constructor
  · intro y
    exact (limit _ _ ((independent r bad _ _).mpr (pair y))).resolve_right (free h _)
  · intro a y
    have p : Pair m x d (step m a y) (step m a (act m d y)) :=
      (together r bad [a] _ _).mpr (pair y)
    exact ((limit _ _ p).resolve_left (fun e => free h _ (inj m a _ _ e))).symm

theorem fill (r : Reuse m x) (bad : ¬m.Regular) (h : Swap m i j d)
    (p : Pair m x d y z) (l : z ≠ y) (k : z ≠ act m d y) (u : X) (e : u.1 = y.1) :
    Pair m x d y u := by
  have a := diagonal r bad d y
  have b := (independent r bad _ _).mpr a
  have cover (s : X) (es : s.1 = y.1) (n : ¬ Pair m x d y s) (q : X)
      (eq : q.1 = y.1) (m0 : ¬ Pair m x d y q) : s = q := by
    have ds : s ≠ y ∧ s ≠ act m d y ∧ s ≠ z := by grind
    have dq : q ≠ y ∧ q ≠ act m d y ∧ q ≠ z := by grind
    have ne := free h y
    have hz := same_view h p
    have hd := hidden h y
    simp only [ne_eq,Prod.ext_iff,es,eq,hz,hd,true_and] at ds dq ne l k ⊢
    exact (by decide +kernel : ∀ a b c s q : V, b ≠ a → c ≠ a → c ≠ b →
      (s ≠ a ∧ s ≠ b ∧ s ≠ c) → (q ≠ a ∧ q ≠ b ∧ q ≠ c) → s = q) _ _ _ _ _ ne l k ds dq
  apply Classical.byContradiction
  intro n
  exact free h u (cover _ ((hidden h u).trans e) (fun o => n ((independent r bad y u).mp o)) u e n)

theorem thick (r : Reuse m x) (bad : ¬m.Regular) (h : Swap m i j d)
    (c : ¬CentralTwo m d) (y z : X) : Pair m x d y z ↔ z.1 = y.1 := by
  refine ⟨same_view h,fun eq => ?_⟩
  have witness : ∃ a b, Pair m x d a b ∧ b ≠ a ∧ b ≠ act m d a := by
    apply Classical.byContradiction
    intro no
    exact c (forced_two r bad h (fun a b p => Classical.byContradiction fun n =>
      no ⟨a,b,p,fun e => n (.inl e),fun e => n (.inr e)⟩))
  obtain ⟨a,b,p,l,k⟩ := witness
  obtain ⟨w,rfl⟩ := onto r y a
  apply (together r bad w _ _).mp
  apply fill r bad h p l k
  clear p l k
  induction w with
  | nil => exact eq
  | cons a w ih =>
    change (step m a (act m w z)).1 = (step m a (act m w y)).1
    rw [visible,visible,ih]

end React

/-! Memory means a sufficient final code for the original and transformed
histories together. The code is arbitrary, with no online or group law.
We also count the extra alphabet when the original record is kept. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace React
open Joint Return Privilege Auxiliary
variable {m : Machine} {x y z : X} {d u v : Path} {i j k : Key}
set_option maxHeartbeats 6000000

def joint (m : Machine) (x : X) (d w : Path) := (act m w x,act m (change d w) x)
def FitsBoth (m : Machine) (x : X) (d : Path) (n : Nat) :=
  ∃ code : Path → Fin n, Reads code (joint m x d)
def Extra (m : Machine) (x : X) (d : Path) (k : Nat) :=
  ∃ tag : Path → Fin k, Reads (fun w => (act m w x,tag w)) (fun w => act m (change d w) x)
def Minimum (P : Nat → Prop) (n : Nat) := P n ∧ ∀ j, P j → n ≤ j
def Exact (m : Machine) (x : X) (d : Path) (k : Nat) :=
  Minimum (FitsBoth m x d) (16*k) ∧ Minimum (Extra m x d) k

theorem pack {n : Nat} (p : Extra m x d n) : FitsBoth m x d (16*n) := by
  obtain ⟨tag,e⟩ := p
  let code := fun w => (⟨(name (act m w x)).val+16*(tag w).val,by omega⟩ : Fin (16*n))
  refine ⟨code,(fibres _ _).mpr fun u v eq => ?_⟩
  have a : name (act m u x) = name (act m v x) ∧ tag u = tag v := by
    simp only [code,Fin.ext_iff] at eq ⊢
    omega
  have sameX := (pack_state _).symm.trans ((congrArg state a.1).trans (pack_state _))
  exact Prod.ext sameX ((fibres _ _).mp e u v (Prod.ext sameX a.2))

theorem lower {n k : Nat} (p : FitsBoth m x d n) (det : X × X → Fin k)
    (sur : ∀ i, ∃ s t, Pair m x d s t ∧ det (s,t) = i) : k ≤ n := by
  obtain ⟨code,dec,ok⟩ := p
  classical
  let read := fun i => if h : ∃ w, code w = i then det (dec ⟨i,h⟩) else det (x,x)
  have h : List.finRange k ⊆ (List.finRange n).map read := by
    intro i _
    obtain ⟨s,t,⟨w,rfl,rfl⟩,rfl⟩ := sur i
    refine List.mem_map.mpr ⟨code w,List.mem_finRange _,?_⟩
    rw [show read (code w) = det (dec ⟨code w,⟨w,rfl⟩⟩) from dite_eq_left (by exact ⟨w,rfl⟩),ok]
    rfl
  simpa only [List.length_map,List.length_finRange] using (List.nodup_finRange k).length_le_of_subset h

theorem exact_of {k : Nat} (p : Extra m x d k)
    (low : ∀ n, FitsBoth m x d n → 16*k ≤ n) : Exact m x d k :=
  ⟨⟨pack p,low⟩,p,fun _ e => by have := low _ (pack e); omega⟩

theorem small (r : Reuse m x) (ok : Works m x d) : Exact m x d 1 := by
  apply exact_of
  · exact ⟨fun _ => 0,(fibres _ _).mpr fun u v e =>
      (fibres _ _).mp ok u v (congrArg Prod.fst e)⟩
  · intro n p
    apply lower p (fun s => name s.1)
    intro a
    obtain ⟨w,e⟩ := onto r x (state a)
    exact ⟨_,_,⟨w,rfl,rfl⟩,by change name (act m w x) = a; rw [e]; exact
      (by decide +kernel : ∀ b : G, name (state b) = b) a⟩

theorem medium (r : Reuse m x) (bad : ¬m.Regular) (h : Swap m i j d)
    (c : CentralTwo m d) : Exact m x d 2 := by
  apply exact_of
  · let tag := fun w => if act m (change d w) x = act m w x then (0 : Fin 2) else 1
    refine ⟨tag,(fibres _ _).mpr fun u v e => ?_⟩
    have a := (thin r bad c _ _).mp ⟨u,rfl,rfl⟩
    have b := (thin r bad c _ _).mp ⟨v,rfl,rfl⟩
    simp only [Prod.mk.injEq,tag] at e
    grind
  · intro n p
    let det := fun s : X × X =>
      (⟨(name s.1).val + (if s.2 = s.1 then 0 else 16),by split <;> omega⟩ : Fin 32)
    apply lower p det
    intro a
    let b : G := ⟨a.val%16,by omega⟩
    have e : name (state b) = b := (by decide +kernel : ∀ j : G, name (state j) = j) b
    by_cases t : a.val < 16
    · refine ⟨_,_,diagonal r bad d (state b),?_⟩
      apply Fin.ext; simp only [det,e,ite_true,b]; omega
    · refine ⟨_,_,(independent r bad _ _).mpr (diagonal r bad d (state b)),?_⟩
      apply Fin.ext; simp only [det,e,ite_eq_right (free h _),b]; omega

theorem large (r : Reuse m x) (bad : ¬m.Regular) (h : Swap m i j d)
    (c : ¬CentralTwo m d) : Exact m x d 4 := by
  apply exact_of
  · refine ⟨fun w => (act m (change d w) x).2,(fibres _ _).mpr fun u v e => ?_⟩
    obtain ⟨f,g⟩ := Prod.mk.inj e
    exact Prod.ext ((same_view h ⟨u,rfl,rfl⟩).trans
      ((congrArg Prod.fst f).trans (same_view h ⟨v,rfl,rfl⟩).symm)) g
  · intro n p
    let det := fun s : X × X => (⟨(name s.1).val + 16*s.2.2.val,by omega⟩ : Fin 64)
    apply lower p det
    intro a
    let b : G := ⟨a.val%16,by omega⟩
    have e : name (state b) = b := (by decide +kernel : ∀ j : G, name (state j) = j) b
    refine ⟨state b,((state b).1,⟨a.val/16,by omega⟩),(thick r bad h c _ _).mpr rfl,?_⟩
    apply Fin.ext; simp only [det,e,b]; omega

theorem costs (r : Reuse m x) (h : Swap m i j d) :
    (m.Regular ∧ Works m x d ∧ Exact m x d 1) ∨
    (¬m.Regular ∧ ¬Works m x d ∧ CentralTwo m d ∧ Exact m x d 2) ∨
    (¬m.Regular ∧ ¬Works m x d ∧ ¬CentralTwo m d ∧ Exact m x d 4) := by
  by_cases a : m.Regular
  · have w := (works_iff r h).mpr a
    exact .inl ⟨a,w,small r w⟩
  have b := mt (works_iff r h).mp a
  by_cases c : CentralTwo m d
  · exact .inr (.inl ⟨a,b,c,medium r a h c⟩)
  · exact .inr (.inr ⟨a,b,c,large r a h c⟩)

end React

/-! Sharpness. The second asymmetric control uses the generalized
quaternion group of order sixteen. The visible bits record the two
exponents modulo two. The hidden slot holds the high rotation bits. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace React
open Joint Return Privilege Auxiliary
variable {m : Machine} {x y z : X} {d u v : Path} {i j k : Key}
set_option maxHeartbeats 6000000

set_option maxHeartbeats 18000000
set_option synthInstance.maxSize 4096
local instance allX (p : X → Prop) [DecidablePred p] : Decidable (∀ x, p x) :=
  decidable_of_iff (∀ i j, p (i,j)) ⟨fun h x => h x.1 x.2, fun h i j => h (i,j)⟩
local instance exX (p : X → Prop) [DecidablePred p] : Decidable (∃ x, p x) :=
  decidable_of_iff (∃ i j, p (i,j)) ⟨fun ⟨i,j,h⟩ => ⟨(i,j),h⟩,fun ⟨p,h⟩ => ⟨p.1,p.2,h⟩⟩

namespace Long
def rot (a : X) := a.1.val%2 + 2*a.2.val
def mul (a b : X) : X :=
  let p := a.1.val / 2
  let q := b.1.val / 2
  let n := (rot a + (if p = 0 then rot b else 8-rot b) + 4*p*q)%8
  (⟨n%2 + 2*((p+q)%2),by omega⟩,⟨n/2,by omega⟩)

theorem laws : (∀ a b c, mul (mul a b) c = mul a (mul b c)) ∧
    (∀ a b c, mul a c = mul b c → a = b) := by decide +kernel

def machine : Machine where
  P := mul (1,0)
  Q := mul (2,0)
  R := mul (3,0)
  p := by unfold Covers; decide +kernel
  q := by unfold Covers; decide +kernel
  r := by unfold Covers; decide +kernel
  repeats := by decide +kernel
  persists := by decide +kernel
  order := by decide +kernel
  pr := by decide +kernel
  qr := by decide +kernel

theorem right (w : Path) (x : X) :
    act machine w x = mul (act machine w (0,0)) x := by
  induction w with
  | nil => exact (by decide +kernel : ∀ y, y = mul (0,0) y) _
  | cons i w ih =>
    change step machine i (act machine w x) = mul (step machine i (act machine w (0,0))) _
    rw [ih]
    exact (by decide +kernel : ∀ i a b,
      step machine i (mul a b) = mul (step machine i a) b) _ _ _

theorem reuse (x : X) : Reuse machine x := by
  apply reusable
  intro u v y e z
  change act machine u y = act machine v y at e
  change act machine u z = act machine v z
  rw [right u y,right v y] at e
  rw [right u z,right v z,laws.2 _ _ _ e]

theorem bad : ¬machine.Regular := by
  intro ok
  have e := (same machine (machine.regular_iff.mpr ok) (0,0) [2] [0,1]).mp (by decide)
  exact (by decide : home [2] ≠ home [0,1]) e

theorem difference : Swap machine 0 1 [0,0] ∧ ¬CentralTwo machine [0,0] := by
  refine ⟨by unfold Swap; decide +kernel,fun c => ?_⟩
  exact (by decide : act machine [0,0] (act machine [0,0] (0,0)) ≠ (0,0)) (c.1 _)
end Long

theorem witnesses (x : X) :
    (Reuse example16 x ∧ Swap example16 0 1 [0,0] ∧ Exact example16 x [0,0] 1) ∧
    (Reuse Control.machine x ∧ Swap Control.machine 0 1 [0,0] ∧
      Exact Control.machine x [0,0] 2) ∧
    (Reuse Long.machine x ∧ Swap Long.machine 0 1 [0,0] ∧
      Exact Long.machine x [0,0] 4) := by
  have a := reuse_test realized x
  have b := reusable Rival.uniform_control x
  have c := Long.reuse x
  have h : Swap example16 0 1 [0,0] := by unfold Swap; decide +kernel
  have l : Swap Control.machine 0 1 [0,0] := by unfold Swap; decide +kernel
  have ct : CentralTwo Control.machine [0,0] := by unfold CentralTwo; decide +kernel
  exact ⟨⟨a,h,small a ((works_iff a h).mpr (example16.regular_iff.mp realized))⟩,
    ⟨b,l,medium b Control.failure.2 l ct⟩,
    c,Long.difference.1,large c Long.bad Long.difference.1 Long.difference.2⟩

end React

/-! Keep every rational shift and phase of the original kit. Applying
the same program after each letter defines a second experiment on the
very same decoration. This construction also runs in the zero bulk. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace React
open Joint Return Privilege Auxiliary
variable {m : Machine} {x y z : X} {d u v : Path} {i j k : Key}
set_option maxHeartbeats 6000000
variable {c : Kit} {t : Bool} {s : Send} {A : Dec}
set_option synthInstance.maxSize 4096

def after (c : Kit) (d : Path) : Kit := fun a => path c (d ++ [a])

theorem path_add (c : Kit) (u v : Path) :
    path c (u ++ v) = ((path c u).1 ^^ (path c v).1,
      composeT (path c u).1 (path c u).2 (path c v).2) := by
  induction u with
  | nil =>
    apply Prod.ext
    · simp [path]
    · funext b q; simp [path,composeT,Rat.zero_add]
  | cons i u ih =>
    simp only [List.cons_append,path,ih,Bool.xor_assoc]
    apply Prod.ext
    · rfl
    · funext b q; simp only [composeT,Bool.xor_assoc,Rat.add_assoc]

theorem same_paths (c : Kit) (d w : Path) : path (after c d) w = path c (change d w) := by
  induction w with
  | nil => rfl
  | cons i w ih =>
    rw [change,show d ++ (i::change d w) = (d ++ [i]) ++ change d w by simp,
      path_add,path,ih]
    rfl

theorem legal_after (tab : Table A (prod t)) (l : Legal A c) (d : Path) :
    Legal A (after c d) := by
  obtain ⟨_,_,_,j⟩ := tab
  have a (w : Path) : Allowed A (path c w).1 (path c w).2 := by
    induction w with
    | nil =>
      change Allowed A false (fun _ _ => 0)
      intro s g h
      refine ⟨0,?_⟩
      unfold delta; rw [Bool.xor_false]; grind
    | cons i w ih => exact (j _ _ _ _ (l i) ih).1
  exact fun i => a (d ++ [i])

theorem equiv_after (c : Kit) (d u v : Path) :
    Equivalent (after c d) u v ↔ Equivalent c (change d u) (change d v) := by
  unfold Equivalent; rw [same_paths,same_paths]

theorem sign (r : Reuse m x) (h : Swap m i j d)
    (p : Models c t s) (b : CommonBit m x c) : away t s d = 2 := by
  have eq := ((shares_iff r p).mp b).2 (d ++ [j,i]) [i,j] (by rw [at_append]; exact h.2 x)
  have e := (p _ _).mp eq
  rw [(Joint.append _ _ _ _).2] at e
  have all := orders r p b
  have ne : ¬Equivalent c [i,j] [j,i] := by
    obtain ⟨k,g⟩ := (by unfold perm; decide : ∀ a b : Key, a ≠ b → ∃ l, perm a b l) i j h.1
    simp only [allOrders,splitOrder,p _ _] at all ⊢
    rcases six g with ⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩ <;> grind
  rw [p] at ne
  have two (a l : Key) : away t s [a,l] = prod t (s a) (s l) := by
    rw [away,away,away,(unitE _ _).2.1]
  rw [two,two] at ne e
  exact (by decide +kernel : ∀ q a b f, prod q a b ≠ prod q b a →
    prod q f (prod q b a) = prod q a b → f = 2) _ _ _ _ ne e

theorem changed_model (p : Models c t s) (f : away t s d = 2) :
    Models (after c d) t (fun i => prod t 2 (s i)) := by
  have ev (w) : away t s (change d w) = away t (fun i => prod t 2 (s i)) w := by
    induction w with
    | nil => rfl
    | cons i w ih =>
      rw [change,(Joint.append _ _ _ _).2,f,away,ih,away,assoc]
  intro u v; rw [equiv_after,p,ev,ev]

theorem different (r : Reuse m x) (h : Swap m i j d) (p : Models c t s)
    (b : CommonBit m x c) :
    Separate c (after c d) ∧ allOrders (after c d) ∧
    (DirectAB (after c d) ↔ ¬DirectAB c) := by
  have a := orders r p b
  have q := changed_model p (sign r h p b)
  have k : allOrders (after c d) ∧ (DirectAB (after c d) ↔ ¬DirectAB c) ∧
      (Equivalent c [2] [0,1] ∧ ¬Equivalent (after c d) [2] [0,1] ∨
       Equivalent c [2] [1,0] ∧ ¬Equivalent (after c d) [2] [1,0]) := by
    simp only [allOrders,splitOrder,DirectAB,p _ _,q _ _,away] at a ⊢
    revert a
    generalize s 0 = u, s 1 = v, s 2 = w
    cases t <;> revert u v w <;> decide +kernel
  refine ⟨?_,k.1,k.2.1⟩
  rcases k.2.2 with e|e
  · exact ⟨_,_,e⟩
  · exact ⟨_,_,e⟩

end React

/-! Despite the possible four-way ambiguity of the changed record,
a single changed transport adds at most a binary choice to the
original record. On every asymmetric history both choices occur. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace React
open Joint Return Privilege Auxiliary
variable {m : Machine} {x y z : X} {d u v : Path} {i j k : Key}
set_option maxHeartbeats 6000000
variable {c : Kit} {t : Bool} {s : Send} {A : Dec}
set_option synthInstance.maxSize 4096

theorem two_values (f : away t s d = 2) (w : Path) :
    away t s (change d w) = away t s w ∨
    away t s (change d w) = prod t 2 (away t s w) := by
  induction w with
  | nil => exact .inl rfl
  | cons a w ih =>
    rw [change,(Joint.append _ _ _ _).2,f,away,away]
    rcases ih with e|e
    · exact .inr (by rw [e])
    · rw [e]; exact .inl ((by decide +kernel : ∀ t u v,
        prod t 2 (prod t u (prod t 2 v)) = prod t u v) _ _ _)

def bitCode (m : Machine) (x : X) (d : Path) (t : Bool) (s : Send) (w : Path) : Fin 32 :=
  ⟨(name (act m w x)).val + (if away t s (change d w) = away t s w then 0 else 16),
    by split <;> omega⟩

theorem bit_exact (r : Reuse m x) (h : Swap m i j d) (p : Models c t s)
    (b : CommonBit m x c) (u v : Path) :
    bitCode m x d t s u = bitCode m x d t s v ↔
    act m u x = act m v x ∧ Equivalent (after c d) u v := by
  have e : act m u x = act m v x → away t s u = away t s v :=
    fun a => (p _ _).mp (((shares_iff r p).mp b).2 u v a)
  rw [equiv_after,p]
  constructor
  · intro q
    have y : name (act m u x) = name (act m v x) := by
      simp only [bitCode,Fin.ext_iff] at q ⊢; split at q <;> split at q <;> omega
    have a := (pack_state _).symm.trans ((congrArg state y).trans (pack_state _))
    refine ⟨a,?_⟩
    have l := two_values (sign r h p b) u
    have k := two_values (sign r h p b) v
    simp only [bitCode,Fin.ext_iff,y,e a] at q l
    grind
  · rintro ⟨q,k⟩
    simp only [bitCode,q,k,e q]

theorem full_code (r : Reuse m x) (bad : ¬m.Regular) (h : Swap m i j d)
    (p : Models c t s) (b : CommonBit m x c) (a : Fin 32) :
    ∃ w, bitCode m x d t s w = a := by
  let g : G := ⟨a.val%16,by omega⟩
  have e : name (state g) = g := (by decide +kernel : ∀ j : G, name (state j) = j) g
  have desc (u v) (q : act m u x = act m v x) :=
    (p _ _).mp (((shares_iff r p).mp b).2 u v q)
  have base := diagonal r bad d (state g)
  by_cases n : a.val < 16
  · obtain ⟨w,l,q⟩ := base
    have same := desc _ _ (q.trans l.symm)
    refine ⟨w,?_⟩
    apply Fin.ext; simp only [bitCode,l,e,same,ite_true,g]; omega
  · obtain ⟨w,l,q⟩ := (independent r bad _ _).mpr base
    have mve : act m (change d w) x = act m (d ++ w) x := by
      rw [q]; unfold act at l ⊢; rw [at_append,l]
    have eq := desc _ _ mve
    rw [(Joint.append _ _ _ _).2,sign r h p b] at eq
    have no : away t s (change d w) ≠ away t s w := by
      rw [eq]; exact (by decide : ∀ t u, prod t 2 u ≠ u) _ _
    refine ⟨w,?_⟩
    apply Fin.ext; simp only [bitCode,l,e,ite_eq_right no,g]; omega

theorem extra_bit (r : Reuse m x) (bad : ¬m.Regular) (h : Swap m i j d)
    (p : Models c t s) (b : CommonBit m x c) : Least m x (after c d) 32 := by
  classical
  refine ⟨⟨_,fun u v => (bit_exact r h p b u v).mp⟩,?_⟩
  rintro n ⟨code,good⟩
  let index := fun a => Classical.choose (full_code r bad h p b a)
  have hit (a) : bitCode m x d t s (index a) = a := Classical.choose_spec (full_code r bad h p b a)
  have injC (a v) (eq : code (index a) = code (index v)) : a = v :=
    (hit a).symm.trans (((bit_exact r h p b _ _).mpr (good _ _ eq)).trans (hit v))
  let l := (List.finRange 32).map (fun a => code (index a))
  have nd : l.Nodup := List.pairwise_map.mpr
    (List.Pairwise.imp (fun ne e => ne (injC _ _ e)) (List.nodup_finRange 32))
  have sub : l ⊆ List.finRange n := fun {_} _ => List.mem_finRange _
  simpa only [l,List.length_map,List.length_finRange] using nd.length_le_of_subset sub

end React

/-! Derive both readings by composition in a single decorated kit.
Only the original kit is required to share an order question. The
scope of the bulk and crossing is exactly that of EndTable.end_iff. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace React
open Joint Return Privilege Auxiliary
variable {m : Machine} {x y z : X} {d u v : Path} {i j k : Key}
set_option maxHeartbeats 6000000
variable {c : Kit} {t : Bool} {s : Send} {A : Dec}
set_option synthInstance.maxSize 4096

theorem share_after (r : Reuse m x) (h : Swap m i j d) (p : Models c t s)
    (b : CommonBit m x c) :
    CommonBit m x (after c d) ↔ Works m x d := by
  have q := changed_model p (sign r h p b)
  have sens := detects (different r h p b).2.1
  constructor
  · intro new
    by_cases reg : m.Regular
    · exact (works_iff r h).mpr reg
    have desc := ((shares_iff r q).mp new).2
    have lowerBound := (extra_bit r reg h p b).2 16
    have cap : Capacity m x (after c d) 16 := by
      refine ⟨fun w => name (act m w x),fun u v e => ?_⟩
      have eq : act m u x = act m v x :=
        (pack_state _).symm.trans ((congrArg state e).trans (pack_state _))
      exact ⟨eq,desc _ _ eq⟩
    exact False.elim ((by decide : ¬32 ≤ 16) (lowerBound cap))
  · intro good
    exact (shares_iff r q).mpr ⟨sens,fun u v eq => (equiv_after _ _ _ _).mpr
      (((shares_iff r p).mp b).2 _ _ ((fibres _ _).mp good u v eq))⟩

theorem bulk (f : Bulk) (hf : Blind f) (g : G) (hg : Central g) (odd : aa g = 1)
    (a : Fin 4) (l : I) (ha : Decorates f g a l A)
    (r : Reuse m x) (h : Swap m i j d) (read : Reading m x A c) (good : Works m x d) :
    m.Regular ∧ Exact m x d 1 ∧
    Reading m x A (after c d) ∧ (DirectAB (after c d) ↔ ¬DirectAB c) ∧
    EveryRepeat c ∧ EveryRepeat (after c d) ∧
    (∀ y u v, act m u y = act m v y ↔ Equivalent c u v ∧
      Equivalent c (change d u) (change d v)) ∧
    Table A H ∧ Matches f twist ∧ Changes f g a := by
  obtain ⟨t,tab⟩ := available f hf g hg odd a l ha
  obtain ⟨s,p⟩ := (realizations tab).1 c read.1
  have new := (share_after r h p read.2).mpr good
  have ok := legal_after tab read.1 d
  have diff := different r h p read.2
  obtain ⟨reg,_,_,_,u,v,_,_,both,out⟩ :=
    forces f hf g hg odd a l ha r read.1 ok read.2 new diff.1
  refine ⟨reg,small r good,⟨ok,new⟩,diff.2.2,u,v,fun y w z => ?_,out⟩
  rw [← equiv_after]; exact both _ _ _

theorem bulk_iff (f : Bulk) (hf : Blind f) (g : G) (hg : Central g) (odd : aa g = 1)
    (a : Fin 4) (l : I) (ha : Decorates f g a l A) (r : Reuse m x) (h : Swap m i j d) :
    (Works m x d ∧ ∃ kit, Reading m x A kit) ↔ m.Regular ∧ Matches f twist := by
  have p := Privilege.possible f hf g hg odd a l ha r
  rw [works_iff r h]
  rw [(rank r).2] at p
  exact p

end React

/-! One untwisted legal kit works on both asymmetric machines, even
though they require different amounts of memory to keep a second full
history. The regular history alone also survives a zero bulk. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace React
open Joint Return Privilege Auxiliary
variable {m : Machine} {x y z : X} {d u v : Path} {i j k : Key}
set_option maxHeartbeats 6000000
variable {c : Kit} {t : Bool} {s : Send} {A : Dec}
set_option synthInstance.maxSize 4096

namespace Long
def quotient (x : X) : E := ⟨rot x % 4 + 4*(x.1.val/2),by omega⟩
theorem projected (w : Path) :
    quotient (act machine w (0,0)) = away false (wired false) w := by
  induction w with
  | nil => rfl
  | cons i w ih =>
    rw [away,← ih]
    exact (by decide +kernel : ∀ i : Key, ∀ a b : V,
      quotient (step machine i (a,b)) =
      prod false (wired false i) (quotient (a,b))) i _ _

theorem reading (p : Models c false (wired false)) (x : X) :
    CommonBit machine x c := by
  apply shares p ((sensitive p).mpr (wired_active _ _))
  intro u v e
  have eq := unif (reuse x) u v x e (0,0)
  rw [p,← projected,← projected]
  exact congrArg quotient eq
end Long

def RivalCase (m : Machine) (x : X) (c : Kit) (k : Nat) :=
  Reuse m x ∧ Swap m 0 1 [0,0] ∧ CommonBit m x c ∧
  Exact m x [0,0] k ∧ ¬Works m x [0,0] ∧
  ¬CommonBit m x (after c [0,0]) ∧ Least m x (after c [0,0]) 32

theorem rival (p : Models c false (wired false)) (bad : ¬m.Regular)
    (b : CommonBit m x c) {n : Nat}
    (a : Reuse m x ∧ Swap m 0 1 [0,0] ∧ Exact m x [0,0] n) :
    RivalCase m x c n := by
  obtain ⟨r,h,j⟩ := a
  have no := mt (works_iff r h).mp bad
  exact ⟨r,h,b,j,no,mt (share_after r h p b).mp no,extra_bit r bad h p b⟩

theorem controls_zero :
    ∃ A c, Decorates zero tt 0 0 A ∧ Table A D ∧ Legal A c ∧ Legal A (after c [0,0]) ∧
    DirectAB c ∧ ¬DirectAB (after c [0,0]) ∧
    ∀ x, RivalCase Control.machine x c 2 ∧ RivalCase Long.machine x c 4 ∧
      Works example16 x [0,0] ∧ ¬CommonBit example16 x c := by
  obtain ⟨A,_,c,_,ha,_,tab,_,legal,_,p,_⟩ := wired_kits
  have ca (x) := shares p ((sensitive p).mpr (wired_active _ _)) (Rival.descends p x)
  have direct : DirectAB c := (p _ _).mpr (by decide)
  obtain ⟨r,h,_⟩ := (witnesses (0,0)).2.1
  have no := (different r h p (ca _)).2.2
  refine ⟨A,c,ha,tab,legal,legal_after tab legal _,direct,fun e => (no.mp e) direct,fun x => ?_⟩
  obtain ⟨⟨u,v,_⟩,a,b⟩ := witnesses x
  refine ⟨rival p Control.failure.2 (ca x) a,rival p Long.bad (Long.reading p x) b,
    (works_iff u v).mpr (example16.regular_iff.mp realized),fun yes => ?_⟩
  have law := (Joint.exact p realized x ((sensitive p).mpr (wired_active _ _))).1.mp yes
  exact Bool.false_ne_true ((branch p (wired_orders p).1).mp law)

theorem twisted_rival :
    ∃ A c, Decorates twist tt 0 0 A ∧ Table A H ∧ Legal A c ∧
      ∀ x, Reading Control.machine x A c ∧ ¬Works Control.machine x [0,0] := by
  obtain ⟨_,A,_,c,_,ha,_,tab,_,legal,_,p⟩ := wired_kits
  refine ⟨A,c,ha,tab,legal,fun x => ?_⟩
  obtain ⟨r,h,_⟩ := (witnesses x).2.1
  exact ⟨⟨legal,shares p ((sensitive p).mpr (wired_active _ _)) (Rival.descends p x)⟩,
    mt (works_iff r h).mp Control.failure.2⟩

end React

/-! What the machine really forces without extra hypotheses. Reuse
lets stored records act by conjugation on one another. All words, even
the one specifying the conjugator, can be forgotten. This action changes
an ordered history but preserves all comparisons inside each reading. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace React
open Joint Return Privilege Auxiliary
variable {m : Machine} {x y z : X} {d u v : Path} {i j k : Key}
set_option maxHeartbeats 6000000
variable {c : Kit} {t : Bool} {s : Send} {A : Dec}
set_option synthInstance.maxSize 4096

theorem comp (r : Reuse m x) (a b p q : Path)
    (e : act m a x = act m p x) (f : act m b x = act m q x) :
    act m (a ++ b) x = act m (p ++ q) x :=
  (fibres _ _).mp r (a,b) (p,q) (Prod.ext e f)

theorem inverse (r : Reuse m x) (w : Path) :
    ∃ q, (∀ y, act m q (act m w y) = y) ∧ ∀ y, act m w (act m q y) = y := by
  obtain ⟨q,e⟩ := onto r (act m w x) x
  have left (y : X) : act m q (act m w y) = y := by
    have h := unif r (q ++ w) [] x (by rw [at_append]; exact e) y
    rw [at_append] at h
    exact h
  refine ⟨q,left,fun y => ?_⟩
  obtain ⟨s,rfl⟩ := wordOn m w y
  rw [left]

def Inner (m : Machine) (x : X) (f : X → Move) :=
  ∀ u v, ∀ q : Path, act m (q ++ u) x = x →
    f (act m u x) (act m v x) = act m (u ++ v ++ q) x

theorem inner_exists (r : Reuse m x) : ∃ f, Inner m x f := by
  let rep := fun y => Classical.choose (onto r x y)
  have hit (y) : act m (rep y) x = y := Classical.choose_spec (onto r x y)
  let undo := fun y => Classical.choose (inverse r (rep y))
  have both (y) := Classical.choose_spec (inverse r (rep y))
  refine ⟨fun y z => act m (rep y ++ rep z ++ undo y) x,fun u v q e => ?_⟩
  apply comp r _ _ _ _ (comp r _ _ _ _ (hit _) (hit _))
  let y := act m u x
  have back : act m q y = x := (at_append m x q u).symm.trans e
  have l : act m (undo y) y = x := by
    exact (congrArg (act m (undo y)) (hit y).symm).trans ((both y).1 x)
  exact unif r _ _ y (l.trans back.symm) x

theorem inner_changes (r : Reuse m x) (h : Swap m i j d) {f : X → Move} (p : Inner m x f) :
    f (step m i x) (act m [j,i] x) = act m [i,j] x ∧ act m [i,j] x ≠ act m [j,i] x := by
  obtain ⟨q,l,k⟩ := inverse r [i]
  constructor
  · have w := p [i] [j,i] q ((at_append _ _ _ _).trans (l x))
    apply w.trans
    change Joint.actual m x ([i,j] ++ [i] ++ q) = _
    rw [at_append,at_append]
    exact congrArg (act m [i,j]) (k x)
  · rw [← show act m d (act m [j,i] x) = act m [i,j] x from h.2 x]
    exact free h _

theorem inner_preserves (p : Models c t s) (a b u v : Path) :
    Equivalent c (a ++ u ++ b) (a ++ v ++ b) ↔ Equivalent c u v := by
  rw [p,p,(Joint.append _ _ _ _).2,(Joint.append _ _ _ _).2,
    (Joint.append _ _ _ _).2,(Joint.append _ _ _ _).2]
  exact (by decide +kernel : ∀ t a b u v,
    prod t (prod t a u) b = prod t (prod t a v) b ↔ u = v) _ _ _ _ _

theorem internal (r : Reuse m x) (ne : i ≠ j) :
    ∃ f d, Inner m x f ∧ Swap m i j d ∧
      f (step m i x) (act m [j,i] x) = act m [i,j] x ∧ act m [i,j] x ≠ act m [j,i] x := by
  obtain ⟨f,p⟩ := inner_exists r
  obtain ⟨d,h⟩ := exists_swap r ne
  exact ⟨f,d,p,h,inner_changes r h p⟩

end React

/-! Access model. A controller may use any finite succession of original
word operations, branch on the first transport class and ask a specified
Boolean question of the current fields. The state supplied to it is
the current endpoint alone. Branching and sensing are additional
capabilities, kept separate from the original composition laws. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace React
open Joint Return Privilege Auxiliary
variable {m : Machine} {x y z : X} {d u v : Path} {i j k : Key}
set_option maxHeartbeats 6000000
variable {c : Kit} {t : Bool} {s : Send} {A : Dec}
set_option synthInstance.maxSize 4096

def Labelled (m : Machine) (x : X) (c : Kit) (view : X → E) :=
  ∀ u v, Equivalent c u v ↔ view (act m u x) = view (act m v x)

inductive Plan where
  | stop
  | write (w : Path) (tail : Plan)
  | look (branches : E → Plan)
  | ask (yes no : Plan)

def execute (m : Machine) (view : X → E) (q : X → Bool) : Plan → Move
  | .stop, y => y
  | .write w rest, y => execute m view q rest (act m w y)
  | .look b, y => execute m view q (b (view y)) y
  | .ask a b, y => if q y then execute m view q a y else execute m view q b y

def Splits (view : X → E) (q : X → Bool) :=
  ∃ y z, view y = view z ∧ q y ≠ q z

theorem congruent (r : Reuse m x) (p : Models c t s) {view : X → E}
    (lab : Labelled m x c view) {q : X → Bool} (n : ¬Splits view q) (pl : Plan) :
    ∀ y z, view y = view z →
      view (execute m view q pl y) = view (execute m view q pl z) := by
  induction pl with
  | stop => exact fun _ _ e => e
  | write w rest ih =>
    intro y z e
    apply ih
    obtain ⟨u,rfl⟩ := onto r x y
    obtain ⟨v,rfl⟩ := onto r x z
    have eq := (p _ _).mp ((lab _ _).mpr e)
    have a : Equivalent c (w ++ u) (w ++ v) := by
      rw [p,(Joint.append _ _ _ _).2,(Joint.append _ _ _ _).2,eq]
    have b := (lab _ _).mp a
    unfold act at b; rw [at_append,at_append] at b; exact b
  | look b ih =>
    intro y z e
    simp only [execute,e]
    exact ih _ y z e
  | ask a b ia ib =>
    intro y z e
    have same : q y = q z := Classical.byContradiction (fun f => n ⟨y,z,e,f⟩)
    simp only [execute,same]
    split
    · exact ia y z e
    · exact ib y z e

theorem need_sensor (r : Reuse m x) (h : Swap m i j d) (p : Models c t s)
    (b : CommonBit m x c) {view : X → E} (lab : Labelled m x c view)
    {q : X → Bool} {pl : Plan} (ok : Implements m x d (execute m view q pl)) : Splits view q := by
  obtain ⟨u,v,e,n⟩ := (different r h p b).1
  apply Classical.byContradiction
  intro no
  have a := congruent r p lab no pl _ _ ((lab u v).mp e)
  rw [run_switch ok,run_switch ok] at a
  exact n ((equiv_after _ _ _ _).mpr ((lab _ _).mpr a))

theorem calibrate (r : Reuse m x) (ok : m.Test) (k : Bool) :
    ∃ view : X → E, ∀ w, view (act m w x) = project k (home w) := by
  let word := fun y => Classical.choose (onto r x y)
  have good (y) : act m (word y) x = y := Classical.choose_spec (onto r x y)
  exact ⟨fun y => project k (home (word y)),fun w =>
    congrArg _ ((same m ok x _ w).mp (good _))⟩

theorem calibrated (r : Reuse m x) (p : Models c t s) (b : CommonBit m x c)
    (reg : m.Regular) :
    ∃ view : X → E, Labelled m x c view ∧
      ∃ k, ∀ w, view (act m w x) = project k (home w) := by
  have ok := m.regular_iff.mpr reg
  obtain ⟨k,h⟩ := (Joint.exact p ok x ((shares_iff r p).mp b).1).1.mp b
  obtain ⟨view,v⟩ := calibrate r ok k
  exact ⟨view,fun u w => by rw [v,v,h],k,v⟩

end React

/-! Any single Boolean sensor that separates even one previously
identified pair suffices, with a calibrated reading. Move the current
pair to that pair by a common prefix, query once, undo the prefix in
both branches, and use only the original commands. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace React
open Joint Return Privilege Auxiliary
variable {m : Machine} {x y z : X} {d u v : Path} {i j k : Key}
set_option maxHeartbeats 6000000
variable {c : Kit} {t : Bool} {s : Send} {A : Dec}
set_option synthInstance.maxSize 4096

variable {view : X → E} {q : X → Bool} {mode : Bool}

def other (mode : Bool) : G := if mode then 12 else 8

theorem translate (k : Bool) (a b g : G) (e : project k a = project k b) (ne : a ≠ b) :
    gmul (gmul a (rev (Joint.sec (project k g)))) g = if aa g = 1 then b else a := by
  have eq : gmul a (other k) = b :=
    (by decide +kernel : ∀ k a b, project k a = project k b → a ≠ b → gmul a (other k) = b)
      _ _ _ e ne
  have base : gmul (rev (Joint.sec (project k g))) g = if aa g = 1 then other k else 0 :=
    (by decide +kernel : ∀ k g, gmul (rev (Joint.sec (project k g))) g =
      if aa g = 1 then other k else 0) _ _
  rw [gmul_assoc,base]
  split
  · exact eq
  · exact (unitG _).2.1

theorem choose_probe (r : Reuse m x) (ok : m.Test)
    (cal : ∀ w, view (act m w x) = project mode (home w)) (sep : Splits view q) :
    ∃ probe : E → Path, ∃ yes : Bool, ∀ w, let y := act m w x
      q (act m (probe (view y)) y) = yes ↔ aa (home w) = 1 := by
  obtain ⟨u,v,e,n⟩ := sep
  obtain ⟨a,rfl⟩ := onto r x u
  obtain ⟨b,rfl⟩ := onto r x v
  rw [cal,cal] at e
  have ne : home a ≠ home b := fun eq => n (congrArg q ((same m ok x a b).mpr eq))
  let probe := fun label => spell (gmul (home a) (rev (Joint.sec label)))
  refine ⟨probe,q (act m b x),fun w => ?_⟩
  dsimp only
  have move : act m (probe (view (act m w x))) (act m w x) =
      if aa (home w) = 1 then act m b x else act m a x := by
    rw [cal]
    have t : home (probe (project mode (home w)) ++ w) =
        if aa (home w) = 1 then home b else home a := by
      rw [(Joint.append false (wired false) _ _).1]
      unfold probe; rw [reach,translate _ _ _ _ e ne]
    unfold act
    rw [← at_append]
    split at t <;> rename_i h
    · rw [ite_eq_left h]; exact (same m ok x _ _).mpr t
    · rw [ite_eq_right h]; exact (same m ok x _ _).mpr t
  rw [move]
  split <;> grind

def single (d : Path) (probe undo : E → Path) (yes : Bool) : Plan :=
  .look fun e => .write (probe e)
    (.ask (.write (undo e) (if yes then .write d .stop else .stop))
          (.write (undo e) (if yes then .stop else .write d .stop)))

theorem once (r : Reuse m x) (h : Swap m i j d) (reg : m.Regular)
    (cal : ∀ w, view (act m w x) = project mode (home w)) (sep : Splits view q) :
    ∃ probe undo yes, (∀ e y, act m (undo e) (act m (probe e) y) = y) ∧
      Implements m x d (execute m view q (single d probe undo yes)) := by
  have ok := m.regular_iff.mpr reg
  obtain ⟨probe,yes,test⟩ := choose_probe r ok cal sep
  let undo := fun e => Classical.choose (inverse r (probe e))
  have back (e) : ∀ y, act m (undo e) (act m (probe e) y) = y :=
    (Classical.choose_spec (inverse r (probe e))).1
  obtain ⟨f,impl⟩ := (switch_iff r h).mpr reg
  refine ⟨probe,undo,yes,back,?_⟩
  suffices e : execute m view q (single d probe undo yes) = f by rw [e]; exact impl
  funext y
  have run : execute m view q (single d probe undo yes) y =
      if q (act m (probe (view y)) y) = yes then act m d y else y := by
    unfold single
    cases yes <;> simp only [execute,back] <;> cases q (act m (probe (view y)) y) <;> rfl
  rw [run]
  obtain ⟨w,rfl⟩ := onto r x y
  rw [run_switch impl]
  split
  · rename_i yesBit
    have e := (test w).mp yesBit
    unfold act; rw [← at_append]
    apply (same m ok x _ _).mpr
    rw [(Joint.append false (wired false) _ _).1,label ok h,action ok h,shear,ite_eq_left e]
  · rename_i noBit
    have e := mt (test w).mpr noBit
    apply (same m ok x _ _).mpr
    rw [action ok h,shear,ite_eq_right e]

theorem access_iff (r : Reuse m x) (h : Swap m i j d) (p : Models c t s)
    (b : CommonBit m x c) (lab : Labelled m x c view)
    (cal : ∀ w, view (act m w x) = project mode (home w)) (reg : m.Regular) :
    (∃ pl, Implements m x d (execute m view q pl)) ↔ Splits view q := by
  constructor
  · rintro ⟨pl,z⟩
    exact need_sensor r h p b lab z
  · intro sep
    obtain ⟨a,u,l,_,work⟩ := once r h reg cal sep
    exact ⟨_,work⟩

end React

/-! The extra sensor can be the idle test of the second field. It need
not detect parity or time. Reading that test and branching on a calibrated
transport are explicit permissions. We also give an active-otherness
version if a chosen active comparison input can be supplied. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace React
open Joint Return Privilege Auxiliary
variable {m : Machine} {x y z : X} {d u v : Path} {i j k : Key}
set_option maxHeartbeats 6000000
variable {c : Kit} {t : Bool} {s : Send} {A : Dec}
set_option synthInstance.maxSize 4096

variable {view : X → E} {mode : Bool}

def idle (y : X) : Bool := y.2 == 0

theorem blank_pair (r : Reuse m x)
    (cal : ∀ w, view (act m w x) = project mode (home w)) :
    ∃ b : V, b ≠ 0 ∧ view (0,0) = view (0,b) := by
  obtain ⟨w,e⟩ := onto r x (0,0)
  have pick : ∃ a b c, perm a b c ∧ ∀ g,
      project mode g = project mode (gmul (home [a,b,c]) g) := by
    cases mode
    · exact ⟨1,0,2,by unfold perm; decide,by decide +kernel⟩
    · exact ⟨0,1,2,by unfold perm; decide,by decide +kernel⟩
  obtain ⟨a,b,c,tr,proj⟩ := pick
  let y := act m [a,b,c] (0,0)
  have l : y.1 = 0 := closedTri m tr (0,0)
  have n : y ≠ (0,0) := triangle m tr (0,0)
  have v : view (0,0) = view y := by
    have j := proj (home w)
    rw [← (Joint.append false (wired false) [a,b,c] w).1,← cal,← cal,e] at j
    unfold act at j e; rw [at_append,e] at j
    exact j
  exact ⟨y.2,fun q => n (Prod.ext l q),v.trans (congrArg view (Prod.ext l rfl))⟩

theorem questions (r : Reuse m x)
    (cal : ∀ w, view (act m w x) = project mode (home w)) :
    Splits view idle ∧ ∃ a : V, a ≠ 0 ∧ Splits view (fun y => Two.chi y.2 a) := by
  obtain ⟨b,n,e⟩ := blank_pair r cal
  obtain ⟨a,h,k⟩ := (by decide +kernel : ∀ b : V, b ≠ 0 →
    ∃ a : V, a ≠ 0 ∧ Two.chi 0 a ≠ Two.chi b a) b n
  exact ⟨⟨_,_,e,(by decide : ∀ b : V, b ≠ 0 → idle (0,0) ≠ idle (0,b)) b n⟩,a,h,_,_,e,k⟩

def Operational (m : Machine) (x : X) (d : Path) (A : Dec) :=
  ∃ kit view probe undo yes, Reading m x A kit ∧ Labelled m x kit view ∧
    (∀ e y, act m (undo e) (act m (probe e) y) = y) ∧
    Implements m x d (execute m view idle (single d probe undo yes))

theorem operational_iff (f : Bulk) (hf : Blind f) (g : G) (hg : Central g) (odd : aa g = 1)
    (a : Fin 4) (l : I) (ha : Decorates f g a l A) (r : Reuse m x) (h : Swap m i j d) :
    Operational m x d A ↔ m.Regular ∧ Matches f twist := by
  have boundary := bulk_iff f hf g hg odd a l ha r h
  constructor
  · rintro ⟨kit,view,probe,undo,yes,read,_,_,impl⟩
    have reg := (switch_iff r h).mp ⟨_,impl⟩
    exact boundary.mp ⟨(works_iff r h).mpr reg,_,read⟩
  · intro both
    obtain ⟨_,kit,read⟩ := boundary.mpr both
    obtain ⟨t,tab⟩ := available f hf g hg odd a l ha
    obtain ⟨s,p⟩ := (realizations tab).1 kit read.1
    obtain ⟨v,lab,k,cal⟩ := calibrated r p read.2 both.1
    obtain ⟨probe,undo,yes,clean,impl⟩ := once r h both.1 cal (questions r cal).1
    exact ⟨kit,v,probe,undo,yes,read,lab,clean,impl⟩

theorem no_access (r : Reuse m x) (h : Swap m i j d) (p : Models c t s)
    (b : CommonBit m x c) (lab : Labelled m x c view) (pl : Plan) :
    ¬Implements m x d (execute m view (fun _ => false) pl) := by
  intro yes
  obtain ⟨_,_,_,no⟩ := need_sensor r h p b lab yes
  exact no rfl

end React

/-! Remove all transport access. A question about whether just the
second field is idle, repeated in suitable reversible contexts, can
separate every pair in a regular machine. No fixed visible coordinate
system for the hidden slots is used. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace React
open Joint Return Privilege Auxiliary
variable {m : Machine} {x y z : X} {d u v : Path} {i j k : Key}
set_option maxHeartbeats 6000000

def Indist (m : Machine) (y z : X) :=
  ∀ w : Path, idle (act m w y) = idle (act m w z)

theorem squared (ok : m.Test) (y : X) (w : Path)
    (eq : act m w (act m w y) = y) : (act m w y).1 = y.1 := by
  have t := (same m ok y (w ++ w) []).mp ((at_append _ _ _ _).trans eq)
  rw [(Joint.append false (wired false) _ _).1] at t
  have choices := (by decide +kernel : ∀ g, gmul g g = home [] →
    g = home [] ∨ g = home [0,0] ∨ g = home [1,0,2] ∨ g = home [0,1,2]) _ t
  unfold act
  rcases choices with e|e|e|e
  · exact congrArg Prod.fst ((same m ok y w []).mpr e)
  · rw [(same m ok y w [0,0]).mpr e]; exact closedSq m 0 y
  · rw [(same m ok y w [1,0,2]).mpr e]
    exact closedTri m (by unfold perm; decide : perm 1 0 2) y
  · rw [(same m ok y w [0,1,2]).mpr e]
    exact closedTri m (by unfold perm; decide : perm 0 1 2) y

theorem first_same (m : Machine) (w : Path) (y z : X) (a : y.1 = z.1) :
    (act m w y).1 = (act m w z).1 := by
  induction w with
  | nil => exact a
  | cons i w ih =>
    change (step m i (act m w y)).1 = (step m i (act m w z)).1
    rw [visible,visible,ih]

theorem double (m : Machine) (w : Path) (y : X) :
    (act m w (act m w y)).1 = y.1 := by
  have sum (u) : ∀ y : X, (act m u y).1 = xor y.1 (act m u (0,0)).1 := by
    induction u with
    | nil => exact fun z => (by decide : ∀ a : V, a = xor a 0) z.1
    | cons a u ih =>
      intro z
      change (step m a (act m u z)).1 = xor z.1 (step m a (act m u (0,0))).1
      rw [visible,visible,ih z]
      exact (by decide : ∀ a b c : V, xor (xor a b) c = xor a (xor b c)) _ _ _
  rw [sum w (act m w y),sum w y]
  exact (by decide : ∀ a b : V, xor (xor a b) b = a) _ _

def NoVisibleInvolution (m : Machine) := ∀ y w, act m w (act m w y) = y → (act m w y).1 = y.1

theorem blank_unique (r : Reuse m x) (ok : NoVisibleInvolution m) (y : X)
    (a : Indist m (0,0) y) : y = (0,0) := by
  have n : y.2 = 0 := by
    have e : true = (y.2 == 0) := a []
    exact eq_of_beq e.symm
  obtain ⟨w,h⟩ := onto r (0,0) y
  have j := a w
  rw [h] at j
  have l : (act m w y).2 = 0 := by
    unfold idle at j; rw [n] at j
    exact eq_of_beq j.symm
  have e : act m w (act m w (0,0)) = (0,0) :=
    Prod.ext (double _ _ _) (by rw [h]; exact l)
  exact Prod.ext (by rw [← h]; exact ok _ _ e) n

theorem separate_idle (r : Reuse m x) (ok : NoVisibleInvolution m) (y z : X) (ne : y ≠ z) :
    ∃ w, idle (act m w y) ≠ idle (act m w z) := by
  apply Classical.byContradiction
  intro n
  have a : Indist m y z := fun w => Classical.byContradiction fun k => n ⟨w,k⟩
  obtain ⟨p,e⟩ := onto r y (0,0)
  have h : Indist m (0,0) (act m p z) := by
    intro w
    rw [← e]; unfold act; rw [← at_append,← at_append]; exact a _
  exact ne (Back.injective_word m p _ _ (e.trans (blank_unique r ok _ h).symm))

theorem full_reading (r : Reuse m x) (ok : NoVisibleInvolution m) :
    Reads (fun y w => idle (act m w y)) (fun y : X => y) := by
  apply (fibres _ _).mpr
  intro y z e
  exact Classical.byContradiction fun n => by
    obtain ⟨w,l⟩ := separate_idle r ok y z n
    exact l (congrFun e w)

end React

/-! Compile endpoint maps using only original words and the second
field's idle test. Every probe is undone before the next instruction.
The finite control tree can depend on the machine and preparation.
No label, transport measurement, order oracle or word log is an input. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace React
open Joint Return Privilege Auxiliary
variable {m : Machine} {x y z : X} {d u v : Path} {i j k : Key}
set_option maxHeartbeats 6000000

inductive Tree where
  | finish (w : Path)
  | query (probe undo : Path) (yes no : Tree)

def eval (m : Machine) : Tree → Move
  | .finish w, y => act m w y
  | .query p u a b, y =>
    let z := act m p y
    if idle z then eval m a (act m u z) else eval m b (act m u z)

def Restores (m : Machine) : Tree → Prop
  | .finish _ => True
  | .query p u a b => (∀ y, act m u (act m p y) = y) ∧ Restores m a ∧ Restores m b

def branch (p u : Path) (yes : Bool) (a b : Tree) :=
  if yes then Tree.query p u a b else Tree.query p u b a

theorem guarded (p u : Path) (b : Bool) {s t : Tree}
    (back : ∀ y, act m u (act m p y) = y) (a : Restores m s) (l : Restores m t) :
    Restores m (branch p u b s t) ∧ ∀ y, eval m (branch p u b s t) y =
      if idle (act m p y) = b then eval m s y else eval m t y := by
  cases b <;> simp only [branch,Restores,eval,back,Bool.false_eq_true,ite_false,ite_true]
  · refine ⟨⟨fun _ => trivial,l,a⟩,fun y => ?_⟩
    cases idle (act m p y) <;> simp
  · refine ⟨⟨fun _ => trivial,a,l⟩,fun y => ?_⟩
    cases idle (act m p y) <;> simp

theorem override_at (r : Reuse m x) (ok : NoVisibleInvolution m) (y v : X) {fallback : Tree}
    (base : Restores m fallback) (l : List X) :
    ∃ pl, Restores m pl ∧ eval m pl y = v ∧
      ∀ z ∈ l, z ≠ y → eval m pl z = eval m fallback z := by
  induction l with
  | nil =>
    obtain ⟨w,e⟩ := onto r y v
    exact ⟨.finish w,by simp [Restores],by rw [eval]; exact e,by simp⟩
  | cons z l ih =>
    obtain ⟨a,good,h,t⟩ := ih
    by_cases f : y = z
    · refine ⟨a,good,h,fun s mem ne => ?_⟩
      exact t s ((List.mem_cons.mp mem).resolve_left (by grind)) ne
    obtain ⟨p,sep⟩ := separate_idle r ok y z f
    obtain ⟨u,back,_⟩ := inverse r p
    obtain ⟨safe,e⟩ := guarded p u (idle (act m p y)) back good base
    refine ⟨_,safe,by rw [e,ite_eq_left rfl,h],fun s mem ne => ?_⟩
    rw [e]
    split
    · rename_i g
      exact t s ((List.mem_cons.mp mem).resolve_left (by grind)) ne
    · rfl

theorem compile_list (r : Reuse m x) (ok : NoVisibleInvolution m) (f : Move) (l : List X) :
    ∃ pl, Restores m pl ∧ ∀ y ∈ l, eval m pl y = f y := by
  induction l with
  | nil => exact ⟨.finish [],by simp [Restores],by simp⟩
  | cons y l ih =>
    obtain ⟨prev,good,t⟩ := ih
    obtain ⟨pl,safe,h,e⟩ := override_at r ok y (f y) good l
    refine ⟨pl,safe,fun z mem => ?_⟩
    by_cases ne : z = y
    · rw [ne,h]
    have a := (List.mem_cons.mp mem).resolve_left ne
    exact (e z a ne).trans (t _ a)

theorem all_maps (r : Reuse m x) (ok : NoVisibleInvolution m) (f : Move) :
    ∃ pl, Restores m pl ∧ eval m pl = f := by
  obtain ⟨pl,safe,e⟩ := compile_list r ok f ((List.finRange 16).map state)
  exact ⟨pl,safe,funext fun y => e _ (List.mem_map.mpr ⟨name y,List.mem_finRange _,pack_state y⟩)⟩

def CanAct (m : Machine) (x : X) (d : Path) :=
  ∃ pl, Restores m pl ∧ Implements m x d (eval m pl)

theorem field_iff (r : Reuse m x) (h : Swap m i j d) : CanAct m x d ↔ m.Regular := by
  constructor
  · rintro ⟨_,_,p⟩
    exact (switch_iff r h).mp ⟨_,p⟩
  · intro reg
    obtain ⟨f,p⟩ := (switch_iff r h).mpr reg
    obtain ⟨pl,safe,e⟩ := all_maps r (squared (m.regular_iff.mpr reg)) f
    exact ⟨pl,safe,e.symm ▸ p⟩

theorem field_bulk (f : Bulk) (hf : Blind f) (g : G) (hg : Central g) (odd : aa g = 1)
    (a : Fin 4) (l : ObeliskV6.Bridges.CosetTransport.I) {A : Dec} (ha : Decorates f g a l A)
    (r : Reuse m x) (h : Swap m i j d) :
    (CanAct m x d ∧ ∃ kit, Reading m x A kit) ↔ m.Regular ∧ Matches f twist := by
  rw [field_iff r h]
  have goal := bulk_iff f hf g hg odd a l ha r h
  rw [works_iff r h] at goal
  exact goal

end React

/-! Even complete observability and ability to implement every function
of the endpoint do not force the changed-word operation to be one.
The distinction at issue has already been erased in these controls. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace React
open Joint Return Privilege Auxiliary
variable {m : Machine} {x y z : X} {d u v : Path} {i j k : Key}
set_option maxHeartbeats 6000000
variable {c : Kit} {t : Bool} {s : Send} {A : Dec}
set_option synthInstance.maxSize 4096

set_option maxHeartbeats 12000000
attribute [local instance] allX

theorem control_short : NoVisibleInvolution Control.machine := by
  intro y w eq
  have e := congrArg Control.pack eq
  unfold act at e ⊢
  rw [Rival.eval,Rival.eval] at e
  have rule : ∀ g : X, ∀ a b : X, ReturnRecovery.Rival.mul g (ReturnRecovery.Rival.mul g (Control.pack a)) =
      Control.pack a → Control.pack b = ReturnRecovery.Rival.mul g (Control.pack a) → b.1 = a.1 :=
    by decide +kernel
  exact rule (Rival.value w) y _ e (Rival.eval y w)

theorem control_long : NoVisibleInvolution Long.machine := by
  intro y w eq
  rw [Long.right w (act Long.machine w y),Long.right w y] at eq
  rw [Long.right w y]
  exact (by decide +kernel : ∀ a b, Long.mul a (Long.mul a b) = b →
    (Long.mul a b).1 = b.1) _ _ eq

def Full (m : Machine) :=
  Reads (fun y w => idle (act m w y)) (fun y : X => y) ∧
  (∀ f : Move, ∃ pl, Restores m pl ∧ eval m pl = f)

theorem complete_control (x : X) :
    ∃ A c, Decorates zero tt 0 0 A ∧ Table A D ∧
    Reading Control.machine x A c ∧ Reading Long.machine x A c ∧
    Full Control.machine ∧ Full Long.machine ∧
    (∀ i j d, Swap Control.machine i j d → ¬Works Control.machine x d) ∧
    (∀ i j d, Swap Long.machine i j d → ¬Works Long.machine x d) ∧
    Exact Control.machine x [0,0] 2 ∧ Exact Long.machine x [0,0] 4 := by
  obtain ⟨A,c,a,t,l,_,_,_,f⟩ := controls_zero
  obtain ⟨⟨r,_,b,e,_⟩,⟨u,_,k,g,_⟩,_⟩ := f x
  exact ⟨A,c,a,t,⟨l,b⟩,⟨l,k⟩,
    ⟨full_reading r control_short,all_maps r control_short⟩,
    ⟨full_reading u control_long,all_maps u control_long⟩,
    fun _ _ _ h => mt (works_iff r h).mp Control.failure.2,
    fun _ _ _ h => mt (works_iff u h).mp Long.bad,e,g⟩

-- If no question can be asked, every fixed program that fixes the
-- preparation fixes all endpoints. It cannot realize the switch.
theorem open_loop (r : Reuse m x) (h : Swap m i j d) (w : Path) :
    ¬Implements m x d (act m w) := by
  intro p
  have same (y) : act m w y = y := unif r w [] x p.1 y
  have n := p.2 i x
  rw [same,same] at n
  exact free h _ n.symm

end React

/-! The joint minima can be realized online, with reversible updates
on the whole code alphabet. Unused labels may be left fixed. The
code also admits composition of two independently stored histories. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace React
open Joint Return Privilege Auxiliary
variable {m : Machine} {x y z : X} {d u v : Path} {i j k : Key}
set_option maxHeartbeats 6000000

def Stream (m : Machine) (x : X) (d : Path) (n : Nat) :=
  ∃ code : Path → Fin n, ∃ advance : Key → Fin n → Fin n,
    (∀ u v, code u = code v ↔ joint m x d u = joint m x d v) ∧
    (∀ a w, advance a (code w) = code (a::w)) ∧
    (∀ a y z, advance a y = advance a z → y = z) ∧
    (∀ a y, ∃ z, advance a z = y) ∧
    Reads (fun p : Path × Path => (code p.1,code p.2)) (fun p => code (p.1 ++ p.2))

theorem onto_fin {n : Nat} (f : Fin n → Fin n) (injF : ∀ a b, f a = f b → a = b)
    (y : Fin n) : ∃ z, f z = y := by
  have nd : ((List.finRange n).map f).Nodup :=
    List.pairwise_map.mpr
      (List.Pairwise.imp (fun ne eq => ne (injF _ _ eq)) (List.nodup_finRange n))
  by_cases p : y ∈ (List.finRange n).map f
  · obtain ⟨i,_,e⟩ := List.mem_map.mp p
    exact ⟨i,e⟩
  have sub : y :: (List.finRange n).map f ⊆ List.finRange n := fun {_} _ => List.mem_finRange _
  have k := (List.nodup_cons.mpr ⟨p,nd⟩).length_le_of_subset sub
  rw [List.length_cons,List.length_map] at k; omega

theorem prefix_eq (m : Machine) (x : X) (d : Path) (a : Key) (u v : Path) :
    joint m x d (a::u) = joint m x d (a::v) ↔ joint m x d u = joint m x d v := by
  simp only [joint,Prod.mk.injEq,next]
  change (step m a (act m u x) = step m a (act m v x) ∧ _) ↔ _
  exact ⟨fun e => ⟨inj m a _ _ e.1,inj m a _ _ (Back.injective_word m d _ _ e.2)⟩,
    fun e => ⟨congrArg _ e.1,congrArg _ (congrArg _ e.2)⟩⟩

theorem distribute (d u v : Path) : change d (u ++ v) = change d u ++ change d v := by
  induction u with
  | nil => rfl
  | cons a w ih => simp only [List.cons_append,change,ih,List.append_assoc]

theorem online (r : Reuse m x) (d : Path) (n : Nat) :
    Stream m x d n ↔ FitsBoth m x d n := by
  classical
  constructor
  · rintro ⟨code,_,e,_⟩
    exact ⟨code,(fibres _ _).mpr fun u v => (e u v).mp⟩
  rintro ⟨raw,read⟩
  let choose := fun s : X × X => if h : ∃ w, joint m x d w = s then Classical.choose h else []
  let code := fun w => raw (choose (joint m x d w))
  have ok (w) : joint m x d (choose (joint m x d w)) = joint m x d w := by
    unfold choose
    rw [dite_eq_left (show ∃ u, joint m x d u = joint m x d w from ⟨w,rfl⟩)]
    exact Classical.choose_spec (show ∃ u, joint m x d u = joint m x d w from ⟨w,rfl⟩)
  have eq (u v) : code u = code v ↔ joint m x d u = joint m x d v := by
    refine ⟨fun e => (ok u).symm.trans (((fibres _ _).mp read _ _ e).trans (ok v)),?_⟩
    intro e; unfold code; rw [e]
  let advance := fun a y => if h : ∃ w, code w = y then code (a::Classical.choose h) else y
  have advance_ok (a w) : advance a (code w) = code (a::w) := by
    unfold advance
    rw [dite_eq_left (show ∃ u, code u = code w from ⟨w,rfl⟩)]
    apply (eq _ _).mpr
    apply (prefix_eq _ _ _ _ _ _).mpr
    exact (eq _ _).mp (Classical.choose_spec (show ∃ u, code u = code w from ⟨w,rfl⟩))
  have inject (a y z) (e : advance a y = advance a z) : y = z := by
    by_cases l : ∃ w, code w = y
    · obtain ⟨u,rfl⟩ := l
      rw [advance_ok] at e
      by_cases k : ∃ w, code w = z
      · obtain ⟨v,rfl⟩ := k
        rw [advance_ok] at e
        exact (eq _ _).mpr ((prefix_eq _ _ _ _ _ _).mp ((eq _ _).mp e))
      rw [show advance a z = z from dite_eq_right k] at e
      exact False.elim (k ⟨_,e⟩)
    rw [show advance a y = y from dite_eq_right l] at e
    by_cases k : ∃ w, code w = z
    · obtain ⟨v,rfl⟩ := k
      rw [advance_ok] at e
      exact False.elim (l ⟨_,e.symm⟩)
    rwa [show advance a z = z from dite_eq_right k] at e
  refine ⟨code,advance,eq,advance_ok,inject,fun a => onto_fin _ (inject a),(fibres _ _).mpr ?_⟩
  rintro ⟨u,v⟩ ⟨p,q⟩ e
  obtain ⟨a,b⟩ := Prod.mk.inj e
  have l := Prod.mk.inj ((eq u p).mp a)
  have k := Prod.mk.inj ((eq v q).mp b)
  apply (eq _ _).mpr
  simp only [joint,distribute]
  exact Prod.ext (comp r _ _ _ _ l.1 k.1) (comp r _ _ _ _ l.2 k.2)

theorem stream_minimum (r : Reuse m x) {k : Nat} (h : Exact m x d k) :
    Minimum (Stream m x d) (16*k) :=
  ⟨(online r _ _).mpr h.1.1,fun _ e => h.1.2 _ ((online r _ _).mp e)⟩

theorem response_witness :
    Exact example16 (0,0) [0,0] 1 ∧ Exact Control.machine (0,0) [0,0] 2 ∧
    Exact Long.machine (0,0) [0,0] 4 := by
  obtain ⟨⟨_,_,a⟩,⟨_,_,b⟩,_,_,c⟩ := witnesses (0,0)
  exact ⟨a,b,c⟩

end React
end ObeliskV6.Bridges.ExchangeSelectors
