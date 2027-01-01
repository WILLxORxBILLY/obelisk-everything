"""Small control using the original native engine. No graph input enters pulse()."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'compiler'))
from packets import *
data=json.loads((out/'evidence/routing.json').read_text())
g='1110'+'1110'+'0001'+'0110'+'1000'
for s in ('','0','11000','0011','101001'):
    assert run('queries',s)=='0'
assert run('queries','00')=='empty'
assert combine('00',[])==U(1)+U(1)
assert combine('101000',[])==U(3)+U(2)
assert run('combine',g,U(248),U(857))=='0'
for j,s in enumerate(queries(g),1):
    f=data['Triangle'+str(j)]['impulse']
    assert s==f['program']
    y=response(s)
    assert y=='1'+U(3+j)+U(5)+''.join(f'{z:05b}'[::-1] for z in f['columns'])
    print(j,s,y)
for k,d in data.items():
    row=d.get('cube',d);w,c=pulse(row['program'])
    assert c==row['columns']
    if 'price' not in row:continue
    m=len(c)
    assert not verify_early(c,'') and not verify_early(c,'1'*(2*m+1))
    assert not verify_early(c,'x'*(2*m))
    good=sum(verify_early(c,format(i,f'0{2*m}b')) for i in range(1<<(2*m)))
    assert good==row['price'][0]
    print(k,'canonical witnesses',good)
v=combine(g,[U(248),U(856)])
assert v==U(15)+U(2)
print('Terminal always visible. Triangle bit result',v,'= 15 / 2')

