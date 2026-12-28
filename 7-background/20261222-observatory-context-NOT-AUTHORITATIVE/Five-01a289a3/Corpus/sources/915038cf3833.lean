import ObeliskV6.Bridges.ContactRoutes

/-! The choice here is three arbitrary updates on a fixed sixteen-state carrier, with visible XOR and tests on the reachable states. -/

namespace ObeliskV6.Bridges.ExchangeSelectors
open Obelisk.Readings.ClosureMemory
open Obelisk.Readings.PortRecovery (V xor F)
open ObeliskV6.Bridges.QuaternionFourClass
open ObeliskV6.Bridges.GluingRecovery
open ObeliskV6.Bridges.CosetTransport
/-! Arbitrary updates on two records. No assumed injection, surjection,
return, reachability, cancellation, or coherence of changed words.
All raw tests are only required on states reached from one preparation. -/
namespace React.Formation.Raw
open Return Joint Privilege
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096

abbrev Rules := Key → Move
variable {f : Rules} {x : X}

def run (f : Rules) (x : X) : Path → X
  | [] => x
  | i::w => f i (run f x w)
abbrev Reach (f : Rules) (x : X) := {y : X // ∃ w, run f x w = y}
def start (f : Rules) (x : X) : Reach f x := ⟨x,[],rfl⟩
def put (i : Key) (y : Reach f x) : Reach f x :=
  ⟨f i y.val,by obtain ⟨w,h⟩ := y.property; exact ⟨i::w,congrArg (f i) h⟩⟩
def play (w : Path) (y : Reach f x) : Reach f x :=
  match w with
  | [] => y
  | i::v => put i (play v y)

theorem play_val (w : Path) (y : Reach f x) : (play w y).val = run f y.val w := by
  induction w with
  | nil => rfl
  | cons i w ih => exact congrArg (f i) ih

theorem join (u v : Path) (x : X) (f : Rules) : run f x (u ++ v) = run f (run f x v) u := by
  induction u with
  | nil => rfl
  | cons i w ih => exact congrArg (f i) ih

abbrev T (y : Reach f x) := put 0 (put 1 (put 2 y))
abbrev U (y : Reach f x) := put 1 (put 0 (put 2 y))

structure ReachTests (f : Rules) (x : X) : Prop where
  vis : ∀ i (y : Reach f x), (put i y).val.1 = xor y.val.1 (key i)
  rep : ∀ i (y : Reach f x), put i (put i y) ≠ y
  tri : ∀ (y : Reach f x), T y ≠ y ∧ U y ≠ y ∧ T y ≠ U y
  reuse : Reads (fun p : Path × Path => (run f x p.1,run f x p.2))
    (fun p => run f x (p.1 ++ p.2))

abbrev Tests := ReachTests

theorem slide (r : Tests f x) (a b : Path)
    (e : play a (start f x) = play b (start f x)) (y : Reach f x) : play a y = play b y := by
  have h := congrArg Subtype.val e
  rw [play_val,play_val] at h
  obtain ⟨w,p⟩ := y.property
  apply Subtype.ext
  rw [play_val,play_val,← p,← join,← join]
  exact (fibres _ _).mp r.reuse (a,w) (b,w) (congrArg (fun z => (z,run f x w)) h)

def Base (y : Reach f x) := y.val.1 = x.1

theorem stays (r : Tests f x) {y : Reach f x} (e : Base y) :
    Base (T y) ∧ Base (U y) ∧ ∀ i, Base (put i (put i y)) := by
  simp only [Base,T,U,r.vis,show y.val.1 = x.1 from e]
  generalize x.1 = a; revert a; decide +kernel

theorem exhaust {a b c d y : Reach f x} (pa : Base a) (pb : Base b) (pc : Base c)
    (pd : Base d) (py : Base y) (ab : a ≠ b) (ac : a ≠ c) (ad : a ≠ d)
    (bc : b ≠ c) (bd : b ≠ d) (cd : c ≠ d) :
    y = a ∨ y = b ∨ y = c ∨ y = d := by
  have q : ∀ a b c d y : V, a ≠ b → a ≠ c → a ≠ d → b ≠ c → b ≠ d → c ≠ d →
      y = a ∨ y = b ∨ y = c ∨ y = d := by decide +kernel
  unfold Base at *
  simp only [ne_eq,Subtype.ext_iff,Prod.ext_iff,pa,pb,pc,pd,py,true_and] at ab ac ad bc bd cd ⊢
  exact q _ _ _ _ _ ab ac ad bc bd cd

end React.Formation.Raw

/-! A collapse to three cyclic values is impossible even on the reachable
set. It would make each square a generator of the same central cycle. -/
namespace React.Formation.Raw
open Return Joint Privilege
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096
variable {f : Rules} {x : X}
local notation "o" => start f x

theorem impossible (r : Tests f x) (cycle : T (T (T (T o))) = T o)
    (rev : U o = T (T o))
    (sq : ∀ i, put i (put i o) = T o ∨ put i (put i o) = T (T o)) : False := by
  have rev' (y : Reach f x) : U y = T (T y) := slide r [1,0,2] [0,1,2,0,1,2] rev y
  have cyc (y : Reach f x) : T (T (T (T y))) = T y :=
    slide r [0,1,2,0,1,2,0,1,2,0,1,2] [0,1,2] cycle y
  have comm (i : Key) (y : Reach f x) : T (put i y) = put i (T y) := by
    rcases sq i with h|h
    · have a (z : Reach f x) : T z = put i (put i z) := slide r [0,1,2] [i,i] h.symm z
      rw [a,a y]
    · have a (z : Reach f x) : T (T z) = put i (put i z) :=
        slide r [0,1,2,0,1,2] [i,i] h.symm z
      have b (z : Reach f x) : T z = put i (put i (put i (put i z))) :=
        (cyc z).symm.trans (by rw [a,a z])
      rw [b,b y]
  have co (i : Key) (y : Reach f x) : U (put i y) = put i (U y) := by
    rw [rev',rev',comm i y,comm i (T y)]
  have cross (y : Reach f x) : put 2 (put 2 (put 0 y)) = put 0 (put 2 (put 2 y)) := by
    rcases sq 2 with h|h
    · have a (z : Reach f x) : put 2 (put 2 z) = T z := slide r [2,2] [0,1,2] h z
      rw [a,a y,comm]
    · have a (z : Reach f x) : put 2 (put 2 z) = T (T z) :=
        slide r [2,2] [0,1,2,0,1,2] h z
      rw [a,a y,comm 0 y,comm 0 (T y)]
  have aa (y : Reach f x) : T (T y) = put 0 (put 1 (T (put 2 y))) := by
    exact congrArg (fun z => put 0 (put 1 z)) (comm 2 y).symm
  have bb (y : Reach f x) : U (U y) = put 1 (put 0 (U (put 2 y))) := by
    exact congrArg (fun z => put 1 (put 0 z)) (co 2 y).symm
  have same (y : Reach f x) : T (T (put 0 y)) = put 0 (U (U y)) := by
    rw [aa,bb]
    exact congrArg (fun z => put 0 (put 1 (put 0 (put 1 z)))) (cross y)
  have eq (y : Reach f x) : T (T (put 0 y)) = T (put 0 y) := by
    rw [same,rev',rev',cyc,comm]
  exact (r.tri (T (put 0 o))).1 (eq o)

theorem no_three (r : Tests f x) (cycle : T (T (T (T o))) = T o)
    (small : ∀ y : Reach f x, Base y → y ≠ o → y = T o ∨ y = T (T o) ∨ y = T (T (T o))) :
    False := by
  have no (w : Path) (h : play w o = T (T (T o))) (n : ∀ y : Reach f x, play w y ≠ y) :
      False :=
    n (T o) ((slide r w [0,1,2,0,1,2,0,1,2] h (T o)).trans cycle)
  obtain ⟨_,u,s⟩ := stays r (y := o) rfl
  apply impossible r cycle
  · rcases small (U o) u (r.tri o).2.1 with h|h|h
    · exact False.elim ((r.tri o).2.2 h.symm)
    · exact h
    · exact False.elim (no [1,0,2] h (fun y => (r.tri y).2.1))
  · intro i
    rcases small _ (s i) (r.rep i o) with h|h|h
    · exact .inl h
    · exact .inr h
    · exact False.elim (no [i,i] h (r.rep i))

end React.Formation.Raw

/-! If no word returns the first triangle to the preparation, each
nonempty continuation of it misses the preparation. A two-cycle below
it would force a right-fixed fourth value, and hence a fifth slot. -/
namespace React.Formation.Raw
open Return Joint Privilege
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096
variable {f : Rules} {x : X}
local notation "o" => start f x

def Lost (f : Rules) (x : X) := ∀ w, play w (T (start f x)) ≠ start f x

theorem no_pair (r : Tests f x) (lost : Lost f x) (w : Path)
    (p : Base (play w (T o))) (s : play w (T (T o)) = T (play w (T o)))
    (q : T (T (play w (T o))) = play w (T o)) : False := by
  let y := play w (T o)
  let z := U y
  have ty : Base (T y) := (stays r p).1
  have uz : Base z := (stays r p).2.1
  have full {a : Reach f x} (e : Base a) :=
    exhaust (a := o) rfl p ty uz e (lost w).symm (lost (0::1::2::w)).symm
      (lost (1::0::2::w)).symm (r.tri y).1.symm (r.tri y).2.1.symm (r.tri y).2.2
  have eq : U (T y) = z := by
    rcases full (stays r ty).2.1 with h|h|h|h
    · exact False.elim (lost (1::0::2::0::1::2::w) h)
    · exact False.elim ((r.tri (T y)).2.2 (q.trans h.symm))
    · exact False.elim ((r.tri (T y)).2.1 h)
    · exact h
  have add (a b : Path) (y : Reach f x) : play (a ++ b) y = play a (play b y) := by
    apply Subtype.ext; rw [play_val,play_val,play_val,join]
  let l := w ++ [0,1,2]
  have first : play l o = y := add w [0,1,2] o
  have second : play l (T o) = T y := (add w [0,1,2] (T o)).trans s
  have fixed : play (1::0::2::l) (T o) = z := (congrArg U second).trans eq
  have diff (a : Path) (e : play a (T o) ≠ play a o) : T z ≠ play a o := by
    intro h
    have h' : play (0::1::2::1::0::2::l) o = play a o := (congrArg T (congrArg U first)).trans h
    exact e ((slide r _ _ h' (T o)).symm.trans ((congrArg T fixed).trans h))
  have k : play l (T o) ≠ play l o := fun h =>
    (r.tri y).1 (second.symm.trans (h.trans first))
  have j : play (0::1::2::l) (T o) ≠ play (0::1::2::l) o := fun h =>
    (r.tri (T y)).1 ((congrArg T second).symm.trans (h.trans (congrArg T first)))
  rcases full (stays r uz).1 with h|h|h|h
  · exact lost (0::1::2::1::0::2::w) h
  · exact diff l k (h.trans first.symm)
  · exact diff _ j (h.trans (congrArg T first).symm)
  · exact (r.tri z).1 h

theorem returns (r : Tests f x) : ∃ w, play w (T o) = o := by
  apply Classical.byContradiction
  intro no
  have lost : Lost f x := fun w h => no ⟨w,h⟩
  have a := (stays r (y := o) rfl).1
  have b := (stays r a).1
  have c := (stays r b).1
  have full {y : Reach f x} (p : Base y) :=
    exhaust (a := o) rfl a b c p (lost []).symm (lost [0,1,2]).symm
      (lost [0,1,2,0,1,2]).symm (r.tri (T o)).1.symm
      (fun h => no_pair r lost [] a rfl h.symm) (r.tri (T (T o))).1.symm
  apply no_three r
  · rcases full (stays r c).1 with h|h|h|h
    · exact False.elim (lost [0,1,2,0,1,2,0,1,2] h)
    · exact h
    · exact False.elim (no_pair r lost [0,1,2] b rfl h)
    · exact False.elim ((r.tri (T (T (T o)))).1 h)
  · exact fun _ p n => (full p).resolve_left n

end React.Formation.Raw

/-! Lift an injection of the reachable subset by fixing its complement.
Finiteness then gives surjectivity. The derived return of ABC supplies
a left inverse on the reachable subset by reuse. -/
namespace React.Formation.Raw
open Return Joint Privilege
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096
variable {f : Rules} {x : X}
local notation "o" => start f x

def OneOne (a : Reach f x → Reach f x) := ∀ y z, a y = a z → y = z

theorem surj {a : Reach f x → Reach f x} (h : OneOne a) (y : Reach f x) :
    ∃ z, a z = y := by
  classical
  let g (s : X) := if p : ∃ w, run f x w = s then (a ⟨s,p⟩).val else s
  have injG (u v : X) (e : g u = g v) : u = v := by
    unfold g at e
    split at e <;> split at e
    · exact congrArg Subtype.val (h _ _ (Subtype.ext e))
    · rename_i p n
      exact False.elim (n (e ▸ (a ⟨u,p⟩).property))
    · rename_i n p
      exact False.elim (n (e.symm ▸ (a ⟨v,p⟩).property))
    · exact e
  have injN (s t : X) (e : name s = name t) : s = t :=
    (pack_state _).symm.trans ((congrArg state e).trans (pack_state _))
  have same : ∀ i : Fin 16, name (state i) = i := by decide +kernel
  obtain ⟨i,e⟩ := onto_fin (fun i => name (g (state i))) (fun i j e =>
    (same i).symm.trans ((congrArg name (injG _ _ (injN _ _ e))).trans (same j))) (name y.val)
  have q := injN _ _ e
  change g (state i) = y.val at q
  unfold g at q
  split at q
  · exact ⟨_,Subtype.ext q⟩
  · rename_i n; exact False.elim (n (q.symm ▸ y.property))

theorem cancel (r : Tests f x) (i : Key) : OneOne (put (f := f) (x := x) i) := by
  obtain ⟨w,e⟩ := returns r
  have l : play (w ++ [0,1,2]) o = play [] o := by
    apply Subtype.ext; rw [play_val,join,← play_val (y := o),← play_val]
    exact congrArg Subtype.val e
  have left (y : Reach f x) : play w (T y) = y := by
    have h := congrArg Subtype.val (slide r _ _ l y)
    rw [play_val,join] at h
    exact Subtype.ext ((play_val _ _).trans h)
  have t : OneOne (T (f := f) (x := x)) :=
    fun a b p => (left a).symm.trans ((congrArg (play w) p).trans (left b))
  have c : OneOne (put (f := f) (x := x) 2) :=
    fun a b p => t _ _ (congrArg (fun z => put 0 (put 1 z)) p)
  have ab : OneOne (fun y : Reach f x => put 0 (put 1 y)) := by
    intro y z p
    obtain ⟨u,rfl⟩ := surj c y
    obtain ⟨v,rfl⟩ := surj c z
    exact congrArg (put 2) (t u v p)
  have b : OneOne (put (f := f) (x := x) 1) := fun y z p => ab _ _ (congrArg (put 0) p)
  rcases (by decide : ∀ a : Key, a = 0 ∨ a = 1 ∨ a = 2) i with rfl|rfl|rfl
  · intro y z p
    obtain ⟨u,rfl⟩ := surj b y
    obtain ⟨v,rfl⟩ := surj b z
    exact congrArg (put 1) (ab u v p)
  · exact b
  · exact c

theorem keep (r : Tests f x) (w : Path) : OneOne (play (f := f) (x := x) w) := by
  induction w with
  | nil => exact fun _ _ e => e
  | cons i w ih => exact fun _ _ e => ih _ _ (cancel r i _ _ e)

end React.Formation.Raw

/-! Four slots are forced over the initial visible value. A translation
carries the four different states into each remaining fibre. -/
namespace React.Formation.Raw
open Return Joint Privilege
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096
variable {f : Rules} {x : X}
local notation "o" => start f x

theorem fourth (r : Tests f x) : ∃ y : Reach f x, Base y ∧ y ≠ o ∧ y ≠ T o ∧ y ≠ U o := by
  apply Classical.byContradiction
  intro no
  have small {y : Reach f x} (p : Base y) : y = o ∨ y = T o ∨ y = U o := by
    by_cases a : y = o
    · exact .inl a
    by_cases b : y = T o
    · exact .inr (.inl b)
    exact .inr (.inr (Classical.byContradiction fun k => no ⟨y,p,a,b,k⟩))
  have a := (stays r (y := o) rfl).1
  have b := (stays r a).1
  have t : T (T o) = U o := by
    rcases small b with h|h|h
    · rcases small (stays r a).2.1 with e|e|e
      · exact False.elim ((r.tri (T o)).2.2 (h.trans e.symm))
      · exact False.elim ((r.tri (T o)).2.1 e)
      · exact False.elim ((r.tri o).1 (keep r [1,0,2] _ _ e))
    · exact False.elim ((r.tri (T o)).1 h)
    · exact h
  have c : T (T (T o)) = o := by
    rcases small (stays r b).1 with h|h|h
    · exact h
    · exact False.elim ((r.tri o).2.1 (t.symm.trans (keep r [0,1,2] _ _ h)))
    · exact False.elim ((r.tri (T (T o))).1 (h.trans t.symm))
  exact no_three r (congrArg T c) (fun _ p n =>
    ((small p).resolve_left n).imp_right fun h => .inl (h.trans t.symm))

theorem all_slots (r : Tests f x) (y : X) : ∃ w, run f x w = y := by
  obtain ⟨d,p,da,db,dc⟩ := fourth r
  obtain ⟨a,b,_⟩ := stays r (y := o) rfl
  have shift : ∃ w, ∀ z : Reach f x, Base z → (play w z).val.1 = y.1 := by
    by_cases e : x.1 = y.1
    · exact ⟨[],fun z q => Eq.trans q e⟩
    obtain ⟨i,h⟩ := (by decide +kernel : ∀ a b : V, a ≠ b → ∃ i, xor a (key i) = b) _ _ e
    exact ⟨[i],fun z q => (r.vis i z).trans (by rw [show z.val.1 = x.1 from q,h])⟩
  obtain ⟨w,h⟩ := shift
  have sep {i j : Reach f x} (l : Base i) (k : Base j) (n : i ≠ j) :
      (play w i).val.2 ≠ (play w j).val.2 :=
    fun e => n (keep r w _ _ (Subtype.ext (Prod.ext ((h i l).trans (h j k).symm) e)))
  have out {i : Reach f x} (l : Base i) (e : y.2 = (play w i).val.2) :
      ∃ w, run f x w = y := by
    obtain ⟨u,g⟩ := (play w i).property
    exact ⟨u,g.trans (Prod.ext (h i l) e.symm)⟩
  have q : ∀ a b c d y : V, a ≠ b → a ≠ c → a ≠ d → b ≠ c → b ≠ d → c ≠ d →
      y = a ∨ y = b ∨ y = c ∨ y = d := by decide +kernel
  have e : Base o := rfl
  rcases q _ _ _ _ y.2 (sep e a (r.tri o).1.symm) (sep e b (r.tri o).2.1.symm)
    (sep e p da.symm) (sep a b (r.tri o).2.2) (sep a p db.symm) (sep b p dc.symm) with l|l|l|l
  · exact out e l
  · exact out a l
  · exact out b l
  · exact out p l

theorem covers (r : Tests f x) (i : Key) : Covers (f i) (key i) := by
  refine ⟨fun y => r.vis i ⟨y,all_slots r y⟩,fun y z e => ?_,fun y => ?_⟩
  · exact congrArg Subtype.val (cancel r i ⟨y,all_slots r y⟩ ⟨z,all_slots r z⟩ (Subtype.ext e))
  · obtain ⟨z,e⟩ := surj (cancel r i) ⟨y,all_slots r y⟩
    exact ⟨z.val,congrArg Subtype.val e⟩

end React.Formation.Raw

/-! Every genuine endpoint distinction can be used on either side of a
composition. After any such use a common probe can send one alternative
to any specified target and the other elsewhere, with a common undo.
The theorem supplies experiments, without postulating a controller. -/
namespace React.Formation.Raw
open Return Joint Privilege
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096
variable {f : Rules} {x : X}
local notation "o" => start f x

theorem inject (r : Tests f x) (w : Path) (y z : X) (e : run f y w = run f z w) : y = z := by
  let a : Reach f x := ⟨y,all_slots r y⟩
  let b : Reach f x := ⟨z,all_slots r z⟩
  exact congrArg Subtype.val (keep r w a b (Subtype.ext (by rw [play_val,play_val]; exact e)))

theorem onto_word (r : Tests f x) (w : Path) (y : X) : ∃ z, run f z w = y := by
  obtain ⟨z,e⟩ := surj (keep r w) ⟨y,all_slots r y⟩
  exact ⟨z.val,(play_val w z).symm.trans (congrArg Subtype.val e)⟩

theorem transfer (r : Tests f x) (a b : Path) (e : run f x a = run f x b) (y : X) :
    run f y a = run f y b := by
  obtain ⟨w,rfl⟩ := all_slots r y
  rw [← join,← join]
  exact (fibres _ _).mp r.reuse (a,w) (b,w) (congrArg (fun z => (z,run f x w)) e)

theorem uniform_eq (r : Tests f x) (a b : Path) (y z : X) (e : run f y a = run f y b) :
    run f z a = run f z b := by
  obtain ⟨w,rfl⟩ := all_slots r y
  obtain ⟨v,rfl⟩ := onto_word r w z
  rw [← join,← join] at e ⊢
  exact transfer r _ _ e v

theorem survives (r : Tests f x) (u v l t : Path) (y : X) :
    run f y (l ++ u ++ t) ≠ run f y (l ++ v ++ t) ↔ run f x u ≠ run f x v := by
  simp only [join]
  exact ⟨fun n e => n (congrArg (fun s => run f s l) (transfer r _ _ e _)),
    fun n e => n (uniform_eq r _ _ _ _ (inject r l _ _ e))⟩

theorem probe (r : Tests f x) (y z goal : X) (d : y ≠ z) :
    ∃ a b, run f y a = goal ∧ run f z a ≠ goal ∧ ∀ t, run f (run f t a) b = t := by
  obtain ⟨w,rfl⟩ := all_slots r y
  obtain ⟨u,e⟩ := all_slots r goal
  obtain ⟨t,h⟩ := onto_word r w x
  obtain ⟨p,rfl⟩ := all_slots r t
  have back (v) : run f (run f v w) p = v := by
    apply inject r w
    have l : run f x (w ++ p) = run f x [] := (join _ _ _ _).trans h
    have k := transfer r _ _ l (run f v w)
    rw [join] at k
    exact k
  let a := u ++ p
  have yes : run f (run f x w) a = goal := by unfold a; rw [join,back,e]
  obtain ⟨q,hq⟩ := onto_word r a x
  obtain ⟨b,rfl⟩ := all_slots r q
  have k : run f x (a ++ b) = run f x [] := (join _ _ _ _).trans hq
  have undo (v) : run f (run f v a) b = v := by
    apply inject r a
    exact (join _ _ _ _).symm.trans (transfer r _ _ k (run f v a))
  exact ⟨a,b,yes,fun h => d (inject r a _ _ (yes.trans h.symm)),
    undo⟩

end React.Formation.Raw

/-! Separate the local tests from composition. On a finite orbit,
preserving distinctions under preparation changes already entails
composability. A right-context injection on representatives is onto. -/
namespace React.Formation.Raw
open Return Joint Privilege
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096
variable {f : Rules} {x : X}
local notation "o" => start f x

def Compose (f : Rules) (x : X) :=
  Reads (fun p : Path × Path => (run f x p.1,run f x p.2)) (fun p => run f x (p.1 ++ p.2))
def Right (f : Rules) (x : X) := ∀ u v t, run f x u ≠ run f x v →
    run f x (u ++ t) ≠ run f x (v ++ t)
def Both (f : Rules) (x : X) := ∀ u v l t y, run f x u ≠ run f x v →
    run f y (l ++ u ++ t) ≠ run f y (l ++ v ++ t)

theorem sufficient (p : Right f x) : Compose f x := by
  classical
  let rep (y : Reach f x) := Classical.choose y.property
  have val (y : Reach f x) : run f x (rep y) = y.val := Classical.choose_spec y.property
  let move (t : Path) (y : Reach f x) : Reach f x := ⟨run f x (rep y ++ t),_,rfl⟩
  have e (u t) (y : Reach f x) (h : run f x (u ++ t) = (move t y).val) :
      run f x u = y.val :=
    (Classical.byContradiction fun n => p u (rep y) t n h).trans (val y)
  have injM (t) : OneOne (move t) := fun y z h =>
    Subtype.ext ((val y).symm.trans (e _ _ z (congrArg Subtype.val h)))
  have transport (u v t : Path) (h : run f x u = run f x v) :
      run f x (u ++ t) = run f x (v ++ t) := by
    obtain ⟨y,a⟩ := surj (injM t) ⟨run f x (u ++ t),_,rfl⟩
    obtain ⟨z,b⟩ := surj (injM t) ⟨run f x (v ++ t),_,rfl⟩
    have l := congrArg Subtype.val a.symm
    have k := congrArg Subtype.val b.symm
    have yz : y = z := Subtype.ext ((e u t y l).symm.trans (h.trans (e v t z k)))
    exact l.trans ((congrArg (fun q => (move t q).val) yz).trans k.symm)
  apply (fibres _ _).mpr
  rintro ⟨u,t⟩ ⟨v,l⟩ h
  obtain ⟨a,b⟩ := Prod.mk.inj h
  exact (transport u v t a).trans ((join _ _ _ _).trans
    ((congrArg (fun z => run f z v) b).trans (join _ _ _ _).symm))

theorem exact_boundary
    (vis : ∀ i (y : Reach f x), (put i y).val.1 = xor y.val.1 (key i))
    (rep : ∀ i (y : Reach f x), put i (put i y) ≠ y)
    (tri : ∀ (y : Reach f x), T y ≠ y ∧ U y ≠ y ∧ T y ≠ U y) :
    (Compose f x ↔ Both f x) ∧ (Compose f x ↔ Right f x) := by
  have a : Compose f x → Both f x :=
    fun p u v l t y => (survives ⟨vis,rep,tri,p⟩ u v l t y).mpr
  have b : Both f x → Right f x := fun p u v t => p u v [] t x
  exact ⟨⟨a,fun p => sufficient (b p)⟩,fun p => b (a p),sufficient⟩

end React.Formation.Raw

/-! A fully reachable two-record machine passing even the six triangle
and six order comparisons. A single command can erase the just formed
order distinction. Values in each row are encoded as 4 visible + hidden. -/
namespace React.Formation.Raw
open Return Joint Privilege
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096
variable {f : Rules} {x : X}
local notation "o" => start f x

def num (y : X) := 4*y.1.val+y.2.val
def slot (n : Nat) : X := (⟨n/4%4,by omega⟩,⟨n%4,by omega⟩)
def collapse (i : Key) (y : X) : X :=
  let rows : List (List Nat) := [
    [4,5,5,7,1,0,1,0,15,13,12,12,8,8,9,11],
    [9,10,10,8,12,15,15,13,0,3,0,2,6,4,6,7],
    [14,15,12,15,11,9,9,10,6,4,5,7,3,2,1,0]]
  slot ((rows[i.val]!).getD (num y) 0)
def route (y : X) : Path :=
  let ws : List Path := [[],[0,0],[1,2,0],[2,1,0],[0],[2,1,0,0],[1,1,0],[0,2,1,0],
    [0,1,0],[1],[1,0,0],[2,0],[1,0],[0,1],[2],[2,2,1,0]]
  ws[num y]!

attribute [local instance] allX
theorem local_tests :
    (∀ y : X, run collapse (0,0) (route y) = y) ∧
    (∀ i y, (collapse i y).1 = xor y.1 (key i) ∧ collapse i (collapse i y) ≠ y) ∧
    (∀ i j k, perm i j k → ∀ y, collapse i (collapse j (collapse k y)) ≠ y ∧
      collapse i (collapse j y) ≠ collapse j (collapse i y)) := by
  unfold perm
  decide +kernel

theorem loss :
    run collapse (0,0) [0,1,2] = (0,1) ∧ run collapse (0,0) [1,0,2] = (0,3) ∧
    run collapse (0,0) [2,0,1,2] = (3,3) ∧ run collapse (0,0) [2,1,0,2] = (3,3) ∧
    ¬Compose collapse (0,0) := by
  refine ⟨rfl,rfl,rfl,rfl,fun c => ?_⟩
  have test : Tests collapse (0,0) := by
    refine ⟨fun i y => (local_tests.2.1 i y.val).1,
      fun i y h => (local_tests.2.1 i y.val).2 (congrArg Subtype.val h),fun y => ?_,c⟩
    have a := local_tests.2.2 0 1 2 (by unfold perm; decide)
    have b := local_tests.2.2 1 0 2 (by unfold perm; decide)
    exact ⟨fun h => (a _).1 (congrArg Subtype.val h),fun h => (b _).1 (congrArg Subtype.val h),
      fun h => (a (collapse 2 y.val)).2 (congrArg Subtype.val h)⟩
  exact (by decide : (0,1) ≠ ((0,3) : X)) (inject test [2] (0,1) (0,3) rfl)

end React.Formation.Raw

/-! A local test using only generator pairs. Three maps on reachable
states act like the original commands at the preparation and commute
across the two positions. Their existence is characterized, not inferred
from the bare local comparisons. No laws within a row are stipulated. -/
namespace React.Formation.Raw
open Return Joint Privilege
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096
variable {f : Rules} {x : X}
local notation "o" => start f x

def Interchange (f : Rules) (x : X) := ∃ h : Key → Reach f x → Reach f x,
  (∀ i, h i (start f x) = put i (start f x)) ∧
  ∀ i j y, h i (put j y) = put j (h i y)

theorem local_iff : Interchange f x ↔ Compose f x := by
  constructor
  · rintro ⟨h,a,b⟩
    have one (i : Key) (w : Path) : h i (play w o) = play (w ++ [i]) o := by
      induction w with
      | nil => exact a i
      | cons j w ih => exact (b i j _).trans (congrArg (put j) ih)
    have extend (v : Path) : ∀ w u, play w o = play u o → play (w ++ v) o = play (u ++ v) o := by
      induction v with
      | nil => simp
      | cons i v ih =>
        intro w u e
        have k := ih (w ++ [i]) (u ++ [i]) (by rw [← one,← one,e])
        simpa using k
    apply (fibres _ _).mpr
    rintro ⟨w,v⟩ ⟨u,t⟩ eq
    obtain ⟨l,k⟩ := Prod.mk.inj eq
    have e := congrArg Subtype.val (extend v w u (Subtype.ext (by rw [play_val,play_val]; exact l)))
    rw [play_val,play_val] at e
    exact e.trans ((join _ _ _ _).trans
      ((congrArg (fun z => run f z u) k).trans (join _ _ _ _).symm))
  · intro c
    let h (i : Key) (y : Reach f x) := play (Classical.choose y.property ++ [i]) o
    have k (i : Key) (w : Path) : h i (play w o) = play (w ++ [i]) o := by
      have a := Classical.choose_spec (play w o).property
      have code := a.trans (play_val w o)
      apply Subtype.ext
      unfold h
      rw [play_val,play_val (w ++ [i]) o]
      exact (fibres _ _).mp c (Classical.choose (play w o).property,[i]) (w,[i])
        (congrArg (fun z => (z,run f x [i])) code)
    refine ⟨h,fun i => k i [],fun i j y => ?_⟩
    obtain ⟨w,e⟩ := y.property
    have eq : play w o = y := Subtype.ext ((play_val _ _).trans e)
    rw [← eq,k]
    exact k i (j::w)

theorem forced (r : Tests f x) {h : Key → Reach f x → Reach f x}
    (a : ∀ i, h i o = put i o) (b : ∀ i j y, h i (put j y) = put j (h i y))
    (i : Key) : OneOne (h i) := by
  have one (w : Path) : h i (play w o) = play (w ++ [i]) o := by
    induction w with
    | nil => exact a i
    | cons j w ih => exact (b i j _).trans (congrArg (put j) ih)
  intro y z e
  obtain ⟨u,l⟩ := y.property
  obtain ⟨v,k⟩ := z.property
  have left : play u o = y := Subtype.ext ((play_val _ _).trans l)
  have right : play v o = z := Subtype.ext ((play_val _ _).trans k)
  rw [← left,← right,one,one] at e
  have p := congrArg Subtype.val e
  rw [play_val,play_val,join,join] at p
  exact Subtype.ext (l.symm.trans ((uniform_eq r u v _ _ p).trans k))

end React.Formation.Raw

/-! The other two order tests are used only to enter the earlier
three-pair classification. Reversibility and all triangle rotations
are already consequences. -/
namespace React.Formation.Raw
open Return Joint Privilege
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096
variable {f : Rules} {x : X}
local notation "o" => start f x

def OtherOrders (f : Rules) := ∀ y,
  f 0 (f 2 y) ≠ f 2 (f 0 y) ∧ f 1 (f 2 y) ≠ f 2 (f 1 y)

def machine (r : Tests f x) (p : OtherOrders f) : Machine where
  P := f 0
  Q := f 1
  R := f 2
  p := covers r 0
  q := covers r 1
  r := covers r 2
  repeats y := by
    have a (i) (e : f i (f i y) = y) := r.rep i ⟨y,all_slots r y⟩ (Subtype.ext e)
    exact ⟨a 0,a 1,a 2⟩
  persists y := by
    have a (z) : f 0 (f 1 (f 2 z)) ≠ z :=
      fun e => (r.tri ⟨z,all_slots r z⟩).1 (Subtype.ext e)
    have b (z) : f 1 (f 0 (f 2 z)) ≠ z :=
      fun e => (r.tri ⟨z,all_slots r z⟩).2.1 (Subtype.ext e)
    exact ⟨a y,b y,fun e => b _ (congrArg (fun t => f 1 (f 0 t)) e),
      fun e => a _ (congrArg (fun t => f 0 (f 1 t)) e)⟩
  order y := by
    obtain ⟨z,rfl⟩ := (covers r 2).2.2 y
    exact fun e => (r.tri ⟨z,all_slots r z⟩).2.2 (Subtype.ext e)
  pr y := (p y).1
  qr y := (p y).2

theorem agrees (r : Tests f x) (p : OtherOrders f) (y : X) (w : Path) :
    Joint.actual (machine r p) y w = run f y w := by
  induction w with
  | nil => rfl
  | cons i w ih =>
    rw [Joint.actual,ih]
    rcases (by decide : ∀ a : Key, a = 0 ∨ a = 1 ∨ a = 2) i with rfl|rfl|rfl <;> rfl

theorem composed (r : Tests f x) (p : OtherOrders f) : Reuse (machine r p) x := by
  unfold Reuse
  simp only [agrees]
  exact r.reuse

theorem from_machine {m : Machine} (r : Reuse m x) : Tests (step m) x := by
  have h (w : Path) : run (step m) x w = Joint.actual m x w := by
    induction w with
    | nil => rfl
    | cons i w ih => exact congrArg (step m i) ih
  refine ⟨fun i y => projection m i _,fun i y e => square m i _ (congrArg Subtype.val e),
    fun y => ?_,by simp only [h]; exact r⟩
  exact ⟨fun e => (m.persists y.val).1 (congrArg Subtype.val e),
    fun e => (m.persists y.val).2.1 (congrArg Subtype.val e),
    fun e => m.order (m.R y.val) (congrArg Subtype.val e)⟩

theorem reach_witness :
    Tests (step Control.machine) (0,0) ∧ ∀ y, ∃ w, run (step Control.machine) (0,0) w = y := by
  have r := from_machine (witnesses (0,0)).2.1.1
  exact ⟨r,all_slots r⟩

end React.Formation.Raw
end ObeliskV6.Bridges.ExchangeSelectors
