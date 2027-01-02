from pathlib import Path
import re
p=Path('Sparse.lean')
s=p.read_text()
i=s.index("theorem sparse")
s=s[:i]+'''def hit (x : F) : ℕ := if x ≠ 0 then 1 else 0

theorem nn_hit {I : Type} [Fintype I] (f : I → F) : nn f = ∑ i, hit (f i) :=
  Finset.card_filter (fun i => f i ≠ 0) _

theorem hit_ite (p : Prop) [Decidable p] (x : F) :
    hit (if p then x else 0) = if p then hit x else 0 := by split <;> simp [hit,*]

theorem hit_zero : hit 0 = 0 := by simp [hit]

theorem sie {I J : Type} [Fintype I] [Fintype J] (a : I) (f : J → ℕ) :
    (∑ i : I, ∑ j : J, if i = a then f j else 0) = ∑ j, f j := by
  rw [Finset.sum_comm]
  simp

theorem sei {I J : Type} [Fintype I] [Fintype J] (a : I) (f : J → ℕ) :
    (∑ i : I, ∑ j : J, if a = i then f j else 0) = ∑ j, f j := by
  rw [Finset.sum_comm]
  simp

theorem shift_mark (p q : Prop) [Decidable p] [Decidable q] (x : ℕ) :
    (if p then if q then x else 0 else 0) = if q then if p then x else 0 else 0 := by
  by_cases h : p <;> by_cases h' : q <;> simp [h,h']

'''+s[i:]
s=re.sub(r'simp \[nn,.*?apply_ite .*?\]','simp only [nn_hit,Fintype.sum_sum_type,Fintype.sum_prod_type,xrow,zrow,hit_ite,hit_zero,sie,sei] <;> simp_all only [if_true,if_pos,Finset.sum_const_zero,zero_add,add_zero] <;> simp',s,flags=re.S) if False else s
s=re.sub(r'simp \[nn,card_filter,[^\n]*\n\s*apply_ite [^\n]*\]', 'simp only [nn_hit,Fintype.sum_sum_type,Fintype.sum_prod_type,xrow,zrow,hit_ite,hit_zero,sie,sei] <;> try simp', s)
s=s.replace('simp [nn,zrow,Fintype.sum_sum_type,Fintype.sum_prod_type,card_filter,hq]','simp only [nn_hit,Fintype.sum_sum_type,Fintype.sum_prod_type,zrow,if_neg hq,hit_zero]; simp')
p.write_text(s)
