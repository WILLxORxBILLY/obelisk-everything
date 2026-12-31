import OnlyThoseTwo

/- A stream of actual positive productions. A parent is a start or an
   earlier output. Indices count events including repeated identical ones. -/
namespace Escape
variable {V : Type}

structure Net (V : Type) where
  B : V → V → Bool
  sym : ∀ x y, B x y = B y x
  diag : ∀ x, B x x = false
  make : V → V → V
  add : ∀ x y w, B w (make x y) = (B w x ^^ B w y)
  S : V → Prop

namespace Net
variable (G : Net V)
def Zero (C : List V) (x : V) := ∀ c ∈ C, G.B c x = false
def Cuts (C : List V) := (∀ c ∈ C, G.S c) ∧
  ∀ x y, G.S x → G.S y → G.B x y = true → ¬G.Zero C (G.make x y)

structure Stream where
  a : Nat → V
  b : Nat → V
  hit : ∀ n, G.B (a n) (b n) = true
  past : ∀ n x, (x = a n ∨ x = b n) →
    G.S x ∨ ∃ j, j < n ∧ x = G.make (a j) (b j)

variable {G}
namespace Stream
variable (R : G.Stream)
def out (n : Nat) := G.make (R.a n) (R.b n)
def Live (x : V) := G.S x ∨ ∃ n, x = R.out n
def Quiet := ∀ x, R.Live x → ∃ k, ∀ n, k ≤ n → G.B x (R.out n) = false

theorem sees (n : Nat) (x : V) (h : x = R.a n ∨ x = R.b n) :
    G.B x (R.out n) = true := by
  unfold out
  rcases h with rfl|rfl
  · rw [G.add,G.diag,R.hit]; rfl
  · rw [G.add,G.diag,G.sym,R.hit]; rfl

theorem bounded (q : R.Quiet) (C : List V) :
    ∃ k, ∀ n, k ≤ n → ∀ c ∈ C, R.Live c → G.B c (R.out n) = false := by
  induction C with
  | nil => exact ⟨0,by simp⟩
  | cons a l ih =>
    obtain ⟨k,h⟩ := ih
    by_cases a0 : R.Live a
    · obtain ⟨j,t⟩ := q a a0
      refine ⟨k+j,?_⟩
      intro n big c m u
      rcases List.mem_cons.mp m with rfl|m
      · exact t n (by omega)
      · exact h n (by omega) c m u
    · refine ⟨k,?_⟩
      intro n big c m u
      rcases List.mem_cons.mp m with rfl|m
      · contradiction
      · exact h n big c m u

-- Representatives of the finitely many signatures on a finite list.
theorem representatives (C : List V) (P : V → Prop) :
    ∃ L : List V, ∀ x, P x → ∃ y ∈ L, P y ∧ ∀ c ∈ C, G.B x c = G.B y c := by
  induction C generalizing P with
  | nil =>
    by_cases u : ∃ x, P x
    · obtain ⟨a,h⟩ := u
      exact ⟨[a],fun _ _ => ⟨a,by simp,h,by simp⟩⟩
    · exact ⟨[],fun x hx => False.elim (u ⟨x,hx⟩)⟩
  | cons c cs ih =>
    obtain ⟨l,hl⟩ := ih (fun x => P x ∧ G.B x c = false)
    obtain ⟨r,hr⟩ := ih (fun x => P x ∧ G.B x c = true)
    refine ⟨l++r,?_⟩
    intro x h
    cases e : G.B x c with
    | false =>
      obtain ⟨y,m,⟨a,b⟩,k⟩ := hl x ⟨h,e⟩
      exact ⟨y,List.mem_append_left _ m,a,by simp [e,b]; exact k⟩
    | true =>
      obtain ⟨y,m,⟨a,b⟩,k⟩ := hr x ⟨h,e⟩
      exact ⟨y,List.mem_append_right _ m,a,by simp [e,b]; exact k⟩

-- After a finite separating family falls silent all sufficiently late
-- parents that are starts belong to one independent set.
theorem tail (q : R.Quiet) {C : List V} (d : G.Cuts C) :
    ∃ k, ∀ n, k ≤ n → ∀ x, (x = R.a n ∨ x = R.b n) →
       (G.S x ∧ G.Zero C x) ∨ ∃ j, j < n ∧ x = R.out j := by
  obtain ⟨h,u⟩ := R.bounded q C
  have hz : ∀ n, h ≤ n → G.Zero C (R.out n) :=
    fun n big c m => u n big c m (.inl (d.1 c m))
  obtain ⟨l,v⟩ := R.bounded q ((List.range h).map R.out)
  refine ⟨h+l,?_⟩
  intro n big
  have nonstart : ¬ (G.S (R.a n) ∧ G.S (R.b n)) :=
    fun t => d.2 _ _ t.1 t.2 (R.hit n) (hz n (by omega))
  have early : ∀ x, (x = R.a n ∨ x = R.b n) → ¬G.S x → G.Zero C x := by
    intro x p g
    rcases R.past n x p with a|⟨j,_,e⟩
    · contradiction
    change x = R.out j at e
    by_cases cut : j < h
    · have m : x ∈ (List.range h).map R.out :=
        List.mem_map.mpr ⟨j,List.mem_range.mpr cut,e.symm⟩
      have i := v n (by omega) x m (.inr ⟨j,e⟩)
      rw [R.sees n x p] at i
      contradiction
    · exact e.symm ▸ hz j (by omega)
  have matchrow : ∀ c ∈ C, G.B c (R.a n) = G.B c (R.b n) := by
    intro c m
    have z := hz n (by omega) c m
    unfold out at z
    rw [G.add] at z
    simpa using z
  intro x p
  rcases R.past n x p with a|b
  · refine .inl ⟨a,?_⟩
    intro c m
    rcases p with rfl|rfl
    · rw [matchrow c m]; exact early _ (.inr rfl) (fun t => nonstart ⟨a,t⟩) c m
    · rw [← matchrow c m]; exact early _ (.inl rfl) (fun t => nonstart ⟨t,a⟩) c m
  · exact .inr b

theorem noEscape {C : List V} (d : G.Cuts C) : ¬ R.Quiet := by
  intro q
  obtain ⟨k,past⟩ := R.tail q d
  let I := fun x => G.S x ∧ G.Zero C x
  have silent : ∀ x y, I x → I y → G.B x y = false := by
    intro x y a b
    cases e : G.B x y with
    | false => rfl
    | true =>
      apply False.elim (d.2 x y a.1 b.1 e _)
      intro c m
      rw [G.add,a.2 c m,b.2 c m]; rfl
  let P := (List.range k).map R.out
  obtain ⟨L,reps⟩ := representatives (G:=G) P I
  obtain ⟨n,u⟩ := R.bounded q (L++P)
  have agree : ∀ x y, I x → I y → (∀ c ∈ P, G.B x c = G.B y c) →
      ∀ j, G.B x (R.out j) = G.B y (R.out j) := by
    intro x y hx hy same j
    induction j using Nat.strongRecOn with
    | ind j ih =>
      by_cases small : j < k
      · exact same _ (List.mem_map.mpr ⟨j,List.mem_range.mpr small,rfl⟩)
      have arm : ∀ t, (t = R.a j ∨ t = R.b j) → G.B x t = G.B y t := by
        intro t ht
        rcases past j (by omega) t ht with g|⟨i,m,rfl⟩
        · rw [silent x t hx g,silent y t hy g]
        · exact ih i m
      unfold out
      rw [G.add,G.add,arm _ (.inl rfl),arm _ (.inr rfl)]
  let t := n+k
  have zero : ∀ x, I x → G.B x (R.out t) = false := by
    intro x hx
    obtain ⟨y,m,hy,same⟩ := reps x hx
    rw [agree x y hx hy same t]
    exact u t (by unfold t; omega) y (List.mem_append_left _ m) (.inl hy.1)
  have prev : ∀ j, G.B (R.out j) (R.out t) = false := by
    intro j
    induction j using Nat.strongRecOn with
    | ind j ih =>
      by_cases small : j < k
      · have m : R.out j ∈ P := List.mem_map.mpr ⟨j,List.mem_range.mpr small,rfl⟩
        exact u t (by unfold t; omega) _ (List.mem_append_right _ m) (.inr ⟨j,rfl⟩)
      have arm : ∀ x, (x = R.a j ∨ x = R.b j) → G.B x (R.out t) = false := by
        intro x hx
        rcases past j (by omega) x hx with g|⟨i,m,rfl⟩
        · exact zero x g
        · exact ih i m
      rw [G.sym]
      change G.B _ (G.make _ _) = _
      rw [G.add,G.sym _ (R.a j),G.sym _ (R.b j),arm _ (.inl rfl),arm _ (.inr rfl)]
      rfl
  have last := R.sees t (R.a t) (.inl rfl)
  rcases past t (by unfold t; omega) (R.a t) (.inl rfl) with g|⟨i,_,e⟩
  · rw [zero _ g] at last; contradiction
  · rw [e,prev] at last; contradiction

end Stream

-- Countability of the starts is used only in this converse.
theorem escaping (L : Nat → List V) (inside : ∀ n x, x ∈ L n → G.S x)
    (exhausts : ∀ x, G.S x → ∃ k, ∀ n, k ≤ n → x ∈ L n)
    (miss : ¬∃ C, G.Cuts C) : ∃ R : G.Stream, R.Quiet := by
  classical
  have obtainPair : ∀ n, ∃ p : V × V, G.S p.1 ∧ G.S p.2 ∧ G.B p.1 p.2 = true ∧
      G.Zero (L n) (G.make p.1 p.2) := by
    intro n
    apply Classical.byContradiction
    intro no
    exact miss ⟨L n,inside n,fun x y hx hy b e => no ⟨(x,y),hx,hy,b,e⟩⟩
  let p := fun n => Classical.choose (obtainPair n)
  have spec := fun n => Classical.choose_spec (obtainPair n)
  let R : G.Stream := {
    a := fun n => (p n).1
    b := fun n => (p n).2
    hit := fun n => (spec n).2.2.1
    past := by
      intro n x v
      rcases v with rfl|rfl
      · exact .inl (spec n).1
      · exact .inl (spec n).2.1 }
  have quietStart : ∀ x, G.S x → ∃ k, ∀ n, k ≤ n → G.B x (R.out n) = false := by
    intro x h
    obtain ⟨k,v⟩ := exhausts x h
    exact ⟨k,fun n t => (spec n).2.2.2 x (v n t)⟩
  refine ⟨R,?_⟩
  intro x h
  rcases h with s|⟨j,rfl⟩
  · exact quietStart _ s
  obtain ⟨a,u⟩ := quietStart (R.a j) (spec j).1
  obtain ⟨b,v⟩ := quietStart (R.b j) (spec j).2.1
  refine ⟨a+b,?_⟩
  intro n m
  rw [G.sym]
  change G.B _ (G.make _ _) = _
  rw [G.add,G.sym _ (R.a j),G.sym _ (R.b j),u n (by omega),v n (by omega)]
  rfl

theorem criterion (L : Nat → List V) (inside : ∀ n x, x ∈ L n → G.S x)
    (exhausts : ∀ x, G.S x → ∃ k, ∀ n, k ≤ n → x ∈ L n) :
    (∃ C, G.Cuts C) ↔ ∀ R : G.Stream, ¬R.Quiet := by
  constructor
  · rintro ⟨C,h⟩ R
    exact R.noEscape h
  · intro h
    apply Classical.byContradiction
    intro m
    obtain ⟨R,v⟩ := escaping L inside exhausts m
    exact h R v

end Net

open OnlyThoseTwo Thing
def terms {M : Type} (F : Frame M) (S : Thing M → Prop) : Net (Thing M) where
  B x y := F.B (mean F x) (mean F y)
  diag _ := F.self _
  sym _ _ := F.symm _ _
  add _ _ _ := F.B_add _ _ _
  make := made
  S := S

#print axioms Net.Stream.noEscape
#print axioms Net.escaping
#print axioms Net.criterion
#print axioms terms
end Escape
