import Veil
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms CommonOnly.binarySeparation
#print axioms CommonOnly.normal
#print axioms Twin.onePort

-- Origins
namespace Vacancy
open BoundaryFoundation Relational FirstVisit Receiver
open CommonOnly (idx I aa bb abab)
open EncounterOrigin (Reads)
set_option autoImplicit false
set_option maxHeartbeats 2800000
set_option maxRecDepth 16000

abbrev rep := CommonOnly.rep
abbrev action := CommonOnly.step
def Same (u v : W) : Prop := ∀ f : W → Bool, Doubles f → f u=f v
theorem exactSame (u v : W) : Same u v ↔ idx u=idx v :=
  CommonOnly.binarySeparation u v

-- Possibility in the equational theory, without choosing a realization.
def Can (c : Bool) (w : W) : Prop := ∃ t : W, Same w (c::t)
def FreeWord (w : W) : Prop := ∀ v, Same w v → w=v
def bit (c : Bool) (i : I) :=
  decide (8 ≤ i.val) || (rep i).head? == some c
def origin (c : Bool) (w : W) := bit c (idx w)

theorem spelling (w : W) (h : (idx w).val < 8) : w=rep (idx w) := by
  have q : ∀ i : I, ∀ a : Bool, (action i a).val < 8 →
      i.val < 8 ∧ rep (action i a)=rep i++[a] := by decide +kernel
  induction w using List.reverseRecOn with
  | nil => rfl
  | append_singleton w c ih =>
    rw [CommonOnly.splits] at h ⊢
    have k := q (idx w) c h
    exact (congrArg (fun v : W => v++[c]) (ih k.1)).trans k.2.symm

def rest (i : I) (c : Bool) : W :=
  if i.val < 8 then (rep i).drop 1 else c :: (rep i).drop 2

theorem possible (c : Bool) (w : W) : Can c w ↔ origin c w=true := by
  constructor
  · rintro ⟨t,e⟩
    rw [origin,(exactSame _ _).mp e]
    by_cases h : (idx (c::t)).val < 8
    · have a := spelling (c::t) h
      unfold bit
      rw [← a]
      simp
    · simp [bit,Nat.le_of_not_lt h]
  · intro e
    have lift : ∀ i : I, ∀ b : Bool, bit b i=true → i=idx (b::rest i b) := by decide +kernel
    exact ⟨rest (idx w) c,(exactSame _ _).mpr (lift _ _ e)⟩

theorem uniqueSpelling (w : W) : FreeWord w ↔ (idx w).val < 8 := by
  constructor
  · intro u
    by_contra h
    have both (b : Bool) : Can b w := (possible _ _).mpr (by simp [origin,bit,Nat.le_of_not_lt h])
    obtain ⟨t,k⟩ := both false
    obtain ⟨v,j⟩ := both true
    have bad := (u _ k).symm.trans (u _ j)
    cases bad
  · intro h v e
    have a := (exactSame _ _).mp e
    exact (spelling w h).trans ((congrArg rep a).trans (spelling v (a ▸ h)).symm)

theorem originD (b : Bool) : Doubles (origin b) := by
  intro u
  exact ⟨funext (fun t => congrArg (bit b) (congrFun (CommonOnly.valid u).1 t)),
    funext (fun t => congrArg (bit b) (congrFun (CommonOnly.valid u).2 t))⟩

theorem canonical (w : W) : origin false w=expected w := by
  have k : ∀ i : I, bit false i=(Receiver.unit i).2 := by decide +kernel
  rw [origin,k,expected,Receiver.trace]

theorem exactVacancy (w : W) : ¬Can false w ↔ w=[] ∨ w=B ∨ w=BA ∨ w=BAB ∨ w=baba := by
  rw [possible,origin]
  constructor
  · intro h
    have k : ∀ i : I, bit false i≠true → i.val < 8 ∧
        (rep i=[] ∨ rep i=B ∨ rep i=BA ∨ rep i=BAB ∨ rep i=baba) := by decide +kernel
    have j := k _ h
    exact (spelling w j.1).symm ▸ j.2
  · rintro (rfl|rfl|rfl|rfl|rfl) <;> decide +kernel

-- The first actual coalescence with an A-history.
theorem overlap :
    Same BABAB (A++AB) ∧ FreeWord baba ∧ ¬Can false baba ∧
    Can false abab ∧ Can true abab ∧ Can true baba ∧
    C baba=C abab := by
  rw [exactSame,uniqueSpelling,possible,possible,possible,possible]
  decide +kernel

def Holds (m : M) := ∀ u t : W, m u=true → m (u++t)=true
def Seeded (m : M) := Doubles m ∧ Holds m ∧ m A=true
def Admissible (m : M) := Seeded m ∧ m []=false ∧ m B=false

theorem propagate (b : Bool) : Holds (origin b) := by
  have k : ∀ i : I, ∀ c a : Bool, bit c i=true → bit c (action i a)=true := by decide +kernel
  intro u t
  induction t using List.reverseRecOn with
  | nil => simp
  | append_singleton t a ih =>
    intro s
    rw [← List.append_assoc,origin,CommonOnly.splits]
    exact k _ _ _ (ih s)

theorem attained : Admissible (origin false) :=
  ⟨⟨originD _,propagate _,rfl⟩,rfl,rfl⟩
theorem compulsory {m : M} (h : Seeded m) {w : W} (a : Can false w) : m w=true := by
  obtain ⟨t,e⟩ := a
  exact (e m h.1).trans (h.2.1 A t h.2.2)

theorem intersection (w : W) :
    (∀ m : M, Seeded m → m w=true) ↔ Can false w :=
  ⟨fun h => (possible _ _).mpr (h _ attained.1),fun h _ k => compulsory k h⟩

-- The same result with only the native pair of comparators as witnesses.
theorem native (w : W) :
    (∀ alt : Bool, Charge.traceMark alt w=true) ↔ Can false w := by
  have t : Seeded Charge.mark := ⟨Charge.law,fun u v h => Charge.remains u h v,rfl⟩
  constructor
  · intro h
    rw [possible,canonical]
    exact h false
  · intro h b
    cases b
    · exact (canonical w).symm.trans ((possible _ _).mp h)
    · exact compulsory t h

end Vacancy
#print axioms Vacancy.exactSame
#print axioms Vacancy.spelling
#print axioms Vacancy.possible
#print axioms Vacancy.uniqueSpelling
#print axioms Vacancy.originD
#print axioms Vacancy.canonical
#print axioms Vacancy.exactVacancy
#print axioms Vacancy.overlap
#print axioms Vacancy.propagate
#print axioms Vacancy.attained
#print axioms Vacancy.compulsory
#print axioms Vacancy.intersection
#print axioms Vacancy.native

-- Chain
namespace Vacancy
open BoundaryFoundation Relational FirstVisit Receiver
open CommonOnly (idx I aa bb abab)
open EncounterOrigin (Reads)
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 16000

-- k = 0,1,2,3 corresponds to the last vacant length 1,2,3,4.
abbrev K := Fin 4
def lamp (k : K) (i : I) :=
  bit false i || decide (k.val+1 < (rep i).length)
def latch (k : K) (w : W) := lamp k (idx w)
def prefix3 (m : M) := (m BA,m BAB,m baba)
def chooseIndex (m : M) : K :=
  if m BA then 0 else if m BAB then 1 else if m baba then 2 else 3

theorem laws (k : K) : Admissible (latch k) := by
  have a : ∀ v : K, ∀ i : I, ∀ c : Bool,
      lamp v i=true → lamp v (action i c)=true := by decide +kernel
  have p : Holds (latch k) := by
    intro u t
    induction t using List.reverseRecOn with
    | nil => simp
    | append_singleton t c ih =>
      intro q
      rw [← List.append_assoc,latch,CommonOnly.splits]
      exact a _ _ _ (ih q)
  have d : Doubles (latch k) := fun u =>
    ⟨funext (fun t => congrArg (lamp k) (congrFun (CommonOnly.valid u).1 t)),
     funext (fun t => congrArg (lamp k) (congrFun (CommonOnly.valid u).2 t))⟩
  have b : ∀ v : K, latch v A=true ∧ latch v []=false ∧ latch v B=false := by decide +kernel
  exact ⟨⟨d,p,(b k).1⟩,(b k).2⟩

theorem equalByThree {m n : M} (h : Admissible m) (j : Admissible n)
    (e : prefix3 m=prefix3 n) : m=n := by
  obtain ⟨a,b,c⟩ := (show m BA=n BA ∧ m BAB=n BAB ∧ m baba=n baba from
    by simpa only [prefix3,Prod.mk.injEq] using e)
  funext w
  by_cases r : Can false w
  · exact (compulsory h.1 r).trans (compulsory j.1 r).symm
  rcases (exactVacancy _).mp r with rfl|rfl|rfl|rfl|rfl
  · exact h.2.1.trans j.2.1.symm
  · exact h.2.2.trans j.2.2.symm
  · exact a
  · exact b
  · exact c

theorem classify {m : M} (h : Admissible m) : m=latch (chooseIndex m) := by
  have r : m BA=true → m BAB=true := h.1.2.1 BA B
  have s : m BAB=true → m baba=true := h.1.2.1 BAB A
  apply equalByThree h (laws _)
  have t : ∀ x y z : Bool, (x=true → y=true) → (y=true → z=true) →
      (x,y,z)=prefix3 (latch (if x then 0 else if y then 1 else if z then 2 else 3)) :=
    by decide +kernel
  exact t _ _ _ r s

theorem exactlyFour (m : M) :
    Admissible m ↔ ∃ k : K, m=latch k ∧ ∀ j : K, m=latch j → j=k := by
  have distinct : ∀ j k : K, prefix3 (latch j)=prefix3 (latch k) → j=k := by decide +kernel
  constructor
  · intro h
    exact ⟨_,classify h,fun j e => distinct _ _ (congrArg prefix3 (e.symm.trans (classify h)))⟩
  · rintro ⟨k,rfl,_⟩
    exact laws k

theorem late : latch 3=expected := by
  funext w
  rw [← canonical]
  exact (by decide +kernel : ∀ i : I, lamp 3 i=bit false i) (idx w)
theorem early : latch 0=Charge.mark :=
  equalByThree (laws _) ⟨⟨Charge.law,fun u t h => Charge.remains u h t,rfl⟩,rfl,rfl⟩
    (by decide +kernel)

-- Principal generation in the right divisibility preorder.
def After (v w : W) := ∃ t : W, Same w (v++t)
def OneSource (m : M) := ∃ v : W, m v=true ∧ ∀ w : W, m w=true → After v w
def TwoSources (m : M) (v : W) := m A=true ∧ m v=true ∧
    ∀ w : W, m w=true ↔ After A w ∨ After v w

theorem bySource {m : M} (h : Admissible m) :
    OneSource m ↔ m=expected := by
  constructor
  · rintro ⟨v,e,gen⟩
    obtain ⟨t,r⟩ := gen A h.1.2.2
    have q := ((uniqueSpelling A).mpr (by decide +kernel)) _ r
    have av : v=A := by
      cases v with
      | nil => exact (Bool.noConfusion (e.symm.trans h.2.1))
      | cons a u =>
        change [false]=a::(u++t) at q
        rw [← (List.cons.inj q).1]
        cases u with
        | nil => rfl
        | cons b u => cases (List.cons.inj q).2
    subst v
    funext w
    apply Bool.eq_iff_iff.mpr
    rw [← canonical,← possible]
    exact ⟨gen w,compulsory h.1⟩
  · intro e
    refine ⟨A,h.1.2.2,fun w b => ?_⟩
    change Can false w
    rw [possible,canonical,← e]
    exact b

def extra (k : K) : W := baba.take (k.val+2)
theorem two (k : K) (u : k≠3) :
    TwoSources (latch k) (extra k) ∧ ¬OneSource (latch k) := by
  have h := laws k
  have z : ∀ j : K, j≠3 → latch j (extra j)=true ∧
      latch j baba=true ∧ ∀ i : I, i.val < 8 → lamp j i=true →
        bit false i=false → rep i=extra j ++ (rep i).drop (j.val+2) := by decide +kernel
  obtain ⟨a,b,c⟩ := z k u
  constructor
  · refine ⟨h.1.2.2,a,fun w => ⟨fun g => ?_,?_⟩⟩
    · by_cases f : Can false w
      · exact Or.inl f
      have n : (idx w).val<8 := by
        by_contra d
        exact f ((possible _ _).mpr (by simp [origin,bit,Nat.le_of_not_lt d]))
      have o : bit false (idx w)=false := Bool.eq_false_iff.mpr (fun e => f ((possible _ _).mpr e))
      have j := (spelling w n).trans (c (idx w) n g o)
      exact Or.inr ⟨(rep (idx w)).drop (k.val+2),(exactSame _ _).mpr (congrArg idx j)⟩
    · rintro (e|⟨t,r⟩)
      · exact compulsory h.1 e
      · exact (r _ h.1.1).trans (h.1.2.1 _ _ a)
  · intro j
    rw [(bySource h).mp j] at b
    exact (by decide +kernel : expected baba≠true) b

def Justified (m : M) : Prop := ∀ w : W, ∀ c : Bool, w≠[] →
    m w=false → m (w++[c])=true → ¬ FreeWord (w++[c])
theorem noFresh {m : M} (h : Admissible m) :
    Justified m ↔ m=expected := by
  constructor
  · intro j
    have stay (w : W) (c : Bool) (ne : w≠[]) (a : m w=false)
        (r : (idx (w++[c])).val<8) : m (w++[c])=false :=
      Bool.eq_false_iff.mpr fun k => j _ _ ne a k ((uniqueSpelling _).mpr r)
    have b : m BA=false := stay B false (by decide) h.2.2 (by decide +kernel)
    have d : m BAB=false := stay BA true (by decide) b (by decide +kernel)
    have e : m baba=false := stay BAB false (by decide) d (by decide +kernel)
    rw [classify h,chooseIndex,b,d,e]
    exact late
  · rintro rfl w c ne u v g
    obtain ⟨t,r⟩ := (possible _ _).mpr ((canonical _).trans v)
    have q := g _ r
    cases w with
    | nil => exact (ne rfl).elim
    | cons b w =>
      have d : b=false := (List.cons.inj q).1
      subst b
      exact Bool.noConfusion (u.symm.trans (h.1.2.1 A w h.1.2.2))

theorem criterion (m : M) (p : Policy) :
    (Admissible m ∧ OneSource m ∧ Fair p ∧ Feedback m p ∧ Starts m p) ↔
    (m=expected ∧ p=equality) := by
  constructor
  · rintro ⟨h,k,f,g,t⟩
    have e := (bySource h).mp k
    subst m
    exact ⟨rfl,selector ⟨witness.1,f,g,t⟩⟩
  · rintro ⟨rfl,rfl⟩
    have h : Admissible expected := late ▸ laws 3
    exact ⟨h,(bySource h).mpr rfl,witness.2⟩

theorem forced {m : M} {p : Policy} (h : Admissible m) (k : OneSource m)
    (f : Fair p) (g : Feedback m p) (t : Starts m p) :
    SeenSign m ∧ Break m ∧ p=equality ∧ go m p 6=[true,false,true,false,true,true] ∧
    sent m p 2≠sent m p 3 ∧ sent m p 3≠sent m p 4 ∧ sent m p 4=sent m p 5 := by
  obtain ⟨rfl,rfl⟩ := (criterion _ _).mp ⟨h,k,f,g,t⟩
  exact unavoidable witness
end Vacancy
#print axioms Vacancy.laws
#print axioms Vacancy.equalByThree
#print axioms Vacancy.classify
#print axioms Vacancy.exactlyFour
#print axioms Vacancy.late
#print axioms Vacancy.early
#print axioms Vacancy.bySource
#print axioms Vacancy.two
#print axioms Vacancy.noFresh
#print axioms Vacancy.criterion
#print axioms Vacancy.forced

-- Information
namespace Vacancy
open BoundaryFoundation Relational FirstVisit Receiver
open CommonOnly (idx I aa bb abab)
open EncounterOrigin (Reads)
open ObeliskV6.Bridges.QuaternionClass (Q)
set_option autoImplicit false
set_option maxHeartbeats 4400000
set_option maxRecDepth 16000

def both (w : W) := (C w,origin false w,origin true w)
def summary (i : I) := (C (rep i),bit false i,bit true i)

theorem productRep (w : W) : C w=C (rep (idx w)) :=
  BoundaryFoundation.now (CommonOnly.normal (triangle.mp instance8).1 w)
theorem foldBoth (w : W) : both w=summary (idx w) :=
  Prod.ext (productRep w) rfl

def number (i : I) : Fin 16 :=
  if i.val=16 then 13 else if i.val=13 then 8 else ⟨i.val%16,Nat.mod_lt _ (by decide)⟩
def lift16 (i : Fin 16) : W := rep (if i.val=13 then 16 else ⟨i.val,by omega⟩)
def code16 (w : W) := number (idx w)

theorem couple (u v : W) :
    Future both u=Future both v ↔ code16 u=code16 v := by
  have k : ∀ i j : I, summary i=summary j ↔ number i=number j := by decide +kernel
  have t : ∀ i j : I, number i=number j →
      ∀ b : Bool, number (action i b)=number (action j b) := by decide +kernel
  constructor
  · intro e
    have p := BoundaryFoundation.now e
    rw [foldBoth,foldBoth] at p
    exact (k _ _).mp p
  · intro e
    have d (w : W) : code16 (u++w)=code16 (v++w) := by
      induction w using List.reverseRecOn with
      | nil => simpa only [List.append_nil] using e
      | append_singleton w b ih =>
        rw [← List.append_assoc,← List.append_assoc,code16,code16,CommonOnly.splits (u++w) [b],CommonOnly.splits (v++w) [b]]
        exact t _ _ ih b
    funext w
    change both (u++w)=both (v++w)
    rw [foldBoth,foldBoth]
    exact (k _ _).mpr (d w)

theorem sixteen :
    Reads code16 (Future both) ∧
    ∀ {Y : Type} (g : W → Y), Reads g (Future both) → Function.Injective (g ∘ lift16) := by
  have a : ∀ i : Fin 16, code16 (lift16 i)=i := by decide +kernel
  constructor
  · rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
    exact fun u v => (couple _ _).mpr
  · intro Y g h
    rw [Reads,Obelisk.recovery_iff_constant_on_fibres] at h
    intro i j e
    exact (a i).symm.trans (((couple _ _).mp (h _ _ e)).trans (a j))

def tri (w : W) : Fin 3 :=
  if origin false w = false then 0 else if origin true w = false then 1 else 2
def sample (i : Fin 3) : W := if i=0 then A else if i=1 then BAB else [false,false,false,false,false]

theorem three :
    Reads (fun w => (C w,tri w)) (Future both) ∧
    ∀ {Y : Type} (g : W → Y), Reads (fun w => (C w,g w)) (Future both) →
      Function.Injective (g ∘ sample) := by
  have k : ∀ i j : I, C (rep i)=C (rep j) →
      (if bit false i=false then (0 : Fin 3) else if bit true i=false then 1 else 2)=
      (if bit false j=false then (0 : Fin 3) else if bit true j=false then 1 else 2) →
      number i=number j := by decide +kernel
  constructor
  · rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
    intro u v e
    have m := Prod.mk.inj e
    exact (couple u v).mpr (k _ _ ((productRep u).symm.trans (m.1.trans (productRep v))) m.2)
  · intro Y g h
    rw [Reads,Obelisk.recovery_iff_constant_on_fibres] at h
    intro i j e
    obtain ⟨a,d⟩ := (by decide +kernel :
      ∀ i j : Fin 3, C (sample i)=C (sample j) ∧
        (both (sample i)=both (sample j) → i=j)) i j
    exact d (BoundaryFoundation.now (h _ _ (Prod.ext a e)))

theorem singleRate (c : Bool) :
    Reads (fun w => (C w,origin c w)) (Future (origin c)) ∧
    ¬ Reads C (Future (origin c)) := by
  let r := fun i : I => (C (rep i),bit c i)
  have k : ∀ i j : I, r i=r j → ∀ b : Bool, r (action i b)=r (action j b) := by
    cases c <;> unfold r <;> decide +kernel
  constructor
  · rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
    intro u v e
    have h := Prod.mk.inj e
    have a : r (idx u)=r (idx v) :=
      Prod.ext ((productRep u).symm.trans (h.1.trans (productRep v))) h.2
    funext w
    suffices d : r (idx (u++w))=r (idx (v++w)) from congrArg Prod.snd d
    induction w using List.reverseRecOn with
    | nil => simpa using a
    | append_singleton w b ih =>
      rw [← List.append_assoc,← List.append_assoc,CommonOnly.splits (u++w) [b],CommonOnly.splits (v++w) [b]]
      exact k _ _ ih b
  · rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
    intro h
    have p := BoundaryFoundation.now (h A BAB (by decide +kernel))
    exact (by decide +kernel : ∀ b : Bool, origin b A ≠ origin b BAB) c p

-- All 4 admissible thresholds are recoverable from the same thirteen signed states.
theorem refine (k : K) :
    Reads (State expected) (Future (State (latch k))) := by
  let v := fun (j : K) (i : I) => (C (rep i),lamp j i)
  have a : ∀ j : K, ∀ i l : I, Receiver.unit i=Receiver.unit l → v j i=v j l := by
    unfold v
    decide +kernel
  have repl (w : W) : State (latch k) w=v k (idx w) := Prod.ext (productRep w) rfl
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  intro x y h
  rw [point,point] at h
  funext t
  have d := congrFun ((Receiver.predicts _ _ _).mpr h) t
  change atWord first (x++t)=atWord first (y++t) at d
  rw [Receiver.trace,Receiver.trace] at d
  change State (latch k) (x++t)=State (latch k) (y++t)
  rw [repl,repl]
  exact a k _ _ d

theorem price (k : K) (ne : k≠3) :
    State (latch k) baba=State (latch k) aa ∧
    ¬Reads (State (latch k)) (Future (origin false)) ∧
    Reads (fun w => (State (latch k) w,origin false w)) (Future (origin false)) ∧
    ∀ {Y : Type} (g : W → Y), Reads (fun w => (State (latch k) w,g w)) (Future (origin false)) →
      g baba≠g aa := by
  have e : State (latch k) baba=State (latch k) aa :=
    (by decide +kernel : ∀ j : K, j≠3 → State (latch j) baba=State (latch j) aa) k ne
  have d : origin false baba≠origin false aa := by decide +kernel
  refine ⟨e,?_,?_,?_⟩
  · rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
    exact fun g => d (BoundaryFoundation.now (g _ _ e))
  · have a := (singleRate false).1
    rw [Reads,Obelisk.recovery_iff_constant_on_fibres] at a ⊢
    intro u v j
    obtain ⟨p,q⟩ := Prod.mk.inj j
    exact a u v (Prod.ext (Prod.mk.inj p).1 q)
  · intro Y g h
    rw [Reads,Obelisk.recovery_iff_constant_on_fibres] at h
    exact fun t => d (BoundaryFoundation.now (h _ _ (Prod.ext e t)))

theorem necessity (m : M) (h : Admissible m) :
    Reads (State m) (Future (origin false)) ↔ OneSource m := by
  rw [bySource h]
  constructor
  · intro g
    by_cases b : chooseIndex m=3
    · exact (classify h).trans ((congrArg latch b).trans late)
    · exact ((price _ b).2.1 (by rw [← classify h];exact g)).elim
  · intro e
    rw [e,← show origin false=expected from funext canonical]
    exact (singleRate false).1
end Vacancy
#print axioms Vacancy.productRep
#print axioms Vacancy.foldBoth
#print axioms Vacancy.couple
#print axioms Vacancy.sixteen
#print axioms Vacancy.three
#print axioms Vacancy.singleRate
#print axioms Vacancy.refine
#print axioms Vacancy.price
#print axioms Vacancy.necessity

-- Contact
namespace Vacancy
open BoundaryFoundation Relational FirstVisit Receiver
open CommonOnly (idx I aa bb abab)
open EncounterOrigin (Reads)
open ObeliskV6.Bridges.QuaternionClass (Q)
open Obelisk.Readings.MixedWrites.Persistent (V F)
set_option autoImplicit false
set_option maxHeartbeats 4500000
set_option maxRecDepth 16000

def last (k : K) : W := baba.take (k.val+1)
def Blocked (m : M) (u : W) := m u=false ∧ m (u++A)=true ∧ m (u++B)=true
def Live (m : M) := ∀ u : W, openAt m u → m (u++A) ≠ m (u++B)
def pulse (m : M) (u : W) := m (u++A) ≠ m (u++B)

theorem terminal (k : K) (w : W) :
    Blocked (latch k) w ↔ w=last k := by
  constructor
  · intro h
    have t : ¬Can false w := fun i => Bool.noConfusion (h.1.symm.trans (compulsory (laws k).1 i))
    have a : ∀ j : K, ∀ i : I, lamp j i=false → (lamp j (action i false)=true) →
        (lamp j (action i true)=true) → rep i=last j := by decide +kernel
    have b : (idx w).val<8 := by
      by_contra d
      exact t ((possible _ _).mpr (by simp [origin,bit,Nat.le_of_not_lt d]))
    have d := h.2
    rw [latch,latch,CommonOnly.splits w A,CommonOnly.splits w B] at d
    exact (spelling w b).trans (a k _ h.1 d.1 d.2)
  · rintro rfl
    exact (by unfold Blocked; decide +kernel : ∀ j, Blocked (latch j) (last j)) k

theorem alternatives (k : K) (w : W) (h : latch k w=false) :
    pulse (latch k) w ↔ w≠last k := by
  have t : ∀ j : K, ∀ i : I, lamp j i=false →
      lamp j (action i false)=lamp j (action i true) →
        lamp j (action i false)=true ∧ lamp j (action i true)=true := by decide +kernel
  rw [Ne,← terminal]
  constructor
  · exact fun d b => d (b.2.1.trans b.2.2.symm)
  · intro u eq
    apply u
    refine ⟨h,?_⟩
    simp only [latch,CommonOnly.splits] at eq ⊢
    exact t k (idx w) h eq

theorem persistence {m : M} (h : Admissible m) : Live m ↔ OneSource m := by
  rw [bySource h]
  constructor
  · intro d
    have r := classify h
    rw [r] at d ⊢
    by_cases z : chooseIndex m=3
    · rw [z,late]
    have k := (terminal (chooseIndex m) _).mpr rfl
    have fresh : ∀ j : K, j≠3 → NewAt (last j) := by unfold NewAt; decide +kernel
    exact (d _ ⟨k.1,fresh _ z⟩ (k.2.1.trans k.2.2.symm)).elim
  · rintro rfl
    rw [← late]
    intro w p
    exact (alternatives _ _ p.1).mpr (fun e =>
      (by unfold NewAt; decide +kernel : ¬NewAt (last 3)) (e ▸ p.2))

theorem encounter (k : K) :
    path (latch k) (k.val+1)=last k ∧
    latch k (path (latch k) (k.val+2))=true ∧
    (Turn4 (latch k) 0 ↔ k=1) ∧ (Turn4 (latch k) 1 ↔ k=2) ∧
    (Turn4 (latch k) 2 ↔ k=3) := by
  exact (by unfold Turn4; decide +kernel :
    ∀ j : K, path (latch j) (j.val+1)=last j ∧
    latch j (path (latch j) (j.val+2))=true ∧
    (Turn4 (latch j) 0 ↔ j=1) ∧ (Turn4 (latch j) 1 ↔ j=2) ∧
    (Turn4 (latch j) 2 ↔ j=3)) k

theorem hits (k : K) (n : Nat) : Turn4 (latch k) n ↔ n+1=k.val := by
  have c := encounter k
  match n with
  | 0 => rw [c.2.2.1]; exact (by decide : ∀ j : K, j=1 ↔ 0+1=j.val) k
  | 1 => rw [c.2.2.2.1]; exact (by decide : ∀ j : K, j=2 ↔ 1+1=j.val) k
  | 2 => rw [c.2.2.2.2]; exact (by decide : ∀ j : K, j=3 ↔ 2+1=j.val) k
  | n+3 =>
    have q : k.val<4 := k.isLt
    have pers (z : Nat) : latch k (path (latch k) (k.val+2+z))=true := by
      induction z with
      | zero => exact c.2.1
      | succ z ih =>
        rw [← Nat.add_assoc,path]
        exact (laws k).1.2.1 _ _ ih
    have m : latch k (path (latch k) (n+3+2))=true := by
      rw [show n+3+2=k.val+2+(n+3-k.val) by omega]
      exact pers _
    constructor
    · intro t
      have eq := t.2.2
      let u := path (latch k) (n+3+2)
      have w : path (latch k) (n+3+3)=u++[contact (latch k) (n+3+2)] := rfl
      unfold contact at eq
      rw [← guided,← guided,w] at eq
      exact absurd eq (by
        unfold emits
        rw [Charge.pairEq,m,show latch k (u++[contact (latch k) (n+3+2)])=true from
          (laws k).1.2.1 _ _ m]
        exact (by decide : ∀ v, equality true v≠equality true (!v)) _)
    · omega

-- Interpret effectiveness directly in the three active native charges.
def compare (x y r : V) (b : Bool) :=
  Pulse.mask (if b then F x y else x) r != 0
theorem trichotomy : ∀ x y r : V, x≠0 → y≠0 → x≠y → r≠0 →
    ((compare x y r false ≠ compare x y r true) ↔ r≠y) ∧
    (compare x y r true=false → compare x y r false=true) ∧
    (compare x y r false=true ∧ compare x y r true=true ↔ r=y) := by
  decide +kernel

def wired (m : M) (x y : V) (r : W → V) :=
  ∀ u : W, m u=false → r u≠0 ∧ ∀ b, m (u++[b])=compare x y (r u) b

theorem physicalCriterion (m : M) (x y : V) (r : W → V) (hx : x≠0) (hy : y≠0) (d : x≠y)
    (law : Doubles m) (p : Holds m) (o : m []=false) (s : m B=false)
    (wire : wired m x y r) :
    Admissible m ∧ ((∀ w, openAt m w → r w≠y) ↔ m=expected) ∧
    (∃ w, m w=false ∧ r w=y ∧ ∀ v, m v=false → r v=y → v=w) := by
  have a := wire [] o
  have q : m A=true := (a.2 false).trans
    ((trichotomy _ _ _ hx hy d a.1).2.1 ((a.2 true).symm.trans s))
  have h : Admissible m := ⟨⟨law,p,q⟩,o,s⟩
  have test (u : W) (g : m u=false) : pulse m u ↔ r u≠y := by
    obtain ⟨nz,l⟩ := wire u g
    unfold pulse
    rw [l false,l true]
    exact (trichotomy x y _ hx hy d nz).1
  have hit (u : W) : Blocked m u ↔ m u=false ∧ r u=y := by
    unfold Blocked
    constructor
    · rintro ⟨g,j,k⟩
      obtain ⟨nz,l⟩ := wire u g
      exact ⟨g,(trichotomy _ _ _ hx hy d nz).2.2.mp
        ⟨(l false).symm.trans j,(l true).symm.trans k⟩⟩
    · rintro ⟨g,k⟩
      obtain ⟨nz,l⟩ := wire u g
      have b := (trichotomy _ _ _ hx hy d nz).2.2.mpr k
      exact ⟨g,(l false).trans b.1,(l true).trans b.2⟩
  refine ⟨h,?_,?_⟩
  · rw [← bySource h,← persistence h]
    exact ⟨fun f w u => (test w u.1).mpr (f w u),fun f w u => (test w u.1).mp (f w u)⟩
  · have v (w : W) : (m w=false ∧ r w=y) ↔ w=last (chooseIndex m) := by
      rw [← hit]
      exact (show Blocked m w ↔ w=last (chooseIndex m) from
        (congrArg (fun g => Blocked g w) (classify h)).to_iff.trans (terminal _ _))
    have g := (v _).mpr rfl
    exact ⟨_,g.1,g.2,fun z j k => (v z).mp ⟨j,k⟩⟩
end Vacancy
#print axioms Vacancy.terminal
#print axioms Vacancy.alternatives
#print axioms Vacancy.persistence
#print axioms Vacancy.encounter
#print axioms Vacancy.hits
#print axioms Vacancy.trichotomy
#print axioms Vacancy.physicalCriterion

-- Wiring
namespace Vacancy
open BoundaryFoundation Relational FirstVisit
open CommonOnly (I idx)
open ObeliskV6.Bridges.QuaternionClass (Q)
open Obelisk.Readings.MixedWrites.Persistent (V F xor)
open EncounterOrigin (Reads)
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 20000

-- Visible value of the final right register for the four exhibited programs.
def program (k : K) (x y v f : V) : V :=
  let a := F x y
  let l := F v y
  match k.val with
  | 0 => xor a (F (xor l (F v a)) y)
  | 1 => xor a (F l y)
  | 2 => xor (xor a l) (F f y)
  | _ => Charge.ref x y v f

def pin (k : K) (x y : V) (q : Q) : V :=
  let z := Native.picture x y (q,false)
  program k x y z.v.1 (Pulse.color x (Pulse.sense x y z.v.2))

theorem rows : ∀ x y : V, x≠0 → y≠0 → x≠y → ∀ k : K, ∀ i : I,
    lamp k i=false →
    pin k x y (C (rep i))≠0 ∧
    ∀ c, lamp k (action i c)=compare x y (pin k x y (C (rep i))) c := by
  decide +kernel

theorem realizes (x y : V) (hx : x≠0) (hy : y≠0) (d : x≠y) (k : K) :
    wired (latch k) x y (fun w => pin k x y (C w)) := by
  intro w h
  obtain ⟨a,b⟩ := rows x y hx hy d k (idx w) h
  dsimp only
  rw [productRep w]
  refine ⟨a,fun c => ?_⟩
  rw [latch,CommonOnly.splits w [c]]
  exact b c

theorem lastReference (x y : V) (hx : x≠0) (hy : y≠0) (d : x≠y) (k : K) (w : W) :
    (latch k w=false ∧ pin k x y (C w)=y) ↔ w=last k := by
  rw [← terminal]
  have e := realizes x y hx hy d k
  constructor
  · rintro ⟨h,q⟩
    obtain ⟨nz,f⟩ := e w h
    have a := (trichotomy _ _ _ hx hy d nz).2.2.mpr q
    exact ⟨h,(f false).trans a.1,(f true).trans a.2⟩
  · rintro ⟨h,b,c⟩
    obtain ⟨nz,f⟩ := e w h
    exact ⟨h,(trichotomy _ _ _ hx hy d nz).2.2.mp
      ⟨(f false).symm.trans b,(f true).symm.trans c⟩⟩

-- A conditional test involving no comparison at the return and no assumed polarity.
theorem consequence (m : M) (x y : V) (r : W → V) (hx : x≠0) (hy : y≠0) (d : x≠y)
    (h : Doubles m) (p : Holds m) (o : m []=false) (s : m B=false) (t : wired m x y r) :
    (∀ w, openAt m w → r w≠y) ↔
      Reads (State m) (Future (origin false)) := by
  obtain ⟨a,b,_⟩ := physicalCriterion m x y r hx hy d h p o s t
  rw [b,necessity m a,bySource a]

theorem inside (s : Native.Seed) (w : W) :
    (∀ alt : Bool, (Twin.walk s alt w).1.e.1≠0) ↔ Can false w := by
  have r (b : Bool) : (Twin.walk s b w).1.e.1≠0 ↔ Charge.traceMark b w=true := by
    rw [Twin.allWords,← Charge.matching]
    have k : ∀ x y : V, x≠0 → y≠0 → x≠y → ∀ q : Q, ∀ z : Bool,
        (Native.picture x y (q,z)).e.1≠0 ↔ z=true := by decide +kernel
    exact k _ _ s.lit.1 s.lit.2.1 s.lit.2.2 (C w) (Charge.traceMark b w)
  rw [← native]
  exact ⟨fun h b => (r b).mp (h b),fun h b => (r b).mpr (h b)⟩

theorem allEquivalent (m : M) (h : Admissible m) :
    (OneSource m ↔ m=expected) ∧
    (Justified m ↔ m=expected) ∧
    (Live m ↔ m=expected) ∧
    (Reads (State m) (Future (origin false)) ↔ m=expected) ∧
    (m baba=false ↔ m=expected) ∧
    (Turn4 m 2 ↔ m=expected) := by
  refine ⟨bySource h,noFresh h,(persistence h).trans (bySource h),
    (necessity m h).trans (bySource h),?_,?_⟩
  · constructor
    · intro b
      have d : chooseIndex m=3 :=
        (by decide +kernel : ∀ k : K, latch k baba=false → k=3) _ (by rw [← classify h];exact b)
      exact (classify h).trans ((congrArg latch d).trans late)
    · rintro rfl
      rfl
  · constructor
    · intro t
      have f := (hits (chooseIndex m) 2).mp (by rw [← classify h];exact t)
      have d : chooseIndex m=3 := Fin.ext f.symm
      exact (classify h).trans ((congrArg latch d).trans late)
    · rintro rfl
      rw [← late,hits]
      rfl
end Vacancy
#print axioms Vacancy.rows
#print axioms Vacancy.realizes
#print axioms Vacancy.lastReference
#print axioms Vacancy.consequence
#print axioms Vacancy.inside
#print axioms Vacancy.allEquivalent
