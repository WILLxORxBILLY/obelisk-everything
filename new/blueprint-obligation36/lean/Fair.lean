import Std

namespace Obligation36

/- Finite test for infinite nonseparation. Only the states and list of
   obligations must be finite. All visible data, context and controls that
   constrain future transitions must be represented in the input relation. -/

abbrev Edge (S A : Type) := S → A → S → Prop
abbrev Rules (S A : Type) := List (Edge S A × Edge S A)

variable {S A : Type} {G H : Edge S A} {x y z : S}

def Often (P : Nat → Prop) := ∀ n, ∃ k, n ≤ k ∧ P k

def Seen (s : Nat → S) (a : Nat → A) (P : Edge S A) (k : Nat) :=
  P (s k) (a k) (s (k+1))

def Admits (G : Edge S A) (x : S) (R : Rules S A) :=
  ∃ (s : Nat → S) (a : Nat → A), s 0 = x ∧ (∀ i, Seen s a G i) ∧
    ∀ p ∈ R, Often (Seen s a p.1) → Often (Seen s a p.2)

structure Span (G : Edge S A) (x y : S) where
  n : Nat
  s : Nat → S
  a : Nat → A
  start : s 0 = x
  stop : s n = y
  good : ∀ i, i < n → Seen s a G i

def Reach (G : Edge S A) (x y : S) := x = y ∨ Nonempty (Span G x y)

def Has (G P : Edge S A) := ∃ u a v, G u a v ∧ P u a v

-- An edge-support witness can select a proper subgraph of a maximal SCC.
def Region (G : Edge S A) (start : S) (R : Rules S A) :=
  ∃ (H : Edge S A) (x : S), (∀ u a v, H u a v → G u a v) ∧
    Reach G start x ∧ (∃ u a v, H u a v) ∧
    (∀ u a v, H u a v → Reach H x u ∧ Reach H v x) ∧
    ∀ p ∈ R, Has H p.1 → Has H p.2

-- One common cutoff suffices for all finitely many states and triggers.
theorem cutoff {I : Type} (L : List I) (P : I → Nat → Prop) :
    ∃ n, ∀ i ∈ L, ∀ k, n ≤ k → P i k → Often (P i) := by
  induction L with
  | nil => exact ⟨0, by simp⟩
  | cons j t ih =>
    obtain ⟨m,hm⟩ := ih
    by_cases a : Often (P j)
    · refine ⟨m, ?_⟩
      intro i h k le b
      rcases List.mem_cons.mp h with rfl|h
      · exact a
      · exact hm _ h _ le b
    · unfold Often at a
      have b : ∃ n, ¬ ∃ k, n ≤ k ∧ P j k := Classical.not_forall.mp a
      obtain ⟨n,hn⟩ := b
      refine ⟨m+n, ?_⟩
      intro i h k le c
      rcases List.mem_cons.mp h with rfl|h
      · exact False.elim (hn ⟨k,by omega,c⟩)
      · exact hm _ h k (by omega) c

theorem between (G : Edge S A) (s : Nat → S) (a : Nat → A)
    (u v : Nat) (le : u ≤ v) (valid : ∀ k, u ≤ k → Seen s a G k) :
    Reach G (s u) (s v) := by
  refine .inr ⟨⟨v-u, fun i => s (u+i), fun i => a (u+i), rfl, ?_, ?_⟩⟩
  · exact congrArg s (by omega)
  · intro i _
    exact valid (u+i) (by omega)

theorem recurrent (states : List S) (all : ∀ u, u ∈ states)
    {R : Rules S A} (h : Admits G x R) : Region G x R := by
  obtain ⟨s,a,start,good,fair⟩ := h
  obtain ⟨m,hm⟩ := cutoff states (fun u i => s i = u)
  obtain ⟨r,hr⟩ := cutoff R (fun p => Seen s a p.1)
  let n := m+r
  let H : Edge S A := fun u b v =>
    ∃ i, n ≤ i ∧ s i = u ∧ a i = b ∧ s (i+1) = v
  have tail : ∀ i, n ≤ i → Seen s a H i := fun i hi => ⟨i,hi,rfl,rfl,rfl⟩
  refine ⟨H,s n,?_,?_,⟨_,_,_,tail n (by omega)⟩,?_,?_⟩
  · rintro _ _ _ ⟨i,_,rfl,rfl,rfl⟩
    exact good i
  · rw [← start]
    exact between G s a 0 n (by omega) (fun i _ => good i)
  · rintro _ _ _ ⟨i,hi,rfl,rfl,rfl⟩
    obtain ⟨k,le,hk⟩ := hm (s n) (all _) n (by unfold n; omega) rfl (i+1)
    refine ⟨between H s a n i hi tail,?_⟩
    have back := between H s a (i+1) k le (fun j hj => tail j (by omega))
    change s k = s n at hk
    rwa [hk] at back
  · rintro p hp ⟨u,b,v,⟨i,hi,rfl,rfl,rfl⟩,hit⟩
    have occ := hr p hp i (by unfold n at hi; omega) hit
    obtain ⟨k,le,q⟩ := fair p hp occ n
    exact ⟨_,_,_,tail k le,q⟩
namespace Span

def hit (p : Span G x y) (P : Edge S A) := ∃ i, i < p.n ∧ Seen p.s p.a P i

def one {b : A} (e : G x b y) : Span G x y :=
  ⟨1,fun i => if i = 0 then x else y,fun _ => b,rfl,rfl,by
    intro i h
    have : i = 0 := by omega
    subst i
    exact e⟩

theorem ofReach (h : Reach G x y) (b : A) : Nonempty (Span G x y) := by
  rcases h with rfl|p
  · exact ⟨⟨0,fun _ => x,fun _ => b,rfl,rfl,by simp⟩⟩
  · exact p

def catS (p : Span G x y) (q : Span G y z) (i : Nat) :=
  if i < p.n then p.s i else q.s (i-p.n)

def catA (p : Span G x y) (q : Span G y z) (i : Nat) :=
  if i < p.n then p.a i else q.a (i-p.n)

theorem left (p : Span G x y) (q : Span G y z) (i : Nat) (h : i ≤ p.n) :
    p.catS q i = p.s i := by
  by_cases e : i < p.n
  · simp [catS,e]
  · have eq : i=p.n := by omega
    rw [eq]
    simp [catS,q.start,p.stop]

theorem right (p : Span G x y) (q : Span G y z) (i : Nat) :
    p.catS q (p.n+i) = q.s i := by simp [catS, show ¬ p.n+i < p.n by omega]

theorem leftSeen (p : Span G x y) (q : Span G y z)
    (P : Edge S A) (i : Nat) (h : i < p.n) :
    Seen (p.catS q) (p.catA q) P i ↔ Seen p.s p.a P i := by
  unfold Seen
  rw [left p q i (by omega), left p q (i+1) (by omega)]
  simp [catA,h]

theorem rightSeen (p : Span G x y) (q : Span G y z)
    (P : Edge S A) (i : Nat) :
    Seen (p.catS q) (p.catA q) P (p.n+i) ↔ Seen q.s q.a P i := by
  unfold Seen
  rw [Nat.add_assoc]
  simp [catA,right, show ¬ p.n+i < p.n by omega]

def join (p : Span G x y) (q : Span G y z) : Span G x z :=
  ⟨p.n+q.n,p.catS q,p.catA q,
    (left p q 0 (by omega)).trans p.start,
    (right p q q.n).trans q.stop,by
      intro i hi
      by_cases h : i < p.n
      · exact (leftSeen p q G i h).mpr (p.good i h)
      · let k := i-p.n
        have e : i = p.n+k := by unfold k; omega
        rw [e]
        exact (rightSeen p q G k).mpr (q.good k (by omega))⟩

theorem hitLeft (p : Span G x y) (q : Span G y z) {P : Edge S A}
    (h : p.hit P) : (p.join q).hit P := by
  obtain ⟨i,hi,e⟩ := h
  exact ⟨i,show i < p.n+q.n by omega,(leftSeen p q P i hi).mpr e⟩

theorem hitRight (p : Span G x y) (q : Span G y z) {P : Edge S A}
    (h : q.hit P) : (p.join q).hit P := by
  obtain ⟨i,hi,e⟩ := h
  exact ⟨p.n+i,show p.n+i < p.n+q.n by omega,(rightSeen p q P i).mpr e⟩

def lift (p : Span H x y) (sub : ∀ u a v, H u a v → G u a v) : Span G x y :=
  ⟨p.n,p.s,p.a,p.start,p.stop,fun i h => sub _ _ _ (p.good i h)⟩

end Span

def Lasso (G : Edge S A) (start : S) (R : Rules S A) :=
  ∃ (x : S) (_p : Span G start x) (q : Span G x x),
    0 < q.n ∧ ∀ r ∈ R, q.hit r.1 → q.hit r.2

theorem detour {P : Edge S A}
    (conn : ∀ u a v, H u a v → Reach H x u ∧ Reach H v x)
    (e : Has H P) : ∃ w : Span H x x, 0 < w.n ∧ w.hit P := by
  obtain ⟨u,b,v,h,g⟩ := e
  obtain ⟨hu,hv⟩ := conn u b v h
  obtain ⟨a⟩ := Span.ofReach hu b
  obtain ⟨d⟩ := Span.ofReach hv b
  have t : (Span.one h).hit P := ⟨0,show 0 < 1 by decide,g⟩
  exact ⟨a.join ((Span.one h).join d),show 0 < a.n+(1+d.n) by omega,
    a.hitRight _ ((Span.one h).hitLeft d t)⟩

theorem tour (R : Rules S A) (edge : ∃ u a v, H u a v)
    (conn : ∀ u a v, H u a v → Reach H x u ∧ Reach H v x)
    (fair : ∀ p ∈ R, Has H p.1 → Has H p.2) :
    ∃ w : Span H x x, 0 < w.n ∧ ∀ r ∈ R, Has H r.1 → w.hit r.2 := by
  induction R with
  | nil =>
    obtain ⟨u,b,v,h⟩ := edge
    obtain ⟨w,hpos,_⟩ := detour (P := H) conn ⟨u,b,v,h,h⟩
    exact ⟨w,hpos,by simp⟩
  | cons a t ih =>
    obtain ⟨w,hpos,hw⟩ := ih (fun r hr => fair r (List.mem_cons_of_mem a hr))
    by_cases c : Has H a.1
    · obtain ⟨k,_,hk⟩ := detour conn (fair a (by simp) c)
      refine ⟨w.join k,show 0<w.n+k.n by omega,?_⟩
      intro r h trigger
      rcases List.mem_cons.mp h with rfl|h
      · exact w.hitRight k hk
      · exact w.hitLeft k (hw r h trigger)
    · refine ⟨w,hpos,?_⟩
      intro r h trigger
      rcases List.mem_cons.mp h with rfl|h
      · exact False.elim (c trigger)
      · exact hw r h trigger

theorem extract {R : Rules S A} (h : Region G x R) : Lasso G x R := by
  obtain ⟨H,y,sub,r,edge,conn,fair⟩ := h
  obtain ⟨w,pos,hw⟩ := tour R edge conn fair
  obtain ⟨p⟩ := Span.ofReach r (w.a 0)
  refine ⟨y,p,w.lift sub,pos,?_⟩
  rintro r hr ⟨i,le,h⟩
  exact hw r hr ⟨_,_,_,w.good i le,h⟩


namespace Span

variable (p : Span G x y) (q : Span G y y)

def stateAt (i : Nat) :=
  if i < p.n then p.s i else q.s ((i-p.n)%q.n)

def tagAt (i : Nat) :=
  if i < p.n then p.a i else q.a ((i-p.n)%q.n)

theorem early (i : Nat) (h : i ≤ p.n) : stateAt p q i = p.s i := by
  by_cases e : i < p.n
  · simp [stateAt,e]
  · have eq : i=p.n := by omega
    rw [eq]
    simp [stateAt,p.stop,q.start]

theorem late (k : Nat) : stateAt p q (p.n+k) = q.s (k%q.n) := by
  simp [stateAt,show ¬ p.n+k < p.n by omega]

theorem next (pos : 0 < q.n) (k : Nat) :
    q.s ((k+1)%q.n) = q.s (k%q.n+1) := by
  have bound := Nat.mod_lt k pos
  rw [← Nat.mod_add_mod]
  by_cases c : k%q.n+1<q.n
  · rw [Nat.mod_eq_of_lt c]
  · have eq : k%q.n+1 = q.n := by omega
    rw [eq,Nat.mod_self,q.start,q.stop]

theorem lateSeen (pos : 0 < q.n) (P : Edge S A) (k : Nat) :
    Seen (stateAt p q) (tagAt p q) P (p.n+k) ↔ Seen q.s q.a P (k%q.n) := by
  unfold Seen
  rw [Nat.add_assoc,late,late,q.next pos]
  simp [tagAt,show ¬ p.n+k < p.n by omega]

theorem endless (pos : 0 < q.n) (i : Nat) :
    Seen (stateAt p q) (tagAt p q) G i := by
  by_cases e : i < p.n
  · unfold Seen
    rw [early p q i (by omega),early p q (i+1) (by omega)]
    simp only [tagAt,e,ite_true]
    exact p.good i e
  · rw [show i=p.n+(i-p.n) by omega]
    exact (p.lateSeen q pos G _).mpr (q.good _ (Nat.mod_lt _ pos))

theorem infinitely (pos : 0 < q.n) (P : Edge S A) :
    Often (Seen (stateAt p q) (tagAt p q) P) ↔ q.hit P := by
  constructor
  · intro freq
    obtain ⟨i,le,e⟩ := freq p.n
    rw [show i=p.n+(i-p.n) by omega] at e
    exact ⟨_,Nat.mod_lt _ pos,(p.lateSeen q pos P _).mp e⟩
  · rintro ⟨i,lt,e⟩ n
    have bound := Nat.le_mul_of_pos_right n pos
    refine ⟨p.n+(i+n*q.n),by omega,(p.lateSeen q pos P _).mpr ?_⟩
    rwa [Nat.add_mul_mod_self_right,Nat.mod_eq_of_lt lt]

end Span

theorem repeatLoop {R : Rules S A} (h : Lasso G x R) : Admits G x R := by
  obtain ⟨y,p,q,pos,hits⟩ := h
  refine ⟨p.stateAt q,p.tagAt q,(p.early q 0 (by omega)).trans p.start,
    p.endless q pos,?_⟩
  intro r h occ
  exact (p.infinitely q pos _).mpr (hits r h ((p.infinitely q pos _).mp occ))

theorem exactRegion (states : List S) (all : ∀ u, u ∈ states) (R : Rules S A) :
    Admits G x R ↔ Region G x R :=
  ⟨recurrent states all,fun h => repeatLoop (extract h)⟩

theorem exactLasso (states : List S) (all : ∀ u, u ∈ states) (R : Rules S A) :
    Admits G x R ↔ Lasso G x R :=
  ⟨fun h => extract (recurrent states all h),repeatLoop⟩


-- Exact-state monitoring is a stronger assumption than recurrence of
-- command names. The trigger reads the actual source before the event.
abbrev Arc (S A : Type) := S × A × S

def edgeRule (e : Arc S A) : Edge S A × Edge S A :=
  (fun u _ _ => u = e.1, fun u a v => u = e.1 ∧ a = e.2.1 ∧ v = e.2.2)

def Listed (F : Edge S A) (L : List (Arc S A)) :=
  ∀ u a v, F u a v ↔ (u,a,v) ∈ L

def Out (H : Edge S A) (u : S) := ∃ a v, H u a v

theorem Reach.out {u v : S} (h : Reach H u v) : u = v ∨ Out H u := by
  rcases h with rfl|⟨⟨p⟩⟩
  · exact .inl rfl
  by_cases z : p.n = 0
  · exact .inl (p.start.symm.trans (z ▸ p.stop))
  · have g : H (p.s 0) (p.a 0) (p.s 1) := p.good 0 (by omega)
    rw [p.start] at g
    exact .inr ⟨_,_,g⟩

theorem Reach.trans {u v w : S} (h : Reach G u v) (g : Reach G v w) :
    Reach G u w := by
  rcases h with rfl|⟨⟨p⟩⟩
  · exact g
  rcases g with rfl|⟨⟨q⟩⟩
  · exact .inr ⟨p⟩
  · exact .inr ⟨p.join q⟩

theorem Reach.closed {u v : S} (h : Reach G u v) (P : S → Prop)
    (hold : ∀ i a j, P i → G i a j → P j) (base : P u) : P v := by
  rcases h with rfl|⟨⟨p⟩⟩
  · exact base
  have step : ∀ k, k ≤ p.n → P (p.s k) := by
    intro k
    induction k with
    | zero => intro; rwa [p.start]
    | succ i ih =>
      intro le
      exact hold _ _ _ (ih (by omega)) (p.good i (by omega))
  rw [← p.stop]
  exact step _ (by omega)

theorem Reach.map {u v : S} (h : Reach G u v) (f : ∀ i a j, G i a j → H i a j) :
    Reach H u v :=
  h.closed (Reach H u) (fun i a j pi e =>
    pi.trans (.inr ⟨Span.one (f i a j e)⟩)) (.inl rfl)

-- Returning allows, for example, a charged inverse enacted with the
-- opposite direction. The return path need not be one edge.
def Returning (F : Edge S A) (x : S) := ∀ i, Reach F x i → Reach F i x

def NoExit (F G : Edge S A) (x : S) :=
  ∀ i a j, Reach F x i → F i a j → G i a j

theorem saturated {F : Edge S A} {L : List (Arc S A)}
    (listed : Listed F L) (sub : ∀ i a j, G i a j → F i a j)
    (ret : Returning F x) (reg : Region G x (L.map edgeRule)) :
    Out F x ∧ NoExit F G x := by
  obtain ⟨H,c,inc,hc,⟨u,b,v,edge⟩,conn,fair⟩ := reg
  have live : Out H c := by
    rcases (conn _ _ _ edge).1.out with he|ho
    · rw [he]
      exact ⟨_,_,edge⟩
    · exact ho
  have consume : ∀ i a j, Out H i → F i a j → H i a j := by
    rintro i a j ⟨a',j',h⟩ legal
    have mem := List.mem_map_of_mem (f := edgeRule) ((listed i a j).mp legal)
    obtain ⟨w,d,k,t,eq⟩ := fair _ mem ⟨i,a',j',h,rfl⟩
    change w=i ∧ d=a ∧ k=j at eq
    obtain ⟨rfl,rfl,rfl⟩ := eq
    exact t
  have prop : ∀ i a j, Out H i → F i a j → Out H j := by
    intro i a j hi f
    rcases (conn _ _ _ (consume i a j hi f)).2.out with he|ho
    · rwa [he]
    · exact ho
  have hx : Out H x := (ret c (hc.map sub)).closed (Out H) prop live
  obtain ⟨a,j,gg⟩ := hx
  exact ⟨⟨_,_,sub _ _ _ (inc _ _ _ gg)⟩,
    fun i a j hi f => inc _ _ _ (consume i a j (hi.closed (Out H) prop ⟨_,_,gg⟩) f)⟩


theorem complete {F : Edge S A} {L : List (Arc S A)}
    (listed : Listed F L) (ret : Returning F x) (alive : Out F x)
    (safe : NoExit F G x) : Region G x (L.map edgeRule) := by
  let H : Edge S A := fun i a j => Reach F x i ∧ F i a j
  have lift : ∀ u v, Reach F x u → Reach F u v → Reach H u v := by
    intro u v path go
    have h := go.closed (fun i => Reach F x i ∧ Reach H u i)
      (fun i a j hi f => ⟨hi.1.trans (.inr ⟨Span.one f⟩),
        hi.2.trans (.inr ⟨Span.one (G := H) (x := i) (b := a) (y := j) ⟨hi.1,f⟩⟩)⟩)
      ⟨path,.inl rfl⟩
    exact h.2
  obtain ⟨b,z,hz⟩ := alive
  refine ⟨H,x,(fun i a j h => safe i a j h.1 h.2),.inl rfl,⟨x,b,z,.inl rfl,hz⟩,?_,?_⟩
  · rintro i a j ⟨reach,f⟩
    have r : Reach F x j := reach.trans (.inr ⟨Span.one f⟩)
    exact ⟨lift x i (.inl rfl) reach,lift j x r (ret j r)⟩
  · intro p hp
    obtain ⟨⟨i,a,j⟩,m,rfl⟩ := List.mem_map.mp hp
    rintro ⟨u,_,_,⟨reach,_⟩,eq⟩
    change u=i at eq
    subst u
    exact ⟨i,a,j,⟨reach,(listed i a j).mpr m⟩,rfl,rfl,rfl⟩

-- With full-state edge fairness, return access makes every reachable
-- separating operation inevitable on every infinite admissible run.
theorem reversible (states : List S) (all : ∀ u, u ∈ states)
    {F : Edge S A} {L : List (Arc S A)}
    (listed : Listed F L) (sub : ∀ i a j, G i a j → F i a j)
    (ret : Returning F x) :
    Admits G x (L.map edgeRule) ↔ Out F x ∧ NoExit F G x := by
  rw [exactRegion states all]
  exact ⟨saturated listed sub ret,fun h => complete listed ret h.1 h.2⟩

#print axioms cutoff
#print axioms recurrent
#print axioms tour
#print axioms extract
#print axioms repeatLoop
#print axioms exactRegion
#print axioms exactLasso
#print axioms saturated
#print axioms complete
#print axioms reversible

end Obligation36
