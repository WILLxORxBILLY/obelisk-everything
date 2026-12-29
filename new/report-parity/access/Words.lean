import Orbit

/- Old actors and one repeatedly used input. There is one changing target.
   No intermediate observations or branches. -/
namespace Words
open Orbit
set_option autoImplicit false
variable {A V : Type} [Add V] [Zero V]
variable {f : Form V} {e : A → V} {x y a b : V}

abbrev Word (A : Type) := List (Option A)
def actor (e : A → V) (z : V) : Option A → V
  | some i => e i
  | none => z
abbrev play (f : Form V) (e : A → V) (z : V) := run f (actor e z)
def Fixes (f : Form V) (e : A → V) (ys : List V) (w : Word A) :=
  ∀ y, y ∈ ys → ∀ t, play f e y w t = t
def Can (f : Form V) (e : A → V) (x : V) (ys : List V) (a b : V) :=
  ∃ w, Fixes f e ys w ∧ play f e x w a = b

def Separates (f : Form V) (e : A → V) :=
  ∀ x y, S f e x → S f e y → x ≠ y → ∃ i, f.B (e i) x ≠ f.B (e i) y
def Wide (f : Form V) (e : A → V) :=
  ∀ x y, S f e x → S f e y → ∃ t, S f e t ∧ t ≠ 0 ∧ t ≠ x ∧ t ≠ y ∧ t ≠ x+y

theorem fixed_word (f : Form V) (e : A → V) (w : List A) (z v : V) :
    play f e z (w.map some) v = run f e w v := by
  induction w generalizing v with
  | nil => rfl
  | cons i w ih => exact ih (turn f (e i) v)

theorem old (h : S f e a) :
    ∃ w : Word A, ∀ z v, play f e z w v = turn f a v := by
  obtain ⟨w,k⟩ := generated h
  exact ⟨w.map some,fun z v => (fixed_word f e w z v).trans (k v)⟩

theorem remains (h : S f e x) (g : S f e a) (w : Word A) : S f e (play f e x w a) := by
  induction w generalizing a with
  | nil => exact g
  | cons i w ih =>
    have t : S f e (actor e x i) := by cases i with
                                        | none => exact h
                                        | some i => exact .start i
    apply ih
    unfold turn
    split
    · exact .fire g t (by assumption)
    · exact g

theorem distrib (f : Form V) (e : A → V) (x : V) (w : Word A) (a b : V) :
    play f e x w (a+b) = play f e x w a + play f e x w b := by
  induction w generalizing a b with
  | nil => rfl
  | cons i w ih =>
    unfold play at *
    rw [run,run,run,additive,ih]

variable {ys : List V}
theorem refl (a : V) : Can f e x ys a a :=
  ⟨[],fun _ _ _ => rfl,rfl⟩

theorem rev (u : Can f e x ys a b) : Can f e x ys b a := by
  obtain ⟨w,h,rfl⟩ := u
  refine ⟨w.reverse,?_,undo _ _ _ _⟩
  intro y hy v
  have k := undo f (actor e y) w v
  unfold Fixes play at h
  rw [h y hy v] at k
  exact k

theorem join {c : V} (u : Can f e x ys a b) (v : Can f e x ys b c) :
    Can f e x ys a c := by
  obtain ⟨p,h,rfl⟩ := u
  obtain ⟨q,k,rfl⟩ := v
  refine ⟨p++q,?_,append _ _ _ _ _⟩
  intro y hy t
  unfold play
  unfold Fixes play at h k
  rw [append,h y hy,k y hy]

theorem move {t : V} (s : S f e t) (u : Can f e x ys a b) :
    Can f e x ys (turn f t a) (turn f t b) := by
  obtain ⟨p,h,rfl⟩ := u
  obtain ⟨w,k⟩ := old s
  unfold Fixes play at h
  unfold play at k
  refine ⟨w++p++w,?_,?_⟩
  · intro y hy v
    unfold play
    rw [append,append,h y hy,k,k,involution]
  · unfold play
    rw [append,append,k,k,involution]

theorem adjacent {t : V} (ht : S f e t) (m : f.B a t = true) (z : f.B b t = false)
    (u : Can f e x ys a b) : Can f e x ys a (a+t) := by
  have v := move ht u
  rw [turn,turn,m,z] at v
  exact join u (rev v)

theorem star {t : V} (ha : S f e a) (ht : S f e t)
    (ab : f.B a b = true) (u : Can f e x ys a b) (at' : f.B a t = true) :
    Can f e x ys a t := by
  cases z : f.B b t with
  | false =>
    have v := move ha (adjacent ht at' z u)
    have r : f.B (a+t) a = true := by rw [f.linear,f.diag,f.sym t,at'];rfl
    rw [turn,turn,r,f.diag,ite_eq_left rfl,ite_eq_right (by decide : ¬ false = true),
        f.comm (a+t) a,remove f] at v
    exact v
  | true =>
    have h : f.B a (a+t) = true := by rw [right f,f.diag,at'];rfl
    have k : f.B b (a+t) = false := by rw [right f,f.sym b a,ab,z];rfl
    have v := adjacent (.fire ha ht at') h k u
    rw [remove f] at v
    exact v

theorem spread (c : Connected f e) (ha : S f e a) (ab : f.B a b = true)
    (u : Can f e x ys a b) : ∀ v, S f e v → Can f e x ys a v := by
  intro v hv
  induction graph c ha hv with
  | here => exact refl _
  | @next p q _ k ih =>
    obtain ⟨hp,hq,t⟩ := k
    by_cases eqa : p = a
    · subst p; exact star ha hq ab u t
    have reach (w : List A) :
        ∃ j, Can f e x ys (run f e w a) j ∧ f.B (run f e w a) j = true := by
      have state (l : List A) (r s : V) (h : Can f e x ys r s) :
          Can f e x ys (run f e l r) (run f e l s) := by
        induction l generalizing r s with
        | nil => exact h
        | cons i l step => exact step _ _ (move (.start i) h)
      exact ⟨_,state w a b u,(word_pair _ _ _ _ _).trans ab⟩
    obtain ⟨w,hw⟩ := transitive c ha hp
    obtain ⟨j,v,h⟩ := reach w
    rw [hw] at v h
    exact join (ih hp) (star hp hq h v t)

theorem universal_or_trivial (c : Connected f e) (sep : Separates f e)
    (ha : S f e a) (hb : S f e b) (ne : a ≠ b) (u : Can f e x ys a b) :
    ∀ v t, S f e v → S f e t → Can f e x ys v t := by
  have ex : ∃ r s, S f e r ∧ f.B r s = true ∧ Can f e x ys r s := by
    obtain ⟨i,h⟩ := sep _ _ ha hb ne
    rw [f.sym,f.sym (e i) b] at h
    cases p : f.B a (e i) <;> cases q : f.B b (e i) <;> simp [p,q] at h
    · exact ⟨b,b+e i,hb,by rw [right f,f.diag,q];rfl,adjacent (.start i) q p (rev u)⟩
    · exact ⟨a,a+e i,ha,by rw [right f,f.diag,p];rfl,adjacent (.start i) p q u⟩
  obtain ⟨r,s,hr,k,v⟩ := ex
  intro y z hy hz
  exact join (rev (spread c hr k v y hy)) (spread c hr k v z hz)

#print axioms fixed_word
#print axioms old
#print axioms remains
#print axioms distrib
#print axioms universal_or_trivial
end Words
