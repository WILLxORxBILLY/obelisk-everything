import Mathlib
/-!
# MidnightLink: Force, direction, sovereignty, refusal, message and link, and the forced end of a shared link
Framework session, Jan 1, 2027. Lean 4.15.0, Mathlib v4.15.0. Written for `closure/midnight/MIDNIGHT-FOUNDATION.md`.
Source model: the Dec 21, 00:40 UTC midnight answer (`1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md`,
sections IV to VIII), the sovereign runtime (`house-29203/network/sovereign/Runtime.md`, `Admission.obl`) and F16.
Nothing here is a new primitive: a support is F16's compatible set, a send is the runtime's restriction, `xor` is `other`.
No clock, no weight, no simultaneous occurrence: runs are sets of committed sends built one send at a time.
-/
namespace MidnightLink
open Set
variable {X Q : Type*} (ask : Q → X → Bool)

/-- F16: q is forced to v on a nonempty support. -/
def Forced (U : Set X) (q : Q) (v : Bool) : Prop := U.Nonempty ∧ ∀ x ∈ U, ask q x = v
/-- the forced-question set of a support (the midnight section VI's K) -/
def K (U : Set X) : Set Q := {q | ∃ v, Forced ask U q v}
/-- the receiver accepts v for q: some open case answers v (Runtime: an empty restriction is refused) -/
def Accepts (R : Set X) (q : Q) (v : Bool) : Prop := ∃ x ∈ R, ask q x = v
/-- the receiver's restriction to q = v: its own reading of q (Runtime: "A reading restricts the previous expression") -/
def restrict (R : Set X) (q : Q) (v : Bool) : Set X := {x | x ∈ R ∧ ask q x = v}
/-- a committed send that changes the receiver: the sender forces v, the receiver accepts, and the receiver changes -/
def Productive (S R : Set X) (q : Q) : Prop := ∃ v, Forced ask S q v ∧ Accepts ask R q v ∧ restrict ask R q v ≠ R

/-- **Direction (midnight section V)**: a send gives a new answer exactly on the questions the sender forces and the receiver does not. -/
theorem productive_iff {S R : Set X} (hR : R.Nonempty) (q : Q) :
    Productive ask S R q ↔ q ∈ K ask S ∧ q ∉ K ask R := by
  constructor
  · rintro ⟨v, hS, ⟨x, hx, hxv⟩, hne⟩
    refine ⟨⟨v, hS⟩, ?_⟩
    rintro ⟨w, hRne, hRw⟩
    apply hne
    ext y; constructor
    · exact fun h => h.1
    · intro hy; refine ⟨hy, ?_⟩; rw [hRw y hy, ← hRw x hx, hxv]
  · rintro ⟨⟨v, hS⟩, hnot⟩
    have : ∃ x ∈ R, ∃ y ∈ R, ask q x ≠ ask q y := by
      by_contra h; push_neg at h
      obtain ⟨x0, hx0⟩ := hR
      exact hnot ⟨ask q x0, ⟨x0, hx0⟩, fun y hy => h y hy x0 hx0⟩
    obtain ⟨x, hx, y, hy, hxy⟩ := this
    refine ⟨v, hS, ?_, ?_⟩
    · by_cases h : ask q x = v
      · exact ⟨x, hx, h⟩
      · refine ⟨y, hy, ?_⟩; cases hv : v <;> cases hax : ask q x <;> cases hay : ask q y <;> simp_all
    · intro heq
      by_cases h : ask q x = v
      · have hy' : y ∈ restrict ask R q v := by rw [heq]; exact hy
        exact hxy (h.trans hy'.2.symm)
      · have hx' : x ∈ restrict ask R q v := by rw [heq]; exact hx
        exact h hx'.2

/-- **Strict containment decides the direction (midnight section VI)**: new answers go one way only iff one forced-question set strictly contains the other. -/
theorem one_way_iff {A B : Set X} (hA : A.Nonempty) (hB : B.Nonempty) :
    ((∃ q, Productive ask A B q) ∧ ¬ ∃ q, Productive ask B A q) ↔ K ask B ⊂ K ask A := by
  simp only [productive_iff ask hB, productive_iff ask hA]
  constructor
  · rintro ⟨⟨q, hqA, hqB⟩, h2⟩
    push_neg at h2
    exact ⟨fun p hp => by by_contra hpA; exact (h2 p hp) |> fun h => hpA h, fun hsub => hqB (hsub hqA)⟩
  · rintro ⟨hsub, hnot⟩
    refine ⟨?_, ?_⟩
    · by_contra h; push_neg at h; exact hnot (fun p hp => h p hp)
    · rintro ⟨q, hqB, hqA⟩; exact hqA (hsub hqB)

/-- **Sovereignty**: a send never adds a case to the receiver, and what it removes is exactly what the receiver's own reading of q would remove; the sender is not changed (it is not an argument of the effect). -/
theorem sovereign (R : Set X) (q : Q) (v : Bool) :
    restrict ask R q v ⊆ R ∧ restrict ask R q v = R ∩ {x | ask q x = v} :=
  ⟨fun _ h => h.1, rfl⟩

/-- **No refusal in agreement**: if the two supports share a case, every forced answer is accepted. -/
theorem accepted_of_common {S R : Set X} {q : Q} {v : Bool} (hc : ∃ x, x ∈ S ∧ x ∈ R)
    (hS : Forced ask S q v) : Accepts ask R q v := by
  obtain ⟨x, hxS, hxR⟩ := hc
  exact ⟨x, hxR, hS.2 x hxS⟩

/-- **Refusal is disagreement**: a forced answer is refused exactly when the receiver forces the opposite answer. -/
theorem refused_iff {S R : Set X} {q : Q} {v : Bool} (hR : R.Nonempty) (_hS : Forced ask S q v) :
    ¬ Accepts ask R q v ↔ Forced ask R q (!v) := by
  constructor
  · intro h
    refine ⟨hR, fun x hx => ?_⟩
    have : ask q x ≠ v := fun e => h ⟨x, hx, e⟩
    cases hv : v <;> cases hx' : ask q x <;> simp_all
  · rintro ⟨_, hRv⟩ ⟨x, hx, hxv⟩
    have := hRv x hx
    cases hv : v <;> simp_all

/-! ## Message and link: Force decides which one a meeting is (language walkthrough step 20, in bits)
The meeting writes `other(a, b)` across the port: side 2's b becomes `xor a b`. -/

def Fixed (U : Set X) (a : X → Bool) : Prop := ∀ x ∈ U, ∀ y ∈ U, a x = a y

/-- **Message**: if side 1 is forced, side 2's question stays forced or free exactly as before (only its value is shifted by the sent answer). -/
theorem meeting_message {U : Set X} (a b : X → Bool) (ha : Fixed U a) :
    Fixed U (fun x => xor (a x) (b x)) ↔ Fixed U b := by
  constructor
  · intro h x hx y hy
    have h1 := h x hx y hy; have h2 := ha x hx y hy
    simp only at h1; rw [h2] at h1
    cases hay : a y <;> simp_all
  · intro h x hx y hy
    simp only; rw [ha x hx y hy, h x hx y hy]

/-- **Link**: if side 1 is free and side 2 is forced, after the meeting side 2 is free, yet the joint question `xor a b'` is forced. What is forced belongs to neither side alone. -/
theorem meeting_link {U : Set X} (a b : X → Bool) (hb : Fixed U b) (ha : ¬ Fixed U a) :
    ¬ Fixed U (fun x => xor (a x) (b x)) ∧ Fixed U (fun x => xor (a x) (xor (a x) (b x))) := by
  refine ⟨fun h => ha ?_, ?_⟩
  · intro x hx y hy
    have h1 := h x hx y hy; have h2 := hb x hx y hy
    simp only at h1; rw [h2] at h1
    cases hby : b y <;> cases hax : a x <;> cases hay : a y <;> simp_all
  · intro x hx y hy; simp only [← Bool.xor_assoc, Bool.xor_self, Bool.false_xor]; exact hb x hx y hy

/-! ## The forced end of a shared link
Fix a common case `x0` of the two supports (agreement). A run is a set of committed sends, built one send at a time; a send
`(true, q)` goes from A to B, `(false, q)` from B to A. With a common case every send carries `ask q x0`. -/

variable (A B : Set X) (x0 : X)

def lit (q : Q) : Set X := {x | ask q x = ask q x0}
/-- A's support after the sends in C -/
def stA (C : Set (Bool × Q)) : Set X := {x | x ∈ A ∧ ∀ q, (false, q) ∈ C → x ∈ lit ask x0 q}
/-- B's support after the sends in C -/
def stB (C : Set (Bool × Q)) : Set X := {x | x ∈ B ∧ ∀ q, (true, q) ∈ C → x ∈ lit ask x0 q}
/-- the sends committable after C: the sender forces the question (the receiver always accepts, by `accepted_of_common`) -/
def avail (C : Set (Bool × Q)) : Set (Bool × Q) :=
  {m | (m.1 = true ∧ m.2 ∈ K ask (stA ask A x0 C)) ∨ (m.1 = false ∧ m.2 ∈ K ask (stB ask B x0 C))}

variable {A B x0}

theorem x0_stA (hA : x0 ∈ A) (C : Set (Bool × Q)) : x0 ∈ stA ask A x0 C := ⟨hA, fun _ _ => rfl⟩
theorem x0_stB (hB : x0 ∈ B) (C : Set (Bool × Q)) : x0 ∈ stB ask B x0 C := ⟨hB, fun _ _ => rfl⟩

theorem stA_anti {C C' : Set (Bool × Q)} (h : C ⊆ C') : stA ask A x0 C' ⊆ stA ask A x0 C :=
  fun _ hx => ⟨hx.1, fun q hq => hx.2 q (h hq)⟩
theorem stB_anti {C C' : Set (Bool × Q)} (h : C ⊆ C') : stB ask B x0 C' ⊆ stB ask B x0 C :=
  fun _ hx => ⟨hx.1, fun q hq => hx.2 q (h hq)⟩

/-- forcing passes to smaller nonempty supports -/
theorem K_anti {U V : Set X} (hVU : V ⊆ U) (hV : V.Nonempty) : K ask U ⊆ K ask V := by
  rintro q ⟨v, _, hU⟩; exact ⟨v, hV, fun x hx => hU x (hVU hx)⟩

/-- **Monotone**: a send committable now stays committable after any further sends. -/
theorem avail_mono (hA : x0 ∈ A) (hB : x0 ∈ B) {C C' : Set (Bool × Q)} (h : C ⊆ C') :
    avail ask A B x0 C ⊆ avail ask A B x0 C' := by
  rintro ⟨d, q⟩ (⟨hd, hq⟩ | ⟨hd, hq⟩)
  · exact Or.inl ⟨hd, K_anti ask (stA_anti ask h) ⟨x0, x0_stA ask hA C'⟩ hq⟩
  · exact Or.inr ⟨hd, K_anti ask (stB_anti ask h) ⟨x0, x0_stB ask hB C'⟩ hq⟩

/-- the send operator as a monotone map -/
def sendOp (hA : x0 ∈ A) (hB : x0 ∈ B) : Set (Bool × Q) →o Set (Bool × Q) :=
  ⟨avail ask A B x0, fun _ _ h => avail_mono ask hA hB h⟩

/-- a run: sends committed one at a time, each committable when it is committed -/
inductive Run : Set (Bool × Q) → Prop
  | nil : Run ∅
  | cons {C : Set (Bool × Q)} {m : Bool × Q} : Run C → m ∈ avail ask A B x0 C → Run (insert m C)

/-- a committed send from A to B restricts B by its own reading of q, with the value of the common case -/
theorem stB_send (C : Set (Bool × Q)) (q : Q) :
    stB ask B x0 (insert (true, q) C) = restrict ask (stB ask B x0 C) q (ask q x0) := by
  ext x
  constructor
  · rintro ⟨hx, h⟩
    exact ⟨⟨hx, fun q' hq' => h q' (Set.mem_insert_of_mem _ hq')⟩, h q (Set.mem_insert _ _)⟩
  · rintro ⟨⟨hx, h⟩, hq⟩
    refine ⟨hx, fun q' hq' => ?_⟩
    rcases Set.mem_insert_iff.1 hq' with e | hq'
    · have e2 : q' = q := (Prod.mk.inj e).2
      subst e2; exact hq
    · exact h q' hq'

/-- every run stays inside the least fixed point of the send operator -/
theorem run_le_lfp (hA : x0 ∈ A) (hB : x0 ∈ B) {C : Set (Bool × Q)} (hC : Run ask (A := A) (B := B) (x0 := x0) C) :
    C ⊆ OrderHom.lfp (sendOp ask hA hB) := by
  induction hC with
  | nil => exact Set.empty_subset _
  | cons _ hm ih =>
    intro m' hm'
    rcases Set.mem_insert_iff.1 hm' with rfl | h
    · have h1 : avail ask A B x0 _ ⊆ avail ask A B x0 (OrderHom.lfp (sendOp ask hA hB)) := avail_mono ask hA hB ih
      have h2 := OrderHom.map_lfp (sendOp ask hA hB)
      have : m' ∈ (sendOp ask hA hB) (OrderHom.lfp (sendOp ask hA hB)) := h1 hm
      rwa [h2] at this
    · exact ih h

/-- **The shared link's end is forced**: a run after which every committable send is already committed is the least fixed point, whatever the order of its sends. -/
theorem maximal_run_eq_lfp (hA : x0 ∈ A) (hB : x0 ∈ B) {C : Set (Bool × Q)} (hC : Run ask (A := A) (B := B) (x0 := x0) C)
    (hmax : avail ask A B x0 C ⊆ C) : C = OrderHom.lfp (sendOp ask hA hB) :=
  Set.Subset.antisymm (run_le_lfp ask hA hB hC) (OrderHom.lfp_le _ hmax)

/-- **Order independence**: any two maximal runs commit the same sends and end in the same two supports. -/
theorem maximal_runs_agree (hA : x0 ∈ A) (hB : x0 ∈ B) {C C' : Set (Bool × Q)}
    (hC : Run ask (A := A) (B := B) (x0 := x0) C) (hmax : avail ask A B x0 C ⊆ C)
    (hC' : Run ask (A := A) (B := B) (x0 := x0) C') (hmax' : avail ask A B x0 C' ⊆ C') :
    C = C' ∧ stA ask A x0 C = stA ask A x0 C' ∧ stB ask B x0 C = stB ask B x0 C' := by
  have h := (maximal_run_eq_lfp ask hA hB hC hmax).trans (maximal_run_eq_lfp ask hA hB hC' hmax').symm
  exact ⟨h, by rw [h], by rw [h]⟩

/-- **Productive runs end at the same place**: if no committable send would change either support, the supports are those of the least fixed point. -/
theorem productive_end (hA : x0 ∈ A) (hB : x0 ∈ B) {C : Set (Bool × Q)} (hC : Run ask (A := A) (B := B) (x0 := x0) C)
    (hred : ∀ m ∈ avail ask A B x0 C, stA ask A x0 (insert m C) = stA ask A x0 C ∧ stB ask B x0 (insert m C) = stB ask B x0 C) :
    stA ask A x0 C = stA ask A x0 (OrderHom.lfp (sendOp ask hA hB)) ∧
    stB ask B x0 C = stB ask B x0 (OrderHom.lfp (sendOp ask hA hB)) := by
  set D := C ∪ avail ask A B x0 C
  have hAD : stA ask A x0 D = stA ask A x0 C := by
    apply Set.Subset.antisymm (stA_anti ask Set.subset_union_left)
    intro x hx; refine ⟨hx.1, fun q hq => ?_⟩
    rcases hq with hq | hq
    · exact hx.2 q hq
    · have e := (hred _ hq).1
      have : x ∈ stA ask A x0 (insert (false, q) C) := e ▸ hx
      exact this.2 q (Set.mem_insert _ _)
  have hBD : stB ask B x0 D = stB ask B x0 C := by
    apply Set.Subset.antisymm (stB_anti ask Set.subset_union_left)
    intro x hx; refine ⟨hx.1, fun q hq => ?_⟩
    rcases hq with hq | hq
    · exact hx.2 q hq
    · have e := (hred _ hq).2
      have : x ∈ stB ask B x0 (insert (true, q) C) := e ▸ hx
      exact this.2 q (Set.mem_insert _ _)
  have hav : avail ask A B x0 D = avail ask A B x0 C := by simp only [avail, hAD, hBD]
  have hL : OrderHom.lfp (sendOp ask hA hB) ⊆ D := OrderHom.lfp_le _ (by
    show avail ask A B x0 D ⊆ D; rw [hav]; exact Set.subset_union_right)
  have hCL := run_le_lfp ask hA hB hC
  refine ⟨Set.Subset.antisymm ?_ (stA_anti ask hCL), Set.Subset.antisymm ?_ (stB_anti ask hCL)⟩
  · rw [← hAD]; exact stA_anti ask hL
  · rw [← hBD]; exact stB_anti ask hL


/-- **The greatest jointly feasible set of local continuations is attained**: with finitely many questions, some run commits
exactly the least fixed point, and every run lies inside it (`run_le_lfp`). -/
theorem exists_maximal_run [Finite Q] (hA : x0 ∈ A) (hB : x0 ∈ B) :
    ∃ C, Run ask (A := A) (B := B) (x0 := x0) C ∧ avail ask A B x0 C ⊆ C := by
  have key : ∀ n, ∀ C, Run ask (A := A) (B := B) (x0 := x0) C → (Cᶜ).ncard = n →
      ∃ D, Run ask (A := A) (B := B) (x0 := x0) D ∧ avail ask A B x0 D ⊆ D := by
    intro n
    induction n using Nat.strong_induction_on with
    | _ n ih =>
      intro C hC hn
      by_cases h : avail ask A B x0 C ⊆ C
      · exact ⟨C, hC, h⟩
      · obtain ⟨m, hm, hmC⟩ := Set.not_subset.1 h
        have hss : (insert m C)ᶜ ⊂ Cᶜ := by
          refine ⟨Set.compl_subset_compl.2 (Set.subset_insert _ _), fun h' => ?_⟩
          have : m ∈ (insert m C)ᶜ := h' hmC
          exact this (Set.mem_insert _ _)
        have hlt : ((insert m C)ᶜ).ncard < n := hn ▸ Set.ncard_lt_ncard hss (Set.toFinite _)
        exact ih _ hlt _ (Run.cons hC hm) rfl
  exact key _ ∅ Run.nil rfl

theorem greatest_feasible [Finite Q] (hA : x0 ∈ A) (hB : x0 ∈ B) :
    (∀ C, Run ask (A := A) (B := B) (x0 := x0) C → C ⊆ OrderHom.lfp (sendOp ask hA hB)) ∧
    Run ask (A := A) (B := B) (x0 := x0) (OrderHom.lfp (sendOp ask hA hB)) := by
  refine ⟨fun C hC => run_le_lfp ask hA hB hC, ?_⟩
  obtain ⟨C, hC, hmax⟩ := exists_maximal_run ask hA hB
  rw [← maximal_run_eq_lfp ask hA hB hC hmax]; exact hC

/-! ## Lawful selection: a cover, not a partition (algorithm §4.1 step 2c; drive:WITNESS-TO-AUTONOMY §2) -/

/-- **Selection from a record with k extra labels exists iff every record class is covered by k sets, each with a common permitted act.** -/
theorem selector_iff_cover {R Act : Type*} (rec : X → R) (P : X → Set Act) (k : ℕ) :
    (∃ (lab : X → Fin k) (g : R → Fin k → Act), ∀ x, g (rec x) (lab x) ∈ P x) ↔
    ∀ r, ∃ (c : Fin k → Set X) (a : Fin k → Act),
      (∀ x, rec x = r → ∃ i, x ∈ c i) ∧ ∀ i x, x ∈ c i → rec x = r → a i ∈ P x := by
  constructor
  · rintro ⟨lab, g, h⟩ r
    exact ⟨fun i => {x | lab x = i}, g r, fun x _ => ⟨lab x, rfl⟩, fun i x hx hr => hr ▸ (hx ▸ h x)⟩
  · intro h
    choose c a hcov hact using h
    classical
    refine ⟨fun x => Classical.choose (hcov (rec x) x rfl), a, fun x => ?_⟩
    exact hact (rec x) _ x (Classical.choose_spec (hcov (rec x) x rfl)) rfl

/-- **A unique forced answer is not a unique act**: if two different acts are permitted on every case of a class, two different lawful selectors exist; choosing between them is a declared tie-break (D7), not a consequence. -/
theorem two_lawful [Nonempty X] {R Act : Type*} (rec : X → R) (P : X → Set Act) {a₁ a₂ : Act} (hne : a₁ ≠ a₂)
    (h₁ : ∀ x, a₁ ∈ P x) (h₂ : ∀ x, a₂ ∈ P x) :
    ∃ g₁ g₂ : R → Act, (∀ x, g₁ (rec x) ∈ P x) ∧ (∀ x, g₂ (rec x) ∈ P x) ∧ g₁ ≠ g₂ := by
  obtain ⟨x⟩ := ‹Nonempty X›
  exact ⟨fun _ => a₁, fun _ => a₂, fun x => h₁ x, fun x => h₂ x, fun e => hne (congrFun e (rec x))⟩
end MidnightLink

/-! ## The order-dependent countermodel, decided: without a common case the order of two sends changes the end
Cases 0, 1, 2; two questions. A = {0} forces both to false. B = {1, 2} is free on both. -/
namespace Disagree
def ask : Fin 2 → Fin 3 → Bool
  | 0, 2 => true
  | 1, 1 => true
  | _, _ => false
def B : Finset (Fin 3) := {1, 2}
def restrictF (R : Finset (Fin 3)) (q : Fin 2) (v : Bool) : Finset (Fin 3) := R.filter (fun x => ask q x = v)
/-- first q0 then q1: B ends at {1}, and the second send is refused (empty) -/
theorem q0_then_q1 : restrictF B 0 false = {1} ∧ restrictF (restrictF B 0 false) 1 false = ∅ := by decide
/-- first q1 then q0: B ends at {2}, and the second send is refused -/
theorem q1_then_q0 : restrictF B 1 false = {2} ∧ restrictF (restrictF B 1 false) 0 false = ∅ := by decide
/-- the two ends differ -/
theorem ends_differ : restrictF B 0 false ≠ restrictF B 1 false := by decide
end Disagree


/-! ## Force is the foundation: record preservation is Force read at every value, and not the other way round -/
namespace ForceFoundation
variable {X R : Type*} (rec : X → R) (q : X → Bool)
/-- F15: the record preserves q -/
def Preserves : Prop := ∀ x y, rec x = rec y → q x = q y
/-- F16 at one record value: the answers attained there (empty = Infeasible, one = forced, two = Free) -/
def attained (r : R) : Set Bool := {b | ∃ x, rec x = r ∧ q x = b}
/-- **F15 is F16 at every value**: the record preserves q exactly when no record value is Free. -/
theorem preserves_iff_no_free : Preserves rec q ↔ ∀ r, ¬ (true ∈ attained rec q r ∧ false ∈ attained rec q r) := by
  constructor
  · rintro h r ⟨⟨x, hx, hxt⟩, ⟨y, hy, hyf⟩⟩
    have := h x y (hx.trans hy.symm); rw [hxt, hyf] at this; exact absurd this (by decide)
  · intro h x y hxy
    by_contra hne
    apply h (rec x)
    cases hqx : q x
    · exact ⟨⟨y, hxy.symm, by cases hqy : q y <;> simp_all⟩, ⟨x, rfl, hqx⟩⟩
    · exact ⟨⟨x, rfl, hqx⟩, ⟨y, hxy.symm, by cases hqy : q y <;> simp_all⟩⟩
end ForceFoundation

/-! **Force at one value is not a function of preservation**: two records on the same cases, both failing to preserve q,
give different Force at the same value (Free against forced true). So Force carries what preservation forgets. -/
namespace ForceNotPreservation
def q : Fin 3 → Bool := fun x => x != 1
def rec1 : Fin 3 → Bool := fun _ => true
def rec2 : Fin 3 → Bool := fun x => x == 0
def att (rec : Fin 3 → Bool) (r : Bool) : Finset Bool := (Finset.univ.filter (fun x => rec x = r)).image q
theorem both_fail : ¬ (∀ x y, rec1 x = rec1 y → q x = q y) ∧ ¬ (∀ x y, rec2 x = rec2 y → q x = q y) := by decide
theorem force_differs : att rec1 true = {false, true} ∧ att rec2 true = {true} := by decide
end ForceNotPreservation

#print axioms MidnightLink.productive_iff
#print axioms MidnightLink.one_way_iff
#print axioms MidnightLink.sovereign
#print axioms MidnightLink.accepted_of_common
#print axioms MidnightLink.refused_iff
#print axioms MidnightLink.meeting_message
#print axioms MidnightLink.meeting_link
#print axioms MidnightLink.avail_mono
#print axioms MidnightLink.stB_send
#print axioms MidnightLink.maximal_run_eq_lfp
#print axioms MidnightLink.maximal_runs_agree
#print axioms MidnightLink.productive_end
#print axioms MidnightLink.exists_maximal_run
#print axioms MidnightLink.greatest_feasible
#print axioms ForceFoundation.preserves_iff_no_free
#print axioms ForceNotPreservation.both_fail
#print axioms ForceNotPreservation.force_differs
#print axioms MidnightLink.selector_iff_cover
#print axioms MidnightLink.two_lawful
#print axioms Disagree.q0_then_q1
#print axioms Disagree.q1_then_q0
#print axioms Disagree.ends_differ
