import Word

/-! The last two differences attain all four codes. Reading the composition
backwards forces each preceding update to be onto, hence bijective. Within
each word, one undetermined bit remains after cancelling adjacent XORs. -/
namespace ChangeQuestion.Word
open ObeliskV6.Cocycles.Z2xZ2
set_option autoImplicit false

private theorem peel (u v : Move) (onto : Function.Surjective (fun p => u (v p))) :
    Reconstruction.Bijective u ∧ Function.Surjective v := by
  have full : Function.Surjective u := by
    intro y
    obtain ⟨p,e⟩ := onto y
    exact ⟨v p,e⟩
  have small : Echo.AtMostFour G :=
    Echo.small_of_cover (e := fun p => p) (fun p => ⟨p,rfl⟩)
  have inj := Echo.injective_of_onto small full
  refine ⟨⟨inj,full⟩,?_⟩
  intro p
  obtain ⟨q,e⟩ := onto (u p)
  exact ⟨q,inj e⟩

private theorem suffix_onto :
    Function.Surjective (fun p => (target p).2.2.2.2.2.2) := by
  rintro ⟨u,v⟩
  refine ⟨(xor u v,!u),?_⟩
  cases u <;> cases v <;> rfl

private theorem transfer {u v i j d : Bool} (e : u = xor i d)
    (k : xor u v = xor i j) : v = xor j d := by
  revert u v i j d
  decide

theorem prefix_data (X Z Y : Move) (a b c : Bit) (h : Fits X Z Y a b c) :
    Reconstruction.Bijective X ∧ Reconstruction.Bijective Z ∧ Reconstruction.Bijective Y ∧
    ∃ f, Raw X Z Y a b c f := by
  let s3 := fun p => Y (Z (X p))
  let s4 := fun p => Z (s3 p)
  let s5 := fun p => Y (s4 p)
  let s6 := fun p => X (s5 p)
  let last := fun p => (xor (c p) (a (Y p)), xor (a (Y p)) (b (X (Y p))))
  have full : Function.Surjective (fun p => last (s6 p)) := by
    intro pair
    obtain ⟨p,hp⟩ := suffix_onto pair
    exact ⟨p,(congrArg (fun t : Trace => t.2.2.2.2.2.2) (h p)).trans hp⟩
  have onto6 := (peel last s6 full).2
  obtain ⟨hx,onto5⟩ := peel X s5 onto6
  obtain ⟨hy,onto4⟩ := peel Y s4 onto5
  have hz := (peel Z s3 onto4).1
  refine ⟨hx,hz,hy,fun p => xor (x p) (a p),?_⟩
  intro p
  have e := h p
  simp only [track,target,Prod.mk.injEq] at e
  obtain ⟨e1,e2,e3,e4,e5,e6,e7,e8⟩ := e
  have t0 : a p = xor (x p) (xor (x p) (a p)) := by simp
  have t1 := transfer t0 e1
  have t2 := transfer t1 e2
  have t3 := transfer t2 e3
  have t4 := transfer t3 e4
  have t5 := transfer t4 e5
  have t6 := transfer t5 e6
  have t7 := transfer t6 e7
  exact ⟨t0,t1,t2,t3,t4,t5,t6,t7,transfer t7 e8⟩

end ChangeQuestion.Word
#print axioms ChangeQuestion.Word.prefix_data
