"""Compile the 132 prefix transfer to a native matching of opposite signs."""
from pathlib import Path
import os, json, subprocess, tempfile
from relations import kernel

def glyph(x,c):
    return ''.join(c if v=='1' else 'I' for v in f'{x:010b}')

def generate():
    header = (Path('../oriented-contact/E8.obl').read_text().splitlines()[0]
              .replace('SquareE8','Transfer'))
    lines=[header]
    # One claim per row, with a separate accounting of multiplicity.
    for i,y in enumerate(kernel(132)):
        pairs=[[],[]]
        for t,orientation in [(672,0),(13,1)]:
            for h,w in sorted(y.items()):
                assert w.denominator == 1
                label=f'q{t}h{h}'
                if label not in words:
                    words.add(label)
                    lines.append(f'{label} = word("{glyph(h,"X")}","{glyph(t,"Z")}")')
                base=int(w<0)^orientation
                sign=base^((h&t).bit_count()%2)
                pairs[sign].extend([(label,base)]*abs(int(w)))
        n=len(pairs[0])
        assert n and len(pairs[1])==n
        for side,group in enumerate(pairs):
            terms=','.join(f'enact(enact({z},{z}),"sign")' for z,_ in group)
            lines.append(f'read v{i}b{side} = [{terms}]')
        offset=[1^a^b for (_,a),(_,b) in zip(*pairs)]
        lines.extend([f'read c{i} = {offset}', f'read o{i} = {[0]*n}',
                      f'prove force(o{i},0,other(c{i},other(v{i}b0,v{i}b1)),0)'])
    return '\n'.join(lines)+'\n'

def run(path):
    return subprocess.run([os.environ['B'],'run',path],text=True,capture_output=True)

words=set()
content=generate()
path=Path('Transfer.obl')
path.write_text(content)
for file in (path,Path('../oriented-contact/E8.obl'),Path('../oriented-contact/U8.obl')):
    p=run(file)
    assert not p.returncode,p.stderr[:400]
    data=json.loads(p.stdout)['payload']['result']
    assert data['all_satisfied']
    print(file.name,len(data['judgments']),'judgments passed')
with tempfile.TemporaryDirectory() as tmp:
    bad=Path(tmp)/'bad.obl'
    bad.write_text(content.replace(glyph(672,'Z'),glyph(0,'Z')))
    p=run(bad)
    assert p.returncode and 'did not match' in (p.stdout+p.stderr).lower(),p.stderr[:400]
    print('Erasing phase 672 rejected')
