import Obelisk
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskSearch.memory_iff

namespace Closure
variable {X I V R Z : Type}
def Recovers (read : X → R) (target : X → Z) :=
  ∃ d : {v // ∃ x, read x = v} → Z, ∀ x, d ⟨read x,x,rfl⟩ = target x

def run (f : I → X → X) (x : X) : List I → X
  | [] => x
  | i::w => run f (f i x) w

theorem concat (f : I → X → X) (x : X) (w u : List I) :
    run f x (w ++ u) = run f (run f x w) u := by
  induction w generalizing x with
  | nil => rfl
  | cons i w ih => exact ih (f i x)

def Stable (f : I → X → X) (q : X → Z) (x : X) :=
  ∀ w, q (run f x w) = q x

theorem inheritance (f : I → X → X) (q : X → Z) (x : X)
    (h : Stable f q x) (w : List I) : Stable f q (run f x w) := by
  intro u
  rw [← concat,h,h]

theorem lossOfReturn (f : I → X → X) (q : X → Z) (x : X) (w : List I)
    (old : ¬Stable f q x) (new : Stable f q (run f x w)) :
    ∀ u, run f (run f x w) u ≠ x := by
  intro u e
  have a := inheritance _ _ _ new u
  rw [e] at a
  exact old a

-- Every power gained by an internal step has an earlier possible enactment
-- when the acquisition itself is included among the system's moves.
theorem priorPossibility (f : I → X → X) (q : X → Z) (x : X) (w u : List I)
    (kept : q (run f x w) = q x)
    (effect : q (run f (run f x w) u) ≠ q (run f x w)) :
    q (run f x (w++u)) ≠ q x := by
  rw [concat]
  exact fun e => effect (e.trans kept.symm)

theorem conflict (q : X → Z) (finish act : X → X) (x : X)
    (safe : q (act (finish x)) = q (finish x))
    (power : q (finish (act x)) ≠ q (finish x)) :
    finish (act x) ≠ act (finish x) :=
  fun e => power ((congrArg q e).trans safe)

-- Binary charge values, otherness = inequality, simultaneous reversal is invisible.
structure Five where
  a : Bool
  b : Bool
  r : Bool
  c : Bool
  d : Bool
  deriving DecidableEq, Repr
inductive Move where | swap | settle | intervene
def play : Move → Five → Five
  | .swap, x => {x with c := x.d, d := x.c}
  | .settle, x => {x with b := x.a}
  | .intervene, x => if x.c != x.b then {x with a := x.b} else x
def read5 (x : Five) := (x.a ^^ x.r, x.b ^^ x.r)
def outcome (x : Five) := x.a ^^ x.r
def initial (z : Bool) : Five := ⟨true,false,false,z,!z⟩
def ability (x : Five) := outcome (play .intervene x) != outcome x

theorem silent :
    play .swap (initial false) = initial true ∧
    read5 (initial false) = read5 (initial true) ∧
    ability (initial false) = false ∧ ability (initial true) = true ∧
    (∀ b, outcome (play .settle (initial b)) = true) ∧
    outcome (play .settle (play .intervene (initial true))) = false ∧
    outcome (play .intervene (play .settle (initial true))) = true := by decide

theorem persists (x : Five) (e : x.a = x.b) (w : List Move) :
    (run play x w).a = x.a ∧ (run play x w).b = x.b ∧ (run play x w).r = x.r := by
  induction w generalizing x with
  | nil => exact ⟨rfl,rfl,rfl⟩
  | cons i w ih =>
    have p : (play i x).a = x.a ∧ (play i x).b = x.b ∧ (play i x).r = x.r := by
      cases i with
      | swap => exact ⟨rfl,rfl,rfl⟩
      | settle => exact ⟨rfl,e,rfl⟩
      | intervene => rw [play]; split <;> simp [e]
    rw [run]
    obtain ⟨a,b,c⟩ := ih _ (p.1.trans (e.trans p.2.1.symm))
    exact ⟨a.trans p.1,b.trans p.2.1,c.trans p.2.2⟩

theorem bothCanConclude (x : Five) : Stable play outcome (play .settle x) := by
  intro w
  obtain ⟨a,_,r⟩ := persists (play .settle x) rfl w
  unfold outcome
  rw [a,r]

theorem neitherClosed (b : Bool) : ¬ Stable play outcome (initial b) := by
  intro h
  cases b
  · have t := h [.swap,.intervene]; contradiction
  · have t := h [.intervene]; contradiction

theorem abilityRepair (tag : Bool → R) :
    Recovers (fun b => (read5 (initial b),tag b)) (fun b => ability (initial b)) ↔
    tag false ≠ tag true := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h e
    have t := h false true (Prod.ext rfl e)
    contradiction
  · intro h x y e
    have a : tag x = tag y := congrArg Prod.snd e
    cases x <;> cases y
    · rfl
    · exact False.elim (h a)
    · exact False.elim (h a.symm)
    · rfl

theorem abilityPrice :
    ¬ Recovers (fun b => read5 (initial b)) (fun b => ability (initial b)) ∧
    Recovers (fun b => (read5 (initial b),b)) (fun b => ability (initial b)) := by
  refine ⟨?_,(abilityRepair id).mpr (by decide)⟩
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  intro h
  have t := h false true rfl
  contradiction

-- One receiver, binary labels, no hidden state, global exchange of labels.
theorem signedRule (g : Bool → Bool → Bool)
    (sym : ∀ x y, g (!x) (!y) = !(g x y))
    (essential : ∃ y, g false y ≠ g true y) :
    ∀ x y, g x y = (x ^^ g false false) := by
  have a := sym false false
  have b := sym false true
  change g true true = !(g false false) at a
  change g true false = !(g false true) at b
  obtain ⟨y,h⟩ := essential
  have c : g false true = g false false := by
    cases y <;> cases p : g false true <;> cases q : g false false <;> simp_all
  intro x z
  cases x <;> cases z <;> simp [a,b,c]

-- The available ports are arbitrary. A word is any finite list of port uses.
structure Net (V I : Type) where
  src : I → V
  dst : I → V
  sign : I → Bool

variable [DecidableEq V]
def write (G : Net V I) (i : I) (x : V → Bool) (v : V) :=
  if v = G.dst i then x (G.src i) ^^ G.sign i else x v

def pair (a b : V) (x : V → Bool) := x a ^^ x b

inductive Past (G : Net V I) (a b : V) : V → Prop where
  | left : Past G a b a
  | right : Past G a b b
  | back (i : I) : Past G a b (G.dst i) → Past G a b (G.src i)

def Fits (G : Net V I) (a b : V) (x : V → Bool) :=
  ∀ i, Past G a b (G.dst i) → x (G.dst i) = (x (G.src i) ^^ G.sign i)

theorem cancel (a b c : Bool) (e : (a ^^ c) = (b ^^ c)) : a = b := by
  cases a <;> cases b <;> cases c <;> first | rfl | contradiction

theorem oneSide (p q r s : Bool)
    (e : (p ^^ q) = (r ^^ s)) (h : p = r ∨ q = s) : p = r ∧ q = s := by
  rcases h with h|h
  · subst r
    rw [Bool.xor_comm p q,Bool.xor_comm p s] at e
    exact ⟨rfl,cancel _ _ _ e⟩
  · subst s
    exact ⟨cancel _ _ _ e,rfl⟩

theorem endpoints (G : Net V I) (a b : V) (ne : a ≠ b) (x : V → Bool)
    (h : Stable (write G) (pair a b) x) (w : List I) :
    run (write G) x w a = x a ∧ run (write G) x w b = x b := by
  induction w generalizing x with
  | nil => exact ⟨rfl,rfl⟩
  | cons i w ih =>
    have now : pair a b (write G i x) = pair a b x := h [i]
    have same := oneSide _ _ _ _ now (by
      by_cases k : a = G.dst i
      · have u : b ≠ G.dst i := fun t => ne (k.trans t.symm)
        exact .inr (by simp [write,u])
      · exact .inl (by simp [write,k]))
    have next := ih (write G i x) (inheritance _ _ _ h [i])
    exact ⟨next.1.trans same.1,next.2.trans same.2⟩

theorem frozen (G : Net V I) (a b : V) (ne : a ≠ b) (x : V → Bool)
    (h : Stable (write G) (pair a b) x) {v : V} (p : Past G a b v) :
    ∀ w, run (write G) x w v = x v := by
  induction p with
  | left => exact fun w => (endpoints G a b ne x h w).1
  | right => exact fun w => (endpoints G a b ne x h w).2
  | back i _ ih =>
    intro w
    have t := ih (w++[i])
    have u := ih [i]
    rw [concat] at t
    apply cancel _ _ (G.sign i)
    simpa [run,write] using t.trans u.symm

theorem unchanged (G : Net V I) (a b : V) (x : V → Bool) (f : Fits G a b x)
    (w : List I) : ∀ v, Past G a b v → run (write G) x w v = x v := by
  induction w generalizing x with
  | nil => exact fun _ _ => rfl
  | cons i w ih =>
    have e : ∀ v, Past G a b v → write G i x v = x v := by
      intro v p
      by_cases eq : v = G.dst i
      · subst v
        simpa [write] using (f i p).symm
      · simp [write,eq]
    have g : Fits G a b (write G i x) := by
      intro j p
      rw [e _ p,e _ (.back j p),f j p]
    intro v p
    exact (ih _ g v p).trans (e v p)

theorem closure (G : Net V I) (a b : V) (ne : a ≠ b) (x : V → Bool) :
    Stable (write G) (pair a b) x ↔ Fits G a b x := by
  constructor
  · intro h i p
    simpa [run,write] using (frozen G a b ne x h p [i]).symm
  · intro h w
    unfold pair
    rw [unchanged G a b x h w a .left,unchanged G a b x h w b .right]

-- Compare two worlds along the very same schedule. Signs cancel.
def plain (G : Net V I) : Net V I := ⟨G.src,G.dst,fun _ => false⟩
def gap (x y : V → Bool) (v : V) := x v ^^ y v

theorem cancelBoth (a b c : Bool) : ((a ^^ c) ^^ (b ^^ c)) = (a ^^ b) := by
  cases a <;> cases b <;> cases c <;> rfl

theorem difference (G : Net V I) (x y : V → Bool) (w : List I) :
    run (write (plain G)) (gap x y) w = gap (run (write G) x w) (run (write G) y w) := by
  induction w generalizing x y with
  | nil => rfl
  | cons i w ih =>
    have e : write (plain G) i (gap x y) = gap (write G i x) (write G i y) := by
      funext v
      by_cases p : v = G.dst i
      · simp only [plain,write,gap,p,ite_true,Bool.xor_false]
        exact (cancelBoth _ _ _).symm
      · simp [plain,write,gap,p]
    rw [run,e,ih]; rfl

omit [DecidableEq V] in
theorem plainPast (G : Net V I) (a b v : V) :
    Past (plain G) a b v ↔ Past G a b v := by
  constructor <;> intro h <;> induction h with
  | left => exact .left
  | right => exact .right
  | back i _ ih => exact .back i ih

def profile (G : Net V I) (a b : V) (x : V → Bool) (w : List I) :=
  pair a b (run (write G) x w)
def localRead (G : Net V I) (a b : V) (x : V → Bool) (v : {v // Past G a b v}) :=
  pair a v.val x

theorem square (p q r s : Bool) :
    (p ^^ q) = (r ^^ s) ↔ ((p ^^ r) ^^ (q ^^ s)) = false := by decide +revert

theorem diagonal (p q r s : Bool) :
    (p ^^ q) = (r ^^ s) ↔ (p ^^ r) = (q ^^ s) := by decide +revert

theorem exactProfile (G : Net V I) (a b : V) (ne : a ≠ b) (x y : V → Bool) :
    profile G a b x = profile G a b y ↔ localRead G a b x = localRead G a b y := by
  have link : ∀ w, profile G a b x w = profile G a b y w ↔
      pair a b (run (write (plain G)) (gap x y) w) = false := by
    intro w
    rw [difference]
    exact square _ _ _ _
  constructor
  · intro h
    have zero := fun w => (link w).mp (congrFun h w)
    have base : gap x y a = gap x y b :=
      (diagonal _ _ _ _).mp (congrFun h [])
    have ok : Stable (write (plain G)) (pair a b) (gap x y) :=
      fun w => (zero w).trans (zero []).symm
    have f := (closure _ _ _ ne _).mp ok
    have all : ∀ v, Past G a b v → gap x y a = gap x y v := by
      intro v p
      induction p with
      | left => rfl
      | right => exact base
      | back i p ih =>
        have k := f i ((plainPast G a b _).mpr p)
        exact ih.trans (by simpa [plain] using k)
    funext v
    exact (diagonal _ _ _ _).mpr (all _ v.property)
  · intro h
    have all : ∀ v, Past G a b v → gap x y a = gap x y v :=
      fun v p => (diagonal _ _ _ _).mp (congrFun h ⟨v,p⟩)
    have f : Fits (plain G) a b (gap x y) := by
      intro i p
      have k := (plainPast G a b (G.dst i)).mp p
      simpa [plain] using (all _ k).symm.trans (all _ (.back i k))
    have ok := (closure (plain G) a b ne _).mpr f
    funext w
    apply (link w).mpr
    rw [ok]
    unfold pair
    rw [all b .right,Bool.xor_self]

theorem minimum (G : Net V I) (a b : V) (ne : a ≠ b) (read : (V → Bool) → R) :
    Recovers read (profile G a b) ↔
    ∀ x y, read x = read y → localRead G a b x = localRead G a b y := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun h x y e => (exactProfile G a b ne x y).mp (h x y e)
  · exact fun h x y e => (exactProfile G a b ne x y).mpr (h x y e)

theorem attains (G : Net V I) (a b : V) (ne : a ≠ b) :
    Recovers (localRead G a b) (profile G a b) :=
  (minimum G a b ne _).mpr (fun _ _ e => e)

-- Isolating each required group of possible seeds by future supply.
theorem supply {P : Type} {E : I → P → Prop} (irr : ObeliskSearch.Irredundant E)
    (read : (P → Prop) → R) :
    Recovers read (fun s u => ObeliskSearch.Success E (ObeliskSearch.Join s u)) ↔
    ∀ s t, read s = read t → ∀ i, ObeliskSearch.Hit (E i) s ↔ ObeliskSearch.Hit (E i) t := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h s t e
    apply (ObeliskSearch.memory_iff irr s t).mp
    exact fun u => Iff.of_eq (congrFun (h s t e) u)
  · intro h s t e
    exact funext (fun u => propext ((ObeliskSearch.memory_iff irr s t).mpr (h s t e) u))

-- Physical edits. The terminal representative is fixed on the causal region only.
def Reaches (G : Net V I) (a b : V) (x goal : V → Bool) (w : List I) :=
  ∀ v, Past G a b v → run (write G) x w v = goal v

theorem mustWrite (G : Net V I) (x : V → Bool) (w : List I) (v : V)
    (e : x v ≠ run (write G) x w v) : v ∈ w.map G.dst := by
  induction w generalizing x with
  | nil => exact False.elim (e rfl)
  | cons i w ih =>
    by_cases k : v = G.dst i
    · exact List.mem_cons.mpr (.inl k)
    · apply List.mem_cons.mpr
      right
      apply ih (write G i x)
      rw [run] at e
      simpa [show write G i x v = x v by simp [write,k]] using e

theorem trim (G : Net V I) (a b : V) (goal : V → Bool) (f : Fits G a b goal)
    (x z : V → Bool) (w : List I) (r : Reaches G a b x goal w)
    (dom : ∀ v, Past G a b v → x v = goal v → z v = goal v) :
    ∃ t, Reaches G a b z goal t ∧ (t.map G.dst).Nodup ∧
      ∀ v ∈ t.map G.dst, Past G a b v ∧ z v ≠ goal v := by
  induction w generalizing x z with
  | nil => exact ⟨[],fun v p => dom v p (r v p),by simp,by simp⟩
  | cons i w ih =>
    have rr : Reaches G a b (write G i x) goal w := r
    by_cases take : Past G a b (G.dst i) ∧ z (G.dst i) ≠ goal (G.dst i) ∧
        z (G.src i) = goal (G.src i)
    · obtain ⟨p,bad,good⟩ := take
      have ok : write G i z (G.dst i) = goal (G.dst i) := by
        simp only [write,ite_true,good,f i p]
      have d : ∀ v, Past G a b v → write G i x v = goal v → write G i z v = goal v := by
        intro v h e
        by_cases eq : v = G.dst i
        · exact eq.symm ▸ ok
        · simp only [write,ite_eq_right eq] at e ⊢
          exact dom v h e
      obtain ⟨t,done,nd,changes⟩ := ih _ _ rr d
      refine ⟨i::t,done,List.nodup_cons.mpr ⟨fun h => (changes _ h).2 ok,nd⟩,?_⟩
      intro v mem
      rcases List.mem_cons.mp mem with eq|m
      · subst v; exact ⟨p,bad⟩
      · obtain ⟨h,k⟩ := changes v m
        have ne : v ≠ G.dst i := by
          intro e
          subst v
          exact k ok
        exact ⟨h,by simpa [write,ne] using k⟩
    · apply ih (write G i x) z rr
      intro v p e
      by_cases eq : v = G.dst i
      · subst v
        apply Classical.byContradiction
        intro bad
        apply take
        refine ⟨p,bad,dom _ (.back i p) ?_⟩
        rw [f i p] at e
        apply cancel _ _ (G.sign i)
        simpa [write] using e
      · exact dom v p (by simpa [write,eq] using e)

theorem editPrice (G : Net V I) (a b : V) (x goal : V → Bool) (f : Fits G a b goal)
    (w : List I) (r : Reaches G a b x goal w) :
    ∃ t, Reaches G a b x goal t ∧ (t.map G.dst).Nodup ∧
      (∀ v, v ∈ t.map G.dst ↔ Past G a b v ∧ x v ≠ goal v) ∧
      ∀ u, Reaches G a b x goal u → t.length ≤ u.length := by
  obtain ⟨t,h,n,sub⟩ := trim G a b goal f x x w r (fun _ _ e => e)
  have lower : ∀ u, Reaches G a b x goal u → ∀ v, Past G a b v → x v ≠ goal v →
      v ∈ u.map G.dst := by
    intro u done v p bad
    exact mustWrite G x u v (fun e => bad (e.trans (done v p)))
  refine ⟨t,h,n,fun v => ⟨sub v,fun e => lower t h v e.1 e.2⟩,?_⟩
  intro u done
  have included : t.map G.dst ⊆ u.map G.dst := by
    intro v m
    exact lower u done v (sub v m).1 (sub v m).2
  simpa using n.length_le_of_subset included

-- A concrete pair with a third upstream charge and a disconnected outsider.
def chain : Net (Fin 4) Bool :=
  ⟨fun i => if i then 2 else 1,fun i => if i then 1 else 0, fun _ => false⟩
def dark : Fin 4 → Bool := fun _ => false
def spark : Fin 4 → Bool := fun i => decide (i = 2)

theorem inhabit :
    Stable (write chain) (pair 0 1) dark ∧
    pair 0 1 dark = pair 0 1 spark ∧
    profile chain 0 1 dark [true] ≠ profile chain 0 1 spark [true] ∧
    Reaches chain 0 1 spark (fun _ => true) [true,false] := by
  refine ⟨(closure chain 0 1 (by decide) dark).mpr (fun _ _ => rfl),rfl,by decide,?_⟩
  intro v p
  have relevant : ∀ j, Past chain 0 1 j → j ≠ 3 := by
    intro j h
    cases h with
    | left | right => decide
    | back i _ => cases i <;> decide
  have d := relevant v p
  have casesV : v = 0 ∨ v = 1 ∨ v = 2 := by omega
  rcases casesV with rfl|rfl|rfl <;> decide

theorem sparkPrice :
    ¬ Recovers (pair 0 1) (profile chain 0 1) ∧
    Recovers (localRead chain 0 1) (profile chain 0 1) := by
  refine ⟨?_,attains chain 0 1 (by decide)⟩
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  exact fun h => inhabit.2.2.1 (congrFun (h dark spark inhabit.2.1) [true])

-- The live control tests use only differences. Both orderings settle.
theorem alternativeStable :
    Stable play outcome (play .intervene (initial true)) := by
  exact bothCanConclude (play .intervene (initial true))

theorem excludesCommutation :
    play .settle (play .intervene (initial true)) ≠
    play .intervene (play .settle (initial true)) :=
  conflict outcome _ _ _ (bothCanConclude (initial true) [.intervene]) (by decide)

theorem signModels (s : Bool) :
    (∀ x _y : Bool, ((!x) ^^ s) = !(x ^^ s)) ∧
    (∃ _ : Bool, (false ^^ s) ≠ (true ^^ s)) := by
  cases s <;> decide

theorem membershipRepair (read : (Bool → Prop) → R) :
    Recovers read (fun s u => ObeliskSearch.Success (fun i p : Bool => i = p)
      (ObeliskSearch.Join s u)) ↔ Function.Injective read := by
  have h : ObeliskSearch.Irredundant (fun i p : Bool => i = p) :=
    fun _ j ne => ⟨j,rfl,ne⟩
  rw [supply h]
  constructor
  · intro good x y e
    funext i
    apply propext
    simpa [ObeliskSearch.Hit] using good x y e i
  · intro inj x y e i
    rw [inj e]

-- Four active positions, using relative labels with respect to a reference.
-- A move (s,i,j) is an exchange when s is true and a copy i to j otherwise.
abbrev Site := Fin 4
abbrev Op := Bool × Site × Site
abbrev Board := Site → Bool
def roundOp (e : Op) (x : Board) (v : Site) :=
  if v = e.2.2 then x e.2.1 else
  if e.1 && v == e.2.1 then x e.2.2 else x v
def start (z : Bool) : Board := fun i =>
  if i = 0 then true else if i = 1 then false else if i = 2 then !z else z
def answer (x : Board) := x 0
def closeA : List Op := [(false,0,1),(false,0,2),(false,0,3)]
def sendC : Op := (false,2,0)
def shortPlan (z goal : Bool) : List Op :=
  let src : Site := if goal then 0 else 1
  [(false,src,if goal then 1 else 0),(false,src,if z == goal then 2 else 3)]

theorem unanimous (x : Board) : Stable roundOp answer x ↔ ∀ i, x i = x 0 := by
  constructor
  · intro h i
    have a := h [(false,i,0)]
    exact a
  · intro h w
    induction w with
    | nil => rfl
    | cons e w ih =>
      have same : roundOp e x = x := by
        funext v
        unfold roundOp
        split
        · exact (h _).trans (h _).symm
        split
        · exact (h _).trans (h _).symm
        · rfl
      rw [run,same]
      exact ih

theorem uniformWitness :
    roundOp (true,2,3) (start false) = start true ∧
    (∀ i : Site, i = 0 ∨ i = 1 → start false i = start true i) ∧
    (∀ z, answer (roundOp sendC (start z)) ≠ answer (start z) ↔ z = true) ∧
    (∀ z i, run roundOp (start z) closeA i = true) ∧
    (∀ z i, run roundOp (roundOp sendC (start z)) closeA i = !z) := by
  constructor
  · funext i
    exact (show ∀ j, roundOp (true,2,3) (start false) j = start true j by decide) i
  · decide

theorem uniformPrice (z goal : Bool) :
    (shortPlan z goal).length = 2 ∧
    (∀ i, run roundOp (start z) (shortPlan z goal) i = goal) ∧
    ∀ w, Stable roundOp answer (run roundOp (start z) w) → 2 ≤ w.length := by
  refine ⟨rfl,?_,?_⟩
  · cases z <;> cases goal <;> decide
  · intro w h
    have u := (unanimous _).mp h
    cases w with
    | nil =>
      have e := u 1
      contradiction
    | cons e w =>
      cases w with
      | cons => exact Nat.succ_le_succ (Nat.succ_le_succ (Nat.zero_le _))
      | nil =>
        obtain ⟨sw,j,l⟩ := e
        have k : ∀ b sw : Bool, ∀ j l : Site, ¬ ∀ i, roundOp (sw,j,l) (start b) i =
            roundOp (sw,j,l) (start b) 0 := by decide
        exact False.elim (k z sw j l u)

theorem uniformRepair (tag : Bool → R) :
    Recovers (fun z => ((start z 0,start z 1),tag z))
      (fun z => answer (run roundOp (roundOp sendC (start z)) closeA)) ↔
      tag false ≠ tag true := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h e
    have a := h false true (Prod.ext rfl e)
    contradiction
  · intro h x y e
    have a : tag x = tag y := congrArg Prod.snd e
    cases x <;> cases y
    · rfl
    · exact False.elim (h a)
    · exact False.elim (h a.symm)
    · rfl

end Closure

-- Reports
#print axioms Closure.concat
#print axioms Closure.inheritance
#print axioms Closure.lossOfReturn
#print axioms Closure.priorPossibility
#print axioms Closure.conflict
#print axioms Closure.silent
#print axioms Closure.persists
#print axioms Closure.bothCanConclude
#print axioms Closure.neitherClosed
#print axioms Closure.abilityRepair
#print axioms Closure.abilityPrice
#print axioms Closure.signedRule
#print axioms Closure.cancel
#print axioms Closure.oneSide
#print axioms Closure.endpoints
#print axioms Closure.frozen
#print axioms Closure.unchanged
#print axioms Closure.closure
#print axioms Closure.cancelBoth
#print axioms Closure.difference
#print axioms Closure.plainPast
#print axioms Closure.square
#print axioms Closure.diagonal
#print axioms Closure.exactProfile
#print axioms Closure.minimum
#print axioms Closure.attains
#print axioms Closure.supply
#print axioms Closure.mustWrite
#print axioms Closure.trim
#print axioms Closure.editPrice
#print axioms Closure.inhabit
#print axioms Closure.sparkPrice
#print axioms Closure.alternativeStable
#print axioms Closure.excludesCommutation
#print axioms Closure.signModels
#print axioms Closure.membershipRepair
#print axioms Closure.unanimous
#print axioms Closure.uniformWitness
#print axioms Closure.uniformPrice
#print axioms Closure.uniformRepair
