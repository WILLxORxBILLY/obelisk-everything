"""Compile the noisy evidence walk using profile addition, turn and comparison."""
from pathlib import Path
import json,subprocess
from itertools import product

def run():
    lines=Path('Lift.obl').read_text().splitlines()[:4]
    lines.append('zero = other(p0,p0)')
    lines.append('read unit = [1]')
    states={}
    count=0
    for j,bit in product(range(1,32),range(2)):
        label=f'u{j}b{bit}'
        v='p0' if bit else 'zero'
        def emit(expr):
            nonlocal count
            count+=1
            name='t'+str(count)
            lines.append(name+' = '+expr)
            return name
        left=['zero']*33
        right=['zero']*33
        for i in range(1,32):
            a='p1' if i==j else 'zero'
            moved=emit(f'turn({v},{a})')
            yes=emit(f'other({a},{moved})')
            right[i]=emit(f'other({yes},'+emit(f'turn(p1,{yes})')+')')
            left[i]=emit(f'other({a},{right[i]})')
        taps=[]
        for i in range(33):
            o=emit(f'other({left[(i+1)%33]},{right[i-1]})')
            z=emit(f'compare([p0],[{o}])')
            taps.append(z)
            lines.append(f'read r{z} = [{z}]')
            lines.append(f'prove force(unit,1,r{z},{int(i==j+2*bit-1)})')
        states[label]=taps
    lines.append('refute force(unit,1,rt157,0)')
    text='\n'.join(lines)+'\n'
    path=Path('Counter.obl')
    def check(s):
        path.write_text(s)
        return subprocess.run(['obelisk-lang','run',str(path)],capture_output=True,text=True)
    result=check(text)
    assert result.returncode==0,(result.stderr[:250],result.stdout[:250])
    data=json.loads(result.stdout)['payload']
    r=data['result']
    assert r['all_satisfied'] and len(r['judgments'])==2047
    table={}
    for key,names in states.items():
        a=[r['values'][name] for name in names]
        assert sum(a)==1
        table[key]=a.index(1)
    try:
        bad=check(text.replace('refute force','prove force'))
        assert bad.returncode!=0 and not json.loads(bad.stdout)['payload']['result']['all_satisfied']
    finally:path.write_text(text)
    return dict(table=table,judgments=len(r['judgments']),negative=True,expressions=count,**data['input'])
if __name__=='__main__':print(json.dumps(run(),indent=2))
