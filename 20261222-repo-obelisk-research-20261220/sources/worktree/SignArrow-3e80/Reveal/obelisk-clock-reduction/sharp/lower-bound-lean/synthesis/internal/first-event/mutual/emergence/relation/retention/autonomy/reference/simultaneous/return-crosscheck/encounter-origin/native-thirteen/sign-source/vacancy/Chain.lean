import Origins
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
