import F22Enacted
set_option autoImplicit false

namespace Persistence
open Enacted
variable {V : Type} {add : V → V → V} {B : V → V → Bool} {all : List V} {zero : V}

def live (B : V → V → Bool) (h : List (V × V)) := ∀ p ∈ h, B p.1 p.2 = true
def made (add : V → V → V) (h : List (V × V)) := h.map (fun p => add p.2 p.1)
def nz (zero : V) (l : List V) := ∀ x ∈ l, x ≠ zero
def hits (B : V → V → Bool) (l Y : List V) := ∀ x ∈ l, ∃ y ∈ Y, B x y = true
def margin (B : V → V → Bool) (l : List V) (y : V) : Int :=
  (others B l y : Int) - silents B l y
def total (B : V → V → Bool) (l p : List V) := (p.map (margin B l)).sum

theorem effect (h : List (V × V)) (ok : live B h) (R : List V) :
    h.foldl (perform add B) R = R ++ made add h := by
  induction h generalizing R with
  | nil => simp [made]
  | cons a h ih =>
    have e := ok a (by simp)
    rw [List.foldl_cons, ih (fun p hp => ok p (by simp [hp]))]
    simp [perform,e,made]

theorem answer (W : World add B all zero) {h : List (V × V)} (ok : live B h)
    {y : V} (hy : y ≠ zero) :
    Q add B all h y = true ↔ 0 < margin B (made add h) y := by
  have t := tie W y hy
  unfold Q Q.R_len after margin
  rw [effect h ok, decide_eq_true_iff, len (B := B) _ y, others_app, silents_app]
  omega

theorem product (W : World add B all zero) (h0 : ∀ s, B s zero = false)
    {h : List (V × V)} (ok : live B h) : nz zero (made add h) := by
  intro x hx
  obtain ⟨p,hp,rfl⟩ := List.mem_map.mp hx
  have a : B p.1 (add p.2 p.1) = true := by rw [W.addR, W.silent, ok p hp]; rfl
  intro e
  rw [e,h0] at a
  contradiction

theorem realize (W : World add B all zero) {l : List V} (n : nz zero l) :
    ∃ h, live B h ∧ made add h = l := by
  induction l with
  | nil => exact ⟨[], by simp [live], rfl⟩
  | cons x l ih =>
    obtain ⟨h,ok,e⟩ := ih fun z hz => n z (by simp [hz])
    have hx := n x (by simp)
    obtain ⟨u,_,hu⟩ := W.tell zero x hx hx
    refine ⟨(u, add x u) :: h, ?_, ?_⟩
    · intro p hp
      rcases List.mem_cons.mp hp with rfl | hp
      · simp [W.addR, W.silent, hu]
      · exact ok p hp
    · simp [made] at e ⊢
      simp [W.back, e]

theorem mem_added (W : World add B all zero) (y x : V) :
    x ∈ added add B all y ↔ B x y = true := by
  constructor
  · intro hx
    obtain ⟨s,hs,rfl⟩ := List.mem_map.mp hx
    rw [addL W, W.silent, W.sym s y, (List.mem_filter.mp hs).2]; rfl
  · intro h
    refine List.mem_map.mpr ⟨add x y, List.mem_filter.mpr ⟨W.full _, ?_⟩, W.back x y⟩
    rw [W.addR,W.silent,W.sym y x,h]; rfl

theorem row (W : World add B all zero) (x : V) (l p : List V) :
    total B (x :: l) p = margin B p x + total B l p := by
  induction p with
  | nil => simp [total,margin,others,silents]
  | cons y p ih =>
    unfold total at *
    simp only [List.map_cons,List.sum_cons,ih]
    simp only [margin,others,silents,List.countP_cons,W.sym y x]
    cases B x y <;> simp <;> omega

theorem positive (W : World add B all zero) {l : List V} (n : nz zero l)
    (x : V) (hx : x ≠ zero) :
    0 ≤ total B l (added add B all x) ∧
    (x ∈ l → 0 < total B l (added add B all x)) := by
  induction l with
  | nil =>
    have aux : ∀ p : List V, total B [] p = 0 := by
      intro p; induction p with
      | nil => rfl
      | cons y p ih => unfold total at *; simp [ih,margin,others,silents]
    simp [aux]
  | cons z l ih =>
    have t := ih fun w hw => n w (by simp [hw])
    rw [row W]
    by_cases e : z = x
    · subst z
      have b := (balance W x hx [x]).2.mp (by simp)
      simp only [List.flatMap_cons,List.flatMap_nil,List.append_nil] at b
      unfold margin
      omega
    · have b := added_other W x z e (n z (by simp))
      simp [margin,b,Ne.symm e,t.1,t.2]
      exact t.2

theorem witness {l p : List V} (pos : 0 < total B l p) :
    ∃ y ∈ p, 0 < margin B l y := by
  induction p with
  | nil => simp [total] at pos
  | cons y p ih =>
    by_cases e : 0 < margin B l y
    · exact ⟨y, by simp, e⟩
    · have a : total B l (y :: p) = margin B l y + total B l p := by simp [total]
      obtain ⟨z,hz,b⟩ := ih (by omega)
      exact ⟨z,by simp [hz],b⟩

/-- Use a new batch per old occurrence so that even repetitions fit. -/
theorem fill (W : World add B all zero) {l Y : List V} (c : hits B l Y) :
    ∃ r s : List V, (l ++ r).Perm (s.flatMap (added add B all)) ∧
      ∀ y, y ∈ s ↔ y ∈ Y := by
  induction l with
  | nil => exact ⟨Y.flatMap (added add B all), Y, by simp, fun _ => Iff.rfl⟩
  | cons x l ih =>
    obtain ⟨y,hy,h⟩ := c x (by simp)
    obtain ⟨u,v,d⟩ := List.append_of_mem ((mem_added W y x).mpr h)
    obtain ⟨r,s,p,f⟩ := ih fun z hz => c z (by simp [hz])
    refine ⟨r ++ (u ++ v),s ++ [y],?_,?_⟩
    · have q : (x :: (u ++ v)).Perm (added add B all y) := d.symm ▸ List.perm_middle.symm
      have t := List.perm_middle.symm.trans (p.append q)
      simpa [List.flatMap_append] using t
    · intro z
      simp only [List.mem_append, List.mem_singleton, f]
      exact ⟨fun a => a.elim id (fun e => e.symm ▸ hy),Or.inl⟩

def shows (add : V → V → V) (B : V → V → Bool) (all : List V)
    (h : List (V × V)) (Y : List V) := ∀ y, Q add B all h y = true ↔ y ∈ Y

theorem necessary (W : World add B all zero) (h0 : ∀ s, B s zero = false)
    {h : List (V × V)} (ok : live B h) {Y : List V} (e : shows add B all h Y) :
    hits B (made add h) Y := by
  intro x hx
  have n := product W h0 ok
  obtain ⟨y,hy,m⟩ := witness ((positive W n x (n x hx)).2 hx)
  have b := (mem_added W x y).mp hy
  rw [W.sym] at b
  have ne : y ≠ zero := by intro k; rw [k,h0] at b; contradiction
  exact ⟨y,(e y).mp ((answer W ok ne).mpr m),b⟩

theorem reachable (W : World add B all zero) (h0 : ∀ s, B s zero = false)
    {h : List (V × V)} (ok : live B h) {Y : List V} (n : nz zero Y) :
    (∃ k, live B k ∧ shows add B all (h ++ k) Y) ↔ hits B (made add h) Y := by
  have join : ∀ k, live B k → live B (h ++ k) :=
    fun k a p hp => (List.mem_append.mp hp).elim (ok p) (a p)
  constructor
  · rintro ⟨k,a,e⟩ x hx
    exact necessary W h0 (join k a) e x (by simp [made] at hx ⊢; exact Or.inl hx)
  · intro c
    obtain ⟨r,s,p,f⟩ := fill W c
    have nr : nz zero r := by
      intro x hx
      obtain ⟨y,_,hy⟩ := List.mem_flatMap.mp (p.mem_iff.mp (List.mem_append.mpr (Or.inr hx)))
      have b := (mem_added W y x).mp hy
      intro eq
      rw [eq,W.sym,h0] at b
      contradiction
    obtain ⟨k,a,d⟩ := realize W nr
    refine ⟨k,a,fun y => ?_⟩
    by_cases ne : y = zero
    · subst y
      have no : zero ∉ Y := fun hy => n zero hy rfl
      simp [nothing_no h0,no]
    · have perm : (made add (h ++ k)).Perm (s.flatMap (added add B all)) := by
        rw [← d] at p
        simpa [made] using p
      rw [answer W (join k a) ne, ← f y, (balance W y ne s).2]
      unfold margin others silents
      rw [perm.countP_eq (fun x => B x y),perm.countP_eq (fun x => !B x y)]
      omega

#print axioms reachable


/-- A test target containing every nonzero probe silent to x. -/
noncomputable def mask (B : V → V → Bool) (all : List V) (zero x : V) : List V := by
  classical
  exact all.filter (fun y => decide (y ≠ zero) && !B y x)

theorem recover (W : World add B all zero) (h0 : ∀ s, B s zero = false)
    {h : List (V × V)} (ok : live B h) (x : V) :
    (∃ k, live B k ∧ shows add B all (h ++ k) (mask B all zero x)) ↔
    x ∉ made add h := by
  have mem : ∀ y, y ∈ mask B all zero x ↔ y ≠ zero ∧ B y x = false := by
    intro y
    simp [mask,W.full y]
  rw [reachable W h0 ok (fun y hy => ((mem y).mp hy).1)]
  constructor
  · intro c hx
    obtain ⟨y,hy,b⟩ := c x hx
    rw [W.sym, ((mem y).mp hy).2] at b
    contradiction
  · intro no z hz
    have ne : z ≠ x := fun e => no (e ▸ hz)
    obtain ⟨u,a,b⟩ := W.tell x z ne (product W h0 ok z hz)
    rw [W.sym] at b
    have nu : u ≠ zero := by intro e; rw [e,h0] at b; contradiction
    exact ⟨u,(mem u).mpr ⟨nu,a⟩,b⟩

theorem detect (W : World add B all zero) (h0 : ∀ s, B s zero = false)
    {h : List (V × V)} (ok : live B h) :
    (∃ y, Q add B all h y = true) ↔ h ≠ [] := by
  constructor
  · rintro ⟨y,hy⟩ rfl
    by_cases ne : y = zero
    · subst y; rw [nothing_no h0] at hy; contradiction
    · have t := (answer W ok ne).mp hy
      simp [margin,made,others,silents] at t
  · intro ne
    have n := product W h0 ok
    obtain ⟨x,hx⟩ := List.exists_mem_of_ne_nil _ (show made add h ≠ [] by simp [made,ne])
    obtain ⟨y,hy,m⟩ := witness ((positive W n x (n x hx)).2 hx)
    have b := (mem_added W x y).mp hy
    have ny : y ≠ zero := by intro e; rw [e,W.sym,h0] at b; contradiction
    exact ⟨y,(answer W ok ny).mpr m⟩

#print axioms recover
#print axioms detect
end Persistence

namespace Persistence
open Enacted
variable {V : Type} {add : V → V → V} {B : V → V → Bool} {all : List V} {zero : V}

/-- Even along an infinite history, two distinct singleton displays cannot occur. -/
theorem exclusive (W : World add B all zero) (h0 : ∀ s, B s zero = false)
    {h k : List (V × V)} (ok : live B h) (a : live B k)
    {x y : V} (ny : y ≠ zero)
    (first : shows add B all h [x]) (later : shows add B all (h ++ k) [y]) :
    x = y := by
  have ne := (detect W h0 ok).mp ⟨x,(first x).mpr (by simp)⟩
  have c := (reachable W h0 ok (Y := [y]) (by simpa [nz] using ny)).mp ⟨k,a,later⟩
  have s : silents B (made add h) y = 0 := by
    unfold silents
    rw [List.countP_eq_zero]
    intro z hz
    obtain ⟨w,hw,b⟩ := c z hz
    simp only [List.mem_singleton] at hw
    subst w
    simp [b]
  have l := len (B := B) (made add h) y
  have p : 0 < (made add h).length := by cases h <;> simp [made] at ne ⊢
  have yes := (answer W ok ny).mpr (by unfold margin; omega)
  exact (List.mem_singleton.mp ((first y).mp yes)).symm
#print axioms exclusive
end Persistence
