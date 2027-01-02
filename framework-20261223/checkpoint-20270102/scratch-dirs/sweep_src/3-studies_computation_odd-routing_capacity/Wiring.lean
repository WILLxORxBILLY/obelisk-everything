import Profile
namespace Future
open Separate (Law)
open Obelisk.Readings.MixedWrites.Persistent (V F xor)
open ObeliskV6.Bridges.ExchangeSelectors.Return (X Reads)
set_option maxHeartbeats 6000000
variable {I : Type} {k : Law} {side : I → Bool}

-- A fixed joint event, with at most one writer for each site.
structure Plan (side : I → Bool) where
  src : I → Option (I × I)
  legal : ∀ d i j, src d = some (i,j) → Opp side i j ∧ d ≠ i ∧ d ≠ j
variable {p : Plan side}
def snap (k : Law) (p : Plan side) (s : Board I) : Board I := fun d =>
  match p.src d with
  | none => s d
  | some (i,j) => k.add (s d) (cmd s i j)
def Full (s : Board I) := ∀ i, (s i).1 ≠ 0

-- Least closure starting with the untouched sites. On a finite plan
-- this reaches all sites exactly when the directed dependencies are acyclic.
inductive Settled (p : Plan side) : I → Prop where
 | root (d) (e : p.src d = none) : Settled p d
 | via (d i j) (e : p.src d = some (i,j)) : Settled p i → Settled p j → Settled p d
def Acyclic (p : Plan side) := ∀ d, Settled p d
theorem parents {d i j : I} (h : p.src d = some (i,j)) :
    Settled p d ↔ Settled p i ∧ Settled p j := by
  constructor
  · intro hd
    cases hd with
    | root _ e => rw [h] at e; contradiction
    | via _ a b e x y =>
      rw [h] at e
      cases e
      exact ⟨x,y⟩
  · intro z; exact .via _ _ _ h z.1 z.2

variable [DecidableEq I]
-- A program is just a list of target addresses. Each uses its own wire on
-- the current values. No saved old label, choice of route or phase register.
def tick (k : Law) (p : Plan side) (s : Board I) (d : I) := put s d (snap k p s d)
def exec (k : Law) (p : Plan side) (w : List I) (s : Board I) := w.foldl (tick k p) s
theorem legalExec (k : Law) (p : Plan side) (w : List I) (s : Board I) :
    Walk k side s (exec k p w s) := by
  induction w generalizing s with
  | nil => exact .stay _
  | cons d w ih =>
    apply Walk.join _ (ih (tick k p s d))
    unfold tick snap
    cases e : p.src d with
    | none =>
      have q : put s d (s d) = s := by funext l;by_cases h : l = d <;> simp [h]
      rw [q];exact .stay _
    | some z =>
      obtain ⟨i,j⟩ := z
      obtain ⟨o,di,dj⟩ := p.legal _ _ _ e
      exact .fire s i j d o di dj

def mix (k : Law) (p : Plan side) (D : I → Bool) (s : Board I) : Board I :=
  fun d => if D d then s d else snap k p s d
-- Extending a set of restored sites by a single target.
theorem extend (k : Law) (p : Plan side) (D : I → Bool) (d : I)
    (prereq : ∀ i j, p.src d = some (i,j) → D i ∧ D j) :
    ∃ (T : I → Bool) (w : List I), T d ∧ (∀ i, D i → T i) ∧
       ∀ s, exec k p w (mix k p D s) = mix k p T s := by
  by_cases h : D d = true
  · exact ⟨D,[],h,fun _ a => a,fun _ => rfl⟩
  let T : I → Bool := fun i => if i = d then true else D i
  refine ⟨T,[d,d,d],by simp [T],fun i a => by simp [T,a],?_⟩
  intro s
  have target : mix k p T s = put (mix k p D s) d (s d) := by
    funext l;by_cases e : l = d <;> simp [mix,T,put,e]
  rw [target]
  let z := mix k p D s
  have rule (x : X) : tick k p (put z d x) d =
      put z d (match p.src d with
      | none => x
      | some (a,b) => k.add x (cmd s a b)) := by
    have r (i j : I) (e : p.src d = some (i,j)) :
        cmd (put z d x) i j = cmd s i j := by
      obtain ⟨_,u,v⟩ := p.legal d i j e
      obtain ⟨a,b⟩ := prereq i j e
      simp [cmd,Ne.symm u,Ne.symm v,z,mix,a,b]
    unfold tick snap
    cases e : p.src d with
    | none =>
      funext i;by_cases u : i = d <;> simp [u]
    | some q =>
      obtain ⟨i,j⟩ := q
      simp only [r i j e]
      funext l;by_cases u : l = d <;> simp [u]
  have eq : z = put z d (snap k p s d) := by
    funext i;by_cases e : i = d <;> simp [z,mix,h,e]
  change exec k p [d,d,d] z = put z d (s d)
  conv => lhs; arg 4; rw [eq]
  simp only [exec,List.foldl_cons,List.foldl_nil,rule]
  unfold snap
  cases p.src d with
  | none => rfl
  | some q => obtain ⟨i,j⟩ := q; simp only [k.cancel]

theorem finishOne (k : Law) {d : I} (hd : Settled p d) (D : I → Bool) :
    ∃ (T : I → Bool) (w : List I), T d ∧ (∀ i, D i → T i) ∧
       ∀ s, exec k p w (mix k p D s) = mix k p T s := by
  induction hd generalizing D with
  | root d e => exact extend k p D d (by intro i j h;rw [e] at h;contradiction)
  | via d i j e _ _ ih jh =>
    obtain ⟨A,x,hi,ma,ea⟩ := ih D
    obtain ⟨B,y,hj,mb,eb⟩ := jh A
    obtain ⟨C,z,hc,mc,ec⟩ := extend k p B d (by
      intro a b u; rw [e] at u;cases u;exact ⟨mb _ hi,hj⟩)
    refine ⟨C,x++y++z,hc,fun l r => mc _ (mb _ (ma l r)),?_⟩
    intro s
    unfold exec at *
    rw [List.foldl_append,List.foldl_append,ea,eb,ec]

theorem uniform (k : Law) (small : Small I) (ac : Acyclic p) :
    ∃ w, ∀ s, exec k p w (snap k p s) = s := by
  have many (xs : List I) : ∃ (D : I → Bool) (w : List I), (∀ i ∈ xs, D i) ∧
        ∀ s, exec k p w (snap k p s) = mix k p D s := by
    induction xs with
    | nil => exact ⟨fun _ => false,[],by simp,fun _ => rfl⟩
    | cons d is ih =>
      obtain ⟨A,x,hx,e⟩ := ih
      obtain ⟨B,y,hd,m,u⟩ := finishOne k (ac d) A
      refine ⟨B,x++y,?_,?_⟩
      · intro i hi
        rcases List.mem_cons.mp hi with rfl|q
        · exact hd
        · exact m _ (hx _ q)
      · intro s; unfold exec at *;rw [List.foldl_append,e,u]
  obtain ⟨xs,all⟩ := small
  obtain ⟨A,w,h,u⟩ := many xs
  refine ⟨w,fun s => ?_⟩
  rw [u]
  funext i
  simp [mix,h i (all i)]
