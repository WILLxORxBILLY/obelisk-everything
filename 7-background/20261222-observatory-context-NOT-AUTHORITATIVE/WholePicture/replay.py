"""Run the notebook's paired examples through original Core and existing .obl. No live rooms or changed evaluators."""
import json,sys,subprocess
from pathlib import Path
from fractions import Fraction
here=Path(__file__).resolve().parent
out=here/'case'
out.mkdir(exist_ok=True)
old=here.parent/'observatory-20261219/reconstruction/derivations/bridges'
sys.path.insert(0,str(here.parent/'house-29203/network/sovereign'))
from kernel import run,sha,PIN
from expression import initial,readings,extend,Expression
core=Path('/Users/will/Developer/obelisk-core-frozen/obelisk')
r=subprocess.run([core,'run'],input=(old/'request.json').read_bytes(),capture_output=True,check=True)
res=json.loads(r.stdout)
assert res==json.loads((old/'reply.json').read_text())
(out/'core.json').write_bytes(r.stdout)
results={'core':res['sha256'],'pin':PIN,'steps':{},'branches':{}}
for p in (here.parent/'ground-29078/Frame.obl',here.parent/'concordance-full-29078/Fibre.obl'):
 v,h=run(p.read_text(),out)
 results[p.name]={'source':sha(p.read_bytes()),'receipt':h}
def phase(label,src,expected):
 e=Expression(src,out)
 support=[i for i,b in enumerate(e.fibre) if b]
 assert support==list(expected)
 assert e.empty or all(e.at(j)==(next(iter(xs)) if len(xs)==1 else None) for j in range(4)for xs in [{i>>j&1 for i in expected}])
 data={'source':sha(src.encode()),'receipt':e.receipt,'possible':support,'answers':'infeasible' if e.empty else [e.at(i)for i in range(4)]}
 results['steps'][label]=data
 (out/(label+'.obl')).write_text(src)
 return e
def bitrow(i):return [(i>>j)&1 for j in range(4)]
def pay(bits):return [1+2*v for v in bits]
def margins(a,b,c,d):return (a+b,c+d,a+c,b+d)
def interaction(a,b,c,d):return a-b-c+d
def mixed(a,b,c,d):return a^b^c^d
def drift(a,b,c,d):
 s=Fraction(3,4)
 sdot=s*(1-s)*(s*(a-c)+(1-s)*(b-d))
 return (s-Fraction(1,2))*sdot/(s*(1-s))
source=initial()
phase('start',source,range(16))
# With entries in {1,3}, a total 4 is exactly the disagreement of two bits.
src=source+'''read row0 = other(p0,p1)
read row1 = other(p2,p3)
read col0 = other(p0,p2)
read col1 = other(p1,p3)
read rowsOK = change(row0,row1)
read colsOK = change(col0,col1)
read checks = change(rowsOK,colsOK)
read parity = other(row0,row1)
read m1 = change(m0,checks)
'''+readings(1)
possible=[m for m in range(16)if margins(*pay(bitrow(m)))==(4,)*4]
assert possible==[6,9]
e=phase('margins',src,possible)
assert e.values['parity']==[mixed(*bitrow(i))for i in range(16)]
for m in possible:
 bits=bitrow(m);G=pay(bits);sign=interaction(*G)
 assert sign in (-4,4) and mixed(*bits)==0 and drift(*G)==Fraction(sign,16)
 results['branches'][m]=dict(table=G,sign=sign,drift=str(drift(*G)),bits=bits,mixed=mixed(*bits))
 for j,b in enumerate(bits):
  test=extend(src,'proposal',j,b)
  p=phase(f'propose{m}_{j}',test,possible)
  assert p.values['check2']['status']=='free'
  accepted=extend(test,'receive',j,b)
  a=phase(f'receive{m}_{j}',accepted,[m])
  repeated=phase(f'repeat{m}_{j}',extend(accepted,'receive',j,b),[m])
  assert a.fibre==repeated.fibre and a.receipt!=repeated.receipt
  contra=phase(f'conflict{m}_{j}',extend(accepted,'receive',j,1-b),[])
  assert contra.empty
  if j==0:
   term,compact=a.publication(out)
   for name,v in [('derive',term),('compact',compact)]:
    (out/f'{name}{m}.obl').write_text(v['source'])
    vals,receipt=run(v['source'],out)
    results['branches'][m][name]=dict(text=v['source'],receipt=receipt)
    assert vals.get('evaluation',vals.get('result'))==bits
assert [sum(pair)for pair in zip(*(b['table'] for b in results['branches'].values()))]==[4]*4
assert drift(2,2,2,2)==0
(out/'replay.json').write_text(json.dumps(results,ensure_ascii=False,indent=2))
print('Original Core exact match',results['core'],len(results['steps']),'states. Replayed Frame and Fibre.')
print(results['branches'])
# Compute the orientation of the two candidate tables in the same expression.
# Interpreting it as a sign uses the independently checked payoff chart.
program=src+'''read preferSame = change(p0,p3)
read preferOther = change(p1,p2)
read diagAgrees = other(preferSame,p0)
read opposite = other(preferSame,preferOther)
read sideFromOff = other(unit,p1)
read offAgrees = other(preferSame,sideFromOff)
prove force(m1,1,diagAgrees,0)
prove force(m1,1,offAgrees,0)
prove force(m1,1,opposite,1)
prove force(m1,1,parity,0)
refute covers([row0,row1,col0,col1,parity],preferSame)
orientation = force(m1,1,preferSame)
'''
v,r=run(program,out)
assert v['orientation']['status']=='free'
assert [v['preferSame'][m]for m in possible]==[0,1]
(out/'orientation.obl').write_text(program)
(out/'orientation.json').write_text(json.dumps(dict(receipt=r,outputs=v),indent=1))
print('Orientation verified',v['orientation'])
