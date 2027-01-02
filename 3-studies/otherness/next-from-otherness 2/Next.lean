import Boundary
open Boundary
namespace Next
set_option autoImplicit false
variable {A : Type} (S : Space A)

def symmetry (f : A → A) :=
  (Function.Injective f ∧ ∀ x, ∃ t, f t = x) ∧ ∀ x y, S.B (f x) (f y) = S.B x y

def fixed (p h q : A) := ∀ f, symmetry S f → f p = p → f h = h → f q = q
def possible (p h q : A) := S.B p q = true ∧ fixed S p h q
def viable (p h q : A) := possible S p h q ∧
  ∃ r, possible S (S.add p q) (S.add h q) r

theorem cancel (p q : A) : S.add (S.add p q) q = p := by
  apply S.sep; intro t; simp [S.law]
theorem comm (p q : A) : S.add p q = S.add q p := by
  apply S.sep; intro t; simp [S.law,Bool.xor_comm]
theorem undo (p q : A) : S.add p (S.add p q) = q := by
  apply S.sep; intro t; simp [S.law]

theorem is_sym (c : A) : symmetry S (Boundary.flip S c) := by
  have inv (t : A) : Boundary.flip S c (Boundary.flip S c t) = t := by
    cases e : S.B t c <;> simp [Boundary.flip,e,left,S.alt,cancel]
  refine ⟨⟨fun x y h => (inv x).symm.trans ((congrArg _ h).trans (inv y)),
    fun x => ⟨_,inv x⟩⟩,?_⟩
  intro x y
  cases a : S.B x c <;> cases b : S.B y c <;>
    simp [Boundary.flip,a,b,left,S.law,S.alt,S.sym c y]

theorem natural {f : A → A} (k : symmetry S f) (p h : A) :
    f (S.add p h) = S.add (f p) (f h) := by
  apply S.sep; intro t
  obtain ⟨x,rfl⟩ := k.1.2 t
  rw [S.law,k.2,k.2,k.2,S.law]

theorem orth {p h q : A} (a : fixed S p h q) (t : A)
    (b : S.B p t = false) (c : S.B h t = false) : S.B q t = false := by
  have e := a _ (is_sym S t) (by simp [Boundary.flip,b]) (by simp [Boundary.flip,c])
  cases k : S.B q t with
  | false => rfl
  | true =>
    have u : S.add q t = q := by simpa [Boundary.flip,k] using e
    have v := S.law q q t
    simp [u,k,S.alt] at v

theorem positive {p h q : A} (a : possible S p h q) : S.B p h = true := by
  cases e : S.B p h with
  | true => rfl
  | false =>
    have w := orth S a.2 p (S.alt _) ((S.sym h p).trans e)
    rw [S.sym,a.1] at w; contradiction

def component (p h t : A) :=
  if S.B h t then S.add (if S.B p t then S.add t h else t) p
  else if S.B p t then S.add t h else t

theorem candidates {p h q : A} (a : possible S p h q) :
    q = h ∨ q = S.add p h := by
  have ph := positive S a
  have hp := (S.sym h p).trans ph
  have fact (t : A) : S.B q (component S p h t) = false := by
    apply orth S a.2 <;> cases u : S.B h t <;> cases v : S.B p t <;>
      simp [component,u,v,S.law,S.alt,ph,hp]
  have qp := (S.sym q p).trans a.1
  cases b : S.B q h with
  | false =>
    left; apply S.sep; intro t
    rw [S.sym t q,S.sym t h]
    have w := fact t
    cases u : S.B h t <;> cases v : S.B p t <;>
      simp [component,u,v,S.law,qp,b] at w ⊢ <;> exact w
  | true =>
    right; apply S.sep; intro t
    rw [S.law,S.sym t q,S.sym t h,S.sym t p]
    have w := fact t
    cases u : S.B h t <;> cases v : S.B p t <;>
      simp [component,u,v,S.law,qp,b] at w ⊢ <;> exact w

theorem immediate (p h q : A) :
    possible S p h q ↔ S.B p h = true ∧ (q = h ∨ q = S.add p h) := by
  refine ⟨fun a => ⟨positive S a,candidates S a⟩,?_⟩
  rintro ⟨a,rfl|rfl⟩
  · exact ⟨a,fun _ _ _ k => k⟩
  · exact ⟨by rw [S.law,S.alt,a]; rfl,fun f k x y => by rw [natural S k,x,y]⟩

theorem exchange (p h : A) :
    (S.add p (S.add p h), S.add h (S.add p h)) = (h,p) := by
  rw [undo,comm S p h,undo]

theorem continuation (p h q : A) :
    viable S p h q ↔ S.B p h = true ∧ q = S.add p h := by
  constructor
  · rintro ⟨a,r,b⟩
    refine ⟨positive S a,?_⟩
    rcases candidates S a with rfl|e
    · have k := positive S b
      simp [S.law] at k
    · exact e
  · rintro ⟨a,rfl⟩
    refine ⟨(immediate S _ _ _).mpr ⟨a,.inr rfl⟩,p,?_⟩
    rw [undo,comm S p h,undo]
    exact (immediate S _ _ _).mpr ⟨(S.sym _ _).trans a,.inl rfl⟩
end Next
#print axioms Next.is_sym
#print axioms Next.natural
#print axioms Next.immediate
#print axioms Next.exchange
#print axioms Next.continuation

namespace Next
open Boundary
variable {A : Type} (S : Space A)

def anonymous (p h q : A) := S.B p q = true ∧
  ∀ f, symmetry S f → (f p = p ∧ f h = h) ∨ (f p = h ∧ f h = p) → f q = q

theorem unordered (p h q : A) :
    anonymous S p h q ↔ S.B p h = true ∧ q = S.add p h := by
  constructor
  · rintro ⟨on,k⟩
    have c : possible S p h q := ⟨on,fun f a b d => k f a (.inl ⟨b,d⟩)⟩
    have e := positive S c
    refine ⟨e,?_⟩
    rcases candidates S c with rfl|eq
    · have sw : Boundary.flip S (S.add p q) p = q ∧ Boundary.flip S (S.add p q) q = p := by
        constructor
        · simp [Boundary.flip,S.law,S.alt,e,undo]
        · rw [comm S p q]; simp [Boundary.flip,S.law,S.alt,(S.sym q p).trans e,undo]
      have bad := sw.2.symm.trans (k _ (is_sym _ _) (.inr sw))
      rw [bad,S.alt] at e; contradiction
    · exact eq
  · rintro ⟨e,rfl⟩
    refine ⟨by simp [S.law,S.alt,e],?_⟩
    intro f a h'
    rw [natural S a]
    rcases h' with ⟨u,v⟩|⟨u,v⟩
    · rw [u,v]
    · rw [u,v,comm]

theorem equivalent (p h q : A) : viable S p h q ↔ anonymous S p h q := by
  rw [continuation,unordered]

theorem ambiguity {p h : A} (e : S.B p h = true) :
    possible S p h h ∧ possible S p h (S.add p h) ∧ h ≠ S.add p h := by
  refine ⟨(immediate _ _ _ _).mpr ⟨e,.inl rfl⟩,
    (immediate _ _ _ _).mpr ⟨e,.inr rfl⟩,?_⟩
  intro x
  have g := S.law h p h
  rw [← x,S.alt,S.sym h p,e] at g
  contradiction

theorem again {p h q : A} (v : viable S p h q) :
    (S.add p q, S.add h q) = (h,p) ∧ ∀ r, viable S h p r ↔ r = q := by
  obtain ⟨e,rfl⟩ := (continuation _ _ _ _).mp v
  refine ⟨exchange _ _ _,?_⟩
  intro r
  rw [continuation,comm S h p,S.sym h p,e]; simp

theorem no_event {p h : A} (e : S.B p h = true) :
    ∃ happens : A → A → A → Prop,
      (∀ a b c, happens a b c → viable S a b c) ∧
      (∃ q, viable S p h q) ∧ ∀ q, ¬ happens p h q :=
  ⟨fun _ _ _ => False,fun _ _ _ f => f.elim,
    ⟨_,(continuation _ _ _ _).mpr ⟨e,rfl⟩⟩, fun _ f => f⟩
end Next
#print axioms Next.unordered
#print axioms Next.equivalent
#print axioms Next.ambiguity
#print axioms Next.again
#print axioms Next.no_event

namespace Next
open Boundary
variable {A : Type} (S : Space A)

def unnamed (p h q : A) := (∃ t, S.B q t = true) ∧
    ∀ f, symmetry S f → (f p = p ∧ f h = h) ∨ (f p = h ∧ f h = p) → f q = q

theorem role_free {p h : A} (e : S.B p h = true) (q : A) :
    unnamed S p h q ↔ q = S.add p h := by
  constructor
  · rintro ⟨⟨t,hit⟩,k⟩
    have sw : Boundary.flip S (S.add p h) p = h ∧ Boundary.flip S (S.add p h) h = p := by
      constructor
      · simp [Boundary.flip,S.law,S.alt,e,undo]
      · rw [comm S p h]; simp [Boundary.flip,S.law,S.alt,(S.sym h p).trans e,undo]
    have w := k _ (is_sym S _) (.inr sw)
    have u : S.B p q = S.B h q := by
      have g := (is_sym S (S.add p h)).2 p q
      rw [sw.1,w] at g; exact g.symm
    cases a : S.B p q with
    | true => exact ((unordered S p h q).mp ⟨a,k⟩).2
    | false =>
      have qp := (S.sym q p).trans a
      have qh := (S.sym q h).trans (u.symm.trans a)
      have hp := (S.sym h p).trans e
      have fix : fixed S p h q := fun _ i j l => k _ i (.inl ⟨j,l⟩)
      have b : S.B q (component S p h t) = false := by
        apply orth S fix <;> cases i : S.B p t <;> cases j : S.B h t <;>
          simp [component,i,j,S.law,S.alt,e,hp]
      cases i : S.B p t <;> cases j : S.B h t <;>
        simp [component,i,j,S.law,qp,qh,hit] at b
  · rintro rfl
    have g := (unordered S p h _).mpr ⟨e,rfl⟩
    exact ⟨⟨p,(S.sym _ _).trans g.1⟩,g.2⟩
end Next
#print axioms Next.role_free
