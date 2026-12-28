import Obelisk
import Compare

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskSearch.memory_iff
#print axioms Obelisk.Readings.WitnessExchange.forced
#print axioms Compare.loss
#print axioms Compare.hidden

namespace AccessLoss
set_option autoImplicit false
set_option maxHeartbeats 24000000
set_option maxRecDepth 8192
set_option synthInstance.maxSize 4096
open Compare (Live allows after common out residue answer panel)
open Spectators (Reads)
open Obelisk.Readings.WitnessExchange (separated)

-- A current experiment, without a transition or an imposed memory law.
inductive Root where | a | b | c | i | j deriving DecidableEq
inductive V (K : Type) where
  | r (q : Root)
  | x (k : K) (p : Bool) (e : Option Bool)
  deriving DecidableEq
open Root V
variable {K : Type} [DecidableEq K]

def core : Root → Root → Bool
  | a, b | b, a | a, c | c, a | b, c | c, b
  | a, i | i, a | b, j | j, b | c, i | i, c | c, j | j, c => true
  | _, _ => false

def contact (p v : Bool) : Root → Bool
  | a => !p && v
  | b => p && v
  | c => v
  | _ => false

-- In each arm a helper touches both leaves. The first leaf touches
-- its own endpoint and C. Only the second leaf's two source edges vary.
def attach (p v : Bool) (e : Option Bool) (q : Root) :=
  match e with
  | none => false
  | some false => contact p true q
  | some true => contact (!p) v q

def d (s : K → Bool) : V K → V K → Bool
  | r u, r v => core u v
  | r u, x k p e | x k p e, r u => attach p (s k) e u
  | x k p e, x l q f => decide (k = l ∧ p = q) && xor e.isSome f.isSome

variable (s : K → Bool)
theorem sym (u v : V K) : d s u v = d s v u := by
  cases u <;> cases v
  · rename_i w z; cases w <;> cases z <;> rfl
  · rfl
  · rfl
  · simp only [d,eq_comm,Bool.xor_comm]

theorem diag (u : V K) : d s u u = false := by
  cases u
  · rename_i w; cases w <;> rfl
  · simp [d]

theorem code : Incidence.Code (d s) (r a) (r b) (r c) := by
  intro t
  cases t
  · rename_i w; cases w <;> rfl
  · rename_i k p e; cases p <;> cases e <;> simp [d,attach,contact] <;> rename_i m <;> cases m <;> simp

def test : Option Bool → Option Bool
  | none => some true
  | some _ => none

theorem external (k : K) (p : Bool) (e : Option Bool) (u : Root) :
    ¬ ∀ t, d s t (r u) = d s t (x k p e) := by
  intro same
  have h := same (x k p none)
  have l := same (r a)
  have m := same (r b)
  cases e
  · cases u <;> contradiction
  · cases u <;> simp [d,attach] at h

theorem sep : separated (d s) := by
  intro u v eq
  cases u <;> cases v
  · have ea := eq (r a)
    have eb := eq (r b)
    have ei := eq (r i)
    have ej := eq (r j)
    rename_i w z
    cases w <;> cases z <;> first | rfl | contradiction
  · exact (external s _ _ _ _ eq).elim
  · exact (external s _ _ _ _ (fun t => (eq t).symm)).elim
  · rename_i k p e l q f
    have g := eq (x k p (test e))
    have h := eq (r a)
    have m := eq (r b)
    cases e <;> cases f <;> simp [test,d] at g
    · obtain ⟨rfl,rfl⟩ := g; rfl
    · obtain ⟨rfl,rfl⟩ := g
      rename_i u v
      cases u <;> cases v <;> cases p <;> first | rfl | contradiction

theorem onlyCommon (t : V K) : common (d s) (r a) (r b) t ↔ t = r c := by
  cases t
  · rename_i u; cases u <;> simp [common,d,core]
  · rename_i k p e; cases e <;> try simp [common,d,attach]
    rename_i y; cases y <;> cases p <;> simp [contact]

-- A deck is the result of the original A-B gate on every subset of names.
def deck (s : K → Bool) := allows (d s) (r a) (r b)

theorem gate (S : V K → Prop) : deck s S ↔
    S (r a) ∧ S (r b) ∧ S (r c) ∧
    ∃ u v, out (r a) (r b) u ∧ out (r a) (r b) v ∧ u ≠ r c ∧ v ≠ r c ∧
      d s u v = true ∧ S u ∧ S v := by
  constructor
  · rintro ⟨_,ha,hb,w,u,v,h,hw,tail⟩
    rw [onlyCommon] at h
    subst w
    exact ⟨ha,hb,hw,u,v,tail⟩
  · rintro ⟨ha,hb,hc,u,v,tail⟩
    exact ⟨rfl,ha,hb,_,u,v,(onlyCommon s _).mpr rfl,hc,tail⟩

def remote (t : V K) := out (r a) (r b) t ∧ t ≠ r c

theorem attachI (p v : Bool) (e : Option Bool) : attach p v e i = false := by
  cases e <;> first | rfl | rename_i m; cases m <;> rfl
theorem attachJ (p v : Bool) (e : Option Bool) : attach p v e j = false := by
  cases e <;> first | rfl | rename_i m; cases m <;> rfl

theorem independent (z : K → Bool) {u v : V K} (hu : remote u) (hv : remote v) :
    d s u v = d z u v := by
  cases u <;> cases v
  · rfl
  · rename_i w _ _ _; cases w <;> simp [remote,out,d,attachI,attachJ] at hu ⊢
  · rename_i _ _ _ w; cases w <;> simp [remote,out,d,attachI,attachJ] at hv ⊢
  · rfl

theorem deckSame (z : K → Bool) : deck s = deck z := by
  funext S
  apply propext
  rw [gate,gate]
  constructor
  · rintro ⟨ha,hb,hc,u,v,ou,ov,cu,cv,g,su,sv⟩
    exact ⟨ha,hb,hc,u,v,ou,ov,cu,cv,(independent s z ⟨ou,cu⟩ ⟨ov,cv⟩).symm.trans g,su,sv⟩
  · rintro ⟨ha,hb,hc,u,v,ou,ov,cu,cv,g,su,sv⟩
    exact ⟨ha,hb,hc,u,v,ou,ov,cu,cv,(independent s z ⟨ou,cu⟩ ⟨ov,cv⟩).trans g,su,sv⟩

theorem grant (k : K) (p : Bool) (S : V K → Prop)
    (ha : S (r a)) (hb : S (r b)) (hc : S (r c)) (hx : ∀ e, S (x k p e)) :
    deck s S := by
  apply (gate s S).mpr
  exact ⟨ha,hb,hc,x k p none,x k p (some false),by simp [out],by simp [out],by simp,by simp,
    by simp [d],hx _,hx _⟩

theorem pivotal (k : K) (t : V K) (ht : out (r a) (r b) t) :
    (¬after (d s) (r a) (r b) t) ↔ t = r c := by
  constructor
  · intro no
    apply Classical.byContradiction
    intro ne
    let e := match t with | x _ f _ => !f | _ => false
    apply no
    refine grant s k e _ (Ne.symm ht.1) (Ne.symm ht.2) (Ne.symm ne) ?_
    intro p
    cases t
    · simp [e]
    · rename_i _ f _; cases f <;> simp [e]
  · rintro rfl h
    exact ((gate s _).mp h).2.2.1 rfl

theorem live (k : K) : Live (d s) (r a) (r b) (r c) (r i) (r j) := by
  refine ⟨sym s,diag s,sep s,rfl,by simp [out],by simp [out],code s,rfl,rfl,rfl,rfl,
    grant s k false _ trivial trivial trivial (fun _ => trivial),?_,?_⟩
  all_goals
    intro t ht _ne
    rw [pivotal s k t ht]
    cases t
    · rename_i w; cases w <;> simp [out,d,core] at ht ⊢
    · simp [d,attachI,attachJ]

-- The other direction. In EVERY Live system the old comparison is
-- observable through permission at C. This theorem does not assume persistence.
section Any
variable {X : Type} {g : X → X → Bool} {A B C I J : X}
def permits (g : X → X → Bool) (q t : X) := allows g q t (fun _ => True)
theorem turn (hs : ∀ u v, g u v = g v u) {u v : X} (h : permits g u v) :
    permits g v u := by
  obtain ⟨a0,_,_,w,y,z,⟨m,n⟩,_,⟨l,r0⟩,⟨l',r'⟩,tail⟩ := h
  exact ⟨(hs _ _).trans a0,trivial,trivial,w,y,z,⟨n,m⟩,trivial,⟨r0,l⟩,⟨r',l'⟩,tail⟩

theorem firstEdge (h : Live g A B C I J) (t : X) (e : g t A = true) : permits g A t := by
  obtain ⟨oi,oj,ij,oc,ci,cj,mc,ic,jc⟩ := Compare.apart h
  have ba0 : B ≠ A := by intro z; have y := h.ab; rw [z,h.diag] at y; contradiction
  by_cases tc : t = C
  · subst t
    exact ⟨mc.1,trivial,trivial,I,B,J,⟨h.ai,ic⟩,trivial,
      ⟨ba0,Ne.symm oc.2⟩,
      ⟨oj.1,Ne.symm cj⟩,Ne.symm oi.2,Ne.symm ij,h.bj,trivial,trivial⟩
  by_cases eb : g t B = true
  · have tb : t ≠ B := by intro z; rw [z,h.diag] at eb; contradiction
    have ti : t ≠ I := by intro z; rw [z,h.sym I B,h.bi] at eb; contradiction
    exact ⟨(h.sym _ _).trans e,trivial,trivial,B,C,I,⟨h.ab,eb⟩,trivial,
      ⟨oc.1,Ne.symm tc⟩,⟨oi.1,Ne.symm ti⟩,oc.2,oi.2,ic,trivial,trivial⟩
  · by_cases tb : t = B
    · subst t; exact h.granted
    have tj : t ≠ J := by intro z; rw [z,h.sym J A,h.aj] at e; contradiction
    have ec : g t C = true := by rw [h.code t,e]; simp [eb]
    have ba : B ≠ A := by intro z; have y := h.ab; rw [z,h.diag] at y; contradiction
    exact ⟨(h.sym _ _).trans e,trivial,trivial,C,B,J,⟨mc.1,ec⟩,trivial,
      ⟨ba,Ne.symm tb⟩,⟨oj.1,Ne.symm tj⟩,Ne.symm oc.2,Ne.symm cj,h.bj,trivial,trivial⟩

theorem codeEdge (h : Live g A B C I J) (t : X) (e : g t C = true)
    (ea : g t A = true) : permits g C t := by
  obtain ⟨_,oj,_,oc,_,cj,mc,_,_⟩ := Compare.apart h
  by_cases tb : t = B
  · subst t; exact turn h.sym (firstEdge (Compare.flipped h) C ((h.sym _ _).trans mc.2))
  have tj : t ≠ J := by intro z; rw [z,h.sym J A,h.aj] at ea; contradiction
  have ba : B ≠ A := by intro z; have y := h.ab; rw [z,h.diag] at y; contradiction
  exact ⟨(h.sym _ _).trans e,trivial,trivial,A,B,J,⟨(h.sym _ _).trans mc.1,ea⟩,trivial,
    ⟨Ne.symm oc.2,Ne.symm tb⟩,⟨Ne.symm cj,Ne.symm tj⟩,ba,oj.1,h.bj,trivial,trivial⟩

theorem permissionIdentity (h : Live g A B C I J) (t : X) :
    (permits g A t ↔ g t A = true) ∧ (permits g B t ↔ g t B = true) ∧
    (permits g C t ↔ g t C = true) := by
  refine ⟨⟨fun u => (h.sym _ _).trans u.1,firstEdge h t⟩,
    ⟨fun u => (h.sym _ _).trans u.1,firstEdge (Compare.flipped h) t⟩,
    fun u => (h.sym _ _).trans u.1,?_⟩
  intro ec
  by_cases ea : g t A = true
  · exact codeEdge h t ec ea
  · apply codeEdge (Compare.flipped h) t ec
    rw [h.code t] at ec
    simpa [ea] using ec

theorem lostPair (h : Live g A B C I J) :
    (∃ t, answer g I J t = answer g I J C ∧ residue g C I J t ≠ residue g C I J C) ∧
    ¬Reads (answer g I J) (residue g C I J) := by
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  obtain ⟨t,m⟩ := Compare.lostWitness h
  have eq := ((Compare.loss h.code (Compare.hidden h) t).mp m).2
  obtain ⟨_,_,_,_,_,_,_,ic,jc⟩ := Compare.apart h
  have q : answer g I J t = answer g I J C := by simp [answer,eq,ic,jc]
  have n : residue g C I J t ≠ residue g C I J C := by rw [m]; simp [residue,h.diag,ic,jc]
  exact ⟨⟨t,q,n⟩,fun f => n (f _ _ q)⟩

theorem onePermission (h : Live g A B C I J) :
    (¬Reads (answer g I J) (residue g C I J)) ∧
    Reads (fun t => (answer g I J t, permits g C t)) (residue g C I J) ∧
    Reads (fun t => (answer g I J t, permits g A t, permits g B t)) (residue g C I J) := by
  simp only [Reads,Obelisk.recovery_iff_constant_on_fibres]
  have congr (x y : X) (eq : answer g I J x = answer g I J y) (ec : g x C = g y C) :
      residue g C I J x = residue g C I J y := by
    change xor (g x C) (answer g I J x) = xor (g y C) (answer g I J y)
    rw [eq,ec]
  refine ⟨?_,?_,?_⟩
  · obtain ⟨t,e,n⟩ := (lostPair h).1
    exact fun f => n (f _ _ e)
  · intro x y e
    have m : permits g C x = permits g C y := congrArg Prod.snd e
    exact congr x y (congrArg Prod.fst e) (by simpa [(permissionIdentity h _).2.2] using m)
  · intro x y e
    have m : permits g A x = permits g A y := congrArg (fun p => p.2.1) e
    have n : permits g B x = permits g B y := congrArg (fun p => p.2.2) e
    have u : g x A = g y A := by simpa [(permissionIdentity h _).1] using m
    have v : g x B = g y B := by simpa [(permissionIdentity h _).2.1] using n
    exact congr x y (congrArg Prod.fst e) (by rw [h.code x,h.code y,u,v])
end Any

-- No remote pair has a triangle, even in the original graph before restriction.
theorem noTriangle {u v : V K} (hu : remote u) (hv : remote v) (edge : d s u v = true)
    (w : V K) : ¬common (d s) u v w := by
  cases u <;> cases v
  · rename_i l m
    cases l <;> cases m <;> simp [remote,out,d,core] at hu hv edge
  · rename_i l _ _ _
    cases l <;> simp [remote,out,d,attachI,attachJ] at hu edge
  · rename_i _ _ _ m
    cases m <;> simp [remote,out,d,attachI,attachJ] at hv edge
  · rename_i k p e l q f
    cases e <;> cases f <;> simp [d] at edge
    all_goals
      cases w
      · rename_i y; cases y <;> simp [common,d,attach]
      · rename_i _ _ h; cases h <;> simp [common,d]

theorem remoteDenied {u v : V K} (hu : remote u) (hv : remote v)
    (S : V K → Prop) : ¬allows (d s) u v S := by
  rintro ⟨edge,_,_,w,_,_,m,_⟩
  exact noTriangle s hu hv edge w m

def Q := answer (d s) (r i) (r j)
def R := residue (d s) (r c) (r i) (r j)
def arm (p : Bool) : V K := if p then r b else r a

theorem slot (k : K) (p : Bool) :
    R s (x k p (some true)) = s k := by simp [R,residue,d,attach,contact]
theorem fixed (k : K) (p : Bool) :
    R s (x k p (some false)) = true := by rfl
theorem noCopy : ¬∃ w, ∀ t, d s t w = R s t := by
  rintro ⟨w,h⟩
  have u := h (r i)
  have v := h (r j)
  have f := h (r a)
  cases w
  · rename_i l; cases l <;> first | contradiction | exact Bool.noConfusion f
  · simp [d,attachI,R,residue,core] at u

def readout (q : V K → Prop) (t : V K) := (Q s t, panel (d s) q t)
theorem twins (k : K) (off : s k = false) (p : Bool) (q : V K → Prop) (hc : ¬q (r c)) (hp : ¬q (arm p)) :
    (readout s q (x k p (some false)) = readout s q (x k p (some true)) ∧
    R s (x k p (some false)) ≠ R s (x k p (some true))) ∧ ¬Reads (readout s q) (R s) := by
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  have n : R s (x k p (some false)) ≠ R s (x k p (some true)) := by rw [slot,fixed,off]; decide
  suffices e : readout s q (x k p (some false)) = readout s q (x k p (some true)) from
    ⟨⟨e,n⟩,fun f => n (f _ _ e)⟩
  refine Prod.ext rfl (funext ?_)
  · rintro ⟨u,hu⟩
    change d s _ u = d s _ u
    cases u
    · rename_i t
      cases p <;> cases t <;> simp [arm,d,attach,contact,off] at hu hp ⊢ <;> contradiction
    · rfl

theorem panelCost (k : K) (off : s k = false) (q : V K → Prop) :
    Reads (readout s q) (R s) ↔ q (r c) ∨ (q (r a) ∧ q (r b)) := by
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro f
    by_cases hc : q (r c)
    · exact Or.inl hc
    have need (p : Bool) : q (arm p) := by
      apply Classical.byContradiction
      intro hp
      obtain ⟨h,n⟩ := (twins s k off p q hc hp).1
      exact n (f _ _ h)
    exact Or.inr ⟨need false,need true⟩
  · intro enough u v h
    have eq : Q s u = Q s v := congrArg Prod.fst h
    have probe (w : V K) (yes : q w) : d s u w = d s v w :=
      congrArg (fun z => z.2 ⟨w,yes⟩) h
    change xor (d s u (r c)) (Q s u) = xor (d s v (r c)) (Q s v)
    rw [eq]
    rcases enough with hc | ⟨ha,hb⟩
    · rw [probe _ hc]
    · rw [code s u,code s v,probe _ ha,probe _ hb]

theorem noRemote (k : K) (off : s k = false) : ¬Reads (readout s remote) (R s) := by
  intro f
  obtain ⟨e,n⟩ := (twins s k off false remote (by simp [remote]) (by simp [remote,out,arm])).1
  exact n ((Obelisk.recovery_iff_constant_on_fibres _ _).mp f _ _ e)

-- A second experiment. The unknown input is a labeled history s, not a probe.
-- Keep every entry of the root table, both influence rows, Q, the whole
-- remote table, all past AB and remote deletion tests. Only the incidences
-- between ABC and the outer vertices may vary.
abbrev Far (K : Type) := {v : V K // remote v}
def snapshot :=
  ((fun l m => d s (r l) (r m)),
   (fun t => (d s t (r i),d s t (r j))),
   Q s,deck s,
   (fun u v : Far K => d s u.val v.val),
   (fun u v : Far K => allows (d s) u.val v.val))

theorem same (z : K → Bool) : snapshot s = snapshot z := by
  have eq : (fun t => (d s t (r i),d s t (r j))) = (fun t => (d z t (r i),d z t (r j))) := by
    funext t; cases t <;> simp [d,attachI,attachJ]
  have q : Q s = Q z := by funext t; cases t <;> simp [Q,answer,d,attachI,attachJ]
  have e : (fun u v : Far K => d s u.val v.val) = (fun u v : Far K => d z u.val v.val) :=
    funext fun u => funext fun v => independent s z u.property v.property
  have p : (fun u v : Far K => allows (d s) u.val v.val) =
      (fun u v : Far K => allows (d z) u.val v.val) :=
    funext fun u => funext fun v => funext fun S => propext
      ⟨fun h => (remoteDenied s u.property v.property S h).elim,
       fun h => (remoteDenied z u.property v.property S h).elim⟩
  unfold snapshot
  rw [eq,q,e,p,deckSame s z]
  rfl

theorem anyPost {T : Type} (z : K → Bool) (view : (K → Bool) → T)
    (uses : ∀ u v : K → Bool, snapshot u = snapshot v → view u = view v) :
    view s = view z := uses _ _ (same s z)

def extract (f : V K → Bool) (k : K) := f (x k false (some true))
theorem decode : extract (R s) = s := by
  funext k; unfold extract; rw [slot]

theorem allOrNothing {T : Type} (tag : (K → Bool) → T) :
    Reads (fun u => (snapshot u,tag u)) R ↔ Function.Injective tag := by
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro f u v e
    exact (decode u).symm.trans ((congrArg extract (f u v (Prod.ext (same u v) e))).trans (decode v))
  · intro f u v h
    exact congrArg R (f (congrArg Prod.snd h))

theorem historyLoss (k : K) : ¬Reads (snapshot (K := K)) R := by
  intro h
  have e := (Obelisk.recovery_iff_constant_on_fibres _ _).mp h _ _ (same (fun _ => false) (fun _ => true))
  have z := congrFun (congrArg extract e) k
  rw [decode,decode] at z
  contradiction

theorem attaining : Reads (fun u : K → Bool => (snapshot u, u)) R ∧
    (∀ u : K → Bool, R (snapshot u,u).2 = R u) :=
  ⟨(Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    (fun _ _ e => congrArg R (congrArg Prod.snd e)),fun _ => rfl⟩

-- A continuation may mark any addresses as already covered. A single success
-- bit reports whether all remaining queried residues were true.
open ObeliskSearch
def need {L : Type} (k l : L) := l = k
def trace (F : K → Prop) (k : {k // F k}) : Prop :=
  R s (x k.val false (some true)) = true
def future (F : K → Prop) (u : {k // F k} → Prop) := Success need (Join (trace s F) u)
def restrict (F : K → Prop) (k : {k // F k}) := s k.val

theorem addressed (F : K → Prop) (z : K → Bool) :
    future s F = future z F ↔ restrict s F = restrict z F := by
  have irr : Irredundant (need (L := {k // F k})) := fun _ _ h => ⟨_,rfl,Ne.symm h⟩
  have hit (u : K → Bool) (k : {k // F k}) : Hit (need k) (trace u F) ↔ restrict u F k = true := by
    have h : R u (x k.val false (some true)) = u k.val := congrFun (decode u) k.val
    simp [Hit,need,trace,h,restrict]
  have e : future s F = future z F ↔ SameFuture need (trace s F) (trace z F) :=
    ⟨fun m u => Iff.of_eq (congrFun m u),fun m => funext fun u => propext (m u)⟩
  rw [e,memory_iff irr]
  rw [funext_iff]
  exact forall_congr' fun k => by rw [hit,hit]; simp

theorem minimumFuture {T : Type} (tag : (K → Bool) → T) (F : K → Prop) :
    Reads (fun u => (snapshot u,tag u)) (fun u => future u F) ↔
      ∀ u v, tag u = tag v → restrict u F = restrict v F := by
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h u v e => (addressed u F v).mp (h u v (Prod.ext (same u v) e)),
    fun h u v e => (addressed u F v).mpr (h u v (congrArg Prod.snd e))⟩

theorem attainFuture (F : K → Prop) :
    Reads (fun u => (snapshot u,restrict u F)) (fun u => future u F) ∧
    Function.Surjective (fun u : K → Bool => restrict u F) := by
  classical
  refine ⟨(Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    (fun u v e => (addressed u F v).mpr (congrArg Prod.snd e)),?_⟩
  intro f
  exact ⟨fun k => if h : F k then f ⟨k,h⟩ else false,funext fun k => by simp [restrict,k.property]⟩

-- A fixed graph may admit a decoder that no surviving record can certify.
def testOn (t : V K) : Prop := Q s t = false ∧ d s t (r i) = false ∧
    ∀ k p, d s t (x k p (some false)) = false

theorem onDecoder (on : ∀ k, s k = true) (t : V K) :
    R s t = true ↔ testOn s t := by
  cases t
  · rename_i z; cases z <;> simp [testOn,Q,R,answer,residue,d,core,attach,contact]
  · rename_i l q f
    cases f
    · have seen : d s (x l q none) (x l q (some false)) = true := by simp [d]
      exact ⟨fun h => by contradiction,fun h => (Bool.noConfusion (seen.symm.trans (h.2.2 l q)))⟩
    · rename_i y
      cases y <;> simp [testOn,Q,R,answer,residue,d,attach,contact,on]

def capable := Reads (readout s remote) (R s)
theorem capacity : capable s ↔ ∀ k, s k = true := by
  rw [capable,Reads,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro f k
    cases e : s k
    · obtain ⟨h,n⟩ := (twins s k e false remote (by simp [remote]) (by simp [remote,arm,out])).1
      exact (n (f _ _ h)).elim
    · rfl
  · intro on u v eq
    have q : Q s u = Q s v := congrArg Prod.fst eq
    have read (w : V K) (hw : remote w) : d s u w = d s v w :=
      congrArg (fun z => z.2 ⟨w,hw⟩) eq
    have ei := read (r i) (by simp [remote,out])
    have ex (k : K) (p : Bool) := read (x k p (some false)) (by simp [remote,out])
    apply Bool.eq_iff_iff.mpr
    rw [onDecoder s on,onDecoder s on]
    simp only [testOn,q,ei,ex]

theorem auditLoss (k : K) : ¬Reads (snapshot (K := K)) capable := by
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  intro f
  have eq := f _ _ (same (fun _ => false) (fun _ => true))
  have h := (capacity _).mp (eq.mpr ((capacity _).mpr fun _ => rfl)) k
  contradiction

theorem auditCost {T : Type} (cert : (K → Bool) → T) :
    Reads (fun z => (snapshot z,cert z)) capable ↔
      ∀ u v, cert u = cert v → ((∀ k, u k = true) ↔ ∀ k, v k = true) := by
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro f u v e
    rw [← capacity,← capacity,f u v (Prod.ext (same u v) e)]
  · intro f u v h
    exact propext ((capacity u).trans ((f u v (congrArg Prod.snd h)).trans (capacity v).symm))

theorem auditBit :
    Reads (fun z : K → Bool => (snapshot z,∀ k, z k = true)) capable := by
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  intro u v e
  exact propext ((capacity u).trans ((Iff.of_eq (congrArg Prod.snd e)).trans (capacity v).symm))

-- The two extreme histories differ even as unnamed graphs.
def degreeOne (t : V K) := ∃ w, d s t w = true ∧ ∀ y, d s t y = true → y = w

theorem leaf (k : K) (off : s k = false) :
    degreeOne s (x k false (some true)) := by
  refine ⟨x k false none,by simp [d],?_⟩
  intro y h
  cases y
  · rename_i m; cases m <;> simp [d,attach,contact,off] at h
  · rename_i l p e
    cases e <;> simp [d] at h
    obtain ⟨rfl,rfl⟩ := h
    rfl

theorem leafless (on : ∀ k, s k = true) (t : V K) : ¬degreeOne s t := by
  rintro ⟨w,_hw,h⟩
  have ne (u v : V K) (a0 : d s t u = true) (b0 : d s t v = true) (n : u ≠ v) : False :=
    n ((h _ a0).trans (h _ b0).symm)
  cases t
  · rename_i l
    cases l
    · exact ne (r b) (r c) rfl rfl (by simp)
    · exact ne (r a) (r c) rfl rfl (by simp)
    · exact ne (r a) (r b) rfl rfl (by simp)
    · exact ne (r a) (r c) rfl rfl (by simp)
    · exact ne (r b) (r c) rfl rfl (by simp)
  · rename_i k p e
    cases e
    · exact ne (x k p (some false)) (x k p (some true)) (by simp [d]) (by simp [d]) (by simp)
    · rename_i b0
      exact ne (x k p none) (r c) (by simp [d])
        (by cases b0 <;> simp [d,attach,contact,on]) (by simp)

theorem noRelabelling (k : K) (off : s k = false) (z : K → Bool) (on : ∀ l, z l = true)
    (f : V K → V K) (onto : Function.Surjective f)
    (keep : ∀ u v, d z (f u) (f v) = d s u v) : False := by
  obtain ⟨w,hw,only⟩ := leaf s k off
  apply leafless z on (f (x k false (some true)))
  refine ⟨f w,(keep _ _).trans hw,?_⟩
  intro y hy
  obtain ⟨u,rfl⟩ := onto y
  exact congrArg f (only u ((keep _ _).symm.trans hy))

-- A distinction-preserving exchange still moves every lost witness.
def flip : Root → Root | a => b | b => a | c => c | i => j | j => i
def swap : V K → V K | r l => r (flip l) | x k p e => x k (!p) e

theorem sideSwitch (p v : Bool) (e : Option Bool) (l : Root) :
    attach (!p) v e (flip l) = attach p v e l := by
  cases e
  · rfl
  · rename_i y; cases p <;> cases y <;> cases l <;> rfl

theorem exchange (u v : V K) : d s (swap u) (swap v) = d s u v := by
  cases u <;> cases v
  · rename_i l m; cases l <;> cases m <;> rfl
  · exact sideSwitch _ _ _ _
  · exact sideSwitch _ _ _ _
  · simp [d,swap]

theorem movement {X : Type} {g : X → X → Bool} {A B C I J : X} (h : Live g A B C I J)
    (f : X → X) (send : f A = B) (keep : ∀ u v, g (f u) (f v) = g u v)
    (t : X) (lost : residue g C I J t = true) : f t ≠ t :=
  Obelisk.Readings.WitnessExchange.forced g A B f send keep t
    (((Compare.loss h.code (Compare.hidden h) t).mp lost).1)

-- Supplied dynamics for a closed counterexample. Keep all names, set all
-- optional contacts to zero, store no previous table. The output is Live.
def reset (_s : K → Bool) : K → Bool := fun _ => false
def post (s : K → Bool) := d (reset s)
theorem closedExample (k : K) :
    Live (post s) (r a) (r b) (r c) (r i) (r j) ∧
    snapshot (reset s) = snapshot s ∧
    (∀ u v, post s (swap u) (swap v) = post s u v) :=
  ⟨live _ k,same _ _,exchange _⟩

theorem completePost {T : Type} (tag : (K → Bool) → T) :
    Reads (fun u => (post u, snapshot u, tag u)) R ↔ Function.Injective tag := by
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h u v e
    have g := h u v (Prod.ext rfl (Prod.ext (same u v) e))
    exact (decode u).symm.trans ((congrArg extract g).trans (decode v))
  · intro f u v h
    exact congrArg R (f (congrArg (fun x => x.2.2) h))

theorem resetLoss (k : K) : ¬ Reads (fun u : K → Bool => (post u,snapshot u)) R := by
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  intro h
  have e := h (fun _ => false) (fun _ => true) (Prod.ext rfl (same _ _))
  have z := congrFun (congrArg extract e) k
  rw [decode,decode] at z
  contradiction

-- The converse requires a preservation hypothesis. On this fixed visible
-- fibre the auxiliary output itself must then carry the entire input.
theorem lossless {T : Type} (tag : (K → Bool) → T) :
    Function.Injective (fun u => (post u, snapshot u, tag u)) ↔ Reads tag id := by
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h u v e => h (Prod.ext rfl (Prod.ext (same u v) e)),
         fun h _ _ e => h _ _ (congrArg (fun x => x.2.2) e)⟩

theorem reversibleDecoder :
    Reads (fun u : K → Bool => (post u,snapshot u,u)) R ∧
    Function.Injective (fun u : K → Bool => (post u,snapshot u,u)) := by
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun _ _ e => congrArg R (congrArg (fun x => x.2.2) e),
    fun _ _ e => congrArg (fun x => x.2.2) e⟩

-- The previous six-participant experiment realizes the opposite extreme.
theorem carrierExists :
    Live Compare.six 0 1 2 4 5 ∧
    (∀ t, residue Compare.six 2 4 5 t = Compare.six t 3) ∧
    Reads (fun t => Compare.six t 3) (residue Compare.six 2 4 5) := by
  have e : ∀ t, residue Compare.six 2 4 5 t = Compare.six t 3 := by decide +kernel
  exact ⟨Compare.sixLive,e,(Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    (fun u v h => (e u).trans (h.trans (e v).symm))⟩

-- Inject ALL Boolean assignments to the future addresses into any adequate
-- tag alphabet. The reverse bound has the explicit restricted tag above.
theorem futureBound {T : Type} (tag : (K → Bool) → T) (F : K → Prop)
    (adequate : Reads (fun u => (snapshot u,tag u)) (fun u => future u F)) :
    ∃ f : ({k // F k} → Bool) → T, Function.Injective f := by
  classical
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres] at adequate
  let extend (z : {k // F k} → Bool) (k : K) := if h : F k then z ⟨k,h⟩ else false
  have back (z : {k // F k} → Bool) : restrict (extend z) F = z :=
    funext fun k => by simp [extend,restrict,k.property]
  refine ⟨fun z => tag (extend z),?_⟩
  intro u v e
  have eq := adequate (extend u) (extend v) (Prod.ext (same _ _) e)
  exact (back u).symm.trans (((addressed _ _ _).mp eq).trans (back v))

-- Axiom ledger
#print axioms sym
#print axioms diag
#print axioms code
#print axioms external
#print axioms sep
#print axioms onlyCommon
#print axioms gate
#print axioms attachI
#print axioms attachJ
#print axioms independent
#print axioms deckSame
#print axioms grant
#print axioms pivotal
#print axioms live
#print axioms turn
#print axioms firstEdge
#print axioms codeEdge
#print axioms permissionIdentity
#print axioms lostPair
#print axioms onePermission
#print axioms noTriangle
#print axioms remoteDenied
#print axioms slot
#print axioms fixed
#print axioms noCopy
#print axioms twins
#print axioms panelCost
#print axioms noRemote
#print axioms same
#print axioms anyPost
#print axioms decode
#print axioms allOrNothing
#print axioms historyLoss
#print axioms attaining
#print axioms addressed
#print axioms minimumFuture
#print axioms attainFuture
#print axioms onDecoder
#print axioms capacity
#print axioms auditLoss
#print axioms auditCost
#print axioms auditBit
#print axioms leaf
#print axioms leafless
#print axioms noRelabelling
#print axioms sideSwitch
#print axioms exchange
#print axioms movement
#print axioms closedExample
#print axioms completePost
#print axioms resetLoss
#print axioms lossless
#print axioms reversibleDecoder
#print axioms carrierExists
#print axioms futureBound
end AccessLoss
