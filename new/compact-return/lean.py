import json
from pathlib import Path
P=Path('../paid-return/Paid.lean').read_text()
defs=P[:P.index('def A')].replace('namespace Paid','namespace Custody')+P[P.index('def q'):P.index('theorem polar')]
code=defs+'''
abbrev State := V × V
def legal (x y : V) : Bool :=
 let a := x ^^^ y
 (a == 6 || q a) && hot a x && (turn a x == y)
def step (x y : State) : Bool :=
 (x.1 == y.1 && legal x.2 y.2) || (x.2 == y.2 && legal x.1 y.1)
def path (z : State) : List State → State → Bool
 | [], e => z == e
 | a::as, e => step z a && path a as e
def cert (x : V) (p : List State) : Bool := path (x,6) p (6,x)
'''
raw=json.load(open('data/paths.json'))
raw['adaptive']=json.load(open('data/adaptive.json'))['paths']
for tag in ['fast','source','resume','adaptive']:
 p=raw[tag]
 for i in range(1,256,5):
  def check(x):
   return 'cert '+str(x)+' '+str(list(map(tuple,p[str(x)][1:])))
  code+='theorem '+tag+str(i)+' : ('+' && '.join(check(x)for x in range(i,i+5))+') = true := by decide\n'
 code+='#print axioms '+tag+'251\n'
Path('Routes.lean').write_text(code+'end Custody\n')
