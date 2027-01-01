/-
Caught.lean -- what could anyone inside ever find wrong? Lean 4.15.0, core only. No `sorry`. Imports AuditInside.
(Header rewritten after `AuditCaught`, which looked at readers that compare notes as well.)
Evidence from inside is here one thing that is there, with all that went into it. `Can L z`: some world that keeps the rule L has z.
`FromInside H`: wherever H is broken, some thing that is there shows it: no world that keeps H has it. (`AuditCaught.Notes`: the same for some things that are there, together.)
1. `only_forbids_things`   H can be tested from inside just if it says, of things, which may be there, and no more. `nothing_missing_shows`: so what is missing never shows. With notes as well (`AuditCaught.notes_forbid_too`).
   `inside_is_testable`    what can be tested from inside can be tested by a record. (Not the other way: "in step".)
2. `all_leaves_the_law`    let L be kept by some world in which all of it is made. Then what follows from L and can be tested from inside follows from the law of what may act. In truth from less: from who may act with whom (`AuditCaught.just_the_law`, with notes as well).
   `none_of_these`         so: all of it, it goes on, each two get compared, going by any clock (in step is one): none of them adds anything that can be tested from inside. `nor_first_come`: nor does first come first served.
   `the_law_is_tested`     that only things that can be made are there, can be.
   `only_points_at_things` the other way: a claim can be found right from inside just if it says that some thing of a kind is there. `all_of_it_is_never_seen`: so "all of it" is never found right either.
3. If the one who reads does not know the start. `Table`: a comparison of start items, both ways the same, silent to itself; it adds up over makers (`net`). `all` lists each start item once. This covers every start in which comparing adds up (`AuditCaught.every_adding_net`).
   `never_the_sum`         whatever the start: no thing has behind it x with y, x with z, and x with [y, z]. `never_itself`, `never_twins`: nor a thing with itself, nor [u, v] with [v, u].
   `from_any_start`        a thing could be there from some start just if there is a comparison by which all acts behind it are between others. (That ALL things together fit one start can take readers that compare notes: `AuditCaught.start_needs_notes`.)
-/
import AuditInside
namespace Caught
open Audit44 Th Happen OneLine Clock Sure Inside
variable {S K : Type}
/-- some world that keeps L has z -/
def Can (L : World (List (Act S)) → Prop) (z : Th S) : Prop := ∃ W h, L W ∧ W.shows h ∧ There h z
/-- z is there in W at some time -/
def In (W : World (List (Act S))) (z : Th S) : Prop := ∃ h, W.shows h ∧ There h z
def FromInside (H : World (List (Act S)) → Prop) : Prop := ∀ W, ¬ H W → ∃ z, In W z ∧ ¬ Can H z
/-- **From inside a rule only says which things may be there.** -/
theorem only_forbids_things (H : World (List (Act S)) → Prop) : FromInside H ↔ ∃ may : Th S → Prop, ∀ W, H W ↔ ∀ z, In W z → may z := by
  constructor
  · exact fun t => ⟨Can H, fun W => ⟨fun k _ ⟨h, s, m⟩ => ⟨W, h, k, s, m⟩, fun a => Classical.byContradiction fun n => by obtain ⟨z, i, c⟩ := t W n; exact c (a z i)⟩⟩
  · rintro ⟨may, e⟩ W n
    refine Classical.byContradiction fun none => n ((e W).2 fun z i => Classical.byContradiction fun m => none ⟨z, i, fun ⟨V, h, k, s, t⟩ => m ((e V).1 k z ⟨h, s, t⟩)⟩)
/-- **What is missing never shows.** -/
theorem nothing_missing_shows {H : World (List (Act S)) → Prop} (t : FromInside H) {W W' : World (List (Act S))} (k : H W') (less : ∀ z, In W z → In W' z) : H W := by
  obtain ⟨may, e⟩ := (only_forbids_things H).1 t; exact (e W).2 fun z i => (e W').1 k z (less z i)
theorem inside_is_testable {H : World (List (Act S)) → Prop} (t : FromInside H) : Testable H := fun W n => by
  obtain ⟨z, ⟨h, s, m⟩, c⟩ := t W n; exact ⟨h, s, fun V sv k => c ⟨V, h, k, sv, m⟩⟩
/-- **Where all of it is made, only the law of what may act is left to test.** -/
theorem all_leaves_the_law (N : Net S K) {L T : World (List (Act S)) → Prop} {V : World (List (Act S))} (k : L V) (a : All N V) (t : FromInside T) (follows : ∀ W, L W → T W) : ∀ W, Always (Lawful N) W → T W := fun W l =>
  nothing_missing_shows t (follows V k) fun z ⟨h, s, m⟩ => a z (lawful_right N (l h s) z m)
/-- the law of what may act, as a rule on worlds: only what can be made is there -/
def Only (N : Net S K) (W : World (List (Act S))) : Prop := ∀ z, In W z → Right N z
theorem the_law_is_tested (N : Net S K) : FromInside (Only N) := (only_forbids_things _).2 ⟨Right N, fun _ => Iff.rfl⟩
/-- **None of these adds anything that can be tested from inside.** f: any clock. -/
theorem none_of_these (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) (new : ∀ a b, N.other a b = true → N.other (N.plus a b) b = true) {x y : S} (xy : N.other (N.k x) (N.k y) = true) {f : Th S → Nat} (c : IsClock f) {T : World (List (Act S)) → Prop} (t : FromInside T)
    (follows : ∀ W, W.shows [] → One W → Always (Lawful N) W → All N W → GoesOn W → Forced.EachTwo N W → Always (By N f) W → T W) : ∀ W, Always (Lawful N) W → T W := by
  obtain ⟨V, i, one, l, b, a⟩ := by_world N all every c
  have each : Forced.EachTwo N V := fun h u v w tu tv o => by
    have r := lawful_right N (l h w); obtain ⟨g, sg, tg⟩ := a (two u v) ⟨r u tu, r v tv, o⟩; exact ⟨g, sg, .inl tg⟩
  exact all_leaves_the_law N (L := fun W => W.shows [] ∧ One W ∧ Always (Lawful N) W ∧ All N W ∧ GoesOn W ∧ Forced.EachTwo N W ∧ Always (By N f) W) (V := V) ⟨i, one, l, a, all_is_going_on N new xy one a, each, b⟩ a t fun W k => follows W k.1 k.2.1 k.2.2.1 k.2.2.2.1 k.2.2.2.2.1 k.2.2.2.2.2.1 k.2.2.2.2.2.2
theorem nor_first_come (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) (new : ∀ a b, N.other a b = true → N.other (N.plus a b) b = true) {x y : S} (xy : N.other (N.k x) (N.k y) = true) {T : World (List (Act S)) → Prop} (t : FromInside T)
    (follows : ∀ W, Always (Queue.Queue N) W → All N W → T W) : ∀ W, Always (Lawful N) W → T W := by
  obtain ⟨V, i, _, l, q, g⟩ := Queue.queue_world N all every new xy
  exact all_leaves_the_law N (L := fun W => Always (Queue.Queue N) W ∧ All N W) ⟨q, Queue.queue_is_all N all every i l q g⟩ (Queue.queue_is_all N all every i l q g) t fun W k => follows W k.1 k.2
/-- wherever H holds, some thing that is there shows it: whatever has it keeps H -/
def Seen (H : World (List (Act S)) → Prop) : Prop := ∀ W, H W → ∃ z, In W z ∧ ∀ V, In V z → H V
/-- **Found right from inside: that some thing of a kind is there.** -/
theorem only_points_at_things (H : World (List (Act S)) → Prop) : Seen H ↔ ∃ such : Th S → Prop, ∀ W, H W ↔ ∃ z, In W z ∧ such z := by
  constructor
  · exact fun t => ⟨fun z => ∀ V, In V z → H V, fun W => ⟨fun k => t W k, fun ⟨z, i, s⟩ => s W i⟩⟩
  · rintro ⟨such, e⟩ W k
    obtain ⟨z, i, s⟩ := (e W).1 k; exact ⟨z, i, fun V j => (e V).2 ⟨z, j, s⟩⟩
theorem all_of_it_is_never_seen (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) (new : ∀ a b, N.other a b = true → N.other (N.plus a b) b = true) {x y : S} (xy : N.other (N.k x) (N.k y) = true) : ¬ Seen fun W => Always (Lawful N) W ∧ All N W := fun t => by
  obtain ⟨V, _, _, l, _, a⟩ := by_world N all every (depth_is_a_clock (S := S))
  obtain ⟨z, ⟨h, s, m⟩, k⟩ := t V ⟨l, a⟩
  exact (or_stop N new xy (l h s)).2.2 (k (stop h) ⟨h, (or_stop N new xy (l h s)).1, m⟩).2
/-! ## Whatever the start -/
def odd {I : Type} (f : I → Bool) : List I → Bool | [] => false | a :: l => xor (f a) (odd f l)
theorem odd_add {I : Type} (f g : I → Bool) : ∀ l, odd (fun a => xor (f a) (g a)) l = xor (odd f l) (odd g l)
  | [] => rfl
  | a :: l => by show xor (xor (f a) (g a)) (odd _ l) = xor (xor (f a) (odd f l)) (xor (g a) (odd g l)); rw [odd_add f g l]; cases f a <;> cases g a <;> cases odd f l <;> cases odd g l <;> rfl
theorem odd_none {I : Type} : ∀ l : List I, odd (fun _ => false) l = false | [] => rfl | _ :: l => by show xor false (odd _ l) = false; rw [odd_none l]; rfl
theorem odd_and {I : Type} (p : Bool) (f : I → Bool) (l : List I) : odd (fun a => p && f a) l = (p && odd f l) := by
  cases p
  · exact odd_none l
  · rfl
theorem odd_swap {I J : Type} (f : I → J → Bool) (m : List J) : ∀ l : List I, odd (fun i => odd (f i) m) l = odd (fun j => odd (fun i => f i j) l) m
  | [] => (odd_none m).symm
  | a :: l => by show xor (odd (f a) m) (odd _ l) = odd (fun j => xor (f a j) (odd (fun i => f i j) l)) m; rw [odd_add, odd_swap f m l]
/-- a comparison of start items: the same both ways, and silent to itself -/
structure Table (S : Type) where
  b : S → S → Bool
  both : ∀ i j, b i j = b j i
  self : ∀ i, b i i = false
/-- how two sets of start items compare: is the number of other pairs odd? -/
def cmp (t : Table S) (all : List S) (f g : S → Bool) : Bool := odd (fun i => f i && odd (fun j => t.b i j && g j) all) all
theorem cmp_add (t : Table S) (all : List S) (f g h : S → Bool) : cmp t all f (fun j => xor (g j) (h j)) = xor (cmp t all f g) (cmp t all f h) := by
  unfold cmp; rw [← odd_add]; congr 1; funext i
  have : (fun j => t.b i j && xor (g j) (h j)) = fun j => xor (t.b i j && g j) (t.b i j && h j) := funext fun j => by cases t.b i j <;> rfl
  rw [this, odd_add]; cases f i <;> rfl
theorem cmp_back (t : Table S) (all : List S) (f g : S → Bool) : cmp t all f g = cmp t all g f := by
  unfold cmp
  have a : (fun i => f i && odd (fun j => t.b i j && g j) all) = fun i => odd (fun j => f i && (t.b i j && g j)) all := funext fun i => (odd_and _ _ _).symm
  have b : (fun j => g j && odd (fun i => t.b j i && f i) all) = fun j => odd (fun i => f i && (t.b i j && g j)) all := funext fun j => by
    rw [← odd_and]; congr 1; funext i; rw [t.both j i]; cases f i <;> cases g j <;> cases t.b i j <;> rfl
  rw [a, b]; exact odd_swap _ all all
theorem cmp_self (t : Table S) (f : S → Bool) : ∀ l : List S, cmp t l f f = false
  | [] => rfl
  | a :: l => by
    have ih := cmp_self t f l
    have e : ∀ i, odd (fun j => t.b i j && f j) (a :: l) = xor (t.b i a && f a) (odd (fun j => t.b i j && f j) l) := fun _ => rfl
    show xor (f a && odd (fun j => t.b a j && f j) (a :: l)) (odd (fun i => f i && odd (fun j => t.b i j && f j) (a :: l)) l) = false
    have s : (fun i => f i && odd (fun j => t.b i j && f j) (a :: l)) = fun i => xor (f a && (t.b a i && f i)) (f i && odd (fun j => t.b i j && f j) l) := funext fun i => by
      rw [e, t.both i a]; cases f i <;> cases f a <;> cases t.b a i <;> simp
    rw [s, odd_add, odd_and, e, t.self]
    have ih' : odd (fun i => f i && odd (fun j => t.b i j && f j) l) l = false := ih
    rw [ih']; cases f a <;> cases odd (fun j => t.b a j && f j) l <;> rfl
/-- the net of a comparison: a thing means its start items, each by odd or even -/
def net [DecidableEq S] (t : Table S) (all : List S) : Net S (S → Bool) where
  k s := fun i => decide (i = s)
  plus f g := fun i => xor (f i) (g i)
  other := cmp t all
  swap f g := funext fun i => Bool.xor_comm _ _
  back := cmp_back t all
  self f := cmp_self t f all
variable [DecidableEq S]
/-- could z be there, from some start? -/
def Some (all : List S) (z : Th S) : Prop := ∃ t : Table S, Right (net t all) z
/-- **Whatever the start: never x with y, x with z, and x with [y, z].** -/
theorem never_the_sum (all : List S) {w x y z : Th S} (k : Some all w) : ¬ ((x, y) ∈ into w ∧ (x, z) ∈ into w ∧ (x, two y z) ∈ into w) := fun ⟨a, b, c⟩ => by
  obtain ⟨t, r⟩ := k
  have p := fun u v m => (Twins.into_right (net t all) w r u v m).2.2
  have q : cmp t all (kind (net t all) x) (kind (net t all) (two y z)) = true := p _ _ c
  have h : cmp t all (kind (net t all) x) (kind (net t all) (two y z)) = xor (cmp t all (kind (net t all) x) (kind (net t all) y)) (cmp t all (kind (net t all) x) (kind (net t all) z)) := cmp_add t all _ _ _
  have p1 : cmp t all (kind (net t all) x) (kind (net t all) y) = true := p _ _ a
  have p2 : cmp t all (kind (net t all) x) (kind (net t all) z) = true := p _ _ b
  rw [h, p1, p2] at q; cases q
theorem never_itself (all : List S) {w x : Th S} (k : Some all w) : (x, x) ∉ into w := fun m => by
  obtain ⟨t, r⟩ := k
  have := (Twins.into_right (net t all) w r x x m).2.2; rw [(net t all).self] at this; cases this
theorem never_twins (all : List S) {w u v : Th S} (k : Some all w) : (two u v, two v u) ∉ into w := fun m => by
  obtain ⟨t, r⟩ := k
  have o := (Twins.into_right (net t all) w r _ _ m).2.2
  rw [show kind (net t all) (two v u) = kind (net t all) (two u v) from (net t all).swap _ _, (net t all).self] at o; cases o
/-- Obelisk, from some start, whatever it is: one way, lawful, all of it is made -/
def Core (all : List S) (W : World (List (Act S))) : Prop := ∃ t : Table S, Plain (net t all) W
/-- **That is all there is to test.** -/
theorem from_any_start (all : List S) (every : ∀ s, s ∈ all) (z : Th S) : Can (Core all) z ↔ Some all z := by
  constructor
  · rintro ⟨W, h, ⟨t, p⟩, s, m⟩; exact ⟨t, lawful_right _ (p.2.2.1 h s) z m⟩
  · rintro ⟨t, r⟩
    obtain ⟨W, _, i, one, l, _, a⟩ := can_go_on_to_all (net t all) all every (h := []) trivial
    obtain ⟨h, s, m⟩ := a z r; exact ⟨W, h, ⟨t, i, one, l, a⟩, s, m⟩
end Caught
#print axioms Caught.only_forbids_things
#print axioms Caught.nothing_missing_shows
#print axioms Caught.inside_is_testable
#print axioms Caught.all_leaves_the_law
#print axioms Caught.the_law_is_tested
#print axioms Caught.none_of_these
#print axioms Caught.nor_first_come
#print axioms Caught.only_points_at_things
#print axioms Caught.all_of_it_is_never_seen
#print axioms Caught.never_the_sum
#print axioms Caught.never_itself
#print axioms Caught.never_twins
#print axioms Caught.from_any_start
