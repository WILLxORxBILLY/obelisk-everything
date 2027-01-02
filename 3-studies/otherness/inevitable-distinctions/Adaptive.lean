import Search
import Overlap

/-! The Adaptive Probe Theorem.
One probe applies an arbitrary common continuation to two fresh preparations.
The goal is to actually exhibit differing change records. Only the changes
inside the continuation are available. -/
namespace ChangeQuestion.Adaptive
open Return Record
set_option autoImplicit false

variable {Q S : Type} [DecidableEq Q] {x z : Q} {d m : Nat}

-- A change log indexed by cuts inside the word. Off-word entries are zero.
abbrev Log (Q : Type) := List Q → Q → Q → List Q → Bool
abbrev Pair (Q : Type) := Log Q × Log Q

def log (M : Machine Q S) (p : S) (w : List Q) : Log Q :=
  fun u i j v => if w = u ++ i :: j :: v then diff M (go M p u) i j else false

theorem log_iff {M : Machine Q S} {p q : S} {w : List Q} :
    log M p w = log M q w ↔ Agrees M M p q w := by
  constructor
  · intro h u i j v e
    simpa [log,e] using congrFun (congrFun (congrFun (congrFun h u) i) j) v
  · intro h
    funext u i j v
    unfold log
    split
    · exact h _ _ _ _ (by assumption)
    rfl

def blank (Q : Type) : Pair Q := (fun _ _ _ _ => false,fun _ _ _ _ => false)

def reply (blind : Bool) (M : Machine Q S) (p q : S) (w : List Q) : Pair Q :=
  if blind then blank Q else (log M p w,log M q w)

inductive Plan (Q : Type) : Nat → Type where
  | stop {d : Nat} : Plan Q d
  | ask {d : Nat} (w : List Q) (next : Pair Q → Plan Q d) : Plan Q (d+1)

-- In blind mode a hit succeeds immediately. Every miss has one possible reply.
def Wins (blind : Bool) (M : Machine Q S) (p q : S) : {d : Nat} → Plan Q d → Prop
  | _, .stop => False
  | _, .ask w next => ¬ Agrees M M p q w ∨ Wins blind M p q (next (reply blind M p q w))

def finish (p : Plan Q d) (blind : Bool) (x z : Q) (m : Nat) : Prop :=
  ∀ (T : Type) (M : Machine Q T) (s : T), Search.Endpoints x z m M s →
    Wins blind M s (M.step x s) p

def route : {d : Nat} → Plan Q d → List (List Q)
  | _, .stop => []
  | _, .ask w next => w :: route (next (blank Q))

omit [DecidableEq Q] in
theorem route_size (p : Plan Q d) : (route p).length ≤ d := by
  induction p with
  | stop => exact Nat.zero_le _
  | ask _ _ ih => exact Nat.succ_le_succ (ih _)

theorem blind_iff {M : Machine Q S} {p q : S} (t : Plan Q d) :
    Wins true M p q t ↔ ∃ w ∈ route t, ¬ Agrees M M p q w := by
  induction t with
  | stop => simp [Wins,route]
  | ask w next ih =>
    rw [Wins,route,show reply true M p q w = blank Q from rfl,ih]
    simp

def fixed : (ws : List (List Q)) → Plan Q ws.length
  | [] => .stop
  | w::ws => .ask w (fun _ => fixed ws)

omit [DecidableEq Q] in
theorem itinerary (ws : List (List Q)) : route (fixed ws) = ws := by
  induction ws with
  | nil => rfl
  | cons _ _ ih => simp [route,fixed,ih]

theorem blind_bound (ne : x ≠ z) (p : Plan Q d) (h : finish p true x z m) : m ≤ d := by
  have covers : Search.Universal x z m (route p) :=
    fun T M s e => (blind_iff p).mp (h T M s e)
  exact Nat.le_trans (Search.lower ne ((Search.criterion ne _ _).mp covers)) (route_size _)

theorem blind_upper (x z : Q) (m : Nat) : ∃ p : Plan Q m, finish p true x z m := by
  let ws := (List.range m).map (Search.test x z)
  have e : ∃ p : Plan Q ws.length, finish p true x z m := by
    refine ⟨fixed ws,fun T M s h => ?_⟩
    rw [blind_iff,itinerary]
    exact (Search.upper x z m).2 T M s h
  rw [show ws.length=m by simp [ws]] at e
  exact e

/-- Any chain whose endpoint bits differ can be searched, with no
monotonicity premise. The response used after a miss is one shared bit. -/
def At (M : Machine Q S) (p : S) (w : List Q) (i j : Q) := diff M (go M p w) i j

def Linked (M : Machine Q S) (p q : S) (u : Nat → List Q) (i j : Q) :=
  ∀ k, At M q (u k) i j = At M p (u (k+1)) i j

theorem bisect (u : Nat → List Q) (i j : Q) (a : Bool) (d l r : Nat)
    (len : r < l + 2^d) :
    ∃ t : Plan Q d, ∀ (T : Type) (M : Machine Q T) (p q : T), Linked M p q u i j →
      At M p (u l) i j = a → At M p (u r) i j = !a → l ≤ r → Wins false M p q t := by
  induction d generalizing l r with
  | zero =>
    refine ⟨.stop,fun T M p q _ e f lr => ?_⟩
    have : r=l := by simp at len; omega
    subst r; rw [e] at f; cases a <;> contradiction
  | succ d ih =>
    let k := (l+r)/2
    rw [Nat.two_pow_succ] at len
    obtain ⟨left,hl⟩ := ih l k (by unfold k; omega)
    obtain ⟨right,hr⟩ := ih (k+1) r (by unfold k; omega)
    let w := u k ++ [i,j]
    refine ⟨.ask w (fun obs => if obs.1 (u k) i j [] = a then right else left),?_⟩
    intro T M p q link e f lr
    have lt : l < r := by
      by_cases h : l=r
      · subst r; rw [e] at f; cases a <;> contradiction
      omega
    rw [Wins]
    by_cases hit : Agrees M M p q w
    · right
      have same : At M p (u k) i j = At M p (u (k+1)) i j :=
        (hit (u k) i j [] rfl).trans (link k)
      have read : (reply false M p q w).1 (u k) i j [] = At M p (u k) i j := by
        simp [reply,log,w,At]
      rw [read]
      split
      · rename_i b
        exact hr T M p q link (same.symm.trans b) f (by unfold k; omega)
      · rename_i b
        exact hl T M p q link e (by cases a <;> simp_all) (by unfold k; omega)
    · exact .inl hit

theorem upper (x z : Q) (m d : Nat) (size : m < 2^d) :
    ∃ p : Plan Q d, finish p false x z m := by
  obtain ⟨p,h⟩ := bisect (fun k => List.replicate k x) z x false d 0 m (by omega)
  refine ⟨p,fun T M s e => h T M s (M.step x s) ?_ e.1 e.2 (Nat.zero_le _)⟩
  intro k
  simp only [At,List.replicate_succ,go]

/-- For the lower bound even the entire pair of logs leaves all thresholds
strictly below the leading run indistinguishable, and likewise all above. -/
def hit (x z : Q) (a : Fin m) (t : Plan Q d) :=
  let M := Search.machine x z m
  let s := Search.start a
  Wins false M s (M.step x s) t

def response (x z : Q) (a : Fin m) (w : List Q) :=
  let M := Search.machine x z m
  let s := Search.start a
  reply false M s (M.step x s) w

theorem descend (ne : x ≠ z) (a b : Fin m) (w : List Q) (next : Pair Q → Plan Q d)
    (h : hit x z a (.ask w next)) (miss : a.val ≠ Search.lead x w)
    (lt : Search.lead x w < a.val ↔ Search.lead x w < b.val)
    (gt : a.val < Search.lead x w ↔ b.val < Search.lead x w) :
    hit x z a (next (response x z b w)) := by
  obtain ⟨l,r⟩ := Search.same_side ne a b w lt gt
  have e : response x z b w = response x z a w := by
    exact Prod.ext ((log_iff.mpr l).symm) ((log_iff.mpr r).symm)
  rw [e]
  unfold hit at h
  simp only [Wins] at h
  rcases h with h|h
  · obtain ⟨v,rfl⟩ := (Search.isolated ne a w).mp h
    exact (miss (Search.lead_test ne _ _).symm).elim
  · exact h

theorem capacity (ne : x ≠ z) (t : Plan Q d) (l r : Nat) (hi : r ≤ m)
    (all : ∀ a : Fin m, l ≤ a.val → a.val < r → hit x z a t) : r < l + 2^d := by
  induction t generalizing l r with
  | @stop d =>
    by_cases e : l < r
    · exact False.elim (all ⟨l,by omega⟩ (Nat.le_refl _) e)
    have : 0 < 2^d := Nat.pow_pos (by decide)
    omega
  | @ask d w next ih =>
    let k := Search.lead x w
    have : 0 < 2^d := Nat.pow_pos (by decide)
    have a : min r k < l + 2^d := by
      by_cases e : l < min r k
      · let b : Fin m := ⟨l,by omega⟩
        apply ih (response x z b w) l (min r k) (by omega)
        intro c u v
        apply descend ne c b w next (all c u (by omega))
        all_goals have hb : b.val = l := rfl
        all_goals unfold k at *; omega
      omega
    have b : r < max l (k+1) + 2^d := by
      by_cases e : max l (k+1) < r
      · let b : Fin m := ⟨max l (k+1),by omega⟩
        apply ih (response x z b w) (max l (k+1)) r hi
        intro c u v
        apply descend ne c b w next (all c (by omega) v)
        all_goals have hb : b.val = max l (k+1) := rfl
        all_goals unfold k at *; omega
      omega
    rw [Nat.two_pow_succ]
    omega

theorem optimal (ne : x ≠ z) (m d : Nat) :
    (∃ p : Plan Q d, finish p false x z m) ↔ m < 2^d := by
  constructor
  · rintro ⟨p,h⟩
    have a := capacity ne p 0 m (Nat.le_refl _) (fun a _ _ =>
      h _ _ _ (Search.whole ne a).1)
    simpa using a
  · exact upper x z m d

end ChangeQuestion.Adaptive
#print axioms ChangeQuestion.Adaptive.log_iff
#print axioms ChangeQuestion.Adaptive.route_size
#print axioms ChangeQuestion.Adaptive.blind_iff
#print axioms ChangeQuestion.Adaptive.itinerary
#print axioms ChangeQuestion.Adaptive.blind_bound
#print axioms ChangeQuestion.Adaptive.blind_upper
#print axioms ChangeQuestion.Adaptive.bisect
#print axioms ChangeQuestion.Adaptive.upper
#print axioms ChangeQuestion.Adaptive.descend
#print axioms ChangeQuestion.Adaptive.capacity
#print axioms ChangeQuestion.Adaptive.optimal
