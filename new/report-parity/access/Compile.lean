import Detect
namespace Block
open Orbit
set_option autoImplicit false
variable {I V : Type} [Add V] [Zero V] {f : Form V}
variable {e y : I → V} {ys : List (I → V)}

theorem contrast {u v : List I} (a : V)
    (hu : Fixes f ys u) (hv : ∀ t, run f y v t = t) :
    Can f e (y::ys) (run f e v (run f e u a)) (run f e u (run f e v a)) := by
  refine ⟨v.reverse ++ u.reverse ++ v ++ u,?_,?_⟩
  · intro z hz t
    rw [append,append,append]
    rcases List.mem_cons.mp hz with rfl|k
    · have inv := undo f z v t
      rw [hv] at inv
      rw [inv,hv]
      exact (by simpa using undo f z u.reverse t)
    · have inv := undo f z u (run f z v.reverse t)
      rw [hu z k] at inv
      rw [inv,hu z k]
      simpa using undo f z v.reverse t
  · rw [append,append,append,undo,undo]

theorem isolate (c : Connected f e) (live : Live f e)
    (sep : Words.Separates f e) (large : Words.Wide f e)
    (out : ∀ y, y ∈ ys → ¬ Local.Match f e y) :
    ∀ a b, S f e a → S f e b → Can f e ys a b := by
  induction ys with
  | nil =>
    intro a b ha hb
    obtain ⟨w,h⟩ := transitive c ha hb
    exact ⟨w, by simp [Fixes],h⟩
  | cons y ys ih =>
    obtain ⟨q,a,b,ha,hb,identity,effect,small⟩ := switch live (out y (by simp))
    obtain ⟨t,ht,t0,ta,tb,tab⟩ := large _ _ ha hb
    obtain ⟨w,k,m⟩ := ih (fun z u => out z (by simp [u])) a t ha ht
    apply universal_or_trivial c sep (stable q (stable w hb))
      (stable w (stable q hb)) _ (contrast b k identity)
    intro eq
    have add (s : List I) (u v : V) : run f e s (u+v) = run f e s u + run f e s v := by
      induction s generalizing u v with
      | nil => rfl
      | cons j s h => rw [run,run,run,additive,h]
    rw [effect,add,m] at eq
    have cancel {v r : V} (g : v+r = v+t) : r = t := by
      have w' := congrArg (v+·) g
      rwa [remove f,remove f] at w'
    rcases small (run f e w b) with h | h | h | h
    · rw [h] at eq; exact t0 (cancel ((f.zero _).trans eq)).symm
    · rw [h] at eq; exact ta (cancel eq).symm
    · rw [h] at eq; exact tb (cancel eq).symm
    · rw [h] at eq; exact tab (cancel eq).symm

/-- One representative per desired positive table, arbitrary negative tables.
The actor positions, target start position and final reference position
are fixed. None of their values need be supplied as constants. -/
theorem compile (f : Form V) (i : I) (yes no : List (I → V))
    (diff : yes.Pairwise (fun a b => ¬ Local.Match f a b))
    (avoid : ∀ a, a ∈ yes → ∀ b, b ∈ no → ¬ Local.Match f a b)
    (good : ∀ a, a ∈ yes → Connected f a ∧ Live f a ∧
      Words.Separates f a ∧ Words.Wide f a) :
    ∃ w : List I, Fixes f no w ∧ ∀ a, a ∈ yes → f.B (run f a w (a i)) (a i) = true := by
  induction yes with
  | nil => exact ⟨[],fun _ _ _ => rfl,by simp⟩
  | cons e es ih =>
    obtain ⟨different,tail⟩ := List.pairwise_cons.mp diff
    obtain ⟨u,neg,pos⟩ := ih tail (fun a k => avoid a (by simp [k]))
      (fun a k => good a (by simp [k]))
    obtain ⟨c,live,sep,large⟩ := good e (by simp)
    obtain ⟨j,p⟩ := live i
    have d : ∀ y, y ∈ es ++ no → ¬ Local.Match f e y := by
      intro y h
      rcases List.mem_append.mp h with k|k
      · exact different y k
      · exact avoid e (by simp) y k
    obtain ⟨v,k,h⟩ := isolate c live sep large d _ (e j) (stable u (.start i)) (.start j)
    refine ⟨u++v,?_,?_⟩
    · intro y r a
      rw [append,neg y r,k y (by simp [r])]
    · intro y r
      rw [append]
      rcases List.mem_cons.mp r with rfl|t
      · rw [h,f.sym]; exact p
      · rw [k y (by simp [t])]; exact pos _ t

#print axioms contrast
#print axioms isolate
#print axioms compile
end Block
