import OrbitRigidity
open QB QB.Space
namespace Orbit.Chart
variable {V W : Type} [Fintype V] [Fintype W] {q : ℤ}
variable (C : Chart V q)

/-- Translation by j toggles the two matching subcosets of each ordinary half. -/
theorem cutShiftJ {p : V} (hp : C.O p) : C.O (C.A.add C.j p) := by
  obtain ⟨s,hs,k⟩ := (C.f.flat _).mp hp
  refine (C.f.flat _).mpr ⟨s,hs,?_⟩
  rcases k with rfl|rfl|rfl|rfl <;> rw [interchange]
  · exact .inr (.inr (.inl rfl))
  · exact .inr (.inr (.inr rfl))
  · rw [C.A.cancel]; exact .inl rfl
  · rw [C.A.cancel]; exact .inr (.inl rfl)

theorem cutShiftAB {p : V} (hp : C.O p) : C.O (C.A.add (C.A.add C.a C.b) p) := by
  obtain ⟨s,hs,k⟩ := (C.f.flat _).mp hp
  refine (C.f.flat _).mpr ⟨s,hs,?_⟩
  rcases k with rfl|rfl|rfl|rfl
  · rw [C.A.comm C.a C.b,join]; exact .inr (.inl rfl)
  · rw [join]; exact .inl rfl
  · rw [C.A.comm C.a C.b,join]; exact .inr (.inr (.inr rfl))
  · rw [join]; exact .inr (.inr (.inl rfl))

theorem cutShift {p x : V} (hp : C.O p) (hx : C.O x) :
    C.O (C.A.add (C.A.add C.a p) x) := by
  obtain ⟨s,hs,k⟩ := (C.f.flat _).mp hp
  have z := C.step hx hs
  have j : C.O (C.A.add (C.A.add C.j s) x) := by
    rw [C.A.assoc,C.A.comm s x]
    exact C.cutShiftJ z
  rcases k with rfl|rfl|rfl|rfl
  · rw [C.A.cancel,C.A.comm]; exact z
  · rw [←C.A.assoc C.a C.b,C.A.assoc,C.A.comm s x]; exact C.cutShiftAB z
  · rw [C.A.cancel]; exact j
  · rw [←C.A.assoc C.a C.b,C.A.assoc]; exact C.cutShiftAB j

theorem cutTriple {p t x : V} (hp : C.O p) (ht : C.O t) (hx : C.O x) :
    C.O (C.A.add (C.A.add p t) x) := by
  have k := C.cutShift hp (C.cutShift ht hx)
  rwa [←C.A.assoc,C.A.comm C.a p,join] at k

theorem cutPair {p : V} (hp : C.O p) :
    C.A.b p C.j = 1 ∧ C.A.b p (C.A.add C.a C.b) = -1 := by
  obtain ⟨s,hs,k⟩ := (C.f.flat _).mp hp
  have ba := (C.A.sym _ _).trans C.f.ab
  have ja := (C.A.sym _ _).trans C.f.aj
  have jb := (C.A.sym _ _).trans C.f.bj
  rcases k with rfl|rfl|rfl|rfl <;>
    simp [leftB,C.A.mul,C.A.alt,C.f.aj,C.f.bj,C.f.ab,ba,ja,jb,
      C.f.sj _ hs,C.f.sa _ hs,C.f.sb _ hs]

theorem cutSign {x p : V} (h : C.A.Full C.h p x = 1) : C.A.b p x = -1 := by
  simp [Full,line,allBit] at h
  exact h.1

theorem cutFull {x p : V} (hp : C.O p) (h : C.A.Full C.h p x = 1)
    (k : ∀ t, C.O t → C.A.b t x = -1) : ∀ t, C.O t → C.A.Full C.h t x = 1 := by
  simp [Full,line,allBit] at h
  have gx := (C.c.base.2.1 x).resolve_right (fun ng => by
    have n := C.A.distinct h.1
    have g : C.g (C.A.add p x) = -1 := by
      rw [C.c.base.2.2.1,(C.bitsO hp).2,ng,h.1]; decide
    exact C.c.noInternal _ _ hp.1 h.1 ⟨by simp [ins,n.2.2.2.2.1,h.2.2.1,ng],
      by simp [ins,n.2.2.2.2.2,h.2.2.2,g]⟩)
  have hx : C.E x := ⟨gx,k⟩
  have u : C.U x := ⟨⟨hx,(C.A.unit _ _).resolve_right (fun d => by
    have y := C.saturation hx d
    have z := h.2.2.1
    omega)⟩,h.2.2.1⟩
  intro t ht
  obtain ⟨a,b,c,d,_⟩ := C.partner u ht
  simp [Full,line,allBit,a,b,c,d]

/-- Two proper complementary neighborhoods of ordinary vertices are necessarily
the complete contact cuts. Truncation by deletions cannot fake a partition. -/
theorem cutExact {u v : V}
    (partition : ∀ p, C.O p → (C.A.Full C.h p u = 1 ↔ C.A.Full C.h p v ≠ 1))
    (hit : ∃ p, C.O p ∧ C.A.Full C.h p u = 1)
    (miss : ∃ p, C.O p ∧ C.A.Full C.h p v = 1) :
    ∀ p, C.O p → (C.A.Full C.h p u = 1 ↔ C.A.b p u = -1) := by
  obtain ⟨p,hp,pu⟩ := hit
  obtain ⟨r,hr,rv⟩ := miss
  have free (x : V) (hx : C.O x) : C.A.b x u = -1 ∨ C.A.b x v = -1 := by
    by_cases t : C.A.Full C.h x v = 1
    · exact .inr (C.cutSign t)
    exact .inl (C.cutSign ((partition x hx).mpr t))
  obtain ⟨i,hi,iu⟩ : ∃ i, C.O i ∧ C.A.b i u = 1 := by
    by_contra! no
    have w := C.cutFull hp pu (fun t ht => (C.A.unit _ _).resolve_left (no t ht))
    exact (partition r hr).mp (w _ hr) rv
  obtain ⟨j,hj,jv⟩ : ∃ j, C.O j ∧ C.A.b j v = 1 := by
    by_contra! no
    have w := C.cutFull hr rv (fun t ht => (C.A.unit _ _).resolve_left (no t ht))
    exact (partition p hp).mp pu (w _ hp)
  have iv := (free i hi).resolve_left (by omega)
  have ju := (free j hj).resolve_right (by omega)
  intro t ht
  refine ⟨fun h => C.cutSign h,fun h => (partition t ht).mpr (fun e => ?_)⟩
  have z := free _ (C.cutTriple hi hj ht)
  simp [leftB,iu,jv,iv,ju,h,C.cutSign e] at z

theorem cutKept {x : V} (j : C.A.b C.j x = -1) (g : C.g x = 1) : C.h x = 1 := by
  refine (C.hu _).resolve_right (fun v => ?_)
  have k := (C.deleted (x := x) (by simp [del,v,g])).2
  have w := k _ (C.cutShiftJ C.oa)
  rw [leftB,j,k _ C.oa] at w
  contradiction

/-- A test nontrivial on j is represented exactly by an observed neighborhood.
Adding j changes its quadratic sign but preserves all its ordinary responses. -/
theorem cutTest {y : V} (j : C.A.b C.j y = -1) :
    ∃ u, ∀ p, C.O p → (C.A.Full C.h p u = 1 ↔ C.A.b p y = -1) := by
  obtain ⟨u,gu,ju,t⟩ : ∃ u, C.g u = 1 ∧ C.A.b C.j u = -1 ∧
      ∀ p, C.O p → C.A.b p u = C.A.b p y := by
    rcases C.c.base.2.1 y with k|k
    · exact ⟨y,k,j,fun _ _ => rfl⟩
    refine ⟨C.A.add C.j y,?_,by rw [C.A.radd,j],?_⟩
    · rw [C.c.base.2.2.1,C.f.gj,k,j]; decide
    intro p hp
    rw [C.A.mul,(C.cutPair hp).1,one_mul]
  refine ⟨u,?_⟩
  intro p hp
  rw [←t _ hp]
  refine ⟨fun h => C.cutSign h,fun h => ?_⟩
  have a : C.A.b C.j (C.A.add p u) = -1 := by
    rw [C.A.mul,C.A.sym C.j p,(C.cutPair hp).1,ju,one_mul]
  have b : C.g (C.A.add p u) = 1 := by
    rw [C.c.base.2.2.1,(C.bitsO hp).2,gu,h]; decide
  simp [Full,line,allBit,h,(C.bitsO hp).1,C.cutKept ju gu,C.cutKept a b]

theorem cutHits {y : V} (j : C.A.b C.j y = -1) :
    (∃ p, C.O p ∧ C.A.b p y = -1) ∧ (∃ r, C.O r ∧ C.A.b r y = 1) := by
  rcases C.A.unit C.a y with i|i
  · exact ⟨⟨_,C.cutShiftJ C.oa,by rw [leftB,j,i,mul_one]⟩,⟨_,C.oa,i⟩⟩
  exact ⟨⟨_,C.oa,i⟩,⟨_,C.cutShiftJ C.oa,by rw [leftB,j,i]; decide⟩⟩

variable (D : Chart W q) (F : V ≃ W)
theorem pullCut (edge : ∀ x y, C.A.Full C.h x y = D.A.Full D.h (F x) (F y))
    (ord : ∀ p, C.O p ↔ D.O (F p)) {y : W} (j : D.A.b D.j y = -1) :
    ∃ x, ∀ p, C.O p → C.A.b p x = D.A.b (F p) y := by
  let c := D.A.add D.a D.b
  have k : D.A.b D.j (D.A.add y c) = -1 := by
    unfold c
    rw [D.A.mul,j,D.A.mul,D.A.sym D.j D.a,D.A.sym D.j D.b,D.f.aj,D.f.bj]; decide
  obtain ⟨u,U⟩ := D.cutTest j
  obtain ⟨v,V'⟩ := D.cutTest k
  obtain ⟨r,rfl⟩ := F.surjective u
  obtain ⟨s,rfl⟩ := F.surjective v
  have l (p : V) (hp : C.O p) : C.A.Full C.h p r = 1 ↔ D.A.b (F p) y = -1 := by
    rw [edge,U _ ((ord _).mp hp)]
  have m (p : V) (hp : C.O p) : C.A.Full C.h p s = 1 ↔ D.A.b (F p) y = 1 := by
    have o := (ord _).mp hp
    rw [edge,V' _ o,D.A.mul]
    unfold c
    rw [(D.cutPair o).2]
    omega
  have e (p : V) (hp : C.O p) : C.A.Full C.h p r = 1 ↔ C.A.Full C.h p s ≠ 1 := by
    rw [l _ hp,ne_eq,m _ hp]
    rcases D.A.unit (F p) y with i|i <;> omega
  obtain ⟨⟨a,ha,i⟩,⟨b,hb,t⟩⟩ := D.cutHits j
  obtain ⟨p,rfl⟩ := F.surjective a
  obtain ⟨w,rfl⟩ := F.surjective b
  have hp := (ord _).mpr ha
  have hw := (ord _).mpr hb
  have d := C.cutExact e ⟨_,hp,(l _ hp).mpr i⟩ ⟨_,hw,(m _ hw).mpr t⟩
  refine ⟨r,fun x hx => ?_⟩
  have f := (d x hx).symm.trans (l x hx)
  rcases C.A.unit x r with i|i <;> rcases D.A.unit (F x) y with n|n <;> omega

/-- Characters nontrivial at j distinguish every two distinct ambient vectors. -/
theorem cutsSeparate (x y : V) (eq : ∀ t, C.A.b C.j t = -1 → C.A.b x t = C.A.b y t) :
    x = y := by
  by_contra ne
  have nz : C.A.add x y ≠ C.A.z := by
    intro h
    have u := C.A.cancel x y
    rw [h,C.A.zero] at u
    exact ne u
  obtain ⟨t,w⟩ := C.A.nondeg _ nz
  rw [leftB] at w
  have h : C.A.b x t ≠ C.A.b y t := by
    intro k
    rw [k] at w
    rcases C.A.unit y t with i|i <;> rw [i] at w <;> contradiction
  rcases C.A.unit C.j t with j|j
  · have a := eq C.e ((C.A.sym _ _).trans C.f.ej)
    have v := eq (C.A.add C.e t) (by rw [C.A.mul,C.A.sym C.j C.e,C.f.ej,j,mul_one])
    rw [C.A.mul,C.A.mul,a] at v
    rcases C.A.unit y C.e with i|i <;> rw [i] at v <;> omega
  exact h (eq t j)

/-- Every isomorphism of the projected pair graph acts affinely on the ordinary
addition flat. No preservation of third labels appears among the hypotheses. -/
theorem affineShadow (edge : ∀ x y, C.A.Full C.h x y = D.A.Full D.h (F x) (F y))
    (ord : ∀ p, C.O p ↔ D.O (F p)) (x y z w : V)
    (hx : C.O x) (hy : C.O y) (hz : C.O z) (hw : C.O w)
    (eq : C.A.add x y = C.A.add z w) :
    D.A.add (F x) (F y) = D.A.add (F z) (F w) := by
  apply D.cutsSeparate
  intro t jt
  obtain ⟨u,h⟩ := C.pullCut D F edge ord jt
  rw [leftB,leftB,←h _ hx,←h _ hy,←h _ hz,←h _ hw,←leftB,←leftB,eq]

end Orbit.Chart
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Orbit.Chart.cutShiftJ
#print axioms Orbit.Chart.cutShiftAB
#print axioms Orbit.Chart.cutShift
#print axioms Orbit.Chart.cutTriple
#print axioms Orbit.Chart.cutPair
#print axioms Orbit.Chart.cutSign
#print axioms Orbit.Chart.cutFull
#print axioms Orbit.Chart.cutExact
#print axioms Orbit.Chart.cutKept
#print axioms Orbit.Chart.cutTest
#print axioms Orbit.Chart.cutHits
#print axioms Orbit.Chart.pullCut
#print axioms Orbit.Chart.cutsSeparate
#print axioms Orbit.Chart.affineShadow
