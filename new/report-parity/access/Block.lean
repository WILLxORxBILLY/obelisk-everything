import Interpolate

/- Words in the roles of a list. The same position may have a different
value in every experiment. Adapt the orbit argument of Words.lean. -/
namespace Block
open Orbit Words
set_option autoImplicit false
variable {I V : Type} [Add V] [Zero V]
variable {f : Form V} {e : I → V} {a b : V}

def Fixes (f : Form V) (ys : List (I → V)) (w : List I) :=
  ∀ y, y ∈ ys → ∀ t, run f y w t = t
def Can (f : Form V) (e : I → V) (ys : List (I → V)) (a b : V) :=
  ∃ w, Fixes f ys w ∧ run f e w a = b

variable {ys : List (I → V)}
theorem refl (a : V) : Can f e ys a a :=
  ⟨[],fun _ _ _ => rfl,rfl⟩

theorem rev (u : Can f e ys a b) : Can f e ys b a := by
  obtain ⟨w,h,rfl⟩ := u
  refine ⟨w.reverse,?_,undo _ _ _ _⟩
  intro y hy v
  have k := undo f y w v
  unfold Fixes at h
  rw [h y hy v] at k
  exact k

theorem join {c : V} (u : Can f e ys a b) (v : Can f e ys b c) :
    Can f e ys a c := by
  obtain ⟨p,h,rfl⟩ := u
  obtain ⟨q,k,rfl⟩ := v
  refine ⟨p++q,?_,append _ _ _ _ _⟩
  intro y hy t
  unfold Fixes at h k
  rw [append,h y hy,k y hy]

theorem move {t : V} (s : S f e t) (u : Can f e ys a b) :
    Can f e ys (turn f t a) (turn f t b) := by
  obtain ⟨p,h,rfl⟩ := u
  obtain ⟨w,k⟩ := generated s
  unfold Fixes at h
  refine ⟨w++p++w.reverse,?_,?_⟩
  · intro y hy v
    rw [append,append,h y hy,undo]
  · have inv (v) : run f e w.reverse v = turn f t v := by
      have m := undo f e w (turn f t v)
      rwa [k,involution] at m
    rw [append,append,k,inv,involution]

theorem adjacent {t : V} (ht : S f e t) (m : f.B a t = true) (z : f.B b t = false)
    (u : Can f e ys a b) : Can f e ys a (a+t) := by
  have v := move ht u
  rw [turn,turn,m,z] at v
  exact join u (rev v)

theorem star {t : V} (ha : S f e a) (ht : S f e t)
    (ab : f.B a b = true) (u : Can f e ys a b) (at' : f.B a t = true) :
    Can f e ys a t := by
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
    (u : Can f e ys a b) : ∀ v, S f e v → Can f e ys a v := by
  intro v hv
  induction graph c ha hv with
  | here => exact refl _
  | @next p q _ k ih =>
    obtain ⟨hp,hq,t⟩ := k
    by_cases eqa : p = a
    · subst p; exact star ha hq ab u t
    have reach (w : List I) :
        ∃ j, Can f e ys (run f e w a) j ∧ f.B (run f e w a) j = true := by
      have state (l : List I) (r s : V) (h : Can f e ys r s) :
          Can f e ys (run f e l r) (run f e l s) := by
        induction l generalizing r s with
        | nil => exact h
        | cons i l step => exact step _ _ (move (.start i) h)
      exact ⟨_,state w a b u,(word_pair _ _ _ _ _).trans ab⟩
    obtain ⟨w,hw⟩ := transitive c ha hp
    obtain ⟨j,v,h⟩ := reach w
    rw [hw] at v h
    exact join (ih hp) (star hp hq h v t)

theorem universal_or_trivial (c : Connected f e) (sep : Separates f e)
    (ha : S f e a) (hb : S f e b) (ne : a ≠ b) (u : Can f e ys a b) :
    ∀ v t, S f e v → S f e t → Can f e ys v t := by
  have ex : ∃ r s, S f e r ∧ f.B r s = true ∧ Can f e ys r s := by
    obtain ⟨i,h⟩ := sep _ _ ha hb ne
    rw [f.sym,f.sym (e i) b] at h
    cases p : f.B a (e i) <;> cases q : f.B b (e i) <;> simp [p,q] at h
    · exact ⟨b,b+e i,hb,by rw [right f,f.diag,q];rfl,adjacent (.start i) q p (rev u)⟩
    · exact ⟨a,a+e i,ha,by rw [right f,f.diag,p];rfl,adjacent (.start i) p q u⟩
  obtain ⟨r,s,hr,k,v⟩ := ex
  intro y z hy hz
  exact join (rev (spread c hr k v y hy)) (spread c hr k v z hz)

#print axioms refl
#print axioms rev
#print axioms join
#print axioms move
#print axioms adjacent
#print axioms star
#print axioms spread
#print axioms universal_or_trivial
end Block
