import Remote
open Cert_Star SingleStar ObeliskUnified ObeliskDictionary ObeliskBridge Preservation
namespace Receiver
def send := Routing.endpoint modelD a
abbrev BitStep := Bool → Bool → Bool
def peer (s t : V) (d : BitStep) : Expr V Bool where
  S := Bool
  put k := if k then t else s
  take := d
def out (s t : V) (d : BitStep) (n : Nat) (v : V) (k : Bool) : Bool :=
  (send.meets (peer s t d) n (v,k)).2
def turn := turnProfile modelD
theorem next (s t : V) (d : BitStep) (n : Nat) (v : V) (k : Bool) :
    out s t d (n+1) v k =
      out s t d n (turn (if k then t else s) v) (d k (put v)) := rfl

-- A repeated offer that keeps its first reading will keep it forever.
theorem stable (s v : V) (b : Bool) (h : put v = b) (e : put (turn s v) = b) :
    put (turn s (turn s v)) = b := by
  have same : pairD modelD s (turn s v) = pairD modelD s v := by
    unfold turn
    rw [shift,pairD_self modelD modelD_valid.1 modelD_valid.2]; simp
  change pairD modelD a (turnProfile modelD s (turn s v)) = b
  rw [shift,same,show pairD modelD a (turn s v) = b from e,← h]
  exact (shift modelD a s v).symm.trans (e.trans h.symm)

theorem stays (s t : V) (d : BitStep) (k b : Bool) (loop : d k b = k)
    (v : V) (h : put v = b) (e : put (turn (if k then t else s) v) = b) (n : Nat) :
    out s t d n v k = k := by
  induction n generalizing v with
  | zero => rfl
  | succ n ih => rw [next,h,loop]; exact ih _ e (stable _ _ _ h e)

-- Index the remote actors in binary case order o,x,y,xy,z,xz,yz,xyz.
def atCase (n : Nat) := case_start.getD n alg_o
def actor (i : Fin 8) := atCase (2*i.val)
theorem index (v : V) (h : Remote v) : ∃ i, actor i = v := by
  obtain ⟨⟨b,j⟩,rfl⟩ := (Cross.menu v).mp h
  have tab : ∀ b : Bool, ∀ j : Cross.Key, ∃ i, ∀ k, actor i k = Cross.arg (b,j) k := by decide
  obtain ⟨i,e⟩ := tab b j
  exact ⟨i,funext e⟩

def base (b : Bool) := if b then alg_xyz else alg_o
theorem base_read : ∀ b, put (base b) = b ∧ wanted (base b) = false ∧
    ∀ i k, turn (actor i) (base b) k = base b k := by decide

-- A witness for the constant output b with old answer one.
theorem first : ∀ i b, ∃ j : Fin 16,
    let v := atCase j.val
    wanted v = true ∧ put v = b ∧ put (turn (actor i) v) = b := by decide

def exceptional (i j : Fin 8) := (i = 1 ∧ j = 2) ∨ (i = 2 ∧ j = 1)
instance (i j : Fin 8) : Decidable (exceptional i j) := by unfold exceptional; infer_instance
-- All offer pairs except x,y and y,x have an answer-one origin with
-- successive readings b,b after the two offers.
theorem second : ∀ i j b, ¬ exceptional i j → ∃ l : Fin 16,
    let v := atCase l.val
    let r := turn (actor i) v
    wanted v = true ∧ put r = b ∧ put (turn (actor j) r) = b := by decide

-- State false is the common start. It moves to true on either reading.
-- State true stays true on b only.
def change (b : Bool) : BitStep := fun k r => if k then decide (r = b) else true

def witness (i : Fin 8) (b c : Bool) : V :=
  atCase ((if i = 1 then (if b then 4 else 10) else (if b then 2 else 12)) + c.toNat)
def orb (i j : Fin 8) (b c : Bool) (n : Nat) : V × Bool :=
  send.meets (peer (actor i) (actor j) (change b)) n (witness i b c,false)

-- Each exceptional pair has two answer-one trajectories. Joint period three
-- from meeting one. At least one is in the same receiver state as base b.
theorem cycles : ∀ i j b, exceptional i j →
    (∀ c, wanted (witness i b c) = true ∧
      (∀ k, (orb i j b c 4).1 k = (orb i j b c 1).1 k) ∧
      (orb i j b c 4).2 = (orb i j b c 1).2) ∧
    (∀ r : Fin 3, ∃ c, (orb i j b c (r.val+1)).2 = true) := by decide

theorem forever (i j : Fin 8) (b : Bool) (h : exceptional i j) (n : Nat) :
    ∃ c, (orb i j b c (n+1)).2 = true := by
  have g := cycles i j b h
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases small : n < 3
    · exact g.2 ⟨n,small⟩
    obtain ⟨m,rfl⟩ : ∃ m, n = m + 3 := ⟨n-3,by omega⟩
    obtain ⟨c,e⟩ := ih m (by omega)
    have rep : orb i j b c 4 = orb i j b c 1 :=
      Prod.ext (funext (g.1 c).2.1) (g.1 c).2.2
    exact ⟨c,(congrArg (fun p => (send.meets (peer (actor i) (actor j) (change b)) m p).2)
      rep).trans e⟩

-- No decoder of receiver state at any common time works with two states.
-- Name the shared initial state false. d is an arbitrary deterministic take.
theorem two_fail (s t : V) (rs : Remote s) (rt : Remote t) (d : BitStep) (n : Nat) :
    ¬ Covers (fun v => out s t d n v false) wanted := by
  obtain ⟨i,rfl⟩ := index s rs
  obtain ⟨j,rfl⟩ := index t rt
  intro ok
  have distinct (b : Bool) (v : V) (yes : wanted v = true)
      (e : out (actor i) (actor j) d n v false = out (actor i) (actor j) d n (base b) false) :
      False := Bool.noConfusion (yes.symm.trans ((ok _ _ e).trans (base_read b).2.1))
  have start (b : Bool) : d false b = true := by
    cases e : d false b with
    | true => rfl
    | false =>
      obtain ⟨l,hl⟩ := first i b
      apply False.elim
      apply distinct b _ hl.1
      exact (stays _ _ d false b e _ hl.2.1 hl.2.2 n).trans
        (stays _ _ d false b e _ (base_read b).1
          (by change put (turn (actor i) _) = b
              rw [show turn (actor i) (base b) = base b from funext ((base_read b).2.2 i)]
              exact (base_read b).1) n).symm
  by_cases const : d true false = d true true
  · have eq (k r r' : Bool) : d k r = d k r' := by
      cases k
      · rw [start,start]
      · cases r <;> cases r' <;> first | rfl | exact const | exact const.symm
    have blind (u v : V) (k : Bool) (m : Nat) :
        out (actor i) (actor j) d m u k = out (actor i) (actor j) d m v k := by
      induction m generalizing u v k with
      | zero => rfl
      | succ m ih => rw [next,next,eq k (put u) (put v)]; apply ih
    exact distinct false (leaf 0) (by decide) (blind _ _ _ _)
  obtain ⟨b,rfl⟩ : ∃ b, d = change b := by
    refine ⟨d true true,?_⟩
    funext k r
    cases k with
    | false => exact start r
    | true =>
      unfold change
      cases r <;> cases e : d true false <;> cases f : d true true <;> simp_all
  cases n with
  | zero => exact distinct false (leaf 0) (by decide) rfl
  | succ n =>
    have fixed (l : Fin 8) : turn (actor l) (base b) = base b :=
      funext ((base_read b).2.2 l)
    have loop : change b true b = true := by simp [change]
    have ref : out (actor i) (actor j) (change b) (n+1) (base b) false = true := by
      change out (actor i) (actor j) (change b) n (turn (actor i) (base b)) true = true
      rw [fixed]
      exact stays _ _ _ true b loop _ (base_read b).1
        (by change put (turn (actor j) _) = b; rw [fixed]; exact (base_read b).1) n
    by_cases h : exceptional i j
    · obtain ⟨c,e⟩ := forever i j b h n
      exact distinct b _ ((cycles i j b h).1 c).1 (e.trans ref.symm)
    · obtain ⟨l,e⟩ := second i j b h
      exact distinct b _ e.1 ((stays (actor i) (actor j) _ true b loop _ e.2.1 e.2.2 n).trans ref.symm)

-- A witness in the existing Expr interface. The start offers x, ignores
-- the first bit and enters state 1. States 1 and 2 offer y and accumulate
-- the parity of subsequent readings. Inspect after three meetings only.
def three : Expr V Bool where
  S := Fin 3
  put k := if k = 0 then leaf 0 else leaf 1
  take k r := if k = 0 then 1 else if r then (if k = 1 then 2 else 1) else k

def answer (v : V) : Fin 3 := (send.meets three 3 (v,(0 : Fin 3))).2

theorem three_ok (v : V) : answer v = if wanted v then 2 else 1 := by
  have tab : ∀ n : Fin 16, answer (atCase n.val) = if wanted (atCase n.val) then 2 else 1 := by decide
  have mem := Channels.in_bank v
  obtain ⟨k,h,e⟩ := List.getElem_of_mem mem
  have same : atCase k = v := by unfold atCase; rw [List.getD_eq_getElem?_getD,List.getElem?_eq_getElem h,e]; rfl
  exact same ▸ tab ⟨k,h⟩

theorem enough : Covers answer wanted := by
  intro u v e
  rw [three_ok,three_ok] at e
  cases a1 : wanted u <;> cases a2 : wanted v <;> simp_all

#print axioms next
#print axioms stable
#print axioms stays
#print axioms index
#print axioms base_read
#print axioms first
#print axioms second
#print axioms cycles
#print axioms forever
#print axioms two_fail
#print axioms three_ok
#print axioms enough
end Receiver
