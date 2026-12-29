import OneTurn
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry
namespace Ledger
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable {a b u v : P n}
local notation "B" => pairD D
local notation "T" => turnProfile D
local infixl:65 " +ₒ " => otherProfile
local notation "Z" => (fun _ : Fin n => false)
variable {U V N : P n → P n} {x y z : P n}
local notation "W" => Space D
local notation "K" => Fixed D

-- A completion problem on net observations. No clock or automatic invocation.
def Full (U : P n → P n) := ∀ w, W U w
def Covers (U : P n → P n) (l : List (P n)) :=
  ∀ z, K U z → (∀ a ∈ l, B a z = false) → ∀ b, B b z = false
def update (U : P n → P n) (a : P n) := fun x => T a (U x)
def finish (U : P n → P n) (l : List (P n)) := fun x => run D (U x) l
def Fresh : (P n → P n) → List (P n) → Prop
  | _, [] => True
  | U, a :: l => ¬ W U a ∧ Fresh (update D U a) l
local notation "A" => update D
local notation "E" => finish D
local notation "C" => Covers D
local notation "F" => Fresh D

theorem applied (U : P n → P n) (a : P n) : After D U a (A U a) := fun _ _ => rfl
theorem follow (U : P n → P n) (a : P n) (l : List (P n)) :
    E U (a::l) = E (A U a) l := rfl

include sym
theorem enough (k : Keeps D U) : Full D U ↔ C U [] := by
  constructor
  · intro f z e _ b;exact (kernel D sym k).mp e b (f b)
  · intro c a; apply Classical.byContradiction
    intro h
    obtain ⟨z,e,g⟩ := (dual D sym k).mp h
    rw [c z e (by simp) a] at g
    contradiction

-- Any successful word, even one with repetitions, must separate the
-- originally fixed profiles. Otherwise their silence persists to the end.
theorem necessary (k : Keeps D U) {l} (e : Full D (E U l)) : C U l := by
  intro z f no b
  obtain ⟨x,m⟩ := e b
  have step : run D (U x) l = E U l x := rfl
  have same (t) : B z (run D t l) = B z t := by
    clear m step e
    induction l generalizing t with
    | nil => rfl
    | cons a l ih =>
      change B z (run D (T a t) l) = _
      rw [ih (fun w i => no w (List.mem_cons_of_mem _ i))]
      have h := (pairD_symm D sym z a).trans (no a List.mem_cons_self)
      unfold turnProfile; split
      · rw [Routing.addR,h,Bool.xor_false]
      · rfl
  rw [pairD_symm D sym b z,m,delta,Routing.addR,← step,same,← side D sym f (U x),k,Bool.xor_self]

include diag
-- Scanning an offered list and retaining only actors outside the current
-- displacement space is a proof of existence of a shortest subsequence.
theorem extract (k : Keeps D U) {l} (c : C U l) :
    ∃ t : List (P n), t.Sublist l ∧ F U t ∧ Full D (E U t) := by
  induction l generalizing U with
  | nil => exact ⟨[],.slnil,True.intro,(enough D sym k).mpr c⟩
  | cons a l ih =>
    by_cases p : W U a
    · have d : C U l := fun z f no => c z f (by simpa using And.intro ((kernel D sym k).mp f _ p) no)
      obtain ⟨t,u,v,w⟩ := ih k d
      exact ⟨t,.cons a u,v,w⟩
    · have s := applied D U a
      have d : C (A U a) l := by
        intro z f no
        obtain ⟨i,j⟩ := (fixed_after D sym diag k s p z).mp f
        exact c z i (by simpa using And.intro j no)
      obtain ⟨t,u,v,w⟩ := ih (kept D sym diag k s) d
      exact ⟨a::t,.cons_cons a u,⟨p,v⟩,w⟩

-- Eliminate one reading using a fixed witness. A remaining probe is
-- toggled by the pivot exactly when it also hits that witness.
theorem cut (k : Keeps D U) (p : ¬ W U a) {l} (c : C U l) :
    ∃ t : List (P n), t.length + 1 = l.length ∧ C (A U a) t := by
  obtain ⟨z,f,h⟩ := (dual D sym k).mp p
  have ex : ∃ b ∈ l, B b z = true := by
    apply Classical.byContradiction
    intro no
    have j := c z f (fun w m => Bool.eq_false_iff.mpr (fun g => no ⟨w,m,g⟩)) a
    exact Bool.noConfusion (j.symm.trans h)
  obtain ⟨b,m,g⟩ := ex
  obtain ⟨u,v,rfl⟩ := List.append_of_mem m
  let rem (w : P n) := if B w z then w +ₒ b else w
  refine ⟨(u ++ v).map rem,by simp [Nat.add_assoc],?_⟩
  intro x i j r
  obtain ⟨q,d⟩ := (fixed_after D sym diag k (applied D U a) p x).mp i
  have formula (w) (t : w ∈ u ++ b::v) : B w x = (B w z && B b x) := by
    by_cases wb : w = b
    · subst w; simp [g]
    have t' : w ∈ u ++ v := by simpa [wb] using t
    have e := j (rem w) (List.mem_map.mpr ⟨w,t',rfl⟩)
    cases e1 : B w z <;> cases e2 : B b x <;>
      simp [rem,e1,e2,Routing.add] at e ⊢ <;> assumption
  cases w : B b x with
  | false =>
    exact c x q (fun t m => by rw [formula _ m,w,Bool.and_false]) r
  | true =>
    have k' : K U (x +ₒ z) := by
      intro t
      rw [linear D sym k,Routing.addR,Routing.addR,q,f]
    have zero' := c _ k' (fun t m => by rw [Routing.addR,formula _ m,w,Bool.and_true,Bool.xor_self]) a
    rw [Routing.addR,d,h] at zero'
    contradiction

theorem bound (k : Keeps D U) {t l} (clean : F U t) (c : C U l) : t.length ≤ l.length := by
  induction t generalizing U l with
  | nil => simp
  | cons a t ih =>
    obtain ⟨q,r⟩ := clean
    obtain ⟨v,e,d⟩ := cut D sym diag k q c
    have j := ih (kept D sym diag k (applied D U a)) r d
    rw [List.length_cons,← e];omega

theorem minimum (k : Keeps D U) {t} (clean : F U t) {l} (e : Full D (E U l)) :
    t.length ≤ l.length := bound D sym diag k clean (necessary D sym k e)

-- Every shortest completion must make strict progress on each step.
theorem optimal (k : Keeps D U) {l} (e : Full D (E U l)) :
    F U l ↔ ∀ t, Full D (E U t) → l.length ≤ t.length := by
  refine ⟨fun h _ => minimum D sym diag k h,fun h => ?_⟩
  obtain ⟨t,s,f,g⟩ := extract D sym diag k (necessary D sym k e)
  rwa [← s.eq_of_length_le (h t g)]

-- With an adequate pool, precisely actors outside W can go first.
theorem first (k : Keeps D U) {l} (c : C U l) (member : a ∈ l) :
    (∃ t, (∀ b ∈ (a::t), b ∈ l) ∧ Full D (E U (a::t)) ∧
      ∀ w, Full D (E U w) → (a::t).length ≤ w.length) ↔ ¬ W U a := by
  constructor
  · rintro ⟨t,_,g,o⟩
    exact ((optimal D sym diag k g).mpr o).1
  · intro h
    have s := applied D U a
    have d : C (A U a) l := fun z i => c z ((fixed_after D sym diag k s h z).mp i).1
    obtain ⟨t,j,f,g⟩ := extract D sym diag (kept D sym diag k s) d
    refine ⟨t,?_,g,(optimal D sym diag k (l:=a::t) g).mp ⟨h,f⟩⟩
    intro b i
    exact (List.mem_cons.mp i).elim (fun e => e ▸ member) (fun u => j.subset u)
end Ledger
#print axioms Ledger.applied
#print axioms Ledger.follow
#print axioms Ledger.enough
#print axioms Ledger.necessary
#print axioms Ledger.extract
#print axioms Ledger.cut
#print axioms Ledger.bound
#print axioms Ledger.minimum
#print axioms Ledger.optimal
#print axioms Ledger.first
