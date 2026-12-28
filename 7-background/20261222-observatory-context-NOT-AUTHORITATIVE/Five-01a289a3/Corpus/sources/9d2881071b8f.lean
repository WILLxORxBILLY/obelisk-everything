import Coding
namespace Contact
open Recursive Recursive.Term Complement UnitTest Coding
variable {A B X Y : Type}

-- Read each constituent in its own consistent code.
theorem free_codes (c d : Bool) (u : A → Bool) (v : B → Bool)
    (s : Term A) (t : Term B) :
    xor (xor (run (gate c) (fun a => enc c (u a)) s)
             (run (gate d) (fun b => enc d (v b)) t)) (xor c d) =
      xor (Recursive.read u s) (Recursive.read v t) := by
  rw [transport,transport]
  unfold enc
  cases c <;> cases d <;> cases Recursive.read u s <;> cases Recursive.read v t <;> rfl

def cross (M : A → B → Bool) (s : Term A) (t : Term B) :=
  Recursive.read (fun a => Recursive.read (M a) t) s

-- For any two inputs there is a local symmetry sending the first to the second.
def Moves (L : A → A → Bool) (f : A → A) :=
  (∀ x y, L (f x) (f y) = L x y) ∧ (∀ x y, f x = f y → x = y) ∧ ∀ y, ∃ x, f x = y
def Transitive (L : A → A → Bool) := ∀ x y, ∃ f, Moves L f ∧ f x = y
def Independent (L : A → A → Bool) (R : B → B → Bool) (M : A → B → Bool) :=
  ∀ f g, Moves L f → Moves R g → ∀ a b, M (f a) (g b) = M a b

theorem uniform {L : A → A → Bool} {R : B → B → Bool} {M : A → B → Bool}
    (tl : Transitive L) (tr : Transitive R) (h : Independent L R M)
    {a : A} {b : B} (yes : M a b = true) : ∀ x y, M x y = true := by
  intro x y
  obtain ⟨f,hf,rfl⟩ := tl a x
  obtain ⟨g,hg,rfl⟩ := tr b y
  exact (h f g hf hg a b).trans yes

theorem product_rule {M : A → B → Bool} (all : ∀ a b, M a b = true)
    (s : Term A) (t : Term B) : cross M s t = (grade s && grade t) := by
  have m : M = fun _ _ => true := funext fun x => funext (all x)
  subst M
  induction s with
  | atom a => exact (Bool.true_and _).symm
  | diff p q i j =>
    change xor (cross _ p t) (cross _ q t) = (xor (grade p) (grade q) && grade t)
    rw [i,j]
    cases grade p <;> cases grade q <;> cases grade t <;> rfl

def sides (l : Term A → X) (r : Term B → Y) (p : Term A × Term B) := (l p.1,r p.2)
def joint (M : A → B → Bool) (p : Term A × Term B) := cross M p.1 p.2

theorem exact_cost (l : Term A → X) (r : Term B → Y)
    {M : A → B → Bool} (all : ∀ a b, M a b = true) (a : A) (b : B) :
    Decodes (sides l r) (joint M) ↔ Decodes l grade ∧ Decodes r grade := by
  unfold Decodes
  simp only [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h
    constructor
    · intro s t e
      have k := h (s,atom b) (t,atom b) (by simp [sides,e])
      simpa [joint,product_rule all,grade,Recursive.read] using k
    · intro s t e
      have k := h (atom a,s) (atom a,t) (by simp [sides,e])
      simpa [joint,product_rule all,grade,Recursive.read] using k
  · rintro ⟨hl,hr⟩ ⟨s,t⟩ ⟨s',t'⟩ e
    have u : l s = l s' := congrArg Prod.fst e
    have v : r t = r t' := congrArg Prod.snd e
    simp only [joint,product_rule all,hl _ _ u,hr _ _ v]

theorem repaired (l : Term A → X) (r : Term B → Y)
    {M : A → B → Bool} (all : ∀ a b, M a b = true) :
    Decodes (sides (fun s => (l s, grade s)) (fun t => (r t, grade t))) (joint M) := by
  unfold Decodes
  rw [Obelisk.recovery_iff_constant_on_fibres]
  rintro ⟨s,t⟩ ⟨s',t'⟩ e
  simp only [sides,Prod.mk.injEq] at e
  simp only [joint,product_rule all,e.1.2,e.2.2]

theorem triangle_failure :
    ¬ Decodes (sides (full K) (full K)) (joint (fun _ _ => true)) := by
  intro h
  exact triangle_loss (((exact_cost (full K) (full K) (fun _ _ => rfl) 0 0).mp h).1)

-- A cross detector whose entries disagree with an odd local null term forces
-- the corresponding parity by the fibre criterion for the three-name case.
abbrev I := Fin 3
def odd (p : I → Bool) := xor (xor (p 0) (p 1)) (p 2)
def code (M : I → I → Bool) := fun i j => M j i
def covers (M : I → I → Bool) := ∀ i, ∃ j, M i j = true
def distinct (M : I → I → Bool) :=
  ∀ i j, ¬ ((∀ k, M i k = K j k) ∧ (∀ k, M k j = K i k))

def omitted (M : I → I → Bool) (i : I) : Nat :=
  (if M i 0 then 0 else 1) + (if M i 1 then 0 else 1) + (if M i 2 then 0 else 1)
theorem one_miss (f : I → Bool) (h : odd f = false) (some : ∃ i, f i = true) :
    (if f 0 then 0 else 1) + (if f 1 then 0 else 1) + (if f 2 then 0 else 1) = (1:Nat) := by
  have hit : f 0 = true ∨ f 1 = true ∨ f 2 = true := by
    obtain ⟨i,k⟩ := some
    have c : ∀ i : I, i=0 ∨ i=1 ∨ i=2 := by decide
    rcases c i with rfl|rfl|rfl <;> simp [k]
  unfold odd at h
  revert h hit
  cases f 0 <;> cases f 1 <;> cases f 2 <;> decide

theorem min_three (a b c : Nat) (ha : a ≤ 2) (hb : b ≤ 2) (hc : c ≤ 2)
    (h : a+b+c=3) : a=1 ∨ b=1 ∨ c=1 := by omega

theorem max_miss (M : I → I → Bool) (h : covers M) (i : I) : omitted M i ≤ 2 := by
  obtain ⟨j,k⟩ := h i
  have c : ∀ i : I, i=0 ∨ i=1 ∨ i=2 := by decide
  rcases c j with rfl|rfl|rfl <;> unfold omitted <;> simp [k] <;> split <;> split <;> decide

theorem unique_zero (M : I → I → Bool) (i : I) (h : omitted M i = 1) :
    ∃ j, ∀ k, M i k = K j k := by
  unfold omitted at h
  have c : ∀ i : I, i=0 ∨ i=1 ∨ i=2 := by decide
  cases a : M i 0 <;> cases b : M i 1 <;> cases d : M i 2 <;>
    simp [a,b,d] at h
  · exact ⟨0, fun k => by rcases c k with rfl|rfl|rfl <;> simp [a,b,d,K]⟩
  · exact ⟨1, fun k => by rcases c k with rfl|rfl|rfl <;> simp [a,b,d,K]⟩
  · exact ⟨2, fun k => by rcases c k with rfl|rfl|rfl <;> simp [a,b,d,K]⟩

theorem forced (M : I → I → Bool) (rows : covers M) (cols : covers (code M))
    (sep : distinct M) : ∃ j, odd (code M j) = true := by
  apply Classical.byContradiction
  intro h
  have m : ∀ j, omitted (code M) j = 1 := by
    intro j
    apply one_miss _ _ (cols j)
    cases e : odd (code M j)
    · rfl
    · exact False.elim (h ⟨_,e⟩)
  have total : omitted M 0 + omitted M 1 + omitted M 2 = 3 := by
    have x := m 0; have y := m 1; have z := m 2
    unfold omitted code at x y z
    unfold omitted
    omega
  have hit : ∃ i, omitted M i = 1 := by
    rcases min_three _ _ _ (max_miss M rows 0) (max_miss M rows 1) (max_miss M rows 2) total with k|k|k
    · exact ⟨0,k⟩
    · exact ⟨1,k⟩
    · exact ⟨2,k⟩
  obtain ⟨i,hi⟩ := hit
  obtain ⟨j,hj⟩ := unique_zero M i hi
  obtain ⟨p,hp⟩ := unique_zero (code M) j (m j)
  have eq : p=i := by
    have e : K p i = false := (hp i).symm.trans ((hj j).trans (by simp [K]))
    simpa [K] using e
  subst p
  exact sep i j ⟨hj,hp⟩

theorem transpose (M : A → B → Bool) (s : Term A) (t : Term B) :
    cross M s t = cross (fun j i => M i j) t s := by
  induction s with
  | atom a =>
    induction t with
    | atom b => rfl
    | diff p q i j =>
      exact (congrArg (fun x => xor x _) i).trans (congrArg (xor _) j)
  | diff p q i j =>
    have splitR : ∀ u : Term B, cross (fun j i => M i j) u (diff p q) =
        xor (cross (fun j i => M i j) u p) (cross (fun j i => M i j) u q) := by
      intro u
      induction u with
      | atom b => rfl
      | diff x y h k =>
        let N := fun j i => M i j
        change xor (cross N x (diff p q)) (cross N y (diff p q)) =
          xor (xor (cross N x p) (cross N y p)) (xor (cross N x q) (cross N y q))
        rw [h,k]
        cases cross N x p <;> cases cross N x q <;> cases cross N y p <;> cases cross N y q <;> rfl
    rw [splitR]
    exact (congrArg (fun x => xor x _) i).trans (congrArg (xor _) j)

theorem odd_read (q : I → Bool) (t : Term I) :
    Recursive.read q t =
      xor (odd q && grade t)
        (xor ((xor (q 1) (odd q)) && pair K t (atom 0)) ((xor (q 0) (odd q)) && pair K t (atom 1))) := by
  induction t with
  | atom i =>
    have c : ∀ i : I, i=0 ∨ i=1 ∨ i=2 := by decide
    rcases c i with rfl|rfl|rfl <;> simp only [Recursive.read,base,odd,grade,K] <;>
      cases q 0 <;> cases q 1 <;> cases q 2 <;> decide
  | diff p r i j =>
    rw [Recursive.read,i,j,left,left]
    change _ = xor (odd q && xor (grade p) (grade r)) _
    generalize odd q = a
    generalize grade p = b
    generalize grade r = c
    generalize q 0 = d
    generalize q 1 = e
    generalize pair K p (atom 0) = f
    generalize pair K p (atom 1) = g
    generalize pair K r (atom 0) = h
    generalize pair K r (atom 1) = k
    revert a b c d e f g h k
    decide

theorem side_force (M : I → I → Bool) (l : Term I → X) (r : Term I → Y)
    (localL : Decodes l (full K)) (encounter : Decodes (sides l r) (joint M))
    (col : ∃ j, odd (code M j) = true) : Decodes l grade := by
  obtain ⟨j,h⟩ := col
  unfold Decodes at *
  rw [Obelisk.recovery_iff_constant_on_fibres] at localL encounter ⊢
  intro s t e
  have z : Recursive.read (code M j) s = Recursive.read (code M j) t :=
    encounter (s,atom j) (t,atom j) (by simp [sides,e])
  have g (p : Term I) : pair K s p = pair K t p := congrFun (localL _ _ e) p
  rw [odd_read,odd_read,h,g,g] at z
  simpa using z

theorem retain_both (M : I → I → Bool) (l : Term I → X) (r : Term I → Y)
    (rows : covers M) (cols : covers (code M)) (sep : distinct M)
    (localL : Decodes l (full K)) (localR : Decodes r (full K))
    (encounter : Decodes (sides l r) (joint M)) :
    Decodes l grade ∧ Decodes r grade := by
  have rev : Decodes (sides r l) (joint (code M)) := by
    unfold Decodes at *
    rw [Obelisk.recovery_iff_constant_on_fibres] at encounter ⊢
    rintro ⟨s,t⟩ ⟨s',t'⟩ e
    have a : r s = r s' := congrArg Prod.fst e
    have b : l t = l t' := congrArg Prod.snd e
    have c : cross M t s = cross M t' s' :=
      encounter (t,s) (t',s') (by simp [sides,a,b])
    rw [transpose,transpose M t'] at c
    exact c
  have sep' : distinct (code M) := by
    rintro j i ⟨x,y⟩
    exact sep i j ⟨y,x⟩
  exact ⟨side_force M l r localL encounter (forced M rows cols sep),
    side_force (code M) r l localR rev (forced (code M) cols rows sep')⟩

theorem all_tables (M : I → I → Bool) :
    Decodes (sides (fun s => (full K s,grade s)) (fun t => (full K t,grade t))) (joint M) := by
  have same (s t : Term I) (h : (full K s,grade s) = (full K t,grade t)) (q : I → Bool) :
      Recursive.read q s = Recursive.read q t := by
    have g (p : Term I) : pair K s p = pair K t p := congrFun (congrArg Prod.fst h) p
    rw [odd_read,odd_read,show grade s = grade t from congrArg Prod.snd h,g,g]
  unfold Decodes
  rw [Obelisk.recovery_iff_constant_on_fibres]
  rintro ⟨s,t⟩ ⟨u,v⟩ h
  have a : cross M s t = cross M u t := same s u (congrArg Prod.fst h) _
  have b : cross M u t = cross M u v := by
    rw [transpose,transpose M u v]
    exact same t v (congrArg Prod.snd h) _
  exact a.trans b

#print axioms free_codes
#print axioms uniform
#print axioms product_rule
#print axioms exact_cost
#print axioms repaired
#print axioms triangle_failure
#print axioms forced
#print axioms retain_both
#print axioms all_tables

-- One primitive from the other side as a fixed test, instead of every cross question.
theorem single_test (l : Term I → X) (q : I → Bool)
    (old : Decodes l (full K)) (oddq : odd q = true) :
    Decodes l (Recursive.read q) ↔ Decodes l grade := by
  unfold Decodes at *
  rw [Obelisk.recovery_iff_constant_on_fibres] at old
  rw [Obelisk.recovery_iff_constant_on_fibres,Obelisk.recovery_iff_constant_on_fibres]
  have k (s t : Term I) (e : l s = l t) :
      Recursive.read q s = Recursive.read q t ↔ grade s = grade t := by
    have g (p : Term I) : pair K s p = pair K t p := congrFun (old _ _ e) p
    rw [odd_read,odd_read,g,g,oddq]
    simp
  exact ⟨fun h s t e => (k s t e).mp (h _ _ e), fun h s t e => (k s t e).mpr (h _ _ e)⟩

theorem single_miss (q : I → Bool) (oddq : odd q = true) :
    ¬ Decodes (full K) (Recursive.read q) := by
  have old : Decodes (full K) (full K) := by
    unfold Decodes
    rw [Obelisk.recovery_iff_constant_on_fibres]
    exact fun _ _ e => e
  rw [single_test _ q old oddq]
  exact triangle_loss

theorem even_free (q : I → Bool) (h : odd q = false) : Decodes (full K) (Recursive.read q) := by
  unfold Decodes
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro s t e
  have g (p : Term I) : pair K s p = pair K t p := congrFun e p
  rw [odd_read,odd_read,g,g,h]
  simp
#print axioms single_test
#print axioms single_miss
#print axioms even_free
end Contact
