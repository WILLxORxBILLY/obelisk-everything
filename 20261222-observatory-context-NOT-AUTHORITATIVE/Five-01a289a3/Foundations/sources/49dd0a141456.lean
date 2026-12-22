import TransportOrders

/-! A simultaneous pair of operational readings on the same history
and the same decorated boundary. No permutation action, alignment,
bound on joint capacity, choice of working letters or global decoder
is required. Each reading has its own shared binary order observation.
The additional requirement is that one identifies two words the other
can distinguish. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.Privilege
open Joint Return Auxiliary Circuit.Routes
variable {m : Machine} {x : X} {t : Bool} {s z : Send} {c e : Kit} {A : Dec}

def Options (m : Machine) (x : X) (A : Dec) :=
  ∃ c e, Legal A c ∧ Legal A e ∧ CommonBit m x c ∧ CommonBit m x e ∧ Separate c e

theorem zero_cannot (r : Reuse m x) (p : Models c false s) (q : Models e false z)
    (a : CommonBit m x c) (b : CommonBit m x e) (diff : Separate c e) : False := by
  have l := orders r p a
  have u := orders r q b
  have y := (dichotomy p l).2.1.mpr (fun law => Bool.false_ne_true ((branch p l).mp law))
  have w := (dichotomy q u).2.1.mpr (fun law => Bool.false_ne_true ((branch q u).mp law))
  have miss : ∃ i, ¬ persists c i ∧ ¬ persists e i := by
    unfold LoneRepeat One at y w
    by_cases h : ¬ persists c 0 ∧ ¬ persists e 0
    · exact ⟨0,h⟩
    by_cases k : ¬ persists c 1 ∧ ¬ persists e 1
    · exact ⟨1,k⟩
    exact ⟨2,by grind⟩
  obtain ⟨i,f,g⟩ := miss
  obtain ⟨act,desc⟩ := (shares_iff r p).mp a
  exact square m i x (resolve r p q act desc ((shares_iff r q).mp b).2 diff [i,i] []
    (Classical.byContradiction f) (Classical.byContradiction g))

theorem two_projections (r : Reuse m x) (p : Models c true s) (q : Models e true z)
    (a : CommonBit m x c) (b : CommonBit m x e) (diff : Separate c e) :
    m.Test ∧ ∀ y u v, Joint.actual m y u = Joint.actual m y v ↔
      Equivalent c u v ∧ Equivalent e u v := by
  obtain ⟨k,h⟩ := (branch p (orders r p a)).mpr rfl
  obtain ⟨j,g⟩ := (branch q (orders r q b)).mpr rfl
  obtain ⟨u,v,left,right⟩ := diff
  have ne : k ≠ j := fun eq => right ((g _ _).mpr (eq ▸ (h _ _).mp left))
  have identify (l q : Path) : (Equivalent c l q ∧ Equivalent e l q) ↔ home l = home q := by
    rw [h,g]
    exact (by decide +kernel : ∀ k j, k ≠ j → ∀ i l,
      (project k i = project k l ∧ project j i = project j l) ↔ i = l) _ _ ne _ _
  have key (l w) (eq : Joint.actual m x l = Joint.actual m x w) : home l = home w :=
    (identify _ _).mp ⟨((shares_iff r p).mp a).2 _ _ eq,((shares_iff r q).mp b).2 _ _ eq⟩
  have good (i j k : Key) (d : home [i] ≠ home [j,k] ∧ home [i] ≠ home [k,j]) :
      Pass m x i j k := by
    apply (decode _ _ _ _).mpr
    exact ⟨fun eq => d.1 (key [i] [j,k] eq),fun eq => d.2 (key [i] [k,j] eq)⟩
  have ok := test_of_three r ⟨good _ _ _ (by decide),good _ _ _ (by decide),good _ _ _ (by decide)⟩
  exact ⟨ok,fun y l q => (same m ok y l q).trans (identify l q).symm⟩

theorem two_exist (ok : m.Test) (x : X) (tab : Table A H) : Options m x A := by
  obtain ⟨c,l,p⟩ := (realizations (t := true) tab).2 (wired false)
  obtain ⟨e,n,q⟩ := (realizations (t := true) tab).2 (wired true)
  have shared {j : Bool} {kit : Kit} (g : Models kit true (wired j)) : CommonBit m x kit := by
    have a := (sensitive g).mpr (wired_active _ _)
    apply (Joint.exact g ok x a).1.mpr
    exact ⟨j,fun u v => by rw [g,quaternion_words,quaternion_words]⟩
  refine ⟨c,e,l,n,shared p,shared q,[2],[0,1],?_⟩
  rw [p,q]; decide +kernel

theorem forces (f : Bulk) (hf : Blind f) (d : G) (hd : Central d) (oddD : aa d = 1)
    (i : Fin 4) (l : I) (ha : Decorates f d i l A) (r : Reuse m x)
    (lc : Legal A c) (le : Legal A e) (a : CommonBit m x c) (b : CommonBit m x e)
    (diff : Separate c e) :
    m.Regular ∧ Three m x ∧ ¬ Binary m x ∧ Essential m x ∧
    EveryRepeat c ∧ EveryRepeat e ∧ SameLaw c ∧ SameLaw e ∧
    (∀ y u v, Joint.actual m y u = Joint.actual m y v ↔ Equivalent c u v ∧ Equivalent e u v) ∧
    Table A H ∧ Matches f twist ∧ Changes f d i := by
  obtain ⟨t,tab⟩ := available f hf d hd oddD i l ha
  obtain ⟨s,p⟩ := (realizations tab).1 c lc
  obtain ⟨z,q⟩ := (realizations tab).1 e le
  cases t
  · exact False.elim (zero_cannot r p q a b diff)
  · obtain ⟨ok,pair⟩ := two_projections r p q a b diff
    have c1 := (branch p (orders r p a)).mpr rfl
    have c2 := (branch q (orders r q b)).mpr rfl
    obtain ⟨_,tw,ch⟩ := (end_iff f hf d hd oddD i l).2 A ha
    exact ⟨m.regular_iff.mp ok,three_of_test ok x,no_binary ok x,(essential_iff r).mpr ok,
      (dichotomy p (orders r p a)).1.mpr c1,(dichotomy q (orders r q b)).1.mpr c2,
      c1,c2,pair,tab,tw.mp tab,ch.mp tab⟩

theorem options_iff (f : Bulk) (hf : Blind f) (d : G) (hd : Central d) (oddD : aa d = 1)
    (i : Fin 4) (l : I) (ha : Decorates f d i l A) (r : Reuse m x) :
    Options m x A ↔ m.Regular ∧ Matches f twist := by
  constructor
  · rintro ⟨c,e,lc,le,a,b,diff⟩
    obtain ⟨reg,_,_,_,_,_,_,_,_,_,tw,_⟩ := forces f hf d hd oddD i l ha r lc le a b diff
    exact ⟨reg,tw⟩
  · rintro ⟨reg,tw⟩
    exact two_exist (m.regular_iff.mpr reg) x (((end_iff f hf d hd oddD i l).2 A ha).2.1.mpr tw)

#print axioms zero_cannot
#print axioms two_projections
#print axioms two_exist
#print axioms forces
#print axioms options_iff
end TwistStudy.Memory.Privilege
