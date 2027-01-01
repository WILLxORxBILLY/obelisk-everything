"""Compress actual ordered path bits in the 2-input polynomial basis and feed native wires directly.
No raw success tuples or gate answers occur in the composed program.
"""
from pathlib import Path
from collections import defaultdict,Counter
import re,json
from issue import a,compile4
from sweep import mask

t=compile4(2,[[0,1]],None)
root=a.out
paths=json.loads((root/'evidence/paths.json').read_text())
arity=3*len(t.ops)
# Möbius coefficients in 1,x,y,xy basis, learned from the generator's four outputs.
def code(v):
    b,x,y,t=v
    return b+2*(b^x)+4*(b^y)+8*(b^x^y^t)
cols=[code([(p[i]>>k)&1 for p in paths]) for i in range(len(t.ops)) for k in range(3)]
assert any(z>=8 for z in cols)
# Seek identical single-coordinate perturbations on two zero stops at one origin,
# with a separating intervening read. The final displacement is unchanged.
def fault():
    for i,(l,w,m,b) in enumerate(t.ops):
        if not all(p[i]==0 for p in paths):continue
        bit=1<<l
        for j in range(i+1,len(t.ops)):
            if t.ops[j][0]==l and all(p[j]==0 for p in paths) and any(o[2]&bit for o in t.ops[i:j]):return i,j
    raise AssertionError('no paired fault')
i,j=fault()
print('Truth coordinates',dict(sorted(Counter(cols).items())),'same-terminal fault',i,j,'site',t.ops[i][0])
def compile(tag):
    lines=a.model(tag)
    assert a.B(*a.cfg['roots'][tag][:2])==1
    lines+=['nil = other(p0,p0)','couple = other(p0,p1)','case offered = [nil,p1,p0,couple,nil,p1,p0,couple]',
            'read bx = compare(p0,offered)','read byy = compare(p1,offered)',
            'read zero = other(bx,bx)','read unit = [1,1,1,1,1,1,1,1]',
            'read fault = [0,0,0,0,1,1,1,1]','read pairbit = change(bx,byy)']
    names={0:'zero',1:'unit',2:'bx',4:'byy',8:'pairbit'}
    def wire(z):
        if z not in names:
            lo=z&-z
            v=wire(z^lo)
            names[z]='basis'+str(z)
            lines.append(f'read {names[z]} = other({v},{names[lo]})')
        return names[z]
    pins=[wire(z) for z in cols]
    print(tag,'issuer products 1, basis additions',len(names)-5)
    for pos in i,j:
        assert pins[3*pos]=='zero'
        pins[3*pos]='fault'
    lines+=['issued = '+a.arr(pins),'candidate = ['+pins[6]+']']
    # Lexical substitution of references, not evaluated data.
    src=(root/'native/Execute.obl').read_text().splitlines()
    ins=['zero','unit',*pins]
    def sub(m):
        n=int(m[1]);return ins[n] if n<len(ins) else 'v'+str(n)
    for ln in src[4+len(ins):]:
        if ln.startswith(('prove','refute')):continue
        lines.append(re.sub(r'\br(\d+)\b',sub,ln))
    alarm=next(ln for ln in lines if ln.startswith('alarm =')).split('[')[1][:-1]
    dirty=next(ln for ln in lines if ln.startswith('dirty =')).split('[')[1][:-1]
    lines += [f'prove force(zero,0,{dirty},0)',f'refute covers({dirty},{alarm})',
              f'prove force(fault,0,{alarm},0)',f'prove force(fault,1,{alarm},1)']
    res=a.lang('Fused'+tag,'\n'.join(lines))
    assert res['candidate']==[[0,0,0,1]*2] and res['alarm']==[[0]*4+[1]*4]
    assert all(not any(v) for v in res['terminal'])
    for r,row in enumerate(zip(*res['issued'])):
        js=[row[k]+2*row[k+1]+4*row[k+2] for k in range(0,len(row),3)]
        assert all(z<=4 for z in js)
        assert [k for k,(u,v) in enumerate(zip(paths[r%4],js)) if u!=v]==([i,j] if r>=4 else [])
        z=0;bad=[]
        for idx,((l,w,m,b),x) in enumerate(zip(t.ops,js)):
            z^=mask(l,x)
            if z&m!=b:bad.append(idx)
        assert z==0 and bool(bad)==(r>=4)
    print(tag,'terminal',res['dirty'][0],'alarm',res['alarm'][0], 'candidate',res['candidate'][0])
for tag in 'EU':compile(tag)
a.save('evidence/fused.json',a.native)
