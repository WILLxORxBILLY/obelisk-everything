import Registers

/-! Ordered lists under the transfer test. One collision changing a local
phase parity forces the total-phase description at every length. -/
set_option autoImplicit false
namespace Frontier.Registers
variable {n : Nat} {T : Test (Register n)} {A : Type}

def total : List (Register n) → Fin 4
  | [] => 0
  | x :: xs => x.2 + total xs

def phaseCode (xs : List (Register n)) := (xs.map Prod.fst, total xs)

def parity (p : Fin 4) := decide (p.val % 2 = 1)

def signCode (xs : List (Register n)) := (phaseCode xs, xs.map (fun x => parity x.2))

/-- A tag for each local phase. Equality of tags records exactly
which changes one can transfer to the next slot. -/
private structure Tag (T : Test (Register n)) (read : Fin 4 → A) : Prop where
  keep : ∀ c, T.Moves (phase c) → ∀ p, read (p + c) = read p
  move : ∀ x y : Register n, x.1 = y.1 → read x.2 = read y.2 →
    ∃ f, T.Moves f ∧ f x = y

private def tagged (read : Fin 4 → A) (xs : List (Register n)) :=
  (phaseCode xs, xs.map (fun x => read x.2))

private theorem balance (x a c b q : Fin 4) :
    x + a = (x + c) + (b + q) ↔ a = (b + c) + q := by
  revert x a c b q
  decide +kernel

private theorem shift_code {read : Fin 4 → A} (tag : Tag T read)
    {c : Fin 4} (move : T.Moves (phase c)) (x a b : Register n)
    (p q : List (Register n)) :
    tagged read (x::a::p) = tagged read (phase c x::b::q) ↔
    tagged read (a::p) = tagged read (phase c b::q) := by
  simp only [tagged,phaseCode,List.map_cons,total,phase,Prod.mk.injEq,
    List.cons.injEq,tag.keep c move,balance,eq_self,true_and]

/-- The transport reduction and the code comparison remove the same
head and pass the same phase adjustment to the next position. -/
private theorem tag_exact (g : HasGates T) {read : Fin 4 → A} (tag : Tag T read)
    (l r : List (Register n)) (len : l.length = r.length) :
    T.eqv l r ↔ tagged read l = tagged read r := by
  induction l generalizing r with
  | nil =>
    cases r with
    | nil => exact ⟨fun _ => rfl,fun _ => T.refl _⟩
    | cons => contradiction
  | cons x xs ih =>
    cases r with
    | nil => contradiction
    | cons y ys =>
      have tail := Nat.succ.inj len
      cases xs with
      | nil =>
        cases ys with
        | cons => contradiction
        | nil =>
          constructor
          · intro h
            rw [T.single h]
          · intro codes
            have an : x.1 = y.1 := (List.cons.inj (congrArg Prod.fst
              (congrArg Prod.fst codes))).1
            have pn : x.2 + 0 = y.2 + 0 := congrArg Prod.snd (congrArg Prod.fst codes)
            have zero : ∀ u : Fin 4, u + 0 = u := by decide
            rw [zero,zero] at pn
            rw [show x = y from Prod.ext an pn]
            exact T.refl _
      | cons a p =>
        cases ys with
        | nil => contradiction
        | cons b q =>
          rw [T.reduce x y a b p q]
          constructor
          · rintro ⟨f,hf,rfl,rest⟩
            obtain ⟨c,rfl⟩ := g.transfer hf
            exact (shift_code tag hf x a b p q).mpr ((ih (phase c b::q) tail).mp rest)
          · intro codes
            have an : x.1 = y.1 := (List.cons.inj (congrArg Prod.fst
              (congrArg Prod.fst codes))).1
            have tn : read x.2 = read y.2 := (List.cons.inj (congrArg Prod.snd codes)).1
            obtain ⟨f,hf,rfl⟩ := tag.move x y an tn
            obtain ⟨c,rfl⟩ := g.transfer hf
            exact ⟨_,hf,rfl,(ih (phase c b::q) tail).mpr ((shift_code tag hf x a b p q).mp codes)⟩

private theorem id_tag (h : ∀ f, T.Moves f ↔ f = id) : Tag T id := by
  constructor
  · intro c move p
    exact congrArg Prod.snd (congrFun ((h _).mp move) ((fun _ => false),p))
  · intro x y a p
    exact ⟨id,(h _).mpr rfl,Prod.ext a p⟩

private theorem sign_tag (h : ∀ f, T.Moves f ↔ f = id ∨ f = J) : Tag T parity := by
  constructor
  · intro c move p
    have same : ∀ q : Fin 4, parity (q + 2) = parity q := by decide
    rcases (h _).mp move with eq|eq
    · have e : p + c = p := congrArg Prod.snd (congrFun eq ((fun _ => false),p))
      rw [e]
    · have e : p + c = p + 2 := congrArg Prod.snd (congrFun eq ((fun _ => false),p))
      rw [e,same]
  · intro x y a p
    have two : ∀ u v : Fin 4, parity u = parity v → u = v ∨ u + 2 = v := by decide
    rcases two _ _ p with eq|eq
    · exact ⟨id,(h _).mpr (.inl rfl),Prod.ext a eq⟩
    · exact ⟨J,(h _).mpr (.inr rfl),Prod.ext a eq⟩

private theorem phase_tag (h : ∀ f, T.Moves f ↔ ∃ c, f = phase c) :
    Tag T (fun _ => false) := by
  constructor
  · exact fun _ _ _ => rfl
  · intro x y a _
    have sub : ∀ u v : Fin 4, u + (v - u) = v := by decide
    exact ⟨phase (y.2 - x.2),(h _).mpr ⟨_,rfl⟩,Prod.ext a (sub x.2 y.2)⟩

private theorem id_eq (l r : List (Register n)) :
    tagged id l = tagged id r ↔ l = r := by
  refine ⟨fun h => ?_,fun h => congrArg _ h⟩
  have data : l.map Prod.fst = r.map Prod.fst := congrArg Prod.fst (congrArg Prod.fst h)
  have bits : l.map Prod.snd = r.map Prod.snd := congrArg Prod.snd h
  clear h
  induction l generalizing r with
  | nil => cases r <;> first | rfl | contradiction
  | cons x xs ih =>
    cases r with
    | nil => contradiction
    | cons y ys =>
      obtain ⟨a,as⟩ := List.cons.inj data
      obtain ⟨b,bs⟩ := List.cons.inj bits
      rw [ih ys as bs,show x = y from Prod.ext a b]

private theorem phase_eq (l r : List (Register n)) :
    tagged (fun _ => false) l = tagged (fun _ => false) r ↔ phaseCode l = phaseCode r := by
  refine ⟨congrArg Prod.fst,fun h => Prod.ext h ?_⟩
  have data : l.map Prod.fst = r.map Prod.fst := congrArg Prod.fst h
  have same := congrArg (List.map (fun _ : Fin n → Bool => false)) data
  simp only [List.map_map] at same
  exact same

/-- A single choice of code works at every length. -/
theorem HasGates.list_trichotomy (g : HasGates T) :
    (∀ l r, List.length l = List.length r → (T.eqv l r ↔ l = r)) ∨
    (∀ l r, List.length l = List.length r → (T.eqv l r ↔ signCode l = signCode r)) ∨
    (∀ l r, List.length l = List.length r → (T.eqv l r ↔ phaseCode l = phaseCode r)) := by
  rcases g.trichotomy with raw | sign | all
  · exact .inl fun l r len => (tag_exact g (id_tag raw) l r len).trans (id_eq l r)
  · exact .inr (.inl fun l r len => tag_exact g (sign_tag sign) l r len)
  · exact .inr (.inr fun l r len =>
      (tag_exact g (phase_tag all) l r len).trans (phase_eq l r))

theorem HasGates.preserves_phase (g : HasGates T) {l r : List (Register n)}
    (len : l.length = r.length) (eq : T.eqv l r) : phaseCode l = phaseCode r := by
  rcases g.list_trichotomy with raw | sign | all
  · exact congrArg phaseCode ((raw l r len).mp eq)
  · exact congrArg Prod.fst ((sign l r len).mp eq)
  · exact (all l r len).mp eq

def BeyondSign (T : Test (Register n)) : Prop :=
  ∃ l r, List.length l = List.length r ∧ T.eqv l r ∧ signCode l ≠ signCode r

/-- A collision past signed glue anywhere forces the full phase code
everywhere. The converse has a two-register witness. -/
theorem HasGates.compact_iff (g : HasGates T) :
    BeyondSign T ↔
      ∀ l r, List.length l = List.length r → (T.eqv l r ↔ phaseCode l = phaseCode r) := by
  constructor
  · rintro ⟨l,r,len,eq,ne⟩
    rcases g.list_trichotomy with raw | sign | all
    · exact (ne (congrArg signCode ((raw l r len).mp eq))).elim
    · exact (ne ((sign l r len).mp eq)).elim
    · exact all
  · intro all
    let x : Register n := origin
    let y := I x
    refine ⟨[x,y],[y,x],rfl,(all [x,y] [y,x] rfl).mpr rfl,?_⟩
    intro same
    have bad : false = true := (List.cons.inj (congrArg Prod.snd same)).1
    contradiction

/-- It suffices to observe a change of any one local phase parity. -/
theorem HasGates.parity_collision_iff (g : HasGates T) :
    (∃ l r, List.length l = List.length r ∧ T.eqv l r ∧
      l.map (fun x => parity x.2) ≠ r.map (fun x => parity x.2)) ↔
      ∀ l r, List.length l = List.length r → (T.eqv l r ↔ phaseCode l = phaseCode r) := by
  rw [← g.compact_iff]
  constructor
  · rintro ⟨l,r,len,eq,ne⟩
    exact ⟨l,r,len,eq,fun same => ne (congrArg Prod.snd same)⟩
  · rintro ⟨l,r,len,eq,ne⟩
    exact ⟨l,r,len,eq,fun same => ne (Prod.ext (g.preserves_phase len eq) same)⟩

/-- The test can always be made on the same two registers. -/
theorem HasGates.two_slot_test (g : HasGates T) :
    T.eqv [origin,I origin] [I origin,origin] ↔
      ∀ l r, List.length l = List.length r → (T.eqv l r ↔ phaseCode l = phaseCode r) := by
  constructor
  · intro eq
    apply g.parity_collision_iff.mp
    refine ⟨[origin,I origin],[I origin,origin],rfl,eq,?_⟩
    intro same
    have bad : false = true := (List.cons.inj same).1
    contradiction
  · intro all
    exact (all [origin,I origin] [I origin,origin] rfl).mpr rfl

end Frontier.Registers
#print axioms Frontier.Registers.HasGates.list_trichotomy
#print axioms Frontier.Registers.HasGates.preserves_phase
#print axioms Frontier.Registers.HasGates.compact_iff
#print axioms Frontier.Registers.HasGates.parity_collision_iff
#print axioms Frontier.Registers.HasGates.two_slot_test
