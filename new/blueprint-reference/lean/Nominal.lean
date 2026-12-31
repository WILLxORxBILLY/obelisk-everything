import Init
namespace Nominal
set_option autoImplicit false
/-
   An installed bank is fixed at elaboration. Anonymous allocations have
   identities in a separate namespace. A guard can suppress a result.
   After inlining, static references can be aliases but there is no
   value-to-name case and no input-dependent name binding. This models
   endpoint selection, not the full archived parser.
-/
inductive Name where
  | installed (slot : Nat)
  | fresh (token : Nat)
  deriving DecidableEq
inductive Ref (R : Type) where
  | bank (slot : Nat)
  | alloc (token : Nat) (ok : R → Bool)
  | alias (r : Ref R)
  | guard (ok : R → Bool) (r : Ref R)

variable {R : Type}
def name : Ref R → Name
  | .bank i => .installed i
  | .alloc t _ => .fresh t
  | .alias r | .guard _ r => name r
def eval (s : R) : Ref R → Option Name
  | .bank i => some (.installed i)
  | .alloc t p => if p s then some (.fresh t) else none
  | .alias r => eval s r
  | .guard p r => if p s then eval s r else none

theorem rigid (s : R) (r : Ref R) {n : Name} (h : eval s r = some n) :
    name r = n := by
  induction r with
  | bank => simpa [name,eval] using h
  | alloc => simp only [eval] at h; split at h <;> simp_all [name]
  | alias _ ih => exact ih h
  | guard _ _ ih =>
    simp only [eval] at h
    split at h
    · exact ih h
    · contradiction

inductive Line (R : Type) where
  | named (u v : Ref R)
  | compose (p q : Line R)
def ends : Line R → Name × Name
  | .named x y => (name x,name y)
  | .compose p q => ((ends p).1,(ends q).2)

def run (s : R) : Line R → Option (Name × Name)
  | .named x y => do
    let a ← eval s x
    let b ← eval s y
    if a = b then none else some (a,b)
  | .compose p q => do
    let a ← run s p
    let b ← run s q
    if a.2 = b.1 ∧ a.1 ≠ b.2 then some (a.1,b.2) else none

theorem fixed (s : R) (l : Line R) {e : Name × Name} (h : run s l = some e) :
    ends l = e := by
  induction l generalizing e with
  | named x y =>
    cases p : eval s x with
    | none => simp [run,p] at h
    | some a =>
      cases q : eval s y with
      | none => simp [run,p,q] at h
      | some b =>
        simp [run,p,q] at h
        exact (congr (congrArg Prod.mk (rigid s x p)) (rigid s y q)).trans h.2
  | compose p q ih jh =>
    cases a : run s p with
    | none => simp [run,a] at h
    | some x =>
      cases b : run s q with
      | none => simp [run,a,b] at h
      | some y =>
        simp [run,a,b] at h
        simp [ends,ih a,jh b,h.2]

theorem cannotBind (s t : R) (l : Line R) {a b : Name × Name}
    (x : run s l = some a) (y : run t l = some b) : a = b :=
  (fixed s l x).symm.trans (fixed t l y)

/- Exact interface extension for a required success set: a finite
   value-indexed choice of already installed names. This theorem is
   about a hypothetical interface. It adds no command to the programs. -/
def Driver (requested : R → Nat) (menu : List Nat) :=
  ∃ wire : R → Nat, ∀ x, wire x ∈ menu ∧ wire x = requested x

theorem driver (requested : R → Nat) (menu : List Nat) :
    Driver requested menu ↔ ∀ x, requested x ∈ menu := by
  constructor
  · rintro ⟨w,h⟩ x
    exact (h x).2 ▸ (h x).1
  · intro h;exact ⟨requested,fun x => ⟨h x,rfl⟩⟩

theorem staticBound (requested : R → Nat) (program : List (Line R))
    (n : Nat) (coverage : ∀ i, i<n → ∃ s, requested s = i)
    (rich : ∀ s, ∃ l ∈ program, ∃ out,
       run s l = some (.installed (requested s),out)) : n ≤ program.length := by
  let bank := (List.range n).map Name.installed
  have good : bank.Nodup := by
    apply List.pairwise_map.mpr
    apply List.Pairwise.imp_of_mem _ List.nodup_range
    exact fun _ _ ne h => ne (Name.installed.inj h)
  have all : bank ⊆ program.map (fun l => (ends l).1) := by
    intro a ha
    obtain ⟨i,hi,rfl⟩ := List.mem_map.mp ha
    obtain ⟨s,e⟩ := coverage i (List.mem_range.mp hi)
    obtain ⟨l,p,o,h⟩ := rich s
    exact List.mem_map.mpr ⟨l,p,by rw [fixed s l h,e]⟩
  simpa [bank] using good.length_le_of_subset all

#print axioms rigid
#print axioms fixed
#print axioms cannotBind
#print axioms driver
#print axioms staticBound
end Nominal
