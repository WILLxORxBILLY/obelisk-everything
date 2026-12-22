"""Emit an explicit state-only selector and a separate ten-state proof table."""
from best import best
from find import moves
from pathlib import Path
u,v,m=best()
def state(x):
    return '('+','.join('true' if x>>i&1 else 'false' for i in range(6))+')'
def label(q):return 'linked' if q=='K' else q
def pick(x,b):
    return m.get((x,b),m.get((x,1-b),moves[x][0][0] if moves[x] else 'A'))
rows=[]
for x in range(64):
    a,b=map(label,[pick(x,0),pick(x,1)])
    if a==b=='A':continue
    rows.append(f'  | {state(x)}, '+('_ => '+a if a==b else 'r => if r then '+b+' else '+a))
blocks=[]
for side,uu in [('left',u),('right',v)]:
    lines=[]
    for i in range(10):
        lines.append(f'  | {i}, h => if h then {state(uu[1][1][i])} else {state(uu[0][1][i])}')
    blocks.append(f'def {side} : Fin 10 → Bool → X\n'+'\n'.join(lines))
p=Path(__file__).resolve().parent
content=('''import Four
namespace LoopPair
open Device Four
set_option autoImplicit false
/-- Used by both cells. Inputs are own charge and the other visible bit. -/
def pick : X → Bool → X
'''+'\n'.join(rows)+'''
  | _, _ => A

/-- Reference trajectories only. Neither is available to the selector. -/
'''+'\n\n'.join(blocks)+'\nend LoopPair\n')

if __name__=='__main__':
    (p/'WitnessData.lean').write_text(content)
else:
    assert (p/'WitnessData.lean').read_text()==content
