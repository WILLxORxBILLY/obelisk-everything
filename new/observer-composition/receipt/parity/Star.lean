import Std

/- A determinant-free certificate lower bound for binary alternating laws. -/
namespace Star
set_option autoImplicit false
set_option maxHeartbeats 1200000

abbrev V (I : Type) := I → Bool
abbrev F (I : Type) := V I → Bool
abbrev Law (I : Type) := V I → F I
abbrev Edge (I : Type) := I × I
variable {I : Type}

def plus (x y : V I) : V I := fun i => x i ^^ y i
def lin (f : F I) := ∀ x y, f (plus x y) = (f x ^^ f y)
structure Alt (B : Law I) : Prop where
  sym : ∀ x y, B x y = B y x
  silent : ∀ x, B x x = false
  add : ∀ x, lin (B x)

/-- Nondegeneracy in dual form. On a finite coordinate space, this is
    equivalent to trivial radical. -/
def full (B : Law I) : Prop := ∀ h : F I, lin h → ∃ x, B x = h

noncomputable def good (B : Law I) : Bool := by
  classical
  exact decide (full B)
@[simp] theorem good_iff (B : Law I) : good B = true ↔ full B := by
  classical
  simp [good]

def co (i : I) : F I := fun x => x i
theorem co_lin (i : I) : lin (co i) := by intro _ _; rfl

def shear (g : F I) (a x : V I) : V I :=
  fun i => x i ^^ (g x && a i)

theorem app_shear (f g : F I) (h : lin f) (a x : V I) :
    f (shear g a x) = (f x ^^ (g x && f a)) := by
  cases u : g x
  · have : shear g a x = x := by funext i; simp [shear,u]
    simp [this]
  · have : shear g a x = plus x a := by funext i; simp [shear,u,plus]
    simp [this,h x a]

theorem invol (g : F I) (h : lin g) (a : V I) (hg : g a = false) (x : V I) :
    shear g a (shear g a x) = x := by
  have u : g (shear g a x) = g x := by rw [app_shear g g h]; simp [hg]
  funext i
  change (shear g a x i ^^ (g (shear g a x) && a i)) = x i
  rw [u]
  simp [shear]

theorem pull_lin (g : F I) (h : lin g) (a : V I) (k : F I) (hk : lin k) :
    lin (fun x => k (shear g a x)) := by
  intro x y
  simp only [app_shear k g hk, h x y, hk x y, Bool.and_xor_distrib_right]
  simp [Bool.xor_left_comm]

def wedge (f g : F I) : Law I :=
  fun x y => (f x && g y) ^^ (g x && f y)

def tweak (B : Law I) (f g : F I) : Law I :=
  fun x y => B x y ^^ wedge f g x y

theorem cong (B : Law I) (h : Alt B) (a : V I) (g : F I) :
    tweak B (B a) g = fun x y => B (shear g a x) (shear g a y) := by
  funext x y
  rw [app_shear _ g (h.add _), h.sym (shear g a x) y,
      app_shear _ g (h.add _), h.sym (shear g a x) a,
      app_shear _ g (h.add _), h.silent, h.sym y x, h.sym y a]
  simp [tweak,wedge,Bool.xor_comm,Bool.xor_left_comm,Bool.and_comm]

theorem star (B : Law I) (h : Alt B) (hb : full B) (i : I) (a : V I)
    (ha : B a = co i) (g : F I) (hg : lin g) :
    good (tweak B (co i) g) = !(g a) := by
  have h0 : co i a = false := by rw [← ha, h.silent]
  cases u : g a
  · change good _ = true
    rw [good_iff, ← ha, cong B h]
    intro k hk
    obtain ⟨x,hx⟩ := hb _ (pull_lin g hg a k hk)
    refine ⟨shear g a x, ?_⟩
    funext y
    simp [invol g hg a u, hx]
  · change good _ = false
    apply Bool.eq_false_iff.mpr
    simp only [ne_eq, good_iff]
    intro hf
    obtain ⟨x,hx⟩ := hf g hg
    have w := congrFun hx a
    simp [tweak,wedge,h.sym x a,ha,h0,u] at w

def tog (e : Edge I) (B : Law I) := tweak B (co e.1) (co e.2)
theorem stays {B : Law I} (h : Alt B) (e : Edge I) : Alt (tog e B) := by
  constructor
  · intro x y
    simp [tog,tweak,wedge,Bool.and_comm,h.sym x y,Bool.xor_comm]
  · intro x
    simp [tog,tweak,wedge,h.silent,Bool.and_comm]
  · intro x y z
    simp only [tog,tweak,wedge,co_lin _ y z,h.add x y z,Bool.and_xor_distrib_left]
    simp [Bool.xor_comm,Bool.xor_left_comm]

theorem twice (e : Edge I) (B : Law I) : tog e (tog e B) = B := by
  funext x y
  simp [tog,tweak]

theorem swap (e d : Edge I) (B : Law I) : tog e (tog d B) = tog d (tog e B) := by
  funext x y
  simp [tog,tweak,Bool.xor_comm,Bool.xor_left_comm]

theorem anchored (B : Law I) (h : Alt B) (hb : good B = true) (i j k : I) :
    (good B ^^ good (tog (i,j) B)) =
    (good (tog (i,k) B) ^^ good (tog (i,j) (tog (i,k) B))) := by
  have u := (good_iff _).mp hb
  obtain ⟨a,ha⟩ := u _ (co_lin i)
  let g : F I := fun x => co j x ^^ co k x
  have hg : lin g := by
    intro x y
    simp [g,co,plus,Bool.xor_comm,Bool.xor_left_comm]
  have d : tog (i,j) (tog (i,k) B) = tweak B (co i) g := by
    funext x y
    simp [tog,tweak,wedge,g,Bool.and_xor_distrib_left,Bool.and_xor_distrib_right,
      Bool.xor_comm,Bool.xor_left_comm]
  rw [hb,d,star B h u i a ha g hg]
  change (true ^^ good (tweak B (co i) (co j))) = (good (tweak B (co i) (co k)) ^^ !(g a))
  rw [star B h u i a ha _ (co_lin j), star B h u i a ha _ (co_lin k)]
  unfold g
  cases co j a <;> cases co k a <;> decide

theorem face (B : Law I) (h : Alt B) (i j k : I) :
    (good B ^^ good (tog (i,j) B)) =
    (good (tog (i,k) B) ^^ good (tog (i,j) (tog (i,k) B))) := by
  cases u : good B
  case true => rw [← u]; exact anchored B h u i j k
  cases v : good (tog (i,j) B)
  case true =>
    have q := anchored _ (stays h _) v i j k
    rw [twice,swap (i,k),twice,u,v,Bool.xor_comm (good (tog _ (tog _ B)))] at q
    exact q
  cases w : good (tog (i,k) B)
  case true =>
    have q := anchored _ (stays h _) w i j k
    rw [twice,u,v,w] at q
    exact q.symm
  cases z : good (tog (i,j) (tog (i,k) B))
  case false => rfl
  case true =>
    have q := anchored _ (stays (stays h _) _) z i j k
    rw [twice,swap (i,k),twice,twice,u,v,w,z] at q
    contradiction

abbrev Pred (I : Type) := Law I → Bool

/-- XOR over all subsets of the named edge list. -/
def cube : List (Edge I) → Law I → Pred I → Bool
  | [], B, P => P B
  | e::es, B, P => cube es B P ^^ cube es (tog e B) P

theorem order {es ds : List (Edge I)} (p : es.Perm ds) (B : Law I) (P : Pred I) :
    cube es B P = cube ds B P := by
  induction p generalizing B with
  | nil => rfl
  | cons _ _ ih => simp only [cube,ih]
  | swap e d l =>
    simp only [cube,swap e d]
    simp [Bool.xor_left_comm]
  | trans _ _ h g => rw [h,g]

theorem pair {B : Law I} (h : Alt B) (i j k : I) (es : List (Edge I)) :
    cube ((i,j)::(i,k)::es) B good = false := by
  induction es generalizing B with
  | nil =>
    simp only [cube,swap (i,k) (i,j)]
    have q := face B h i j k
    generalize good B = a, good (tog (i,j) B) = b, good (tog (i,k) B) = c,
      good (tog (i,j) (tog (i,k) B)) = d at *
    cases a <;> cases b <;> cases c <;> cases d <;> simp_all
  | cons e es ih =>
    have p : ((i,j)::(i,k)::e::es).Perm (e::(i,j)::(i,k)::es) :=
      (List.Perm.cons _ (List.Perm.swap _ _ _)).trans (List.Perm.swap _ _ _)
    rw [order p,cube,ih h,ih (stays h _)]
    rfl

def ends (e : Edge I) : List I := [e.1,e.2]

theorem crowd {es : List (Edge I)} (nd : es.Nodup) (hl : ∀ e ∈ es, e.1 ≠ e.2)
    (hc : ∀ e ∈ es, ∀ d ∈ es, e ≠ d → ∀ i ∈ ends e, i ∉ ends d) :
    (es.flatMap ends).Nodup := by
  induction es with
  | nil => simp
  | cons e es ih =>
    obtain ⟨hu,hv⟩ := List.nodup_cons.mp nd
    rw [List.flatMap_cons,List.nodup_append]
    refine ⟨by simp [ends,hl e (by simp)], ih hv ?_ ?_, ?_⟩
    · intro d hd; exact hl d (by simp [hd])
    · intro d hd f hf; exact hc d (by simp [hd]) f (by simp [hf])
    · intro i hi j hj ij
      obtain ⟨d,hd,hm⟩ := List.mem_flatMap.mp hj
      subst j
      exact hc e (by simp) d (by simp [hd]) (by intro p; subst d; contradiction) i hi hm

theorem orient {e : Edge I} {i : I} (h : i ∈ ends e) :
    ∃ j : I, ∀ B, tog e B = tog (i,j) B := by
  simp [ends] at h
  rcases h with rfl | rfl
  · exact ⟨e.2,fun _ => rfl⟩
  · refine ⟨e.1,fun B => ?_⟩
    funext x y
    simp [tog,tweak,wedge,Bool.xor_comm]

theorem constant {es : List (Edge I)} (nd : es.Nodup) (hl : ∀ e ∈ es, e.1 ≠ e.2)
    (l : List I) (cover : ∀ e ∈ es, ends e ⊆ l) (size : l.length < 2 * es.length)
    {B : Law I} (h : Alt B) : cube es B good = false := by
  classical
  have big : ¬(es.flatMap ends).Nodup := by
    intro he
    have le : (es.flatMap ends).length ≤ l.length :=
      he.length_le_of_subset (by
        intro i hi
        obtain ⟨e,he,hi⟩ := List.mem_flatMap.mp hi
        exact cover e he hi)
    have len : ∀ ds : List (Edge I), (ds.flatMap ends).length = 2 * ds.length := by
      intro ds
      induction ds with
      | nil => rfl
      | cons d ds ih => simp only [List.flatMap_cons,List.length_append,List.length_cons,ih]
                        have : (ends d).length = 2 := rfl
                        omega
    rw [len] at le
    omega
  by_cases p : ∃ e ∈ es, ∃ d ∈ es, e ≠ d ∧ ∃ i ∈ ends e, i ∈ ends d
  · obtain ⟨e,he,d,hd,hne,i,h1,h2⟩ := p
    obtain ⟨j,hj⟩ := orient h1
    obtain ⟨k,hk⟩ := orient h2
    have md := (List.mem_erase_of_ne hne.symm).mpr hd
    have pp := (List.perm_cons_erase he).trans (List.Perm.cons _ (List.perm_cons_erase md))
    rw [order pp]
    have q := pair h i j k ((es.erase e).erase d)
    simp only [cube,hj,hk] at q ⊢
    exact q
  · exact False.elim (big (crowd nd hl (fun e he d hd heq i hi hj =>
      p ⟨e,he,d,hd,heq,i,hi,hj⟩)))

def total {A : Type} (f : A → Bool) : List A → Bool
  | [] => false
  | a::l => f a ^^ total f l

theorem total_xor {A : Type} (f g : A → Bool) (l : List A) :
    total (fun a => f a ^^ g a) l = (total f l ^^ total g l) := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    simp only [total, ih]
    simp [Bool.xor_left_comm]

theorem total_zero {A : Type} (f : A → Bool) (l : List A)
    (h : ∀ a ∈ l, f a = false) : total f l = false := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    rw [total,h a (by simp),ih (by intro b hb; exact h b (by simp [hb]))]
    rfl

theorem total_eq {A : Type} (f g : A → Bool) (l : List A)
    (h : ∀ a ∈ l, f a = g a) : total f l = total g l := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    rw [total,total,h a (by simp),ih (by intro b hb; exact h b (by simp [hb]))]

structure Probe (I : Type) where
  test : Pred I
  diff : Edge I → Bool
  affine : ∀ e B, test (tog e B) = (test B ^^ diff e)

def receipt (u v : V I) (b : Bool) : Probe I where
  test := fun B => B u v ^^ (!b)
  diff := fun e => wedge (co e.1) (co e.2) u v
  affine := by
    intro e B
    simp [tog,tweak,Bool.xor_comm,Bool.xor_left_comm]

theorem sound (B : Law I) (u v : V I) (b : Bool) :
    (receipt u v b).test B = true ↔ B u v = b := by
  simp only [receipt]
  cases b <;> cases B u v <;> decide

section
variable [DecidableEq I]
def term (q : Probe I) (P : Pred I) (es : List (Edge I)) (B : Law I) (e : Edge I) :=
  q.diff e && cube (es.erase e) (tog e B) P

theorem expand (q : Probe I) (P : Pred I) {es : List (Edge I)} (nd : es.Nodup)
    (B : Law I) :
    cube es B (fun A => q.test A && P A) =
    (q.test B && cube es B P ^^ total (term q P es B) es) := by
  induction es generalizing B with
  | nil => simp [cube,total]
  | cons e es ih =>
    obtain ⟨hne,hn⟩ := List.nodup_cons.mp nd
    have s : total (term q P (e::es) B) es =
        (total (term q P es B) es ^^ total (term q P es (tog e B)) es) := by
      rw [← total_xor]
      apply total_eq
      intro d hd
      have h : e ≠ d := by intro ed; subst d; contradiction
      simp only [term,List.erase_cons_tail (by simpa using h : ¬(e == d) = true),cube,
        Bool.and_xor_distrib_left,swap e d]
    rw [cube,ih hn,ih hn,q.affine,cube,total,s]
    have one : term q P (e::es) B e = (q.diff e && cube es (tog e B) P) := by
      simp [term]
    rw [one]
    simp [Bool.and_xor_distrib_right,Bool.and_xor_distrib_left,Bool.xor_left_comm,
      Bool.xor_comm]
end

noncomputable def accepts : List (Probe I) → Pred I
  | [] => good
  | q::qs => fun B => q.test B && accepts qs B

theorem accepts_iff (qs : List (Probe I)) (B : Law I) :
    accepts qs B = true ↔ full B ∧ ∀ q ∈ qs, q.test B = true := by
  induction qs with
  | nil => simp [accepts]
  | cons q qs ih => simp [accepts,ih,and_left_comm]

/-- Every short transcript has even parity over the full coefficient cube. -/
theorem even (qs : List (Probe I)) {es : List (Edge I)} (nd : es.Nodup)
    (hl : ∀ e ∈ es, e.1 ≠ e.2)
    (l : List I) (cover : ∀ e ∈ es, ends e ⊆ l)
    (size : l.length + 2 * qs.length < 2 * es.length)
    {B : Law I} (h : Alt B) : cube es B (accepts qs) = false := by
  classical
  induction qs generalizing B es with
  | nil =>
    rw [accepts]
    exact constant nd hl l cover (by simp at size; omega) h
  | cons q qs ih =>
    rw [accepts,expand q (accepts qs) nd,ih nd hl cover (by simp at size; omega) h]
    rw [total_zero]
    · simp
    · intro e he
      have hp : es.erase e ⊆ es := List.erase_subset
      have len := List.length_erase_of_mem he
      have u : l.length + 2 * qs.length < 2 * (es.erase e).length := by
        simp only [List.length_cons] at size
        omega
      unfold term
      rw [ih (nd.erase e) (fun d hd => hl d (hp hd)) (fun d hd => cover d (hp hd))
          u (stays h _)]
      simp

section
variable [DecidableEq I]

def unitV (i : I) : V I := fun j => decide (i = j)
def readEdge (e : Edge I) (B : Law I) : Bool :=
  B (unitV e.1) (unitV e.2)

theorem flipped (e : Edge I) (h : e.1 ≠ e.2) (B : Law I) :
    readEdge e (tog e B) = !(readEdge e B) := by
  simp [readEdge,tog,tweak,wedge,co,unitV,h]

def apart (e d : Edge I) := e ≠ d ∧ e ≠ (d.2,d.1)

theorem unchanged {e d : Edge I} (h : apart e d) (B : Law I) :
    readEdge e (tog d B) = readEdge e B := by
  have u : ¬(e.1 = d.1 ∧ e.2 = d.2) := fun a => h.1 (Prod.ext a.1 a.2)
  have v : ¬(e.1 = d.2 ∧ e.2 = d.1) := fun a => h.2 (Prod.ext a.1 a.2)
  have hu : (decide (e.1 = d.1) && decide (e.2 = d.2)) = false := by simp [Bool.eq_false_iff,u]
  have hv : (decide (e.1 = d.2) && decide (e.2 = d.1)) = false := by simp [Bool.eq_false_iff,v]
  simp [readEdge,tog,tweak,wedge,co,unitV,hu,hv]

theorem forbid (es : List (Edge I)) (q : List (Probe I)) (B : Law I)
    (iso : ∀ A, Alt A → accepts q A = true → A = B)
    (e : Edge I) (hs : ∀ d ∈ es, apart e d)
    (A : Law I) (ha : Alt A) (lost : readEdge e A ≠ readEdge e B) :
    cube es A (accepts q) = false := by
  induction es generalizing A with
  | nil =>
    rw [cube]
    apply Bool.eq_false_iff.mpr
    intro p
    exact lost (congrArg (readEdge e) (iso A ha p))
  | cons d es ih =>
    have hs' : ∀ f ∈ es, apart e f := fun f hf => hs _ (by simp [hf])
    rw [cube,ih hs' A ha lost,ih hs' _ (stays ha d)]
    · rfl
    · rw [unchanged (hs d (by simp))]
      exact lost

theorem one (es : List (Edge I)) (sep : es.Pairwise apart) (hl : ∀ e ∈ es, e.1 ≠ e.2)
    (qs : List (Probe I)) (B : Law I) (ha : Alt B) (hb : accepts qs B = true)
    (iso : ∀ A, Alt A → accepts qs A = true → A = B) :
    cube es B (accepts qs) = true := by
  induction es with
  | nil => exact hb
  | cons e es ih =>
    obtain ⟨hs,ht⟩ := List.pairwise_cons.mp sep
    rw [cube,ih ht (fun d hd => hl d (by simp [hd])),
        forbid es qs B iso e hs _ (stays ha e)]
    · rfl
    · rw [flipped _ (hl e (by simp))]
      cases readEdge e B <;> decide
end

def pairs : List I → List (Edge I)
  | [] => []
  | i::l => l.map (Prod.mk i) ++ pairs l

theorem count (l : List I) :
    2 * (pairs l).length + l.length = l.length * l.length := by
  induction l with
  | nil => rfl
  | cons i l ih =>
    simp only [pairs,List.length_append,List.length_map,List.length_cons,
      Nat.add_mul,Nat.mul_add,Nat.mul_one,Nat.one_mul]
    omega

theorem valid_edge {l : List I} (h : l.Nodup) (e : Edge I) (he : e ∈ pairs l) :
    e.1 ≠ e.2 ∧ e.1 ∈ l ∧ e.2 ∈ l := by
  induction l with
  | nil => simp [pairs] at he
  | cons i l ih =>
    obtain ⟨h1,h2⟩ := List.nodup_cons.mp h
    rw [pairs,List.mem_append] at he
    rcases he with he | he
    · obtain ⟨j,hj,rfl⟩ := List.mem_map.mp he
      have ij : i ≠ j := by intro p; subst j; contradiction
      simp [hj,ij]
    · obtain ⟨u,v,w⟩ := ih h2 he
      simp [u,v,w]

theorem distinct {l : List I} (h : l.Nodup) : (pairs l).Pairwise apart := by
  induction l with
  | nil => simp [pairs]
  | cons i l ih =>
    obtain ⟨hn,hn'⟩ := List.nodup_cons.mp h
    rw [pairs,List.pairwise_append,List.pairwise_map]
    refine ⟨?_,ih hn',?_⟩
    · apply List.Pairwise.imp_of_mem _ hn'
      intro a b ha hb ne
      have ib : i ≠ b := fun p => hn (p.symm ▸ hb)
      simp [apart,ne,ib]
    · intro e he d hd
      obtain ⟨j,hj,rfl⟩ := List.mem_map.mp he
      obtain ⟨_,v,w⟩ := valid_edge hn' d hd
      have id1 : i ≠ d.1 := fun p => hn (p.symm ▸ v)
      have id2 : i ≠ d.2 := fun p => hn (p.symm ▸ w)
      exact ⟨fun p => id1 (congrArg Prod.fst p),fun p => id2 (congrArg Prod.fst p)⟩

/-- The scalar lower bound. It suffices to know 2t distinct coordinate labels.
    Extra coordinates, if present, need not be touched in this subcube. -/
theorem lower (t : Nat) (l : List I) (hn : l.Nodup) (ht : l.length = 2*t)
    (qs : List (Probe I)) (B : Law I) (ha : Alt B) (hb : accepts qs B = true)
    (iso : ∀ A, Alt A → accepts qs A = true → A = B) :
    2*t*(t-1) ≤ qs.length := by
  classical
  have hc := count l
  have hp := distinct hn
  have nd : (pairs l).Nodup := hp.imp (fun a => a.1)
  have nl : ∀ e ∈ pairs l, e.1 ≠ e.2 := fun e he => (valid_edge hn e he).1
  have cv : ∀ e ∈ pairs l, ends e ⊆ l := by
    intro e he i hi
    obtain ⟨_,h1,h2⟩ := valid_edge hn e he
    simp [ends] at hi
    rcases hi with rfl | rfl
    · assumption
    · assumption
  apply Nat.le_of_not_lt
  intro lt
  have small : l.length + 2 * qs.length < 2 * (pairs l).length := by
    rw [ht, Nat.mul_assoc, Nat.mul_left_comm t 2 t] at hc
    rw [Nat.mul_sub,Nat.mul_one,Nat.mul_assoc] at lt
    omega
  have x := even qs nd nl l cv small ha
  have y := one _ hp nl qs B ha hb iso
  rw [x] at y
  contradiction

/-- The all-labelled specialization. A probe family indexed by arbitrary bit pairs
    may include repetitions or inversely oriented pairs. -/
abbrev Query (I : Type) := V I × V I

def valid (B : Law I) : Prop := Alt B ∧ full B
def agrees (b : Bool) (s : List (Query I)) (B : Law I) :=
  ∀ q ∈ s, B q.1 q.2 = b

theorem scalar (t : Nat) {l : List I} (hn : l.Nodup) (ht : l.length = 2*t)
    (b : Bool) (s : List (Query I)) (B : Law I) (hb : valid B) (hs : agrees b s B)
    (iso : ∀ A, valid A → agrees b s A → A = B) :
    2*t*(t-1) ≤ s.length := by
  let qs := s.map (fun q => receipt q.1 q.2 b)
  have iff : ∀ A, accepts qs A = true ↔ full A ∧ agrees b s A := by
    intro A
    rw [accepts_iff]
    refine and_congr_right (fun _ => ⟨?_,?_⟩)
    · intro h q hq
      exact (sound A q.1 q.2 b).mp (h _ (List.mem_map.mpr ⟨q,hq,rfl⟩))
    · intro h q hq
      obtain ⟨p,hp,rfl⟩ := List.mem_map.mp hq
      exact (sound A p.1 p.2 b).mpr (h _ hp)
  have u := lower t l hn ht qs B hb.1 ((iff B).mpr ⟨hb.2,hs⟩)
    (fun A ha ok => iso A ⟨ha,((iff A).mp ok).1⟩ ((iff A).mp ok).2)
  simpa [qs] using u

/-- Finite deterministic policy. The two subtrees are indexed by the actual
    returned bit, regardless of whether the verifier later keeps both labels. -/
inductive Plan (I : Type) where
  | stop
  | ask (q : Query I) (no yes : Plan I)

def Plan.rows (b : Bool) : Plan I → Law I → List (Query I)
  | .stop, _ => []
  | .ask q no yes, B =>
    if B q.1 q.2 then
      if b then q :: yes.rows b B else yes.rows b B
    else
      if b then no.rows b B else q :: no.rows b B

def Plan.steps : Plan I → Law I → Nat
  | .stop, _ => 0
  | .ask q no yes, B => 1 + if B q.1 q.2 then yes.steps B else no.steps B

theorem Plan.add (T : Plan I) (B : Law I) :
    T.steps B = (T.rows false B).length + (T.rows true B).length := by
  induction T with
  | stop => rfl
  | ask q no yes h k =>
    cases e : B q.1 q.2 <;> simp [steps,rows,e,h,k] <;> omega

theorem sound_rows (T : Plan I) (B : Law I) (b : Bool) :
    agrees b (T.rows b B) B := by
  induction T with
  | stop => simp [Plan.rows,agrees]
  | ask q no yes h k =>
    cases e : B q.1 q.2 <;> cases b <;> simp_all [Plan.rows,agrees]

/-- Reply false whenever any surviving law permits it. Every true answer on
    that transcript is implied by its false answers and the initial prior. -/
theorem adversary (T : Plan I) (R : Law I → Prop) (h : ∃ A, R A) :
    ∃ A, R A ∧ ∀ B, R B → agrees false (T.rows false A) B →
      agrees true (T.rows true A) B := by
  induction T generalizing R with
  | stop =>
    obtain ⟨A,ha⟩ := h
    exact ⟨A, ha, by simp [Plan.rows,agrees]⟩
  | ask q no yes h0 h1 =>
    by_cases e : ∃ B, R B ∧ B q.1 q.2 = false
    · obtain ⟨A,⟨ha,u⟩,p⟩ := h0 (fun B => R B ∧ B q.1 q.2 = false) e
      refine ⟨A,ha,?_⟩
      intro B hb hs
      simp [-Prod.forall,Plan.rows,u,agrees] at hs ⊢
      exact p B ⟨hb,hs.1⟩ hs.2
    · obtain ⟨A,ha,p⟩ := h1 R h
      have force : ∀ B, R B → B q.1 q.2 = true := by
        intro B hb
        cases u : B q.1 q.2
        · exact False.elim (e ⟨B,hb,u⟩)
        · rfl
      refine ⟨A,ha,?_⟩
      intro B hb hs
      simp [-Prod.forall,Plan.rows,force A ha,agrees] at hs ⊢
      exact ⟨force B hb,p B hb hs⟩

/-- Correctness when only sound positive receipts count, without any
    inference from the schedule, labels not actually read, or silence. -/
def positiveOnly (T : Plan I) :=
  ∀ A, valid A → ∀ B, valid B → agrees true (T.rows true A) B → B = A

theorem online (t : Nat) {l : List I} (hn : l.Nodup) (ht : l.length = 2*t)
    (T : Plan I) (someLaw : ∃ A : Law I, valid A) (ok : positiveOnly T) :
    ∃ A, valid A ∧
      2*t*(t-1) ≤ (T.rows false A).length ∧
      2*t*(t-1) ≤ (T.rows true A).length ∧
      2*(2*t*(t-1)) ≤ T.steps A := by
  obtain ⟨A,ha,force⟩ := adversary T valid someLaw
  have m := scalar t hn ht false _ A ha (sound_rows T A false)
    (fun B hb hs => ok A ha B hb (force B hb hs))
  have p := scalar t hn ht true _ A ha (sound_rows T A true) (ok A ha)
  exact ⟨A,ha,m,p,by rw [Plan.add]; omega⟩

def zeroV : V I := fun _ => false
def trivial (B : Law I) := ∀ x, (∀ y, B x y = false) → x = zeroV

theorem to_trivial {B : Law I} (a : Alt B) (f : full B) : trivial B := by
  intro x hx
  funext i
  obtain ⟨y,hy⟩ := f _ (co_lin i)
  change co i x = false
  rw [← hy,a.sym,hx]

theorem lin_zero (f : F I) (h : lin f) : f zeroV = false := by
  have z : plus (zeroV : V I) zeroV = zeroV := rfl
  have u := h zeroV zeroV
  rw [z,Bool.xor_self] at u
  exact u

section
variable [DecidableEq I]

def fill (x : V I) : List I → V I
  | [] => zeroV
  | i::l => if x i then plus (unitV i) (fill x l) else fill x l

theorem fill_at (x : V I) {l : List I} (hn : l.Nodup) (i : I) :
    fill x l i = if i ∈ l then x i else false := by
  induction l with
  | nil => simp [fill,zeroV]
  | cons a l ih =>
    obtain ⟨h1,h2⟩ := List.nodup_cons.mp hn
    by_cases u : a = i
    · subst i
      cases v : x a <;> simp [fill,plus,unitV,ih h2,h1,v]
    · cases v : x a <;> simp [fill,plus,unitV,ih h2,u,Ne.symm u,v]

def complete (l : List I) := ∀ i, i ∈ l
theorem filled (x : V I) {l : List I} (hn : l.Nodup) (hc : complete l) :
    fill x l = x := by funext i; simp [fill_at x hn,hc i]

def coords (f : F I) : V I := fun i => f (unitV i)
theorem basis {f g : F I} (hf : lin f) (hg : lin g)
    {l : List I} (hn : l.Nodup) (hc : complete l)
    (h : coords f = coords g) : f = g := by
  have u : ∀ x (s : List I), f (fill x s) = g (fill x s) := by
    intro x s
    induction s with
    | nil => rw [fill,lin_zero _ hf,lin_zero _ hg]
    | cons i s ih =>
      have p : f (unitV i) = g (unitV i) := congrFun h i
      cases v : x i <;> simp [fill,hf _ _,hg _ _,v,ih,p]
  funext x
  have q := u x l
  simpa [filled x hn hc] using q

def vectors : List I → List (V I)
  | [] => [zeroV]
  | i::l => vectors l ++ (vectors l).map (plus (unitV i))

theorem fill_mem (x : V I) (l : List I) : fill x l ∈ vectors l := by
  induction l with
  | nil => exact List.mem_cons_self
  | cons i l ih =>
    rw [vectors,List.mem_append,fill]
    cases x i
    · exact .inl ih
    · exact .inr (List.mem_map.mpr ⟨_,ih,rfl⟩)

theorem trim (l : List I) : ∃ s : List I, s.Nodup ∧ l ⊆ s := by
  induction l with
  | nil => exact ⟨[],by simp,List.Subset.refl _⟩
  | cons i l ih =>
    obtain ⟨s,n,h⟩ := ih
    by_cases u : i ∈ s
    · refine ⟨s,n,?_⟩
      intro x hx
      rcases List.mem_cons.mp hx with rfl | hx
      · exact u
      · exact h hx
    · refine ⟨i::s,List.nodup_cons.mpr ⟨u,n⟩,?_⟩
      intro x hx
      rcases List.mem_cons.mp hx with rfl | hx
      · simp
      · exact List.mem_cons_of_mem _ (h hx)

theorem onto {l : List I} (hc : complete l) (f : I → I)
    (hi : Function.Injective f) : Function.Surjective f := by
  obtain ⟨s,hn,h⟩ := trim l
  have nd : (s.map f).Nodup := by
    rw [List.Nodup,List.pairwise_map]
    exact List.Pairwise.imp (fun ne z => ne (hi z)) hn
  intro y
  by_cases p : y ∈ s.map f
  · obtain ⟨x,_,hx⟩ := List.mem_map.mp p
    exact ⟨x,hx⟩
  · have bad := (List.nodup_cons.mpr ⟨p,nd⟩).length_le_of_subset
      (show y::s.map f ⊆ s from fun {x} _ => h (hc x))
    simp at bad
    omega

theorem to_full {B : Law I} (a : Alt B) (tr : trivial B)
    {l : List I} (hn : l.Nodup) (hc : complete l) : full B := by
  classical
  have c : complete (vectors l) := by
    intro x
    have v := fill_mem x l
    rw [filled x hn hc] at v
    exact v
  let f : V I → V I := fun x => coords (B x)
  have inj : Function.Injective f := by
    intro x y h
    have same := basis (a.add x) (a.add y) hn hc h
    have z : plus x y = zeroV := by
      apply tr
      intro w
      rw [a.sym,a.add w x y,a.sym w x,a.sym w y,same,Bool.xor_self]
    funext i
    have b : (x i ^^ y i) = false := congrFun z i
    cases hx : x i <;> cases hy : y i <;> simp [hx,hy] at b <;> trivial
  intro k hk
  obtain ⟨x,hx⟩ := onto c f inj (coords k)
  exact ⟨x,basis (a.add x) hk hn hc hx⟩

theorem equivalent {B : Law I} (a : Alt B)
    {l : List I} (hn : l.Nodup) (hc : complete l) : full B ↔ trivial B :=
  ⟨to_trivial a,fun t => to_full a t hn hc⟩
end

/-- Standard finite-coordinate receipt statement. The unknown entry function is
    quantified over all alternating forms with trivial radical. -/
def hypothesis (B : Law I) : Prop := Alt B ∧ trivial B
abbrev Reading (I : Type) := V I × V I × Bool
def fits (s : List (Reading I)) (B : Law I) :=
  ∀ r ∈ s, B r.1 r.2.1 = r.2.2

theorem finite_valid {n} {B : Law (Fin n)} : valid B ↔ hypothesis B := by
  have e (a : Alt B) : full B ↔ trivial B :=
    equivalent a (List.nodup_finRange n) (List.mem_finRange (n:=n))
  exact and_congr_right e

theorem certificate (t : Nat) (s : List (Reading (Fin (2*t)))) (B : Law (Fin (2*t)))
    (hb : hypothesis B) (hs : fits s B)
    (iso : ∀ A, hypothesis A → fits s A → A = B) :
    2*t*(t-1) ≤ s.length := by
  let qs := s.map (fun r => receipt r.1 r.2.1 r.2.2)
  have h : ∀ A, accepts qs A = true ↔ full A ∧ fits s A := by
    intro A
    rw [accepts_iff]
    refine and_congr_right (fun _ => ⟨?_,?_⟩)
    · intro f r hr
      exact (sound _ _ _ _).mp (f _ (List.mem_map.mpr ⟨r,hr,rfl⟩))
    · intro f q hq
      obtain ⟨p,hp,rfl⟩ := List.mem_map.mp hq
      exact (sound _ _ _ _).mpr (f _ hp)
  have u := lower t _ (List.nodup_finRange _) List.length_finRange qs B hb.1
    ((h B).mpr ⟨(finite_valid.mpr hb).2,hs⟩)
    (fun A ha ok => iso A (finite_valid.mp ⟨ha,((h A).mp ok).1⟩) ((h A).mp ok).2)
  simpa [qs] using u

theorem adaptive (t : Nat) (T : Plan (Fin (2*t)))
    (someLaw : ∃ A : Law (Fin (2*t)), hypothesis A)
    (ok : ∀ A, hypothesis A → ∀ B, hypothesis B → agrees true (T.rows true A) B → B = A) :
    ∃ A, hypothesis A ∧
      2*t*(t-1) ≤ (T.rows false A).length ∧
      2*t*(t-1) ≤ (T.rows true A).length ∧
      2*(2*t*(t-1)) ≤ T.steps A := by
  obtain ⟨B,hb⟩ := someLaw
  obtain ⟨A,ha,p⟩ := online t (List.nodup_finRange _) List.length_finRange T
    ⟨B,finite_valid.mpr hb⟩
    (fun A h B g => ok A (finite_valid.mp h) B (finite_valid.mp g))
  exact ⟨A,finite_valid.mp ha,p⟩

def tail2 {n : Nat} (x : V (Fin (n+2))) : V (Fin n) :=
  fun i => x i.succ.succ

def put2 {n : Nat} (a b : Bool) (x : V (Fin n)) : V (Fin (n+2)) :=
  Fin.cases (motive := fun _ => Bool) a (Fin.cases (motive := fun _ => Bool) b x)

def standard : (t : Nat) → Law (Fin (2*t))
  | 0, _, _ => false
  | t+1, x, y =>
    ((x 0 && y 1) ^^ (x 1 && y 0)) ^^ standard t (tail2 x) (tail2 y)

theorem std_alt (t : Nat) : Alt (standard t) := by
  induction t with
  | zero => constructor <;> simp [lin,standard]
  | succ t ih =>
    constructor
    · intro x y
      rw [standard,standard,ih.sym]
      simp [Bool.and_comm,Bool.xor_comm]
    · intro x
      rw [standard,ih.silent]
      simp [Bool.and_comm]
    · intro x y z
      have a : tail2 (plus y z) = plus (tail2 y) (tail2 z) := rfl
      simp only [standard,a,ih.add (tail2 x) (tail2 y) (tail2 z)]
      simp [plus,Bool.and_xor_distrib_left,Bool.xor_left_comm]

theorem std_trivial (t : Nat) : trivial (standard t) := by
  induction t with
  | zero => intro x _; funext i; exact Fin.elim0 i
  | succ t ih =>
    intro x h
    have rest : tail2 x = zeroV := by
      apply ih
      intro y
      have u := h (put2 false false y)
      rw [standard] at u
      change (((x 0 && false) ^^ (x 1 && false)) ^^ standard t (tail2 x) y) = false at u
      simpa using u
    have u := h (put2 false true zeroV)
    have v := h (put2 true false zeroV)
    rw [standard] at u v
    change (((x 0 && true) ^^ (x 1 && false)) ^^ standard t (tail2 x) zeroV) = false at u
    change (((x 0 && false) ^^ (x 1 && true)) ^^ standard t (tail2 x) zeroV) = false at v
    simp [rest,(std_alt t).silent] at u v
    funext i
    refine Fin.cases ?_ (fun j => ?_) i
    · exact u
    · refine Fin.cases ?_ (fun k => ?_) j
      · exact v
      · exact congrFun rest k

theorem worst (t : Nat) (T : Plan (Fin (2*t)))
    (ok : ∀ A, hypothesis A → ∀ B, hypothesis B → agrees true (T.rows true A) B → B = A) :
    ∃ A, hypothesis A ∧
      2*t*(t-1) ≤ (T.rows false A).length ∧
      2*t*(t-1) ≤ (T.rows true A).length ∧
      2*(2*t*(t-1)) ≤ T.steps A :=
  adaptive t T ⟨standard t,std_alt t,std_trivial t⟩ ok


section Last
variable [DecidableEq I]

theorem restrict_form {f g : F I} (hf : lin f) (hg : lin g)
    {l : List I} (hn : l.Nodup) (hc : complete l) (i : I)
    (h : ∀ k, k ≠ i → f (unitV k) = g (unitV k)) (x : V I) (hx : x i = false) :
    f x = g x := by
  have u : ∀ s : List I, f (fill x s) = g (fill x s) := by
    intro s
    induction s with
    | nil => rw [fill,lin_zero _ hf,lin_zero _ hg]
    | cons k s ih =>
      by_cases ki : k = i
      · subst k; simp [fill,hx,ih]
      · cases v : x k <;> simp [fill,hf _ _,hg _ _,v,ih,h k ki]
  simpa [filled x hn hc] using u l

def witness (B : Law I) (i : I) (a : V I) :=
  a i = false ∧ a ≠ zeroV ∧ ∀ k, k ≠ i → B (unitV k) a = false

def hyper (B C : Law I) (i : I) :=
  ∀ k, k ≠ i → ∀ j, j ≠ i → B (unitV k) (unitV j) = C (unitV k) (unitV j)

theorem available (B : Law I) (h : valid B) (i : I) :
    ∃ a, witness B i a ∧ ∃ j, j ≠ i ∧ a j = true := by
  obtain ⟨a,ha⟩ := h.2 _ (co_lin i)
  have hz : a i = false := by change co i a = _; rw [← ha,h.1.silent]
  have ne : a ≠ zeroV := by
    intro e
    have u := congrFun ha (unitV i)
    rw [h.1.sym,e,lin_zero _ (h.1.add _)] at u
    simp [co,unitV] at u
  refine ⟨a,⟨hz,ne,?_⟩,?_⟩
  · intro k hki
    rw [h.1.sym,ha]
    simp [co,unitV,hki]
  · by_cases hn : ∃ j, a j = true
    · obtain ⟨j,hj⟩ := hn
      exact ⟨j,by intro e; subst j; simp [hz] at hj,hj⟩
    · exfalso
      apply ne
      funext j
      cases e : a j
      · rfl
      · exact False.elim (hn ⟨j,e⟩)

theorem force_one (B : Law I) (h : valid B)
    {l : List I} (hn : l.Nodup) (hc : complete l) {i : I} {a : V I}
    (ha : witness B i a) : B (unitV i) a = true := by
  by_cases p : B (unitV i) a = true
  · exact p
  · exfalso
    apply ha.2.1
    apply to_trivial h.1 h.2
    have z : B a = fun _ => false := by
      apply basis (h.1.add _) (by intro _ _; rfl) hn hc
      funext k
      change B a (unitV k) = false
      rw [h.1.sym]
      by_cases u : k = i
      · subst k; exact Bool.eq_false_iff.mpr p
      · exact ha.2.2 k u
    intro y
    rw [z]

/-- Learn the restriction to the hyperplane x_i=0, select a supported witness
    from those data, and omit one labelled edge from the last row. -/
theorem signed (B C : Law I) (h : valid B) (g : valid C)
    {l : List I} (hn : l.Nodup) (hc : complete l) (i j : I)
    (a : V I) (ha : witness B i a) (hj : a j = true)
    (u : hyper B C i)
    (last : ∀ k, k ≠ j → B (unitV i) (unitV k) = C (unitV i) (unitV k)) : B = C := by
  have w : witness C i a := by
    refine ⟨ha.1,ha.2.1,?_⟩
    intro k hk
    rw [← restrict_form (h.1.add _) (g.1.add _) hn hc i (u k hk) a ha.1]
    exact ha.2.2 k hk
  have v := restrict_form (h.1.add _) (g.1.add _) hn hc j last
    (plus a (unitV j)) (by simp [plus,hj,unitV])
  rw [h.1.add _ _ _,g.1.add _ _ _,force_one B h hn hc ha,force_one C g hn hc w] at v
  have r : B (unitV i) = C (unitV i) := by
    apply basis (h.1.add _) (g.1.add _) hn hc
    funext k
    by_cases ki : k = j
    · subst k; simpa [coords] using v
    · exact last k ki
  have all : ∀ k, B (unitV k) = C (unitV k) := by
    intro k
    by_cases ki : k = i
    · subst k; exact r
    apply basis (h.1.add _) (g.1.add _) hn hc
    funext m
    by_cases mi : m = i
    · subst m
      simp only [coords,h.1.sym _ (unitV i),g.1.sym _ (unitV i),r]
    · exact u k ki m mi
  funext x
  apply basis (h.1.add _) (g.1.add _) hn hc
  funext k
  change B x (unitV k) = C x (unitV k)
  rw [h.1.sym,g.1.sym,all]

end Last

#print axioms star
#print axioms face
#print axioms constant
#print axioms expand
#print axioms even
#print axioms signed
#print axioms lower
#print axioms scalar
#print axioms adversary
#print axioms online
#print axioms equivalent
#print axioms certificate
#print axioms worst

end Star
