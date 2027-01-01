"""Primitive inverse queries. The only law here is evaluation of other and change."""
import itertools,sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'force-discovery'))
from discover import Core,native,dump
H='model Response {\n port [x,y]\n compare = [2,1]\n}\n'
def table():
    rows=list(itertools.product(range(2),repeat=3))
    x,y,z=map(list,zip(*rows))
    source=H+f'read b = {x}\nread u = {y}\nread e = {z}\n'+'''read wrong = other(change(b,u),e)
law = derive([b,u,e],wrong)
prove covers([b,u,e],wrong)
refute covers([b,u],wrong)
refute covers([b,e],wrong)
refute covers([u,e],wrong)
prove derive([b,u,e],wrong)
'''
    r=native('Response',source)['values']
    choice=[(2*b+e if fail==0 else 4) for (b,u,e),fail in zip(rows,r['wrong'])]
    s=H+f'read rec = {choice}\nread u = {y}\nrefute covers(rec,u)\n'
    v=native('Inverse',s+''.join(f'inv{i} = force(rec,{i},u)\n' for i in range(4)))['values']
    c=Core()
    repair=c('response',records=[0]*8,targets=r['wrong'],probes=[x,y,z])['repair']
    assert repair['minimum']==3
    c.close()
    inv=[v['inv'+str(i)] for i in range(4)]
    dump('law.json',dict(inverse=inv,repair=repair,expr=r['law']['expr']))
    return inv
if __name__=='__main__':print(table())
