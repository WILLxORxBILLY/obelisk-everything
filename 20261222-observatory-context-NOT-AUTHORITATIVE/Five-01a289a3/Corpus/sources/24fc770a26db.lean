import ChartDef
open Finset QB QB.Space
open scoped Classical
noncomputable section
namespace Orbit
variable {V W : Type} {q : ℤ}
theorem leftB (A : Space V) (x y z : V) : A.b (A.add x y) z = A.b x z * A.b y z := by
  rw [A.sym,A.mul,A.sym z x,A.sym z y]
theorem interchange (A : Space V) (x y z : V) : A.add x (A.add y z) = A.add y (A.add x z) := by
  rw [← A.assoc,A.comm x y,A.assoc]
theorem inject (A : Space V) (x : V) : Function.Injective (A.add x) := by
  intro y z h
  simpa only [A.cancel] using congrArg (A.add x) h
theorem mix (A : Space V) (x y z t : V) :
    A.add (A.add x y) (A.add z t) = A.add (A.add x z) (A.add y t) := by
  rw [A.assoc,interchange A y z,A.assoc]
theorem join (A : Space V) (x y z : V) :
    A.add (A.add x y) (A.add y z) = A.add x z := by rw [A.assoc,A.cancel]

namespace Chart
variable [Fintype V]
variable (C : Chart V q)
def O (x : V) := C.A.ins C.h C.g x = 1 ∧ x ≠ C.e
def E (x : V) := C.g x = 1 ∧ ∀ p, C.O p → C.A.b p x = -1
def base (x : V) := C.E x ∧ C.A.b C.e x = 1
def U (x : V) := C.base x ∧ C.h x = 1
def tri (x y z : V) := C.A.b x y = -1 ∧ C.h x = 1 ∧ C.h y = 1 ∧ C.h z = 1 ∧ C.A.add x y = z
def all (x : V) := ∀ p, C.O p → ∃ z, C.tri p x z
theorem oa : C.O C.a := (C.f.flat _).mpr ⟨_,C.f.zero,.inl (C.A.zero _).symm⟩
theorem ob : C.O C.b := (C.f.flat _).mpr ⟨_,C.f.zero,.inr (.inl (C.A.zero _).symm)⟩
theorem bitsO {p : V} (hp : C.O p) : C.h p = 1 ∧ C.g p = -1 := by
  have w := hp.1
  simp [ins] at w
  exact w.2
theorem step {p s : V} (hp : C.O p) (hs : s ∈ C.S) : C.O (C.A.add p s) := by
  obtain ⟨t,ht,k⟩ := (C.f.flat _).mp hp
  refine (C.f.flat _).mpr ⟨_,C.f.add _ _ ht hs,?_⟩
  rcases k with rfl|rfl|rfl|rfl <;> simp only [C.A.assoc] <;> tauto
theorem diff {p p' : V} (hp : C.O p) (hp' : C.O p')
    (a : C.A.b C.a p = C.A.b C.a p') (e : C.A.b C.e p = C.A.b C.e p') :
    C.A.add p p' ∈ C.S := by
  obtain ⟨s,hs,i⟩ := (C.f.flat _).mp hp
  obtain ⟨t,ht,k⟩ := (C.f.flat _).mp hp'
  have l (u : V) (hu : u ∈ C.S) : C.A.b C.a u = 1 ∧ C.A.b C.e u = 1 :=
    ⟨(C.A.sym _ _).trans (C.f.sa u hu),(C.A.sym _ _).trans (C.f.se u hu)⟩
  have m (x y z : V) : C.A.add (C.A.add x y) (C.A.add x z) = C.A.add y z := by
    rw [C.A.comm x y,join]
  rcases i with rfl|rfl|rfl|rfl <;> rcases k with rfl|rfl|rfl|rfl <;>
    simp [C.A.mul,C.f.ab,C.f.ea,C.f.eb,C.f.aj,C.f.ej,C.A.alt,
      (l _ hs).1,(l _ hs).2,(l _ ht).1,(l _ ht).2,m,C.f.add _ _ hs ht] at a e ⊢
theorem sheet (x : V) : C.base x ↔ ∃ i, C.A.add (C.r i) x ∈ C.S := by
  constructor
  · rintro ⟨⟨gx,k⟩,ex⟩
    have a := k _ C.oa
    apply C.cover _ gx a (k _ C.ob) ex
    · have v := k (C.A.add C.a (C.A.add C.j C.A.z)) ((C.f.flat _).mpr
        ⟨_,C.f.zero,.inr (.inr (.inl rfl))⟩)
      rw [C.A.zero,leftB,a] at v
      omega
    · intro s hs
      have v := k _ (C.step C.oa hs)
      rw [leftB,a] at v
      omega
  · rintro ⟨i,hi⟩
    generalize hy : C.A.add (C.r i) x = y at hi
    have xy : x = C.A.add (C.r i) y := by rw [←hy,C.A.cancel]
    rw [xy]
    have sr := C.rs i y hi
    refine ⟨⟨?_,?_⟩,?_⟩
    · rw [C.c.base.2.2.1,C.rg,C.f.gs _ hi,C.A.sym,sr]; decide
    · intro p hp
      obtain ⟨t,ht,k⟩ := (C.f.flat _).mp hp
      have l := (C.A.sym _ _).trans (C.f.sa y hi)
      have u := (C.A.sym _ _).trans (C.f.sb y hi)
      have v := (C.A.sym _ _).trans (C.f.sj y hi)
      rcases k with rfl|rfl|rfl|rfl <;>
        simp [leftB,C.A.mul,l,u,v,C.ra,C.rb,C.rj,C.rs _ _ ht,C.f.ss _ _ ht hi]
    · rw [C.A.mul,C.re,C.A.sym,C.f.se _ hi,one_mul]
theorem root (i : Fin 3) : C.base (C.r i) :=
  (C.sheet _).mpr ⟨i,by rw [C.A.double]; exact C.f.zero⟩
theorem slide {x s : V} (hx : C.base x) (hs : s ∈ C.S) : C.base (C.A.add x s) := by
  obtain ⟨i,hi⟩ := (C.sheet _).mp hx
  exact (C.sheet _).mpr ⟨i,by rw [←C.A.assoc]; exact C.f.add _ _ hi hs⟩
theorem separate {i k : Fin 3} (h : C.A.add (C.r i) (C.r k) ∈ C.S) : i = k := by
  by_contra ne
  have v := C.rs i _ h
  rw [leftB,C.A.alt,C.A.sym,C.rr _ _ ne] at v
  contradiction
theorem baseCard : (univ.filter C.base).card = 3*C.S.card := by
  rw [← card_fin 3,← card_product]
  symm
  apply card_bij (fun t _ => C.A.add (C.r t.1) t.2)
  · exact fun t ht => mem_filter.mpr ⟨mem_univ _,C.slide (C.root _) (mem_product.mp ht).2⟩
  · rintro ⟨i,s⟩ h ⟨j,t⟩ k l
    change C.A.add (C.r i) s = C.A.add (C.r j) t at l
    have u : i = j := by
      apply C.separate
      have v := congrArg (C.A.add (C.r i)) l
      rw [C.A.cancel,←C.A.assoc] at v
      have w := C.f.add s t (mem_product.mp h).2 (mem_product.mp k).2
      rwa [v,C.A.comm _ t,C.A.rcan] at w
    subst j
    rw [inject _ _ l]
  · intro x hx
    obtain ⟨i,hi⟩ := (C.sheet _).mp (mem_filter.mp hx).2
    exact ⟨(i,_),mem_product.mpr ⟨mem_univ _,hi⟩,C.A.cancel _ _⟩
