"""Replay the length 27 and 25 histories in the original table."""
from six import col, lifts, fired, run, dot, allgraphs, graph_table, bank
from signed import coordinates
from pathlib import Path
import sys
u='EFAHEFHEFDHHEFEGFEGFECGBGFE'
v='AHEFEFDHEFDHEGFEFECGFECBG'
T=[(1,2),(2,4),(2,5),(2,6),(2,7),(2,8)]
def check():
    print('words',len(u),u,len(v),v)
    p,b=coordinates(u)
    q,c=coordinates(v)
    assert p==q and b^c==255
    print('placement',*(i+1 for i in p),'signs',b,c)
    for e,L in lifts.items():
        for t in L:
            assert (fired(u,t)[0]==fired(v,t)[0])==(e in T)
    for e in T:print(e,lifts[e],fired(u,lifts[e][0])[0])
    assert (run(u,1),run(v,1))==(35,19)
    print('A-only column outputs',run(u,1),run(v,1))
    print('distinguishing columns',sum(run(u,i)!=run(v,i) for i in range(256)))
    assert set(T)==set(bank(next(t for i,t,_ in graph_table() if i=='270'),(0,6,7,1,2,3,4,5)))
    counts=allgraphs()
    assert counts['270']==56 and counts['11']==560
    print('remaining',counts['11'],'excluded',sum(counts.values())-counts['11'])
def lean():
    def code(w):return [ord(n)-65 for n in w]
    a,b=code(u),code(v)
    gen=['import Six','namespace Six','set_option maxRecDepth 8192','set_option maxHeartbeats 8000000',
         f'def left270 : W := {a}',f'def right270 : W := {b}',
         'def star270 : List M := '+str([col(x) for t in T for x in lifts[t]]),
         'theorem fails270 : twin star270 left270 right270 1 = true := by decide',
         'theorem outputs270 : (act 1 left270).2 = 35 ∧ (act 1 right270).2 = 19 := by decide',
         '#print axioms fails270','#print axioms outputs270','end Six']
    return '\n'.join(gen)+'\n'
def native():
    s=Path('Six.obl').read_text().split('z271r0')[0].replace('model Six','model Star')
    for name,w in [('left',u),('right',v)]:
        x='X'
        for n in w:x=f'turn({n},{x})'
        s+=f'{name} = {x}\n'
    return s+'''case ends = [left,right]
read answer = compare(Y,ends)
refute covers(same,answer)
refute derive([same],answer)
prove force(same,0,answer,"free")
prove force(answer,0,answer,0)
prove force(answer,1,answer,1)
'''
if __name__=='__main__':
    check()
    for ext,s in (('lean',lean()),('obl',native())):
        path=Path('Star.'+ext)
        if '--write' in sys.argv:path.write_text(s)
        assert path.read_text()==s
