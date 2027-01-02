"""Original interpreter controls on the complete raw relation, lowered from generated gates."""
from load import *
def source(name,domain):
    obj=json.loads((a.out/('generated/'+name+'.json')).read_text())
    n=obj['n'];pins=obj['outputs']
    lines=a.model('E')
    for j in range(n+2):
        lines.append(f'read r{j} = '+a.arr((j if j<2 else x>>(j-2)&1) for x in domain))
    for k,(op,x,y) in enumerate(obj['gates'],n+2):
        lines.append(f'read r{k} = {op}(r{x},r{y})')
    lines.append('outcome = '+a.arr('r'+str(v) for v in pins))
    lines.append('refute covers(r0,r'+str(pins[47 if name=='Controller' else 0])+')')
    return '\n'.join(lines)
def main():
    Y,L,ids,R=data((here/'raw.bin').read_bytes())
    text=source('Controller',range(8192))
    result=a.lang('Controller',text)
    assert [list(x) for x in zip(*result['outcome'])]==[a.bits(y,64)+a.bits(r,13) for y,r in zip(Y,R)]
    print('Full native controller 8192 packets x 77 outputs, source bytes',len(text)+1,flush=True)
    text=source('Live47',L)
    reply=a.lang('Live47',text)['outcome']
    V=Space(matrix(Y,L)[1]+matrix(Y,L)[0])
    assert [sum(x<<j for j,x in enumerate(row)) for row in reply]==V.accepted[11:]
    print('Native 47 named state features checked, bytes',len(text)+1)
    a.save('evidence/native.json',a.native)
if __name__=='__main__':main()
