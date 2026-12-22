from pathlib import Path
import os,json,sys
os.chdir(Path(__file__).resolve().parent)
tables=json.load(open('records/V.json'))
assert sorted(map(int,tables))==list(range(0,85,2))
def module(n):
 return 'Examples'+str(n)
for j in range(0,43,5):
 if len(sys.argv)>1 and j>0: break
 with open('input/Spread/'+module(j)+'.lean','w') as f:
  print('import Cover\nset_option maxRecDepth 30000\nset_option maxHeartbeats 8000000\nnamespace Cover',file=f)
  for i in range(j,min(43,j+5)):
   k=2*i; triples=tables[str(k)]
   assert all(x^y==z for x,y,z in triples)
   print('def t%d : Table := ['%k+','.join('(%d,%d)'%(x,y) for x,y,z in triples)+']',file=f)
   print('theorem at%d : Attain %d := test t%d %d (by decide +kernel) (by decide +kernel)'%(k,k,k,k),file=f)
  print('end Cover',file=f)
with open('input/Spread/Spectrum.lean','w') as f:
 for j in range(0,43,5):print('import',module(j),file=f)
 print('namespace Cover\nset_option maxHeartbeats 3000000\ntheorem spectrum (k : Nat) : Attain k ↔ k ≤ 84 ∧ k % 2 = 0 := by\n  refine ⟨necessary, ?_⟩\n  intro h',file=f)
 for i in range(43):print('  by_cases c : k = %d\n  · rw [c]; exact at%d'%(2*i,2*i),file=f)
 print('  omega\n#print axioms spectrum\nend Cover',file=f)
