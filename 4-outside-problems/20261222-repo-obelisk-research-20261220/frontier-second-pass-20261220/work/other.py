from proof import *
import difflib
old=list(map(json.loads,open('../full-scale-audit-2026-12-19/full_pass_results.jsonl')))
def src(i):return P(old[i]['path'])
p=root/'work'/'repairs';p.mkdir(exist_ok=True)
def repair(i,code):
 s=src(i).read_text()
 out=p/src(i).name;out.write_text(code)
 out.with_suffix('.diff').write_text(''.join(difflib.unified_diff(s.splitlines(True),code.splitlines(True),fromfile=str(src(i)),tofile=str(out))))
 run('Repair',out,150)
for i in [91,111]:run('Original'+str(i),src(i),130)
repair(91,src(91).read_text().replace('#check @Algebra.algebraMap_mul','#check @RingHom.map_mul'))
s=src(111).read_text().split('  have hs :')[0]+"""  have h : Real.sqrt 2 ≠ 0 := by positivity
  have hp : Pplus = !![(1 : ℝ), 0; 0, 0] := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [Pplus, D, Matrix.one_apply, h] <;> norm_num
  have hm : Pminus = !![(0 : ℝ), 0; 0, 1] := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [Pminus, D, Matrix.one_apply, h] <;> norm_num
  rw [hp, hm]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    norm_num [Matrix.mul_apply, Matrix.one_apply, Fin.sum_univ_two]

end MomentumZero
"""
repair(111,s)
for i,names in [(109,['MomentumZeroFull']),(84,['Transport','Probe'])]:
 for n in names:run('Successor'+str(i),src(i).with_name(n+'.lean'),150)
for i in [80,137,83,16,149]:
 run('Retry'+str(i),src(i),320 if i not in [16,149] else 700)
